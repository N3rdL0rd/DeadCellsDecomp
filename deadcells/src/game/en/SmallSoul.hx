// This file has been completely decompiled.
package en;

import libs.MLib;
import libs.gx.MathEx;
import libs.heaps.HParticle;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSpriteBatch;
import libs.misc.Color;
import libs.misc.Lib;
import shader.GlowKey;
class SmallSoul extends Entity {
    public static var __clid: Int = hxbit.Serializer.registerClass(en.SmallSoul);
    public static var __eclids: Array<Int> = [64574, 38538];

    public var customSbAdd: HSpriteBatch;
    public var mainColor: Int;
    public var sideColor: Int;
    public var rAccu: Float;
    public var targetX: Null<Float>;
    public var targetY: Null<Float>;
    public var followFactor: Float;
    public var eyeVisible: Bool;
    public var eyeColor: Int;
    public var charged: Bool;
    public var angTrail: Float;
    public var even: Bool;

    public function new(lvl: pr.Level, x: Int, y: Int, active: Bool = true) {
        this.even = false;
        this.angTrail = Math.PI * 0.5;
        this.charged = false;
        this.eyeColor = 16755200;
        this.eyeVisible = false;
        this.followFactor = 1.0;
        this.targetY = null;
        this.targetX = null;
        this.rAccu = 0.0;
        super(lvl, x, y);
        this.hei = 12.0;
        this.radius = 6.0;
        this.baseWeight = 0.0;
        this.frict = 0.9;
        super.set_targetable(false);
        super.disableAllPhysics();
        super.setAffectS(21, 99999.0);
        super.setAffectS(18, 99999.0);
        super.setAffectS(73, 99999.0);
        this.visible = active;
    }

    public override function shouldSave(): Bool {
        return false;
    }

    public function setActive(active: Bool): Void {
        this.visible = active;
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.initSprite(Assets.fx, "smallSoul", 0.5, 0.5, null, false, null, null);
        this.overrideColor(5583871, null);
        super.set_easeSpritePos(true);
        var assetsFx: SpriteLib = Assets.fx;
        if (assetsFx.pages.length > 1) {
            throw "Cannot access tile when there is multiple pages";
        }
        this.customSbAdd = new HSpriteBatch(assetsFx.pages[0], this.spr);
        this.customSbAdd.blendMode = h2d.BlendMode.Add;
        this.customSbAdd.hasRotationScale = true;
    }

