package h2d;

class Text extends h2d.Drawable {
    public var font: h2d.Font;
    public var text: String;
    public var textColor: Int;
    public var maxWidth: Null<Float>;
    public var dropShadow: { var alpha: Float; var color: Int; var dx: Float; var dy: Float; };
    public var textWidth: Int;
    public var textHeight: Int;
    public var textAlign: h2d.Align;
    public var letterSpacing: Int;
    public var lineSpacing: Int;
    public var glyphs: h2d.TileGroup;
    public var calcDone: Bool;
    public var calcXMin: Int;
    public var calcYMin: Int;
    public var calcWidth: Int;
    public var calcHeight: Int;
    public var calcSizeHeight: Int;
    public var constraintWidth: Float;
    public var realMaxWidth: Float;

    public function new(font: h2d.Font, parent: h2d.Object<Dynamic>) {
        this.realMaxWidth = -1.0;
        this.constraintWidth = -1.0;
        super(parent);
        this.set_font(font);
        this.set_textAlign(h2d.Align.Left);
        this.set_letterSpacing(1);
        this.set_lineSpacing(0);
        this.set_text("");
        this.set_textColor(16777215);
    }

    public function set_font(font: h2d.Font): h2d.Font {
        var var6: h2d.Tile;
        if (this.font == font) {
            return font;
        }
        this.font = font;
        if (this.glyphs != null) {
            var glyphs2: h2d.TileGroup = this.glyphs;
            if (glyphs2 != null && glyphs2.parent != null) {
                glyphs2.parent.removeChild(glyphs2);
            }
        }
        if (font == null) {
            var6 = null;
        } else {
            var6 = font.tile;
        }
        this.glyphs = new h2d.TileGroup(var6, this);
        this.glyphs.set_visible(false);
        this.rebuild();
        return font;
    }

    public function set_textAlign(a: h2d.Align): h2d.Align {
        if (this.textAlign == a) {
            return a;
        }
        this.textAlign = a;
        this.rebuild();
        return a;
    }

    public function set_letterSpacing(s: Int): Int {
        if (this.letterSpacing == s) {
            return s;
        }
        this.letterSpacing = s;
        this.rebuild();
        return s;
    }

    public function set_lineSpacing(s: Int): Int {
        if (this.lineSpacing == s) {
            return s;
        }
        this.lineSpacing = s;
        this.rebuild();
        return s;
    }

    public override function constraintSize(width: Float, height: Float): Void {
        this.constraintWidth = width;
        this.updateConstraint();
    }

    public override function onAdd(): Void {
        super.onAdd();
        this.rebuild();
    }

    public override function draw(ctx: h2d.RenderContext): Void {
        if (this.glyphs == null) {
            super.emitTile(ctx, h2d.Tile.fromColor(16711935, 16, 16, null, null));
            return;
        }
        if (!this.calcDone) {
            this.initGlyphs(this.text, false, true, null);
        }
        if (this.dropShadow != null) {
            var oldX: Float = this.absX;
            var oldY: Float = this.absY;
            this.absX += this.dropShadow.dx * this.matA + this.dropShadow.dy * this.matC;
            this.absY += this.dropShadow.dx * this.matB + this.dropShadow.dy * this.matD;
            var oldR: Float = this.color.x;
            var oldG: Float = this.color.y;
            var oldB: Float = this.color.z;
            var oldA: Float = this.color.w;
            var color2: h3d.Vector = this.color;
            var dropShadowColor: Int = this.dropShadow.color;
            color2.x = (dropShadowColor >> 16 & 255) / 255.0;
            color2.y = (dropShadowColor >> 8 & 255) / 255.0;
            color2.z = (dropShadowColor & 255) / 255.0;
            color2.w = (dropShadowColor >>> 24) / 255.0;
            this.color.w = this.dropShadow.alpha * oldA;
            this.glyphs.drawWith(ctx, this);
            this.absX = oldX;
            this.absY = oldY;
            var color3: h3d.Vector = this.color;
            color3.x = oldR;
            color3.y = oldG;
            color3.z = oldB;
            color3.w = oldA;
        }
        this.glyphs.drawWith(ctx, this);
    }

