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

    public function new(p: h2d.Object<Dynamic>) {
        this.padRight = null;
        this.padLeft = null;
        this.padBot = null;
        this.padTop = null;
        this.padV = 0.0;
        this.padH = 0.0;
        super(p);
    }

    public static function createBoxValidationWithBiomeParam(p: h2d.Object<Dynamic>, padH: Float = 0.0, padV: Float = 0.0): FlowBox {
        var fb: FlowBox = FlowBox.createBoxValidation(p, padH, padV, true, null);
        var biome: { var ambient: Int; @:optional var ambientScale: Null<Float>; @:optional var atlasName: String; @:optional var camEffects: { @:optional var ambianceChangeBufferSize: Null<Float>; @:optional var camFogBotAlpha: Null<Float>; @:optional var camFogBotColor: Null<Int>; @:optional var camFogTopAlpha: Null<Float>; @:optional var camFogTopColor: Null<Int>; @:optional var lensDustBigAlpha: Null<Float>; @:optional var lensDustBigColor: Null<Int>; @:optional var lensDustSmallAlpha: Null<Float>; @:optional var lensDustSmallColor: Null<Int>; }; var celShadow: Int; @:optional var cloud: Null<Int>; @:optional var commonAtlas: Null<Int>; var floorJunkDensity: Float; var floorStamps: Float; var fog: Int; var fogScale: Float; @:optional var glowData: Array<DynElem>; @:optional var id: String; @:optional var lavaBg: Null<Int>; @:optional var lavaSurface: Null<Int>; @:optional var layers: Array<DynElem>; @:optional var lightColors: Array<{ var color: Int; var conf: String; @:optional var decayPower: Null<Float>; @:optional var decayStart: Null<Float>; @:optional var depth: Null<Float>; var intensity: Dynamic; var radius: Dynamic; }>; var oneWayOpaque: Bool; @:optional var reverbKind: Null<Int>; @:optional var reverbMix: Null<Float>; @:optional var scatterConf: String; var smoke: Int; @:optional var smokeShader: { @:optional var alpha: Null<Float>; @:optional var contrib: Null<Float>; @:optional var mode: Null<Int>; @:optional var power: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; }; @:optional var uiProps: { var alphaBlack: Float; var alphaBlue: Float; var alphaGradientBot: Float; }; var vegetation: Float; var vegetationRandScale: Bool; var wallJunkDensity: Float; var water: Int; @:optional var waterLight: Null<Int>; } = (pr.Game.ME != null && pr.Game.ME.curLevel != null ? (cast pr.Game.ME.curLevel.map.biome) : null);
        var var16: Float;
        if (biome != null) {
            var16 = biome.uiProps.alphaBlue;
        } else {
            var keyBlue: String = "co_defaultOpacityBlue";
            var v02: Null<Float> = (cast Data.gui.byId.get(keyBlue) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
            if (v02 == null) {
                throw "Castle - GUI : there is no float value for " + keyBlue;
            }
            var16 = cast(v02, Float);
        }
        fb.box.alpha = var16;
        var var27: Float;
        if (biome != null) {
            var27 = biome.uiProps.alphaBlack;
        } else {
            var keyBlack: String = "co_defaultOpacityBlack";
            var v03: Null<Float> = (cast Data.gui.byId.get(keyBlack) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
            if (v03 == null) {
                throw "Castle - GUI : there is no float value for " + keyBlack;
            }
            var27 = cast(v03, Float);
        }
        fb.blackBG.alpha = var27;
        return fb;
    }

    public static function createBoxValidation(p: h2d.Object<Dynamic>, padH: Float = 0.0, padV: Float = 0.0, withBlackBG: Bool = false, logo: Null<Bool> = false): FlowBox {
        var fb: FlowBox = new FlowBox(p);
        if (withBlackBG) {
            var hSprite: HSprite = new HSprite(Assets.ui, "walterWhite", 0, null);
            var zzParent0: h2d.Object<Dynamic> = null;
            if (zzParent0 != null) {
                zzParent0.addChild(hSprite);
            }
            var pivot2: SpritePivot = hSprite.pivot;
            pivot2.centerFactorX = 0.0;
            pivot2.centerFactorY = 0.0;
            pivot2.usingFactor = true;
            pivot2.isUndefined = false;
            var zzSmooth0: Null<Bool> = null;
            if (zzSmooth0 != null) {
                hSprite.smooth = zzSmooth0;
            }
            fb.blackBG = hSprite;
            var blackBGColor: h3d.Vector = fb.blackBG.color;
            var var25: Null<Float> = 1.0;
            if (var25 == null) {
                var25 = 1.0;
            }
            var var27: Int = Std.int(cast(var25, Float) * 255.0) << 24 | 0;
            blackBGColor.x = (var27 >> 16 & 255) / 255.0;
            blackBGColor.y = (var27 >> 8 & 255) / 255.0;
            blackBGColor.z = (var27 & 255) / 255.0;
            blackBGColor.w = (var27 >>> 24) / 255.0;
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

    public static function createBoxMain(p: h2d.Object<Dynamic>, padH: Int, padV: Int, bgColor: Null<Int>): FlowBox {
        var fb: FlowBox = new FlowBox(p);
        fb.box = UIBox.drawBoxMain(0.0, 0.0, 0, 0, bgColor, null);
        fb.addChild(fb.box);
        fb.getProperties(fb.box).set_isAbsolute(true);
        fb.padH = padH;
        fb.padV = padV;
        return fb;
    }

    public static function createBoxInfo(p: h2d.Object<Dynamic>, padH: Int, padV: Int, col: Null<Int> = 1383997, alpha: Null<Float> = 0.8): FlowBox {
        var fb: FlowBox = new FlowBox(p);
        fb.box = UIBox.drawBoxInfo(0.0, 0.0, padH, padV, col, alpha, null);
        fb.addChild(fb.box);
        fb.getProperties(fb.box).set_isAbsolute(true);
        fb.padH = padH;
        fb.padV = padV;
        fb.box.setBgAlpha(alpha);
        return fb;
    }

    public static function createBoxBlueAssist(p: h2d.Object<Dynamic>, padH: Int, padV: Int, bgColor: Int): FlowBox {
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
        var var6: Int;
        if (this.padTop != null) {
            var padTop2: Float = cast(this.padTop, Float);
            var6 = Std.int(this.get_pixelScale() * padTop2);
        } else {
            var6 = Std.int(this.padV * this.get_pixelScale());
        }
        super.set_paddingTop(var6);
        var var7: Int;
        if (this.padBot != null) {
            var padBot2: Float = cast(this.padBot, Float);
            var7 = Std.int(this.get_pixelScale() * padBot2);
        } else {
            var7 = Std.int(this.padV * this.get_pixelScale());
        }
        super.set_paddingBottom(var7);
        var var8: Int;
        if (this.padLeft != null) {
            var padLeft2: Float = cast(this.padLeft, Float);
            var8 = Std.int(this.get_pixelScale() * padLeft2);
        } else {
            var8 = Std.int(this.padH * this.get_pixelScale());
        }
        super.set_paddingLeft(var8);
        var var9: Int;
        if (this.padRight != null) {
            var padRight2: Float = cast(this.padRight, Float);
            var9 = Std.int(this.get_pixelScale() * padRight2);
        } else {
            var9 = Std.int(this.padH * this.get_pixelScale());
        }
        super.set_paddingRight(var9);
        super.reflow();
        this.box.onResize(1.0, 1.0);
        this.box.onResize(super.get_outerWidth(), super.get_outerHeight());
        var box4: UIBox = this.box;
        var outerWidth: Int = super.get_outerWidth();
        var box2: UIBox = this.box;
        var var76: Float = outerWidth - (box2.wid + Std.int(box2.padH * box2.get_pixelScale()) * 2) >> 1;
        var outerHeight: Int = super.get_outerHeight();
        var box3: UIBox = this.box;
        var var86: Int = outerHeight - (box3.hei + Std.int(box3.padV * box3.get_pixelScale()) * 2) >> 1;
        box4.posChanged = true;
        box4.x = var76;
        box4.posChanged = true;
        box4.y = var86;
        if (this.blackBG != null) {
            var blackBG2: HSprite = this.blackBG;
            var box5: UIBox = this.box;
            var var100: Int = box5.wid + Std.int(box5.padH * box5.get_pixelScale()) * 2;
            var var106: Int = Std.int(2.0 * Main.ME.pixelScale) * 2;
            blackBG2.posChanged = true;
            blackBG2.scaleX = var100 - var106;
            var blackBG3: HSprite = this.blackBG;
            var box6: UIBox = this.box;
            var var121: Int = box6.hei + Std.int(box6.padV * box6.get_pixelScale()) * 2;
            var var129: Int = Std.int(2.0 * Main.ME.pixelScale) * 2;
            blackBG3.posChanged = true;
            blackBG3.scaleY = var121 - var129;
            var blackBG4: HSprite = this.blackBG;
            var var143: Float = this.box.x + Std.int(2.0 * Main.ME.pixelScale);
            var var152: Float = this.box.y + Std.int(2.0 * Main.ME.pixelScale);
            blackBG4.posChanged = true;
            blackBG4.x = var143;
            blackBG4.posChanged = true;
            blackBG4.y = var152;
        }
    }
}
