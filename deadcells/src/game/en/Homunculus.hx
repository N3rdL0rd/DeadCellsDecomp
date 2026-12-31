// This file has been completely decompiled.
package en;

import level.LevelAudio;
import level.LevelAudio.Event;
import level.LevelMap;
import level.LevelTypes.SpotFlags;
import libs.Cooldown;
import libs.Cooldown.CdInst;
import libs.heaps.GamePad;
import libs.heaps.HParticle;
import libs.heaps.HParticle.ParticlePool;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.HSpriteBE;
import libs.heaps.slib.HSpriteBatch;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;

class Homunculus extends Entity {
    public static function cancelIfHere(cx: Int, cy: Int): Void {
        var flag: Bool;
        if (pr.Game.ME != null && !pr.Game.ME.destroyed && pr.Game.ME.hero != null) {
            var hero: en.Hero = pr.Game.ME.hero;
            flag = !(hero.life > 0 && !hero.destroyed);
        } else {
            flag = true;
        }
        if (flag) {
            return;
        }
        if (!pr.Game.ME.hasCinematic()) {
            return;
        }
        var homuncSkill: tool.mainSkills.Homunculus = (cast pr.Game.ME.hero.mainSkillsManager.getMainSkill(tool.mainSkills.Homunculus) : tool.mainSkills.Homunculus);
        if (homuncSkill == null) {
            return;
        }
        var flag2: Bool;
        if (homuncSkill.hero._level != null) {
            var homuncSkillHero: en.Hero = homuncSkill.hero;
            flag2 = homuncSkillHero.life > 0 && !homuncSkillHero.destroyed;
        } else {
            flag2 = false;
        }
        if (flag2 && (cast homuncSkill.hero._level.entitiesByClass.get(17969) : Array<en.Homunculus>).length > 0) {
            var h: en.Homunculus = (cast homuncSkill.hero._level.entitiesByClass.get(17969) : Array<en.Homunculus>)[0];
            if (h != null && h.life > 0 && !h.destroyed && h.cx == cx && h.cy == cy && h.attachedToHero) {
                h.comeBack();
            }
        }
    }

    @:s public var forCinematic: Bool;
    @:s public var attachedToHero: Bool;
    @:s public var frameWalkSpd: Float = 0.0;
    @:s public var frameClimbSpeed: Float = 0.0;
    @:s public var moveCos: Float = 0.0;
    @:s public var accelFactor: Float = 0.0;
    @:s public var jumpExtra: Int = 0;
    @:s public var wallClimbing: Bool = false;
    @:s public var rotation: Float;
    @:s public var color: Int;
    @:s public var hasMoveSounds: Bool;
    @:s public var victim: en.Mob;
    @:s public var grabbed: Entity;
    @:s public var item: Entity;
    @:s public var ignoredItem: Entity;
    public var focused: en.Interactive;
    @:s public var sourceSkill: tool.mainSkills.Homunculus;
    public var controller: tool.Controller.ControllerAccess;
    public var backParts: Array<HSprite>;
    public var parts: Array<HSprite>;
    public var eye: HSprite;
    public var pool: ParticlePool;
    public var fxSb: HSpriteBatch;
    public var ligamentSb: HSpriteBatch;
    public var ligaments: Array<tool.HomunculusLigament>;
    public var bodyScale: Float;
    public var holdNormalJumpLock: Float;
    public var isHoldJumpLock: Bool;
    public var moveSoundToggle: Bool;
    public var oldPos: tool.CPoint;

    public function new(lvl: pr.Level, x: Int, y: Int, forCinematic: Bool, attachedToHero: Bool, sourceSkill: tool.mainSkills.Homunculus) {
        super(lvl, x, y);
        this.sourceSkill = sourceSkill;
        this.attachedToHero = attachedToHero;
        this.forCinematic = forCinematic;
        this.xr = 0.5;
        this.color = 7519055;
        this.hei = 15.84;
        super.set_targetable(false);
        super.set_team(this._level.teamHero);
        this.baseWeight = 0.0;
        this.rotation = 0.0;
        this.hasMoveSounds = true;
        if (this._level.game.hero == null) {
            super.setBrutalityTier(1);
            super.setSurvivalTier(1);
            super.setTacticTier(1);
        } else {
            var heroBrutalityTier: Int = this._level.game.hero.brutalityTier;
            var heroTacticTier: Int = this._level.game.hero.tacticTier;
            var heroSurvivalTier: Int = this._level.game.hero.survivalTier;
            var heroTacticTier2: Int = (heroSurvivalTier < heroTacticTier ? heroTacticTier : heroSurvivalTier);
            var heroBrutalityTier2: Int = (heroTacticTier2 < heroBrutalityTier ? heroBrutalityTier : heroTacticTier2);
            super.setBrutalityTier(heroBrutalityTier2);
            super.setSurvivalTier(heroBrutalityTier2);
            super.setTacticTier(heroBrutalityTier2);
        }
        var cd2: tool.Cooldown = this.cd;
        cd2._setF(801112064, 0.28 * this.cd.baseFps, false);
        var cd3: tool.Cooldown = this.cd;
        cd3._setF(803209216, 99999.0 * this.cd.baseFps, false);
        this.isAlwaysUpdated = true;
    }

    @:generated public static var __eclids: Array<Int> = [17969, 38538];

    public override function init(): Void {
        super.init();
        this.holdNormalJumpLock = 0.3;
        this.isHoldJumpLock = false;
    }

    public override function initGfx(): Void {
        var e: tool.HomunculusLigament;
        super.initGfx();
        var layer: Int = Const.DP_ROOM_FRONT_HERO;
        super.set_easeSpritePos(true);
        this.bodyScale = 1.0;
        var parts: Array<HSprite> = ([] : Array<HSprite>);
        parts[8] = cast null;
        this.parts = parts;
        var partsLength: Int = this.parts.length;
        var backParts: Array<HSprite> = ([] : Array<HSprite>);
        if (partsLength > 0) {
            backParts[partsLength - 1] = cast null;
        }
        this.backParts = backParts;
        var assetsGameElements: SpriteLib = Assets.gameElements;
        var frameZero: Int = 0;
        if (frameZero < 0 || !assetsGameElements.groups.exists("bodyPart") || (assetsGameElements.groups.get("bodyPart") : LibGroup).frames.length <= frameZero) {
            throw "Unknown group " + "bodyPart";
        }
        var max: Int = (assetsGameElements.groups.get("bodyPart") : LibGroup).frames.length;
        for (i in 0...this.parts.length) {
            var n2: Null<Int>;
            n2 = i % max;
            var centerFactorX: Null<Float>;
            centerFactorX = 0.5;
            var centerFactorY: Null<Float>;
            centerFactorY = 0.9;
            var rtSpriteSmooth38: Null<Bool> = null;
            var rtSpriteParent38: h2d.Object = null;
            if (centerFactorY == null) {
                centerFactorY = 0.0;
            }
            if (centerFactorX == null) {
                centerFactorX = 0.0;
            }
            if (n2 == null) {
                n2 = 0;
            }
            var e1: HSprite;
            e1 = new HSprite(Assets.gameElements, "bodyPart", n2);
            if (rtSpriteParent38 != null) {
                rtSpriteParent38.addChild(e1);
            }
            var e1Pivot: SpritePivot;
            e1Pivot = e1.pivot;
            e1Pivot.centerFactorX = cast(centerFactorX, Float);
            e1Pivot.centerFactorY = cast(centerFactorY, Float);
            e1Pivot.usingFactor = true;
            e1Pivot.isUndefined = false;
            if (rtSpriteSmooth38 != null) {
                e1.smooth = rtSpriteSmooth38;
            }
            var e1Color: h3d.Vector;
            e1Color = e1.color;
            var value: Null<Float>;
            value = 1.0;
            if (value == null) {
                value = 1.0;
            }
            var n3: Int;
            n3 = Std.int(cast(value, Float) * 255.0);
            n3 = n3 << 24;
            n3 = n3 | 5189122;
            e1Color.x = (n3 >> 16 & 255) / 255.0;
            e1Color.y = (n3 >> 8 & 255) / 255.0;
            e1Color.z = (n3 & 255) / 255.0;
            e1Color.w = (n3 >>> 24) / 255.0;
            this._level.scroller.addChildAt(e1, layer);
            this.backParts[i] = e1;
        }
        for (i in 0...this.parts.length) {
            var n4: Null<Int>;
            n4 = i % max;
            var centerFactorX2: Null<Float>;
            centerFactorX2 = 0.5;
            var centerFactorY2: Null<Float>;
            centerFactorY2 = 0.9;
            var rtSpriteSmooth86: Null<Bool> = null;
            var rtSpriteParent86: h2d.Object = null;
            if (centerFactorY2 == null) {
                centerFactorY2 = 0.0;
            }
            if (centerFactorX2 == null) {
                centerFactorX2 = 0.0;
            }
            if (n4 == null) {
                n4 = 0;
            }
            var e11: HSprite;
            e11 = new HSprite(Assets.gameElements, "bodyPart", n4);
            if (rtSpriteParent86 != null) {
                rtSpriteParent86.addChild(e11);
            }
            var e11Pivot: SpritePivot;
            e11Pivot = e11.pivot;
            e11Pivot.centerFactorX = cast(centerFactorX2, Float);
            e11Pivot.centerFactorY = cast(centerFactorY2, Float);
            e11Pivot.usingFactor = true;
            e11Pivot.isUndefined = false;
            if (rtSpriteSmooth86 != null) {
                e11.smooth = rtSpriteSmooth86;
            }
            var color: Int = (i % 3 == 0 ? 5189122 : this.color);
            var e11Color: h3d.Vector;
            e11Color = e11.color;
            var value2: Null<Float>;
            value2 = 1.0;
            if (value2 == null) {
                value2 = 1.0;
            }
            var n5: Int;
            n5 = Std.int(cast(value2, Float) * 255.0) << 24 | color;
            e11Color.x = (n5 >> 16 & 255) / 255.0;
            e11Color.y = (n5 >> 8 & 255) / 255.0;
            e11Color.z = (n5 & 255) / 255.0;
            e11Color.w = (n5 >>> 24) / 255.0;
            this._level.scroller.addChildAt(e11, layer);
            this.parts[i] = e11;
        }
        var n6: Null<Int> = 0;
        var centerFactorX3: Null<Float> = 0.5;
        var centerFactorY3: Null<Float> = 0.5;
        var rtSpriteSmooth128: Null<Bool> = null;
        var rtSpriteParent128: h2d.Object = null;
        if (centerFactorY3 == null) {
            centerFactorY3 = 0.0;
        }
        if (centerFactorX3 == null) {
            centerFactorX3 = 0.0;
        }
        if (n6 == null) {
            n6 = 0;
        }
        var hSprite: HSprite = new HSprite(Assets.fx, "fxSmallStar", n6);
        if (rtSpriteParent128 != null) {
            rtSpriteParent128.addChild(hSprite);
        }
        var pivot: SpritePivot = hSprite.pivot;
        pivot.centerFactorX = cast(centerFactorX3, Float);
        pivot.centerFactorY = cast(centerFactorY3, Float);
        pivot.usingFactor = true;
        pivot.isUndefined = false;
        if (rtSpriteSmooth128 != null) {
            hSprite.smooth = rtSpriteSmooth128;
        }
        this.eye = hSprite;
        var eye2: HSprite = this.eye;
        eye2.rotation = 1.57;
        var eyeColor: h3d.Vector = this.eye.color;
        var value3: Null<Float> = 1.0;
        if (value3 == null) {
            value3 = 1.0;
        }
        var n7: Int = Std.int(cast(value3, Float) * 255.0) << 24 | 16760576;
        eyeColor.x = (n7 >> 16 & 255) / 255.0;
        eyeColor.y = (n7 >> 8 & 255) / 255.0;
        eyeColor.z = (n7 & 255) / 255.0;
        eyeColor.w = (n7 >>> 24) / 255.0;
        var eye3: HSprite = this.eye;
        eye3.x = (this.cx + this.xr) * 24.0;
        eye3.y = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
        this._level.scroller.addChildAt(this.eye, layer);
        var assetsFx2: SpriteLib = Assets.fx;
        if (assetsFx2.pages.length > 1) {
            throw "Cannot access tile when there is multiple pages";
        }
        this.pool = new ParticlePool(assetsFx2.pages[0], 100, 30);
        var assetsFx: SpriteLib = Assets.fx;
        if (assetsFx.pages.length > 1) {
            throw "Cannot access tile when there is multiple pages";
        }
        this.fxSb = new HSpriteBatch(assetsFx.pages[0], null);
        this.fxSb.hasRotationScale = true;
        this.fxSb.blendMode = h2d.BlendMode.Add;
        this._level.scroller.addChildAt(this.fxSb, layer);
        var assetsGameElements2: SpriteLib = Assets.gameElements;
        if (assetsGameElements2.pages.length > 1) {
            throw "Cannot access tile when there is multiple pages";
        }
        this.ligamentSb = new HSpriteBatch(assetsGameElements2.pages[0], null);
        this.ligamentSb.hasRotationScale = true;
        this._level.scroller.addChildAt(this.ligamentSb, Const.DP_FOREGROUND);
        this.ligaments = ([] : Array<tool.HomunculusLigament>);
        if (this.attachedToHero) {
            var n: Int = 4;
            for (i in 0...n) {
                e = new tool.HomunculusLigament(this.ligamentSb, 8 + i, 0.8 + Math.random() * 0.19999999999999996, null);
                e.offX = (2.0 + Math.random() * 7.0) * (Std.random(2) * 2 - 1);
                e.offY = (2.0 + Math.random() * 4.0) * (Std.random(2) * 2 - 1);
                e.curveDist = 70.0 + 30 * i / (n - 1) + Math.random() * 15.0;
                this.ligaments.push(e);
            }
        }
        super.initSprite(Assets.gameElements, "empty", 0.5, 1.0, layer, null, null, null);
        this.controller = Boot.ME.controller.createAccess("homunculus", null);
        if (this.forCinematic) {
            super.createConfLight("CinematicHomunculus");
        } else {
            super.createConfLight("PlayableHomunculus");
        }
        if (!this.forCinematic) {
            this.bodyScale = 0.2;
            this.controlsToMe();
        }
        this.onRelocate();
    }

    public override function initSpeechDeck(): Void {
    }

    public function onRelocate(): Void {
        if (this.parts == null || this.destroyed) {
            return;
        }
        var fxSb: HSpriteBatch = this.fxSb;
        fxSb.x = this.spr.x;
        fxSb.y = this.spr.y;
        var eye: HSprite = this.eye;
        eye.x = this.spr.x;
        eye.y = this.spr.y;
        var parts: Array<HSprite> = cast this.parts;
        var p: HSprite = null;
        for (p_it in parts) {
            p = p_it;
            p.x = this.spr.x;
            p.y = this.spr.y;
        }
        for (p in this.backParts) {
            p.x = this.spr.x;
            p.y = this.spr.y;
        }
    }

    public override function canBeHitBy(by: Entity): Bool {
        if (super.canBeHitBy(by)) {
            return this.attachedToHero;
        }
        return false;
    }

    public override function setPosCase(x: Int, y: Int, xr: Null<Float>, yr: Null<Float>): Void {
        super.setPosCase(x, y, xr, yr);
        this.onRelocate();
    }

    public override function setPosPixel(x: Float, y: Float): Void {
        super.setPosPixel(x, y);
        this.onRelocate();
    }

    public override function setDepth(layer: Int): Void {
        super.setDepth(layer);
        var p: HSprite = null;
        for (p_it in this.backParts) {
            p = p_it;
            this._level.scroller.addChildAt(p, layer);
        }
        for (p in this.parts) {
            this._level.scroller.addChildAt(p, layer);
        }
        this._level.scroller.addChildAt(this.fxSb, layer);
        this._level.scroller.addChildAt(this.eye, layer);
    }

    public override function setSpriteParent(parent: h2d.Object): Void {
        super.setSpriteParent(parent);
        var p: HSprite = null;
        for (p_it in this.backParts) {
            p = p_it;
            parent.addChild(p);
        }
        for (p in this.parts) {
            parent.addChild(p);
        }
        parent.addChild(this.fxSb);
        parent.addChild(this.eye);
    }

    public override function dispose(): Void {
        super.dispose();
        this.pool.dispose();
        var fxSb: HSpriteBatch = this.fxSb;
        if (fxSb != null && fxSb.parent != null) {
            fxSb.parent.removeChild(fxSb);
        }
        var eye: HSprite = this.eye;
        if (eye != null && eye.parent != null) {
            eye.parent.removeChild(eye);
        }
        this.controller.dispose(true);
        var e1: HSprite = null;
        for (e1_it in this.parts) {
            e1 = e1_it;
            if (e1 != null && e1.parent != null) {
                e1.parent.removeChild(e1);
            }
        }
        this.parts = null;
        for (e1 in this.backParts) {
            if (e1 != null && e1.parent != null) {
                e1.parent.removeChild(e1);
            }
        }
        this.backParts = null;
        for (e in this.ligaments) {
            e.dispose();
        }
        var ligamentSb: HSpriteBatch = this.ligamentSb;
        if (ligamentSb != null && ligamentSb.parent != null) {
            ligamentSb.parent.removeChild(ligamentSb);
        }
        this.ligamentSb = null;
        this._level.game.hero.controller.manualLock = false;
    }

