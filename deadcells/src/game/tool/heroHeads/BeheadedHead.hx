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
    public var deal: HSprite;

    public function new() {
        super();
    }

    public override function init(level: pr.Level, parent: h2d.Object, fromUI: Bool = false): Void {
        var __dcNs: Null<Bool> = null;
        super.init(level, parent, fromUI);
        var dealWithIt: Bool = false;
        if (dealWithIt) {
            var n: Null<Int> = 0;
            var centerFactorX: Null<Float> = 0.5;
            var centerFactorY: Null<Float> = 0.5;
            if (centerFactorY == null) {
                centerFactorY = 0.0;
            }
            if (centerFactorX == null) {
                centerFactorX = 0.0;
            }
            if (n == null) {
                n = 0;
            }
            var hSprite: HSprite = new HSprite(Assets.gameElements, "glasses", n);
            if (parent != null) {
                parent.addChild(hSprite);
            }
            var pivot: SpritePivot = hSprite.pivot;
            pivot.centerFactorX = cast(centerFactorX, Float);
            pivot.centerFactorY = cast(centerFactorY, Float);
            pivot.usingFactor = true;
            pivot.isUndefined = false;
            if (__dcNs != null) {
                hSprite.smooth = __dcNs;
            }
            this.deal = hSprite;
            if (parent == null) {
                level.scroller.addChildAt(this.deal, Const.DP_ROOM_MAIN_HERO);
            }
        }
    }

    public override function initHead(level: pr.Level, layer: Int): Void {
        var __dcNs: Null<Bool> = null;
        super.initHead(level, layer);
        var dealWithIt: Bool = false;
        if (dealWithIt) {
            var n: Null<Int> = 0;
            var centerFactorX: Null<Float> = 0.5;
            var centerFactorY: Null<Float> = 0.5;
            var parent: h2d.Object = this.parent;
            if (centerFactorY == null) {
                centerFactorY = 0.0;
            }
            if (centerFactorX == null) {
                centerFactorX = 0.0;
            }
            if (n == null) {
                n = 0;
            }
            var hSprite: HSprite = new HSprite(Assets.gameElements, "glasses", n);
            if (parent != null) {
                parent.addChild(hSprite);
            }
            var pivot: SpritePivot = hSprite.pivot;
            pivot.centerFactorX = cast(centerFactorX, Float);
            pivot.centerFactorY = cast(centerFactorY, Float);
            pivot.usingFactor = true;
            pivot.isUndefined = false;
            if (__dcNs != null) {
                hSprite.smooth = __dcNs;
            }
            this.deal = hSprite;
            if (this.parent == null) {
                level.scroller.addChildAt(this.deal, Const.DP_ROOM_MAIN_HERO);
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
            deal2.x = this.eye.x;
            var deal3: HSprite = this.deal;
            deal3.y = this.eye.y;
        }
        if (this.eye != null) {
            if (!this.customHead && homuncSkill != null) {
                var eye: HSprite;
                eye = this.eye;
                var flag: Bool;
                flag = !homuncSkill.isEnabled() || homuncSkill.canUse();
                var color: h3d.Vector;
                color = eye.color;
                var value: Null<Float>;
                value = 1.0;
                var color2: Int;
                color2 = Std.int(cast(value, Float) * 255.0) << 24 | (flag ? 16760576 : 16711680);
                color.x = (color2 >> 16 & 255) / 255.0;
                color.y = (color2 >> 8 & 255) / 255.0;
                color.z = (color2 & 255) / 255.0;
                color.w = (color2 >>> 24) / 255.0;
            }
            if (this.eye.visible && !this.cd.has("eyeShine") && homuncSkill != null && (!homuncSkill.isEnabled() || homuncSkill.canUse())) {
                var cd2: tool.Cooldown;
                cd2 = this.cd;
                cd2.setS("eyeShine", (3.0 + Math.random() * 12.0), false);
                super.eyeShine(16760576);
            }
        }
    }

    public override function mainFireFx(c0: Int, c1: Int): Void {
        var customHeadInfoCache: { var atlas: String; var glowData: Array<DynElem>; var item: String; var particleEffects: Array<Rows.CustomHeadParticleEffectsRow>; var properties: Array<{ var alwaysShow: Bool; var anims: Array<DynElem>; var baseSpr: String; @:optional var colorDark: Null<Int>; @:optional var colorLight: Null<Int>; var offsetX: Int; var offsetY: Int; var part: Int; var scale: Float; var showBack: Bool; }>; };
        if (Main.ME.user.heroHeadSkin == null && this.forcedCustomHead == null) {
            customHeadInfoCache = null;
        } else {
            if (this._customHeadInfoCache == null) {
                this._customHeadInfoCache = Main.ME.user.getHeroHeadSkinInfos();
            }
            if (this.forcedCustomHead == null) {
                customHeadInfoCache = this._customHeadInfoCache;
            } else {
                customHeadInfoCache = this.forcedCustomHead;
            }
        }
        var flag: Bool;
        if (customHeadInfoCache != null) {
            var customHeadInfoCache2: { var atlas: String; var glowData: Array<DynElem>; var item: String; var particleEffects: Array<Rows.CustomHeadParticleEffectsRow>; var properties: Array<{ var alwaysShow: Bool; var anims: Array<DynElem>; var baseSpr: String; @:optional var colorDark: Null<Int>; @:optional var colorLight: Null<Int>; var offsetX: Int; var offsetY: Int; var part: Int; var scale: Float; var showBack: Bool; }>; };
            if (Main.ME.user.heroHeadSkin == null && this.forcedCustomHead == null) {
                customHeadInfoCache2 = null;
            } else {
                if (this._customHeadInfoCache == null) {
                    this._customHeadInfoCache = Main.ME.user.getHeroHeadSkinInfos();
                }
                if (this.forcedCustomHead == null) {
                    customHeadInfoCache2 = this._customHeadInfoCache;
                } else {
                    customHeadInfoCache2 = this.forcedCustomHead;
                }
            }
            flag = customHeadInfoCache2.item != "BaseFlame";
        } else {
            flag = false;
        }
        if (flag) {
            super.customHeadFx();
            return;
        }
        var homuncSkill: tool.mainSkills.Homunculus = (cast this.hero.mainSkillsManager.getMainSkill(tool.mainSkills.Homunculus) : tool.mainSkills.Homunculus);
        var cd2: tool.Cooldown = this.cd;
        var frames: Float = 0.2 * this.cd.baseFps;
        var flag2: Bool;
        if (cd2.has("headFlash")) {
            flag2 = true;
        } else {
            cd2.setF("headFlash", frames, false);
            flag2 = false;
        }
        if (!flag2) {
            FlashLight.create(this.level, this.hero.get_headX(), this.hero.get_headY(), c1, 72.0, 0.3, 0.2 + Math.random() * 0.14999999999999997, null);
        }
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
        var pow = Math.pow;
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
        var heroHead = this;
        var p: HParticle = heroHead.pool.alloc(heroHead.headAddSb, fxDirt, (heroHead.forcedPos != null ? 1 : heroHead.hero.dir * (Assets.checkBackFrames(heroHead.hero.spr, 1) ? -1 : 1)) * rnd(0.0, 3.0), rnd(1.0, 3.0, true), (null : { var __alloc: Int; }), null);
        var rtChannelWeight124: Float = 1.0;
        var red: Float = (((16777215 : UInt) >>> 16) : UInt);
        var mixedRed: Float = red + (((c0 >>> 16) : UInt) - red) * rtChannelWeight124;
        p.r = Std.int((mixedRed > 0.0 ? mixedRed + 0.5 : (mixedRed < 0.0 ? mixedRed - 0.5 : 0.0))) / 255.0;
        var green: Float = (((16777215 : UInt) >>> 8 & 255) : UInt);
        var mixedGreen: Float = green + (((c0 >>> 8 & 255) : UInt) - green) * rtChannelWeight124;
        p.g = Std.int((mixedGreen > 0.0 ? mixedGreen + 0.5 : (mixedGreen < 0.0 ? mixedGreen - 0.5 : 0.0))) / 255.0;
        var blue: Float = (((16777215 : UInt) & 255) : UInt);
        var mixedBlue: Float = blue + (((c0 & 255) : UInt) - blue) * rtChannelWeight124;
        p.b = Std.int((mixedBlue > 0.0 ? mixedBlue + 0.5 : (mixedBlue < 0.0 ? mixedBlue - 0.5 : 0.0))) / 255.0;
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
        p = heroHead.pool.alloc(heroHead.headAddSb, fxDirt, (heroHead.forcedPos != null ? 1 : heroHead.hero.dir * (Assets.checkBackFrames(heroHead.hero.spr, 1) ? -1 : 1)) * rnd(0.0, 3.0), rnd(1.0, 3.0, true), (null : { var __alloc: Int; }), null);
        var rtChannelWeight160: Float = 1.0;
        var red2: Float = (((16777215 : UInt) >>> 16) : UInt);
        var mixedRed2: Float = red2 + (((c0 >>> 16) : UInt) - red2) * rtChannelWeight160;
        p.r = Std.int((mixedRed2 > 0.0 ? mixedRed2 + 0.5 : (mixedRed2 < 0.0 ? mixedRed2 - 0.5 : 0.0))) / 255.0;
        var green2: Float = (((16777215 : UInt) >>> 8 & 255) : UInt);
        var mixedGreen2: Float = green2 + (((c0 >>> 8 & 255) : UInt) - green2) * rtChannelWeight160;
        p.g = Std.int((mixedGreen2 > 0.0 ? mixedGreen2 + 0.5 : (mixedGreen2 < 0.0 ? mixedGreen2 - 0.5 : 0.0))) / 255.0;
        var blue2: Float = (((16777215 : UInt) & 255) : UInt);
        var mixedBlue2: Float = blue2 + (((c0 & 255) : UInt) - blue2) * rtChannelWeight160;
        p.b = Std.int((mixedBlue2 > 0.0 ? mixedBlue2 + 0.5 : (mixedBlue2 < 0.0 ? mixedBlue2 - 0.5 : 0.0))) / 255.0;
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
        p = heroHead.pool.alloc(heroHead.headAddSb, fxDirt, (heroHead.forcedPos != null ? 1 : heroHead.hero.dir * (Assets.checkBackFrames(heroHead.hero.spr, 1) ? -1 : 1)) * rnd(0.0, 3.0), rnd(1.0, 3.0, true), (null : { var __alloc: Int; }), null);
        var rtChannelWeight196: Float = 1.0;
        var red3: Float = (((16777215 : UInt) >>> 16) : UInt);
        var mixedRed3: Float = red3 + (((c0 >>> 16) : UInt) - red3) * rtChannelWeight196;
        p.r = Std.int((mixedRed3 > 0.0 ? mixedRed3 + 0.5 : (mixedRed3 < 0.0 ? mixedRed3 - 0.5 : 0.0))) / 255.0;
        var green3: Float = (((16777215 : UInt) >>> 8 & 255) : UInt);
        var mixedGreen3: Float = green3 + (((c0 >>> 8 & 255) : UInt) - green3) * rtChannelWeight196;
        p.g = Std.int((mixedGreen3 > 0.0 ? mixedGreen3 + 0.5 : (mixedGreen3 < 0.0 ? mixedGreen3 - 0.5 : 0.0))) / 255.0;
        var blue3: Float = (((16777215 : UInt) & 255) : UInt);
        var mixedBlue3: Float = blue3 + (((c0 & 255) : UInt) - blue3) * rtChannelWeight196;
        p.b = Std.int((mixedBlue3 > 0.0 ? mixedBlue3 + 0.5 : (mixedBlue3 < 0.0 ? mixedBlue3 - 0.5 : 0.0))) / 255.0;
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
        p = heroHead.pool.alloc(heroHead.headAddSb, fxDotWhite, rnd(0.0, 2.0, true), -rnd(0.0, 2.0), (null : { var __alloc: Int; }), null);
        var rtChannelWeight220: Float = 1.0;
        var red4: Float = (((16777215 : UInt) >>> 16) : UInt);
        var mixedRed4: Float = red4 + (((c1 >>> 16) : UInt) - red4) * rtChannelWeight220;
        p.r = Std.int((mixedRed4 > 0.0 ? mixedRed4 + 0.5 : (mixedRed4 < 0.0 ? mixedRed4 - 0.5 : 0.0))) / 255.0;
        var green4: Float = (((16777215 : UInt) >>> 8 & 255) : UInt);
        var mixedGreen4: Float = green4 + (((c1 >>> 8 & 255) : UInt) - green4) * rtChannelWeight220;
        p.g = Std.int((mixedGreen4 > 0.0 ? mixedGreen4 + 0.5 : (mixedGreen4 < 0.0 ? mixedGreen4 - 0.5 : 0.0))) / 255.0;
        var blue4: Float = (((16777215 : UInt) & 255) : UInt);
        var mixedBlue4: Float = blue4 + (((c1 & 255) : UInt) - blue4) * rtChannelWeight220;
        p.b = Std.int((mixedBlue4 > 0.0 ? mixedBlue4 + 0.5 : (mixedBlue4 < 0.0 ? mixedBlue4 - 0.5 : 0.0))) / 255.0;
        p.setFadeS(rnd(0.5, 0.7), 0.1, 0.5);
        var irnd2: Int = irnd(1, 2);
        p.scaleX = p.scaleY = irnd2;
        var rnd2: Float = rnd(0.0, 0.4);
        var ang: Float = Math.atan2(0.0 - p.y, 0.0 - p.x);
        p.dx = -Math.cos(ang) * rnd2;
        p.dy = -Math.sin(ang) * rnd2;
        p.gx = rnd(0.0, 0.1);
        p.gy = -rnd(0.2, 0.26);
        p.frictX = p.frictY = 0.9;
        p.rotation = -1.57 + rnd(0.0, 0.05, true);
        p.alphaFlicker = 0.4;
        p.scaleMul = 0.92;
        p.set_lifeS(rnd(0.4, 0.6));
        p.onUpdate = heroHead._headPartUpdate;
        p = heroHead.pool.alloc(heroHead.headAddSb, fxDotWhite, rnd(0.0, 2.0, true), -rnd(0.0, 2.0), (null : { var __alloc: Int; }), null);
        var rtChannelWeight251: Float = 1.0;
        var red5: Float = (((16777215 : UInt) >>> 16) : UInt);
        var mixedRed5: Float = red5 + (((c1 >>> 16) : UInt) - red5) * rtChannelWeight251;
        p.r = Std.int((mixedRed5 > 0.0 ? mixedRed5 + 0.5 : (mixedRed5 < 0.0 ? mixedRed5 - 0.5 : 0.0))) / 255.0;
        var green5: Float = (((16777215 : UInt) >>> 8 & 255) : UInt);
        var mixedGreen5: Float = green5 + (((c1 >>> 8 & 255) : UInt) - green5) * rtChannelWeight251;
        p.g = Std.int((mixedGreen5 > 0.0 ? mixedGreen5 + 0.5 : (mixedGreen5 < 0.0 ? mixedGreen5 - 0.5 : 0.0))) / 255.0;
        var blue5: Float = (((16777215 : UInt) & 255) : UInt);
        var mixedBlue5: Float = blue5 + (((c1 & 255) : UInt) - blue5) * rtChannelWeight251;
        p.b = Std.int((mixedBlue5 > 0.0 ? mixedBlue5 + 0.5 : (mixedBlue5 < 0.0 ? mixedBlue5 - 0.5 : 0.0))) / 255.0;
        p.setFadeS(rnd(0.5, 0.7), 0.1, 0.5);
        var irnd3: Int = irnd(1, 2);
        p.scaleX = p.scaleY = irnd3;
        var rnd3: Float = rnd(0.0, 0.4);
        var ang2: Float = Math.atan2(0.0 - p.y, 0.0 - p.x);
        p.dx = -Math.cos(ang2) * rnd3;
        p.dy = -Math.sin(ang2) * rnd3;
        p.gx = rnd(0.0, 0.1);
        p.gy = -rnd(0.2, 0.26);
        p.frictX = p.frictY = 0.9;
        p.rotation = -1.57 + rnd(0.0, 0.05, true);
        p.alphaFlicker = 0.4;
        p.scaleMul = 0.92;
        p.set_lifeS(rnd(0.4, 0.6));
        p.onUpdate = heroHead._headPartUpdate;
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
            var pow = Math.pow;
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
            var fxDotWhite2: tool.FxTileCache.FxTile = assetsFxTile3._fxDotWhite[Std.random(assetsFxTile3._fxDotWhite.length)];
            var eyeColor: Int = 13049661;
            clamp = MLib.fclamp;
            ceil = MLib.ceil;
            brightnessInt = Color.brightnessInt;
            atan2 = Math.atan2;
            abs = MLib.fabs;
            PIHALF = 1.5707963267948966;
            PI2 = 6.283185307179586;
            PI = 3.141592653589793;
            GRID = 24;
            var fxDotWhite3: tool.heroHeads.BeheadedHead = this;
            fxDotWhite = fxDotWhite2;

            var i: Int = 0;
            while (i < 3) {
                i++;
                p = fxDotWhite3.pool.alloc(fxDotWhite3.headAddSb, fxDotWhite, rnd(0.0, 1.7, true) + fxDotWhite3.eyeDir * 4.0, 1.0 + rnd(0.0, 1.7, true), (null : { var __alloc: Int; }), null);
                var rtChannelWeight341: Float = 1.0;
                var red: Float = (((16777215 : UInt) >>> 16) : UInt);
                var value35: Float = (((eyeColor >>> 16) : UInt) - red) * rtChannelWeight341;
                var value36: Float = red + value35;
                p.r = Std.int((value36 > 0.0 ? value36 + 0.5 : (value36 < 0.0 ? value36 - 0.5 : 0.0))) / 255.0;
                var green: Float = (((16777215 : UInt) >>> 8 & 255) : UInt);
                var mixedGreen: Float = green + (((eyeColor >>> 8 & 255) : UInt) - green) * rtChannelWeight341;
                p.g = Std.int((mixedGreen > 0.0 ? mixedGreen + 0.5 : (mixedGreen < 0.0 ? mixedGreen - 0.5 : 0.0))) / 255.0;
                var blue: Float = (((16777215 : UInt) & 255) : UInt);
                var value40: Float = (((eyeColor & 255) : UInt) - blue) * rtChannelWeight341;
                var value41: Float = blue + value40;
                p.b = Std.int((value41 > 0.0 ? value41 + 0.5 : (value41 < 0.0 ? value41 - 0.5 : 0.0))) / 255.0;
                var rnd4: Float = rnd(0.3, 0.5);
                var heroSpr: HSprite = fxDotWhite3.hero.spr;

                p.setFadeS(rnd4 * heroSpr.alpha, 0.1, 0.5);
                p.scaleX = p.scaleY = rnd(1.0, 2.0);
                p.gy = -rnd(0.02, 0.08);
                var rnd5: Float = rnd(0.0, 0.1, true);
                p.dr = rnd5;
                p.frictX = p.frictY = 0.9;
                p.rotation = rnd(0.0, 6.28);
                p.scaleMul = 0.97;
                p.set_lifeS(rnd(0.2, 0.5));
                if (this.isMoving) {
                    var a: Float = p.maxAlpha * 0.75;
                    p.maxAlpha = a;
                    p.gy = 0.0;
                    p.mulLife(0.5);
                }
            }
        }
    }
}
