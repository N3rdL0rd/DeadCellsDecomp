package hxd.fmt.pak;

class FileSystem implements hxd.fs.FileSystem {
    public static var PAK_STAMP_HASH: String;

    public var root: hxd.fmt.pak.FileSystem.PakEntry;
    public var dict: haxe.ds.StringMap<hxd.fmt.pak.FileSystem.PakEntry>;
    public var files: Array<sys.io.FileInput>;
    public var readCache: Array<hxd.fmt.pak.FileSystem.PakEntry>;
    public var currentCacheSize: Int;
    public var readCacheSize: Int;
    public var totalReadBytes: Int;
    public var totalReadCount: Int;

    public function new() {
        this.totalReadCount = 0;
        this.totalReadBytes = 0;
        this.readCacheSize = 8388608;
        this.currentCacheSize = 0;
        this.readCache = ([] : Array<hxd.fmt.pak.FileSystem.PakEntry>);
        this.dict = new haxe.ds.StringMap<hxd.fmt.pak.FileSystem.PakEntry>();
        var f: hxd.fmt.pak.Data.File = new hxd.fmt.pak.Data.File();
        f.name = "<root>";
        f.isDirectory = true;
        f.content = ([] : Array<hxd.fmt.pak.Data.File>);
        this.files = ([] : Array<sys.io.FileInput>);
        this.root = new hxd.fmt.pak.FileSystem.PakEntry(this, null, f, null);
    }

    public function loadPak(file: String): Void {
        this.addPak(sys.io.File.read(file));
    }

    public function loadModPak(file: String): Void {
        if (this.canLoadModPak(file)) {
            this.addPak(sys.io.File.read(file), true);
            return;
        }
        throw "Cannot load mod Pak " + file + " some files collide with another mod already activated.";
    }

    public function canLoadModPak(file: String): Bool {
        var ent: hxd.fmt.pak.FileSystem.PakEntry;
        var fileInput: sys.io.FileInput = sys.io.File.read(file);
        var modPakInfo: hxd.fmt.pak.Data = (new hxd.fmt.pak.Reader(fileInput)).readHeader();
        var directories: Array<hxd.fmt.pak.Data.File> = new Array();
        var i: Int = 0;
        directories.push(modPakInfo.root);
        var ok: Bool = true;
        while (i < directories.length) {
            if (!ok) {
                break;
            }
            var var22: hxd.fmt.pak.Data.File = directories[i];
            for (f in var22.content) {
                if (f.isDirectory) {
                    directories.push(f);
                } else {
                    ent = this.dict.get(f.name);
                    ok = ent == null || !ent.overridden;
                }
            }
            i++;
        }
        return ok;
    }

    public function unloadModPak(file: String): Void {
        this.removePak(sys.io.File.read(file));
    }

    public function addPak(s: sys.io.FileInput, modPak: Bool = false): Void {
        var pak: hxd.fmt.pak.Data = (new hxd.fmt.pak.Reader(s)).readHeader();
        if (!modPak && pak.stampHash != hxd.fmt.pak.FileSystem.PAK_STAMP_HASH) {
            return;
        }
        if (pak.root.isDirectory) {
            for (f in pak.root.content) {
                this.addRec(this.root, f.name, f, s, pak.headerSize, modPak);
            }
        } else {
            this.addRec(this.root, pak.root.name, pak.root, s, pak.headerSize, modPak);
        }
        this.files.push(s);
    }

    public function removePak(fileInput: sys.io.FileInput): Void {
        var pak: hxd.fmt.pak.Data = (new hxd.fmt.pak.Reader(fileInput)).readHeader();
        if (pak.root.isDirectory) {
            for (entry in pak.root.content) {
                this.removeRec(this.root, entry.name, entry, fileInput, pak.headerSize);
            }
        } else {
            this.removeRec(this.root, pak.root.name, pak.root, fileInput, pak.headerSize);
        }
        this.files.remove(fileInput);
    }

    public function getCached(e: hxd.fmt.pak.FileSystem.PakEntry): haxe.io.Bytes {
        if (this.readCacheSize == 0) {
            return null;
        }
        var index: Int = this.readCache.lastIndexOf(e, null);
        if (index < 0) {
            return null;
        }
        if (index != this.readCache.length - 1) {
            this.readCache.splice(index, 1);
            this.readCache.push(e);
        }
        return e.cachedBytes;
    }

    public function saveCached(e: hxd.fmt.pak.FileSystem.PakEntry): Void {
        if (this.readCacheSize == 0) {
            return;
        }
        var index: Int = this.readCache.lastIndexOf(e, null);
        if (index < 0) {
            if (this.readCacheSize < e.openedBytes.length) {
                return;
            }
            this.readCache.push(e);
            e.cachedBytes = e.openedBytes;
            this.currentCacheSize += e.cachedBytes.length;
        }
        while (true) {
            if (this.readCacheSize >= this.currentCacheSize) {
                break;
            }
            e = this.readCache.shift();
            this.currentCacheSize -= e.cachedBytes.length;
            e.cachedBytes = null;
        }
    }

    public function addRec(parent: hxd.fmt.pak.FileSystem.PakEntry, path: String, f: hxd.fmt.pak.Data.File, pak: sys.io.FileInput, delta: Int, modPak: Bool): Void {
        var ent: hxd.fmt.pak.FileSystem.PakEntry = this.dict.get(path);
        if (ent != null) {
            ent.file = f;
            ent.pak = pak;
            ent.overridden = modPak;
        } else {
            ent = new hxd.fmt.pak.FileSystem.PakEntry(this, parent, f, pak);
            ent.overridden = false;
            this.dict.set(path, ent);
            parent.subs.push(ent);
        }
        if (f.isDirectory) {
            for (sub in f.content) {
                this.addRec(ent, path + "/" + sub.name, sub, pak, delta, modPak);
            }
        } else {
            f.dataPosition += delta;
        }
    }

