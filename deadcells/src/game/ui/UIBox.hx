// This file has been completely decompiled.
package ui;

import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpritePivot;

class UIBox extends h2d.Layers {
    public dynamic function get_pixelScale(): Float {
        return Main.ME.pixelScale;
    }
    public var wid: Int;
    public var hei: Int;
    public var padH: Int;
    public var padV: Int;
    public var borderW: Int;
    public var borderH: Int;
    public var sg: h2d.TileGroup.ScaleGrid;
    public var secondarySg: h2d.TileGroup.ScaleGrid;
    public var colorBG: Int;
    public var bg: h2d.Graphics;
    public var bgDuo: h2d.Graphics;
    public var logoDC: HSprite;
    public var maskLogo: h2d.Mask;
    public var isAdjusted: Bool;

    public function new(idTile: String, wid: Float, hei: Float, padH: Int, padV: Int) {
        super(null);
        var pixelScale: Float = this.get_pixelScale();
        this.posChanged = true;
        this.scaleX = pixelScale;
        this.posChanged = true;
        this.scaleY = pixelScale;
        this.isAdjusted = false;
        this.padH = padH;
        this.padV = padV;
        this.borderW = 0;
        this.borderH = 0;
        switch (idTile) {
            case "boxBlueAccessibility":
                this.borderW = this.borderH = 10;
            case "boxCollecorDialog":
                this.borderW = 24;
                this.borderH = 24;
            case "boxDialog":
                this.borderW = this.borderH = 18;
            case "boxHud":
                this.borderW = this.borderH = 2;
            case "boxInfo":
                this.borderW = this.borderH = 5;
            case "boxLegendary":
                this.borderW = this.borderH = 56;
            case "boxLine":
                this.borderW = this.borderH = 4;
            case "boxMain":
                this.borderW = this.borderH = 3;
            case "boxThink":
                this.borderW = 17;
                this.borderH = 13;
            case "boxSelect", "boxValidation":
                this.borderW = this.borderH = 8;
            default:
                throw "You forget to set BorderW & BorderH in UIBox for " + idTile;
        }
        var var118: Float = this.borderW * 2;
        var var126: Int;
        if (Std.int(this.get_pixelScale() * var118) < wid) {
            var126 = Std.int((wid > 0.0 ? wid + 0.5 : (wid < 0.0 ? wid - 0.5 : 0.0)));
        } else {
            var var129: Float = this.borderW * 2;
            var126 = Std.int(this.get_pixelScale() * var129);
        }
        this.wid = var126;
        var var136: Float = this.borderH * 2;
        var var145: Int;
        if (Std.int(this.get_pixelScale() * var136) < hei) {
            var145 = Std.int((hei > 0.0 ? hei + 0.5 : (hei < 0.0 ? hei - 0.5 : 0.0)));
        } else {
            var var148: Float = this.borderH * 2;
            var145 = Std.int(this.get_pixelScale() * var148);
        }
        this.hei = var145;
        this.sg = new h2d.TileGroup.ScaleGrid(Assets.ui.getTile(idTile, 0, (null : libs.heaps.slib.TileFlipMode)), this.borderW, this.borderH, null);
        this.sg.set_width(Std.int(this.wid / this.get_pixelScale() + 2 * padH));
        this.sg.set_height(Std.int(this.hei / this.get_pixelScale() + 2 * padV));
        super.addChildAt(this.sg, 2);
    }

    public static function drawBoxMain(wid: Float, hei: Float, padH: Null<Int> = 2, padV: Null<Int> = 6, col: Null<Int> = 1383997, adjust: Null<Bool> = false): UIBox {
        var spr: UIBox = new UIBox("boxMain", wid, hei, cast(padH, Int), cast(padV, Int));
        spr.colorizeSG(cast(col, Int));
        if (cast(adjust, Bool)) {
            spr.adjust();
        }
        return spr;
    }

    public static function drawBoxHud(wid: Float, hei: Float, padH: Null<Int> = 2, padV: Null<Int> = 6, adjust: Null<Bool> = false): UIBox {
        var spr: UIBox = new UIBox("boxHud", wid, hei, cast(padH, Int), cast(padV, Int));
        if (cast(adjust, Bool)) {
            spr.adjust();
        }
        return spr;
    }

