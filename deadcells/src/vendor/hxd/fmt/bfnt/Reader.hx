package hxd.fmt.bfnt;

class Reader {
    public var i: haxe.io.Input;

    public function new(i: haxe.io.Input) {
        this.i = i;
    }

    public function read(resolveTile: ((String) -> h2d.Tile)): h2d.Font {
        var id: Int;
        var t: h2d.Tile;
        var glyph: h2d.Font.FontChar;
        var prevChar: Int;
        if (this.i.readString(4, null) != "BFNT" || this.i.readByte() != 0) {
            throw "Not a BFNT file!";
        }
        var font: h2d.Font = null;
        var ver: Int = this.i.readByte();
        if (ver == 1) {
            font = new h2d.Font(this.i.readString(this.i.readUInt16(), null), this.i.readInt16());
            font.tilePath = this.i.readString(this.i.readUInt16(), null);
            var tile: h2d.Tile = resolveTile(font.tilePath);
            font.tile = tile;
            font.lineHeight = this.i.readInt16();
            font.baseLine = this.i.readInt16();
            var defaultChar: Int = this.i.readInt32();
            while (true) {
                id = this.i.readInt32();
                if (id == 0) {
                    break;
                }
                t = tile.sub(this.i.readUInt16(), this.i.readUInt16(), this.i.readUInt16(), this.i.readUInt16(), this.i.readInt16(), this.i.readInt16());
                glyph = new h2d.Font.FontChar(t, this.i.readInt16());
                font.glyphs.set(id, glyph);
                if (id == defaultChar) {
                    font.defaultChar = glyph;
                }
                while (true) {
                    prevChar = this.i.readInt32();
                    if (prevChar == 0) {
                        break;
                    }
                    glyph.addKerning(prevChar, this.i.readInt16());
                }
            }
        } else {
            throw "Unknown BFNT version: " + ver;
        }
        return font;
    }
}
