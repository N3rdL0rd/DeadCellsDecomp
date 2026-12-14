package h2d;

class Flow extends h2d.Object<h2d.TileGroup.ScaleGrid> {
    public var tmpBounds: h2d.col.Bounds;
    public var needReflow: Bool;
    public var horizontalAlign: h2d.FlowAlign;
    public var verticalAlign: h2d.FlowAlign;
    public var minWidth: Null<Int>;
    public var minHeight: Null<Int>;
    public var maxWidth: Null<Int>;
    public var maxHeight: Null<Int>;
    public var lineHeight: Null<Int>;
    public var colWidth: Null<Int>;
    public var overflow: Bool;
    public var paddingLeft: Int;
    public var paddingRight: Int;
    public var paddingTop: Int;
    public var paddingBottom: Int;
    public var horizontalSpacing: Int;
    public var verticalSpacing: Int;
    public var enableInteractive: Bool;
    public var interactive: h2d.Interactive;
    public var backgroundTile: h2d.Tile;
    public var borderWidth: Int;
    public var borderHeight: Int;
    public var isVertical: Bool;
    public var isInline: Bool;
    public var debug: Bool;
    public var multiline: Bool;
    public var background: h2d.TileGroup.ScaleGrid;
    public var debugGraphics: h2d.Graphics;
    public var properties: Array<h2d.Flow.FlowProperties>;
    public var calculatedWidth: Float;
    public var calculatedHeight: Float;
    public var constraintWidth: Float;
    public var constraintHeight: Float;
    public var realMaxWidth: Float;
    public var realMaxHeight: Float;

    public function new(parent: h2d.Object<Dynamic>) {
        this.realMaxHeight = -1.0;
        this.realMaxWidth = -1.0;
        this.constraintHeight = -1.0;
        this.constraintWidth = -1.0;
        this.calculatedHeight = 0.0;
        this.calculatedWidth = 0.0;
        this.properties = ([] : Array<h2d.Flow.FlowProperties>);
        this.multiline = false;
        this.isInline = true;
        this.borderHeight = 0;
        this.borderWidth = 0;
        this.verticalSpacing = 0;
        this.horizontalSpacing = 0;
        this.paddingBottom = 0;
        this.paddingTop = 0;
        this.paddingRight = 0;
        this.paddingLeft = 0;
        this.overflow = false;
        this.needReflow = true;
        this.tmpBounds = new h2d.col.Bounds();
        super(parent);
    }

    public function getProperties(e: h2d.Object<Dynamic>): h2d.Flow.FlowProperties {
        this.set_needReflow(true);
        return this.properties[super.getChildIndex(e)];
    }

    public function set_isVertical(v: Bool): Bool {
        if (this.isVertical == v) {
            return v;
        }
        this.set_needReflow(true);
        this.isVertical = v;
        return v;
    }

    public function set_horizontalAlign(v: h2d.FlowAlign): h2d.FlowAlign {
        if (this.horizontalAlign == v) {
            return v;
        }
        this.set_needReflow(true);
        this.horizontalAlign = v;
        return v;
    }

    public function set_verticalAlign(v: h2d.FlowAlign): h2d.FlowAlign {
        if (this.verticalAlign == v) {
            return v;
        }
        this.set_needReflow(true);
        this.verticalAlign = v;
        return v;
    }

    public function set_overflow(v: Bool): Bool {
        if (this.overflow == v) {
            return v;
        }
        this.set_needReflow(true);
        this.overflow = v;
        return v;
    }

    public function set_multiline(v: Bool): Bool {
        if (this.multiline == v) {
            return v;
        }
        this.set_needReflow(true);
        this.multiline = v;
        return v;
    }

    public function set_needReflow(v: Bool): Bool {
        if (this.needReflow == v) {
            return v;
        }
        if (v && this.parentContainer != null) {
            this.parentContainer.contentChanged(this);
        }
        this.needReflow = v;
        return v;
    }

    public function set_lineHeight(v: Null<Int>): Null<Int> {
        if (this.lineHeight == v) {
            return v;
        }
        this.set_needReflow(true);
        this.lineHeight = v;
        return v;
    }

    public function set_padding(v: Int): Int {
        this.set_paddingLeft(v);
        this.set_paddingTop(v);
        this.set_paddingRight(v);
        this.set_paddingBottom(v);
        return v;
    }

    public function get_outerWidth(): Int {
        if (this.needReflow) {
            this.reflow();
        }
        return Math.ceil(this.calculatedWidth);
    }

    public function get_outerHeight(): Int {
        if (this.needReflow) {
            this.reflow();
        }
        return Math.ceil(this.calculatedHeight);
    }

