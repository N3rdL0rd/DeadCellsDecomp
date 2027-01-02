// This file has been completely decompiled.
package tool;

import steam.Api;
import steam.Cloud;

typedef ZipEntry = {
    var compressed: Bool;
    @:optional var crc32: Null<Int>;
    @:optional var data: haxe.io.Bytes;
    var dataSize: Int;
    @:optional var extraFields: haxe.ds.List<Dynamic>;
    @:optional var fileName: String;
    var fileSize: Int;
    @:optional var fileTime: Date;
}

class File {
    public static var PATH: String = "save";
    public static var NUMBER_OF_BACKUP_ZIPS_TO_KEEP: Int = 10;
    public static var steamCloudStatus: Null<Bool> = null;

    public static function makeBackupZip(useCloud: Bool, reason: String): Void {
        var obj: Dynamic;
        var now: Date = Date.now();
        var zipEntry: ((String, haxe.io.Bytes) -> ZipEntry) = (f, b) -> cast { fileName: f, fileSize: b.length, fileTime: now, compressed: false, dataSize: 0, data: b, crc32: (haxe.crypto.Crc32.make(b) : Null<Int>) };
        var entries: haxe.ds.List<Dynamic> = new haxe.ds.List<Dynamic>();
        for (f in tool.File.listFiles()) {
            if (f != Options.FILE && f != Options.LEGACY_FILE) {
                var b: haxe.io.Bytes = null;
                try {
                    if (useCloud && Cloud.exists(f)) {
                        b = Cloud.read(f);
                    }
                    if (b == null && hxd.File.exists(PATH + "/" + f)) {
                        b = hxd.File.getBytes(PATH + "/" + f);
                    }
                } catch (obj:Dynamic) {
                }
                if (b != null && b.length != 0) {
                    entries.push(zipEntry(f, b));
                }
            }
        }
        if (entries.length == 0) {
            return;
        }
                var message: String = (('DEAD CELLS SAVE BACKUP\r\nTo restore this backup, disable Steam Cloud, then extract the contents of the zip file to the "save" folder.\r\n\r\nGame update...: ${Main.GAME_VERSION}\r\nMade on........: ${DateTools.format(now, "%Y-%m-%d %H:%M:%S")}\r\nReason.........: $reason') + "\r\nSteam Cloud....: " + Std.string(useCloud)) + "\r\n";
        entries.push(zipEntry("README.TXT", haxe.io.Bytes.ofString(message)));
        try {
            if (!sys.FileSystem.exists(PATH)) {
                sys.FileSystem.createDirectory(PATH);
            }
            var i: Int = 1;
            var outPath: String = pathToBackupZip(now, i);
            while (true) {
                if (!hxd.File.exists(outPath)) {
                    break;
                }
                i++;
                outPath = pathToBackupZip(now, i);
                if (i > 1000) {
                    return;
                }
            }
            var output: sys.io.FileOutput = sys.io.File.write(outPath);
            new haxe.zip.Writer(output).write(cast entries);
            output.close();
        } catch (obj:Dynamic) {
        }
    }

    public static function dailyBackup(): Void {
        var todaysFirstBackup: String = pathToBackupZip(Date.now(), 1);
        if (hxd.File.exists(todaysFirstBackup)) {
            return;
        }
        makeBackupZip(Cloud.isEnabledForApp(), "Daily backup");
    }

    public static function purgeOldBackups(): Void {
        var path: String;
        if (!sys.FileSystem.exists(PATH)) {
            return;
        }
        var today: String = DateTools.format(Date.now(), "%Y-%m-%d");
        var regex: EReg = new EReg("backup-([0-9]+-[0-9]+-[0-9]+)-[0-9]+.zip", "");
        var backupFiles: Array<String> = ([] : Array<String>);
        for (item in sys.FileSystem.readDirectory(PATH)) {
            if (regex.match(item) && regex.matched(1) < today) {
                backupFiles.push(item);
            }
        }
        backupFiles.sort((a, b) -> (a < b ? -1 : 1));
        if (backupFiles.length <= NUMBER_OF_BACKUP_ZIPS_TO_KEEP) {
            return;
        }
        var nukeFiles: Array<String> = backupFiles.slice(0, backupFiles.length - NUMBER_OF_BACKUP_ZIPS_TO_KEEP);
        for (f in nukeFiles) {
            try {
                path = PATH;
                path = PATH + "/";
                path = path + f;
                hxd.File.delete(path);
                continue;
            } catch (var4:Dynamic) {
            }
        }
    }