    public function set_text(t: String): String {
        var var2: String = (t == null ? "null" : t);
        if (var2 == this.text) {
            return var2;
        }
        this.text = var2;
        this.rebuild();
        return var2;
    }

    public function rebuild(): Void {
        this.calcDone = false;
        if (this.allocated && this.text != null && this.font != null) {
            this.initGlyphs(this.text, true, true, null);
        }
        if (this.parentContainer != null) {
            this.parentContainer.contentChanged(this);
        }
    }

    public function calcTextWidth(text: String): Int {
        if (this.calcDone) {
            var ow: Int = this.calcWidth;
            var oh: Int = this.calcHeight;
            var osh: Int = this.calcSizeHeight;
            var ox: Int = this.calcXMin;
            var oy: Int = this.calcYMin;
            this.initGlyphs(text, false, true, null);
            var w: Int = this.calcWidth;
            this.calcWidth = ow;
            this.calcHeight = oh;
            this.calcSizeHeight = osh;
            this.calcXMin = ox;
            this.calcYMin = oy;
            return w;
        }
        this.initGlyphs(text, false, true, null);
        this.calcDone = false;
        return this.calcWidth;
    }

    public function splitText(text: String, leftMargin: Int = 0, afterData: Int = 0): String {
        var cc: Null<Int>;
        var font2: h2d.Font;
        var var19: Int;
        var glyphs2: haxe.ds.IntMap<h2d.Font.FontChar>;
        var var26: h2d.Font.FontChar;
        var resolveChar2: h2d.Font.FontChar;
        var var46: h2d.Font.FontChar;
        var e: h2d.Font.FontChar;
        var newline: Bool;
        var eWidth: Int;
        var kerningOffset: Int;
        var esize: Int;
        var charsetIsBreakChar: Bool;
        var size: Int;
        var k: Int;
        var max: Int;
        var prevChar1: Null<Int>;
        var breakFound: Bool;
        var var36: Int;
        var cc1: Null<Int>;
        var charsetIsBreakChar2: Bool;
        var font3: h2d.Font;
        var var67: Int;
        var resolveChar3: h2d.Font.FontChar;
        var var74: h2d.Font.FontChar;
        var var80: Int;
        if (this.realMaxWidth < 0.0) {
            return text;
        }
        var lines: Array<String> = ([] : Array<String>);
        var restPos: Int = 0;
        var x: Int = leftMargin;
        var prevChar: Int = -1;
        var textLength: Int = text.length;
        for (i in 0...textLength) {
            cc = text.charCodeAt(i);
            font2 = this.font;
            var19 = cast(cc, Int);
            glyphs2 = font2.glyphs;
            var26 = font2.glyphs.get(var19);
            if (var26 == null) {
                resolveChar2 = font2.charset.resolveChar(var19, font2.glyphs);
                var26 = resolveChar2;
                if (resolveChar2 == null) {
                    if (var19 != 13 && var19 != 10) {
                        var46 = font2.defaultChar;
                    } else {
                        var46 = font2.nullChar;
                    }
                    var26 = var46;
                }
            }
            e = var26;
            newline = cc == 10;
            eWidth = e.width;
            kerningOffset = e.getKerningOffset(prevChar);
            esize = eWidth + kerningOffset;
            charsetIsBreakChar = this.font.charset.isBreakChar(prevChar, cast(cc, Int));
            if (charsetIsBreakChar) {
                if (lines.length == 0 && leftMargin > 0 && this.realMaxWidth < x) {
                    lines.push("");
                    x -= leftMargin;
                }
                size = x + esize + this.letterSpacing;
                k = i + 1;
                max = text.length;
                prevChar1 = cc;
                breakFound = false;
                while (true) {
                    if (!(this.realMaxWidth >= size)) {
                        break;
                    }
                    if (k >= max) {
                        break;
                    }
                    var36 = k;
                    k++;
                    cc1 = text.charCodeAt(var36);
                    charsetIsBreakChar2 = this.font.charset.isBreakChar(cast(prevChar1, Int), cast(cc1, Int));
                    if (!charsetIsBreakChar2 && cc1 != 10) {
                        font3 = this.font;
                        var67 = cast(cc1, Int);
                        e = font3.glyphs.get(var67);
                        if (e == null) {
                            resolveChar3 = font3.charset.resolveChar(var67, font3.glyphs);
                            e = resolveChar3;
                            if (resolveChar3 == null) {
                                if (var67 != 13 && var67 != 10) {
                                    var74 = font3.defaultChar;
                                } else {
                                    var74 = font3.nullChar;
                                }
                                e = var74;
                            }
                        }
                        var80 = size + e.width + this.letterSpacing + e.getKerningOffset(cast(prevChar1, Int));
                        size = var80;
                        prevChar1 = cc1;
                    } else {
                        breakFound = true;
                        break;
                    }
                }
                if (this.realMaxWidth < size || !breakFound && this.realMaxWidth < size + afterData) {
                    newline = true;
                    lines.push(text.substr(restPos, i - restPos));
                    if (this.font.charset.isSpace(cast(cc, Int))) {
                        e = null;
                        restPos = i + 1;
                        if (leftMargin > 0 && restPos == text.length) {
                            lines.push("");
                        }
                    } else {
                        restPos = i;
                    }
                }
            }
            if (newline) {
                x = 0;
            }
            if (e != null) {
                x += esize + this.letterSpacing;
            }
            prevChar = cast(cc, Int);
        }
        if (restPos < text.length) {
            if (lines.length == 0 && leftMargin > 0 && this.realMaxWidth < x + afterData - this.letterSpacing) {
                lines.push("");
            }
            lines.push(text.substr(restPos, text.length - restPos));
        }
        return lines.join("\n");
    }

