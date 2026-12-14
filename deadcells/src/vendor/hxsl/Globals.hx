package hxsl;

class Globals {
    public static var ALL: Array<String>;
    public static var MAP: haxe.ds.StringMap<Int>;

    public var map: haxe.ds.IntMap<Dynamic>;
    public var channels: Array<h3d.mat.Texture>;
    public var maxChannels: Int;

    public function new() {
        this.channels = ([] : Array<h3d.mat.Texture>);
        this.map = new haxe.ds.IntMap<Dynamic>();
    }

    public static function allocID(path: String): Null<Int> {
        if (hxsl.Globals.MAP == null) {
            hxsl.Globals.MAP = new haxe.ds.StringMap<Int>();
            hxsl.Globals.ALL = ([] : Array<String>);
        }
        var id: Null<Int> = hxsl.Globals.MAP.get(path);
        if (id == null) {
            id = hxsl.Globals.ALL.length;
            hxsl.Globals.ALL.push(path);
            hxsl.Globals.MAP.set(path, id);
        }
        return id;
    }

    public function set(path: String, v: Dynamic): Void {
        this.map.set(cast(hxsl.Globals.allocID(path), Int), v);
    }

    public function allocChannelID(t: h3d.mat.Texture): Int {
        var i: Int;
        var maxChannels2: Int = this.maxChannels;
        for (i in 0...maxChannels2) {
            if (this.channels[i] == t) {
                return i;
            }
        }
        if (this.maxChannels == 1 << hxsl.Ast.Tools.MAX_CHANNELS_BITS) {
            throw "Too many unique channels";
        }
        i = this.maxChannels;
        this.maxChannels = i + 1;
        this.channels[i] = t;
        return i;
    }
}
