// This file has been completely decompiled.
package ui.hud;

import ui.HUD;
import libs.heaps.HParticle;
import libs.misc.TType;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;
import ui.Text;

class HeartCounter extends h2d.Layers {
    public static var DP_ID: Int = 0;
    public static var DP_BG: Int = HeartCounter.DP_ID++;
    public static var DP_ICON: Int = HeartCounter.DP_ID++;
    public static var DP_CPT: Int = HeartCounter.DP_ID++;
    public static var WIDTH: Int = 24;
    public static var HEIGHT: Int = 14;

    public var bg: h2d.TileGroup.ScaleGrid;
    public var icon: h2d.Bitmap;
    public var cptTxt: Text;
    public var value: Int;

    public function new(p: h2d.Object<Dynamic>, ctrlBg: Bool = true) {
        super(p);
        this.bg = new h2d.TileGroup.ScaleGrid(Assets.ui.getTile("boxHud", 0, (null : libs.heaps.slib.TileFlipMode)), 2, 2, null);
        super.addChildAt(this.bg, HeartCounter.DP_BG);
        this.setIcon();
        this.setCount(0);
        this.onResize();
    }

    public function setIcon(): Void {
        if (this.icon != null) {
            var icon2: h2d.Bitmap = this.icon;
            if (icon2 != null && icon2.parent != null) {
                icon2.parent.removeChild(icon2);
            }
        }
        var tile: h2d.Tile = Assets.gameElements.getTile("RichterHeart", 0, (null : libs.heaps.slib.TileFlipMode));
        tile.dx = -Std.int(0.5 * tile.width);
        tile.dy = -Std.int(0.5 * tile.height);
        this.icon = new h2d.Bitmap(tile, null);
        super.addChildAt(this.icon, HeartCounter.DP_ICON);
    }

    public function setCount(v: Int, color: Int = 16777215, animated: Bool = true): Void {
        if (this.cptTxt == null) {
            this.cptTxt = Assets.makeText("0", color, true, null);
            super.addChildAt(this.cptTxt, HeartCounter.DP_CPT);
        }
        this.cptTxt.set_visible(true);
        this.cptTxt.set_textColor(color);
        if (animated && v != this.value) {
            this.couterIncrementAnim();
        } else {
            this.cptTxt.set_text("" + v);
        }
        this.value = v;
        this.onResize();
    }

