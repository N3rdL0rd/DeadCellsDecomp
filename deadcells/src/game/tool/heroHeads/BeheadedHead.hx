// This file has been completely decompiled.
package tool.heroHeads;

import libs.MLib;
import libs.gx.MathEx;
import libs.heaps.HParticle;
import libs.heaps.HParticle.ParticlePool;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.HSpriteBatch;
import libs.heaps.slib.SpritePivot;
import libs.misc.Color;
import libs.misc.Lib;
class BeheadedHead extends tool.HeroHead {
    public static var __clid: Int = hxbit.Serializer.registerClass(tool.heroHeads.BeheadedHead);

    public var deal: HSprite;

    public function new() {
        super();
    }

    public override function init(level_: pr.Level, parent: h2d.Object<Dynamic>, fromUI: Bool = false): Void {
        var __dcNs: Null<Bool> = null;
        super.init(level_, parent, fromUI);
        var dealWithIt: Bool = false;
        if (dealWithIt) {
            var var11: Null<Int> = 0;
            var var13: Null<Float> = 0.5;
            var var14: Null<Float> = 0.5;
            if (var14 == null) {
                var14 = 0.0;
            }
            if (var13 == null) {
                var13 = 0.0;
            }
            if (var11 == null) {
                var11 = 0;
            }
            var hSprite: HSprite = new HSprite(Assets.gameElements, "glasses", var11);
            if (parent != null) {
                parent.addChild(hSprite);
            }
            var pivot2: SpritePivot = hSprite.pivot;
            pivot2.centerFactorX = cast(var13, Float);
            pivot2.centerFactorY = cast(var14, Float);
            pivot2.usingFactor = true;
            pivot2.isUndefined = false;
            if (__dcNs != null) {
                hSprite.smooth = __dcNs;
            }
            this.deal = hSprite;
            if (parent == null) {
                level_.scroller.addChildAt(this.deal, Const.DP_ROOM_MAIN_HERO);
            }
        }
    }

    public override function initHead(level_: pr.Level, layer: Int): Void {
        var __dcNs: Null<Bool> = null;
        super.initHead(level_, layer);
        var dealWithIt: Bool = false;
        if (dealWithIt) {
            var var7: Null<Int> = 0;
            var var9: Null<Float> = 0.5;
            var var10: Null<Float> = 0.5;
            var parent2: h2d.Object<Dynamic> = this.parent;
            if (var10 == null) {
                var10 = 0.0;
            }
            if (var9 == null) {
                var9 = 0.0;
            }
            if (var7 == null) {
                var7 = 0;
            }
            var hSprite: HSprite = new HSprite(Assets.gameElements, "glasses", var7);
            if (parent2 != null) {
                parent2.addChild(hSprite);
            }
            var pivot2: SpritePivot = hSprite.pivot;
            pivot2.centerFactorX = cast(var9, Float);
            pivot2.centerFactorY = cast(var10, Float);
            pivot2.usingFactor = true;
            pivot2.isUndefined = false;
            if (__dcNs != null) {
                hSprite.smooth = __dcNs;
            }
            this.deal = hSprite;
            if (this.parent == null) {
                level_.scroller.addChildAt(this.deal, Const.DP_ROOM_MAIN_HERO);
            }
        }
    }

    public override function updateHeadFx(ftime: Float): Void {
        super.updateHeadFx(ftime);
        var homuncSkill: tool.mainSkills.Homunculus = (cast this.hero.mainSkillsManager.getMainSkill(tool.mainSkills.Homunculus) : tool.mainSkills.Homunculus);
        if (this.customHeadSpr != null) {
            this.customHeadSpr.set_visible(this.hero.visible && this.heroHasHead && (super.get_headMode() != tool.HeadMode.None || this.alwaysShowHead) && (this.customBackSpr == null || !this.lastLookingBackward));
        }
        if (this.deal != null) {
            var deal2: HSprite = this.deal;
            deal2.posChanged = true;
            deal2.x = this.eye.x;
            var deal3: HSprite = this.deal;
            deal3.posChanged = true;
            deal3.y = this.eye.y;
        }
        if (this.eye != null) {
            if (!this.customHead && homuncSkill != null) {
                var eye2: HSprite;
                eye2 = this.eye;
                var var49: Bool;
                var49 = !homuncSkill.isEnabled() || homuncSkill.canUse();
                var color2: h3d.Vector;
                color2 = eye2.color;
                var var16: Null<Float>;
                var16 = 1.0;
                if (var16 == null) {
                    var16 = 1.0;
                }
                var var56: Int;
                var56 = Std.int(cast(var16, Float) * 255.0) << 24 | (var49 ? 16760576 : 16711680);
                color2.x = (var56 >> 16 & 255) / 255.0;
                color2.y = (var56 >> 8 & 255) / 255.0;
                color2.z = (var56 & 255) / 255.0;
                color2.w = (var56 >>> 24) / 255.0;
            }
            if (this.eye.visible && !this.cd.fastCheck.exists(1558183936) && homuncSkill != null && (!homuncSkill.isEnabled() || homuncSkill.canUse())) {
                var cd2: tool.Cooldown;
                cd2 = this.cd;
                cd2._setF(1558183936, (3.0 + Math.random() * 12.0) * this.cd.baseFps, false);
                super.eyeShine(16760576);
            }
        }
    }

