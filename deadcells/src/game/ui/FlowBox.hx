// This file has been completely decompiled.
package ui;

import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpritePivot;
import ui.UIBox;

class FlowBox extends h2d.Flow {
    public var box: UIBox;
    public var blackBG: HSprite;
    public var padH: Float;
    public var padV: Float;
    public var padTop: Null<Float>;
    public var padBot: Null<Float>;
    public var padLeft: Null<Float>;
    public var padRight: Null<Float>;

    public function new(p: h2d.Object) {
        this.padRight = null;
        this.padLeft = null;
        this.padBot = null;
        this.padTop = null;
        this.padV = 0.0;
        this.padH = 0.0;
        super(p);
    }

    public static function createBoxValidationWithBiomeParam(p: h2d.Object, padH: Float = 0.0, padV: Float = 0.0): FlowBox {
        var fb: FlowBox = FlowBox.createBoxValidation(p, padH, padV, true, null);
        var biome: { var ambient: Int; @:optional var ambientScale: Null<Float>; @:optional var atlasName: String; @:optional var camEffects: { @:optional var ambianceChangeBufferSize: Null<Float>; @:optional var camFogBotAlpha: Null<Float>; @:optional var camFogBotColor: Null<Int>; @:optional var camFogTopAlpha: Null<Float>; @:optional var camFogTopColor: Null<Int>; @:optional var lensDustBigAlpha: Null<Float>; @:optional var lensDustBigColor: Null<Int>; @:optional var lensDustSmallAlpha: Null<Float>; @:optional var lensDustSmallColor: Null<Int>; }; var celShadow: Int; @:optional var cloud: Null<Int>; @:optional var commonAtlas: Null<Int>; var floorJunkDensity: Float; var floorStamps: Float; var fog: Int; var fogScale: Float; @:optional var glowData: Array<DynElem>; @:optional var id: String; @:optional var lavaBg: Null<Int>; @:optional var lavaSurface: Null<Int>; @:optional var layers: Array<DynElem>; @:optional var lightColors: Array<{ var color: Int; var conf: String; @:optional var decayPower: Null<Float>; @:optional var decayStart: Null<Float>; @:optional var depth: Null<Float>; var intensity: Dynamic; var radius: Dynamic; }>; var oneWayOpaque: Bool; @:optional var reverbKind: Null<Int>; @:optional var reverbMix: Null<Float>; @:optional var scatterConf: String; var smoke: Int; @:optional var smokeShader: { @:optional var alpha: Null<Float>; @:optional var contrib: Null<Float>; @:optional var mode: Null<Int>; @:optional var power: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; }; @:optional var uiProps: { var alphaBlack: Float; var alphaBlue: Float; var alphaGradientBot: Float; }; var vegetation: Float; var vegetationRandScale: Bool; var wallJunkDensity: Float; var water: Int; @:optional var waterLight: Null<Int>; } = (pr.Game.ME != null && pr.Game.ME.curLevel != null ? (cast pr.Game.ME.curLevel.map.biome) : null);
        var alphaBlue2: Float;
        if (biome != null) {
            alphaBlue2 = biome.uiProps.alphaBlue;
        } else {
            var keyBlue: String = "co_defaultOpacityBlue";
            var v02: Null<Float> = (cast Data.gui.byId.get(keyBlue) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
            if (v02 == null) {
                throw "Castle - GUI : there is no float value for " + keyBlue;
            }
            alphaBlue2 = cast(v02, Float);
        }
        fb.box.alpha = alphaBlue2;
        var alphaBlack2: Float;
        if (biome != null) {
            alphaBlack2 = biome.uiProps.alphaBlack;
        } else {
            var keyBlack: String = "co_defaultOpacityBlack";
            var v03: Null<Float> = (cast Data.gui.byId.get(keyBlack) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
            if (v03 == null) {
                throw "Castle - GUI : there is no float value for " + keyBlack;
            }
            alphaBlack2 = cast(v03, Float);
        }
        fb.blackBG.alpha = alphaBlack2;
        return fb;
    }

    public static function createBoxValidation(p: h2d.Object, padH: Float = 0.0, padV: Float = 0.0, withBlackBG: Bool = false, logo: Null<Bool> = false): FlowBox {
        var fb: FlowBox = new FlowBox(p);
        if (withBlackBG) {
            var hSprite: HSprite = new HSprite(Assets.ui, "walterWhite", 0, null);
            var zzParent: h2d.Object = null;
            if (zzParent != null) {
                zzParent.addChild(hSprite);
            }
            var pivot: SpritePivot = hSprite.pivot;
            pivot.centerFactorX = 0.0;
            pivot.centerFactorY = 0.0;
            pivot.usingFactor = true;
            pivot.isUndefined = false;
            var zzSmooth: Null<Bool> = null;
            if (zzSmooth != null) {
                hSprite.smooth = zzSmooth;
            }
            fb.blackBG = hSprite;
            var blackBGColor: h3d.Vector = fb.blackBG.color;
            var value: Null<Float> = 1.0;
            if (value == null) {
                value = 1.0;
            }
            var color: Int = Std.int(cast(value, Float) * 255.0) << 24 | 0;
            blackBGColor.x = (color >> 16 & 255) / 255.0;
            blackBGColor.y = (color >> 8 & 255) / 255.0;
            blackBGColor.z = (color & 255) / 255.0;
            blackBGColor.w = (color >>> 24) / 255.0;
            fb.addChild(fb.blackBG);
            fb.getProperties(fb.blackBG).set_isAbsolute(true);
        }
        fb.box = UIBox.drawBoxValidation(0.0, 0.0, 0, 0, logo, null);
        fb.addChild(fb.box);
        fb.getProperties(fb.box).set_isAbsolute(true);
        fb.padH = padH;
        fb.padV = padV;
        return fb;
    }

    public static function createBoxMain(p: h2d.Object, padH: Int, padV: Int, bgColor: Null<Int>): FlowBox {
        var fb: FlowBox = new FlowBox(p);
        fb.box = UIBox.drawBoxMain(0.0, 0.0, 0, 0, bgColor, null);
        fb.addChild(fb.box);
        fb.getProperties(fb.box).set_isAbsolute(true);
        fb.padH = padH;
        fb.padV = padV;
        return fb;
    }

    public static function createBoxInfo(p: h2d.Object, padH: Int, padV: Int, col: Null<Int> = 1383997, alpha: Null<Float> = 0.8): FlowBox {
        var fb: FlowBox = new FlowBox(p);
        fb.box = UIBox.drawBoxInfo(0.0, 0.0, padH, padV, col, alpha, null);
        fb.addChild(fb.box);
        fb.getProperties(fb.box).set_isAbsolute(true);
        fb.padH = padH;
        fb.padV = padV;
        fb.box.setBgAlpha(alpha);
        return fb;
    }

    public static function createBoxBlueAssist(p: h2d.Object, padH: Int, padV: Int, bgColor: Int): FlowBox {
        var fb: FlowBox = new FlowBox(p);
        fb.box = UIBox.drawBoxBlueAssist(0.0, 0.0, 0, 0, bgColor);
        fb.addChild(fb.box);
        fb.getProperties(fb.box).set_isAbsolute(true);
        fb.padH = padH;
        fb.padV = padV;
        return fb;
    }

    public function get_pixelScale(): Float {
        return Main.ME.pixelScale;
    }

    public override function removeChildren(): Void {
        super.removeChildren();
        super.addChild(this.box);
        super.getProperties(this.box).set_isAbsolute(true);
        if (this.blackBG != null) {
            super.addChild(this.blackBG);
            super.getProperties(this.blackBG).set_isAbsolute(true);
        }
    }

    public override function reflow(): Void {
        var n: Int;
        if (this.padTop != null) {
            var padTop: Float = cast(this.padTop, Float);
            n = Std.int(this.get_pixelScale() * padTop);
        } else {
            n = Std.int(this.padV * this.get_pixelScale());
        }
        super.set_paddingTop(n);
        var n2: Int;
        if (this.padBot != null) {
            var padBot: Float = cast(this.padBot, Float);
            n2 = Std.int(this.get_pixelScale() * padBot);
        } else {
            n2 = Std.int(this.padV * this.get_pixelScale());
        }
        super.set_paddingBottom(n2);
        var n3: Int;
        if (this.padLeft != null) {
            var padLeft: Float = cast(this.padLeft, Float);
            n3 = Std.int(this.get_pixelScale() * padLeft);
        } else {
            n3 = Std.int(this.padH * this.get_pixelScale());
        }
        super.set_paddingLeft(n3);
        var n4: Int;
        if (this.padRight != null) {
            var padRight: Float = cast(this.padRight, Float);
            n4 = Std.int(this.get_pixelScale() * padRight);
        } else {
            n4 = Std.int(this.padH * this.get_pixelScale());
        }
        super.set_paddingRight(n4);
        super.reflow();
        this.box.onResize(1.0, 1.0);
        this.box.onResize(super.get_outerWidth(), super.get_outerHeight());
        var box4: UIBox = this.box;
        var outerWidth: Int = super.get_outerWidth();
        var box2: UIBox = this.box;
        var x: Float = outerWidth - (box2.wid + Std.int(box2.padH * box2.get_pixelScale()) * 2) >> 1;
        var outerHeight: Int = super.get_outerHeight();
        var box3: UIBox = this.box;
        var y: Int = outerHeight - (box3.hei + Std.int(box3.padV * box3.get_pixelScale()) * 2) >> 1;
        box4.x = x;
        box4.y = y;
        if (this.blackBG != null) {
            var blackBG2: HSprite = this.blackBG;
            var box5: UIBox = this.box;
            var n5: Int = box5.wid + Std.int(box5.padH * box5.get_pixelScale()) * 2;
            var n6: Int = Std.int(2.0 * Main.ME.pixelScale) * 2;
            blackBG2.scaleX = n5 - n6;
            var blackBG3: HSprite = this.blackBG;
            var box6: UIBox = this.box;
            var n7: Int = box6.hei + Std.int(box6.padV * box6.get_pixelScale()) * 2;
            var n8: Int = Std.int(2.0 * Main.ME.pixelScale) * 2;
            blackBG3.scaleY = n7 - n8;
            var blackBG4: HSprite = this.blackBG;
            var x2: Float = this.box.x + Std.int(2.0 * Main.ME.pixelScale);
            var y2: Float = this.box.y + Std.int(2.0 * Main.ME.pixelScale);
            blackBG4.x = x2;
            blackBG4.y = y2;
        }
    }
}