    public function initGlyphs(text: String, rebuild: Bool = true, handleAlign: Bool = true, lines: Array<Int>): Void {
        var align: h2d.Align;
        var max: Int;
        var cc: Null<Int>;
        var font2: h2d.Font;
        var var28: Int;
        var glyphs2: haxe.ds.IntMap<h2d.Font.FontChar>;
        var e: h2d.Font.FontChar;
        var resolveChar2: h2d.Font.FontChar;
        var var80: h2d.Font.FontChar;
        var offs: Int;
        var eWidth: Int;
        var esize: Int;
        var shift2: Int;
        var glyphs3: h2d.TileGroup;
        var var111: Int;
        if (rebuild) {
            this.glyphs.clear();
        }
        var x: Int = 0;
        var y: Int = 0;
        var xMax: Int = 0;
        var xMin: Int = 0;
        var prevChar: Int = -1;
        if (handleAlign) {
            align = this.textAlign;
        } else {
            align = h2d.Align.Left;
        }
        switch (align) {
            case Right, Center, MultilineRight, MultilineCenter:
                lines = ([] : Array<Int>);
                this.initGlyphs(text, false, false, lines);
                if (align != h2d.Align.MultilineCenter && align != h2d.Align.MultilineRight) {
                    if (this.realMaxWidth < 0.0) {
                        max = 0;
                    } else {
                        max = Std.int(this.realMaxWidth);
                    }
                } else {
                    max = this.calcWidth;
                }
                var k: Int = (align != h2d.Align.Center && align != h2d.Align.MultilineCenter ? 0 : 1);
                var linesLength: Int = lines.length;
                for (i in 0...linesLength) {
                    lines[i] = max - lines[i] >> k;
                }
                x = cast(lines.shift(), Int);
                xMin = x;
            default:
        }
        var var72: Int = this.font.lineHeight + this.lineSpacing;
        var calcLines: Bool = !handleAlign && !rebuild && lines != null;
        var yMin: Int = 0;
        var t: String = this.splitText(text);
        var tLength: Int = t.length;
        for (i in 0...tLength) {
            cc = t.charCodeAt(i);
            font2 = this.font;
            var28 = cast(cc, Int);
            glyphs2 = font2.glyphs;
            e = font2.glyphs.get(var28);
            if (e == null) {
                resolveChar2 = font2.charset.resolveChar(var28, font2.glyphs);
                e = resolveChar2;
                if (resolveChar2 == null) {
                    if (var28 != 13 && var28 != 10) {
                        var80 = font2.defaultChar;
                    } else {
                        var80 = font2.nullChar;
                    }
                    e = var80;
                }
            }
            offs = e.getKerningOffset(prevChar);
            eWidth = e.width;
            esize = e.width + offs;
            if (cc == 10) {
                if (xMax < x) {
                    xMax = x;
                }
                if (calcLines) {
                    lines.push(x);
                }
                switch (align) {
                    case Left:
                        x = 0;
                    case Right, Center, MultilineRight, MultilineCenter:
                        shift2 = cast(lines.shift(), Int);
                        x = shift2;
                        if (x < xMin) {
                            xMin = shift2;
                        }
                }
                y += var72;
                prevChar = -1;
            } else {
                if (e != null) {
                    if (rebuild) {
                        glyphs3 = this.glyphs;
                        glyphs3.content.add(x + offs, y, glyphs3.curColor.x, glyphs3.curColor.y, glyphs3.curColor.z, glyphs3.curColor.w, e.t);
                    }
                    if (y == 0 && e.t.dy < yMin) {
                        yMin = e.t.dy;
                    }
                    x += esize + this.letterSpacing;
                }
                prevChar = cast(cc, Int);
            }
        }
        if (calcLines) {
            lines.push(x);
        }
        if (xMax < x) {
            xMax = x;
        }
        this.calcXMin = xMin;
        this.calcYMin = yMin;
        this.calcWidth = xMax - xMin;
        this.calcHeight = y + this.font.lineHeight;
        if (this.font.baseLine > 0) {
            var111 = this.font.baseLine;
        } else {
            var111 = this.font.lineHeight;
        }
        this.calcSizeHeight = y + var111;
        this.calcDone = true;
    }

