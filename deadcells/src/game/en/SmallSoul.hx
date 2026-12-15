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
        var var3: Int;
        this.mainColor = color;
        var b: Bool = (cast offColor : Dynamic) != null;
        if (b) {
            var3 = cast(offColor, Int);
        } else {
            var3 = color;
        }
        this.sideColor = var3;
        super.setGlowColor(color, this.sideColor, null, null);
        var tex: h3d.mat.Texture = (cast hxd.Res.get_loader().loadCache("rgbCloud.png", hxd.res.Image) : hxd.res.Image).toTexture();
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
        var var10: Bool;
        var var109: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var var125: Bool;
        var p: HParticle;
        var var173: Float;
        var var91: Float;
        var var191: Float;
        var var198: Float;
        var var210: Float;
        var var215: Float;
        var n: Int;
        var even: Bool;
        var var265: Float;
        var var281: Float;
        var var288: Float;
        var var303: Float;
        var var312: Float;
        var var325: Float;
        var var332: Float;
        var var368: Float;
        var var374: Float;
        var var389: Float;
        var var397: Float;
        var var410: Float;
        var var416: Float;
        var ang: Float;
        var dist1: Int;
        var var457: Float;
        var var462: Float;
        var var465: Float;
        var var468: Float;
        var var474: Float;
        var var496: Float;
        var grav: Float;
        var var520: Float;
        super.postUpdate();
        if (this.visible && this.spr != null && this.spr.visible) {
            var cd2: tool.Cooldown = this.cd;
            var var105: Float = 0.15 * this.cd.baseFps;
            if (cd2.fastCheck.exists(1902116864)) {
                var10 = true;
            } else {
                var109 = Math.ffloor(var105 * 1000.0) / 1000.0;
                get2 = cd2.fastCheck.get(1902116864);
                if (get2 == null || !(var109 < get2.frames) || !false) {
                    if (var109 <= 0.0 && get2 != null) {
                        if (get2 != null) {
                            cd2.cdList.remove(get2);
                            get2.frames = 0.0;
                            cd2.fastCheck.remove(get2.k);
                        }
                    } else {
                        if (get2 != null) {
                            get2.frames = var109;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(1902116864, var109);
                            cd2.fastCheck.set(1902116864, cdInst);
                            cd2.cdList.push(cdInst);
                        }
                    }
                }
                var10 = false;
            }
            var125 = !var10;
        } else {
            var125 = false;
        }
        if (var125) {
            var wrap: ((Float, Float, Float) -> Float) = MLib.fwrap;
            var sqrt: ((Float) -> Float) = Math.sqrt;
            var sin: ((Float) -> Float) = Math.sin;
            var signMod: ((Float, Float) -> Float) = MLib.hMod;
            var sign: ((Float) -> Int) = MLib.sign;
            var round: ((Float) -> Int) = MLib.round;
            var rnd: ((Float, Float, ?Null<Bool>) -> Float) = Lib.rnd;
            var randRange: ((Float, Float, (Void -> Float)) -> Float) = MLib.frandRange;
            var rand: ((Null<Int>, (Void -> Float)) -> Int) = MLib.rand;
            var rad: ((Float) -> Float) = MLib.toRad;
            var mod: ((Float, Float) -> Float) = MLib.sMod;
            var min: ((Float, Float) -> Float) = MLib.fmin;
            var max: ((Float, Float) -> Float) = MLib.fmax;
            var lerpColor: ((Int, Int, Float) -> Int) = Color.interpolateInt;
            var lerp: ((Float, Float, Float) -> Float) = MLib.lerp;
            var isNaN: ((Float) -> Bool) = Math.isNaN;
            var isEven: ((Int) -> Bool) = MLib.isEven;
            var irnd: ((Int, Int, ?Null<Bool>) -> Int) = Lib.irnd;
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
            var mainColor2: Int = this.mainColor;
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
            var eyeVisible: Bool = this.eyeVisible;
            var eyeColor: Int = this.eyeColor;
            var colorCore: Int = mainColor2;
            var colorFlame: Int = this.sideColor;
            var angTrail: Float = this.angTrail;
            if (updateCore) {
                p = fx2.allocExternal(customSbAdd2, var52, 0.0, 0.0, (null : { var __alloc: Int; }));
                var173 = 16777215 >>> 16;
                var91 = var173 + ((mainColor2 >>> 16) - var173) * 1.0;
                p.r = Std.int((var91 > 0.0 ? var91 + 0.5 : (var91 < 0.0 ? var91 - 0.5 : 0.0))) / 255.0;
                var191 = 16777215 >>> 8 & 255;
                var198 = var191 + ((mainColor2 >>> 8 & 255) - var191) * 1.0;
                p.g = Std.int((var198 > 0.0 ? var198 + 0.5 : (var198 < 0.0 ? var198 - 0.5 : 0.0))) / 255.0;
                var210 = 16777215 & 255;
                var215 = var210 + ((mainColor2 & 255) - var210) * 1.0;
                p.b = Std.int((var215 > 0.0 ? var215 + 0.5 : (var215 < 0.0 ? var215 - 0.5 : 0.0))) / 255.0;
                p.dx = 0.0;
                p.dy = 0.0;
                p.setFadeS(1.0, 0.2, 0.6);
                p.rotation = rnd(0.0, 6.28);
                p.scaleX = p.scaleY = 0.12;
                p.alphaFlicker = 0.05;
                p.set_lifeS(0.8);
                n = (charged2 ? 5 : 2);
                for (i in 0...n) {
                    even = i % 2 == 0;
                    p = fx.allocExternal(spriteBatch, assetCore, 0.0, 0.0, (null : { var __alloc: Int; }));
                    p.colorAnimS(colorCore, colorFlame, rnd(0.2, 0.3));
                    p.dx = 0.0;
                    p.dy = 0.0;
                    p.setFadeS(rnd(0.5, 0.9), 0.2, 0.6);
                    p.rotation = rnd(0.0, 6.28);
                    p.setScale((even ? 0.0 : 0.11));
                    p.ds = (even ? 0.015 : -0.015);
                    if (charged && !even) {
                        var265 = rnd(0.9, 1.0);
                    } else {
                        var265 = rnd(0.8, 0.9);
                    }
                    p.dsFrict = var265;
                    p.alphaFlicker = 0.05;
                    p.set_lifeS(0.8);
                }
                if (charged) {
                    p = fx.allocExternal(spriteBatch, assetSmallStar, 0.0, 0.0, (null : { var __alloc: Int; }));
                    var281 = 16777215 >>> 16;
                    var288 = var281 + ((16777215 >>> 16) - var281) * 1.0;
                    p.r = Std.int((var288 > 0.0 ? var288 + 0.5 : (var288 < 0.0 ? var288 - 0.5 : 0.0))) / 255.0;
                    var303 = 16777215 >>> 8 & 255;
                    var312 = var303 + ((16777215 >>> 8 & 255) - var303) * 1.0;
                    p.g = Std.int((var312 > 0.0 ? var312 + 0.5 : (var312 < 0.0 ? var312 - 0.5 : 0.0))) / 255.0;
                    var325 = 16777215 & 255;
                    var332 = var325 + ((16777215 & 255) - var325) * 1.0;
                    p.b = Std.int((var332 > 0.0 ? var332 + 0.5 : (var332 < 0.0 ? var332 - 0.5 : 0.0))) / 255.0;
                    p.setFadeS(rnd(0.8, 0.9), 0.1, 0.5);
                    p.scaleX = p.scaleY = rnd(1.0, 2.0);
                    p.frictX = p.frictY = 0.9;
                    p.scaleMul = 0.97;
                    p.set_lifeS(rnd(0.1, 0.2));
                }
            }
            if (eyeVisible) {
                p = fx.allocExternal(spriteBatch, assetSmallStar, 4.0, 1.0, (null : { var __alloc: Int; }));
                var368 = 16777215 >>> 16;
                var374 = var368 + ((eyeColor >>> 16) - var368) * 1.0;
                p.r = Std.int((var374 > 0.0 ? var374 + 0.5 : (var374 < 0.0 ? var374 - 0.5 : 0.0))) / 255.0;
                var389 = 16777215 >>> 8 & 255;
                var397 = var389 + ((eyeColor >>> 8 & 255) - var389) * 1.0;
                p.g = Std.int((var397 > 0.0 ? var397 + 0.5 : (var397 < 0.0 ? var397 - 0.5 : 0.0))) / 255.0;
                var410 = 16777215 & 255;
                var416 = var410 + ((eyeColor & 255) - var410) * 1.0;
                p.b = Std.int((var416 > 0.0 ? var416 + 0.5 : (var416 < 0.0 ? var416 - 0.5 : 0.0))) / 255.0;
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
                ang = rnd(0.0, 6.28);
                dist1 = 2;
                if (entity.spr != null) {
                    var457 = entity.spr.x;
                } else {
                    var457 = (entity.cx + entity.xr) * 24.0;
                }
                var462 = cos(ang);
                var465 = var457 + var462 * dist1;
                if (entity.spr != null) {
                    var468 = entity.spr.y;
                } else {
                    var468 = (entity.cy + entity.yr) * 24.0;
                }
                var474 = sin(ang);
                p = fx.allocBg(assetFlame, var465, var468 + var474 * dist1, (null : { var __alloc: Int; }));
                p.colorAnimS(colorCore, colorFlame, rnd(0.3, 0.5));
                p.setFadeS(rnd(0.5, 0.9), 0.2, 0.8);
                p.dx = 0.0;
                p.dy = 0.0;
                var496 = rnd(1.0, 2.0);
                p.scaleX = p.scaleY = var496 * scale;
                p.rotation = rnd(0.0, 6.28);
                p.dr = rnd(0.02, 0.05, true);
                p.ds = 0.1;
                p.dsFrict = 0.8;
                grav = -rnd(0.05, 0.1) * (charged ? 2 : 1) * scale;
                p.gx = cos(angTrail) * grav;
                p.gy = sin(angTrail) * grav;
                var520 = (charged ? 0.8 : 0.9);
                p.frictY = var520;
                p.frictX = var520;
                p.scaleMul = 0.97;
                p.set_lifeS(0.3);
                p.data0 = 1.0;
                p.userData = entity;
                p.onUpdate = _trackEntity;
            }
            var entityEven: Bool = entity.even;
            entity.even = !entityEven;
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
