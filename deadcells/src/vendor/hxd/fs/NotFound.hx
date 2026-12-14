package hxd.fs;

class NotFound {
    public var path: String;

    public function new(path: String) {
        this.path = path;
    }

    public function toString(): String {
        return "Resource file not found '" + this.path + "'";
    }

    public function __string(): hl.Bytes {
        return (@:privateAccess this.toString().bytes);
    }
}
