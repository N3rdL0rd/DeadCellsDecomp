package h2d;

class HtmlText extends h2d.Text {
    public static var REG_SPACES: EReg = new EReg("[\r\n\t ]+", "g");
    public static var REG_HTMLENTITIES: EReg = new EReg("&([A-Za-z]+);", "g");

    public var elements: Array<h2d.Object<Dynamic>>;
    public var xPos: Int;
    public var yPos: Int;
    public var xMax: Int;
    public var xMin: Int;
    public var sizePos: Int;
    public var dropMatrix: h3d.shader.ColorMatrix;
    public var prevChar: Int;

    public function new(font: h2d.Font, parent: h2d.Object<Dynamic>) {
        this.elements = ([] : Array<h2d.Object<Dynamic>>);
        super(font, parent);
    }

    public override function draw(ctx: h2d.RenderContext): Void {
        if (this.dropShadow != null) {
            var oldX: Float = this.absX;
            var oldY: Float = this.absY;
            this.absX += this.dropShadow.dx * this.matA + this.dropShadow.dy * this.matC;
            this.absY += this.dropShadow.dx * this.matB + this.dropShadow.dy * this.matD;
            if (this.dropMatrix == null) {
                this.dropMatrix = new h3d.shader.ColorMatrix(null);
            }
            (cast super.addShader(this.dropMatrix) : h3d.shader.ColorMatrix);
            var m: h3d.Matrix = this.dropMatrix.matrix__;
            m.zero();
            m._41 = (this.dropShadow.color >> 16 & 255) / 255.0;
            m._42 = (this.dropShadow.color >> 8 & 255) / 255.0;
            m._43 = (this.dropShadow.color & 255) / 255.0;
            m._44 = this.dropShadow.alpha;
            this.glyphs.drawWith(ctx, this);
            super.removeShader(this.dropMatrix);
            this.absX = oldX;
            this.absY = oldY;
        } else {
            this.dropMatrix = null;
        }
        this.glyphs.drawWith(ctx, this);
    }