    public override function mainFireFx(color1: Int, color0: Int): Void {
        var var9: { var atlas: String; var glowData: Array<DynElem>; var item: String; var particleEffects: Array<{ var blendMode: Int; var fxFlags: Int; var movingCount: Int; var particleConf: String; var staticCount: Int; var tickRate: Float; }>; var properties: Array<{ var alwaysShow: Bool; var anims: Array<DynElem>; var baseSpr: String; @:optional var colorDark: Null<Int>; @:optional var colorLight: Null<Int>; var offsetX: Int; var offsetY: Int; var part: Int; var scale: Float; var showBack: Bool; }>; };
        if (Main.ME.user.heroHeadSkin == null && this.forcedCustomHead == null) {
            var9 = null;
        } else {
            if (this._customHeadInfoCache == null) {
                this._customHeadInfoCache = Main.ME.user.getHeroHeadSkinInfos();
            }
            if (this.forcedCustomHead == null) {
                var9 = this._customHeadInfoCache;
            } else {
                var9 = this.forcedCustomHead;
            }
        }
        var var11: Bool;
        if (var9 != null) {
            var var10: { var atlas: String; var glowData: Array<DynElem>; var item: String; var particleEffects: Array<{ var blendMode: Int; var fxFlags: Int; var movingCount: Int; var particleConf: String; var staticCount: Int; var tickRate: Float; }>; var properties: Array<{ var alwaysShow: Bool; var anims: Array<DynElem>; var baseSpr: String; @:optional var colorDark: Null<Int>; @:optional var colorLight: Null<Int>; var offsetX: Int; var offsetY: Int; var part: Int; var scale: Float; var showBack: Bool; }>; };
            if (Main.ME.user.heroHeadSkin == null && this.forcedCustomHead == null) {
                var10 = null;
            } else {
                if (this._customHeadInfoCache == null) {
                    this._customHeadInfoCache = Main.ME.user.getHeroHeadSkinInfos();
                }
                if (this.forcedCustomHead == null) {
                    var10 = this._customHeadInfoCache;
                } else {
                    var10 = this.forcedCustomHead;
                }
            }
            var11 = var10.item != "BaseFlame";
        } else {
            var11 = false;
        }
        if (var11) {
            super.customHeadFx();
            return;
        }
        var homuncSkill: tool.mainSkills.Homunculus = (cast this.hero.mainSkillsManager.getMainSkill(tool.mainSkills.Homunculus) : tool.mainSkills.Homunculus);
        var cd2: tool.Cooldown = this.cd;
        var var130: Float = 0.2 * this.cd.baseFps;
        var var25: Bool;
        if (cd2.fastCheck.exists(1027604480)) {
            var25 = true;
        } else {
            var var134: Float = Math.ffloor(var130 * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(1027604480);
            if (get2 == null || !(var134 < get2.frames) || !false) {
                if (var134 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        var25 = cd2.cdList.remove(get2);
                        get2.frames = 0.0;
                        var25 = cd2.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var134;
                    } else {
                        var cdInst: tool.Cooldown.CdInst;
                        cdInst = new tool.Cooldown.CdInst(1027604480, var134);
                        cd2.fastCheck.set(1027604480, cdInst);
                        cd2.cdList.push(cdInst);
                    }
                }
            }
            var25 = false;
        }
        if (!var25) {
            FlashLight.create(this.level, this.hero.get_headX(), this.hero.get_headY(), color0, 72.0, 0.3, 0.2 + Math.random() * 0.14999999999999997, null);
        }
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
        var assetsFxTile: tool.FxTileCache = Assets.fxTile;
        var fxDirt: tool.FxTileCache.FxTile = assetsFxTile._fxDirt[Std.random(assetsFxTile._fxDirt.length)];
        var assetsFxTile2: tool.FxTileCache = Assets.fxTile;
        var fxDotWhite: tool.FxTileCache.FxTile = assetsFxTile2._fxDotWhite[Std.random(assetsFxTile2._fxDotWhite.length)];
        var clamp: ((Float, Float, Float) -> Float) = MLib.fclamp;
        var ceil: ((Float) -> Int) = MLib.ceil;
        var brightnessInt: ((Int, Float) -> Int) = Color.brightnessInt;
        var atan2: ((Float, Float) -> Float) = Math.atan2;
        var abs: ((Float) -> Float) = MLib.fabs;
        var PIHALF: Float = 1.5707963267948966;
        var PI2: Float = 6.283185307179586;
        var PI: Float = 3.141592653589793;
        var GRID: Int = 24;
        var pool2: ParticlePool = this.pool;
        var headAddSb2: HSpriteBatch = this.headAddSb;
        var var86: Int;
        if (this.forcedPos != null) {
            var86 = 1;
        } else {
            var heroDir: Int = this.hero.dir;
            var25 = Assets.checkBackFrames(this.hero.spr, 1);
            var var170: Int = (var25 ? -1 : 1);
            var86 = heroDir * var170;
        }
        var var174: Float = rnd(0.0, 3.0);
        var var175: Float = var86 * var174;
        var25 = true;
        var var178: hl.Ref<Bool> = new hl.Ref(var25);
        var p: HParticle = pool2.alloc(headAddSb2, fxDirt, var175, rnd(1.0, 3.0, var25), false, null, null);
        var var185: Float = 16777215 >>> 16;
        var var190: Float = var185 + ((((color1 >>> 16 : UInt))) - var185) * 1.0;
        p.r = Std.int((var190 > 0.0 ? var190 + 0.5 : (var190 < 0.0 ? var190 - 0.5 : 0.0))) / 255.0;
        var var204: Float = 16777215 >>> 8 & 255;
        var var211: Float = var204 + ((((color1 >>> 8 & 255 : UInt))) - var204) * 1.0;
        p.g = Std.int((var211 > 0.0 ? var211 + 0.5 : (var211 < 0.0 ? var211 - 0.5 : 0.0))) / 255.0;
        var var223: Float = 16777215 & 255;
        var var228: Float = var223 + (((color1 & 255 : UInt)) - var223) * 1.0;
        p.b = Std.int((var228 > 0.0 ? var228 + 0.5 : (var228 < 0.0 ? var228 - 0.5 : 0.0))) / 255.0;
        p.setFadeS(rnd(0.5, 0.9), 0.1, 0.5);
        p.scaleX = p.scaleY = rnd(1.0, 2.0);
        p.rotation = rnd(0.0, 6.28);
        p.ds = 0.1;
        p.dsFrict = 0.8;
        p.gy = -rnd(0.03, 0.1);
        p.frictX = p.frictY = 0.9;
        p.alphaFlicker = 0.4;
        p.scaleMul = 0.9;
        p.set_lifeS(rnd(0.5, 1.0));
        var pool3: ParticlePool = this.pool;
        var headAddSb3: HSpriteBatch = this.headAddSb;
        var var269: Int;
        var var101: Bool;
        if (this.forcedPos != null) {
            var269 = 1;
        } else {
            var heroDir2: Int = this.hero.dir;
            var101 = Assets.checkBackFrames(this.hero.spr, 1);
            var var275: Int = (var101 ? -1 : 1);
            var269 = heroDir2 * var275;
        }
        var var280: Float = rnd(0.0, 3.0);
        var var281: Float = var269 * var280;
        var101 = true;
        var var284: hl.Ref<Bool> = new hl.Ref(var101);
        p = pool3.alloc(headAddSb3, fxDirt, var281, rnd(1.0, 3.0, var101), false, null, null);
        var var295: Float = 16777215 >>> 16;
        var var301: Float = var295 + ((((color1 >>> 16 : UInt))) - var295) * 1.0;
        p.r = Std.int((var301 > 0.0 ? var301 + 0.5 : (var301 < 0.0 ? var301 - 0.5 : 0.0))) / 255.0;
        var var316: Float = 16777215 >>> 8 & 255;
        var var324: Float = var316 + ((((color1 >>> 8 & 255 : UInt))) - var316) * 1.0;
        p.g = Std.int((var324 > 0.0 ? var324 + 0.5 : (var324 < 0.0 ? var324 - 0.5 : 0.0))) / 255.0;
        var var337: Float = 16777215 & 255;
        var var343: Float = var337 + (((color1 & 255 : UInt)) - var337) * 1.0;
        p.b = Std.int((var343 > 0.0 ? var343 + 0.5 : (var343 < 0.0 ? var343 - 0.5 : 0.0))) / 255.0;
        p.setFadeS(rnd(0.5, 0.9), 0.1, 0.5);
        p.scaleX = p.scaleY = rnd(1.0, 2.0);
        p.rotation = rnd(0.0, 6.28);
        p.ds = 0.1;
        p.dsFrict = 0.8;
        p.gy = -rnd(0.03, 0.1);
        p.frictX = p.frictY = 0.9;
        p.alphaFlicker = 0.4;
        p.scaleMul = 0.9;
        p.set_lifeS(rnd(0.5, 1.0));
        var pool4: ParticlePool = this.pool;
        var headAddSb4: HSpriteBatch = this.headAddSb;
        var var385: Int;
        var var102: Bool;
        if (this.forcedPos != null) {
            var385 = 1;
        } else {
            var heroDir3: Int = this.hero.dir;
            var102 = Assets.checkBackFrames(this.hero.spr, 1);
            var var391: Int = (var102 ? -1 : 1);
            var385 = heroDir3 * var391;
        }
        var var396: Float = rnd(0.0, 3.0);
        var var397: Float = var385 * var396;
        var102 = true;
        var var400: hl.Ref<Bool> = new hl.Ref(var102);
        p = pool4.alloc(headAddSb4, fxDirt, var397, rnd(1.0, 3.0, var102), false, null, null);
        var var411: Float = 16777215 >>> 16;
        var var417: Float = var411 + ((((color1 >>> 16 : UInt))) - var411) * 1.0;
        p.r = Std.int((var417 > 0.0 ? var417 + 0.5 : (var417 < 0.0 ? var417 - 0.5 : 0.0))) / 255.0;
        var var432: Float = 16777215 >>> 8 & 255;
        var var440: Float = var432 + ((((color1 >>> 8 & 255 : UInt))) - var432) * 1.0;
        p.g = Std.int((var440 > 0.0 ? var440 + 0.5 : (var440 < 0.0 ? var440 - 0.5 : 0.0))) / 255.0;
        var var453: Float = 16777215 & 255;
        var var459: Float = var453 + (((color1 & 255 : UInt)) - var453) * 1.0;
        p.b = Std.int((var459 > 0.0 ? var459 + 0.5 : (var459 < 0.0 ? var459 - 0.5 : 0.0))) / 255.0;
        p.setFadeS(rnd(0.5, 0.9), 0.1, 0.5);
        p.scaleX = p.scaleY = rnd(1.0, 2.0);
        p.rotation = rnd(0.0, 6.28);
        p.ds = 0.1;
        p.dsFrict = 0.8;
        p.gy = -rnd(0.03, 0.1);
        p.frictX = p.frictY = 0.9;
        p.alphaFlicker = 0.4;
        p.scaleMul = 0.9;
        p.set_lifeS(rnd(0.5, 1.0));
        var pool5: ParticlePool = this.pool;
        var headAddSb5: HSpriteBatch = this.headAddSb;
        var var103: Bool = true;
        var var502: hl.Ref<Bool> = new hl.Ref(var103);
        p = pool5.alloc(headAddSb5, fxDotWhite, rnd(0.0, 2.0, var103), -rnd(0.0, 2.0), false, null, null);
        var var518: Float = 16777215 >>> 16;
        var var524: Float = var518 + ((((color0 >>> 16 : UInt))) - var518) * 1.0;
        p.r = Std.int((var524 > 0.0 ? var524 + 0.5 : (var524 < 0.0 ? var524 - 0.5 : 0.0))) / 255.0;
        var var539: Float = 16777215 >>> 8 & 255;
        var var547: Float = var539 + ((((color0 >>> 8 & 255 : UInt))) - var539) * 1.0;
        p.g = Std.int((var547 > 0.0 ? var547 + 0.5 : (var547 < 0.0 ? var547 - 0.5 : 0.0))) / 255.0;
        var var560: Float = 16777215 & 255;
        var var566: Float = var560 + (((color0 & 255 : UInt)) - var560) * 1.0;
        p.b = Std.int((var566 > 0.0 ? var566 + 0.5 : (var566 < 0.0 ? var566 - 0.5 : 0.0))) / 255.0;
        p.setFadeS(rnd(0.5, 0.7), 0.1, 0.5);
        var var585: Int = irnd(1, 2);
        p.scaleX = p.scaleY = var585;
        var var590: Float = rnd(0.0, 0.4);
        var var597: Float = Math.atan2(0.0 - p.y, 0.0 - p.x);
        p.dx = -Math.cos(var597) * var590;
        p.dy = -Math.sin(var597) * var590;
        p.gx = rnd(0.0, 0.1);
        p.gy = -rnd(0.2, 0.26);
        p.frictX = p.frictY = 0.9;
        var var104: Bool = true;
        var var617: hl.Ref<Bool> = new hl.Ref(var104);
        p.rotation = -1.57 + rnd(0.0, 0.05, var104);
        p.alphaFlicker = 0.4;
        p.scaleMul = 0.92;
        p.set_lifeS(rnd(0.4, 0.6));
        p.onUpdate = this._headPartUpdate;
        var pool6: ParticlePool = this.pool;
        var headAddSb6: HSpriteBatch = this.headAddSb;
        var var106: Bool = true;
        var var631: hl.Ref<Bool> = new hl.Ref(var106);
        p = pool6.alloc(headAddSb6, fxDotWhite, rnd(0.0, 2.0, var106), -rnd(0.0, 2.0), false, null, null);
        var var647: Float = 16777215 >>> 16;
        var var653: Float = var647 + ((((color0 >>> 16 : UInt))) - var647) * 1.0;
        p.r = Std.int((var653 > 0.0 ? var653 + 0.5 : (var653 < 0.0 ? var653 - 0.5 : 0.0))) / 255.0;
        var var668: Float = 16777215 >>> 8 & 255;
        var var676: Float = var668 + ((((color0 >>> 8 & 255 : UInt))) - var668) * 1.0;
        p.g = Std.int((var676 > 0.0 ? var676 + 0.5 : (var676 < 0.0 ? var676 - 0.5 : 0.0))) / 255.0;
        var var689: Float = 16777215 & 255;
        var var695: Float = var689 + (((color0 & 255 : UInt)) - var689) * 1.0;
        p.b = Std.int((var695 > 0.0 ? var695 + 0.5 : (var695 < 0.0 ? var695 - 0.5 : 0.0))) / 255.0;
        p.setFadeS(rnd(0.5, 0.7), 0.1, 0.5);
        var var714: Int = irnd(1, 2);
        p.scaleX = p.scaleY = var714;
        var var719: Float = rnd(0.0, 0.4);
        var var726: Float = Math.atan2(0.0 - p.y, 0.0 - p.x);
        p.dx = -Math.cos(var726) * var719;
        p.dy = -Math.sin(var726) * var719;
        p.gx = rnd(0.0, 0.1);
        p.gy = -rnd(0.2, 0.26);
        p.frictX = p.frictY = 0.9;
        var var107: Bool = true;
        var var746: hl.Ref<Bool> = new hl.Ref(var107);
        p.rotation = -1.57 + rnd(0.0, 0.05, var107);
        p.alphaFlicker = 0.4;
        p.scaleMul = 0.92;
        p.set_lifeS(rnd(0.4, 0.6));
        p.onUpdate = this._headPartUpdate;
        if (this.eye != null && this.eye.visible && homuncSkill != null && (!homuncSkill.isEnabled() || homuncSkill.canUse())) {
            wrap = MLib.fwrap;
            sqrt = Math.sqrt;
            sin = Math.sin;
            signMod = MLib.hMod;
            sign = MLib.sign;
            round = MLib.round;
            rnd = Lib.rnd;
            randRange = MLib.frandRange;
            rand = MLib.rand;
            rad = MLib.toRad;
            mod = MLib.sMod;
            min = MLib.fmin;
            max = MLib.fmax;
            lerpColor = Color.interpolateInt;
            lerp = MLib.lerp;
            isNaN = Math.isNaN;
            isEven = MLib.isEven;
            irnd = Lib.irnd;
            int = (v) -> v;
            imin = MLib.min;
            floor = MLib.floor;
            distGx = MathEx.dist;
            distBetween = Lib.distance;
            dist = MLib.dist2Sq;
            deg = MLib.toDeg;
            cos = Math.cos;
            var assetsFxTile3: tool.FxTileCache = Assets.fxTile;
            var var71: tool.FxTileCache.FxTile = assetsFxTile3._fxDotWhite[Std.random(assetsFxTile3._fxDotWhite.length)];
            clamp = MLib.fclamp;
            ceil = MLib.ceil;
            brightnessInt = Color.brightnessInt;
            atan2 = Math.atan2;
            abs = MLib.fabs;
            PIHALF = 1.5707963267948966;
            PI2 = 6.283185307179586;
            PI = 3.141592653589793;
            GRID = 24;
            var heroHead: tool.heroHeads.BeheadedHead = this;
            fxDotWhite = var71;
            var eyeColor: Int = 13049661;
            var i: Int = 0;
            while (i < 3) {
                i++;
                var heroHeadPool: ParticlePool;
                heroHeadPool = heroHead.pool;
                var heroHeadHeadAddSb: HSpriteBatch;
                heroHeadHeadAddSb = heroHead.headAddSb;
                var var108: Bool;
                var108 = true;
                var var774: hl.Ref<Bool>;
                var774 = new hl.Ref(var108);
                var var775: Float;
                var775 = rnd(0.0, 1.7, var108);
                var var779: Float;
                var779 = var775 + heroHead.eyeDir * 4.0;
                var var109: Bool;
                var109 = true;
                var var783: hl.Ref<Bool>;
                var783 = new hl.Ref(var109);
                var var784: Float;
                var784 = rnd(0.0, 1.7, var109);
                p = heroHeadPool.alloc(heroHeadHeadAddSb, fxDotWhite, var779, 1.0 + var784, false, null, null);
                var var794: Float;
                var794 = 16777215 >>> 16;
                var var799: Float;
                var799 = (((eyeColor >>> 16)) - var794) * 1.0;
                var var800: Float;
                var800 = var794 + var799;
                p.r = Std.int((var794 + var799 > 0.0 ? var800 + 0.5 : (var800 < 0.0 ? var800 - 0.5 : 0.0))) / 255.0;
                var var815: Float;
                var815 = 16777215 >>> 8 & 255;
                var var823: Float;
                var823 = var815 + (((eyeColor >>> 8 & 255)) - var815) * 1.0;
                p.g = Std.int((var823 > 0.0 ? var823 + 0.5 : (var823 < 0.0 ? var823 - 0.5 : 0.0))) / 255.0;
                var var836: Float;
                var836 = 16777215 & 255;
                var var841: Float;
                var841 = (((eyeColor & 255 : UInt)) - var836) * 1.0;
                var var842: Float;
                var842 = var836 + var841;
                p.b = Std.int((var836 + var841 > 0.0 ? var842 + 0.5 : (var842 < 0.0 ? var842 - 0.5 : 0.0))) / 255.0;
                var var855: Float;
                var855 = rnd(0.3, 0.5);
                var heroSpr: HSprite;
                heroSpr = heroHead.hero.spr;
                var alpha2: Float;
                alpha2 = heroSpr.alpha;
                p.setFadeS(var855 * heroSpr.alpha, 0.1, 0.5);
                p.scaleX = p.scaleY = rnd(1.0, 2.0);
                p.gy = -rnd(0.02, 0.08);
                var var110: Bool;
                var110 = true;
                var var873: hl.Ref<Bool>;
                var873 = new hl.Ref(var110);
                var var874: Float;
                var874 = rnd(0.0, 0.1, var110);
                p.dr = var874;
                p.frictX = p.frictY = 0.9;
                p.rotation = rnd(0.0, 6.28);
                p.scaleMul = 0.97;
                p.set_lifeS(rnd(0.2, 0.5));
                if (this.isMoving) {
                    var var888: Float;
                    var888 = p.maxAlpha * 0.75;
                    if (var888 < p.a) {
                        p.a = var888;
                    }
                    p.maxAlpha = var888;
                    p.gy = 0.0;
                    p.mulLife(0.5);
                }
            }
        }
    }

    public override function getCLID(): Int {
        return tool.heroHeads.BeheadedHead.__clid;
    }
}