    public function overrideColor(color: Int, offColor: Null<Int>): Void {
        this.mainColor = color;
        var b: Bool = (cast offColor : Dynamic) != null;
        var var3: Int = (b ? cast(offColor, Int) : color);
        this.sideColor = var3;
        super.setGlowColor(color, this.sideColor, null, null);
        var tex: h3d.mat.Texture = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("rgbCloud.png", hxd.res.Image); }) : hxd.res.Image).toTexture();
        var glowShader: GlowKey = (cast this.spr.getShader(GlowKey) : GlowKey);
        glowShader.animationMap__ = tex;
    }

    public override function preUpdate(): Void {
        super.preUpdate();
        this.rAccu = this._level.accu * 0.5;
    }

    public function setPosEased(x: Float, y: Float): Void {
        this.cx = Std.int(x / 24.0);
        this.cy = Std.int(y / 24.0);
        this.xr = (x - this.cx * 24) / 24.0;
        this.yr = (y - this.cy * 24) / 24.0;
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        if (this.targetX == null || this.targetY == null) {
            return;
        }
        if (!this.cd.fastCheck.exists(1438646272)) {
            var var7: Float = (this.cx + this.xr) * 24.0;
            var x: Float = var7 + (cast(this.targetX, Float) - var7) * 0.3;
            var var27: Float = (this.cy + this.yr) * 24.0;
            var y: Float = var27 + (cast(this.targetY, Float) - var27) * 0.3;
            this.setPosEased(x, y);
        } else {
            this.frict = Math.max(0.0, 1.0 - 0.1 * this.followFactor);
            var speedVector: h2d.col.Point = new h2d.col.Point(cast(this.targetX, Float) - (this.cx + this.xr) * 24.0, cast(this.targetY, Float) - (this.cy + this.yr) * 24.0);
            speedVector.x *= 0.01;
            speedVector.y *= 0.01;
            var var61: Float = speedVector.x * 0.05;
            speedVector.x = this.dx + var61 * this.followFactor;
            var var68: Float = speedVector.y * 0.1;
            speedVector.y = this.dy + var68 * this.followFactor;
            var maxSpeed: Float = 1.5;
            var var79: Float = Math.sqrt(speedVector.x * speedVector.x + speedVector.y * speedVector.y);
            if (maxSpeed < var79) {
                speedVector.normalize();
                speedVector.x *= maxSpeed;
                speedVector.y *= maxSpeed;
            }
            this.dx = speedVector.x;
            this.dy = speedVector.y;
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        if (this.visible && this.spr != null && this.spr.visible && !this.cd._hasSetF(1902116864, 0.15 * this.cd.baseFps, false)) {
            var wrap: ((Float, Float, Float) -> Float) = MLib.fwrap;
            var sqrt: ((Float) -> Float) = Math.sqrt;
            var sin: ((Float) -> Float) = Math.sin;
            var signMod: ((Float, Float) -> Float) = MLib.hMod;
            var sign: ((Float) -> Int) = MLib.sign;
            var round: ((Float) -> Int) = MLib.round;
            var rnd: ((Float, Float, ?Bool) -> Float) = Lib.rnd;
            var randRange: ((Float, Float, (Void -> Float)) -> Float) = MLib.frandRange;
            var rand: ((Null<Int>, (Void -> Float)) -> Int) = MLib.rand;
            var rad: ((Float) -> Float) = MLib.toRad;
            var rtParticlePow = Math.pow;
            var mod: ((Float, Float) -> Float) = MLib.sMod;
            var min: ((Float, Float) -> Float) = MLib.fmin;
            var max: ((Float, Float) -> Float) = MLib.fmax;
            var lerpColor: ((Int, Int, Float) -> Int) = Color.interpolateInt;
            var lerp: ((Float, Float, Float) -> Float) = MLib.lerp;
            var isNaN: ((Float) -> Bool) = Math.isNaN;
            var isEven: ((Int) -> Bool) = MLib.isEven;
            var irnd: ((Int, Int, ?Bool) -> Int) = Lib.irnd;
            var int: ((Int) -> Int) = (v) -> v;
            var imin: ((Int, Int) -> Int) = MLib.min;
            var floor: ((Float) -> Int) = MLib.floor;
            var distGx: ((Float, Float, Float, Float) -> Float) = MathEx.dist;
            var distBetween: ((Float, Float, Float, Float) -> Float) = Lib.distance;
            var dist: ((Float, Float) -> Float) = MLib.dist2Sq;
            var deg: ((Float) -> Float) = MLib.toDeg;
            var cos: ((Float) -> Float) = Math.cos;
            var fx2: Fx = this._level.fx;
            var headX: Float = (this.cx + this.xr) * 24.0 + this.dx * 0.5;
            var headY: Float = (this.cy + this.yr) * 24.0 + this.dy * 0.5;
            var assetsFxTile: tool.FxTileCache = Assets.fxTile;
            var var52: tool.FxTileCache.FxTile = assetsFxTile._fxShieldBubble[Std.random(assetsFxTile._fxShieldBubble.length)];
            var assetsFxTile2: tool.FxTileCache = Assets.fxTile;
            var var55: tool.FxTileCache.FxTile = assetsFxTile2._fxDirt[Std.random(assetsFxTile2._fxDirt.length)];
            var assetsFxTile3: tool.FxTileCache = Assets.fxTile;
            var var56: tool.FxTileCache.FxTile = assetsFxTile3._fxSmallStar[Std.random(assetsFxTile3._fxSmallStar.length)];
            var var57: ((HParticle) -> Void) = this._level.fx._trackEntity;
            var charged2: Bool = this.charged;
            var customSbAdd2: HSpriteBatch = this.customSbAdd;
            var eyeVisible2: Bool = this.eyeVisible;
            var eyeColor2: Int = this.eyeColor;
            var mainColor2: Int = this.mainColor;
            var sideColor2: Int = this.sideColor;
            var angTrail2: Float = this.angTrail;
            var updateCore: Bool = this.even;
            var clamp: ((Float, Float, Float) -> Float) = MLib.fclamp;
            var ceil: ((Float) -> Int) = MLib.ceil;
            var brightnessInt: ((Int, Float) -> Int) = Color.brightnessInt;
            var atan2: ((Float, Float) -> Float) = Math.atan2;
            var abs: ((Float) -> Float) = MLib.fabs;
            var PIHALF: Float = 1.5707963267948966;
            var PI2: Float = 6.283185307179586;
            var PI: Float = 3.141592653589793;
            var GRID: Int = 24;
            var fx: Fx = fx2;
            var assetCore: tool.FxTileCache.FxTile = var52;
            var assetFlame: tool.FxTileCache.FxTile = var55;
            var assetSmallStar: tool.FxTileCache.FxTile = var56;
            var _trackEntity: ((HParticle) -> Void) = var57;
            var entity: en.SmallSoul = this;
            var charged: Bool = charged2;
            var spriteBatch: HSpriteBatch = customSbAdd2;
            var eyeVisible: Bool = eyeVisible2;
            var eyeColor: Int = eyeColor2;
            var colorCore: Int = mainColor2;
            var colorFlame: Int = sideColor2;
            var angTrail: Float = angTrail2;
            var p: HParticle;
            if (updateCore) {
                p = fx2.allocExternal(customSbAdd2, var52, 0.0, 0.0, (null : { var __alloc: Int; }));
                {
                    var tintRatio: Float = 1.0;
                    var fromR: Float = (cast(16777215, UInt)) >>> 16;
                    var mixR: Float = fromR + ((cast(mainColor2, UInt) >>> 16) - fromR) * tintRatio;
                    p.r = Std.int((mixR > 0.0 ? mixR + 0.5 : (mixR < 0.0 ? mixR - 0.5 : 0.0))) / 255.0;
                    var fromG: Float = (cast(16777215, UInt)) >>> 8 & 255;
                    var mixG: Float = fromG + ((cast(mainColor2, UInt) >>> 8 & 255) - fromG) * tintRatio;
                    p.g = Std.int((mixG > 0.0 ? mixG + 0.5 : (mixG < 0.0 ? mixG - 0.5 : 0.0))) / 255.0;
                    var fromB: Float = (cast(16777215, UInt)) & 255;
                    var mixB: Float = fromB + ((cast(mainColor2, UInt) & 255) - fromB) * tintRatio;
                    p.b = Std.int((mixB > 0.0 ? mixB + 0.5 : (mixB < 0.0 ? mixB - 0.5 : 0.0))) / 255.0;
                }
                p.dx = 0.0;
                p.dy = 0.0;
                p.setFadeS(1.0, 0.2, 0.6);
                p.rotation = rnd(0.0, 6.28);
                p.scaleX = p.scaleY = 0.12;
                p.alphaFlicker = 0.05;
                p.set_lifeS(0.8);
                var n: Int = (charged2 ? 5 : 2);
                for (i in 0...n) {
                    var even: Bool = i % 2 == 0;
                    p = fx.allocExternal(spriteBatch, assetCore, 0.0, 0.0, (null : { var __alloc: Int; }));
                    p.colorAnimS(colorCore, colorFlame, rnd(0.2, 0.3));
                    p.dx = 0.0;
                    p.dy = 0.0;
                    p.setFadeS(rnd(0.5, 0.9), 0.2, 0.6);
                    p.rotation = rnd(0.0, 6.28);
                    p.setScale((even ? 0.0 : 0.11));
                    p.ds = (even ? 0.015 : -0.015);
                    p.dsFrict = ((charged && !even ? rnd(0.9, 1.0) : rnd(0.8, 0.9)));
                    p.alphaFlicker = 0.05;
                    p.set_lifeS(0.8);
                }
                if (charged) {
                    p = fx.allocExternal(spriteBatch, assetSmallStar, 0.0, 0.0, (null : { var __alloc: Int; }));
                    {
                        var tintRatio: Float = 1.0;
                        var fromR: Float = (cast(16777215, UInt)) >>> 16;
                        var mixR: Float = fromR + ((cast(16777215, UInt) >>> 16) - fromR) * tintRatio;
                        p.r = Std.int((mixR > 0.0 ? mixR + 0.5 : (mixR < 0.0 ? mixR - 0.5 : 0.0))) / 255.0;
                        var fromG: Float = (cast(16777215, UInt)) >>> 8 & 255;
                        var mixG: Float = fromG + ((cast(16777215, UInt) >>> 8 & 255) - fromG) * tintRatio;
                        p.g = Std.int((mixG > 0.0 ? mixG + 0.5 : (mixG < 0.0 ? mixG - 0.5 : 0.0))) / 255.0;
                        var fromB: Float = (cast(16777215, UInt)) & 255;
                        var mixB: Float = fromB + ((cast(16777215, UInt) & 255) - fromB) * tintRatio;
                        p.b = Std.int((mixB > 0.0 ? mixB + 0.5 : (mixB < 0.0 ? mixB - 0.5 : 0.0))) / 255.0;
                    }
                    p.setFadeS(rnd(0.8, 0.9), 0.1, 0.5);
                    p.scaleX = p.scaleY = rnd(1.0, 2.0);
                    p.frictX = p.frictY = 0.9;
                    p.scaleMul = 0.97;
                    p.set_lifeS(rnd(0.1, 0.2));
                }
            }
            if (eyeVisible) {
                p = fx.allocExternal(spriteBatch, assetSmallStar, 4.0, 1.0, (null : { var __alloc: Int; }));
                {
                    var tintRatio: Float = 1.0;
                    var fromR: Float = (cast(16777215, UInt)) >>> 16;
                    var mixR: Float = fromR + ((cast(eyeColor, UInt) >>> 16) - fromR) * tintRatio;
                    p.r = Std.int((mixR > 0.0 ? mixR + 0.5 : (mixR < 0.0 ? mixR - 0.5 : 0.0))) / 255.0;
                    var fromG: Float = (cast(16777215, UInt)) >>> 8 & 255;
                    var mixG: Float = fromG + ((cast(eyeColor, UInt) >>> 8 & 255) - fromG) * tintRatio;
                    p.g = Std.int((mixG > 0.0 ? mixG + 0.5 : (mixG < 0.0 ? mixG - 0.5 : 0.0))) / 255.0;
                    var fromB: Float = (cast(16777215, UInt)) & 255;
                    var mixB: Float = fromB + ((cast(eyeColor, UInt) & 255) - fromB) * tintRatio;
                    p.b = Std.int((mixB > 0.0 ? mixB + 0.5 : (mixB < 0.0 ? mixB - 0.5 : 0.0))) / 255.0;
                }
                p.setFadeS(rnd(0.3, 0.5), 0.1, 0.5);
                p.scaleX = p.scaleY = rnd(2.0, 3.0);
                p.frictX = p.frictY = 0.9;
                p.scaleMul = 0.97;
                p.set_lifeS(rnd(0.1, 0.2));
            }
            var scale: Float = 0.5 + (entity.sprScaleX + entity.sprScaleY) * 0.5 * 0.5;
            var i1: Int = 0;
            while (i1 < 3) {
                i1++;
                var ang: Float = rnd(0.0, 6.28);
                var dist1: Int = 2;
                p = fx.allocBg(assetFlame, (((entity.spr != null ? entity.spr.x : (entity.cx + entity.xr) * 24.0)) + cos(ang) * dist1), ((entity.spr != null ? entity.spr.y : (entity.cy + entity.yr) * 24.0)) + sin(ang) * dist1, (null : { var __alloc: Int; }));
                p.colorAnimS(colorCore, colorFlame, rnd(0.3, 0.5));
                p.setFadeS(rnd(0.5, 0.9), 0.2, 0.8);
                p.dx = 0.0;
                p.dy = 0.0;
                p.scaleX = p.scaleY = rnd(1.0, 2.0) * scale;
                p.rotation = rnd(0.0, 6.28);
                p.dr = rnd(0.02, 0.05, true);
                p.ds = 0.1;
                p.dsFrict = 0.8;
                var grav: Float = -rnd(0.05, 0.1) * (charged ? 2 : 1) * scale;
                p.gx = cos(angTrail) * grav;
                p.gy = sin(angTrail) * grav;
                var var520: Float = (charged ? 0.8 : 0.9);
                p.frictY = var520;
                p.frictX = var520;
                p.scaleMul = 0.97;
                p.set_lifeS(0.3);
                p.data0 = 1.0;
                p.userData = entity;
                p.onUpdate = _trackEntity;
            }
            this.even = !this.even;
        }
    }

    public override function getCLID(): Int {
        return en.SmallSoul.__clid;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.rAccu = 0.0;
        this.targetX = null;
        this.targetY = null;
        this.followFactor = 1.0;
        this.eyeVisible = false;
        this.eyeColor = 16755200;
        this.charged = false;
        this.angTrail = Math.PI * 0.5;
        this.even = false;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.SmallSoul.__eclids;
    }
}