    public override function initGlyphs(text: String, rebuild: Bool = true, handleAlign: Bool = true, lines: Array<Int>): Void {
        var align: h2d.Align;
        var max: Int;
        var parse2: Xml = cast null;
        var doc: Xml = cast null;
        var e2: Xml;
        var var126: Int;
        if (rebuild) {
            this.glyphs.clear();
            for (e in this.elements) {
                if (e != null && e.parent != null) {
                    e.parent.removeChild(e);
                }
            }
            this.elements = ([] : Array<h2d.Object<Dynamic>>);
        }
        this.glyphs.setDefaultColor(this.textColor);
        this.xPos = 0;
        this.xMin = 0;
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
                this.xPos = cast(lines.shift(), Int);
                this.xMin = this.xPos;
            default:
        }
        this.yPos = 0;
        this.xMax = 0;
        this.sizePos = 0;
        this.calcYMin = 0;
        try {
            parse2 = Xml.parse(text);
            doc = parse2;
        } catch (var15:Dynamic) {
            throw 'Could not parse $text (${Std.string(var15)})';
        }
        var sizes: Array<Int> = ([] : Array<Int>);
        this.prevChar = -1;
        if (parse2.nodeType != Xml.Document && parse2.nodeType != Xml.Element) {
            throw "Bad node type, expected Element or Document but found " + (cast ((parse2.nodeType : Xml.XmlType).toString()) : String);
        }
        var e1: { function hasNext(): Bool; function next(): Xml; } = (@:privateAccess parse2.children).iterator();
        while (e1.hasNext()) {
            e2 = e1.next();
            this.buildSizes(e2, sizes);
        }
        this.prevChar = -1;
        if (doc.nodeType != Xml.Document && doc.nodeType != Xml.Element) {
            throw "Bad node type, expected Element or Document but found " + (cast ((doc.nodeType : Xml.XmlType).toString()) : String);
        }
        e1 = (@:privateAccess doc.children).iterator();
        while (e1.hasNext()) {
            e2 = e1.next();
            this.addNode(e2, this.font, rebuild, handleAlign, sizes, lines);
        }
        if (!handleAlign && !rebuild && lines != null) {
            lines.push(this.xPos);
        }
        if (this.xMax < this.xPos) {
            this.xMax = this.xPos;
        }
        var x: Int = this.xPos;
        var y: Int = this.yPos;
        this.calcXMin = this.xMin;
        this.calcWidth = this.xMax - this.xMin;
        this.calcHeight = y + this.font.lineHeight;
        if (this.font.baseLine > 0) {
            var126 = this.font.baseLine;
        } else {
            var126 = this.font.lineHeight;
        }
        this.calcSizeHeight = y + var126;
        this.calcDone = true;
    }

    public function buildSizes(e: Xml, sizes: Array<Int>): Void {
        var a: { function hasNext(): Bool; function next(): String; };
        var a1: String;
        var v: String;
        var i: h2d.Tile;
        var var65: Int;
        var child1: Xml;
        var cc: Null<Int>;
        var font2: h2d.Font;
        var var28: Int;
        var glyphs2: haxe.ds.IntMap<h2d.Font.FontChar>;
        var e1: h2d.Font.FontChar;
        var resolveChar2: h2d.Font.FontChar;
        var var96: h2d.Font.FontChar;
        var kerningOffset: Int;
        var e1Width: Int;
        var sz: Int;
        var var107: Int;
        if (e.nodeType == Xml.Element) {
            var len: Int = 0;
            var prevFont: h2d.Font = this.font;
            if (e.nodeType != Xml.Element) {
                throw "Bad node type, expected Element but found " + (cast ((e.nodeType : Xml.XmlType).toString()) : String);
            }
            var toLowerCase2: String = e.nodeName.toLowerCase();
            switch (toLowerCase2) {
                case "br":
                    len = -1;
                case "font":
                    a = e.attributes();
                    while (a.hasNext()) {
                        a1 = a.next();
                        v = e.get(a1);
                        if (a1.toLowerCase() == "face") {
                            super.set_font(this.loadFont(v));
                        }
                    }
                case "img":
                    i = this.loadImage(e.get("src"));
                    if (i == null) {
                        var65 = 8;
                    } else {
                        var65 = i.width;
                    }
                    len = var65 + this.letterSpacing;
            }
            sizes.push(len);
            if (e.nodeType != Xml.Document && e.nodeType != Xml.Element) {
                throw "Bad node type, expected Element or Document but found " + (cast ((e.nodeType : Xml.XmlType).toString()) : String);
            }
            var child: { function hasNext(): Bool; function next(): Xml; } = (@:privateAccess e.children).iterator();
            while (child.hasNext()) {
                child1 = child.next();
                this.buildSizes(child1, sizes);
            }
            super.set_font(prevFont);
        } else {
            if (e.nodeType == Xml.Document || e.nodeType == Xml.Element) {
                throw "Bad node type, unexpected " + (cast ((e.nodeType : Xml.XmlType).toString()) : String);
            }
            var text: String = this.htmlToText(e.nodeValue);
            var xp: Int = 0;
            var pchar: Int = this.prevChar;
            var textLength: Int = text.length;
            for (i1 in 0...textLength) {
                cc = text.charCodeAt(i1);
                font2 = this.font;
                var28 = cast(cc, Int);
                glyphs2 = font2.glyphs;
                e1 = font2.glyphs.get(var28);
                if (e1 == null) {
                    resolveChar2 = font2.charset.resolveChar(var28, font2.glyphs);
                    e1 = resolveChar2;
                    if (resolveChar2 == null) {
                        if (var28 != 13 && var28 != 10) {
                            var96 = font2.defaultChar;
                        } else {
                            var96 = font2.nullChar;
                        }
                        e1 = var96;
                    }
                }
                kerningOffset = e1.getKerningOffset(pchar);
                e1Width = e1.width;
                sz = kerningOffset + e1.width;
                if (cc != 10 && !this.font.charset.isBreakChar(pchar, cast(cc, Int))) {
                    var107 = xp + sz + this.letterSpacing;
                    xp = var107;
                    pchar = cast(cc, Int);
                } else {
                    sizes.push(-(xp + 1));
                    return;
                }
            }
            sizes.push(xp);
        }
    }

    public function htmlToText(t: String): String {
        t = h2d.HtmlText.REG_SPACES.replace(t, " ");
        t = h2d.HtmlText.REG_HTMLENTITIES.map(t, __anon_30510);
        return t;
    }

    public function remainingSize(sizes: Array<Int>): Int {
        var s: Int;
        var size: Int = 0;
        var sizesLength: Int = sizes.length;
        for (i in this.sizePos...sizesLength) {
            s = sizes[i];
            if (s < 0) {
                return size + (-s - 1);
            }
            size += s;
        }
        return size;
    }

    public function addNode(e: Xml, font: h2d.Font, rebuild: Bool, handleAlign: Bool, sizes: Array<Int>, lines: Array<Int>): Void {
        var align: h2d.Align;
        var a: { function hasNext(): Bool; function next(): String; };
        var a1: String;
        var v: String;
        var toLowerCase2: String;
        var glyphsCurColor: h3d.Vector;
        var charCodeAt2: Null<Int>;
        var charAt2: String;
        var var108: String;
        var charAt3: String;
        var var110: String;
        var charAt4: String;
        var var112: String;
        var charAt5: String;
        var var114: String;
        var charAt6: String;
        var var116: String;
        var charAt7: String;
        var loadFont2: h2d.Font;
        var prev: h2d.TileGroup;
        var var42: h2d.Tile;
        var glyphsCurColor2: h3d.Vector;
        var prevCurColor: h3d.Vector;
        var glyphsCurColor3: h3d.Vector;
        var glyphsCurColor4: h3d.Vector;
        var i1: h2d.Tile;
        var py: Int;
        var b: h2d.Bitmap;
        var child1: Xml;
        var glyphsCurColor5: h3d.Vector;
        var cc: Null<Int>;
        var var62: Int;
        var e1: h2d.Font.FontChar;
        var resolveChar2: h2d.Font.FontChar;
        var var209: h2d.Font.FontChar;
        var glyphs2: h2d.TileGroup;
        this.sizePos++;
        var calcLines: Bool = !handleAlign && !rebuild && lines != null;
        if (handleAlign) {
            align = this.textAlign;
        } else {
            align = h2d.Align.Left;
        }
        var var7: Int = cast e.nodeType;
        if (var7 == (cast Xml.Element : Int)) {
            var prevColor: h3d.Vector = null;
            var prevGlyphs: h2d.TileGroup = null;
            if (e.nodeType != Xml.Element) {
                throw "Bad node type, expected Element but found " + (cast ((e.nodeType : Xml.XmlType).toString()) : String);
            }
            var toLowerCase3: String = e.nodeName.toLowerCase();
            switch (toLowerCase3) {
                case "br":
                    if (this.xMax < this.xPos) {
                        this.xMax = this.xPos;
                    }
                    if (calcLines) {
                        lines.push(this.xPos);
                    }
                    switch (align) {
                        case Left:
                            this.xPos = 0;
                        case Right, Center, MultilineRight, MultilineCenter:
                            this.xPos = cast(lines.shift(), Int);
                            if (this.xPos < this.xMin) {
                                this.xMin = this.xPos;
                            }
                    }
                    this.yPos += font.lineHeight + this.lineSpacing;
                    this.prevChar = -1;
                case "font":
                    a = e.attributes();
                    while (a.hasNext()) {
                        a1 = a.next();
                        v = e.get(a1);
                        toLowerCase2 = a1.toLowerCase();
                        switch (toLowerCase2) {
                            case "color":
                                if (prevColor == null) {
                                    glyphsCurColor = this.glyphs.curColor;
                                    prevColor = new h3d.Vector(glyphsCurColor.x, glyphsCurColor.y, glyphsCurColor.z, glyphsCurColor.w);
                                }
                                charCodeAt2 = v.charCodeAt(0);
                                if (charCodeAt2 == 35 && v.length == 4) {
                                    charAt2 = v.charAt(1);
                                    var108 = "#" + charAt2;
                                    charAt3 = v.charAt(1);
                                    var110 = var108 + charAt3;
                                    charAt4 = v.charAt(2);
                                    var112 = var110 + charAt4;
                                    charAt5 = v.charAt(2);
                                    var114 = var112 + charAt5;
                                    charAt6 = v.charAt(3);
                                    var116 = var114 + charAt6;
                                    charAt7 = v.charAt(3);
                                    v = var116 + charAt7;
                                }
                                this.glyphs.setDefaultColor(cast(Std.parseInt("0x" + v.substr(1, null)), Int));
                            case "face":
                                loadFont2 = this.loadFont(v);
                                font = loadFont2;
                                if (prevGlyphs == null) {
                                    prevGlyphs = this.glyphs;
                                }
                                prev = this.glyphs;
                                if (font == null) {
                                    var42 = null;
                                } else {
                                    var42 = loadFont2.tile;
                                }
                                this.glyphs = new h2d.TileGroup(var42, this);
                                glyphsCurColor2 = this.glyphs.curColor;
                                prevCurColor = prev.curColor;
                                glyphsCurColor2.x = prevCurColor.x;
                                glyphsCurColor2.y = prevCurColor.y;
                                glyphsCurColor2.z = prevCurColor.z;
                                glyphsCurColor2.w = prevCurColor.w;
                                this.elements.push(this.glyphs);
                            case "opacity":
                                if (prevColor == null) {
                                    glyphsCurColor3 = this.glyphs.curColor;
                                    prevColor = new h3d.Vector(glyphsCurColor3.x, glyphsCurColor3.y, glyphsCurColor3.z, glyphsCurColor3.w);
                                }
                                glyphsCurColor4 = this.glyphs.curColor;
                                glyphsCurColor4.w *= Std.parseFloat(v);
                            default:
                                continue;
                        }
                    }
                case "img":
                    i1 = this.loadImage(e.get("src"));
                    if (i1 == null) {
                        i1 = h2d.Tile.fromColor(16711935, 8, 8, null, null);
                    }
                    if (this.realMaxWidth >= 0.0) {
                        var7 = this.xPos + i1.width + this.letterSpacing + this.remainingSize(sizes);
                        if (this.realMaxWidth < var7 && this.xPos > 0) {
                            if (this.xMax < this.xPos) {
                                this.xMax = this.xPos;
                            }
                            this.xPos = 0;
                            this.yPos += font.lineHeight + this.lineSpacing;
                        }
                    }
                    py = this.yPos + font.baseLine - i1.height;
                    if (py + i1.dy < this.calcYMin) {
                        this.calcYMin = py + i1.dy;
                    }
                    if (rebuild) {
                        b = new h2d.Bitmap(i1, this);
                        b.posChanged = true;
                        b.x = this.xPos;
                        b.posChanged = true;
                        b.y = py;
                        this.elements.push(b);
                    }
                    this.xPos += i1.width + this.letterSpacing;
            }
            if (e.nodeType != Xml.Document && e.nodeType != Xml.Element) {
                throw "Bad node type, expected Element or Document but found " + (cast ((e.nodeType : Xml.XmlType).toString()) : String);
            }
            var child: { function hasNext(): Bool; function next(): Xml; } = (@:privateAccess e.children).iterator();
            while (child.hasNext()) {
                child1 = child.next();
                this.addNode(child1, font, rebuild, handleAlign, sizes, lines);
            }
            if (prevGlyphs != null) {
                this.glyphs = prevGlyphs;
            }
            if (prevColor != null) {
                glyphsCurColor5 = this.glyphs.curColor;
                glyphsCurColor5.x = prevColor.x;
                glyphsCurColor5.y = prevColor.y;
                glyphsCurColor5.z = prevColor.z;
                glyphsCurColor5.w = prevColor.w;
            }
        } else {
            if (e.nodeType == Xml.Document || e.nodeType == Xml.Element) {
                throw "Bad node type, unexpected " + (cast ((e.nodeType : Xml.XmlType).toString()) : String);
            }
            var t: String = super.splitText(this.htmlToText(e.nodeValue), this.xPos, this.remainingSize(sizes));
            var dy: Int = this.font.baseLine - font.baseLine;
            var tLength: Int = t.length;
            for (i in 0...tLength) {
                cc = t.charCodeAt(i);
                var62 = cast(cc, Int);
                e1 = font.glyphs.get(var62);
                if (e1 == null) {
                    resolveChar2 = font.charset.resolveChar(var62, font.glyphs);
                    e1 = resolveChar2;
                    if (resolveChar2 == null) {
                        if (var62 != 13 && var62 != 10) {
                            var209 = font.defaultChar;
                        } else {
                            var209 = font.nullChar;
                        }
                        e1 = var209;
                    }
                }
                if (cc == 10) {
                    if (this.xMax < this.xPos) {
                        this.xMax = this.xPos;
                    }
                    if (calcLines) {
                        lines.push(this.xPos);
                    }
                    switch (align) {
                        case Left:
                            this.xPos = 0;
                        case Right, Center, MultilineRight, MultilineCenter:
                            this.xPos = cast(lines.shift(), Int);
                            if (this.xPos < this.xMin) {
                                this.xMin = this.xPos;
                            }
                    }
                    this.yPos += font.lineHeight + this.lineSpacing;
                    this.prevChar = -1;
                } else {
                    if (e1 != null) {
                        this.xPos += e1.getKerningOffset(this.prevChar);
                        if (rebuild) {
                            glyphs2 = this.glyphs;
                            glyphs2.content.add(this.xPos, this.yPos + dy, glyphs2.curColor.x, glyphs2.curColor.y, glyphs2.curColor.z, glyphs2.curColor.w, e1.t);
                        }
                        if (this.yPos == 0 && e1.t.dy + dy < this.calcYMin) {
                            this.calcYMin = e1.t.dy + dy;
                        }
                        this.xPos += e1.width + this.letterSpacing;
                    }
                    this.prevChar = cast(cc, Int);
                }
            }
        }
    }

    public override function set_textColor(c: Int): Int {
        if (this.textColor == c) {
            return c;
        }
        this.textColor = c;
        super.rebuild();
        return c;
    }

    public override function getBoundsRec(relativeTo: h2d.Object<Dynamic>, out: h2d.col.Bounds, forSize: Bool): Void {
        if (forSize) {
            for (i in this.elements) {
                if (Std.is(i, h2d.Bitmap)) {
                    i.set_visible(false);
                }
            }
        }
        super.getBoundsRec(relativeTo, out, forSize);
        if (forSize) {
            for (i in this.elements) {
                i.set_visible(true);
            }
        }
    }

    public dynamic function loadFont(name: String): h2d.Font {
        return this.font;
    }

    public dynamic function loadImage(url: String): h2d.Tile {
        return null;
    }

    public static function __anon_30510(r: EReg): String {
        var toLowerCase2: String = r.matched(1).toLowerCase();
        switch (toLowerCase2) {
            case "gt":
                return ">";
            case "lt":
                return "<";
            case "nbsp":
                return String.fromCharCode(160);
            default:
                return r.matched(0);
        }
    }
}