    public function get_innerWidth(): Int {
        if (this.needReflow) {
            this.reflow();
        }
        return Math.ceil(this.calculatedWidth) - (this.paddingLeft + this.paddingRight + this.borderWidth * 2);
    }

    public function get_innerHeight(): Int {
        if (this.needReflow) {
            this.reflow();
        }
        return Math.ceil(this.calculatedHeight) - (this.paddingTop + this.paddingBottom + this.borderHeight * 2);
    }

    public function set_paddingLeft(v: Int): Int {
        if (this.paddingLeft == v) {
            return v;
        }
        this.set_needReflow(true);
        this.paddingLeft = v;
        return v;
    }

    public function set_paddingRight(v: Int): Int {
        if (this.paddingRight == v) {
            return v;
        }
        this.set_needReflow(true);
        this.paddingRight = v;
        return v;
    }

    public function set_paddingTop(v: Int): Int {
        if (this.paddingTop == v) {
            return v;
        }
        this.set_needReflow(true);
        this.paddingTop = v;
        return v;
    }

    public function set_paddingBottom(v: Int): Int {
        if (this.paddingBottom == v) {
            return v;
        }
        this.set_needReflow(true);
        this.paddingBottom = v;
        return v;
    }

    public override function constraintSize(width: Float, height: Float): Void {
        this.constraintWidth = width;
        this.constraintHeight = height;
        this.updateConstraint();
    }

    public override function contentChanged(s: h2d.Object<Dynamic>): Void {
        while (s.parent != this) {
            s = s.parent;
        }
        if (this.getProperties(s).isAbsolute) {
            return;
        }
        this.set_needReflow(true);
        if (this.parentContainer != null) {
            this.parentContainer.contentChanged(this);
        }
    }

    public function addSpacing(v: Int): Void {
        var var17: h2d.Flow.FlowProperties;
        var var28: h2d.Flow.FlowProperties;
        var last: Int = this.properties.length - 1;
        while (last >= 0) {
            if (!this.properties[last].isAbsolute) {
                break;
            }
            last--;
        }
        if (this.isVertical) {
            if (last >= 0) {
                var17 = this.properties[last];
                var17.paddingBottom += v;
            } else {
                this.set_paddingTop(this.paddingTop + v);
            }
        } else {
            if (last >= 0) {
                var28 = this.properties[last];
                var28.paddingRight += v;
            } else {
                this.set_paddingLeft(this.paddingLeft + v);
            }
        }
    }

    public override function getBoundsRec(relativeTo: h2d.Object<Dynamic>, out: h2d.col.Bounds, forSize: Bool): Void {
        if (this.needReflow) {
            this.reflow();
        }
        if (forSize) {
            if (!this.isInline) {
                super.getBoundsRec(relativeTo, out, true);
            }
            if (this.calculatedWidth != 0.0) {
                super.addBounds(relativeTo, out, 0.0, 0.0, this.calculatedWidth, this.calculatedHeight);
            }
        } else {
            super.getBoundsRec(relativeTo, out, forSize);
        }
    }

    public override function setParentContainer(c: h2d.Object<Dynamic>): Void {
        this.parentContainer = c;
    }

    public override function addChildAt(s: h2d.Object<Dynamic>, pos: Int): Void {
        if (this.background != null) {
            pos++;
        }
        var fp: h2d.Flow.FlowProperties = this.getProperties(s);
        super.addChildAt(s, pos);
        if (fp == null) {
            fp = new h2d.Flow.FlowProperties(s);
        } else {
            this.properties.remove(fp);
        }
        this.properties.insert(pos, fp);
        this.set_needReflow(true);
        s.setParentContainer(this);
    }

    public override function removeChild(s: h2d.Object<Dynamic>): Void {
        var index: Int = super.getChildIndex(s);
        super.removeChild(s);
        if (index >= 0) {
            this.set_needReflow(true);
            this.properties.splice(index, 1);
            s.constraintSize(-1.0, -1.0);
        }
        if (s != null) {
            if (s == this.background) {
                this.set_backgroundTile(null);
            }
            if (s == this.interactive) {
                this.set_enableInteractive(false);
            }
        }
    }

    public override function removeChildren(): Void {
        var c: h2d.Object<Dynamic>;
        var k: Int = 0;
        while (k < this.children.length) {
            c = this.children[k];
            if (c != this.background && c != this.interactive) {
                this.removeChild(c);
            } else {
                k++;
            }
        }
    }

    public override function sync(ctx: h2d.RenderContext): Void {
        if (this.needReflow) {
            this.reflow();
        }
        super.sync(ctx);
    }

    public function set_maxWidth(w: Null<Int>): Null<Int> {
        if (this.maxWidth == w) {
            return w;
        }
        this.maxWidth = w;
        this.updateConstraint();
        return w;
    }

