package hxd.res;

class Resource {
    public static var LIVE_UPDATE: Bool = false;

    public var entry: hxd.fs.FileEntry;

    public function new(entry: hxd.fs.FileEntry) {
        this.entry = entry;
    }

    public function toString(): String {
        return this.entry.get_path();
    }

    public function watch(onChanged: (Void -> Void)): Void {
        if (hxd.res.Resource.LIVE_UPDATE) {
            this.entry.watch(onChanged);
        }
    }

    public function __string(): hl.Bytes {
        return (@:privateAccess this.toString().bytes);
    }
}