    public function removeRec(parent: hxd.fmt.pak.FileSystem.PakEntry, path: String, f: hxd.fmt.pak.Data.File, pak: sys.io.FileInput, delta: Int): Void {
        var ent: hxd.fmt.pak.FileSystem.PakEntry = this.dict.get(path);
        if (f.isDirectory) {
            for (sub in f.content) {
                this.removeRec(ent, path + "/" + sub.name, sub, pak, delta);
            }
        }
        if (ent != null) {
            if (ent.overridden) {
                ent.overridden = false;
                ent.file = ent.originalFile;
                ent.pak = ent.originalPak;
            } else {
                if (!ent.get_isDirectory()) {
                    this.dict.remove(path);
                    parent.subs.remove(ent);
                }
            }
        }
    }

    public function get(path: String): hxd.fs.FileEntry {
        var f: hxd.fmt.pak.FileSystem.PakEntry = this.dict.get(path);
        if (f == null) {
            throw new hxd.fs.NotFound(path);
        }
        return f;
    }

    public function exists(path: String): Bool {
        return this.dict.exists(path);
    }
}

class PakEntry extends hxd.fs.FileEntry {
    public var fs: hxd.fmt.pak.FileSystem;
    public var parent: hxd.fmt.pak.FileSystem.PakEntry;
    public var file: hxd.fmt.pak.Data.File;
    public var originalFile: hxd.fmt.pak.Data.File;
    public var pak: sys.io.FileInput;
    public var originalPak: sys.io.FileInput;
    public var overridden: Bool;
    public var subs: Array<hxd.fmt.pak.FileSystem.PakEntry>;
    public var openedBytes: haxe.io.Bytes;
    public var cachedBytes: haxe.io.Bytes;
    public var bytesPosition: Int;

    public function new(fs: hxd.fmt.pak.FileSystem, parent: hxd.fmt.pak.FileSystem.PakEntry, f: hxd.fmt.pak.Data.File, p: sys.io.FileInput) {
        this.fs = fs;
        this.file = f;
        this.pak = p;
        this.parent = parent;
        this.originalFile = f;
        this.originalPak = this.pak;
        this.overridden = false;
        this.name = this.file.name;
        if (f.isDirectory) {
            this.subs = ([] : Array<hxd.fmt.pak.FileSystem.PakEntry>);
        }
    }

    public override function get_path(): String {
        if (this.parent == null) {
            return "<root>";
        }
        if (this.parent.parent == null) {
            return this.name;
        }
        return this.parent.get_path() + "/" + this.name;
    }

    public override function get_isDirectory(): Bool {
        return this.file.isDirectory;
    }

    public override function getSign(): Int {
        this.pak.seek(this.file.dataPosition, sys.io.FileSeek.SeekBegin);
        var fs2: hxd.fmt.pak.FileSystem = this.fs;
        fs2.totalReadBytes += 4;
        var fs3: hxd.fmt.pak.FileSystem = this.fs;
        fs3.totalReadCount++;
        return this.pak.readInt32();
    }

    public override function getBytes(): haxe.io.Bytes {
        if (this.cachedBytes != null) {
            return this.cachedBytes;
        }
        this.pak.seek(this.file.dataPosition, sys.io.FileSeek.SeekBegin);
        var fs2: hxd.fmt.pak.FileSystem = this.fs;
        fs2.totalReadBytes += this.file.dataSize;
        var fs3: hxd.fmt.pak.FileSystem = this.fs;
        fs3.totalReadCount++;
        return this.pak.read(this.file.dataSize);
    }

    public override function open(): Void {
        if (this.openedBytes == null) {
            this.openedBytes = this.fs.getCached(this);
        }
        if (this.openedBytes == null) {
            var fs2: hxd.fmt.pak.FileSystem = this.fs;
            fs2.totalReadBytes += this.file.dataSize;
            var fs3: hxd.fmt.pak.FileSystem = this.fs;
            fs3.totalReadCount++;
            this.openedBytes = haxe.io.Bytes.alloc(this.file.dataSize);
            this.pak.seek(this.file.dataPosition, sys.io.FileSeek.SeekBegin);
            this.pak.readBytes(this.openedBytes, 0, this.file.dataSize);
        }
        this.bytesPosition = 0;
    }

    public override function close(): Void {
        if (this.openedBytes != null) {
            this.fs.saveCached(this);
            this.openedBytes = null;
        }
    }

    public override function skip(nbytes: Int): Void {
        if (nbytes < 0 || this.file.dataSize < this.bytesPosition + nbytes) {
            throw "Invalid skip";
        }
        this.bytesPosition += nbytes;
    }

    public override function readByte(): Int {
        var openedBytes2: haxe.io.Bytes = this.openedBytes;
        var bytesPosition2: Int = this.bytesPosition;
        var var3: Int = bytesPosition2;
        this.bytesPosition = bytesPosition2 + 1;
        return openedBytes2.get(bytesPosition2);
    }

    public override function read(out: haxe.io.Bytes, pos: Int, len: Int): Void {
        out.blit(pos, this.openedBytes, this.bytesPosition, len);
        this.bytesPosition += len;
    }

    public override function iterator(): hxd.impl.ArrayIterator.ArrayIterator_hxd_fs_FileEntry {
        return new hxd.impl.ArrayIterator.ArrayIterator_hxd_fs_FileEntry(cast this.subs);
    }

    public override function loadBitmap(onLoaded: ((hxd.BitmapData) -> Void)): Void {
        super.loadBitmap(onLoaded);
    }
}