    public function set_maxHeight(h: Null<Int>): Null<Int> {
        if (this.maxHeight == h) {
            return h;
        }
        this.maxHeight = h;
        this.updateConstraint();
        return h;
    }

    public function updateConstraint(): Void {
        var var5: Float;
        var maxWidth2: Float;
        var constraintWidth2: Float;
        var var9: Float;
        var var21: Float;
        var maxHeight2: Float;
        var constraintHeight2: Float;
        var var10: Float;
        var oldW: Float = this.realMaxWidth;
        var oldH: Float = this.realMaxHeight;
        if (this.maxWidth == null) {
            var5 = this.constraintWidth;
        } else {
            if (this.constraintWidth < 0.0) {
                var5 = cast(this.maxWidth, Int);
            } else {
                maxWidth2 = cast(this.maxWidth, Int);
                constraintWidth2 = this.constraintWidth;
                if (constraintWidth2 < maxWidth2) {
                    var9 = constraintWidth2;
                } else {
                    var9 = maxWidth2;
                }
                var5 = var9;
            }
        }
        this.realMaxWidth = var5;
        if (this.maxHeight == null) {
            var21 = this.constraintHeight;
        } else {
            if (this.constraintHeight < 0.0) {
                var21 = cast(this.maxHeight, Int);
            } else {
                maxHeight2 = cast(this.maxHeight, Int);
                constraintHeight2 = this.constraintHeight;
                if (constraintHeight2 < maxHeight2) {
                    var10 = constraintHeight2;
                } else {
                    var10 = maxHeight2;
                }
                var21 = var10;
            }
        }
        this.realMaxHeight = var21;
        if (this.realMaxWidth != oldW || this.realMaxHeight != oldH) {
            this.set_needReflow(true);
        }
    }

    public function set_minWidth(w: Null<Int>): Null<Int> {
        if (this.minWidth == w) {
            return w;
        }
        this.set_needReflow(true);
        this.minWidth = w;
        return w;
    }

    public function set_minHeight(h: Null<Int>): Null<Int> {
        if (this.minHeight == h) {
            return h;
        }
        this.set_needReflow(true);
        this.minHeight = h;
        return h;
    }

    public function set_horizontalSpacing(s: Int): Int {
        if (this.horizontalSpacing == s) {
            return s;
        }
        this.set_needReflow(true);
        this.horizontalSpacing = s;
        return s;
    }

    public function set_verticalSpacing(s: Int): Int {
        if (this.verticalSpacing == s) {
            return s;
        }
        this.set_needReflow(true);
        this.verticalSpacing = s;
        return s;
    }

    public function set_enableInteractive(b: Bool): Bool {
        var interactive2: h2d.Interactive;
        if (this.enableInteractive == b) {
            return b;
        }
        if (b) {
            if (this.interactive == null) {
                this.interactive = new h2d.Interactive(0.0, 0.0, this, null);
                this.interactive.set_cursor(hxd.Cursor.Default);
                this.properties[this.properties.length - 1].set_isAbsolute(true);
                if (!this.needReflow) {
                    this.interactive.width = this.calculatedWidth;
                    this.interactive.height = this.calculatedHeight;
                }
            }
        } else {
            if (this.interactive != null) {
                interactive2 = this.interactive;
                if (interactive2 != null && interactive2.parent != null) {
                    interactive2.parent.removeChild(interactive2);
                }
                this.interactive = null;
            }
        }
        this.enableInteractive = b;
        return b;
    }

    public function set_backgroundTile(t: h2d.Tile): h2d.Tile {
        var background: h2d.TileGroup.ScaleGrid;
        var background2: h2d.TileGroup.ScaleGrid;
        if (this.backgroundTile == t) {
            return t;
        }
        if (t != null) {
            if (this.background == null) {
                background = new h2d.TileGroup.ScaleGrid(t, this.borderWidth, this.borderHeight, null);
                this.addChildAt(background, 0);
                this.properties[0].set_isAbsolute(true);
                this.background = background;
                if (!this.needReflow) {
                    background.set_width(Math.ceil(this.calculatedWidth));
                    background.set_height(Math.ceil(this.calculatedHeight));
                }
            }
            this.background.tile = t;
        } else {
            if (this.background != null) {
                background2 = this.background;
                if (background2 != null && background2.parent != null) {
                    background2.parent.removeChild(background2);
                }
                this.background = null;
            }
        }
        this.backgroundTile = t;
        return t;
    }

    public function set_borderWidth(v: Int): Int {
        if (this.borderWidth == v) {
            return v;
        }
        if (this.background != null) {
            this.background.set_borderWidth(v);
        }
        this.set_needReflow(true);
        this.borderWidth = v;
        return v;
    }

