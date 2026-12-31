// This file has been completely decompiled.
package ui.hud;

import ui.HUD;
import libs.heaps.HParticle;
import libs.misc.Tweenie.TType;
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

    public dynamic function get_pixelScale(): Float {
        return Main.ME.pixelScale;
    }

    public var bg: h2d.ScaleGrid;
    public var icon: h2d.Bitmap;
    public var cptTxt: Text;
    public var value: Int;

    public function new(p: h2d.Object, ctrlBg: Bool = true) {
        super(p);
        this.bg = new h2d.ScaleGrid(Assets.ui.getTile("boxHud"), 2, 2, null);
        super.addChildAt(this.bg, HeartCounter.DP_BG);
        this.setIcon();
        this.setCount(0);
        this.onResize();
    }

    public function setIcon(): Void {
        if (this.icon != null) {
            var icon: h2d.Bitmap = this.icon;
            if (icon != null && icon.parent != null) {
                icon.parent.removeChild(icon);
            }
        }
        var tile: h2d.Tile = Assets.gameElements.getTile("RichterHeart");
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
        var _tween: Tween = HUD.ME.tw.create_(function(): Dynamic { return this.cptTxt.customScale; }, function(_setV: Dynamic): Void { this.cptTxt.customScale = cast(_setV, Float); }, 1.0, 1.5, TType.TEaseOut, 200.0);
        var txtGrow: Tween = _tween;
        _tween.onUpdate = function() {
        var arg0CptTxt: Text = this.cptTxt;
        var width: Float = HeartCounter.WIDTH;
        var n: Int = Std.int(this.get_pixelScale() * width);
        var arg0CptTxt2: Text = this.cptTxt;
        var x: Float = (n - Std.int(arg0CptTxt2.get_textWidth() * arg0CptTxt2.scaleX)) * 0.2;
        var height: Float = HeartCounter.HEIGHT;
        var n2: Int = Std.int(this.get_pixelScale() * height);
        var arg0CptTxt3: Text = this.cptTxt;
        var y: Float = (n2 - Std.int(arg0CptTxt3.get_textHeight() * arg0CptTxt3.scaleY)) * 0.5;
        arg0CptTxt.x = x;
        arg0CptTxt.y = y;
        this.cptTxt.onResize();
    };
        _tween.onEnd = function() {
        this.cptTxt.set_text("" + this.value);
        var _tween: Tween = HUD.ME.tw.create_(function(): Dynamic { return this.cptTxt.customScale; }, function(_setV: Dynamic): Void { this.cptTxt.customScale = cast(_setV, Float); }, 1.5, 1.0, TType.TEaseIn, 200.0);
        var txtReduce: Tween = _tween;
        _tween.onUpdate = function() {
        var arg0CptTxt: Text = this.cptTxt;
        var width: Float = HeartCounter.WIDTH;
        var n: Int = Std.int(this.get_pixelScale() * width);
        var arg0CptTxt2: Text = this.cptTxt;
        var x: Float = (n - Std.int(arg0CptTxt2.get_textWidth() * arg0CptTxt2.scaleX)) * 0.2;
        var height: Float = HeartCounter.HEIGHT;
        var n2: Int = Std.int(this.get_pixelScale() * height);
        var arg0CptTxt3: Text = this.cptTxt;
        var y: Float = (n2 - Std.int(arg0CptTxt3.get_textHeight() * arg0CptTxt3.scaleY)) * 0.5;
        arg0CptTxt.x = x;
        arg0CptTxt.y = y;
        this.cptTxt.onResize();
        };
    };
    }

    public function onResize(): Void {
        var bg2: h2d.ScaleGrid = this.bg;
        var pixelScale: Float = this.get_pixelScale();
        bg2.scaleX = pixelScale;
        bg2.scaleY = pixelScale;
        var bg4: h2d.ScaleGrid = this.bg;
        var width: Float = HeartCounter.WIDTH;
        var n: Int = Std.int(this.get_pixelScale() * width);
        var pixelScale2: Float = this.get_pixelScale();
        bg4.set_width(Std.int(n / pixelScale2));
        var bg3: h2d.ScaleGrid = this.bg;
        var height: Float = HeartCounter.HEIGHT;
        var n2: Int = Std.int(this.get_pixelScale() * height);
        var pixelScale3: Float = this.get_pixelScale();
        bg3.set_height(Std.int(n2 / pixelScale3));
        var cptTxt2: Text = this.cptTxt;
        var width2: Float = HeartCounter.WIDTH;
        var n3: Int = Std.int(this.get_pixelScale() * width2);
        var cptTxt3: Text = this.cptTxt;
        var x: Float = (n3 - Std.int(cptTxt3.get_textWidth() * cptTxt3.scaleX)) * 0.2;
        var height2: Float = HeartCounter.HEIGHT;
        var n4: Int = Std.int(this.get_pixelScale() * height2);
        var cptTxt4: Text = this.cptTxt;
        var y: Float = (n4 - Std.int(cptTxt4.get_textHeight() * cptTxt4.scaleY)) * 0.5;
        cptTxt2.x = x;
        cptTxt2.y = y;
        this.cptTxt.get_pixelScale = this.get_pixelScale;
        this.cptTxt.onResize();
        var icon2: h2d.Bitmap = this.icon;
        var scaleX: Float = 0.5 * this.get_pixelScale();
        icon2.scaleX = scaleX;
        icon2.scaleY = scaleX;
        var icon3: h2d.Bitmap = this.icon;
        var cptTxtX: Float = this.cptTxt.x;
        var cptTxt5: Text = this.cptTxt;
        var value: Float = cptTxtX + Std.int(cptTxt5.get_textWidth() * cptTxt5.scaleX) + this.icon.getSize(null).xMax * 0.5;
        var width3: Float = HeartCounter.WIDTH;
        var x2: Float = (value + Std.int(this.get_pixelScale() * width3) - 12.0) * 0.5;
        var height3: Float = HeartCounter.HEIGHT;
        var y2: Float = Std.int(this.get_pixelScale() * height3) * 0.5;
        icon3.x = x2;
        icon3.y = y2;
    }

    public function highlight(color: Int = 16762368, time: Float = 1.75): Void {
        var pps: Int = 6;
        var nparts: Int = Math.round(time * pps);
        var t: h2d.Tile = Assets.fx.getTile("squareGlow", 0, 0.5, 0.5, null);
        var me: Main = Main.ME;
        var width: Float = HeartCounter.WIDTH;
        var value: Float = Std.int(this.get_pixelScale() * width) * 0.5;
        var height: Int = HeartCounter.HEIGHT;
        var pt: h2d.col.Point = me.localToGlobal(this, value, Std.int(this.get_pixelScale() * height) * 0.5);
        var width2: Float = HeartCounter.WIDTH;
        var pscaleW: Float = Std.int(this.get_pixelScale() * width2) / t.width;
        var height2: Float = HeartCounter.HEIGHT;
        var pscaleH: Float = Std.int(this.get_pixelScale() * height2) / t.height;
        for (i in 0...nparts) {
            var p: HParticle;
            p = HUD.ME.createPart(t, pt.x, pt.y, false);
            var value2: Float;
            value2 = i / (nparts - 1);
            var pFps2: Int;
            pFps2 = p.fps;
            var pFps: Float;
            pFps = p.fps;
            var value3: Float;
            value3 = value2 * time * pFps;
            var value4: Float;
            value4 = (value2 * time * pFps < 0.0 ? 0.0 : value3);
            p.visible = !p.killed && value4 <= 0.0;
            p.delayF = value4;
            var value5: Float;
            var rtChannelWeight: Float = 1.0;
            value5 = (((16777215 : UInt) >>> 16) : UInt);
            var value6: Float;
            value6 = (((color >>> 16) : UInt) - value5) * rtChannelWeight;
            var value7: Float;
            value7 = value5 + value6;
            p.r = Std.int((value7 > 0.0 ? value7 + 0.5 : (value7 < 0.0 ? value7 - 0.5 : 0.0))) / 255.0;
            var value8: Float;
            value8 = (((16777215 : UInt) >>> 8 & 255) : UInt);
            var value9: Float;
            value9 = value8 + (((color >>> 8 & 255) : UInt) - value8) * rtChannelWeight;
            p.g = Std.int((value9 > 0.0 ? value9 + 0.5 : (value9 < 0.0 ? value9 - 0.5 : 0.0))) / 255.0;
            var value10: Float;
            value10 = (((16777215 : UInt) & 255) : UInt);
            var value11: Float;
            value11 = (((color & 255) : UInt) - value10) * rtChannelWeight;
            var value12: Float;
            value12 = value10 + value11;
            p.b = Std.int((value12 > 0.0 ? value12 + 0.5 : (value12 < 0.0 ? value12 - 0.5 : 0.0))) / 255.0;
            p.scaleX = pscaleW;
            p.scaleY = pscaleH;
            p.ds = pscaleW * 0.025;
            p.setFadeS(1.0, 0.0, 0.3);
            p.set_lifeS(0.0);
        }
    }

    public override function getBoundsRec(relativeTo: h2d.Object, out: h2d.col.Bounds, forSize: Bool): Void {
        super.syncPos();
        var width: Float = HeartCounter.WIDTH;
        var n: Int = Std.int(this.get_pixelScale() * width);
        var height: Int = HeartCounter.HEIGHT;
        var value: Float = this.get_pixelScale() * height;
        super.addBounds(relativeTo, out, 0.0, 0.0, n, Std.int(value));
    }
}