    public function couterIncrementAnim(): Void {
        var var7: (Void -> Float);
        var var9: ((Float) -> Void);
        var tw3: Tweenie = HUD.ME.tw;
        var var6: (Void -> Dynamic) = () -> this.cptTxt.customScale;
        if (var6 == null) {
            var7 = null;
        } else {
            var7 = () -> cast(var6(), Float);
        }
        var var8: ((Dynamic) -> Void) = (_setV) -> this.cptTxt.customScale = cast(_setV, Float);
        var9 = var8;
        var _tween: Tween = tw3.create_(var7, var9, 1.0, 1.5, TType.TEaseOut, 200.0);
        var txtGrow: Tween = _tween;
        _tween.onUpdate = function() {
        var arg0CptTxt: Text = this.cptTxt;
        var var5: Float = HeartCounter.WIDTH;
        var var22: Int = Std.int(this.get_pixelScale() * var5);
        var arg0CptTxt2: Text = this.cptTxt;
        var var26: Float = (var22 - Std.int(arg0CptTxt2.get_textWidth() * arg0CptTxt2.scaleX)) * 0.2;
        var var29: Float = HeartCounter.HEIGHT;
        var var32: Int = Std.int(this.get_pixelScale() * var29);
        var arg0CptTxt3: Text = this.cptTxt;
        var var37: Float = (var32 - Std.int(arg0CptTxt3.get_textHeight() * arg0CptTxt3.scaleY)) * 0.5;
        arg0CptTxt.posChanged = true;
        arg0CptTxt.x = var26;
        arg0CptTxt.posChanged = true;
        arg0CptTxt.y = var37;
        this.cptTxt.onResize();
    };
        _tween.onEnd = function() {
        var var12: (Void -> Float);
        var var14: ((Float) -> Void);
        this.cptTxt.set_text("" + this.value);
        var tw2: Tweenie = HUD.ME.tw;
        var var11: (Void -> Dynamic) = () -> this.cptTxt.customScale;
        if (var11 == null) {
            var12 = null;
        } else {
            var12 = () -> cast(var11(), Float);
        }
        var var13: ((Dynamic) -> Void) = (_setV) -> this.cptTxt.customScale = cast(_setV, Float);
        var14 = var13;
        var _tween: Tween = tw2.create_(var12, var14, 1.5, 1.0, TType.TEaseIn, 200.0);
        var txtReduce: Tween = _tween;
        _tween.onUpdate = function() {
        var arg0CptTxt: Text = this.cptTxt;
        var var5: Float = HeartCounter.WIDTH;
        var var22: Int = Std.int(this.get_pixelScale() * var5);
        var arg0CptTxt2: Text = this.cptTxt;
        var var26: Float = (var22 - Std.int(arg0CptTxt2.get_textWidth() * arg0CptTxt2.scaleX)) * 0.2;
        var var29: Float = HeartCounter.HEIGHT;
        var var32: Int = Std.int(this.get_pixelScale() * var29);
        var arg0CptTxt3: Text = this.cptTxt;
        var var37: Float = (var32 - Std.int(arg0CptTxt3.get_textHeight() * arg0CptTxt3.scaleY)) * 0.5;
        arg0CptTxt.posChanged = true;
        arg0CptTxt.x = var26;
        arg0CptTxt.posChanged = true;
        arg0CptTxt.y = var37;
        this.cptTxt.onResize();
        };
    };
    }

    public function onResize(): Void {
        var bg2: h2d.TileGroup.ScaleGrid = this.bg;
        var pixelScale: Float = this.get_pixelScale();
        bg2.posChanged = true;
        bg2.scaleX = pixelScale;
        bg2.posChanged = true;
        bg2.scaleY = pixelScale;
        var bg4: h2d.TileGroup.ScaleGrid = this.bg;
        var var35: Float = HeartCounter.WIDTH;
        var var38: Int = Std.int(this.get_pixelScale() * var35);
        var pixelScale2: Float = this.get_pixelScale();
        bg4.set_width(Std.int(var38 / pixelScale2));
        var bg3: h2d.TileGroup.ScaleGrid = this.bg;
        var var45: Float = HeartCounter.HEIGHT;
        var var48: Int = Std.int(this.get_pixelScale() * var45);
        var pixelScale3: Float = this.get_pixelScale();
        bg3.set_height(Std.int(var48 / pixelScale3));
        var cptTxt2: Text = this.cptTxt;
        var var55: Float = HeartCounter.WIDTH;
        var var58: Int = Std.int(this.get_pixelScale() * var55);
        var cptTxt3: Text = this.cptTxt;
        var var62: Float = (var58 - Std.int(cptTxt3.get_textWidth() * cptTxt3.scaleX)) * 0.2;
        var var65: Float = HeartCounter.HEIGHT;
        var var68: Int = Std.int(this.get_pixelScale() * var65);
        var cptTxt4: Text = this.cptTxt;
        var var73: Float = (var68 - Std.int(cptTxt4.get_textHeight() * cptTxt4.scaleY)) * 0.5;
        cptTxt2.posChanged = true;
        cptTxt2.x = var62;
        cptTxt2.posChanged = true;
        cptTxt2.y = var73;
        this.cptTxt.get_pixelScale = this.get_pixelScale;
        this.cptTxt.onResize();
        var icon2: h2d.Bitmap = this.icon;
        var var82: Float = 0.5 * this.get_pixelScale();
        icon2.posChanged = true;
        icon2.scaleX = var82;
        icon2.posChanged = true;
        icon2.scaleY = var82;
        var icon3: h2d.Bitmap = this.icon;
        var cptTxtX: Float = this.cptTxt.x;
        var cptTxt5: Text = this.cptTxt;
        var var100: Float = cptTxtX + Std.int(cptTxt5.get_textWidth() * cptTxt5.scaleX) + this.icon.getSize(null).xMax * 0.5;
        var var103: Float = HeartCounter.WIDTH;
        var var113: Float = (var100 + Std.int(this.get_pixelScale() * var103) - 12.0) * 0.5;
        var var116: Float = HeartCounter.HEIGHT;
        var var122: Float = Std.int(this.get_pixelScale() * var116) * 0.5;
        icon3.posChanged = true;
        icon3.x = var113;
        icon3.posChanged = true;
        icon3.y = var122;
    }

