package h2d;

class Font {
    public var name: String;
    public var size: Int;
    public var baseLine: Int;
    public var lineHeight: Int;
    public var tile: h2d.Tile;
    public var tilePath: String;
    public var charset: hxd.Charset<h2d.Font.FontChar>;
    public var glyphs: haxe.ds.IntMap<h2d.Font.FontChar>;
    public var nullChar: h2d.Font.FontChar;
    public var defaultChar: h2d.Font.FontChar;
    public var initSize: Int;

    public function new(name: String, size: Int) {
        this.name = name;
        this.size = size;
        this.initSize = size;
        this.glyphs = new haxe.ds.IntMap<h2d.Font.FontChar>();
        var tile: h2d.Tile = new h2d.Tile(null, 0, 0, 0, 0);
        this.defaultChar = this.nullChar = new h2d.Font.FontChar(tile, 0);
        this.charset = hxd.Charset.getDefault();
        if (name != null) {
            this.tilePath = haxe.io.Path.withExtension(name, "png");
        }
    }

    public function hasChar(code: Int): Bool {
        return this.glyphs.get(code) != null;
    }
}

class Kerning {
    public var prevChar: Int;
    public var offset: Int;
    public var next: h2d.Font.Kerning;

    public function new(c: Int, o: Int) {
        this.prevChar = c;
        this.offset = o;
    }
}

class FontChar {
    public var t: h2d.Tile;
    public var width: Int;
    public var kerning: h2d.Font.Kerning;

    public function new(t: h2d.Tile, w: Int) {
        this.t = t;
        this.width = w;
    }

    public function addKerning(prevChar: Int, offset: Int): Void {
        var k: h2d.Font.Kerning = new h2d.Font.Kerning(prevChar, offset);
        k.next = this.kerning;
        this.kerning = k;
    }

    public function getKerningOffset(prevChar: Int): Int {
        var k: h2d.Font.Kerning = this.kerning;
        while (k != null) {
            if (k.prevChar == prevChar) {
                return k.offset;
            }
            k = k.next;
        }
        return 0;
    }
}