    public static function pathToBackupZip(date: Date, id: Int): String {
        var timestamp: String = DateTools.format(Date.now(), "%Y-%m-%d");
        return '${tool.File.PATH}/backup-$timestamp-$id.zip';
    }

    public static function transferCloudToLocal(): Bool {
        var f: String;
        var p: String;
        makeBackupZip(false, "Backup of local saves before downloading cloud saves");
        try {
            var exists: Bool = sys.FileSystem.exists(PATH);
            if (!exists) {
                sys.FileSystem.createDirectory(PATH);
            }
            var n: Int = 0;
            var listFiles: Array<String> = tool.File.listFiles();
            while (true) {
                if (n >= listFiles.length) {
                    break;
                }
                f = listFiles[n];
                n++;
                p = PATH + "/" + f;
                if (Cloud.exists(f)) {
                    hxd.File.saveBytes(p, Cloud.read(f));
                    continue;
                }
            }
            return true;
        } catch (var3:Dynamic) {
            return false;
        }
    }

    public static function transferLocalToCloud(): Bool {
        var f: String;
        var p: String;
        makeBackupZip(true, "Backup of cloud saves before uploading local saves to cloud");
        try {
            var n: Int = 0;
            var listFiles: Array<String> = tool.File.listFiles();
            while (true) {
                if (n >= listFiles.length) {
                    break;
                }
                f = listFiles[n];
                n++;
                p = PATH + "/" + f;
                if (hxd.File.exists(p)) {
                    Cloud.write(f, hxd.File.getBytes(p));
                    continue;
                }
            }
            return true;
        } catch (var3:Dynamic) {
            return false;
        }
    }

    public static function listFiles(): Array<String> {
        var a: Array<String> = [Options.FILE, Options.LEGACY_FILE];
        for (i in 0...tool.Save.NUM_SLOTS) {
            a.push(tool.Save.fileName(i));
        }
        return a;
    }

    public static function canTransfer(): Bool {
        if (Cloud.isEnabledForApp()) {
            return hxd.File.exists('${tool.File.PATH}/${Options.FILE}');
        }
        return Cloud.exists(Options.FILE);
    }

    public static function getSteamCloudStatus(): Null<Bool> {
#if deadcells_no_steam
        // Saves are local; ignore what an earlier Steam session recorded.
        return null;
#end
        if (steamCloudStatus == null) {
            var f: String = PATH + "/steam_cloud.dat";
            if (hxd.File.exists(f)) {
                steamCloudStatus = sys.io.File.getContent(f) == "1";
            }
        }
        return steamCloudStatus;
    }

    public static function saveSteamCloudStatus(): Void {
        if (!Api.isUserLoggedIn()) {
            return;
        }
        var v: Bool = Cloud.isEnabledForApp();
        if (steamCloudStatus == v) {
            return;
        }
        steamCloudStatus = v;
        if (!sys.FileSystem.exists(PATH)) {
            sys.FileSystem.createDirectory(PATH);
        }
        sys.io.File.saveContent(PATH + "/steam_cloud.dat", (cast(steamCloudStatus, Bool) ? "1" : "0"));
    }

    public static function delete(file: String): Void {
        if (Cloud.isEnabled()) {
            Cloud.delete(file);
        }
        try {
            hxd.File.delete(PATH + "/" + file);
        } catch (var4:Dynamic) {
        }
    }

    public static function getBytes(file: String): haxe.io.Bytes {
        if (Api.isUserLoggedIn() && Cloud.isEnabled() || cast(getSteamCloudStatus(), Bool)) {
            var b: haxe.io.Bytes = Cloud.read(file);
            if (b != null) {
                return b;
            }
        }
        try {
            return hxd.File.getBytes(PATH + "/" + file);
        } catch (var6:Dynamic) {
            tool.TraceUtils.logWithException(var6, "Could not read save file.", cast { fileName: "src/tool/File.hx", lineNumber: 91, className: "tool.File", methodName: "getBytes" });
            return null;
        }
    }

    public static function saveBytes(file: String, b: haxe.io.Bytes): Void {
        if (file != Options.FILE && file != Options.LEGACY_FILE) {
            saveSteamCloudStatus();
        }
        if ((Api.isUserLoggedIn() && Cloud.isEnabled() || cast(getSteamCloudStatus(), Bool)) && Cloud.write(file, b)) {
            return;
        }
        if (!sys.FileSystem.exists(PATH)) {
            sys.FileSystem.createDirectory(PATH);
        }
        hxd.File.saveBytes(PATH + "/" + file, b);
    }

    public static function exists(file: String): Bool {
        if (Cloud.isEnabled() && Cloud.exists(file)) {
            return true;
        }
        return hxd.File.exists(PATH + "/" + file);
    }
}