    public function highlight(color: Int = 16762368, time: Float = 1.75): Void {
        var p: HParticle;
        var var84: Float;
        var pFps2: Int;
        var pFps: Float;
        var var87: Float;
        var var89: Float;
        var var96: Float;
        var var101: Float;
        var var102: Float;
        var var116: Float;
        var var123: Float;
        var var135: Float;
        var var139: Float;
        var var140: Float;
        var pps: Int = 6;
        var nparts: Int = Math.round(time * pps);
        var t: h2d.Tile = Assets.fx.getTile("squareGlow", 0, 0.5, 0.5, null);
        var var17: Main = Main.ME;
        var var21: Float = HeartCounter.WIDTH;
        var var58: Float = Std.int(this.get_pixelScale() * var21) * 0.5;
        var var60: Int = HeartCounter.HEIGHT;
        var pt: h2d.col.Point = var17.localToGlobal(this, var58, Std.int(this.get_pixelScale() * var60) * 0.5);
        var var68: Float = HeartCounter.WIDTH;
        var pscaleW: Float = Std.int(this.get_pixelScale() * var68) / t.width;
        var var75: Float = HeartCounter.HEIGHT;
        var pscaleH: Float = Std.int(this.get_pixelScale() * var75) / t.height;
        for (i in 0...nparts) {
            p = HUD.ME.createPart(t, pt.x, pt.y, false);
            var84 = i / (nparts - 1);
            pFps2 = p.fps;
            pFps = p.fps;
            var87 = var84 * time * pFps;
            var89 = (var84 * time * pFps < 0.0 ? 0.0 : var87);
            p.visible = !p.killed && var89 <= 0.0;
            p.delayF = var89;
            var96 = 16777215 >>> 16;
            var101 = ((color >>> 16) - var96) * 1.0;
            var102 = var96 + var101;
            p.r = Std.int((var96 + var101 > 0.0 ? var102 + 0.5 : (var102 < 0.0 ? var102 - 0.5 : 0.0))) / 255.0;
            var116 = 16777215 >>> 8 & 255;
            var123 = var116 + ((color >>> 8 & 255) - var116) * 1.0;
            p.g = Std.int((var123 > 0.0 ? var123 + 0.5 : (var123 < 0.0 ? var123 - 0.5 : 0.0))) / 255.0;
            var135 = 16777215 & 255;
            var139 = ((color & 255) - var135) * 1.0;
            var140 = var135 + var139;
            p.b = Std.int((var135 + var139 > 0.0 ? var140 + 0.5 : (var140 < 0.0 ? var140 - 0.5 : 0.0))) / 255.0;
            p.scaleX = pscaleW;
            p.scaleY = pscaleH;
            p.ds = pscaleW * 0.025;
            p.setFadeS(1.0, 0.0, 0.3);
            p.set_lifeS(0.0);
        }
    }

    public override function getBoundsRec(relativeTo: h2d.Object<Dynamic>, out: h2d.col.Bounds, forSize: Bool): Void {
        super.syncPos();
        var var7: Float = HeartCounter.WIDTH;
        var var18: Int = Std.int(this.get_pixelScale() * var7);
        var var11: Int = HeartCounter.HEIGHT;
        var var21: Float = this.get_pixelScale() * var11;
        super.addBounds(relativeTo, out, 0.0, 0.0, var18, Std.int(var21));
    }

    public dynamic function get_pixelScale(): Float {
        return Main.ME.pixelScale;
    }
}
