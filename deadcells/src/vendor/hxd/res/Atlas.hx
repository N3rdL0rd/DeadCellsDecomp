package hxd.res;

class Atlas extends hxd.res.Resource {
    public var contents: haxe.ds.StringMap<Array<Dynamic>>;

    public function new(entry: hxd.fs.FileEntry) {
        super(entry);
    }

    public function getContents(): haxe.ds.StringMap<Array<Dynamic>> {
        var var73: Int;
        var file1: String;
        var tile: h2d.Tile;
        var var79: Int;
        var key: String;
        var index: Int;
        var tileX: Int;
        var tileY: Int;
        var tileW: Int;
        var tileH: Int;
        var tileDX: Int;
        var tileDY: Int;
        var origW: Int;
        var origH: Int;
        var t: h2d.Tile;
        var tl: Array<{ var height: Int; var t: h2d.Tile; var width: Int; }>;
        var line: String;
        var scale: Float;
        var file: h2d.Tile;
        var line11: Array<String>;
        var wh: Array<String>;
        var w: Null<Int>;
        var line2: String;
        var prop: Array<String>;
        var origW1: Int;
        var origH1: Int;
        var line1: String;
        var v: String;
        var var151: String;
        var parseInt2: Int;
        var vals: Array<String>;
        if (this.contents != null) {
            return this.contents;
        }
        this.contents = new haxe.ds.StringMap<Array<Dynamic>>();
        var basePath: Array<String> = this.entry.get_path().split("/");
        basePath.pop();
        var basePath1: String = basePath.join("/");
        if (basePath1.length > 0) {
            basePath1 = basePath1 + "/";
        }
        if (this.entry.getSign() == 1280590146) {
            var r: haxe.io.BytesInput = new haxe.io.BytesInput(this.entry.getBytes(), null, null);
            r.position = (@:privateAccess r.pos) + 4;
            while ((@:privateAccess r.pos) < (@:privateAccess r.totlen)) {
                var73 = r.readByte();
                if (var73 == 255) {
                    var73 = r.readUInt16();
                }
                if (var73 == 0) {
                    file1 = null;
                } else {
                    file1 = r.readString(var73, null);
                }
                if (file1 == null) {
                    break;
                }
                tile = hxd.res.Loader.currentInstance.load(basePath1 + file1).toTile();
                while ((@:privateAccess r.pos) < (@:privateAccess r.totlen)) {
                    var79 = r.readByte();
                    if (var79 == 255) {
                        var79 = r.readUInt16();
                    }
                    if (var79 == 0) {
                        key = null;
                    } else {
                        key = r.readString(var79, null);
                    }
                    if (key == null) {
                        break;
                    }
                    index = r.readUInt16();
                    tileX = r.readUInt16();
                    tileY = r.readUInt16();
                    tileW = r.readUInt16();
                    tileH = r.readUInt16();
                    tileDX = r.readUInt16();
                    tileDY = r.readUInt16();
                    origW = r.readUInt16();
                    origH = r.readUInt16();
                    t = tile.sub(tileX, tileY, tileW, tileH, tileDX, tileDY);
                    tl = cast this.contents.get(key);
                    if (tl == null) {
                        tl = ([] : Array<{ var height: Int; var t: h2d.Tile; var width: Int; }>);
                        this.contents.set(key, tl);
                    }
                    tl[index] = { t: t, width: origW, height: origH };
                }
            }
        } else {
            var lines: Array<String> = this.entry.getBytes().toString().split("\n");
            while (lines.length > 0) {
                line = StringTools.trim(lines.shift());
                if (line == "") {
                    continue;
                }
                scale = 1.0;
                file = hxd.res.Loader.currentInstance.load(basePath1 + line).toTile();
                while (lines.length > 0) {
                    if (lines[0].indexOf(":", null) < 0) {
                        break;
                    }
                    line11 = StringTools.trim(lines.shift()).split(": ");
                    if (line11[0] == "size") {
                        wh = line11[1].split(",");
                        w = Std.parseInt(wh[0]);
                        scale = file.width / cast(w, Int);
                    }
                }
                while (lines.length > 0) {
                    line2 = StringTools.trim(lines.shift());
                    if (line2 == "") {
                        break;
                    }
                    prop = line2.split(": ");
                    if (prop.length > 1) {
                        continue;
                    }
                    key = line2;
                    tileX = 0;
                    tileY = 0;
                    tileW = 0;
                    tileH = 0;
                    tileDX = 0;
                    tileDY = 0;
                    origW1 = 0;
                    origH1 = 0;
                    index = 0;
                    while (lines.length > 0) {
                        line1 = StringTools.trim(lines.shift());
                        prop = line1.split(": ");
                        if (prop.length == 1) {
                            lines.unshift(line1);
                            break;
                        }
                        v = prop[1];
                        var151 = prop[0];
                        switch (var151) {
                            case "index":
                                parseInt2 = cast(Std.parseInt(v), Int);
                                index = parseInt2;
                                if (parseInt2 >= 0) {
                                    continue;
                                }
                                index = 0;
                            case "offset":
                                vals = v.split(", ");
                                tileDX = cast(Std.parseInt(vals[0]), Int);
                                tileDY = cast(Std.parseInt(vals[1]), Int);
                            case "orig":
                                vals = v.split(", ");
                                origW1 = cast(Std.parseInt(vals[0]), Int);
                                origH1 = cast(Std.parseInt(vals[1]), Int);
                            case "rotate":
                                if (v == "true") {
                                    throw "Rotation not supported in atlas";
                                }
                                continue;
                            case "size":
                                vals = v.split(", ");
                                tileW = cast(Std.parseInt(vals[0]), Int);
                                tileH = cast(Std.parseInt(vals[1]), Int);
                            case "xy":
                                vals = v.split(", ");
                                tileX = cast(Std.parseInt(vals[0]), Int);
                                tileY = cast(Std.parseInt(vals[1]), Int);
                            default:
                                continue;
                        }
                    }
                    tileDY = origH1 - (tileH + tileDY);
                    t = file.sub(Std.int(tileX * scale), Std.int(tileY * scale), Std.int(tileW * scale), Std.int(tileH * scale), tileDX, tileDY);
                    if (scale != 1.0) {
                        t.scaleToSize(tileW, tileH);
                    }
                    tl = cast this.contents.get(key);
                    if (tl == null) {
                        tl = ([] : Array<{ var height: Int; var t: h2d.Tile; var width: Int; }>);
                        this.contents.set(key, tl);
                    }
                    tl[index] = { t: t, width: origW1, height: origH1 };
                }
            }
            var tl1: { function hasNext(): Bool; function next(): Array<Dynamic>; } = this.contents.iterator();
            while (tl1.hasNext()) {
                tl = cast tl1.next();
                if (tl.length > 1 && tl[0] == null) {
                    tl.shift();
                }
            }
        }
        return this.contents;
    }
}