    public function set_borderHeight(v: Int): Int {
        if (this.borderHeight == v) {
            return v;
        }
        if (this.background != null) {
            this.background.set_borderHeight(v);
        }
        this.set_needReflow(true);
        this.borderHeight = v;
        return v;
    }

    public function reflow(): Void {
        var maxTotWidth: Int;
        var maxTotHeight: Int;
        var halign: h2d.FlowAlign;
        var valign: h2d.FlowAlign;
        var x: Int;
        var y: Int;
        var cw: Int;
        var minLineHeight: Null<Int>;
        var var71: Int;
        var lastIndex: Int;
        var p: h2d.Flow.FlowProperties;
        var c: h2d.Object<Dynamic>;
        var var35: Float;
        var b: h2d.col.Bounds;
        var br: Bool;
        var var31: h2d.Flow.FlowProperties;
        var var33: h2d.Object<Dynamic>;
        var var130: h2d.FlowAlign;
        var var146: Int;
        var pCalculatedWidth: Int;
        var x1: Int;
        var lastIndex1: Int;
        var var28: h2d.Flow.FlowProperties;
        var var32: h2d.Object<Dynamic>;
        var var173: h2d.FlowAlign;
        var ch: Int;
        var midSpace: Int;
        var align: h2d.FlowAlign;
        var px: Int;
        var xmax1: Int;
        var remSize: Int;
        var childrenLength3: Int;
        var p1: h2d.Flow.FlowProperties;
        var var266: h2d.Object<Dynamic>;
        var minColWidth: Null<Int>;
        var var288: Int;
        var var350: h2d.Flow.FlowProperties;
        var var356: h2d.Object<Dynamic>;
        var var361: h2d.FlowAlign;
        var var377: Int;
        var var1410: Int = 0;
        var pCalculatedHeight: Int;
        var y1: Int;
        var var400: h2d.Flow.FlowProperties;
        var var406: h2d.Object<Dynamic>;
        var var411: h2d.FlowAlign;
        var py: Int;
        var childrenLength6: Int;
        var ymax1: Int;
        var var510: h2d.Object<Dynamic>;
        this.onBeforeReflow();
        var isConstraintWidth: Bool = this.realMaxWidth >= 0.0;
        var isConstraintHeight: Bool = this.realMaxHeight >= 0.0;
        if (this.realMaxWidth < 0.0) {
            maxTotWidth = 100000000;
        } else {
            maxTotWidth = Math.floor(this.realMaxWidth);
        }
        var var5: Float = this.realMaxHeight;
        var var6: Float = 0.0;
        if (var5 < 0.0) {
            maxTotHeight = 100000000;
        } else {
            var5 = this.realMaxHeight;
            maxTotHeight = Math.floor(var5);
        }
        var maxWidth: Int = maxTotWidth - (this.paddingLeft + this.paddingRight + this.borderWidth * 2);
        var maxHeight: Int = maxTotHeight - (this.paddingTop + this.paddingBottom + this.borderHeight * 2);
        if (!this.isVertical) {
            if (this.horizontalAlign == null) {
                halign = h2d.FlowAlign.Left;
            } else {
                halign = this.horizontalAlign;
            }
            if (this.verticalAlign == null) {
                valign = h2d.FlowAlign.Bottom;
            } else {
                valign = this.verticalAlign;
            }
            var startX: Int = this.paddingLeft + this.borderWidth;
            x = startX;
            y = this.paddingTop + this.borderHeight;
            cw = startX;
            var maxLineHeight: Int = 0;
            if (this.lineHeight != null) {
                minLineHeight = this.lineHeight;
            } else {
                if (this.minHeight != null && !this.multiline) {
                    var71 = (cast(this.minHeight, Int) : Int) - (this.paddingTop + this.paddingBottom + this.borderHeight * 2);
                } else {
                    var71 = 0;
                }
                minLineHeight = var71;
            }
            lastIndex = 0;
            var childrenLength: Int = this.children.length;
            for (i in 0...childrenLength) {
                p = this.properties[i];
                if (p.isAbsolute) {
                    continue;
                }
                c = this.children[i];
                if (!c.visible) {
                    continue;
                }
                if (isConstraintWidth && p.constraint) {
                    var5 = maxWidth - (p.paddingLeft + p.paddingRight);
                    var6 = c.scaleX;
                    var6 = Math.abs(c.scaleX);
                    var5 /= var6;
                } else {
                    var5 = -1.0;
                }
                if (isConstraintHeight && p.constraint) {
                    var6 = maxHeight - (p.paddingTop + p.paddingBottom);
                    var35 = c.scaleX;
                    var6 /= Math.abs(c.scaleX);
                } else {
                    var6 = -1.0;
                }
                c.constraintSize(var5, var6);
                b = c.getSize(this.tmpBounds);
                br = false;
                p.calculatedWidth = Math.ceil(b.xMax) + p.paddingLeft + p.paddingRight;
                p.calculatedHeight = Math.ceil(b.yMax) + p.paddingTop + p.paddingBottom;
                if (p.minWidth != null && p.calculatedWidth < cast(p.minWidth, Int)) {
                    p.calculatedWidth = cast(p.minWidth, Int);
                }
                if (p.minHeight != null && p.calculatedHeight < cast(p.minHeight, Int)) {
                    p.calculatedHeight = cast(p.minHeight, Int);
                }
                if (this.multiline && maxWidth < x + p.calculatedWidth && startX < x) {
                    br = true;
                    if (maxLineHeight < cast(minLineHeight, Int)) {
                        maxLineHeight = cast(minLineHeight, Int);
                    } else {
                        if (this.overflow && minLineHeight != 0) {
                            maxLineHeight = cast(minLineHeight, Int);
                        }
                    }
                    for (var120 in lastIndex...i) {
                        var31 = this.properties[var120];
                        if (var31.isAbsolute) {
                            continue;
                        }
                        var33 = this.children[var120];
                        if (!var33.visible) {
                            continue;
                        }
                        if (var31.verticalAlign != null) {
                            var130 = var31.verticalAlign;
                        } else {
                            var130 = valign;
                        }
                        var33.posChanged = true;
                        var33.y = y + var31.offsetY + var31.paddingTop;
                        if (var130 != null) {
                            switch (var130) {
                                case Middle:
                                    var5 = maxLineHeight - var31.calculatedHeight;
                                    var5 *= 0.5;
                                    var6 = var33.y;
                                    var35 = Std.int(var5);
                                    var6 += var35;
                                    var33.posChanged = true;
                                    var33.y = var6;
                                case Bottom:
                                    var5 = var31.calculatedHeight;
                                    var6 = var33.y;
                                    var6 = var33.y + (maxLineHeight - Std.int(var5));
                                    var33.posChanged = true;
                                    var33.y = var6;
                                default:
                            }
                        }
                    }
                    lastIndex = i;
                    var146 = y + maxLineHeight + this.verticalSpacing;
                    y = var146;
                    maxLineHeight = 0;
                    x = startX;
                }
                p.isBreak = br;
                pCalculatedWidth = p.calculatedWidth;
                x1 = x + pCalculatedWidth;
                if (cw < x + pCalculatedWidth) {
                    cw = x1;
                }
                x1 += this.horizontalSpacing;
                x = x1;
                if (maxLineHeight < p.calculatedHeight) {
                    maxLineHeight = p.calculatedHeight;
                }
            }
            lastIndex1 = this.children.length;
            if (maxLineHeight < cast(minLineHeight, Int)) {
                maxLineHeight = cast(minLineHeight, Int);
            } else {
                if (this.overflow && minLineHeight != 0) {
                    maxLineHeight = cast(minLineHeight, Int);
                }
            }
            for (var161 in lastIndex...lastIndex1) {
                var28 = this.properties[var161];
                if (var28.isAbsolute) {
                    continue;
                }
                var32 = this.children[var161];
                if (!var32.visible) {
                    continue;
                }
                if (var28.verticalAlign != null) {
                    var173 = var28.verticalAlign;
                } else {
                    var173 = valign;
                }
                var32.posChanged = true;
                var32.y = y + var28.offsetY + var28.paddingTop;
                if (var173 != null) {
                    switch (var173) {
                        case Middle:
                            var5 = maxLineHeight - var28.calculatedHeight;
                            var5 *= 0.5;
                            var6 = var32.y;
                            var35 = Std.int(var5);
                            var6 += var35;
                            var32.posChanged = true;
                            var32.y = var6;
                        case Bottom:
                            var5 = var28.calculatedHeight;
                            var6 = var32.y;
                            var6 = var32.y + (maxLineHeight - Std.int(var5));
                            var32.posChanged = true;
                            var32.y = var6;
                        default:
                    }
                }
            }
            cw += this.paddingRight + this.borderWidth;
            ch = y + maxLineHeight + this.paddingBottom + this.borderHeight;
            if (this.minWidth != null && cw < cast(this.minWidth, Int)) {
                cw = cast(this.minWidth, Int);
            }
            var endX: Int = cw - (this.paddingRight + this.borderWidth);
            var xmin: Int = startX;
            var xmax: Int = endX;
            midSpace = 0;
            var childrenLength2: Int = this.children.length;
            for (i in 0...childrenLength2) {
                p = this.properties[i];
                if (!p.isAbsolute) {
                    if (!this.children[i].visible) {
                        continue;
                    }
                    if (p.isBreak) {
                        xmin = startX;
                        xmax = endX;
                        midSpace = 0;
                    }
                    if (p.horizontalAlign == null) {
                        align = halign;
                    } else {
                        align = p.horizontalAlign;
                    }
                    if (align == null) {
                        if (midSpace != 0) {
                            xmin += midSpace;
                            midSpace = 0;
                        }
                        px = xmin;
                        xmin += p.calculatedWidth + this.horizontalSpacing;
                    } else {
                        switch (align) {
                            case Right:
                                if (midSpace != 0) {
                                    xmin += midSpace;
                                    midSpace = 0;
                                }
                                xmax1 = xmax - p.calculatedWidth;
                                px = xmax1;
                                xmax1 -= this.horizontalSpacing;
                                xmax = xmax1;
                            case Middle:
                                if (midSpace == 0) {
                                    remSize = p.calculatedWidth;
                                    childrenLength3 = this.children.length;
                                    for (j in i + 1...childrenLength3) {
                                        p1 = this.properties[j];
                                        if (!p1.isAbsolute) {
                                            if (!this.children[j].visible) {
                                                continue;
                                            }
                                            if (p1.isBreak) {
                                                break;
                                            }
                                            remSize += this.horizontalSpacing + p1.calculatedWidth;
                                        }
                                    }
                                    var5 = xmax - xmin - remSize;
                                    var5 *= 0.5;
                                    midSpace = Std.int(var5);
                                    xmin += midSpace;
                                }
                                px = xmin;
                                xmin += p.calculatedWidth + this.horizontalSpacing;
                            default:
                                if (midSpace != 0) {
                                    xmin += midSpace;
                                    midSpace = 0;
                                }
                                px = xmin;
                                xmin += p.calculatedWidth + this.horizontalSpacing;
                        }
                    }
                    var266 = this.children[i];
                    var266.posChanged = true;
                    var266.x = px + p.offsetX + p.paddingLeft;
                }
            }
        } else {
            if (this.horizontalAlign == null) {
                halign = h2d.FlowAlign.Left;
            } else {
                halign = this.horizontalAlign;
            }
            if (this.verticalAlign == null) {
                valign = h2d.FlowAlign.Top;
            } else {
                valign = this.verticalAlign;
            }
            var var12: Int = this.paddingTop + this.borderHeight;
            y = var12;
            var var14: Int = this.paddingLeft + this.borderWidth;
            ch = y;
            var maxColWidth: Int = 0;
            if (this.colWidth != null) {
                minColWidth = this.colWidth;
            } else {
                if (this.minWidth != null && !this.multiline) {
                    var288 = (cast(this.minWidth, Int) : Int) - (this.paddingLeft + this.paddingRight + this.borderWidth * 2);
                } else {
                    var288 = 0;
                }
                minColWidth = var288;
            }
            lastIndex = 0;
            var childrenLength4: Int = this.children.length;
            for (i in 0...childrenLength4) {
                p = this.properties[i];
                if (p.isAbsolute) {
                    continue;
                }
                c = this.children[i];
                if (!c.visible) {
                    continue;
                }
                if (isConstraintWidth && p.constraint) {
                    var5 = maxWidth - (p.paddingLeft + p.paddingRight);
                    var6 = c.scaleX;
                    var6 = Math.abs(c.scaleX);
                    var5 /= var6;
                } else {
                    var5 = -1.0;
                }
                if (isConstraintHeight && p.constraint) {
                    var6 = maxHeight - (p.paddingTop + p.paddingBottom);
                    var35 = c.scaleY;
                    var6 /= Math.abs(c.scaleY);
                } else {
                    var6 = -1.0;
                }
                c.constraintSize(var5, var6);
                b = c.getSize(this.tmpBounds);
                br = false;
                p.calculatedWidth = Math.ceil(b.xMax) + p.paddingLeft + p.paddingRight;
                p.calculatedHeight = Math.ceil(b.yMax) + p.paddingTop + p.paddingBottom;
                if (p.minWidth != null && p.calculatedWidth < cast(p.minWidth, Int)) {
                    p.calculatedWidth = cast(p.minWidth, Int);
                }
                if (p.minHeight != null && p.calculatedHeight < cast(p.minHeight, Int)) {
                    p.calculatedHeight = cast(p.minHeight, Int);
                }
                if (this.multiline && maxHeight < y + p.calculatedHeight && var12 < y) {
                    br = true;
                    if (maxColWidth < cast(minColWidth, Int)) {
                        maxColWidth = cast(minColWidth, Int);
                    } else {
                        if (this.overflow && minColWidth != 0) {
                            maxColWidth = cast(minColWidth, Int);
                        }
                    }
                    for (var347 in lastIndex...i) {
                        var350 = this.properties[var347];
                        if (var350.isAbsolute) {
                            continue;
                        }
                        var356 = this.children[var347];
                        if (!var356.visible) {
                            continue;
                        }
                        if (var350.horizontalAlign != null) {
                            var361 = var350.horizontalAlign;
                        } else {
                            var361 = halign;
                        }
                        var356.posChanged = true;
                        var356.x = var14 + var350.offsetX + var350.paddingLeft;
                        if (var361 != null) {
                            switch (var361) {
                                case Right:
                                    var356.posChanged = true;
                                    var5 = var356.x;
                                    var356.x += maxColWidth - var350.calculatedWidth;
                                case Middle:
                                    var5 = maxColWidth - var350.calculatedWidth;
                                    var5 *= 0.5;
                                    var6 = var356.x;
                                    var35 = Std.int(var5);
                                    var6 += var35;
                                    var356.posChanged = true;
                                    var356.x = var6;
                                default:
                            }
                        }
                    }
                    lastIndex = i;
                    var377 = var14 + maxColWidth + this.horizontalSpacing;
                    x = var377;
                    maxColWidth = 0;
                    y = var12;
                    var1410 = x;
                } else {
                    var1410 = var14;
                }
                p.isBreak = br;
                c.posChanged = true;
                c.y = y + p.offsetY + p.paddingTop;
                pCalculatedHeight = p.calculatedHeight;
                y1 = y + pCalculatedHeight;
                if (ch < y + pCalculatedHeight) {
                    ch = y1;
                }
                y1 += this.verticalSpacing;
                y = y1;
                if (maxColWidth < p.calculatedWidth) {
                    maxColWidth = p.calculatedWidth;
                }
            }
            lastIndex1 = this.children.length;
            if (maxColWidth < cast(minColWidth, Int)) {
                maxColWidth = cast(minColWidth, Int);
            } else {
                if (this.overflow && minColWidth != 0) {
                    maxColWidth = cast(minColWidth, Int);
                }
            }
            for (var397 in lastIndex...lastIndex1) {
                var400 = this.properties[var397];
                if (var400.isAbsolute) {
                    continue;
                }
                var406 = this.children[var397];
                if (!var406.visible) {
                    continue;
                }
                if (var400.horizontalAlign != null) {
                    var411 = var400.horizontalAlign;
                } else {
                    var411 = halign;
                }
                var406.posChanged = true;
                var406.x = var1410 + var400.offsetX + var400.paddingLeft;
                if (var411 != null) {
                    switch (var411) {
                        case Right:
                            var406.posChanged = true;
                            var5 = var406.x;
                            var406.x += maxColWidth - var400.calculatedWidth;
                        case Middle:
                            var5 = maxColWidth - var400.calculatedWidth;
                            var5 *= 0.5;
                            var6 = var406.x;
                            var35 = Std.int(var5);
                            var6 += var35;
                            var406.posChanged = true;
                            var406.x = var6;
                        default:
                    }
                }
            }
            ch += this.paddingBottom + this.borderHeight;
            cw = var1410 + maxColWidth + this.paddingRight + this.borderWidth;
            if (this.minHeight != null && ch < cast(this.minHeight, Int)) {
                ch = cast(this.minHeight, Int);
            }
            var endY: Int = ch - (this.paddingBottom + this.borderHeight);
            var ymin: Int = var12;
            var ymax: Int = endY;
            midSpace = 0;
            var childrenLength5: Int = this.children.length;
            for (i in 0...childrenLength5) {
                p = this.properties[i];
                if (!p.isAbsolute) {
                    if (!this.children[i].visible) {
                        continue;
                    }
                    if (p.isBreak) {
                        ymin = var12;
                        ymax = endY;
                        midSpace = 0;
                    }
                    if (p.verticalAlign == null) {
                        align = valign;
                    } else {
                        align = p.verticalAlign;
                    }
                    if (align == null) {
                        if (midSpace != 0) {
                            ymin += midSpace;
                            midSpace = 0;
                        }
                        py = ymin;
                        ymin += p.calculatedHeight + this.verticalSpacing;
                    } else {
                        switch (align) {
                            case Middle:
                                if (midSpace == 0) {
                                    remSize = p.calculatedHeight;
                                    childrenLength6 = this.children.length;
                                    for (j in i + 1...childrenLength6) {
                                        p1 = this.properties[j];
                                        if (!p1.isAbsolute) {
                                            if (!this.children[j].visible) {
                                                continue;
                                            }
                                            if (p1.isBreak) {
                                                break;
                                            }
                                            remSize += this.verticalSpacing + p1.calculatedHeight;
                                        }
                                    }
                                    var5 = ymax - ymin - remSize;
                                    var5 *= 0.5;
                                    midSpace = Std.int(var5);
                                    ymin += midSpace;
                                }
                                py = ymin;
                                ymin += p.calculatedHeight + this.verticalSpacing;
                            case Bottom:
                                if (midSpace != 0) {
                                    ymin += midSpace;
                                    midSpace = 0;
                                }
                                ymax1 = ymax - p.calculatedHeight;
                                py = ymax1;
                                ymax1 -= this.verticalSpacing;
                                ymax = ymax1;
                            default:
                                if (midSpace != 0) {
                                    ymin += midSpace;
                                    midSpace = 0;
                                }
                                py = ymin;
                                ymin += p.calculatedHeight + this.verticalSpacing;
                        }
                    }
                    var510 = this.children[i];
                    var510.posChanged = true;
                    var510.y = py + p.offsetY + p.paddingTop;
                }
            }
        }
        if (this.minWidth != null && cw < cast(this.minWidth, Int)) {
            cw = cast(this.minWidth, Int);
        }
        if (this.minHeight != null && ch < cast(this.minHeight, Int)) {
            ch = cast(this.minHeight, Int);
        }
        if (this.overflow) {
            if (isConstraintWidth && maxTotWidth < cw) {
                cw = maxTotWidth;
            }
            if (isConstraintHeight && maxTotHeight < ch) {
                ch = maxTotHeight;
            }
        }
        if (this.interactive != null) {
            this.interactive.width = cw;
            this.interactive.height = ch;
        }
        if (this.background != null) {
            this.background.set_width(Math.ceil(cw));
            this.background.set_height(Math.ceil(ch));
        }
        this.calculatedWidth = cw;
        this.calculatedHeight = ch;
        this.set_needReflow(false);
        if (this.debug) {
            this.debugGraphics.clear();
            if (this.debugGraphics != this.children[this.children.length - 1]) {
                super.addChild(this.debugGraphics);
                this.set_needReflow(false);
            }
            if (this.paddingLeft != 0 || this.paddingRight != 0 || this.paddingTop != 0 || this.paddingBottom != 0 || this.borderWidth != 0 || this.borderHeight != 0) {
                this.debugGraphics.lineStyle(cast 1, 65280);
                this.debugGraphics.drawRect(this.paddingLeft + this.borderWidth, this.paddingTop + this.borderHeight, this.get_innerWidth(), this.get_innerHeight());
            }
            this.debugGraphics.lineStyle(cast 1, 33023);
            var childrenLength7: Int = this.children.length;
            for (i1 in 0...childrenLength7) {
                p = this.properties[i1];
                c = this.children[i1];
                if (!p.isAbsolute && c.visible) {
                    this.debugGraphics.drawRect(c.x, c.y, p.calculatedWidth, p.calculatedHeight);
                }
            }
            this.debugGraphics.lineStyle(cast 1, 16711680);
            this.debugGraphics.drawRect(0.0, 0.0, cw, ch);
        }
        this.onAfterReflow();
    }