    public static function drawBoxLegendaryOutline(wid: Float, hei: Float, padH: Null<Int> = 2, padV: Null<Int> = 6, adjust: Null<Bool> = false): UIBox {
        var spr: UIBox = new UIBox("boxLegendary", wid, hei, cast(padH, Int), cast(padV, Int));
        if (cast(adjust, Bool)) {
            spr.adjust();
        }
        return spr;
    }

    public static function drawBoxOutline(wid: Float, hei: Float, padH: Null<Int> = 2, padV: Null<Int> = 6, col: Null<Int> = 2375795, adjust: Null<Bool> = false): UIBox {
        var spr: UIBox = new UIBox("boxLine", wid, hei, cast(padH, Int), cast(padV, Int));
        spr.colorizeSG(cast(col, Int));
        if (cast(adjust, Bool)) {
            spr.adjust();
        }
        return spr;
    }

    public static function drawBoxValidation(wid: Float, hei: Float, padH: Int = 2, padV: Int = 6, logo: Null<Bool> = true, adjust: Null<Bool> = false): UIBox {
        var spr: UIBox = new UIBox("boxValidation", wid, hei, padH, padV);
        if (cast(logo, Bool)) {
            spr.addLogoDC();
        }
        spr.setMainDuoBG();
        if (cast(adjust, Bool)) {
            spr.adjust();
        }
        return spr;
    }

    public static function drawBoxInfo(wid: Float, hei: Float, padH: Int = 2, padV: Int = 6, col: Null<Int> = 1383997, alpha: Null<Float> = 0.8, adjust: Null<Bool> = false): UIBox {
        var spr: UIBox = new UIBox("boxInfo", wid, hei, padH, padV);
        spr.setBG(cast(col, Int), alpha);
        if (cast(adjust, Bool)) {
            spr.adjust();
        }
        return spr;
    }

    public static function drawBoxDialog(wid: Float, hei: Float, padH: Int = 2, padV: Int = 6, colBG: Int): UIBox {
        var spr: UIBox = new UIBox("boxMain", wid, hei, padH, padV);
        spr.colorizeSG(colBG);
        spr.addSecondaryBox("boxDialog");
        return spr;
    }

    public static function drawBoxCollector(wid: Float, hei: Float, padH: Int = 2, padV: Int = 6, colBG: Int): UIBox {
        var spr: UIBox = new UIBox("boxCollecorDialog", wid, hei, padH, padV);
        return spr;
    }

    public static function drawBoxThink(wid: Float, hei: Float, padH: Int = 2, padV: Int = 6, colBG: Int): UIBox {
        var spr: UIBox = new UIBox("boxThink", wid, hei, padH, padV);
        spr.colorizeSG(colBG);
        return spr;
    }

    public static function drawBoxBlueAssist(wid: Float, hei: Float, padH: Int = 2, padV: Int = 6, colBG: Int): UIBox {
        var spr: UIBox = new UIBox("boxBlueAccessibility", wid, hei, padH, padV);
        spr.colorizeSG(colBG);
        return spr;
    }

    public function addSecondaryBox(idTile: String): Void {
        var borderW: Int = 0;
        var borderH: Int = 0;
        switch (idTile) {
            case "boxDialog":
                borderH = 18;
                borderW = 18;
            case "boxHud":
                borderH = 2;
                borderW = 2;
            case "boxInfo":
                borderH = 5;
                borderW = 5;
            case "boxLegendary":
                borderH = 56;
                borderW = 56;
            case "boxLine":
                borderH = 4;
                borderW = 4;
            case "boxMain":
                borderH = 3;
                borderW = 3;
            case "boxThink":
                borderW = 17;
                borderH = 13;
            case "boxSelect", "boxValidation":
                borderH = 8;
                borderW = 8;
            default:
                throw "You forget to set BorderW & BorderH in UIBox for " + idTile;
        }
        this.secondarySg = new h2d.TileGroup.ScaleGrid(Assets.ui.getTile(idTile, 0, (null : libs.heaps.slib.TileFlipMode)), borderW, borderH, null);
        this.secondarySg.set_width(Std.int(this.wid / this.get_pixelScale() + 2 * this.padH));
        this.secondarySg.set_height(Std.int(this.hei / this.get_pixelScale() + 2 * this.padV));
        super.addChildAt(this.secondarySg, 3);
    }