    public function get_textHeight(): Int {
        if (!this.calcDone) {
            this.initGlyphs(this.text, false, true, null);
        }
        return this.calcHeight;
    }

    public function get_textWidth(): Int {
        if (!this.calcDone) {
            this.initGlyphs(this.text, false, true, null);
        }
        return this.calcWidth;
    }

    public function set_maxWidth(w: Null<Float>): Null<Float> {
        if (this.maxWidth == w) {
            return w;
        }
        this.maxWidth = w;
        this.updateConstraint();
        return w;
    }

    public function updateConstraint(): Void {
        var maxWidth2: Float;
        var constraintWidth2: Float;
        var var6: Float;
        var old: Float = this.realMaxWidth;
        if (this.maxWidth == null) {
            this.realMaxWidth = this.constraintWidth;
        } else {
            if (this.constraintWidth < 0.0) {
                this.realMaxWidth = cast(this.maxWidth, Float);
            } else {
                maxWidth2 = cast(this.maxWidth, Float);
                constraintWidth2 = this.constraintWidth;
                if (constraintWidth2 < maxWidth2) {
                    var6 = constraintWidth2;
                } else {
                    var6 = maxWidth2;
                }
                this.realMaxWidth = var6;
            }
        }
        if (this.realMaxWidth != old) {
            this.rebuild();
        }
    }

    public function set_textColor(c: Int): Int {
        if (this.textColor == c) {
            return c;
        }
        this.textColor = c;
        var a: Float = this.color.w;
        var color2: h3d.Vector = this.color;
        color2.x = (c >> 16 & 255) / 255.0;
        color2.y = (c >> 8 & 255) / 255.0;
        color2.z = (c & 255) / 255.0;
        color2.w = (c >>> 24) / 255.0;
        this.color.w = a;
        return c;
    }

    public override function getBoundsRec(relativeTo: h2d.Object<Dynamic>, out: h2d.col.Bounds, forSize: Bool): Void {
        var x: Int;
        var y: Int;
        var w: Float;
        var h: Int;
        var var21: Int;
        var var25: Float;
        super.getBoundsRec(relativeTo, out, forSize);
        if (!this.calcDone) {
            this.initGlyphs(this.text, false, true, null);
        }
        if (forSize) {
            x = this.calcXMin;
            y = 0;
            w = this.calcWidth;
            h = this.calcSizeHeight;
        } else {
            if (this.realMaxWidth >= 0.0) {
                var21 = 0;
            } else {
                var21 = this.calcXMin;
            }
            x = var21;
            y = this.calcYMin;
            if (this.realMaxWidth >= 0.0) {
                var25 = this.realMaxWidth;
            } else {
                var25 = this.calcWidth;
            }
            w = var25;
            h = this.calcHeight - this.calcYMin;
        }
        super.addBounds(relativeTo, out, x, y, w, h);
    }
}