    public override function onDie(): Void {
        super.onDie();
        this.releaseItem(false);
        this.controlsToHero();
        this._level.fx.headDotsExplosion((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 16208154);
        if (this._level.game.hero != null) {
            this._level.fx.dirtExplosion(this._level.game.hero.get_headX(), this._level.game.hero.get_headY(), 24.0, this.color, 4026967);
        }
        for (e in (cast pr.Level.inlineL41(this._level.entitiesByClass, 60929) : Array<en.Hero>)) {
            e.setHeadMode(this.sourceSkill != null && this.sourceSkill.isEnabled() && this.sourceSkill.canUse() ? tool.HeadMode.Fire(4115065, 3188596) : tool.HeadMode.Electric(15279135, 15279135), 0.2, null);
        }
    }

    public function dash(dir: Int): Void {
        var dir2: Int = (dir >= 0 ? 1 : -1);
        if (this.onDirChange != null && this.dir != dir2) {
            this.onDirChange(dir2);
        }
        @:bypassAccessor this.dir = dir2;
        var cd2: tool.Cooldown = this.cd;
        cd2._setF(1170210816, 0.2 * this.cd.baseFps, false);
    }

    public function comeBack(): Void {
        if (this.life <= 0 || this.destroyed || this.cd.fastCheck.exists(1166016512) || !this.attachedToHero) {
            return;
        }
        var flag: Bool;
        if (this.sourceSkill != null) {
            var flag2: Bool;
            if (this.victim != null) {
                var victim: en.Mob;
                victim = this.victim;
                flag2 = victim.life > 0 && !victim.destroyed;
            } else {
                flag2 = false;
            }
            if (!flag2) {
                if (this.grabbed != null) {
                    var grabbed: Entity;
                    grabbed = this.grabbed;
                    flag = grabbed.life > 0 && !grabbed.destroyed;
                } else {
                    flag = false;
                }
            } else {
                flag = true;
            }
        } else {
            flag = false;
        }
        if (flag) {
            this.sourceSkill.startCooldown();
        }
        this.clearFocus();
        this.stopClimbing();
        this.collisionMode = CollisionMode.None;
        this.controlsToHero();
        super.cancelVelocities();
        this.victim = null;
        var cd2: tool.Cooldown = this.cd;
        cd2._setF(1166016512, 99999.0 * this.cd.baseFps, false);
        var cd3: tool.Cooldown = this.cd;
        cd3._unsetK(1170210816);
        var gameHero: en.Hero = this._level.game.hero;
        var a: Float = (gameHero == null ? 0.0 : Math.atan2(gameHero.get_headY() - 4.0 - ((this.cy + this.yr) * 24.0 - this.hei * 0.5), gameHero.get_headX() - (this.cx + this.xr) * 24.0));
        super.bump(-Math.cos(a) * 0.5, -Math.sin(a) * 0.5, null);
        var cd4: tool.Cooldown = this.cd;
        cd4._setF(1172307968, 0.3 * this.cd.baseFps, false);
        var audioRecv = this._level.lAudio;
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        audioRecv.playEvent((cast loader.loadCache("sfx/hero/homunculus_comeback.wav", hxd.res.Sound) : hxd.res.Sound), 0.6, null, null);
    }

    public function controlsToHero(): Void {
        this.controller.manualLock = true;
        this._level.game.hero.controller.manualLock = false;
        var cd2: tool.Cooldown = this.cd;
        cd2._unsetK(1168113664);
        this._level.viewport.track(this._level.game.hero, null);
    }

    public function controlsToMe(): Void {
        var cd2: tool.Cooldown = this.cd;
        cd2._setF(1168113664, 99999.0 * this.cd.baseFps, false);
        this.controller.manualLock = false;
        this._level.game.hero.controller.manualLock = true;
        this._level.viewport.track(this, null);
    }

    public override function onLand(floors: Float): Void {
        super.onLand(floors);
        this.updateFocus();
        if (this.cd.fastCheck.exists(801112064)) {
            var cd2: tool.Cooldown = this.cd;
            cd2._unsetK(801112064);
        }
        if (this.hasMoveSounds) {
            if (this.forCinematic) {
                var audioRecv3 = this._level.lAudio;
                var loader3: hxd.res.Loader = hxd.Res.get_loader();
                audioRecv3.playEvent((cast loader3.loadCache("sfx/enm/intro_slime_move1.wav", hxd.res.Sound) : hxd.res.Sound), 0.75, null, null);
                var audioRecv2 = this._level.lAudio;
                var loader2: hxd.res.Loader = hxd.Res.get_loader();
                audioRecv2.playEvent((cast loader2.loadCache("sfx/enm/intro_slime_land.wav", hxd.res.Sound) : hxd.res.Sound), 0.75, null, null);
            } else {
                var audioRecv1 = this._level.lAudio;
                var loader1: hxd.res.Loader = hxd.Res.get_loader();
                audioRecv1.playEvent((cast loader1.loadCache("sfx/enm/intro_slime_move1.wav", hxd.res.Sound) : hxd.res.Sound), 0.25, null, null);
                var audioRecv = this._level.lAudio;
                var loader: hxd.res.Loader = hxd.Res.get_loader();
                audioRecv.playEvent((cast loader.loadCache("sfx/enm/intro_slime_land.wav", hxd.res.Sound) : hxd.res.Sound), 0.33, null, null);
            }
        }
        if (floors >= 1.0) {
            var cd3: tool.Cooldown = this.cd;
            cd3._setF(255852544, 0.15 * this.cd.baseFps, false);
            this._level.viewport.shakeS(0.3, 0.5, 0.4);
            this._level.fx.homunculusLand((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, this.color);
            this._level.fx.landDirt((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0);
        } else {
            if (floors >= 0.5) {
                this._level.viewport.shakeS(0.3, 0.5, 0.15);
                this._level.fx.homunculusLand((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, this.color);
                this._level.fx.landSmoke((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, null);
            }
        }
    }

    public function startClimbing(): Void {
        if (this.wallClimbing) {
            return;
        }
        this.wallClimbing = true;
        var cd2: tool.Cooldown = this.cd;
        cd2._unsetK(1170210816);
        this.xr = 0.5;
        this.bdx = this.bdy = 0.0;
        this.dx = 0.0;
        this.dy *= 0.3;
        this.ignoreGround = null;
    }

    public function stopClimbing(): Void {
        if (!this.wallClimbing) {
            return;
        }
        this.wallClimbing = false;
        var cd2: tool.Cooldown = this.cd;
        cd2._setF(736100352, 0.25 * this.cd.baseFps, false);
    }

    public function releaseItem(autoPick: Bool): Void {
        if (this.item == null || this.item.destroyed) {
            return;
        }
        this.ignoredItem = this.item;
        var cd2: tool.Cooldown = this.cd;
        cd2._unsetK(-1501560832);
        this.item.hasGravity = true;
        this.item.collisionMode = CollisionMode.Normal;
        if (autoPick) {
            this.item.onActivate(this._level.game.hero, false);
        } else {
            this.item.cx = this.cx;
            this.item.cy = this.cy;
            this.item.xr = this.xr;
            this.item.yr = this.yr;
            this.item.bump(-this.dir * 0.2, -(0.2 + Math.random() * 0.2), null);
        }
        this.item = null;
    }

    public override function canCrawlThrought(x: Int, y: Int): Bool {
        var levelMap: LevelMap = (this._level == null ? null : this._level.map);
        var collision: Int;
        if (x >= 0 && x < levelMap.wid && y >= 0 && y < levelMap.hei) {
            collision = levelMap.collisions[x + y * levelMap.wid];
        } else {
            return false;
        }
        return collision & 64 != 0;
    }

    public function isUsingJumpInputs(): Bool {
        var isPressed: Bool;
        var isPressed2: Bool;
        var isDown: Bool;
        var isDown2: Bool;
        var controller2: tool.Controller.ControllerAccess = this.controller;
        var __clAction1: Int = 0;
        if (!controller2.manualLock && !controller2.parent.isLocked && (controller2.parent.exclusiveId == null || controller2.parent.exclusiveId == controller2.id) && !(Sys.time() < controller2.parent.suspendTimer)) {
            var parent2: tool.Controller = controller2.parent;
            if (!parent2.padIsPressed(parent2.get_bindings().padA[__clAction1]) && !parent2.padIsPressed(parent2.get_bindings().padB[__clAction1]) && !parent2.padIsPressed(parent2.get_bindings().padC[__clAction1])) {
                var primary: Int = parent2.get_bindings().primary[__clAction1];
                var isPressed3: Bool = (parent2.mode & tool.Controller.ENABLE_KEY == 0 || primary < 0 ? false : hxd.Key.isPressed(primary));
                if (!isPressed3) {
                    var secondary: Int = parent2.get_bindings().secondary[__clAction1];
                    if (parent2.mode & tool.Controller.ENABLE_KEY == 0 || secondary < 0) {
                        isPressed = false;
                    } else {
                        isPressed = hxd.Key.isPressed(secondary);
                    }
                } else {
                    isPressed = true;
                }
                if (!isPressed) {
                    var third: Int = parent2.get_bindings().third[__clAction1];
                    isPressed2 = (parent2.mode & tool.Controller.ENABLE_KEY == 0 || third < 0 ? false : hxd.Key.isPressed(third));
                } else {
                    isPressed2 = true;
                }
            } else {
                isPressed2 = true;
            }
        } else {
            isPressed2 = false;
        }
        if (!isPressed2) {
            var controller3: tool.Controller.ControllerAccess = this.controller;
            var __clAction2: Int = 0;
            if (!controller3.manualLock && !controller3.parent.isLocked && (controller3.parent.exclusiveId == null || controller3.parent.exclusiveId == controller3.id) && !(Sys.time() < controller3.parent.suspendTimer)) {
                var parent3: tool.Controller = controller3.parent;
                if (!parent3.padIsDown(parent3.get_bindings().padA[__clAction2]) && !parent3.padIsDown(parent3.get_bindings().padB[__clAction2]) && !parent3.padIsDown(parent3.get_bindings().padC[__clAction2])) {
                    var primary2: Int = parent3.get_bindings().primary[__clAction2];
                    var isDown3: Bool = (parent3.mode & tool.Controller.ENABLE_KEY == 0 || primary2 < 0 ? false : hxd.Key.isDown(primary2));
                    if (!isDown3) {
                        var secondary2: Int = parent3.get_bindings().secondary[__clAction2];
                        if (parent3.mode & tool.Controller.ENABLE_KEY == 0 || secondary2 < 0) {
                            isDown = false;
                        } else {
                            isDown = hxd.Key.isDown(secondary2);
                        }
                    } else {
                        isDown = true;
                    }
                    if (!isDown) {
                        var third2: Int = parent3.get_bindings().third[__clAction2];
                        isDown2 = (parent3.mode & tool.Controller.ENABLE_KEY == 0 || third2 < 0 ? false : hxd.Key.isDown(third2));
                    } else {
                        isDown2 = true;
                    }
                } else {
                    isDown2 = true;
                }
            } else {
                isDown2 = false;
            }
        } else {
            return true;
        }
        if (isDown2 && Main.ME.options.holdToJump) {
            return !this.isHoldJumpLock;
        }
        return false;
    }

    public function isUsingAirJumpInputs(): Bool {
        if (!this.controller.isPressed(0)) {
            if (Main.ME.options.holdToJump) {
                return this.controller.isDown(0);
            }
            return false;
        }
        return true;
    }

    public override function preUpdate(): Void {
        super.preUpdate();
        for (e in (cast pr.Level.inlineL41(this._level.entitiesByClass, 60929) : Array<en.Hero>)) {
            e.setHeadMode(tool.HeadMode.None, 0.2, null);
        }
        this.frameWalkSpd = 0.0;
        this.frameClimbSpeed = 0.0;
        var flag: Bool;
        if (!this.cd.fastCheck.exists(1166016512)) {
            var controller2: tool.Controller.ControllerAccess = this.controller;
            flag = controller2.manualLock || controller2.parent.isLocked || controller2.parent.exclusiveId != null && controller2.parent.exclusiveId != controller2.id || Sys.time() < controller2.parent.suspendTimer;
        } else {
            flag = true;
        }
        if (!flag && !this.forCinematic && !this._level.game.hasCinematic() && !this.cd.fastCheck.exists(255852544) && !this.cd.fastCheck.exists(801112064)) {
            if (!this.wallClimbing) {
                var controller5: tool.Controller.ControllerAccess = this.controller;
                var n: Int = (Main.ME.options.invertPlayerMovements ? -1 : 1);
                var movementSticks: Array<Int> = controller5.getMovementSticks(null);
                var value2=({var neg=11;var pos=13;var zone=controller5.leftDeadZone;if(controller5.isInputLocked()){0.;}else if(controller5.parent.isHeld(neg)){-1.*n;}else if(controller5.parent.isHeld(pos)){1.*n;}else if(controller5.parent.gc==null){0.;}else{var total=0.;for(stick in movementSticks){var gp=controller5.parent.gc;     var requested:Float=zone==null?-1.:({var amount:Float=cast(zone,Float);amount<0.?0.:(amount>1.?1.:amount);});     var result:Float;     if(gp.device!=null){         var idx=GamePad.MAPPING[stick];         var value:Float=idx > -1 && idx < gp.device.values.length ? gp.device.values[idx]:0.;         var dead:Float=requested<0.?gp.deadZone:requested;         result=value > -dead && value < dead?0.:value;     }else result=0.;     total+=result;}total*n;}});
                if (value2 < 0.0) {
                    if (this.dir != -1 && this.dx != 0.0) {
                        this.accelFactor = 0.0;
                    }
                    {var face=-1;                if (this.onDirChange != null && this.dir != face) {
                            this.onDirChange(face);
                        }
                        @:bypassAccessor this.dir = face;}
                    var controller3: tool.Controller.ControllerAccess = this.controller;
                    var n2: Int = (Main.ME.options.invertPlayerMovements ? -1 : 1);
                    var movementSticks2: Array<Int> = controller3.getMovementSticks(null);
                    var value3 = ({var neg=11;var pos=13;var zone=controller3.leftDeadZone;if(controller3.isInputLocked()){0.;}else if(controller3.parent.isHeld(neg)){-1.*n2;}else if(controller3.parent.isHeld(pos)){1.*n2;}else if(controller3.parent.gc==null){0.;}else{var total=0.;for(stick in movementSticks2){var gp=controller3.parent.gc;     var requested:Float=zone==null?-1.:({var amount:Float=cast(zone,Float);amount<0.?0.:(amount>1.?1.:amount);});     var result:Float;     if(gp.device!=null){         var idx=GamePad.MAPPING[stick];         var value:Float=idx > -1 && idx < gp.device.values.length ? gp.device.values[idx]:0.;         var dead:Float=requested<0.?gp.deadZone:requested;         result=value > -dead && value < dead?0.:value;     }else result=0.;     total+=result;}total*n2;}});
                    var axis=value3;var axis2 = (axis < 0.0 ? -axis : axis);
                    this.frameWalkSpd = axis2;
                }
                var controller6: tool.Controller.ControllerAccess = this.controller;
                var n3: Int = (Main.ME.options.invertPlayerMovements ? -1 : 1);
                var movementSticks3: Array<Int> = controller6.getMovementSticks(null);
                {var value3 = ({var neg=11;var pos=13;var zone=controller6.leftDeadZone;if(controller6.isInputLocked()){0.;}else if(controller6.parent.isHeld(neg)){-1.*n3;}else if(controller6.parent.isHeld(pos)){1.*n3;}else if(controller6.parent.gc==null){0.;}else{var total=0.;for(stick in movementSticks3){var gp=controller6.parent.gc;     var requested:Float=zone==null?-1.:({var amount:Float=cast(zone,Float);amount<0.?0.:(amount>1.?1.:amount);});     var result:Float;     if(gp.device!=null){         var idx=GamePad.MAPPING[stick];         var value:Float=idx > -1 && idx < gp.device.values.length ? gp.device.values[idx]:0.;         var dead:Float=requested<0.?gp.deadZone:requested;         result=value > -dead && value < dead?0.:value;     }else result=0.;     total+=result;}total*n3;}});
                    if (value3 > 0.0) {
                        if (this.dir != 1 && this.dx != 0.0) {
                            this.accelFactor = 0.0;
                        }
                        {var face=1;                if (this.onDirChange != null && this.dir != face) {
                                this.onDirChange(face);
                            }
                            @:bypassAccessor this.dir = face;}
                        var controller4: tool.Controller.ControllerAccess = this.controller;
                        var n4: Int = (Main.ME.options.invertPlayerMovements ? -1 : 1);
                        var movementSticks4: Array<Int> = controller4.getMovementSticks(null);
                        var value4=({var neg=11;var pos=13;var zone=controller4.leftDeadZone;if(controller4.isInputLocked()){0.;}else if(controller4.parent.isHeld(neg)){-1.*n4;}else if(controller4.parent.isHeld(pos)){1.*n4;}else if(controller4.parent.gc==null){0.;}else{var total=0.;for(stick in movementSticks4){var gp=controller4.parent.gc;     var requested:Float=zone==null?-1.:({var amount:Float=cast(zone,Float);amount<0.?0.:(amount>1.?1.:amount);});     var result:Float;     if(gp.device!=null){         var idx=GamePad.MAPPING[stick];         var value:Float=idx > -1 && idx < gp.device.values.length ? gp.device.values[idx]:0.;         var dead:Float=requested<0.?gp.deadZone:requested;         result=value > -dead && value < dead?0.:value;     }else result=0.;     total+=result;}total*n4;}});
                        var axis=value4;                this.frameWalkSpd = (axis < 0.0 ? -axis : axis);
                    }
                }}
            var flag2: Bool;
            if (super.distToGroundCase() <= 0.5) {
                var controller7: tool.Controller.ControllerAccess = this.controller;
                var n5: Int = (Main.ME.options.invertPlayerMovements ? -1 : 1);
                var movementSticks5: Array<Int> = controller7.getMovementSticks(true);
                var value5: Float = ({var neg=12;var pos=10;var zone=controller7.leftDeadZone;if(controller7.isInputLocked()){0.;}else if(controller7.parent.isHeld(neg)){-1.*n5;}else if(controller7.parent.isHeld(pos)){1.*n5;}else if(controller7.parent.gc==null){0.;}else{var total=0.;for(stick in movementSticks5){var gp=controller7.parent.gc;     var requested:Float=zone==null?-1.:({var amount:Float=cast(zone,Float);amount<0.?0.:(amount>1.?1.:amount);});     var result:Float;     if(gp.device!=null){         var idx=GamePad.MAPPING[stick];         var value:Float=idx > -1 && idx < gp.device.values.length ? gp.device.values[idx]:0.;         var dead:Float=requested<0.?gp.deadZone:requested;         result=value > -dead && value < dead?0.:value;     }else result=0.;     total+=result;}total*n5;}});
                flag2 = value5 < 0.0;
            } else {
                flag2 = false;
            }
            var isPressed: Bool;
            if (flag2) {
                var controller8: tool.Controller.ControllerAccess = this.controller;
                isPressed = controller8.isPressed(0);
            } else {
                isPressed = false;
            }
            var hasColl: Bool;
            if (isPressed) {
                var levelMap2: LevelMap = (this._level == null ? null : this._level.map);
                var cx2: Int = this.cx;
                var n6: Int = this.cy + 1;
                hasColl = levelMap2.hasColl(cx2, n6);
            } else {
                hasColl = false;
            }
            var flag3: Bool;
            if (hasColl) {
                var levelMap3: LevelMap = (this._level == null ? null : this._level.map);
                var cx3: Int = this.cx;
                var n7: Int = this.cy + 1;
                if (cx3 >= 0 && cx3 < levelMap3.wid && n7 >= 0 && n7 < levelMap3.hei) {
                    if (levelMap3.collisions[cx3 + n7 * levelMap3.wid] & 8 != 0) {
                        if (levelMap3.hasColl(cx3, n7 + 1)) {
                            var above=n7-1;                        flag3 = cx3 >= 0 && cx3 < levelMap3.wid && above >= 0 && above < levelMap3.hei && levelMap3.collisions[cx3 + (above) * levelMap3.wid] & 512 != 0;
                        } else {
                            flag3 = true;
                        }
                    } else {
                        flag3 = false;
                    }
                } else {
                    flag3 = false;
                }
            } else {
                flag3 = false;
            }
            if (flag3) {
                super.cancelVelocities();
                var flag4: Bool;
                flag4 =this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && ({ var slopeMap: LevelMap = (this._level == null ? null : this._level.map); var slopeX: Int = this.cx; var slopeY: Int = this.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
                if (flag4) {
                    this.dy = -0.1;
                } else {
                    this.dy = 0.2;
                }
                this.ignoreGround = { cx: this.cx, untilY: this.cy + 1 };
                this.cd._setF(538968064,0.1*this.cd.baseFps,false);
                if (Main.ME.options.holdToJump) {
                    this.isHoldJumpLock = true;
                    this.cd._setF(1174405120,this.holdNormalJumpLock*this.cd.baseFps,false);
                }
            }
            var flag5: Bool;
            flag5 =this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && ({ var slopeMap: LevelMap = (this._level == null ? null : this._level.map); var slopeX: Int = this.cx; var slopeY: Int = this.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
            if (flag5 || this.wallClimbing) {
                {var cooldown=this.cd;var fpsSource=this.cd;cooldown._setF(734003200,this._level.game.hero.get_infos().props.coyoteTime*fpsSource.baseFps,false);}
            }
            if (!this.cd.fastCheck.exists(538968064) && this.ignoreGround == null) {
                var flag6: Bool;
                if (this.isUsingJumpInputs()) {
                    var flag7: Bool;
                    flag7 =this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && ({ var slopeMap: LevelMap = (this._level == null ? null : this._level.map); var slopeX: Int = this.cx; var slopeY: Int = this.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
                    flag6 = flag7 || this.cd.fastCheck.exists(734003200);
                } else {
                    flag6 = false;
                }
                if (flag6) {
                    if (this.wallClimbing) {
                        var controller9: tool.Controller.ControllerAccess = this.controller;
                        var n8: Int = (Main.ME.options.invertPlayerMovements ? -1 : 1);
                        var movementSticks6: Array<Int> = controller9.getMovementSticks(true);
                        var value6: Float = ({var neg=12;var pos=10;var zone=controller9.leftDeadZone;if(controller9.isInputLocked()){0.;}else if(controller9.parent.isHeld(neg)){-1.*n8;}else if(controller9.parent.isHeld(pos)){1.*n8;}else if(controller9.parent.gc==null){0.;}else{var total=0.;for(stick in movementSticks6){var gp=controller9.parent.gc;     var requested:Float=zone==null?-1.:({var amount:Float=cast(zone,Float);amount<0.?0.:(amount>1.?1.:amount);});     var result:Float;     if(gp.device!=null){         var idx=GamePad.MAPPING[stick];         var value:Float=idx > -1 && idx < gp.device.values.length ? gp.device.values[idx]:0.;         var dead:Float=requested<0.?gp.deadZone:requested;         result=value > -dead && value < dead?0.:value;     }else result=0.;     total+=result;}total*n8;}});
                        if (value6 < 0.0) {
                            super.bump(0.0, 0.5, null);
                            var viewport2: Viewport = this._level.viewport;
                            var cd2: Cooldown = viewport2.cd;
                            cd2._setCd(226492416, 0.4 * viewport2.cd.baseFps, false, null);
                        } else {
                            super.bump(-this.dir * 0.25, 0.0, null);
                            var host=this;                        var dir: Int = (host.dir * -1 >= 0 ? 1 : -1);
                            if (host.onDirChange != null && host.dir != dir) {
                                host.onDirChange(dir);
                            }
                            @:bypassAccessor host.dir = dir;
                        }
                        this.accelFactor = 1.0;
                    }
                    this.stopClimbing();
                    this._level.fx.homunculusJump(this, this.color);
                    var cd6: tool.Cooldown = this.cd;
                    cd6._unsetK(734003200);
                    this.cd._setF(-1499463680,0.06*this.cd.baseFps,false);
                    this.dy= -(0.4:Float);
                    this.jumpExtra = Std.int(cast 3);
                    var audioRecv1 = this._level.lAudio;
                    var loader1: hxd.res.Loader = hxd.Res.get_loader();
                    audioRecv1.playEvent((cast loader1.loadCache("sfx/hero/jump.wav", hxd.res.Sound) : hxd.res.Sound), 0.5, null, null);
                    if (Main.ME.options.holdToJump) {
                        this.isHoldJumpLock = true;
                        this.cd._setF(1174405120,this.holdNormalJumpLock*this.cd.baseFps,false);
                    }
                }
                var flag8: Bool;
                if (this.ignoreGround == null && !this.wallClimbing) {
                    var flag9: Bool;
                    flag9 =this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && ({ var slopeMap: LevelMap = (this._level == null ? null : this._level.map); var slopeX: Int = this.cx; var slopeY: Int = this.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
                    flag8 = !flag9;
                } else {
                    flag8 = false;
                }
                var flag10: Bool;
                if (flag8 && !this.cd.fastCheck.exists(-1499463680) && this.isUsingAirJumpInputs()) {
                    var controller10: tool.Controller.ControllerAccess = this.controller;
                    var n9: Int = (Main.ME.options.invertPlayerMovements ? -1 : 1);
                    var movementSticks7: Array<Int> = controller10.getMovementSticks(true);
                    var value7: Float = ({var neg=12;var pos=10;var zone=controller10.leftDeadZone;if(controller10.isInputLocked()){0.;}else if(controller10.parent.isHeld(neg)){-1.*n9;}else if(controller10.parent.isHeld(pos)){1.*n9;}else if(controller10.parent.gc==null){0.;}else{var total=0.;for(stick in movementSticks7){var gp=controller10.parent.gc;     var requested:Float=zone==null?-1.:({var amount:Float=cast(zone,Float);amount<0.?0.:(amount>1.?1.:amount);});     var result:Float;     if(gp.device!=null){         var idx=GamePad.MAPPING[stick];         var value:Float=idx > -1 && idx < gp.device.values.length ? gp.device.values[idx]:0.;         var dead:Float=requested<0.?gp.deadZone:requested;         result=value > -dead && value < dead?0.:value;     }else result=0.;     total+=result;}total*n9;}});
                    flag10 = value7 >= 0.0;
                } else {
                    flag10 = false;
                }
                if (flag10 && (!Main.ME.options.holdToJump || !this.isHoldJumpLock)) {
                    this.cd._setF(-1499463680,99999.*this.cd.baseFps,false);
                    this.dy= -(0.8:Float);
                    this.fallStartY = (this.cy + this.yr) * 24.0;
                    var audioRecv = this._level.lAudio;
                    var loader: hxd.res.Loader = hxd.Res.get_loader();
                    audioRecv.playEvent((cast loader.loadCache("sfx/hero/jump.wav", hxd.res.Sound) : hxd.res.Sound), 0.5, null, null);
                    this._level.fx.homunculusJump(this, this.color);
                }
            }
            var flag11: Bool;
            flag11 =this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && ({ var slopeMap: LevelMap = (this._level == null ? null : this._level.map); var slopeX: Int = this.cx; var slopeY: Int = this.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
            if (flag11 && this.cd.fastCheck.exists(-1499463680)) {
                var cd10: tool.Cooldown = this.cd;
                cd10._unsetK(-1499463680);
            }
            var flag12: Bool;
            flag12 =this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && ({ var slopeMap: LevelMap = (this._level == null ? null : this._level.map); var slopeX: Int = this.cx; var slopeY: Int = this.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
            var flag13: Bool;
            if (!flag12 && !this.cd.fastCheck.exists(538968064) && !this.cd.fastCheck.exists(-1497366528)) {
                var controller11: tool.Controller.ControllerAccess = this.controller;
                var n10: Int = (Main.ME.options.invertPlayerMovements ? -1 : 1);
                var movementSticks8: Array<Int> = controller11.getMovementSticks(true);
                var value8: Float = ({var neg=12;var pos=10;var zone=controller11.leftDeadZone;if(controller11.isInputLocked()){0.;}else if(controller11.parent.isHeld(neg)){-1.*n10;}else if(controller11.parent.isHeld(pos)){1.*n10;}else if(controller11.parent.gc==null){0.;}else{var total=0.;for(stick in movementSticks8){var gp=controller11.parent.gc;     var requested:Float=zone==null?-1.:({var amount:Float=cast(zone,Float);amount<0.?0.:(amount>1.?1.:amount);});     var result:Float;     if(gp.device!=null){         var idx=GamePad.MAPPING[stick];         var value:Float=idx > -1 && idx < gp.device.values.length ? gp.device.values[idx]:0.;         var dead:Float=requested<0.?gp.deadZone:requested;         result=value > -dead && value < dead?0.:value;     }else result=0.;     total+=result;}total*n10;}});
                flag13 = value8 < 0.0;
            } else {
                flag13 = false;
            }
            var isPressed2: Bool;
            if (flag13) {
                var controller12: tool.Controller.ControllerAccess = this.controller;
                isPressed2 = controller12.isPressed(0);
            } else {
                isPressed2 = false;
            }
            if (isPressed2) {
                this.cd._setF(-1497366528,99999.*this.cd.baseFps,false);
                super.bump(0.0, 0.8, null);
                var viewport3: Viewport = this._level.viewport;
                var cd12: Cooldown = viewport3.cd;
                cd12._setCd(226492416,0.5*viewport3.cd.baseFps,false,null);
            }
            var flag14: Bool;
            flag14 =this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && ({ var slopeMap: LevelMap = (this._level == null ? null : this._level.map); var slopeX: Int = this.cx; var slopeY: Int = this.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
            if (flag14 && this.cd.fastCheck.exists(-1497366528)) {
                var cd13: tool.Cooldown = this.cd;
                cd13._unsetK(-1497366528);
            }
            var flag15: Bool;
            if (!this.cd.fastCheck.exists(1166016512)) {
                var levelMap4: LevelMap = (this._level == null ? null : this._level.map);
                var cx11: Int = this.cx;
                var cy2: Int = this.cy;
                flag15 = !(levelMap4.hasColl(cx11, cy2));
            } else {
                flag15 = false;
            }
            var isPressed3: Bool;
            if (flag15 && this.item != null) {
                var controller13: tool.Controller.ControllerAccess = this.controller;
                var isPressed4: Bool = controller13.isPressed(16);
                if (!isPressed4) {
                    var controller14: tool.Controller.ControllerAccess = this.controller;
                    isPressed3 = controller14.isPressed(1);
                } else {
                    isPressed3 = true;
                }
            } else {
                isPressed3 = false;
            }
            if (isPressed3) {
                this.releaseItem(false);
            }
            var flag16: Bool;
            if (!this.cd.fastCheck.exists(736100352) && !this.wallClimbing) {
                var levelMap5: LevelMap = (this._level == null ? null : this._level.map);
                var cx12: Int = this.cx;
                var cy3: Int = this.cy;
                flag16 = !(levelMap5.hasColl(cx12, cy3));
            } else {
                flag16 = false;
            }
            var flag17: Bool;
            if (flag16) {
                var flag18: Bool;
                flag18 =this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && ({ var slopeMap: LevelMap = (this._level == null ? null : this._level.map); var slopeX: Int = this.cx; var slopeY: Int = this.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
                if (flag18) {
                    var controller15: tool.Controller.ControllerAccess = this.controller;
                    var n11: Int = (Main.ME.options.invertPlayerMovements ? -1 : 1);
                    var movementSticks9: Array<Int> = controller15.getMovementSticks(true);
                    var value9=({var neg=12;var pos=10;var zone=controller15.leftDeadZone;if(controller15.isInputLocked()){0.;}else if(controller15.parent.isHeld(neg)){-1.*n11;}else if(controller15.parent.isHeld(pos)){1.*n11;}else if(controller15.parent.gc==null){0.;}else{var total=0.;for(stick in movementSticks9){var gp=controller15.parent.gc;     var requested:Float=zone==null?-1.:({var amount:Float=cast(zone,Float);amount<0.?0.:(amount>1.?1.:amount);});     var result:Float;     if(gp.device!=null){         var idx=GamePad.MAPPING[stick];         var value:Float=idx > -1 && idx < gp.device.values.length ? gp.device.values[idx]:0.;         var dead:Float=requested<0.?gp.deadZone:requested;         result=value > -dead && value < dead?0.:value;     }else result=0.;     total+=result;}total*n11;}});
                    flag17 = value9 > 0.0;
                } else {
                    flag17 = true;
                }
            } else {
                flag17 = false;
            }
            if (flag17) {
                var controller16: tool.Controller.ControllerAccess = this.controller;
                var n12: Int = (Main.ME.options.invertPlayerMovements ? -1 : 1);
                var movementSticks10: Array<Int> = controller16.getMovementSticks(null);
                var value10=({var neg=11;var pos=13;var zone=controller16.leftDeadZone;if(controller16.isInputLocked()){0.;}else if(controller16.parent.isHeld(neg)){-1.*n12;}else if(controller16.parent.isHeld(pos)){1.*n12;}else if(controller16.parent.gc==null){0.;}else{var total=0.;for(stick in movementSticks10){var gp=controller16.parent.gc;     var requested:Float=zone==null?-1.:({var amount:Float=cast(zone,Float);amount<0.?0.:(amount>1.?1.:amount);});     var result:Float;     if(gp.device!=null){         var idx=GamePad.MAPPING[stick];         var value:Float=idx > -1 && idx < gp.device.values.length ? gp.device.values[idx]:0.;         var dead:Float=requested<0.?gp.deadZone:requested;         result=value > -dead && value < dead?0.:value;     }else result=0.;     total+=result;}total*n12;}});
                var hasColl2: Bool;
                if (value10 < 0.0) {
                    var levelMap6: LevelMap = (this._level == null ? null : this._level.map);
                    var n13: Int = this.cx + this.dir;
                    var cy4: Int = this.cy;
                    hasColl2 = levelMap6.hasColl(n13, cy4);
                } else {
                    hasColl2 = false;
                }
                var flag19: Bool;
                if (hasColl2) {
                    var levelMap7: LevelMap = (this._level == null ? null : this._level.map);
                    var n14: Int = this.cx + this.dir;
                    var cy5: Int = this.cy;
                    flag19 = !(n14 >= 0 && n14 < levelMap7.wid && cy5 >= 0 && cy5 < levelMap7.hei && levelMap7.collisions[n14 + cy5 * levelMap7.wid] & 64 != 0);
                } else {
                    flag19 = false;
                }
                if (flag19 && this.xr <= 0.5) {
                    this.startClimbing();
                    var flag20: Bool;
                    flag20 =this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && ({ var slopeMap: LevelMap = (this._level == null ? null : this._level.map); var slopeX: Int = this.cx; var slopeY: Int = this.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
                    if (flag20) {
                        this.dy = -0.2;
                    }
                } else {
                    var controller17: tool.Controller.ControllerAccess = this.controller;
                    var n15: Int = (Main.ME.options.invertPlayerMovements ? -1 : 1);
                    var movementSticks11: Array<Int> = controller17.getMovementSticks(null);
                    var value11 = ({var neg=11;var pos=13;var zone=controller17.leftDeadZone;if(controller17.isInputLocked()){0.;}else if(controller17.parent.isHeld(neg)){-1.*n15;}else if(controller17.parent.isHeld(pos)){1.*n15;}else if(controller17.parent.gc==null){0.;}else{var total=0.;for(stick in movementSticks11){var gp=controller17.parent.gc;     var requested:Float=zone==null?-1.:({var amount:Float=cast(zone,Float);amount<0.?0.:(amount>1.?1.:amount);});     var result:Float;     if(gp.device!=null){         var idx=GamePad.MAPPING[stick];         var value:Float=idx > -1 && idx < gp.device.values.length ? gp.device.values[idx]:0.;         var dead:Float=requested<0.?gp.deadZone:requested;         result=value > -dead && value < dead?0.:value;     }else result=0.;     total+=result;}total*n15;}});
                    var hasColl3: Bool;
                    if (value11 > 0.0) {
                        var levelMap8: LevelMap = (this._level == null ? null : this._level.map);
                        var n16: Int = this.cx + this.dir;
                        var cy6: Int = this.cy;
                        hasColl3 = levelMap8.hasColl(n16, cy6);
                    } else {
                        hasColl3 = false;
                    }
                    var flag21: Bool;
                    if (hasColl3) {
                        var levelMap9: LevelMap = (this._level == null ? null : this._level.map);
                        var n17: Int = this.cx + this.dir;
                        var cy7: Int = this.cy;
                        flag21 = !(n17 >= 0 && n17 < levelMap9.wid && cy7 >= 0 && cy7 < levelMap9.hei && levelMap9.collisions[n17 + cy7 * levelMap9.wid] & 64 != 0);
                    } else {
                        flag21 = false;
                    }
                    if (flag21 && this.xr >= 0.5) {
                        this.startClimbing();
                        var flag22: Bool;
                        flag22 =this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && ({ var slopeMap: LevelMap = (this._level == null ? null : this._level.map); var slopeX: Int = this.cx; var slopeY: Int = this.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
                        if (flag22) {
                            this.dy = -0.2;
                        }
                    }
                }
            }
            var flag23: Bool;
            if (!this.cd.fastCheck.exists(736100352) && !this.wallClimbing) {
                var controller18: tool.Controller.ControllerAccess = this.controller;
                var n18: Int = (Main.ME.options.invertPlayerMovements ? -1 : 1);
                var movementSticks12: Array<Int> = controller18.getMovementSticks(true);
                var value12=({var neg=12;var pos=10;var zone=controller18.leftDeadZone;if(controller18.isInputLocked()){0.;}else if(controller18.parent.isHeld(neg)){-1.*n18;}else if(controller18.parent.isHeld(pos)){1.*n18;}else if(controller18.parent.gc==null){0.;}else{var total=0.;for(stick in movementSticks12){var gp=controller18.parent.gc;     var requested:Float=zone==null?-1.:({var amount:Float=cast(zone,Float);amount<0.?0.:(amount>1.?1.:amount);});     var result:Float;     if(gp.device!=null){         var idx=GamePad.MAPPING[stick];         var value:Float=idx > -1 && idx < gp.device.values.length ? gp.device.values[idx]:0.;         var dead:Float=requested<0.?gp.deadZone:requested;         result=value > -dead && value < dead?0.:value;     }else result=0.;     total+=result;}total*n18;}});
                flag23 = value12 != 0.0;
            } else {
                flag23 = false;
            }
            if (flag23) {
                var levelMap10: LevelMap = (this._level == null ? null : this._level.map);                var spotK: Int = 0;
                var n19: Int = this.cx + -1 + this.cy * levelMap10.wid;
                var flag24: Bool;
                if (n19 >= levelMap10.fastSpots.length) {
                    flag24 = false;
                } else {
                    var fastSpot: SpotFlags = levelMap10.fastSpots[n19];
                    if (fastSpot != null && (spotK > 31 ? fastSpot.high : fastSpot.low) & 1 << spotK != 0) { flag24 = true; } else { flag24 = false; }
                }
                if (flag24) {
                    this.cx += -1;
                    this.startClimbing();
                }
                var levelMap11: LevelMap = (this._level == null ? null : this._level.map);                var spotK2: Int = 0;
                var n20: Int = this.cx + this.cy * levelMap11.wid;
                var flag25: Bool;
                if (n20 >= levelMap11.fastSpots.length) {
                    flag25 = false;
                } else {
                    var fastSpot2: SpotFlags = levelMap11.fastSpots[n20];
                    if (fastSpot2 != null && (spotK2 > 31 ? fastSpot2.high : fastSpot2.low) & 1 << spotK2 != 0) { flag25 = true; } else { flag25 = false; }
                }
                if (flag25) {
                    this.cx += 0;
                    this.startClimbing();
                }
                var levelMap: LevelMap = (this._level == null ? null : this._level.map);                var spotK3: Int = 0;
                var n21: Int = this.cx + 1 + this.cy * levelMap.wid;
                var flag26: Bool;
                if (n21 >= levelMap.fastSpots.length) {
                    flag26 = false;
                } else {
                    var fastSpot3: SpotFlags = levelMap.fastSpots[n21];
                    if (fastSpot3 != null && (spotK3 > 31 ? fastSpot3.high : fastSpot3.low) & 1 << spotK3 != 0) { flag26 = true; } else { flag26 = false; }
                }
                if (flag26) {
                    this.cx += 1;
                    this.startClimbing();
                }
            }
            var flag27: Bool;
            if (!this.cd.fastCheck.exists(736100352) && !this.wallClimbing) {
                var controller19: tool.Controller.ControllerAccess = this.controller;
                var n22: Int = (Main.ME.options.invertPlayerMovements ? -1 : 1);
                var movementSticks13: Array<Int> = controller19.getMovementSticks(true);
                var value13=({var neg=12;var pos=10;var zone=controller19.leftDeadZone;if(controller19.isInputLocked()){0.;}else if(controller19.parent.isHeld(neg)){-1.*n22;}else if(controller19.parent.isHeld(pos)){1.*n22;}else if(controller19.parent.gc==null){0.;}else{var total=0.;for(stick in movementSticks13){var gp=controller19.parent.gc;     var requested:Float=zone==null?-1.:({var amount:Float=cast(zone,Float);amount<0.?0.:(amount>1.?1.:amount);});     var result:Float;     if(gp.device!=null){         var idx=GamePad.MAPPING[stick];         var value:Float=idx > -1 && idx < gp.device.values.length ? gp.device.values[idx]:0.;         var dead:Float=requested<0.?gp.deadZone:requested;         result=value > -dead && value < dead?0.:value;     }else result=0.;     total+=result;}total*n22;}});
                flag27 = value13 < -0.6;
            } else {
                flag27 = false;
            }
            if (flag27) {
                var levelMap12: LevelMap = (this._level == null ? null : this._level.map);                var spotK4: Int = 1;
                var n23: Int = this.cx + -1 + this.cy * levelMap12.wid;
                var flag28: Bool;
                if (n23 >= levelMap12.fastSpots.length) {
                    flag28 = false;
                } else {
                    var fastSpot4: SpotFlags = levelMap12.fastSpots[n23];
                    if (fastSpot4 != null && (spotK4 > 31 ? fastSpot4.high : fastSpot4.low) & 1 << spotK4 != 0) { flag28 = true; } else { flag28 = false; }
                }
                if (flag28) {
                    this.cx += -1;
                    this.cy += 2;
                    this.xr = 0.5;
                    this.yr = 0.0;
                    this.dy = 0.2;
                    this.cd._setF(255852544,0.15*this.cd.baseFps,false);
                    this.startClimbing();
                }
                var levelMap13: LevelMap = (this._level == null ? null : this._level.map);                var spotK5: Int = 1;
                var n24: Int = this.cx + this.cy * levelMap13.wid;
                var flag29: Bool;
                if (n24 >= levelMap13.fastSpots.length) {
                    flag29 = false;
                } else {
                    var fastSpot5: SpotFlags = levelMap13.fastSpots[n24];
                    if (fastSpot5 != null && (spotK5 > 31 ? fastSpot5.high : fastSpot5.low) & 1 << spotK5 != 0) { flag29 = true; } else { flag29 = false; }
                }
                if (flag29) {
                    this.cx += 0;
                    this.cy += 2;
                    this.xr = 0.5;
                    this.yr = 0.0;
                    this.dy = 0.2;
                    this.cd._setF(255852544,0.15*this.cd.baseFps,false);
                    this.startClimbing();
                }
                var levelMap14: LevelMap = (this._level == null ? null : this._level.map);                var spotK6: Int = 1;
                var n25: Int = this.cx + 1 + this.cy * levelMap14.wid;
                var flag30: Bool;
                if (n25 >= levelMap14.fastSpots.length) {
                    flag30 = false;
                } else {
                    var fastSpot6: SpotFlags = levelMap14.fastSpots[n25];
                    if (fastSpot6 != null && (spotK6 > 31 ? fastSpot6.high : fastSpot6.low) & 1 << spotK6 != 0) { flag30 = true; } else { flag30 = false; }
                }
                if (flag30) {
                    this.cx += 1;
                    this.cy += 2;
                    this.xr = 0.5;
                    this.yr = 0.0;
                    this.dy = 0.2;
                    this.cd._setF(255852544,0.15*this.cd.baseFps,false);
                    this.startClimbing();
                }
            }
            var flag31: Bool;
            if (this.wallClimbing) {
                var levelMap15: LevelMap = (this._level == null ? null : this._level.map);                var spotK7: Int = 1;
                var n26: Int = this.cx + (this.cy - 2) * levelMap15.wid;
                if (n26 >= levelMap15.fastSpots.length) {
                    flag31 = false;
                } else {
                    var fastSpot7: SpotFlags = levelMap15.fastSpots[n26];
                    if (fastSpot7 != null && (spotK7 > 31 ? fastSpot7.high : fastSpot7.low) & 1 << spotK7 != 0) { flag31 = true; } else { flag31 = false; }
                }
            } else {
                flag31 = false;
            }
            var flag32: Bool;
            if (flag31) {
                var controller20: tool.Controller.ControllerAccess = this.controller;
                var n27: Int = (Main.ME.options.invertPlayerMovements ? -1 : 1);
                var movementSticks14: Array<Int> = controller20.getMovementSticks(true);
                var value14=({var neg=12;var pos=10;var zone=controller20.leftDeadZone;if(controller20.isInputLocked()){0.;}else if(controller20.parent.isHeld(neg)){-1.*n27;}else if(controller20.parent.isHeld(pos)){1.*n27;}else if(controller20.parent.gc==null){0.;}else{var total=0.;for(stick in movementSticks14){var gp=controller20.parent.gc;     var requested:Float=zone==null?-1.:({var amount:Float=cast(zone,Float);amount<0.?0.:(amount>1.?1.:amount);});     var result:Float;     if(gp.device!=null){         var idx=GamePad.MAPPING[stick];         var value:Float=idx > -1 && idx < gp.device.values.length ? gp.device.values[idx]:0.;         var dead:Float=requested<0.?gp.deadZone:requested;         result=value > -dead && value < dead?0.:value;     }else result=0.;     total+=result;}total*n27;}});
                flag32 = value14 > 0.0;
            } else {
                flag32 = false;
            }
            if (flag32) {
                this.stopClimbing();
                this.cy -= 1;
                this.yr = 0.4;
                this.dy = -0.4;
            }
            var flag33: Bool;
            if (this.wallClimbing) {
                var levelMap16: LevelMap = (this._level == null ? null : this._level.map);                var spotK8: Int = 0;
                var n28: Int = this.cx + this.cy * levelMap16.wid;
                if (n28 >= levelMap16.fastSpots.length) {
                    flag33 = false;
                } else {
                    var fastSpot8: SpotFlags = levelMap16.fastSpots[n28];
                    if (fastSpot8 != null && (spotK8 > 31 ? fastSpot8.high : fastSpot8.low) & 1 << spotK8 != 0) { flag33 = true; } else { flag33 = false; }
                }
            } else {
                flag33 = false;
            }
            if (flag33) {
                this.xr = 0.5;
            }
            if (this.wallClimbing) {
                var levelMap17: LevelMap = (this._level == null ? null : this._level.map);
                var cx16: Int = this.cx;
                var n29: Int = this.cy - 1;
                var flag34: Bool;
                if (!(levelMap17.hasColl(cx16, n29))) {
                    var levelMap18: LevelMap = (this._level == null ? null : this._level.map);
                    var n30: Int = this.cx + this.dir;
                    var n31: Int = this.cy - 1;
                    if (!(levelMap18.hasColl(n30, n31))) {
                        var levelMap19: LevelMap = (this._level == null ? null : this._level.map);                        var spotK9: Int = 0;
                        var n32: Int = this.cx + this.cy * levelMap19.wid;
                        if (n32 >= levelMap19.fastSpots.length) {
                            flag34 = false;
                        } else {
                            var fastSpot9: SpotFlags = levelMap19.fastSpots[n32];
                            if (fastSpot9 != null && (spotK9 > 31 ? fastSpot9.high : fastSpot9.low) & 1 << spotK9 != 0) { flag34 = true; } else { flag34 = false; }
                        }
                    } else {
                        flag34 = true;
                    }
                } else {
                    flag34 = false;
                }
                if (flag34) {
                    var controller21: tool.Controller.ControllerAccess = this.controller;
                    var n33: Int = (Main.ME.options.invertPlayerMovements ? -1 : 1);
                    var movementSticks15: Array<Int> = controller21.getMovementSticks(true);
                    var value15=({var neg=12;var pos=10;var zone=controller21.leftDeadZone;if(controller21.isInputLocked()){0.;}else if(controller21.parent.isHeld(neg)){-1.*n33;}else if(controller21.parent.isHeld(pos)){1.*n33;}else if(controller21.parent.gc==null){0.;}else{var total=0.;for(stick in movementSticks15){var gp=controller21.parent.gc;     var requested:Float=zone==null?-1.:({var amount:Float=cast(zone,Float);amount<0.?0.:(amount>1.?1.:amount);});     var result:Float;     if(gp.device!=null){         var idx=GamePad.MAPPING[stick];         var value:Float=idx > -1 && idx < gp.device.values.length ? gp.device.values[idx]:0.;         var dead:Float=requested<0.?gp.deadZone:requested;         result=value > -dead && value < dead?0.:value;     }else result=0.;     total+=result;}total*n33;}});
                    if (value15 > 0.0) {
                        var controller22: tool.Controller.ControllerAccess = this.controller;
                        var n34: Int = (Main.ME.options.invertPlayerMovements ? -1 : 1);
                        var movementSticks16: Array<Int> = controller22.getMovementSticks(true);
                        var value11 = ({var neg=12;var pos=10;var zone=controller22.leftDeadZone;if(controller22.isInputLocked()){0.;}else if(controller22.parent.isHeld(neg)){-1.*n34;}else if(controller22.parent.isHeld(pos)){1.*n34;}else if(controller22.parent.gc==null){0.;}else{var total=0.;for(stick in movementSticks16){var gp=controller22.parent.gc;     var requested:Float=zone==null?-1.:({var amount:Float=cast(zone,Float);amount<0.?0.:(amount>1.?1.:amount);});     var result:Float;     if(gp.device!=null){         var idx=GamePad.MAPPING[stick];         var value:Float=idx > -1 && idx < gp.device.values.length ? gp.device.values[idx]:0.;         var dead:Float=requested<0.?gp.deadZone:requested;         result=value > -dead && value < dead?0.:value;     }else result=0.;     total+=result;}total*n34;}});
                        var speed=value11;                    this.frameClimbSpeed = -(speed < 0.0 ? -speed : speed);
                    } else {
                        var flag35: Bool;
                        if (this.dir == 1) {
                            var controller23: tool.Controller.ControllerAccess = this.controller;
                            var n35: Int = (Main.ME.options.invertPlayerMovements ? -1 : 1);
                            var movementSticks17: Array<Int> = controller23.getMovementSticks(null);
                            var value11 = ({var neg=11;var pos=13;var zone=controller23.leftDeadZone;if(controller23.isInputLocked()){0.;}else if(controller23.parent.isHeld(neg)){-1.*n35;}else if(controller23.parent.isHeld(pos)){1.*n35;}else if(controller23.parent.gc==null){0.;}else{var total=0.;for(stick in movementSticks17){var gp=controller23.parent.gc;     var requested:Float=zone==null?-1.:({var amount:Float=cast(zone,Float);amount<0.?0.:(amount>1.?1.:amount);});     var result:Float;     if(gp.device!=null){         var idx=GamePad.MAPPING[stick];         var value:Float=idx > -1 && idx < gp.device.values.length ? gp.device.values[idx]:0.;         var dead:Float=requested<0.?gp.deadZone:requested;         result=value > -dead && value < dead?0.:value;     }else result=0.;     total+=result;}total*n35;}});
                            flag35 = value11 > 0.0;
                        } else {
                            flag35 = false;
                        }
                        var flag36: Bool;
                        if (!flag35) {
                            if (this.dir == -1) {
                                var controller24: tool.Controller.ControllerAccess = this.controller;
                                var n36: Int = (Main.ME.options.invertPlayerMovements ? -1 : 1);
                                var movementSticks18: Array<Int> = controller24.getMovementSticks(null);
                                var value11 = ({var neg=11;var pos=13;var zone=controller24.leftDeadZone;if(controller24.isInputLocked()){0.;}else if(controller24.parent.isHeld(neg)){-1.*n36;}else if(controller24.parent.isHeld(pos)){1.*n36;}else if(controller24.parent.gc==null){0.;}else{var total=0.;for(stick in movementSticks18){var gp=controller24.parent.gc;     var requested:Float=zone==null?-1.:({var amount:Float=cast(zone,Float);amount<0.?0.:(amount>1.?1.:amount);});     var result:Float;     if(gp.device!=null){         var idx=GamePad.MAPPING[stick];         var value:Float=idx > -1 && idx < gp.device.values.length ? gp.device.values[idx]:0.;         var dead:Float=requested<0.?gp.deadZone:requested;         result=value > -dead && value < dead?0.:value;     }else result=0.;     total+=result;}total*n36;}});
                                flag36 = value11 < 0.0;
                            } else {
                                flag36 = false;
                            }
                        } else {
                            flag36 = true;
                        }
                        if (flag36) {
                            var controller25: tool.Controller.ControllerAccess = this.controller;
                            var n37: Int = (Main.ME.options.invertPlayerMovements ? -1 : 1);
                            var movementSticks19: Array<Int> = controller25.getMovementSticks(null);
                            var value11 = ({var neg=11;var pos=13;var zone=controller25.leftDeadZone;if(controller25.isInputLocked()){0.;}else if(controller25.parent.isHeld(neg)){-1.*n37;}else if(controller25.parent.isHeld(pos)){1.*n37;}else if(controller25.parent.gc==null){0.;}else{var total=0.;for(stick in movementSticks19){var gp=controller25.parent.gc;     var requested:Float=zone==null?-1.:({var amount:Float=cast(zone,Float);amount<0.?0.:(amount>1.?1.:amount);});     var result:Float;     if(gp.device!=null){         var idx=GamePad.MAPPING[stick];         var value:Float=idx > -1 && idx < gp.device.values.length ? gp.device.values[idx]:0.;         var dead:Float=requested<0.?gp.deadZone:requested;         result=value > -dead && value < dead?0.:value;     }else result=0.;     total+=result;}total*n37;}});
                            var value16: Float = value11 * 0.33;
                            this.frameClimbSpeed = -(value16 < 0.0 ? -value16 : value16);
                        }
                    }
                }
                var controller26: tool.Controller.ControllerAccess = this.controller;
                var n38: Int = (Main.ME.options.invertPlayerMovements ? -1 : 1);
                var movementSticks20: Array<Int> = controller26.getMovementSticks(true);
                var value17=({var neg=12;var pos=10;var zone=controller26.leftDeadZone;if(controller26.isInputLocked()){0.;}else if(controller26.parent.isHeld(neg)){-1.*n38;}else if(controller26.parent.isHeld(pos)){1.*n38;}else if(controller26.parent.gc==null){0.;}else{var total=0.;for(stick in movementSticks20){var gp=controller26.parent.gc;     var requested:Float=zone==null?-1.:({var amount:Float=cast(zone,Float);amount<0.?0.:(amount>1.?1.:amount);});     var result:Float;     if(gp.device!=null){         var idx=GamePad.MAPPING[stick];         var value:Float=idx > -1 && idx < gp.device.values.length ? gp.device.values[idx]:0.;         var dead:Float=requested<0.?gp.deadZone:requested;         result=value > -dead && value < dead?0.:value;     }else result=0.;     total+=result;}total*n38;}});
                var flag37: Bool;
                if (value17 < 0.0) {
                    var levelMap20: LevelMap = (this._level == null ? null : this._level.map);
                    var n39: Int = this.cx + this.dir;
                    var n40: Int = this.cy + 1;
                    if (!(levelMap20.hasColl(n39, n40))) {
                        var levelMap21: LevelMap = (this._level == null ? null : this._level.map);                        var spotK10: Int = 0;
                        var n41: Int = this.cx + this.cy * levelMap21.wid;
                        if (n41 >= levelMap21.fastSpots.length) {
                            flag37 = false;
                        } else {
                            var fastSpot10: SpotFlags = levelMap21.fastSpots[n41];
                            if (fastSpot10 != null && (spotK10 > 31 ? fastSpot10.high : fastSpot10.low) & 1 << spotK10 != 0) { flag37 = true; } else { flag37 = false; }
                        }
                    } else {
                        flag37 = true;
                    }
                } else {
                    flag37 = false;
                }
                if (flag37) {
                    var controller27: tool.Controller.ControllerAccess = this.controller;
                    var n42: Int = (Main.ME.options.invertPlayerMovements ? -1 : 1);
                    var movementSticks21: Array<Int> = controller27.getMovementSticks(true);
                    var value11 = ({var neg=12;var pos=10;var zone=controller27.leftDeadZone;if(controller27.isInputLocked()){0.;}else if(controller27.parent.isHeld(neg)){-1.*n42;}else if(controller27.parent.isHeld(pos)){1.*n42;}else if(controller27.parent.gc==null){0.;}else{var total=0.;for(stick in movementSticks21){var gp=controller27.parent.gc;     var requested:Float=zone==null?-1.:({var amount:Float=cast(zone,Float);amount<0.?0.:(amount>1.?1.:amount);});     var result:Float;     if(gp.device!=null){         var idx=GamePad.MAPPING[stick];         var value:Float=idx > -1 && idx < gp.device.values.length ? gp.device.values[idx]:0.;         var dead:Float=requested<0.?gp.deadZone:requested;         result=value > -dead && value < dead?0.:value;     }else result=0.;     total+=result;}total*n42;}});
                    var speed=value11;                this.frameClimbSpeed = (speed < 0.0 ? -speed : speed);
                }
            }
            var flag38: Bool;
            if (this.collisionMode != CollisionMode.Ladder && this.collisionMode != CollisionMode.WallGrab) {
                flag38 =this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && ({ var slopeMap: LevelMap = (this._level == null ? null : this._level.map); var slopeX: Int = this.cx; var slopeY: Int = this.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
            } else {
                flag38 = false;
            }
            var isPressed5: Bool;
            if (flag38 && !this.cd.fastCheck.exists(1166016512) && this.focused != null) {
                var controller28: tool.Controller.ControllerAccess = this.controller;
                isPressed5 = controller28.isPressed(6);
            } else {
                isPressed5 = false;
            }
            if (isPressed5) {
                super.cancelVelocities();
                this.focused.onActivateHomunculus(this);
            }
        }
    }

    public function clearFocus(): Void {
        if (this.focused != null) {
            this.focused.onBlur();
        }
        this.focused = null;
    }

    public function updateFocus(): Void {
        var old: en.Interactive = this.focused;
        var all: Array<en.Interactive> = ([] : Array<en.Interactive>);
        var e: en.Interactive;
        var e: en.Interactive;
        for (e_it in (cast pr.Level.inlineL41(this._level.entitiesByClass, 47977) : Array<en.Interactive>)) {
            e = e_it;
            var flag: Bool;
            if (e.visible && e.canBeActivatedByHomunculus(this)) {
                var value: Float = (this.cx + this.xr) * 24.0;
                var value2: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
                var interactX: Float = e.get_interactX();
                var interactY: Float = e.get_interactY();
                flag = Math.sqrt((value - interactX) * (value - interactX) + (value2 - interactY) * (value2 - interactY)) < 48.0;
            } else {
                flag = false;
            }
            if (flag) {
                all.push(e);
            }
        }
        var dh: tool.DecisionHelper<en.Interactive> = new tool.DecisionHelper<en.Interactive>((cast all : Array<en.Interactive>));
        dh.score(function(element1) {
            var value3: Float = (this.cx + this.xr) * 24.0;
            var value4: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
            var interactX2: Float = element1.get_interactX();
            var interactY2: Float = element1.get_interactY();
            return -Math.sqrt((value3 - interactX2) * (value3 - interactX2) + (value4 - interactY2) * (value4 - interactY2)) / 24.0;
        });
        dh.score(function(element2) return element2.activationPriority);
        dh.score(function(element3) return this.cx == element3.cx && this.cy == element3.cy ? 10.0 : 0.0);
        dh.score(function(element4) return this.cx == element4.cx && this.cy == element4.cy + 1 ? 5.0 : 0.0);
        e = dh.getBest();
        if (e == null) {
            this.clearFocus();
        } else {
            if (e != null && e != old) {
                this.focused = e;
                this.focused.onFocusHomunculus(this);
            }
        }
    }

    public function detachFromHero(): en.UsableBody {
        if (!this.attachedToHero) {
            return null;
        }
        this.attachedToHero = false;
        for (e in this.ligaments) {
            e.dispose();
        }
        this.ligaments = ([] : Array<tool.HomunculusLigament>);
        var e1: en.UsableBody = en.UsableBody.createFromExistingHero(this._level.game.hero);
        var reverse: AnimManager = e1.spr.get_anim().play("rebirth", null, null).reverse();
        if (!reverse.destroyed && reverse.stack.length > 0) {
            reverse.stack[reverse.stack.length - 1].speed = 2.0;
        }
        reverse.stopOnLastFrame();
        this._level.game.hero.visible = false;
        return e1;
    }

    public override function postUpdate(): Void {
        var flag: Bool;
        if (this.victim != null) {
            var victim2: en.Mob = this.victim;
            flag = victim2.life > 0 && !victim2.destroyed;
        } else {
            flag = false;
        }
        var value3: Float;
        var value2: Float;
        var value4: Float;
        if (flag) {
            var headX: Float = this.victim.get_headX();
            var victim3: en.Mob = this.victim;
            var xx=(headX + (victim3.cx+victim3.xr)*24.0)*0.5;var headY=this.victim.get_headY();var victim4=this.victim;this.setPosPixel(xx,(headY+((victim4.cy+victim4.yr)*24.-victim4.hei*0.5))*0.5);
        }
        super.postUpdate();
        if (this.wallClimbing) {
            var spr2: HSprite = this.spr;
            spr2.posChanged = true;
            @:bypassAccessor spr2.x += 5 * this.dir;
        }
        {    var eye2: HSprite = this.eye;
            var deltax=eye2.x+(this.spr.x + this.dir * (this.dx + this.bdx != 0.0 ? 6 : 3) + Math.cos(pr.Game.ME.ftime * 0.052) * 2.0-this.eye.x)*0.6;
            eye2.posChanged = true;
            @:bypassAccessor eye2.x=deltax;}
        {    var eye3: HSprite = this.eye;
            var deltay=eye3.y+(this.spr.y - 9.0 + Math.sin(pr.Game.ME.ftime * 0.07)-this.eye.y)*0.8;
            eye3.posChanged = true;
            @:bypassAccessor eye3.y=deltay;}
        {    var eye4: HSprite = this.eye;
            var eyeX: Float = Std.int(this.eye.x);
            eye4.posChanged = true;
            @:bypassAccessor eye4.x = eyeX;}
        {    var eye5: HSprite = this.eye;
            var eyeY: Float = Std.int(this.eye.y);
            eye5.posChanged = true;
            @:bypassAccessor eye5.y = eyeY;}
        this.eye.set_visible(this.visible && this.bodyScale >= 0.75);
        var fxSb: HSpriteBatch = this.fxSb;
        fxSb.posChanged = true;
        @:bypassAccessor fxSb.x = this.eye.x;
        fxSb.posChanged = true;
        @:bypassAccessor fxSb.y = this.eye.y;
        this.fxSb.set_visible(this.visible && this.bodyScale >= 0.75);
        if (this.wallClimbing) {
            var eye6: HSprite = this.eye;
            eye6.posChanged = true;
            @:bypassAccessor eye6.x += 5 * -this.dir;
        }
        var flag2: Bool;
        if (this.visible) {
            flag2 = this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && ({ var slopeMap: LevelMap = (this._level == null ? null : this._level.map); var slopeX: Int = this.cx; var slopeY: Int = this.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
        } else {
            flag2 = false;
        }
        var value5: Float;
        var flag3: Bool;
        if (flag2 && this.dx + this.bdx != 0.0) {
            flag3=!this.cd._hasSetF(1904214016,0.05*this.cd.baseFps,false);
        } else {
            flag3 = false;
        }
        var value6: Float;
        var value7: Float;
        var value8: Float;
        var value9: Float;
        var value10: Float;
        var value11: Float;
        var value12: Float;
        var value13: Float;
        if (flag3) {
            var fx2: Fx = this._level.fx;
            var baseColor=this.color;var cr=baseColor>>16&255;var cg=baseColor>>8&255;var cb=baseColor&255;var value14=cr/255.;var value15=cg/255.;var value16=cb/255.;
            var value17: Float;
            if (value15 >= value14 && value16 >= value14) {
                value17 = value14;
            } else {
                if (value16 >= value15) {
                    value17 = value15;
                } else {
                    value17 = value16;
                }
            }
            var value8:Float;        if (value14 >= value15 && value14 >= value16) {
                value8 = value14;
            } else {
                if (value15 >= value16) {
                    value8 = value15;
                } else {
                    value8 = value16;
                }
            }
            var value18: Float = value8 - value17;
            var value9: Float = 0.0;
            var value11=0.0; var value=0.0;
            if (value18 != 0.0) {
                value11 = value18 / value8;
                var value19: Float = ((value8 - value14) / 6.0 + value18 / 2.0) / value18;
                var value20: Float = ((value8 - value15) / 6.0 + value18 / 2.0) / value18;
                var value21: Float = ((value8 - value16) / 6.0 + value18 / 2.0) / value18;
                if (value14 == value8) {
                    value9 = value21 - value20;
                } else {
                    if (value15 == value8) {
                        value9 = 0.3333333333333333 + value19 - value21;
                    } else {
                        if (value16 == value8) {
                            value9 = 0.6666666666666666 + value20 - value19;
                        }
                    }
                }
                if (value9 < 0.0) {
                    value9 += 1.0;
                }
                if (value9 > 1.0) {
                    value9 -= 1.0;
                }
            }
            value=0.4;
            var red=0; var green=0; var blue=0;
            var fr=0.0; var fg=0.0; var fb=0.0;
            if(value11==0.0) {
                var n = Math.round(value*255.);
                blue=n; green=n; red=n;
            } else {
                var d=value9*6.;
                var n=Math.floor(d);
                var p=value*(1.0-value11);
                var q=value*(1.0-value11*(d-n));
                var t=value*(1.0-value11*(1.0-(d-n)));
                if(n==0||n==6){fr=value;fg=t;fb=p;}
                else if(n==1){fr=q;fg=value;fb=p;}
                else if(n==2){fr=p;fg=value;fb=t;}
                else if(n==3){fr=p;fg=q;fb=value;}
                else if(n==4){fr=t;fg=p;fb=value;}
                else {fr=value;fg=p;fb=q;}
                red=Math.round(fr*255.);
                green=Math.round(fg*255.);
                blue=Math.round(fb*255.);
            }
            fx2.homunculusWalk(this,red<<16|green<<8|blue);
        }
        var flag4: Bool;
        if (this.hasMoveSounds) {
            flag4 = this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && ({ var slopeMap: LevelMap = (this._level == null ? null : this._level.map); var slopeX: Int = this.cx; var slopeY: Int = this.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
        } else {
            flag4 = false;
        }
        var flag5: Bool;
        if (flag4) {
            var value22: Float = this.dx + this.bdx;
            flag5 = (value22 < 0.0 ? -value22 : value22) >= 0.05;
        } else {
            flag5 = false;
        }
        var flag7: Bool;
        if (flag5) {
            flag7=!this.cd._hasSetF(1906311168,0.5*this.cd.baseFps,false);
        } else {
            flag7 = false;
        }
        var value23: Float;
        if (flag7) {
            var fx3: Fx = this._level.fx;
            var baseColor=this.color;var cr=baseColor>>16&255;var cg=baseColor>>8&255;var cb=baseColor&255;var value14=cr/255.;var value15=cg/255.;var value16=cb/255.;
            var value17: Float;
            if (value15 >= value14 && value16 >= value14) {
                value17 = value14;
            } else {
                if (value16 >= value15) {
                    value17 = value15;
                } else {
                    value17 = value16;
                }
            }
            var value8:Float;        if (value14 >= value15 && value14 >= value16) {
                value8 = value14;
            } else {
                if (value15 >= value16) {
                    value8 = value15;
                } else {
                    value8 = value16;
                }
            }
            var value18: Float = value8 - value17;
            var value9: Float = 0.0;
            var value11=0.0; var value=0.0;
            if (value18 != 0.0) {
                value11 = value18 / value8;
                var value19: Float = ((value8 - value14) / 6.0 + value18 / 2.0) / value18;
                var value20: Float = ((value8 - value15) / 6.0 + value18 / 2.0) / value18;
                var value21: Float = ((value8 - value16) / 6.0 + value18 / 2.0) / value18;
                if (value14 == value8) {
                    value9 = value21 - value20;
                } else {
                    if (value15 == value8) {
                        value9 = 0.3333333333333333 + value19 - value21;
                    } else {
                        if (value16 == value8) {
                            value9 = 0.6666666666666666 + value20 - value19;
                        }
                    }
                }
                if (value9 < 0.0) {
                    value9 += 1.0;
                }
                if (value9 > 1.0) {
                    value9 -= 1.0;
                }
            }
            value=0.4;
            var red=0; var green=0; var blue=0;
            var fr=0.0; var fg=0.0; var fb=0.0;
            if(value11==0.0) {
                var n = Math.round(value*255.);
                blue=n; green=n; red=n;
            } else {
                var d=value9*6.;
                var n=Math.floor(d);
                var p=value*(1.0-value11);
                var q=value*(1.0-value11*(d-n));
                var t=value*(1.0-value11*(1.0-(d-n)));
                if(n==0||n==6){fr=value;fg=t;fb=p;}
                else if(n==1){fr=q;fg=value;fb=p;}
                else if(n==2){fr=p;fg=value;fb=t;}
                else if(n==3){fr=p;fg=q;fb=value;}
                else if(n==4){fr=t;fg=p;fb=value;}
                else {fr=value;fg=p;fb=q;}
                red=Math.round(fr*255.);
                green=Math.round(fg*255.);
                blue=Math.round(fb*255.);
            }
            fx3.homunculusWalk(this,red<<16|green<<8|blue);
            var lAudio: LevelAudio = this._level.lAudio;
            var introSlimeMove: hxd.res.Sound = (this.moveSoundToggle ? (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/enm/intro_slime_move1.wav", hxd.res.Sound); }) : hxd.res.Sound) : (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/enm/intro_slime_move2.wav", hxd.res.Sound); }) : hxd.res.Sound));
            lAudio.playEvent(introSlimeMove, 0.5, null, null);
            var moveSoundToggle: Bool = this.moveSoundToggle;
            this.moveSoundToggle = !moveSoundToggle;
        }
        if (this.visible && !this.forCinematic && !this.cd._hasSetF(377487360, 0.03*this.cd.baseFps, false)) {
            this._level.fx.tailLine(this, 16208154, 0.5, 1.0, 0.6);
            var value24: Float = this.dx + this.bdx;
            var flag8:Bool; if(!((value24<0.?-value24:value24)>=0.07)){var v=this.dy+this.bdy;flag8=(v<0.?-v:v)>=0.07;}else flag8=true;if(flag8){this._level.fx.tailHomunculus(this,this.color,this.wallClimbing?(this.dir*5:Float):cast 0,cast 0);
            }
        }
        var flag9: Bool;
        if (this.visible && this.hasMoveSounds) {
            flag9 = this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && ({ var slopeMap: LevelMap = (this._level == null ? null : this._level.map); var slopeX: Int = this.cx; var slopeY: Int = this.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
        } else {
            flag9 = false;
        }
        var flag10: Bool;
        if (flag9) {
            var value25: Float = this.dx + this.bdx;
            flag10 = (value25 < 0.0 ? -value25 : value25) >= 0.05;
        } else {
            flag10 = false;
        }
        if (flag10 && !this.cd.fastCheck.exists(1908408320)) {
            this.cd._setF(1908408320, 99999.0*this.cd.baseFps, false);
            var audioRecv = this._level.lAudio;
            var loader: hxd.res.Loader = hxd.Res.get_loader();
            var e11: Event = audioRecv.playEvent((cast loader.loadCache("sfx/enm/intro_slime_move_loop.wav", hxd.res.Sound) : hxd.res.Sound), 0.7, null, null);
            e11.holdWhile(function(): Bool {
                var headY: LevelMap;
                var flag2: Int;
                var value2: LevelMap;
                var value23: LevelMap;
                var lAudio: Int;
                var flag6: Bool;
                if (this.life > 0 && !this.destroyed) {
                    var value26: LevelMap;
                    var value26: Float = this.dx + this.bdx;
                    flag6 = (value26 < 0.0 ? -value26 : value26) >= 0.05;
                } else {
                    flag6 = false;
                }
                if(flag6)return this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && ({ var slopeMap: LevelMap = (this._level == null ? null : this._level.map); var slopeX: Int = this.cx; var slopeY: Int = this.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));return false;
            }, true, (null : Null<(hxd.snd.Channel) -> Void>));
        }
        var flag11: Bool;
        if (this.cd.fastCheck.exists(1908408320)) {
            var value27: Float = this.dx + this.bdx;
            flag11 = (value27 < 0.0 ? -value27 : value27) < 0.05;
        } else {
            flag11 = false;
        }
        if (flag11) {
            var cd6: tool.Cooldown = this.cd;
            cd6._unsetK(1908408320);
        }
        if (this.wallClimbing) {
            @:bypassAccessor this.rotation+=(this.dy+this.bdy)*(this.forCinematic?(this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && ({ var slopeMap: LevelMap = (this._level == null ? null : this._level.map); var slopeX: Int = this.cx; var slopeY: Int = this.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }))?0.75+0.25*Math.cos(this.moveCos*0.4):1.):(this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && ({ var slopeMap: LevelMap = (this._level == null ? null : this._level.map); var slopeX: Int = this.cx; var slopeY: Int = this.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }))?0.9+0.1*Math.cos(this.moveCos*0.4):1.))*super.get_tmod();
        } else {
            @:bypassAccessor this.rotation+=((this.dx+this.bdx)*(this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && ({ var slopeMap: LevelMap = (this._level == null ? null : this._level.map); var slopeX: Int = this.cx; var slopeY: Int = this.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }))?1.:0.5)+(this.dy+this.bdy)*0.4)*(this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && ({ var slopeMap: LevelMap = (this._level == null ? null : this._level.map); var slopeX: Int = this.cx; var slopeY: Int = this.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }))?1.:0.5)*(this.forCinematic?(this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && ({ var slopeMap: LevelMap = (this._level == null ? null : this._level.map); var slopeX: Int = this.cx; var slopeY: Int = this.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }))?0.75+0.25*Math.cos(this.moveCos*0.4):1.):(this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && ({ var slopeMap: LevelMap = (this._level == null ? null : this._level.map); var slopeX: Int = this.cx; var slopeY: Int = this.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }))?0.9+0.1*Math.cos(this.moveCos*0.4):1.))*super.get_tmod();
        }
        var pcx=0;var pcy=0;    for (i in 0...this.parts.length) {
            var a=this.rotation+6.28*i/this.parts.length;var flag12:Bool;if(this.collisionMode!=CollisionMode.None){var ground=this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && ({ var slopeMap: LevelMap = (this._level == null ? null : this._level.map); var slopeX: Int = this.cx; var slopeY: Int = this.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));flag12=!ground;}else flag12=false;var fallStretch=flag12&&this.bodyScale>=0.9;
            var e1: HSprite = this.parts[i];
            e1.set_visible(this.visible);
            var spr4: HSprite = this.spr;
            var sprX: Float = spr4.x;
            var value28: Float = Math.cos(a);
            var value29: Float = value28 * (!fallStretch ? 5 : 3);
            var bodyScale2: Float = this.bodyScale;
            var tx: Float = sprX + value29 * bodyScale2;
            var spr5: HSprite = this.spr;
            var sprY: Float = spr5.y;
            var value30: Float = Math.sin(a);
            var value31: Float = value30 * (!fallStretch ? 8 : 12);
            var bodyScale3: Float = this.bodyScale;
            var ty: Float = sprY + value31 * bodyScale3;
            pcx=Std.int(tx/24.);
            pcy=Std.int(ty/24.);
            {
                var map=this._level==null?null:this._level.map;
                var check:Bool;
                if(map.hasColl(pcx,pcy)){
                    var lm=this._level==null?null:this._level.map;
                    var flagged=pcx>=0&&pcx<lm.wid&&pcy>=0&&pcy<lm.hei&&lm.collisions[pcx+pcy*lm.wid]&64!=0;
                    check=!flagged;
                }else check=false;
                var pass:Bool;
                if(check){
                    var lm=this._level==null?null:this._level.map;
                    var down=if(pcx>=0&&pcx<lm.wid&&pcy>=0&&pcy<lm.hei){
                        if(lm.collisions[pcx+pcy*lm.wid]&8!=0){
                            var by=pcy+1;if(lm.hasColl(pcx,by)){
                                var ay=pcy-1;pcx>=0&&pcx<lm.wid&&ay>=0&&ay<lm.hei&&lm.collisions[pcx+ay*lm.wid]&512!=0;
                            }else true;
                        }else false;
                    }else false;
                    pass=!down;
                }else pass=false;
                if(pass)ty=Std.int(ty/24.)*24;}
            e1.posChanged = true;
            var e1X: Float = e1.x;
            var e1X2: Float = e1.x;
            var value32: Float = tx - e1X;
            @:bypassAccessor e1.x = e1X + value32 * 0.75;
            e1.posChanged = true;
            var e1Y: Float = e1.y;
            var e1Y2: Float = e1.y;
            var value33: Float = ty - e1Y;
            @:bypassAccessor e1.y = e1Y + value33 * 0.75;
            var bodyScale4: Float = this.bodyScale;
            var scaleFactor=bodyScale4 * (1.0 + 0.3 * Math.cos(pr.Game.ME.ftime * 0.031 + i * 0.9));
            e1.posChanged = true;
            @:bypassAccessor e1.scaleX=scaleFactor;
            var bodyScale5: Float = this.bodyScale;
            var sc=1.0+0.3*Math.sin(pr.Game.ME.ftime * 0.042 + i * 1.2);
            e1.posChanged = true;
            @:bypassAccessor e1.scaleY=bodyScale5*(sc+(!fallStretch?0.:0.2));
            var e2: HSprite = this.backParts[i];
            e2.set_visible(this.visible);
            var spr3: HSprite = this.spr;
            var sprX2: Float = spr3.x;
            var dir: Int = this.dir;
            var value34: Float = sprX2 + -dir;
            var value35: Float = Math.cos(a);
            var value36: Float = value35 * (!fallStretch ? 6 : 4);
            var bodyScale6: Float = this.bodyScale;
            var tx1: Float = value34 + value36 * bodyScale6;
            var spr6: HSprite = this.spr;
            var sprY2: Float = spr6.y;
            var value37: Float = Math.sin(a);
            var value38: Float = value37 * (!fallStretch ? 9 : 13);
            var bodyScale7: Float = this.bodyScale;
            var ty1: Float = sprY2 + value38 * bodyScale7;
            pcx = Std.int(tx1 / 24.0);
            pcy = Std.int(ty1 / 24.0);
            {
                var map=this._level==null?null:this._level.map;
                var check:Bool;
                if(map.hasColl(pcx,pcy)){
                    var lm=this._level==null?null:this._level.map;
                    var flagged=pcx>=0&&pcx<lm.wid&&pcy>=0&&pcy<lm.hei&&lm.collisions[pcx+pcy*lm.wid]&64!=0;
                    check=!flagged;
                }else check=false;
                var pass:Bool;
                if(check){
                    var lm=this._level==null?null:this._level.map;
                    var down=if(pcx>=0&&pcx<lm.wid&&pcy>=0&&pcy<lm.hei){
                        if(lm.collisions[pcx+pcy*lm.wid]&8!=0){
                            var by=pcy+1;if(lm.hasColl(pcx,by)){
                                var ay=pcy-1;pcx>=0&&pcx<lm.wid&&ay>=0&&ay<lm.hei&&lm.collisions[pcx+ay*lm.wid]&512!=0;
                            }else true;
                        }else false;
                    }else false;
                    pass=!down;
                }else pass=false;
                if(pass)ty1=Std.int(ty1/24.)*24;}
            e2.posChanged = true;
            var e2X: Float = e2.x;
            var e2X2: Float = e2.x;
            var value39: Float = tx1 - e2X;
            @:bypassAccessor e2.x = e2X + value39 * 0.75;
            e2.posChanged = true;
            var e2Y: Float = e2.y;
            var e2Y2: Float = e2.y;
            var value40: Float = ty1 - e2Y;
            @:bypassAccessor e2.y = e2Y + value40 * 0.75;
            var bodyScale8: Float = this.bodyScale;
            var scaleFactor=bodyScale8 * (1.0 + 0.3 * Math.cos(pr.Game.ME.ftime * 0.031 + i * 1.7));
            e2.posChanged = true;
            @:bypassAccessor e2.scaleX=scaleFactor;
            var bodyScale9: Float = this.bodyScale;
            var sc=1.0+0.3*Math.sin(pr.Game.ME.ftime * 0.042 + i * 0.7);
            e2.posChanged = true;
            @:bypassAccessor e2.scaleY=bodyScale9*(sc+(!fallStretch?0.:0.2));
        }
        if (this.eye.visible && !this.cd._hasSetF(1910505472, 0.02*this.cd.baseFps, false)) {
            var p: HParticle = this.pool.alloc(this.fxSb, this._level.fx.makeFxTile(Assets.fx.getTile("fxDotWhite"), null), Math.random() * 2.0 * (Std.random(2) * 2 - 1), Math.random() * 1.6 * (Std.random(2) * 2 - 1) + 3.0, (null : { var __alloc: Int; }), null);
            var rtChannelWeight1374: Float = 1.0;
            var value41: Float = (((16777215 : UInt) >>> 16) : UInt);
            var value42: Float = value41 + ((((13049661 : UInt) >>> 16) : UInt) - value41) * rtChannelWeight1374;
            p.r = Std.int((value42 > 0.0 ? value42 + 0.5 : (value42 < 0.0 ? value42 - 0.5 : 0.0))) / 255.0;
            var value43: Float = (((16777215 : UInt) >>> 8 & 255) : UInt);
            var value44: Float = value43 + ((((13049661 : UInt) >>> 8 & 255) : UInt) - value43) * rtChannelWeight1374;
            p.g = Std.int((value44 > 0.0 ? value44 + 0.5 : (value44 < 0.0 ? value44 - 0.5 : 0.0))) / 255.0;
            var value45: Float = (((16777215 : UInt) & 255) : UInt);
            var value46: Float = value45 + ((((13049661 : UInt) & 255) : UInt) - value45) * rtChannelWeight1374;
            p.b = Std.int((value46 > 0.0 ? value46 + 0.5 : (value46 < 0.0 ? value46 - 0.5 : 0.0))) / 255.0;
            p.setFadeS(0.2 + Math.random() * 0.2, 0.1, 0.5);
            @:bypassAccessor p.scaleX=@:bypassAccessor p.scaleY=1.0+Math.random();
            p.gy = -(0.02 + Math.random() * 0.06999999999999999);
            p.dr = Math.random() * 0.1 * (Std.random(2) * 2 - 1);
            p.frictX = p.frictY = 0.9;
            @:bypassAccessor p.rotation = Math.random() * 6.28;
            p.scaleMul = 0.97;
            p.set_lifeS(0.2 + Math.random() * 0.3);
            p = this.pool.alloc(this.fxSb, this._level.fx.makeFxTile(Assets.fx.getTile("fxDotWhite"), null), Math.random() * 2.0 * (Std.random(2) * 2 - 1), Math.random() * 1.6 * (Std.random(2) * 2 - 1) + 3.0, (null : { var __alloc: Int; }), null);
            var rtChannelWeight1393: Float = 1.0;
            var value47: Float = (((16777215 : UInt) >>> 16) : UInt);
            var value48: Float = value47 + ((((13049661 : UInt) >>> 16) : UInt) - value47) * rtChannelWeight1393;
            p.r = Std.int((value48 > 0.0 ? value48 + 0.5 : (value48 < 0.0 ? value48 - 0.5 : 0.0))) / 255.0;
            var value49: Float = (((16777215 : UInt) >>> 8 & 255) : UInt);
            var value50: Float = value49 + ((((13049661 : UInt) >>> 8 & 255) : UInt) - value49) * rtChannelWeight1393;
            p.g = Std.int((value50 > 0.0 ? value50 + 0.5 : (value50 < 0.0 ? value50 - 0.5 : 0.0))) / 255.0;
            var value51: Float = (((16777215 : UInt) & 255) : UInt);
            var value52: Float = value51 + ((((13049661 : UInt) & 255) : UInt) - value51) * rtChannelWeight1393;
            p.b = Std.int((value52 > 0.0 ? value52 + 0.5 : (value52 < 0.0 ? value52 - 0.5 : 0.0))) / 255.0;
            p.setFadeS(0.2 + Math.random() * 0.2, 0.1, 0.5);
            @:bypassAccessor p.scaleX=@:bypassAccessor p.scaleY=1.0+Math.random();
            p.gy = -(0.02 + Math.random() * 0.06999999999999999);
            p.dr = Math.random() * 0.1 * (Std.random(2) * 2 - 1);
            p.frictX = p.frictY = 0.9;
            @:bypassAccessor p.rotation = Math.random() * 6.28;
            p.scaleMul = 0.97;
            p.set_lifeS(0.2 + Math.random() * 0.3);
        }
        this.pool.update(super.get_tmod() * 0.5, null);
        var gameHero: en.Hero = this._level.game.hero;
        if (gameHero.life <= 0 || gameHero.destroyed) {
            return;
        }
        if (this.attachedToHero) {
            var i1: Int = 0;
            for (e in this.ligaments) {
                var value53=this.spr!=null?this.spr.x:(this.cx+this.xr)*24.;var value54=this.spr!=null?this.spr.y:(this.cy+this.yr)*24.;
                var hei: Float = this.hei;
                var value55: Float = value54 - hei * 0.5;
                var level2: pr.Level = this._level;
                var game2: pr.Game = level2.game;
                var hero2: en.Hero = game2.hero;
                var headX2: Float = hero2.get_headX();
                var level3: pr.Level = this._level;
                var game3: pr.Game = level3.game;
                var hero3: en.Hero = game3.hero;
                var headY2: Float = hero3.get_headY();
                var cd8: tool.Cooldown = this.cd;
                var exists: Bool = cd8.fastCheck.exists(1166016512);
                var value56: Float;
                if (exists) {
                    value56 = 1.0;
                } else {
                    var level4: pr.Level = this._level;
                    var gameHero2: en.Hero = level4.game.hero;
                    var value57: Float;
                    if (gameHero2 == null) {
                        value57 = 99999.0;
                    } else {
                        var value58: Float;
                        if (gameHero2 == null) {
                            value58 = 99999.0;
                        } else {
                            var ratio=0.020833333333333332;var dx=(this.cx+this.xr)-(gameHero2.cx+gameHero2.xr);var dy=this.cy+this.yr-ratio*this.hei-(gameHero2.cy+gameHero2.yr-ratio*gameHero2.hei);value58=dx*dx+dy*dy;
                        }
                        value57 = Math.sqrt(value58);
                    }
                    var value59: Float = value57 / (cast 18);
                    value56 = (value59 < 0.0 ? 0.0 : (value59 > 1.0 ? 1.0 : value59));
                }
                e.render(value53, value55, headX2, headY2, value56);
                var visible: Bool = this.visible;
                e.visible = visible;
                for (part in (cast e.parts : Array<HSpriteBE>)) {
                    part.visible = visible;
                }
                i1++;
            }
        }
    }

    public function tryToGrabItem(e: Entity): Bool {
        if (e == this.ignoredItem) {
            var value: Float;
            if (e == null) {
                value = 99999.0;
            } else {
                var value2: Float;
                if (e == null) {
                    value2 = 99999.0;
                } else {
                    var roundtripScale:Float = 0.020833333333333332;
                    var value3: Float;
                    value3 = this.cx + this.xr - (e.cx + e.xr);
                    var value4: Float;
                    value4 = this.cy + this.yr - roundtripScale * this.hei - (e.cy + e.yr - roundtripScale * e.hei);
                    value2 = value3 * value3 + value4 * value4;
                }
                value = Math.sqrt(value2);
            }
            if (value >= 3.0) {
                this.ignoredItem = null;
            } else {
                return false;
            }
        }
        var flag: Bool;
        if (Std.is(e, en.inter.ItemDrop) && (cast e : en.inter.ItemDrop).inArmory || e.life <= 0 || e.destroyed) {
            flag = true;
        } else {
            var value5: Float;
            if (e == null) {
                value5 = 99999.0;
            } else {
                var value6: Float;
                if (e == null) {
                    value6 = 99999.0;
                } else {
                    var roundtripScale:Float = 0.020833333333333332;
                    var value7: Float;
                    value7 = this.cx + this.xr - (e.cx + e.xr);
                    var value8: Float;
                    value8 = this.cy + this.yr - roundtripScale * this.hei - (e.cy + e.yr - roundtripScale * e.hei);
                    value6 = value7 * value7 + value8 * value8;
                }
                value5 = Math.sqrt(value6);
            }
            flag = value5 > 2.0;
        }
        var flag2: Bool;
        if (!flag) {
            var flag3:Bool = false;
            var n:Null<Int> = null;
            var roundtripReceiver:Entity = this;
            var hasColl: Bool;
            if (Std.is(e, en.inter.Door) || Std.is(e, en.active.EtheralDoorSocle)) {
                var levelMap: LevelMap = (this._level == null ? null : this._level.map);
                var eCx: Int;
                eCx = e.cx;
                var eCy: Int;
                eCy = e.cy;
                hasColl = levelMap.hasColl(eCx, eCy);
            } else {
                hasColl = false;
            }
            var flag4: Bool;
            if (hasColl) {
                flag4 = super.sightCheckCase(e.cx - 1, e.cy, (null : Null<Int>)) || super.sightCheckCase(e.cx + 1, e.cy, (null : Null<Int>));
            } else {
                var n2: Int;
                n2 = Std.int((this.cx + this.xr) * 24.0 / 24.0);
                var n3: Int;
                n3 = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
                var n4: Int;
                n4 = Std.int((e.cx + e.xr) * 24.0 / 24.0);
                var n5: Int;
                n5 = Std.int(((e.cy + e.yr) * 24.0 - e.hei * 0.5) / 24.0);
                if (n != null) {
                    var n6: Int;
                    n6 = n2;
                    var n7: Int;
                    n7 = n3;
                    var n8: Int;
                    n8 = n4;
                    var n9: Int;
                    n9 = n5;
                    var levelMap2: LevelMap = ((this : Entity)._level == null ? null : (this : Entity)._level.map);
                    var levelMap3: LevelMap;
                    var flag5: Bool;
                    if (!(n2 >= 0 && n2 < levelMap2.wid && n3 >= 0 && n3 < levelMap2.hei) || levelMap2.hasColl(n2, n3) && levelMap2.collisions[n2 + n3 * levelMap2.wid] & 4 == 0) {
                        if (flag3) {
                            if ((this : Entity)._level == null) {
                                levelMap3 = null;
                            } else {
                                levelMap3 = (this : Entity)._level.map;
                            }
                            if (n2 >= 0 && n2 < levelMap3.wid && n3 >= 0 && n3 < levelMap3.hei) {
                                if (levelMap3.collisions[n2 + n3 * levelMap3.wid] & 8 != 0) {
                                    if (levelMap3.hasColl(n2, n3 + 1)) {
                                        var roundtripIndex = n3 - 1;
                                        flag5 = n2 >= 0 && n2 < levelMap3.wid && roundtripIndex >= 0 && roundtripIndex < levelMap3.hei && levelMap3.collisions[n2 + (roundtripIndex) * levelMap3.wid] & 512 != 0;
                                    } else {
                                        flag5 = true;
                                    }
                                } else {
                                    flag5 = false;
                                }
                            } else {
                                flag5 = false;
                            }
                        } else {
                            flag5 = false;
                        }
                    } else {
                        flag5 = true;
                    }
                    var flag6: Bool;
                    if (!flag5) {
                        var levelMap4: LevelMap = ((this : Entity)._level == null ? null : (this : Entity)._level.map);
                        var n10: Int;
                        n10 = cast(n, Int);
                        var n11: Int;
                        n11 = n2 + n3 * levelMap4.wid;
                        if (n11 >= levelMap4.fastSpots.length) {
                            flag6 = false;
                        } else {
                            var fastSpot: SpotFlags;
                            fastSpot = levelMap4.fastSpots[n11];
                            if (fastSpot != null && (n10 > 31 ? fastSpot.high : fastSpot.low) & 1 << n10 != 0) { flag6 = true; } else { flag6 = false; }
                        }
                    } else {
                        flag6 = true;
                    }
                    var flag7: Bool;
                    if (flag6) {
                        var levelMap6: LevelMap = ((this : Entity)._level == null ? null : (this : Entity)._level.map);
                        var levelMap5: LevelMap;
                        var flag8: Bool;
                        if (!(n4 >= 0 && n4 < levelMap6.wid && n5 >= 0 && n5 < levelMap6.hei) || levelMap6.hasColl(n4, n5) && levelMap6.collisions[n4 + n5 * levelMap6.wid] & 4 == 0) {
                            if (flag3) {
                                if ((this : Entity)._level == null) {
                                    levelMap5 = null;
                                } else {
                                    levelMap5 = (this : Entity)._level.map;
                                }
                                if (n4 >= 0 && n4 < levelMap5.wid && n5 >= 0 && n5 < levelMap5.hei) {
                                    if (levelMap5.collisions[n4 + n5 * levelMap5.wid] & 8 != 0) {
                                        if (levelMap5.hasColl(n4, n5 + 1)) {
                                            var roundtripIndex = n5 - 1;
                                            flag8 = n4 >= 0 && n4 < levelMap5.wid && roundtripIndex >= 0 && roundtripIndex < levelMap5.hei && levelMap5.collisions[n4 + (roundtripIndex) * levelMap5.wid] & 512 != 0;
                                        } else {
                                            flag8 = true;
                                        }
                                    } else {
                                        flag8 = false;
                                    }
                                } else {
                                    flag8 = false;
                                }
                            } else {
                                flag8 = false;
                            }
                        } else {
                            flag8 = true;
                        }
                        var flag9: Bool;
                        if (!flag8) {
                            var levelMap7: LevelMap = ((this : Entity)._level == null ? null : (this : Entity)._level.map);
                            var n12: Int;
                            n12 = cast(n, Int);
                            var n13: Int;
                            n13 = n4 + n5 * levelMap7.wid;
                            if (n13 >= levelMap7.fastSpots.length) {
                                flag9 = false;
                            } else {
                                var fastSpot2: SpotFlags;
                                fastSpot2 = levelMap7.fastSpots[n13];
                                if (fastSpot2 != null && (n12 > 31 ? fastSpot2.high : fastSpot2.low) & 1 << n12 != 0) { flag9 = true; } else { flag9 = false; }
                            }
                        } else {
                            flag9 = true;
                        }
                        flag7 = !flag9;
                    } else {
                        flag7 = true;
                    }
                    if (flag7) {
                        flag4 = false;
                    } else {
                        var n14: Int;
                        n14 = n5 - n3;
                        var n15: Int;
                        n15 = n4 - n2;
                        var n16: Int;
                        n16 = (n14 < 0 ? -n14 : n14);
                        var n17: Int;
                        n17 = (n15 < 0 ? -n15 : n15);
                        var flag10: Bool;
                        flag10 = n16 > n17;
                        if (flag10) {
                            n6 = n3;
                            n7 = n2;
                            n8 = n5;
                            n9 = n4;
                        }
                        if (n8 < n6) {
                            var n18: Int;
                            n18 = n6;
                            n6 = n8;
                            n8 = n18;
                            var n19: Int;
                            n19 = n7;
                            n7 = n9;
                            n9 = n19;
                        }
                        var n20: Int;
                        n20 = n8 - n6;
                        var n21: Int;
                        n21 = n9 - n7;
                        var n22: Int;
                        var n23: Int = (n21 < 0 ? -n21 : n21);
                        n22 = Math.floor(n23);
                        var n24: Int;
                        n24 = Math.floor(n20 / 2.0);
                        var n25: Int;
                        n25 = n7;
                        var n26: Int;
                        n26 = (n7 < n9 ? 1 : -1);
                        var flag11: Bool;
                        flag11 = true;
                        if (flag10) {
                            for (i in n6...(n8 + 1)) {
                                var levelMap8: LevelMap = (roundtripReceiver._level == null ? null : roundtripReceiver._level.map);
                                var levelMap9: LevelMap;
                                var flag12: Bool;
                                if (!(n25 >= 0 && n25 < levelMap8.wid && i >= 0 && i < levelMap8.hei) || (n25 >= 0 && n25 < levelMap8.wid && i >= 0 && i < levelMap8.hei ? levelMap8.collisions[n25 + i * levelMap8.wid] & 1 != 0 : true) && levelMap8.collisions[n25 + i * levelMap8.wid] & 4 == 0) {
                                    if (flag3) {
                                        if (roundtripReceiver._level == null) {
                                            levelMap9 = null;
                                        } else {
                                            levelMap9 = roundtripReceiver._level.map;
                                        }
                                        if (n25 >= 0 && n25 < levelMap9.wid && i >= 0 && i < levelMap9.hei) {
                                            if (levelMap9.collisions[n25 + i * levelMap9.wid] & 8 != 0) {
                                                if (levelMap9.hasColl(n25, i + 1)) {
                                                    var roundtripIndex = i - 1;
                                                    flag12 = n25 >= 0 && n25 < levelMap9.wid && roundtripIndex >= 0 && roundtripIndex < levelMap9.hei && levelMap9.collisions[n25 + (roundtripIndex) * levelMap9.wid] & 512 != 0;
                                                } else {
                                                    flag12 = true;
                                                }
                                            } else {
                                                flag12 = false;
                                            }
                                        } else {
                                            flag12 = false;
                                        }
                                    } else {
                                        flag12 = false;
                                    }
                                } else {
                                    flag12 = true;
                                }
                                var flag13: Bool;
                                if (!flag12) {
                                    var levelMap10: LevelMap = (roundtripReceiver._level == null ? null : roundtripReceiver._level.map);
                                    var n27: Int;
                                    n27 = cast(n, Int);
                                    var n28: Int;
                                    n28 = n25 + i * levelMap10.wid;
                                    if (n28 >= levelMap10.fastSpots.length) {
                                        flag13 = false;
                                    } else {
                                        var fastSpot3: SpotFlags;
                                        fastSpot3 = levelMap10.fastSpots[n28];
                                        if (fastSpot3 != null && (n27 > 31 ? fastSpot3.high : fastSpot3.low) & 1 << n27 != 0) { flag13 = true; } else { flag13 = false; }
                                    }
                                } else {
                                    flag13 = true;
                                }
                                if (!flag13) {
                                    flag11 = false;
                                    break;
                                }
                                var n29: Int;
                                n29 = n24 - n22;
                                n24 = n29;
                                if (n29 < 0) {
                                    n25 += n26;
                                    n24 += n20;
                                }
                            }
                        } else {
                            for (i2 in n6...(n8 + 1)) {
                                var levelMap11: LevelMap = (roundtripReceiver._level == null ? null : roundtripReceiver._level.map);
                                var levelMap12: LevelMap;
                                var flag14: Bool;
                                if (!(i2 >= 0 && i2 < levelMap11.wid && n25 >= 0 && n25 < levelMap11.hei) || (i2 >= 0 && i2 < levelMap11.wid && n25 >= 0 && n25 < levelMap11.hei ? levelMap11.collisions[i2 + n25 * levelMap11.wid] & 1 != 0 : true) && levelMap11.collisions[i2 + n25 * levelMap11.wid] & 4 == 0) {
                                    if (flag3) {
                                        if (roundtripReceiver._level == null) {
                                            levelMap12 = null;
                                        } else {
                                            levelMap12 = roundtripReceiver._level.map;
                                        }
                                        if (i2 >= 0 && i2 < levelMap12.wid && n25 >= 0 && n25 < levelMap12.hei) {
                                            if (levelMap12.collisions[i2 + n25 * levelMap12.wid] & 8 != 0) {
                                                if (levelMap12.hasColl(i2, n25 + 1)) {
                                                    var roundtripIndex = n25 - 1;
                                                    flag14 = i2 >= 0 && i2 < levelMap12.wid && roundtripIndex >= 0 && roundtripIndex < levelMap12.hei && levelMap12.collisions[i2 + (roundtripIndex) * levelMap12.wid] & 512 != 0;
                                                } else {
                                                    flag14 = true;
                                                }
                                            } else {
                                                flag14 = false;
                                            }
                                        } else {
                                            flag14 = false;
                                        }
                                    } else {
                                        flag14 = false;
                                    }
                                } else {
                                    flag14 = true;
                                }
                                var flag15: Bool;
                                if (!flag14) {
                                    var levelMap13: LevelMap = (roundtripReceiver._level == null ? null : roundtripReceiver._level.map);
                                    var n30: Int;
                                    n30 = cast(n, Int);
                                    var n31: Int;
                                    n31 = i2 + n25 * levelMap13.wid;
                                    if (n31 >= levelMap13.fastSpots.length) {
                                        flag15 = false;
                                    } else {
                                        var fastSpot4: SpotFlags;
                                        fastSpot4 = levelMap13.fastSpots[n31];
                                        if (fastSpot4 != null && (n30 > 31 ? fastSpot4.high : fastSpot4.low) & 1 << n30 != 0) { flag15 = true; } else { flag15 = false; }
                                    }
                                } else {
                                    flag15 = true;
                                }
                                if (!flag15) {
                                    flag11 = false;
                                    break;
                                }
                                var n32: Int;
                                n32 = n24 - n22;
                                n24 = n32;
                                if (n32 < 0) {
                                    n25 += n26;
                                    n24 += n20;
                                }
                            }
                        }
                        flag4 = flag11;
                    }
                } else {
                    var n33: Int;
                    n33 = n2;
                    var n34: Int;
                    n34 = n3;
                    var n35: Int;
                    n35 = n4;
                    var n36: Int;
                    n36 = n5;
                    var isPositionEmptyWithoutOneWay: ((Int, Int) -> Bool) = (flag3 ? this.isPositionEmptyWithoutOneWay : this.isPositionEmpty);
                    if (!(isPositionEmptyWithoutOneWay(n2, n3) && isPositionEmptyWithoutOneWay(n4, n5))) {
                        flag4 = false;
                    } else {
                        var n37: Int;
                        n37 = n5 - n3;
                        var n38: Int;
                        n38 = n4 - n2;
                        var n39: Int;
                        n39 = (n37 < 0 ? -n37 : n37);
                        var n40: Int;
                        n40 = (n38 < 0 ? -n38 : n38);
                        var flag16: Bool;
                        flag16 = n39 > n40;
                        if (flag16) {
                            n33 = n3;
                            n34 = n2;
                            n35 = n5;
                            n36 = n4;
                        }
                        if (n35 < n33) {
                            var n41: Int;
                            n41 = n33;
                            n33 = n35;
                            n35 = n41;
                            var n42: Int;
                            n42 = n34;
                            n34 = n36;
                            n36 = n42;
                        }
                        var n43: Int;
                        n43 = n35 - n33;
                        var n44: Int;
                        n44 = n36 - n34;
                        var n45: Int;
                        var n46: Int = (n44 < 0 ? -n44 : n44);
                        n45 = Math.floor(n46);
                        var n47: Int;
                        n47 = Math.floor(n43 / 2.0);
                        var n48: Int;
                        n48 = n34;
                        var n49: Int;
                        n49 = (n34 < n36 ? 1 : -1);
                        var flag17: Bool;
                        flag17 = true;
                        if (flag16) {
                            for (i3 in n33...(n35 + 1)) {
                                if (!isPositionEmptyWithoutOneWay(n48, i3)) {
                                    flag17 = false;
                                    break;
                                }
                                var n50: Int;
                                n50 = n47 - n45;
                                n47 = n50;
                                if (n50 < 0) {
                                    n48 += n49;
                                    n47 += n43;
                                }
                            }
                        } else {
                            for (i4 in n33...(n35 + 1)) {
                                if (!isPositionEmptyWithoutOneWay(i4, n48)) {
                                    flag17 = false;
                                    break;
                                }
                                var n51: Int;
                                n51 = n47 - n45;
                                n47 = n51;
                                if (n51 < 0) {
                                    n48 += n49;
                                    n47 += n43;
                                }
                            }
                        }
                        flag4 = flag17;
                    }
                }
            }
            flag2 = !flag4;
        } else {
            flag2 = true;
        }
        if (flag2) {
            return false;
        }
        this.item = e;
        this.item.hasGravity = false;
        this.item.collisionMode = CollisionMode.None;
        var cd2: tool.Cooldown = this.cd;
        cd2._setF(-1501560832, 99999.0 * this.cd.baseFps, false);
        return true;
    }

    public function relocate(e: Entity): Void {
        e.cx = this.cx;
        e.cy = this.cy;
        e.xr = this.xr;
        e.yr = this.yr;
        e.lastSprX = e.get_targetSprPosX();
        e.lastSprY = e.get_targetSprPosY();
        if (e.easeSpritePos && e.spr != null) {
            var eSpr: HSprite = e.spr;
            var targetSprPosX: Float = e.get_targetSprPosX();
            var targetSprPosY: Float = e.get_targetSprPosY();
            eSpr.x = targetSprPosX;
            eSpr.y = targetSprPosY;
        }
    }

    public override function fixedUpdate(): Void {
        var self=this;
        if (this.cd.fastCheck.exists(1170210816)) {
            this.bdx = this.dir * 0.95;
        }
        if (!this._level.game.hasCinematic()) {
            this.hasGravity = this.victim == null && !this.cd.fastCheck.exists(1170210816) && !this.wallClimbing && !this.cd.fastCheck.exists(1166016512);
        }
        if (this.cd.fastCheck.exists(1166016512)) {
            var gameHero: Entity = this._level.game.hero;
            var a1:Float=(gameHero==null?0.:Math.atan2(gameHero.get_headY()-4.-((this.cy+this.yr)*24.-this.hei*0.5),gameHero.get_headX()-(this.cx+this.xr)*24.));
            this.dx += Math.cos(a1) * 0.45;
            this.dy += Math.sin(a1) * 0.45;
            var target=a1;        var value: Float = Math.atan2(this.dy, this.dx);
            var target2=target;
            while (target2 < -3.141592653589793) {
                target2 += 6.283185307179586;
            }
            while (target2 > 3.141592653589793) {
                target2 -= 6.283185307179586;
            }
            target=target2;        var value2: Float = value;
            while (value2 < -3.141592653589793) {
                value2 += 6.283185307179586;
            }
            while (value2 > 3.141592653589793) {
                value2 -= 6.283185307179586;
            }
            var value3: Float = target - value2;
            while (value3 < -3.141592653589793) {
                value3 += 6.283185307179586;
            }
            while (value3 > 3.141592653589793) {
                value3 -= 6.283185307179586;
            }
            var angleDelta=value3;        this.frict = ((angleDelta < 0.0 ? -angleDelta : angleDelta) >= 0.8 ? 0.5 : 0.8);
        }
        super.fixedUpdate();
        if (this.forCinematic) {
            return;
        }
        if (this.oldPos == null || this.cx != this.oldPos.cx || this.cy != this.oldPos.cy) {
            if (!this.cd.fastCheck.exists(1166016512)) {
                this.updateFocus();
            }
            if (this.oldPos == null) {
                this.oldPos = new tool.CPoint(this.cx, this.cy);
            } else {
                var oldPos: tool.CPoint = this.oldPos;
                oldPos.cx = this.cx;
                oldPos.cy = this.cy;
            }
        }
        var flag: Bool;
        if (this.focused != null) {
            var value4 = this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && ({ var slopeMap: LevelMap = (this._level == null ? null : this._level.map); var slopeX: Int = this.cx; var slopeY: Int = this.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
            flag = !value4 || this.collisionMode == CollisionMode.Ladder || this.collisionMode == CollisionMode.WallGrab;
        } else {
            flag = false;
        }
        if (flag) {
            this.clearFocus();
        }
        var flag2: Bool;
        if (this.attachedToHero) {
            if (this._level.game.hero != null) {
                var gameHero2: en.Hero = this._level.game.hero;
                flag2 = !(gameHero2.life > 0 && !gameHero2.destroyed);
            } else {
                flag2 = true;
            }
        } else {
            flag2 = false;
        }
        if (flag2) {
            super.destroy();
            return;
        }
        var flag3: Bool;
        var levelMap: LevelMap;
        var value5: Bool;
        if (!this.cd.fastCheck.exists(1166016512)) {
            var flag4: Bool;
            if (!this.cd.fastCheck.exists(1166016512)) {
                var controller2: tool.Controller.ControllerAccess = this.controller;
                flag4 = controller2.manualLock || controller2.parent.isLocked || controller2.parent.exclusiveId != null && controller2.parent.exclusiveId != controller2.id || Sys.time() < controller2.parent.suspendTimer;
            } else {
                flag4 = true;
            }
            var jumpKeyDown: Bool;
            if (!flag4 && !this.forCinematic && !this._level.game.hasCinematic() && !this.cd.fastCheck.exists(255852544) && !this.cd.fastCheck.exists(801112064)) {
                var controller4: tool.Controller.ControllerAccess = this.controller;
                jumpKeyDown = controller4.isDown(0);
            } else {
                jumpKeyDown = false;
            }
            if (jumpKeyDown && this.jumpExtra > 0) {
                this.jumpExtra--;
                this.dy -= 0.15;
            }
            var flag5: Bool;
            if (this.jumpExtra > 0) {
                flag5 = this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && ({ var slopeMap: LevelMap = (this._level == null ? null : this._level.map); var slopeX: Int = this.cx; var slopeY: Int = this.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
            } else {
                flag5 = false;
            }
            if (flag5) {
                this.jumpExtra = 0;
            }
            if (this.frameWalkSpd > 0.0) {
                this.accelFactor+=(1.-this.accelFactor)*(this.forCinematic?0.15:0.6);
                this.dx+=(this.forCinematic ? 0.2 : 0.25) * this.accelFactor * this.dir * this.frameWalkSpd*(this.forCinematic?(this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && ({ var slopeMap: LevelMap = (this._level == null ? null : this._level.map); var slopeX: Int = this.cx; var slopeY: Int = this.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }))?0.75+0.25*Math.cos(this.moveCos*0.4):1.):(this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && ({ var slopeMap: LevelMap = (this._level == null ? null : this._level.map); var slopeX: Int = this.cx; var slopeY: Int = this.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }))?0.9+0.1*Math.cos(this.moveCos*0.4):1.));
            }
            if (this.frameClimbSpeed != 0.0) {
                this.accelFactor+=(1.-this.accelFactor)*(this.forCinematic?0.15:0.6);
                this.dy+=(this.forCinematic ? 0.2 : 0.25) * this.accelFactor * this.frameClimbSpeed*(this.forCinematic?(this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && ({ var slopeMap: LevelMap = (this._level == null ? null : this._level.map); var slopeX: Int = this.cx; var slopeY: Int = this.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }))?0.75+0.25*Math.cos(this.moveCos*0.4):1.):(this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && ({ var slopeMap: LevelMap = (this._level == null ? null : this._level.map); var slopeX: Int = this.cx; var slopeY: Int = this.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }))?0.9+0.1*Math.cos(this.moveCos*0.4):1.));
            }
            this.moveCos += 1.0;
            if (this.wallClimbing && super.distToGroundCase() <= 1.5 && this.dy > 0.0) {
                this.stopClimbing();
                this.dy = 0.3;
            }
            var flag6: Bool;
            if (this.wallClimbing) {
                var levelMap2: LevelMap = (this._level == null ? null : this._level.map);
                var n: Int = this.cx + this.dir;
                flag6 = !(levelMap2.hasColl(n, ((this.cy + 1) : Int)));
            } else {
                flag6 = false;
            }
            var flag7: Bool;
            if (flag6) {
                var levelMap3: LevelMap = (this._level == null ? null : this._level.map);
                var spotK11: Int = 0;            var n2: Int = this.cx + this.cy * levelMap3.wid;
                var flag8: Bool;
                if (n2 >= levelMap3.fastSpots.length) {
                    flag8 = false;
                } else {
                    var fastSpot: SpotFlags = levelMap3.fastSpots[n2];
                    if (fastSpot != null && (spotK11 > 31 ? fastSpot.high : fastSpot.low) & 1 << spotK11 != 0) { flag8 = true; } else { flag8 = false; }
                }
                flag7 = !flag8;
            } else {
                flag7 = false;
            }
            if (flag7) {
                this.stopClimbing();
                this.dy = 0.1;
            }
            var flag9: Bool;
            if (this.wallClimbing) {
                var levelMap4: LevelMap = (this._level == null ? null : this._level.map);
                var n3: Int = this.cx + this.dir;
                var cy2: Int = this.cy;
                flag9 = !(levelMap4.hasColl(n3, cy2));
            } else {
                flag9 = false;
            }
            var flag10: Bool;
            if (flag9) {
                var levelMap5: LevelMap = (this._level == null ? null : this._level.map);
                var spotK12: Int = 0;            var n4: Int = this.cx + this.cy * levelMap5.wid;
                var flag11: Bool;
                if (n4 >= levelMap5.fastSpots.length) {
                    flag11 = false;
                } else {
                    var fastSpot2: SpotFlags = levelMap5.fastSpots[n4];
                    if (fastSpot2 != null && (spotK12 > 31 ? fastSpot2.high : fastSpot2.low) & 1 << spotK12 != 0) { flag11 = true; } else { flag11 = false; }
                }
                flag10 = !flag11;
            } else {
                flag10 = false;
            }
            if (flag10) {
                this.stopClimbing();
            }
            var levelMap6: LevelMap = (this._level == null ? null : this._level.map);
            var spotK13: Int = 0;        var n5: Int = this.cx + this.cy * levelMap6.wid;
            var flag12: Bool;
            if (n5 >= levelMap6.fastSpots.length) {
                flag12 = false;
            } else {
                var fastSpot3: SpotFlags = levelMap6.fastSpots[n5];
                if (fastSpot3 != null && (spotK13 > 31 ? fastSpot3.high : fastSpot3.low) & 1 << spotK13 != 0) { flag12 = true; } else { flag12 = false; }
            }
            var hasColl: Bool;
            if((!flag12||!this.wallClimbing)&&this.ignoreGround==null){
                var levelMap7: LevelMap = (this._level == null ? null : this._level.map);
                var cx8: Int = this.cx;
                hasColl = levelMap7.hasColl(cx8, ((this.cy - 1) : Int));
            }else hasColl=false;
            var flag13: Bool;
            if (hasColl) {
                var levelMap8: LevelMap = (this._level == null ? null : this._level.map);
                var cx9: Int = this.cx;
                var n6: Int = this.cy - 1;
                if (cx9 >= 0 && cx9 < levelMap8.wid && n6 >= 0 && n6 < levelMap8.hei) {
                    if (levelMap8.collisions[cx9 + n6 * levelMap8.wid] & 8 != 0) {
                        if (levelMap8.hasColl(cx9, n6 + 1)) {
                            var rpAbove = n6 - 1;
                            flag13 = cx9 >= 0 && cx9 < levelMap8.wid && rpAbove >= 0 && rpAbove < levelMap8.hei && levelMap8.collisions[cx9 + rpAbove * levelMap8.wid] & 512 != 0;
                        } else {
                            flag13 = true;
                        }
                    } else {
                        flag13 = false;
                    }
                } else {
                    flag13 = false;
                }
            } else {
                flag13 = false;
            }
            if (flag13 && this.yr <= 0.85) {
                this.stopClimbing();
                super.cancelVelocities();
                this.yr = 0.3;
                super.bump(0.0, -0.52, null);
                var cd2: tool.Cooldown = this.cd;
                cd2._setF(538968064, 0.2 * this.cd.baseFps, false);
            }
            var flag14: Bool;
            if (this.wallClimbing) {
                var controller5: tool.Controller.ControllerAccess = this.controller;
                var n7: Int = (Main.ME.options.invertPlayerMovements ? -1 : 1);
                var movementSticks: Array<Int> = controller5.getMovementSticks(null);
                var value6: Float = ({var neg=11;var pos=13;var zone=controller5.leftDeadZone;if(controller5.isInputLocked()){0.;}else if(controller5.parent.isHeld(neg)){-1.*n7;}else if(controller5.parent.isHeld(pos)){1.*n7;}else if(controller5.parent.gc==null){0.;}else{var total=0.;for(stick in movementSticks)total+=controller5.parent.gc.stickValue(stick,zone);total*n7;}});
                var flag15: Bool;
                if (value6 < 0.0) {
                    var levelMap9: LevelMap = (this._level == null ? null : this._level.map);
                    var n8: Int = this.cx - 1;
                    var cy3: Int = this.cy;
                    flag15 = n8 >= 0 && n8 < levelMap9.wid && cy3 >= 0 && cy3 < levelMap9.hei && levelMap9.collisions[n8 + cy3 * levelMap9.wid] & 64 != 0;
                } else {
                    flag15 = false;
                }
                if (!flag15) {
                    var controller3 = this.controller;
                    var n9: Int = (Main.ME.options.invertPlayerMovements ? -1 : 1);
                    var movementSticks2: Array<Int> = controller3.getMovementSticks(null);
                    if (((({var neg=11;var pos=13;var zone=controller3.leftDeadZone;if(controller3.isInputLocked()){0.;}else if(controller3.parent.isHeld(neg)){-1.*n9;}else if(controller3.parent.isHeld(pos)){1.*n9;}else if(controller3.parent.gc==null){0.;}else{var total=0.;for(stick in movementSticks2)total+=controller3.parent.gc.stickValue(stick,zone);total*n9;}})) : Float) > 0.0) {
                        var levelMap10: LevelMap = (this._level == null ? null : this._level.map);
                        var n10: Int = this.cx + 1;
                        var cy4: Int = this.cy;
                        flag14 = n10 >= 0 && n10 < levelMap10.wid && cy4 >= 0 && cy4 < levelMap10.hei && levelMap10.collisions[n10 + cy4 * levelMap10.wid] & 64 != 0;
                    } else {
                        flag14 = false;
                    }
                } else {
                    flag14 = true;
                }
            } else {
                flag14 = false;
            }
            if (flag14) {
                this.stopClimbing();
                this.cx += this.dir;
                this.xr = (this.dir == 1 ? 0.1 : 0.9);
                this.yr = 1.0;
            }
            var levelMap11: LevelMap = (this._level == null ? null : this._level.map);
            var cx10: Int = this.cx;
            var n11: Int = this.cy - 1;
            var flag16: Bool;
            if (levelMap11.hasColl(cx10, n11)) {
                levelMap = (this._level == null ? null : this._level.map);
                var n12: Int = this.cx + this.dir;
                flag16 = !(levelMap.hasColl(n12, ((this.cy - 1) : Int)));
            } else {
                flag16 = false;
            }
            var hasColl2: Bool;
            if (flag16) {
                var levelMap12: LevelMap = (this._level == null ? null : this._level.map);
                var n13: Int = this.cx + this.dir * 2;
                hasColl2 = levelMap12.hasColl(n13, ((this.cy - 1) : Int));
            } else {
                hasColl2 = false;
            }
            if (hasColl2 && this.dy < 0.0 && (this.dir == 1 && this.xr >= 0.6 || this.dir == -1 && this.xr <= 0.4)) {
                this.cx += this.dir;
                this.dy -= 1.0;
                this.xr = (this.dir == 1 ? 0.1 : 0.9);
                this.yr = 1.0;
            }
            var flag17: Bool;
            if (this.wallClimbing) {
                var levelMap13: LevelMap = (this._level == null ? null : this._level.map);
                var spotK14: Int = 15;            var n14: Int = this.cx + this.cy * levelMap13.wid;
                var flag18: Bool;
                if (n14 >= levelMap13.fastSpots.length) {
                    flag18 = false;
                } else {
                    var fastSpot4: SpotFlags = levelMap13.fastSpots[n14];
                    if (fastSpot4 != null && (spotK14 > 31 ? fastSpot4.high : fastSpot4.low) & 1 << spotK14 != 0) { flag18 = true; } else { flag18 = false; }
                }
                var flag19: Bool;
                if (flag18) {
                    var levelMap14: LevelMap = (this._level == null ? null : this._level.map);
                    var spotK15: Int = 7;                var n15: Int = this.cx + this.dir + (this.cy - 1) * levelMap14.wid;
                    if (n15 >= levelMap14.fastSpots.length) {
                        flag19 = false;
                    } else {
                        var fastSpot5: SpotFlags = levelMap14.fastSpots[n15];
                        if (fastSpot5 != null && (spotK15 > 31 ? fastSpot5.high : fastSpot5.low) & 1 << spotK15 != 0) { flag19 = true; } else { flag19 = false; }
                    }
                } else {
                    flag19 = false;
                }
                if (!flag19) {
                    var levelMap15: LevelMap = (this._level == null ? null : this._level.map);
                    var spotK16: Int = 14;                var n16: Int = this.cx + this.cy * levelMap15.wid;
                    if (n16 >= levelMap15.fastSpots.length) {
                        value5 = false;
                    } else {
                        var fastSpot6: SpotFlags = levelMap15.fastSpots[n16];
                        if (fastSpot6 != null && (spotK16 > 31 ? fastSpot6.high : fastSpot6.low) & 1 << spotK16 != 0) { value5 = true; } else { value5 = false; }
                    }
                    if (value5) {
                        var levelMap16: LevelMap = (this._level == null ? null : this._level.map);
                        var spotK17: Int = 8;                    var n17: Int = this.cx + this.dir + (this.cy - 1) * levelMap16.wid;
                        if (n17 >= levelMap16.fastSpots.length) {
                            flag17 = false;
                        } else {
                            var fastSpot7: SpotFlags = levelMap16.fastSpots[n17];
                            var flag20: Bool;
                            if (fastSpot7 != null && (spotK17 > 31 ? fastSpot7.high : fastSpot7.low) & 1 << spotK17 != 0) { flag20 = true; } else { flag20 = false; }
                            flag17 = flag20;
                        }
                    } else {
                        flag17 = false;
                    }
                } else {
                    flag17 = true;
                }
            } else {
                flag17 = false;
            }
            if (flag17) {
                this.stopClimbing();
                super.cancelVelocities();
                this.cy--;
                this.xr = (this.dir == 1 ? 1.0 : 0.0);
                this.yr = 1.0;
                super.bump(0.05 * this.dir, -0.2, null);
                var cd3: tool.Cooldown = this.cd;
                cd3._setF(538968064, 0.1 * this.cd.baseFps, false);
            }
            if (!this.cd.fastCheck.exists(-1495269376) && this.dy > 0.0) {
                var controller6: tool.Controller.ControllerAccess = this.controller;
                var n18: Int = (Main.ME.options.invertPlayerMovements ? -1 : 1);
                var movementSticks3: Array<Int> = controller6.getMovementSticks(null);
                var value7: Float = ({var neg=11;var pos=13;var zone=controller6.leftDeadZone;if(controller6.isInputLocked()){0.;}else if(controller6.parent.isHeld(neg)){-1.*n18;}else if(controller6.parent.isHeld(pos)){1.*n18;}else if(controller6.parent.gc==null){0.;}else{var total=0.;for(stick in movementSticks3)total+=controller6.parent.gc.stickValue(stick,zone);total*n18;}});
                var flag21: Bool;
                if (value7 > 0.0 && this.dir == 1 && this.xr >= 0.55 && this.yr >= 0.6) {
                    var levelMap17: LevelMap = (this._level == null ? null : this._level.map);
                    var spotK18: Int = 7;                var n19: Int = this.cx + this.dir + this.cy * levelMap17.wid;
                    if (n19 >= levelMap17.fastSpots.length) {
                        flag21 = false;
                    } else {
                        var fastSpot8: SpotFlags = levelMap17.fastSpots[n19];
                        if (fastSpot8 != null && (spotK18 > 31 ? fastSpot8.high : fastSpot8.low) & 1 << spotK18 != 0) { flag21 = true; } else { flag21 = false; }
                    }
                } else {
                    flag21 = false;
                }
                if (flag21) {
                    this.stopClimbing();
                    this.dy = 0.0;
                    super.bump(0.05 * this.dir, -0.15, null);
                    var cd4: tool.Cooldown = this.cd;
                    cd4._setF(-1495269376, 0.1 * this.cd.baseFps, false);
                }
                var controller7: tool.Controller.ControllerAccess = this.controller;
                var n20: Int = (Main.ME.options.invertPlayerMovements ? -1 : 1);
                var movementSticks4: Array<Int> = controller7.getMovementSticks(null);
                var value8: Float = ({var neg=11;var pos=13;var zone=controller7.leftDeadZone;if(controller7.isInputLocked()){0.;}else if(controller7.parent.isHeld(neg)){-1.*n20;}else if(controller7.parent.isHeld(pos)){1.*n20;}else if(controller7.parent.gc==null){0.;}else{var total=0.;for(stick in movementSticks4)total+=controller7.parent.gc.stickValue(stick,zone);total*n20;}});
                var flag22: Bool;
                if (value8 < 0.0 && this.dir == -1 && this.xr <= 0.45 && this.yr >= 0.6) {
                    var levelMap18: LevelMap = (this._level == null ? null : this._level.map);
                    var spotK19: Int = 8;                var n21: Int = this.cx + this.dir + this.cy * levelMap18.wid;
                    if (n21 >= levelMap18.fastSpots.length) {
                        flag22 = false;
                    } else {
                        var fastSpot9: SpotFlags = levelMap18.fastSpots[n21];
                        if (fastSpot9 != null && (spotK19 > 31 ? fastSpot9.high : fastSpot9.low) & 1 << spotK19 != 0) { flag22 = true; } else { flag22 = false; }
                    }
                } else {
                    flag22 = false;
                }
                if (flag22) {
                    this.stopClimbing();
                    this.dy = 0.0;
                    super.bump(0.05 * this.dir, -0.15, null);
                    var cd5: tool.Cooldown = this.cd;
                    cd5._setF(-1495269376, 0.1 * this.cd.baseFps, false);
                }
            }
            var flag23: Bool;
            if (this.attachedToHero) {
                var gameHero3: en.Hero = this._level.game.hero;
                var value9: Float;
                if (gameHero3 == null) {
                    value9 = 99999.0;
                } else {
                    var value10: Float;
                    if (gameHero3 == null) {
                        value10 = 99999.0;
                    } else {
                        var rpHalf = 0.020833333333333332;
                        var value11: Float = this.cx + this.xr - (gameHero3.cx + gameHero3.xr);
                        var value12: Float = this.cy + this.yr - rpHalf * this.hei - (gameHero3.cy + gameHero3.yr - rpHalf * gameHero3.hei);
                        value10 = value11 * value11 + value12 * value12;
                    }
                    value9 = Math.sqrt(value10);
                }
                flag23 = value9 >= (cast 18) * 0.8;
            } else {
                flag23 = false;
            }
            if (flag23) {
                var gameHero4: en.Hero = this._level.game.hero;
                var a1=gameHero4==null?0.:Math.atan2((gameHero4.cy + gameHero4.yr) * 24.0 - gameHero4.hei * 0.5 - ((this.cy + this.yr) * 24.0 - this.hei * 0.5), (gameHero4.cx + gameHero4.xr) * 24.0 - (this.cx + this.xr) * 24.0);
                var gameHero5: en.Hero = this._level.game.hero;
                var value13: Float;
                if (gameHero5 == null) {
                    value13 = 99999.0;
                } else {
                    var value14: Float;
                    if (gameHero5 == null) {
                        value14 = 99999.0;
                    } else {
                        var rpHalf2 = 0.020833333333333332;
                        var value15: Float = this.cx + this.xr - (gameHero5.cx + gameHero5.xr);
                        var value16: Float = this.cy + this.yr - rpHalf2 * this.hei - (gameHero5.cy + gameHero5.yr - rpHalf2 * gameHero5.hei);
                        value14 = value15 * value15 + value16 * value16;
                    }
                    value13 = Math.sqrt(value14);
                }
                var t: Float = (value13 - (cast 18) * 0.8) / ((cast 22) - (cast 18) * 0.8);
                if (!this.wallClimbing) {
                    this.dx += Math.cos(a1) * (this.forCinematic ? 0.2 : 0.25) * 0.9 * t;
                } else {
                    this.dy += Math.sin(a1) * (this.forCinematic ? 0.2 : 0.25) * 0.9 * t;
                }
            }
        }
        if (this.attachedToHero && !this.cd.fastCheck.exists(1166016512) && this._level.game.hasCinematic()) {
            this.comeBack();
        }
        var flag24: Bool;
        if (this.cd.fastCheck.exists(1166016512)) {
            var value17: Float = (this.cx + this.xr) * 24.0;
            var value18: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
            var headX: Float = this._level.game.hero.get_headX();
            var headY: Float = this._level.game.hero.get_headY();
            flag24 = Math.sqrt((value17 - headX) * (value17 - headX) + (value18 - headY) * (value18 - headY)) <= 36.0;
        } else {
            flag24 = false;
        }
        if (flag24 && !this.cd.fastCheck.exists(1172307968)) {
            this.releaseItem(true);
            super.kill();
        }
        if (this.attachedToHero && this.item == null && this.victim == null && !this.cd.fastCheck.exists(1166016512) && !this.cd._hasSetF(-1501560832, 0.1 * this.cd.baseFps, false)) {
            for (e in (cast pr.Level.inlineL41(this._level.entitiesByClass, 21201) : Array<en.inter.ItemDrop>)) {
                if (this.tryToGrabItem(e)) {
                    break;
                }
            }
            for (e1 in (cast pr.Level.inlineL41(this._level.entitiesByClass, 60887) : Array<en.loot.Blueprint>)) {
                if (this.tryToGrabItem(e1)) {
                    break;
                }
            }
        }
        var flag25: Bool;
        if (this.item != null) {
            var item2: Entity = this.item;
            flag25 = item2.life > 0 && !item2.destroyed;
        } else {
            flag25 = false;
        }
        if (flag25) {
            this.relocate(this.item);
        }
        var flag26: Bool;
        if (this.item != null) {
            var item3: Entity = this.item;
            flag26 = !(item3.life > 0 && !item3.destroyed);
        } else {
            flag26 = false;
        }
        if (flag26) {
            this.item = null;
            this.comeBack();
        }
        var value19: Int;
        if (this.attachedToHero && this.victim == null && this.grabbed == null && !this.cd._hasSetF(-1493172224, 0.03 * this.cd.baseFps, false) && !this.cd.fastCheck.exists(1166016512)) {
            var dh: tool.DecisionHelper<en.Mob> = new tool.DecisionHelper((cast pr.Level.inlineL41(this._level.entitiesByClass, 32068) : Array<en.Mob>));
            for (i in 0...dh.elementsCount) {
                var flag27: Bool;
                if (!dh.all[i].out) {
                    var all: tool.DecisionHelper.DecisionElement<en.Mob> = dh.all[i];
                    var item4: en.Mob = all.item;
                    var item5: en.Mob = item4;
                    var flag28: Bool;
                    if (item5.life > 0 && !item5.destroyed && item5.canBeHitBy(this)) {
                        var value20: Float;
                        if (item5 == null) {
                            value20 = 99999.0;
                        } else {
                            var value21: Float;
                            if (item5 == null) {
                                value21 = 99999.0;
                            } else {
                                var hh=0.020833333333333332;var offX=(self.cx+self.xr)-(item5.cx+item5.xr);var offY=(self.cy+self.yr-hh*self.hei)-(item5.cy+item5.yr-hh*item5.hei);value21=offX*offX+offY*offY;
                            }
                            value20 = Math.sqrt(value21);
                        }
                        flag28 = value20 > 4.0;
                    } else {
                        flag28 = true;
                    }
                    if (!flag28 && self.isOpponent(item5) && item5.canBeGrabbedByHomunculus()) {
                        var checkPlatforms=false;var spot:Dynamic=null;var host:Entity=self;
                        var hasColl3:Bool;if(Std.is(item5,en.inter.Door)||Std.is(item5,en.active.EtheralDoorSocle)){var map=(self._level==null?null:self._level.map);hasColl3=map.hasColl(item5.cx,item5.cy);}else hasColl3=false;
                        var sightCheckCase: Bool;
                        if (hasColl3) {
                            sightCheckCase = self.sightCheckCase(item5.cx-1,item5.cy,(null:Null<Int>))||self.sightCheckCase(item5.cx+1,item5.cy,(null:Null<Int>));
                        } else {
                            var cx17: Int = self.cx;
                            var cx18: Float = cx17;
                            var xr4: Float = self.xr;
                            var n22: Int = Std.int((cx18 + xr4) * 24.0 / 24.0);
                            var cy11: Int = self.cy;
                            var cy12: Float = cy11;
                            var yr9: Float = self.yr;
                            var value22: Float = (cy12 + yr9) * 24.0;
                            var hei4: Float = self.hei;
                            var n23: Int = Std.int((value22 - hei4 * 0.5) / 24.0);
                            var cx19: Int = item5.cx;
                            var cx20: Float = cx19;
                            var xr5: Float = item5.xr;
                            var n24: Int = Std.int((cx20 + xr5) * 24.0 / 24.0);
                            var cy13: Int = item5.cy;
                            var cy14: Float = cy13;
                            var yr10: Float = item5.yr;
                            var value23: Float = (cy14 + yr10) * 24.0;
                            var hei5: Float = item5.hei;
                            var n25: Int = Std.int((value23 - hei5 * 0.5) / 24.0);
                            if(spot!=null){
                                var n26: Int = n22;
                                var n27: Int = n23;
                                var n28: Int = n24;
                                var n29: Int = n25;
                                var cellMap=host._level==null?null:host._level.map;var extraMap:LevelMap;            var value24 = (n22 >= 0 && n22 < cellMap.wid && n23 >= 0 && n23 < cellMap.hei) && (!(cellMap.hasColl(n22, n23) && cellMap.collisions[n22 + n23 * cellMap.wid] & 4 == 0)) || (checkPlatforms && ({ extraMap = (host._level == null ? null : host._level.map); n22 >= 0 && n22 < extraMap.wid && n23 >= 0 && n23 < extraMap.hei && (extraMap.collisions[n22 + n23 * extraMap.wid] & 8 != 0 && (!(extraMap.hasColl(n22, n23 + 1)) || ({ var probeY: Int = n23 - 1; n22 >= 0 && n22 < extraMap.wid && probeY >= 0 && probeY < extraMap.hei && extraMap.collisions[n22 + probeY * extraMap.wid] & 512 != 0; }))); }));
                                var flag29: Bool;
                                if (!value24) {
                                    var levelMap19: LevelMap = (host._level == null ? null : host._level.map);
                                    var spot2: Int = cast(spot, Int);
                                    var wid12: Int = levelMap19.wid;
                                    var n30: Int = n22 + n23 * wid12;
                                    if (n30 >= levelMap19.fastSpots.length) {
                                        flag29 = false;
                                    } else {
                                        var fastSpot10: SpotFlags = levelMap19.fastSpots[n30];
                                        if (fastSpot10 != null && (spot2 > 31 ? fastSpot10.high : fastSpot10.low) & 1 << spot2 != 0) { flag29 = true; } else { flag29 = false; }
                                    }
                                } else {
                                    flag29 = true;
                                }
                                var flag30: Bool;
                                if (flag29) {
                                    var cellMap=host._level==null?null:host._level.map;var extraMap:LevelMap;            var value25 = (n24 >= 0 && n24 < cellMap.wid && n25 >= 0 && n25 < cellMap.hei) && (!(cellMap.hasColl(n24, n25) && cellMap.collisions[n24 + n25 * cellMap.wid] & 4 == 0)) || (checkPlatforms && ({ extraMap = (host._level == null ? null : host._level.map); n24 >= 0 && n24 < extraMap.wid && n25 >= 0 && n25 < extraMap.hei && (extraMap.collisions[n24 + n25 * extraMap.wid] & 8 != 0 && (!(extraMap.hasColl(n24, n25 + 1)) || ({ var probeY: Int = n25 - 1; n24 >= 0 && n24 < extraMap.wid && probeY >= 0 && probeY < extraMap.hei && extraMap.collisions[n24 + probeY * extraMap.wid] & 512 != 0; }))); }));
                                    var flag31: Bool;
                                    if (!value25) {
                                        var levelMap20: LevelMap = (host._level == null ? null : host._level.map);
                                        var spot3: Int = cast(spot, Int);
                                        var wid15: Int = levelMap20.wid;
                                        var n31: Int = n24 + n25 * wid15;
                                        if (n31 >= levelMap20.fastSpots.length) {
                                            flag31 = false;
                                        } else {
                                            var fastSpot11: SpotFlags = levelMap20.fastSpots[n31];
                                            if (fastSpot11 != null && (spot3 > 31 ? fastSpot11.high : fastSpot11.low) & 1 << spot3 != 0) { flag31 = true; } else { flag31 = false; }
                                        }
                                    } else {
                                        flag31 = true;
                                    }
                                    flag30 = !flag31;
                                } else {
                                    flag30 = true;
                                }
                                if (flag30) {
                                    sightCheckCase = false;
                                } else {
                                    var n32: Int = n25 - n23;
                                    var n33: Int = n24 - n22;
                                    var n34: Int = (n32 < 0 ? -n32 : n32);
                                    var n35: Int = (n33 < 0 ? -n33 : n33);
                                    var flag32: Bool = n34 > n35;
                                    if(flag32){
                                        n26 = n23;
                                        n27 = n22;
                                        n28 = n25;
                                        n29 = n24;
                                    }
                                    if (n28 < n26) {
                                        var n36: Int = n26;
                                        n26 = n28;
                                        n28 = n36;
                                        var n37: Int = n27;
                                        n27 = n29;
                                        n29 = n37;
                                    }
                                    var n38: Int = n28 - n26;
                                    var n39: Int = n29 - n27;
                                    var n40: Int = (n39 < 0 ? -n39 : n39);
                                    var n41: Int = Math.floor(n40);
                                    var n42: Int = Math.floor(n38 / 2.0);
                                    var n43: Int = n27;
                                    var n44: Int = (n27 < n29 ? 1 : -1);
                                    var flag33: Bool = true;
                                    if (flag32) {
                                        var value19=n28+1;
                                        for (i2 in n26...value19) {
                                            var cellMap=host._level==null?null:host._level.map;var extraMap:LevelMap;            var value26 = (n43 >= 0 && n43 < cellMap.wid && i2 >= 0 && i2 < cellMap.hei) && (!(cellMap.hasColl(n43, i2) && cellMap.collisions[n43 + i2 * cellMap.wid] & 4 == 0)) || (checkPlatforms && ({ extraMap = (host._level == null ? null : host._level.map); n43 >= 0 && n43 < extraMap.wid && i2 >= 0 && i2 < extraMap.hei && (extraMap.collisions[n43 + i2 * extraMap.wid] & 8 != 0 && (!(extraMap.hasColl(n43, i2 + 1)) || ({ var probeY: Int = i2 - 1; n43 >= 0 && n43 < extraMap.wid && probeY >= 0 && probeY < extraMap.hei && extraMap.collisions[n43 + probeY * extraMap.wid] & 512 != 0; }))); }));
                                            var flag34: Bool;
                                            if (!value26) {
                                                var levelMap21: LevelMap = (host._level == null ? null : host._level.map);
                                                var spot4: Int = cast(spot, Int);
                                                var wid17: Int = levelMap21.wid;
                                                var n45: Int = n43 + i2 * wid17;
                                                if (n45 >= levelMap21.fastSpots.length) {
                                                    flag34 = false;
                                                } else {
                                                    var fastSpot12: SpotFlags = levelMap21.fastSpots[n45];
                                                    if (fastSpot12 != null && (spot4 > 31 ? fastSpot12.high : fastSpot12.low) & 1 << spot4 != 0) { flag34 = true; } else { flag34 = false; }
                                                }
                                            } else {
                                                flag34 = true;
                                            }
                                            if (!flag34) {
                                                flag33 = false;
                                                break;
                                            }
                                            var n46: Int = n42 - n41;
                                            n42 = n46;
                                            if (n46 < 0) {
                                                n43 += n44;
                                                n42 += n38;
                                            }
                                        }
                                    } else {
                                        for (i3 in n26...(n28 + 1)) {
                                            var cellMap=host._level==null?null:host._level.map;var extraMap:LevelMap;            var value27 = (i3 >= 0 && i3 < cellMap.wid && n43 >= 0 && n43 < cellMap.hei) && (!(cellMap.hasColl(i3, n43) && cellMap.collisions[i3 + n43 * cellMap.wid] & 4 == 0)) || (checkPlatforms && ({ extraMap = (host._level == null ? null : host._level.map); i3 >= 0 && i3 < extraMap.wid && n43 >= 0 && n43 < extraMap.hei && (extraMap.collisions[i3 + n43 * extraMap.wid] & 8 != 0 && (!(extraMap.hasColl(i3, n43 + 1)) || ({ var probeY: Int = n43 - 1; i3 >= 0 && i3 < extraMap.wid && probeY >= 0 && probeY < extraMap.hei && extraMap.collisions[i3 + probeY * extraMap.wid] & 512 != 0; }))); }));
                                            var flag35: Bool;
                                            if (!value27) {
                                                var levelMap22: LevelMap = (host._level == null ? null : host._level.map);
                                                var spot5: Int = cast(spot, Int);
                                                var wid20: Int = levelMap22.wid;
                                                var n47: Int = i3 + n43 * wid20;
                                                if (n47 >= levelMap22.fastSpots.length) {
                                                    flag35 = false;
                                                } else {
                                                    var fastSpot13: SpotFlags = levelMap22.fastSpots[n47];
                                                    if (fastSpot13 != null && (spot5 > 31 ? fastSpot13.high : fastSpot13.low) & 1 << spot5 != 0) { flag35 = true; } else { flag35 = false; }
                                                }
                                            } else {
                                                flag35 = true;
                                            }
                                            if (!flag35) {
                                                flag33 = false;
                                                break;
                                            }
                                            var n48: Int = n42 - n41;
                                            n42 = n48;
                                            if (n48 < 0) {
                                                n43 += n44;
                                                n42 += n38;
                                            }
                                        }
                                    }
                                    sightCheckCase = flag33;
                                }
                            } else {
                                var n49: Int = n22;
                                var n50: Int = n23;
                                var n51: Int = n24;
                                var n52: Int = n25;
                                var isPositionEmpty=checkPlatforms?host.isPositionEmptyWithoutOneWay:host.isPositionEmpty;
                                if (!(isPositionEmpty(n22, n23) && isPositionEmpty(n24, n25))) {sightCheckCase=false;}else{
                                    var n53: Int = n25 - n23;
                                    var n54: Int = n24 - n22;
                                    var n55: Int = (n53 < 0 ? -n53 : n53);
                                    var n56: Int = (n54 < 0 ? -n54 : n54);
                                    var flag36: Bool = n55 > n56;
                                    if(flag36){
                                        n49 = n23;
                                        n50 = n22;
                                        n51 = n25;
                                        n52 = n24;
                                    }
                                    if (n51 < n49) {
                                        var n57: Int = n49;
                                        n49 = n51;
                                        n51 = n57;
                                        var n58: Int = n50;
                                        n50 = n52;
                                        n52 = n58;
                                    }
                                    var n59: Int = n51 - n49;
                                    var n60: Int = n52 - n50;
                                    var n61: Int = (n60 < 0 ? -n60 : n60);
                                    var n62: Int = Math.floor(n61);
                                    var n63: Int = Math.floor(n59 / 2.0);
                                    var n64: Int = n50;
                                    var n65: Int = (n50 < n52 ? 1 : -1);
                                    var flag37: Bool = true;
                                    if (flag36) {
                                        for (i4 in n49...(n51 + 1)) {
                                            if (!((isPositionEmpty(n64, i4)) : Bool)) {
                                                flag37 = false;
                                                break;
                                            }
                                            var n66: Int = n63 - n62;
                                            n63 = n66;
                                            if (n66 < 0) {
                                                n64 += n65;
                                                n63 += n59;
                                            }
                                        }
                                    } else {
                                        for (i5 in n49...(n51 + 1)) {
                                            if (!((isPositionEmpty(i5, n64)) : Bool)) {
                                                flag37 = false;
                                                break;
                                            }
                                            var n67: Int = n63 - n62;
                                            n63 = n67;
                                            if (n67 < 0) {
                                                n64 += n65;
                                                n63 += n59;
                                            }
                                        }
                                    }
                                    sightCheckCase = flag37;
                                }
                            }
                        }
                        flag27 = !sightCheckCase;
                    } else {
                        flag27 = true;
                    }
                } else {
                    flag27 = false;
                }
                if (flag27) {
                    dh.all[i].out = true;
                }
            }
            for (i6 in 0...dh.elementsCount) {
                var flag38: Bool;
                if (!dh.all[i6].out) {
                    var all2: tool.DecisionHelper.DecisionElement<en.Mob> = dh.all[i6];
                    var item6: en.Mob = all2.item;
                    var item7: en.Mob = item6;
                    var cx21: Int = self.cx;
                    var cx22: Float = cx21;
                    var xr6: Float = self.xr;
                    var value28: Float = (cx22 + xr6) * 24.0;
                    var cx23: Int = item7.cx;
                    var cx24: Float = cx23;
                    var xr7: Float = item7.xr;
                    var value29: Float = value28 - (cx24 + xr7) * 24.0;
                    flag38 = (value29 < 0.0 ? -value29 : value29) > 48.0 || (self.cy + self.yr) * 24.0 - self.hei * 0.5 < item7.get_headY() - 36.0 - self.radius || (self.cy + self.yr) * 24.0 - self.hei * 0.5 > (item7.cy + item7.yr) * 24.0 + 15.0;
                } else {
                    flag38 = false;
                }
                if (flag38) {
                    dh.all[i6].out = true;
                }
            }
            for (i7 in 0...dh.elementsCount) {
                if (!dh.all[i7].out) {
                    var all3: tool.DecisionHelper.DecisionElement<en.Mob> = dh.all[i7];
                    var score: Float = all3.score;
                    var all4: tool.DecisionHelper.DecisionElement<en.Mob> = dh.all[i7];
                    var item8: en.Mob = all4.item;
                    var item9: en.Mob = item8;
                    var value30: Float;
                    if (item9 == null) {
                        value30 = 99999.0;
                    } else {
                        var value31: Float;
                        if (item9 == null) {
                            value31 = 99999.0;
                        } else {
                            var hh=0.020833333333333332;var offX=(self.cx+self.xr)-(item9.cx+item9.xr);var offY=(self.cy+self.yr-hh*self.hei)-(item9.cy+item9.yr-hh*item9.hei);value31=offX*offX+offY*offY;
                        }
                        value30 = Math.sqrt(value31);
                    }
                    all3.score = score + -value30 * 0.5;
                }
            }
            var e4: en.Mob = dh.getBest();
            if (e4 != null) {
                var cd8: tool.Cooldown = this.cd;
                cd8._setF(1916796928, (cast 8) * this.cd.baseFps, false);
                this.releaseItem(false);
                this.controlsToHero();
                this.victim = e4;
                this.stopClimbing();
                this.collisionMode = CollisionMode.None;
                var cd9: tool.Cooldown = this.cd;
                cd9._unsetK(1170210816);
                var stunDuration=0.15;            if (stunDuration > 0.) {
                    var cd10: tool.Cooldown = this.cd;
                    cd10._setF(-1491075072, 0.15 * this.cd.baseFps, false);
                }
                var cd11: tool.Cooldown = this.cd;
                cd11._setF(-1493172224, 99999.0 * this.cd.baseFps, false);
            }
        }
        var tryGrabStuff: ((Entity) -> Bool) = function(e: Entity): Bool {
            var flag39:Bool;
            if (e.life > 0 && !e.destroyed && e._targetable) {
                var arg0Dir: Int = this.dir;
                var n68:Int=e==null?this.dir:((this.cx+this.xr)*24.>(e.cx+e.xr)*24.?-1:1);
                if (arg0Dir == n68) {
                    var checkPlatforms=false;var spot:Dynamic=null;var host:Entity=this;
                    var hasColl3:Bool;if(Std.is(e,en.inter.Door)||Std.is(e,en.active.EtheralDoorSocle)){var map=(this._level==null?null:this._level.map);hasColl3=map.hasColl(e.cx,e.cy);}else hasColl3=false;
                    var sightCheckCase: Bool;
                    if (hasColl3) {
                        sightCheckCase = this.sightCheckCase(e.cx-1,e.cy,(null:Null<Int>))||this.sightCheckCase(e.cx+1,e.cy,(null:Null<Int>));
                    } else {
                        var cx17: Int = this.cx;
                        var cx18: Float = cx17;
                        var xr4: Float = this.xr;
                        var n22: Int = Std.int((cx18 + xr4) * 24.0 / 24.0);
                        var cy11: Int = this.cy;
                        var cy12: Float = cy11;
                        var yr9: Float = this.yr;
                        var value22: Float = (cy12 + yr9) * 24.0;
                        var hei4: Float = this.hei;
                        var n23: Int = Std.int((value22 - hei4 * 0.5) / 24.0);
                        var cx19: Int = e.cx;
                        var cx20: Float = cx19;
                        var xr5: Float = e.xr;
                        var n24: Int = Std.int((cx20 + xr5) * 24.0 / 24.0);
                        var cy13: Int = e.cy;
                        var cy14: Float = cy13;
                        var yr10: Float = e.yr;
                        var value23: Float = (cy14 + yr10) * 24.0;
                        var hei5: Float = e.hei;
                        var n25: Int = Std.int((value23 - hei5 * 0.5) / 24.0);
                        if(spot!=null){
                            var n26: Int = n22;
                            var n27: Int = n23;
                            var n28: Int = n24;
                            var n29: Int = n25;
                            var cellMap=host._level==null?null:host._level.map;var extraMap:LevelMap;            var value24 = (n22 >= 0 && n22 < cellMap.wid && n23 >= 0 && n23 < cellMap.hei) && (!(cellMap.hasColl(n22, n23) && cellMap.collisions[n22 + n23 * cellMap.wid] & 4 == 0)) || (checkPlatforms && ({ extraMap = (host._level == null ? null : host._level.map); n22 >= 0 && n22 < extraMap.wid && n23 >= 0 && n23 < extraMap.hei && (extraMap.collisions[n22 + n23 * extraMap.wid] & 8 != 0 && (!(extraMap.hasColl(n22, n23 + 1)) || ({ var probeY: Int = n23 - 1; n22 >= 0 && n22 < extraMap.wid && probeY >= 0 && probeY < extraMap.hei && extraMap.collisions[n22 + probeY * extraMap.wid] & 512 != 0; }))); }));
                            var flag29: Bool;
                            if (!value24) {
                                var levelMap19: LevelMap = (host._level == null ? null : host._level.map);
                                var spot2: Int = cast(spot, Int);
                                var wid12: Int = levelMap19.wid;
                                var n30: Int = n22 + n23 * wid12;
                                if (n30 >= levelMap19.fastSpots.length) {
                                    flag29 = false;
                                } else {
                                    var fastSpot10: SpotFlags = levelMap19.fastSpots[n30];
                                    if (fastSpot10 != null && (spot2 > 31 ? fastSpot10.high : fastSpot10.low) & 1 << spot2 != 0) { flag29 = true; } else { flag29 = false; }
                                }
                            } else {
                                flag29 = true;
                            }
                            var flag30: Bool;
                            if (flag29) {
                                var cellMap=host._level==null?null:host._level.map;var extraMap:LevelMap;            var value25 = (n24 >= 0 && n24 < cellMap.wid && n25 >= 0 && n25 < cellMap.hei) && (!(cellMap.hasColl(n24, n25) && cellMap.collisions[n24 + n25 * cellMap.wid] & 4 == 0)) || (checkPlatforms && ({ extraMap = (host._level == null ? null : host._level.map); n24 >= 0 && n24 < extraMap.wid && n25 >= 0 && n25 < extraMap.hei && (extraMap.collisions[n24 + n25 * extraMap.wid] & 8 != 0 && (!(extraMap.hasColl(n24, n25 + 1)) || ({ var probeY: Int = n25 - 1; n24 >= 0 && n24 < extraMap.wid && probeY >= 0 && probeY < extraMap.hei && extraMap.collisions[n24 + probeY * extraMap.wid] & 512 != 0; }))); }));
                                var flag31: Bool;
                                if (!value25) {
                                    var levelMap20: LevelMap = (host._level == null ? null : host._level.map);
                                    var spot3: Int = cast(spot, Int);
                                    var wid15: Int = levelMap20.wid;
                                    var n31: Int = n24 + n25 * wid15;
                                    if (n31 >= levelMap20.fastSpots.length) {
                                        flag31 = false;
                                    } else {
                                        var fastSpot11: SpotFlags = levelMap20.fastSpots[n31];
                                        if (fastSpot11 != null && (spot3 > 31 ? fastSpot11.high : fastSpot11.low) & 1 << spot3 != 0) { flag31 = true; } else { flag31 = false; }
                                    }
                                } else {
                                    flag31 = true;
                                }
                                flag30 = !flag31;
                            } else {
                                flag30 = true;
                            }
                            if (flag30) {
                                sightCheckCase = false;
                            } else {
                                var n32: Int = n25 - n23;
                                var n33: Int = n24 - n22;
                                var n34: Int = (n32 < 0 ? -n32 : n32);
                                var n35: Int = (n33 < 0 ? -n33 : n33);
                                var flag32: Bool = n34 > n35;
                                if(flag32){
                                    n26 = n23;
                                    n27 = n22;
                                    n28 = n25;
                                    n29 = n24;
                                }
                                if (n28 < n26) {
                                    var n36: Int = n26;
                                    n26 = n28;
                                    n28 = n36;
                                    var n37: Int = n27;
                                    n27 = n29;
                                    n29 = n37;
                                }
                                var n38: Int = n28 - n26;
                                var n39: Int = n29 - n27;
                                var n40: Int = (n39 < 0 ? -n39 : n39);
                                var n41: Int = Math.floor(n40);
                                var n42: Int = Math.floor(n38 / 2.0);
                                var n43: Int = n27;
                                var n44: Int = (n27 < n29 ? 1 : -1);
                                var flag33: Bool = true;
                                if (flag32) {
                                    var value19=n28+1;
                                    for (i2 in n26...value19) {
                                        var cellMap=host._level==null?null:host._level.map;var extraMap:LevelMap;            var value26 = (n43 >= 0 && n43 < cellMap.wid && i2 >= 0 && i2 < cellMap.hei) && (!(cellMap.hasColl(n43, i2) && cellMap.collisions[n43 + i2 * cellMap.wid] & 4 == 0)) || (checkPlatforms && ({ extraMap = (host._level == null ? null : host._level.map); n43 >= 0 && n43 < extraMap.wid && i2 >= 0 && i2 < extraMap.hei && (extraMap.collisions[n43 + i2 * extraMap.wid] & 8 != 0 && (!(extraMap.hasColl(n43, i2 + 1)) || ({ var probeY: Int = i2 - 1; n43 >= 0 && n43 < extraMap.wid && probeY >= 0 && probeY < extraMap.hei && extraMap.collisions[n43 + probeY * extraMap.wid] & 512 != 0; }))); }));
                                        var flag34: Bool;
                                        if (!value26) {
                                            var levelMap21: LevelMap = (host._level == null ? null : host._level.map);
                                            var spot4: Int = cast(spot, Int);
                                            var wid17: Int = levelMap21.wid;
                                            var n45: Int = n43 + i2 * wid17;
                                            if (n45 >= levelMap21.fastSpots.length) {
                                                flag34 = false;
                                            } else {
                                                var fastSpot12: SpotFlags = levelMap21.fastSpots[n45];
                                                if (fastSpot12 != null && (spot4 > 31 ? fastSpot12.high : fastSpot12.low) & 1 << spot4 != 0) { flag34 = true; } else { flag34 = false; }
                                            }
                                        } else {
                                            flag34 = true;
                                        }
                                        if (!flag34) {
                                            flag33 = false;
                                            break;
                                        }
                                        var n46: Int = n42 - n41;
                                        n42 = n46;
                                        if (n46 < 0) {
                                            n43 += n44;
                                            n42 += n38;
                                        }
                                    }
                                } else {
                                    for (i3 in n26...(n28 + 1)) {
                                        var cellMap=host._level==null?null:host._level.map;var extraMap:LevelMap;            var value27 = (i3 >= 0 && i3 < cellMap.wid && n43 >= 0 && n43 < cellMap.hei) && (!(cellMap.hasColl(i3, n43) && cellMap.collisions[i3 + n43 * cellMap.wid] & 4 == 0)) || (checkPlatforms && ({ extraMap = (host._level == null ? null : host._level.map); i3 >= 0 && i3 < extraMap.wid && n43 >= 0 && n43 < extraMap.hei && (extraMap.collisions[i3 + n43 * extraMap.wid] & 8 != 0 && (!(extraMap.hasColl(i3, n43 + 1)) || ({ var probeY: Int = n43 - 1; i3 >= 0 && i3 < extraMap.wid && probeY >= 0 && probeY < extraMap.hei && extraMap.collisions[i3 + probeY * extraMap.wid] & 512 != 0; }))); }));
                                        var flag35: Bool;
                                        if (!value27) {
                                            var levelMap22: LevelMap = (host._level == null ? null : host._level.map);
                                            var spot5: Int = cast(spot, Int);
                                            var wid20: Int = levelMap22.wid;
                                            var n47: Int = i3 + n43 * wid20;
                                            if (n47 >= levelMap22.fastSpots.length) {
                                                flag35 = false;
                                            } else {
                                                var fastSpot13: SpotFlags = levelMap22.fastSpots[n47];
                                                if (fastSpot13 != null && (spot5 > 31 ? fastSpot13.high : fastSpot13.low) & 1 << spot5 != 0) { flag35 = true; } else { flag35 = false; }
                                            }
                                        } else {
                                            flag35 = true;
                                        }
                                        if (!flag35) {
                                            flag33 = false;
                                            break;
                                        }
                                        var n48: Int = n42 - n41;
                                        n42 = n48;
                                        if (n48 < 0) {
                                            n43 += n44;
                                            n42 += n38;
                                        }
                                    }
                                }
                                sightCheckCase = flag33;
                            }
                        } else {
                            var n49: Int = n22;
                            var n50: Int = n23;
                            var n51: Int = n24;
                            var n52: Int = n25;
                            var isPositionEmpty=checkPlatforms?host.isPositionEmptyWithoutOneWay:host.isPositionEmpty;
                            if (!(isPositionEmpty(n22, n23) && isPositionEmpty(n24, n25))) {sightCheckCase=false;}else{
                                var n53: Int = n25 - n23;
                                var n54: Int = n24 - n22;
                                var n55: Int = (n53 < 0 ? -n53 : n53);
                                var n56: Int = (n54 < 0 ? -n54 : n54);
                                var flag36: Bool = n55 > n56;
                                if(flag36){
                                    n49 = n23;
                                    n50 = n22;
                                    n51 = n25;
                                    n52 = n24;
                                }
                                if (n51 < n49) {
                                    var n57: Int = n49;
                                    n49 = n51;
                                    n51 = n57;
                                    var n58: Int = n50;
                                    n50 = n52;
                                    n52 = n58;
                                }
                                var n59: Int = n51 - n49;
                                var n60: Int = n52 - n50;
                                var n61: Int = (n60 < 0 ? -n60 : n60);
                                var n62: Int = Math.floor(n61);
                                var n63: Int = Math.floor(n59 / 2.0);
                                var n64: Int = n50;
                                var n65: Int = (n50 < n52 ? 1 : -1);
                                var flag37: Bool = true;
                                if (flag36) {
                                    for (i4 in n49...(n51 + 1)) {
                                        if (!((isPositionEmpty(n64, i4)) : Bool)) {
                                            flag37 = false;
                                            break;
                                        }
                                        var n66: Int = n63 - n62;
                                        n63 = n66;
                                        if (n66 < 0) {
                                            n64 += n65;
                                            n63 += n59;
                                        }
                                    }
                                } else {
                                    for (i5 in n49...(n51 + 1)) {
                                        if (!((isPositionEmpty(i5, n64)) : Bool)) {
                                            flag37 = false;
                                            break;
                                        }
                                        var n67: Int = n63 - n62;
                                        n63 = n67;
                                        if (n67 < 0) {
                                            n64 += n65;
                                            n63 += n59;
                                        }
                                    }
                                }
                                sightCheckCase = flag37;
                            }
                        }
                    }var value5=sightCheckCase;
                    flag39 = !value5;
                } else {
                    flag39 = true;
                }
            } else {
                flag39 = true;
            }
            if (flag39) {
                return false;
            }
            var value32: Float = (this.cx + this.xr) * 24.0 - (e.cx + e.xr) * 24.0;
            if ((value32 < 0.0 ? -value32 : value32) > 48.0 || (this.cy + this.yr) * 24.0 - this.hei * 0.5 < e.get_headY() - 36.0 - this.radius || (this.cy + this.yr) * 24.0 - this.hei * 0.5 > (this.cy + this.yr) * 24.0 + 15.0) {
                return false;
            }
            var arg0Cd: tool.Cooldown = this.cd;
            arg0Cd._setF(1916796928, (cast 8) * this.cd.baseFps, false);
            this.releaseItem(false);
            this.grabbed = e;
            var arg0Cd2: tool.Cooldown = this.cd;
            arg0Cd2._unsetK(1170210816);
            var arg0Cd3=this.cd;
            arg0Cd3._setF(-1488977920, 99999.0 * this.cd.baseFps, false);
            var arg0Cd4: tool.Cooldown = this.cd;
            arg0Cd4._setF(-1493172224, 99999.0 * this.cd.baseFps, false);
            return true;
        };
        if (this.attachedToHero && this.victim == null && this.grabbed == null && !this.cd._hasSetF(-1488977920, 0.03 * this.cd.baseFps, false) && !this.cd.fastCheck.exists(1166016512)) {
            for (e2 in (cast pr.Level.inlineL41(this._level.entitiesByClass, 41031) : Array<en.active.Turret>)) {
                if(!e2.canBeGrabbedByHomunculus()||super.isOpponent(e2))continue;if(tryGrabStuff(e2)){
                    break;
                }
            }
            if (this.grabbed == null) {
                for (e3 in (cast pr.Level.inlineL41(this._level.entitiesByClass, 51275) : Array<en.inter.ExplosiveBarrel>)) {
                    if(!e3.canBeGrabbedByHomunculus())continue;if(tryGrabStuff(e3)){
                        e3.setActivatedByHero(true);
                        e3.activate();
                        break;}
                }
            }
        }
        if (this.grabbed != null) {
            var grabbed: Entity = this.grabbed;
            if (grabbed.life > 0 && !grabbed.destroyed) {
                this.grabbed.setAffectS(38, 0.2);
                this.relocate(this.grabbed);
            } else {
                this.comeBack();
            }
        }
        if ((this.victim != null || this.grabbed != null) && !this.cd.fastCheck.exists(1166016512) && !this.cd.fastCheck.exists(1916796928)) {
            this.comeBack();
        }
        var flag40: Bool;
        if (this.attachedToHero && !this.cd.fastCheck.exists(1166016512)) {
            var gameHero6: en.Hero = this._level.game.hero;
            var value33: Float;
            if (gameHero6 == null) {
                value33 = 99999.0;
            } else {
                var value34: Float;
                if (gameHero6 == null) {
                    value34 = 99999.0;
                } else {
                    var rpHalf3 = 0.020833333333333332;
                    var value35: Float = this.cx + this.xr - (gameHero6.cx + gameHero6.xr);
                    var value36: Float = this.cy + this.yr - rpHalf3 * this.hei - (gameHero6.cy + gameHero6.yr - rpHalf3 * gameHero6.hei);
                    value34 = value35 * value35 + value36 * value36;
                }
                value33 = Math.sqrt(value34);
            }
            flag40 = value33 >= (cast 22);
        } else {
            flag40 = false;
        }
        if (flag40) {
            this.comeBack();
        }
        if (this.victim != null) {
            var victim: en.Mob = this.victim;
            if(victim.life<=0||victim.destroyed||!this.victim.canBeGrabbedByHomunculus())this.comeBack();else{
                super.cancelVelocities();
                if (this.cd.fastCheck.exists(-1491075072)) {
                    this.victim.setAffectS(15, 0.1);
                }
                var stunDuration=0.15;            if (stunDuration > 0. && (cast 0) != 0.0) {
                    this.victim.setAffectS(15, 0.15);
                }
                if (!this.cd._hasSetF(1918894080, 0.2 * this.cd.baseFps, false)) {
                    var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromHero(this, (cast 60) * 0.2, null);
                    a.addTag(7);
                    tool.atk.AttackUtils.hit(a, this.victim);
                    if (this._level.game.user.br_hasAggressiveMobs() && Std.is(this.victim, en.Mob)) {
                        this.victim.setNemesisTarget(this._level.game.hero);
                    }
                }
            }
        }
        if (!this._level.game.hasCinematic()) {
            this.bodyScale+=(1.-this.bodyScale)*0.3;
        }
    }

    public override function onCooldownEnd(k: String, subIndex: Int): Void {
        super.onCooldownEnd(k, subIndex);
        if (k == "holdJumpLock") {
            this.isHoldJumpLock = false;
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.Homunculus.__eclids;
    }
}