    public dynamic function onAfterReflow(): Void {
    }

    public dynamic function onBeforeReflow(): Void {
    }
}

class FlowProperties {
    public var elt: h2d.Object<Dynamic>;
    public var paddingLeft: Int;
    public var paddingTop: Int;
    public var paddingRight: Int;
    public var paddingBottom: Int;
    public var isAbsolute: Bool;
    public var horizontalAlign: h2d.FlowAlign;
    public var verticalAlign: h2d.FlowAlign;
    public var offsetX: Int;
    public var offsetY: Int;
    public var minWidth: Null<Int>;
    public var minHeight: Null<Int>;
    public var calculatedWidth: Int;
    public var calculatedHeight: Int;
    public var isBreak: Bool;
    public var constraint: Bool;

    public function new(elt: h2d.Object<Dynamic>) {
        this.constraint = true;
        this.calculatedHeight = 0;
        this.calculatedWidth = 0;
        this.offsetY = 0;
        this.offsetX = 0;
        this.isAbsolute = false;
        this.paddingBottom = 0;
        this.paddingRight = 0;
        this.paddingTop = 0;
        this.paddingLeft = 0;
        this.elt = elt;
    }

    public function set_isAbsolute(a: Bool): Bool {
        if (a) {
            this.elt.constraintSize(-1.0, -1.0);
        }
        this.isAbsolute = a;
        return a;
    }
}