    public function adjust(): Void {
        this.isAdjusted = true;
        var var12: Float = -Std.int(this.padH * this.get_pixelScale());
        var var16: Int = Std.int(this.padV * this.get_pixelScale());
        this.posChanged = true;
        this.x = var12;
        this.posChanged = true;
        this.y = -var16;
    }

    public function colorizeSG(col: Int): Void {
        var sgColor: h3d.Vector = this.sg.color;
        var var11: Int = Std.int(255.0) << 24 | col;
        sgColor.x = (var11 >> 16 & 255) / 255.0;
        sgColor.y = (var11 >> 8 & 255) / 255.0;
        sgColor.z = (var11 & 255) / 255.0;
        sgColor.w = (var11 >>> 24) / 255.0;
    }

    public function setBG(colBG: Int, alpha: Float = 0.8): Void {
        this.colorBG = colBG;
        if (this.bg == null) {
            this.bg = new h2d.Graphics(null);
            super.addChildAt(this.bg, 0);
        }
        this.bg.clear();
        this.bg.beginFill(colBG, alpha);
        this.bg.drawRect(0.0, 0.0, this.sg.width - 4, this.sg.height - 4);
        var bg2: h2d.Graphics = this.bg;
        bg2.posChanged = true;
        bg2.x = 2.0;
        bg2.posChanged = true;
        bg2.y = 2.0;
    }

    public function setBgAlpha(alpha: Float = 0.8): Void {
        this.bg.alpha = alpha;
    }

    public function setMainDuoBG(): Void {
        var w: Int = this.sg.width - 4;
        var h: Int = this.sg.height - 4;
        var gUIColor: Int = Cdb.getGUIColor("co_colorBGDark");
        var var42: Float = (gUIColor >> 16 & 255) / 255.0;
        var var44: Float = (gUIColor >> 8 & 255) / 255.0;
        var var46: Float = (gUIColor & 255) / 255.0;
        var gUIColor2: Int = Cdb.getGUIColor("co_colorBGLight");
        var var56: Float = (gUIColor2 >> 16 & 255) / 255.0;
        var var58: Float = (gUIColor2 >> 8 & 255) / 255.0;
        var var60: Float = (gUIColor2 & 255) / 255.0;
        if (this.bgDuo == null) {
            this.bgDuo = new h2d.Graphics(null);
            var bgDuo2: h2d.Graphics = this.bgDuo;
            bgDuo2.posChanged = true;
            bgDuo2.x = 2.0;
            bgDuo2.posChanged = true;
            bgDuo2.y = 2.0;
            super.addChildAt(this.bgDuo, 0);
        }
        this.bgDuo.clear();
        this.bgDuo.beginFill(0);
        this.bgDuo.addVertex(0.0, 0.0, var56, var58, var60, 1.0);
        this.bgDuo.addVertex(w * 0.1, 0.0, var42, var44, var46, 1.0);
        this.bgDuo.addVertex(w, 0.0, var42, var44, var46, 1.0);
        this.bgDuo.addVertex(w, h * 0.9, var42, var44, var46, 1.0);
        this.bgDuo.addVertex(w, h, var56, var58, var60, 1.0);
        this.bgDuo.addVertex(w * 0.9, h, var42, var44, var46, 1.0);
        this.bgDuo.addVertex(0.0, h, var42, var44, var46, 1.0);
        this.bgDuo.addVertex(0.0, h * 0.1, var42, var44, var46, 1.0);
        this.bgDuo.endFill();
    }

    public function addLogoDC(): Void {
        this.maskLogo = new h2d.Mask(this.sg.width, this.sg.height, null);
        super.addChildAt(this.maskLogo, 1);
        var var7: Null<Int> = 0;
        var var9: Null<Float> = cast 1;
        var var10: Null<Float> = cast 1;
        var zzSmooth0: Null<Bool> = null;
        var maskLogo2: h2d.Object<Dynamic> = this.maskLogo;
        if (var10 == null) {
            var10 = 0.0;
        }
        if (var9 == null) {
            var9 = 0.0;
        }
        if (var7 == null) {
            var7 = 0;
        }
        var hSprite: HSprite = new HSprite(Assets.ui, "logoDeadCellsSmall", var7, null);
        if (maskLogo2 != null) {
            maskLogo2.addChild(hSprite);
        }
        var pivot2: SpritePivot = hSprite.pivot;
        pivot2.centerFactorX = cast(var9, Float);
        pivot2.centerFactorY = cast(var10, Float);
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        if (zzSmooth0 != null) {
            hSprite.smooth = zzSmooth0;
        }
        this.logoDC = hSprite;
        var logoDC2: HSprite = this.logoDC;
        logoDC2.posChanged = true;
        logoDC2.x = this.sg.width - 2;
        logoDC2.posChanged = true;
        logoDC2.y = this.sg.height - 2;
    }

    public function onResize(newWid: Float, newHei: Float): Void {
        if (Std.int((newWid > 0.0 ? newWid + 0.5 : (newWid < 0.0 ? newWid - 0.5 : 0.0))) == this.wid) {
            if (Std.int((newHei > 0.0 ? newHei + 0.5 : (newHei < 0.0 ? newHei - 0.5 : 0.0))) == this.hei) {
                return;
            }
        }
        var var40: Float = this.borderW * 2;
        var var48: Int;
        if (Std.int(this.get_pixelScale() * var40) < newWid) {
            var48 = Std.int((newWid > 0.0 ? newWid + 0.5 : (newWid < 0.0 ? newWid - 0.5 : 0.0)));
        } else {
            var var51: Float = this.borderW * 2;
            var48 = Std.int(this.get_pixelScale() * var51);
        }
        this.wid = var48;
        var var58: Float = this.borderH * 2;
        var var67: Int;
        if (Std.int(this.get_pixelScale() * var58) < newHei) {
            var67 = Std.int((newHei > 0.0 ? newHei + 0.5 : (newHei < 0.0 ? newHei - 0.5 : 0.0)));
        } else {
            var var70: Float = this.borderH * 2;
            var67 = Std.int(this.get_pixelScale() * var70);
        }
        this.hei = var67;
        this.sg.set_width(Std.int(this.wid / this.get_pixelScale() + 2 * this.padH));
        this.sg.set_height(Std.int(this.hei / this.get_pixelScale() + 2 * this.padV));
        if (this.secondarySg != null) {
            this.secondarySg.set_width(Std.int(this.wid / this.get_pixelScale() + 2 * this.padH));
            this.secondarySg.set_height(Std.int(this.hei / this.get_pixelScale() + 2 * this.padV + 2.0));
        }
        if (this.maskLogo != null) {
            this.maskLogo.width = this.sg.width;
            this.maskLogo.height = this.sg.height;
            var logoDC2: HSprite = this.logoDC;
            logoDC2.posChanged = true;
            logoDC2.x = this.sg.width - 2;
            logoDC2.posChanged = true;
            logoDC2.y = this.sg.height - 2;
        }
        if (this.bgDuo != null) {
            this.setMainDuoBG();
        }
        if (this.bg != null) {
            this.setBG(this.colorBG, this.bg.alpha);
        }
        if (this.isAdjusted) {
            this.adjust();
        }
        var pixelScale: Float = this.get_pixelScale();
        this.posChanged = true;
        this.scaleX = pixelScale;
        this.posChanged = true;
        this.scaleY = pixelScale;
    }

    public function destroy(): Void {
        if (this.sg != null) {
            var sg2: h2d.TileGroup.ScaleGrid = this.sg;
            if (sg2 != null && sg2.parent != null) {
                sg2.parent.removeChild(sg2);
            }
        }
        if (this.secondarySg != null) {
            var secondarySg2: h2d.TileGroup.ScaleGrid = this.secondarySg;
            if (secondarySg2 != null && secondarySg2.parent != null) {
                secondarySg2.parent.removeChild(secondarySg2);
            }
        }
        if (this.bg != null) {
            var bg2: h2d.Graphics = this.bg;
            if (bg2 != null && bg2.parent != null) {
                bg2.parent.removeChild(bg2);
            }
        }
        if (this.logoDC != null) {
            var logoDC2: HSprite = this.logoDC;
            if (logoDC2 != null && logoDC2.parent != null) {
                logoDC2.parent.removeChild(logoDC2);
            }
        }
        super.removeChildren();
        if (this.parent != null) {
            this.parent.removeChild(this);
        }
    }
}
