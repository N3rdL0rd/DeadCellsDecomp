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
        var var29: Bool;
        if (pr.Game.ME != null && !pr.Game.ME.destroyed && pr.Game.ME.hero != null) {
            var hero2: en.Hero = pr.Game.ME.hero;
            var29 = !(hero2.life > 0 && !hero2.destroyed);
        } else {
            var29 = true;
        }
        if (var29) {
            return;
        }
        if (!pr.Game.ME.hasCinematic()) {
            return;
        }
        var homuncSkill: tool.mainSkills.Homunculus = (cast pr.Game.ME.hero.mainSkillsManager.getMainSkill(tool.mainSkills.Homunculus) : tool.mainSkills.Homunculus);
        if (homuncSkill == null) {
            return;
        }
        var var40: Bool;
        if (homuncSkill.hero._level != null) {
            var homuncSkillHero: en.Hero = homuncSkill.hero;
            var40 = homuncSkillHero.life > 0 && !homuncSkillHero.destroyed;
        } else {
            var40 = false;
        }
        if (var40 && (cast homuncSkill.hero._level.entitiesByClass.get(17969) : Array<en.Homunculus>).length > 0) {
            var h: en.Homunculus = (cast homuncSkill.hero._level.entitiesByClass.get(17969) : Array<en.Homunculus>)[0];
            if (h != null && h.life > 0 && !h.destroyed && h.cx == cx && h.cy == cy && h.attachedToHero) {
                h.comeBack();
            }
        }
    }
    public static var __clid: Int = hxbit.Serializer.registerClass(en.Homunculus);

    public var forCinematic: Bool;
    public var attachedToHero: Bool;
    public var frameWalkSpd: Float;
    public var frameClimbSpeed: Float;
    public var moveCos: Float;
    public var accelFactor: Float;
    public var jumpExtra: Int;
    public var wallClimbing: Bool;
    public var rotation: Float;
    public var color: Int;
    public var hasMoveSounds: Bool;
    public var victim: en.Mob;
    public var grabbed: Entity;
    public var item: Entity;
    public var ignoredItem: Entity;
    public var focused: en.Interactive;
    public var sourceSkill: tool.mainSkills.Homunculus;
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
        this.wallClimbing = false;
        this.jumpExtra = 0;
        this.accelFactor = 0.0;
        this.moveCos = 0.0;
        this.frameClimbSpeed = 0.0;
        this.frameWalkSpd = 0.0;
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
            var var17: Int = (heroSurvivalTier < heroTacticTier ? heroTacticTier : heroSurvivalTier);
            var var18: Int = (var17 < heroBrutalityTier ? heroBrutalityTier : var17);
            super.setBrutalityTier(var18);
            super.setSurvivalTier(var18);
            super.setTacticTier(var18);
        }
        var cd2: tool.Cooldown = this.cd;
        cd2._setF(801112064, 0.28 * this.cd.baseFps, false);
        var cd3: tool.Cooldown = this.cd;
        cd3._setF(803209216, 99999.0 * this.cd.baseFps, false);
        this.isAlwaysUpdated = true;
    }

    public static var __eclids: Array<Int> = [17969, 38538];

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
        var var6: Array<HSprite> = ([] : Array<HSprite>);
        var6[8] = cast null;
        this.parts = var6;
        var partsLength2: Int = this.parts.length;
        var var72: Array<HSprite> = ([] : Array<HSprite>);
        if (partsLength2 > 0) {
            var72[partsLength2 - 1] = cast null;
        }
        this.backParts = var72;
        var assetsGameElements: SpriteLib = Assets.gameElements;
        var frameZero: Int = 0;
        if (frameZero < 0 || !assetsGameElements.groups.exists("bodyPart") || (assetsGameElements.groups.get("bodyPart") : LibGroup).frames.length <= frameZero) {
            throw "Unknown group " + "bodyPart";
        }
        var max: Int = (assetsGameElements.groups.get("bodyPart") : LibGroup).frames.length;
        for (i in 0...this.parts.length) {
            var var28: Null<Int>;
            var28 = i % max;
            var var29: Null<Float>;
            var29 = 0.5;
            var var30: Null<Float>;
            var30 = 0.9;
            var rtSpriteSmooth38: Null<Bool> = null;
            var rtSpriteParent38: h2d.Object<Dynamic> = null;
            if (var30 == null) {
                var30 = 0.0;
            }
            if (var29 == null) {
                var29 = 0.0;
            }
            if (var28 == null) {
                var28 = 0;
            }
            var e1: HSprite;
            e1 = new HSprite(Assets.gameElements, "bodyPart", var28);
            if (rtSpriteParent38 != null) {
                rtSpriteParent38.addChild(e1);
            }
            var e1Pivot: SpritePivot;
            e1Pivot = e1.pivot;
            e1Pivot.centerFactorX = cast(var29, Float);
            e1Pivot.centerFactorY = cast(var30, Float);
            e1Pivot.usingFactor = true;
            e1Pivot.isUndefined = false;
            if (rtSpriteSmooth38 != null) {
                e1.smooth = rtSpriteSmooth38;
            }
            var e1Color: h3d.Vector;
            e1Color = e1.color;
            var var105: Null<Float>;
            var105 = 1.0;
            if (var105 == null) {
                var105 = 1.0;
            }
            var var27: Int;
            var27 = Std.int(cast(var105, Float) * 255.0);
            var27 = var27 << 24;
            var27 = var27 | 5189122;
            e1Color.x = (var27 >> 16 & 255) / 255.0;
            e1Color.y = (var27 >> 8 & 255) / 255.0;
            e1Color.z = (var27 & 255) / 255.0;
            e1Color.w = (var27 >>> 24) / 255.0;
            this._level.scroller.addChildAt(e1, layer);
            this.backParts[i] = e1;
        }
        for (i in 0...this.parts.length) {
            var var138: Null<Int>;
            var138 = i % max;
            var var140: Null<Float>;
            var140 = 0.5;
            var var142: Null<Float>;
            var142 = 0.9;
            var rtSpriteSmooth86: Null<Bool> = null;
            var rtSpriteParent86: h2d.Object<Dynamic> = null;
            if (var142 == null) {
                var142 = 0.0;
            }
            if (var140 == null) {
                var140 = 0.0;
            }
            if (var138 == null) {
                var138 = 0;
            }
            var e11: HSprite;
            e11 = new HSprite(Assets.gameElements, "bodyPart", var138);
            if (rtSpriteParent86 != null) {
                rtSpriteParent86.addChild(e11);
            }
            var e11Pivot: SpritePivot;
            e11Pivot = e11.pivot;
            e11Pivot.centerFactorX = cast(var140, Float);
            e11Pivot.centerFactorY = cast(var142, Float);
            e11Pivot.usingFactor = true;
            e11Pivot.isUndefined = false;
            if (rtSpriteSmooth86 != null) {
                e11.smooth = rtSpriteSmooth86;
            }
            var var163: Int = (i % 3 == 0 ? 5189122 : this.color);
            var e11Color: h3d.Vector;
            e11Color = e11.color;
            var var166: Null<Float>;
            var166 = 1.0;
            if (var166 == null) {
                var166 = 1.0;
            }
            var var174: Int;
            var174 = Std.int(cast(var166, Float) * 255.0) << 24 | var163;
            e11Color.x = (var174 >> 16 & 255) / 255.0;
            e11Color.y = (var174 >> 8 & 255) / 255.0;
            e11Color.z = (var174 & 255) / 255.0;
            e11Color.w = (var174 >>> 24) / 255.0;
            this._level.scroller.addChildAt(e11, layer);
            this.parts[i] = e11;
        }
        var var203: Null<Int> = 0;
        var var205: Null<Float> = 0.5;
        var var207: Null<Float> = 0.5;
        var rtSpriteSmooth128: Null<Bool> = null;
        var rtSpriteParent128: h2d.Object<Dynamic> = null;
        if (var207 == null) {
            var207 = 0.0;
        }
        if (var205 == null) {
            var205 = 0.0;
        }
        if (var203 == null) {
            var203 = 0;
        }
        var hSprite: HSprite = new HSprite(Assets.fx, "fxSmallStar", var203);
        if (rtSpriteParent128 != null) {
            rtSpriteParent128.addChild(hSprite);
        }
        var pivot2: SpritePivot = hSprite.pivot;
        pivot2.centerFactorX = cast(var205, Float);
        pivot2.centerFactorY = cast(var207, Float);
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        if (rtSpriteSmooth128 != null) {
            hSprite.smooth = rtSpriteSmooth128;
        }
        this.eye = hSprite;
        var eye2: HSprite = this.eye;
        eye2.posChanged = true;
        eye2.rotation = 1.57;
        var eyeColor: h3d.Vector = this.eye.color;
        var var231: Null<Float> = 1.0;
        if (var231 == null) {
            var231 = 1.0;
        }
        var var240: Int = Std.int(cast(var231, Float) * 255.0) << 24 | 16760576;
        eyeColor.x = (var240 >> 16 & 255) / 255.0;
        eyeColor.y = (var240 >> 8 & 255) / 255.0;
        eyeColor.z = (var240 & 255) / 255.0;
        eyeColor.w = (var240 >>> 24) / 255.0;
        var eye3: HSprite = this.eye;
        eye3.posChanged = true;
        eye3.x = (this.cx + this.xr) * 24.0;
        eye3.posChanged = true;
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
        var fxSb2: HSpriteBatch = this.fxSb;
        fxSb2.posChanged = true;
        fxSb2.x = this.spr.x;
        fxSb2.posChanged = true;
        fxSb2.y = this.spr.y;
        var eye2: HSprite = this.eye;
        eye2.posChanged = true;
        eye2.x = this.spr.x;
        eye2.posChanged = true;
        eye2.y = this.spr.y;
        var parts2: Array<HSprite> = cast this.parts;
        var p: HSprite = null;
        for (p_it in parts2) {
            p = p_it;
            p.posChanged = true;
            p.x = this.spr.x;
            p.posChanged = true;
            p.y = this.spr.y;
        }
        for (p in this.backParts) {
            p.posChanged = true;
            p.x = this.spr.x;
            p.posChanged = true;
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

    public override function setSpriteParent(parent: h2d.Object<Dynamic>): Void {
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
        var fxSb2: HSpriteBatch = this.fxSb;
        if (fxSb2 != null && fxSb2.parent != null) {
            fxSb2.parent.removeChild(fxSb2);
        }
        var eye2: HSprite = this.eye;
        if (eye2 != null && eye2.parent != null) {
            eye2.parent.removeChild(eye2);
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
        var ligamentSb2: HSpriteBatch = this.ligamentSb;
        if (ligamentSb2 != null && ligamentSb2.parent != null) {
            ligamentSb2.parent.removeChild(ligamentSb2);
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
        var var2: Int = (dir >= 0 ? 1 : -1);
        if (this.onDirChange != null && this.dir != var2) {
            this.onDirChange(var2);
        }
        this.dir = var2;
        var cd2: tool.Cooldown = this.cd;
        cd2._setF(1170210816, 0.2 * this.cd.baseFps, false);
    }

    public function comeBack(): Void {
        if (this.life <= 0 || this.destroyed || this.cd.fastCheck.exists(1166016512) || !this.attachedToHero) {
            return;
        }
        var var46: Bool;
        if (this.sourceSkill != null) {
            var var41: Bool;
            if (this.victim != null) {
                var victim2: en.Mob;
                victim2 = this.victim;
                var41 = victim2.life > 0 && !victim2.destroyed;
            } else {
                var41 = false;
            }
            if (!var41) {
                if (this.grabbed != null) {
                    var grabbed2: Entity;
                    grabbed2 = this.grabbed;
                    var46 = grabbed2.life > 0 && !grabbed2.destroyed;
                } else {
                    var46 = false;
                }
            } else {
                var46 = true;
            }
        } else {
            var46 = false;
        }
        if (var46) {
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
        var var3: LevelMap = (this._level == null ? null : this._level.map);
        var var17: Int;
        if (x >= 0 && x < var3.wid && y >= 0 && y < var3.hei) {
            var17 = var3.collisions[x + y * var3.wid];
        } else {
            return false;
        }
        return var17 & 64 != 0;
    }

    public function isUsingJumpInputs(): Bool {
        var var17: Bool;
        var var87: Bool;
        var var154: Bool;
        var var168: Bool;
        var controller2: tool.Controller.ControllerAccess = this.controller;
        var __clAction1: Int = 0;
        if (!controller2.manualLock && !controller2.parent.isLocked && (controller2.parent.exclusiveId == null || controller2.parent.exclusiveId == controller2.id) && !(Sys.time() < controller2.parent.suspendTimer)) {
            var parent2: tool.Controller = controller2.parent;
            if (!parent2.padIsPressed(parent2.get_bindings().padA[__clAction1]) && !parent2.padIsPressed(parent2.get_bindings().padB[__clAction1]) && !parent2.padIsPressed(parent2.get_bindings().padC[__clAction1])) {
                var var53: Int = parent2.get_bindings().primary[__clAction1];
                var var61: Bool = (parent2.mode & tool.Controller.ENABLE_KEY == 0 || var53 < 0 ? false : hxd.Key.isPressed(var53));
                if (!var61) {
                    var var65: Int = parent2.get_bindings().secondary[__clAction1];
                    if (parent2.mode & tool.Controller.ENABLE_KEY == 0 || var65 < 0) {
                        var17 = false;
                    } else {
                        var17 = hxd.Key.isPressed(var65);
                    }
                } else {
                    var17 = true;
                }
                if (!var17) {
                    var var77: Int = parent2.get_bindings().third[__clAction1];
                    var87 = (parent2.mode & tool.Controller.ENABLE_KEY == 0 || var77 < 0 ? false : hxd.Key.isPressed(var77));
                } else {
                    var87 = true;
                }
            } else {
                var87 = true;
            }
        } else {
            var87 = false;
        }
        if (!var87) {
            var controller3: tool.Controller.ControllerAccess = this.controller;
            var __clAction2: Int = 0;
            if (!controller3.manualLock && !controller3.parent.isLocked && (controller3.parent.exclusiveId == null || controller3.parent.exclusiveId == controller3.id) && !(Sys.time() < controller3.parent.suspendTimer)) {
                var parent3: tool.Controller = controller3.parent;
                if (!parent3.padIsDown(parent3.get_bindings().padA[__clAction2]) && !parent3.padIsDown(parent3.get_bindings().padB[__clAction2]) && !parent3.padIsDown(parent3.get_bindings().padC[__clAction2])) {
                    var var131: Int = parent3.get_bindings().primary[__clAction2];
                    var var141: Bool = (parent3.mode & tool.Controller.ENABLE_KEY == 0 || var131 < 0 ? false : hxd.Key.isDown(var131));
                    if (!var141) {
                        var var145: Int = parent3.get_bindings().secondary[__clAction2];
                        if (parent3.mode & tool.Controller.ENABLE_KEY == 0 || var145 < 0) {
                            var154 = false;
                        } else {
                            var154 = hxd.Key.isDown(var145);
                        }
                    } else {
                        var154 = true;
                    }
                    if (!var154) {
                        var var158: Int = parent3.get_bindings().third[__clAction2];
                        var168 = (parent3.mode & tool.Controller.ENABLE_KEY == 0 || var158 < 0 ? false : hxd.Key.isDown(var158));
                    } else {
                        var168 = true;
                    }
                } else {
                    var168 = true;
                }
            } else {
                var168 = false;
            }
        } else {
            return true;
        }
        if (var168 && Main.ME.options.holdToJump) {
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
        var var155: Bool;
        if (!this.cd.fastCheck.exists(1166016512)) {
            var controller2: tool.Controller.ControllerAccess = this.controller;
            var155 = controller2.manualLock || controller2.parent.isLocked || controller2.parent.exclusiveId != null && controller2.parent.exclusiveId != controller2.id || Sys.time() < controller2.parent.suspendTimer;
        } else {
            var155 = true;
        }
        if (!var155 && !this.forCinematic && !this._level.game.hasCinematic() && !this.cd.fastCheck.exists(255852544) && !this.cd.fastCheck.exists(801112064)) {
            if (!this.wallClimbing) {
                var controller5: tool.Controller.ControllerAccess = this.controller;
                var var170: Int = (Main.ME.options.invertPlayerMovements ? -1 : 1);
                var movementSticks: Array<Int> = controller5.getMovementSticks(null);
                var var183=({var neg=11;var pos=13;var zone=controller5.leftDeadZone;if(controller5.isInputLocked()){0.;}else if(controller5.parent.isHeld(neg)){-1.*var170;}else if(controller5.parent.isHeld(pos)){1.*var170;}else if(controller5.parent.gc==null){0.;}else{var total=0.;for(stick in movementSticks){var gp=controller5.parent.gc;     var requested:Float=zone==null?-1.:({var amount:Float=cast(zone,Float);amount<0.?0.:(amount>1.?1.:amount);});     var result:Float;     if(gp.device!=null){         var idx=GamePad.MAPPING[stick];         var value:Float=idx > -1 && idx < gp.device.values.length ? gp.device.values[idx]:0.;         var dead:Float=requested<0.?gp.deadZone:requested;         result=value > -dead && value < dead?0.:value;     }else result=0.;     total+=result;}total*var170;}});
                if (var183 < 0.0) {
                    if (this.dir != -1 && this.dx != 0.0) {
                        this.accelFactor = 0.0;
                    }
                    {var face=-1;                if (this.onDirChange != null && this.dir != face) {
                            this.onDirChange(face);
                        }
                        this.dir = face;}
                    var controller3: tool.Controller.ControllerAccess = this.controller;
                    var var341: Int = (Main.ME.options.invertPlayerMovements ? -1 : 1);
                    var movementSticks2: Array<Int> = controller3.getMovementSticks(null);
                    var var22 = ({var neg=11;var pos=13;var zone=controller3.leftDeadZone;if(controller3.isInputLocked()){0.;}else if(controller3.parent.isHeld(neg)){-1.*var341;}else if(controller3.parent.isHeld(pos)){1.*var341;}else if(controller3.parent.gc==null){0.;}else{var total=0.;for(stick in movementSticks2){var gp=controller3.parent.gc;     var requested:Float=zone==null?-1.:({var amount:Float=cast(zone,Float);amount<0.?0.:(amount>1.?1.:amount);});     var result:Float;     if(gp.device!=null){         var idx=GamePad.MAPPING[stick];         var value:Float=idx > -1 && idx < gp.device.values.length ? gp.device.values[idx]:0.;         var dead:Float=requested<0.?gp.deadZone:requested;         result=value > -dead && value < dead?0.:value;     }else result=0.;     total+=result;}total*var341;}});
                    var axis=var22;var var48 = (axis < 0.0 ? -axis : axis);
                    this.frameWalkSpd = var48;
                }
                var controller6: tool.Controller.ControllerAccess = this.controller;
                var var538: Int = (Main.ME.options.invertPlayerMovements ? -1 : 1);
                var movementSticks3: Array<Int> = controller6.getMovementSticks(null);
                {var var22 = ({var neg=11;var pos=13;var zone=controller6.leftDeadZone;if(controller6.isInputLocked()){0.;}else if(controller6.parent.isHeld(neg)){-1.*var538;}else if(controller6.parent.isHeld(pos)){1.*var538;}else if(controller6.parent.gc==null){0.;}else{var total=0.;for(stick in movementSticks3){var gp=controller6.parent.gc;     var requested:Float=zone==null?-1.:({var amount:Float=cast(zone,Float);amount<0.?0.:(amount>1.?1.:amount);});     var result:Float;     if(gp.device!=null){         var idx=GamePad.MAPPING[stick];         var value:Float=idx > -1 && idx < gp.device.values.length ? gp.device.values[idx]:0.;         var dead:Float=requested<0.?gp.deadZone:requested;         result=value > -dead && value < dead?0.:value;     }else result=0.;     total+=result;}total*var538;}});
                    if (var22 > 0.0) {
                        if (this.dir != 1 && this.dx != 0.0) {
                            this.accelFactor = 0.0;
                        }
                        {var face=1;                if (this.onDirChange != null && this.dir != face) {
                                this.onDirChange(face);
                            }
                            this.dir = face;}
                        var controller4: tool.Controller.ControllerAccess = this.controller;
                        var var747: Int = (Main.ME.options.invertPlayerMovements ? -1 : 1);
                        var movementSticks4: Array<Int> = controller4.getMovementSticks(null);
                        var var762=({var neg=11;var pos=13;var zone=controller4.leftDeadZone;if(controller4.isInputLocked()){0.;}else if(controller4.parent.isHeld(neg)){-1.*var747;}else if(controller4.parent.isHeld(pos)){1.*var747;}else if(controller4.parent.gc==null){0.;}else{var total=0.;for(stick in movementSticks4){var gp=controller4.parent.gc;     var requested:Float=zone==null?-1.:({var amount:Float=cast(zone,Float);amount<0.?0.:(amount>1.?1.:amount);});     var result:Float;     if(gp.device!=null){         var idx=GamePad.MAPPING[stick];         var value:Float=idx > -1 && idx < gp.device.values.length ? gp.device.values[idx]:0.;         var dead:Float=requested<0.?gp.deadZone:requested;         result=value > -dead && value < dead?0.:value;     }else result=0.;     total+=result;}total*var747;}});
                        var axis=var762;                this.frameWalkSpd = (axis < 0.0 ? -axis : axis);
                    }
                }}
            var var1125: Bool;
            if (super.distToGroundCase() <= 0.5) {
                var controller7: tool.Controller.ControllerAccess = this.controller;
                var var936: Int = (Main.ME.options.invertPlayerMovements ? -1 : 1);
                var movementSticks5: Array<Int> = controller7.getMovementSticks(true);
                var var953: Float = ({var neg=12;var pos=10;var zone=controller7.leftDeadZone;if(controller7.isInputLocked()){0.;}else if(controller7.parent.isHeld(neg)){-1.*var936;}else if(controller7.parent.isHeld(pos)){1.*var936;}else if(controller7.parent.gc==null){0.;}else{var total=0.;for(stick in movementSticks5){var gp=controller7.parent.gc;     var requested:Float=zone==null?-1.:({var amount:Float=cast(zone,Float);amount<0.?0.:(amount>1.?1.:amount);});     var result:Float;     if(gp.device!=null){         var idx=GamePad.MAPPING[stick];         var value:Float=idx > -1 && idx < gp.device.values.length ? gp.device.values[idx]:0.;         var dead:Float=requested<0.?gp.deadZone:requested;         result=value > -dead && value < dead?0.:value;     }else result=0.;     total+=result;}total*var936;}});
                var1125 = var953 < 0.0;
            } else {
                var1125 = false;
            }
            var var1205: Bool;
            if (var1125) {
                var controller8: tool.Controller.ControllerAccess = this.controller;
                var1205 = controller8.isPressed(0);
            } else {
                var1205 = false;
            }
            var var1232: Bool;
            if (var1205) {
                var var71: LevelMap = (this._level == null ? null : this._level.map);
                var cx2: Int = this.cx;
                var var1215: Int = this.cy + 1;
                var1232 = var71.hasColl(cx2, var1215);
            } else {
                var1232 = false;
            }
            var var1293: Bool;
            if (var1232) {
                var var1234: LevelMap = (this._level == null ? null : this._level.map);
                var cx3: Int = this.cx;
                var var1239: Int = this.cy + 1;
                if (cx3 >= 0 && cx3 < var1234.wid && var1239 >= 0 && var1239 < var1234.hei) {
                    if (var1234.collisions[cx3 + var1239 * var1234.wid] & 8 != 0) {
                        if (var1234.hasColl(cx3, var1239 + 1)) {
                            var above=var1239-1;                        var1293 = cx3 >= 0 && cx3 < var1234.wid && above >= 0 && above < var1234.hei && var1234.collisions[cx3 + (above) * var1234.wid] & 512 != 0;
                        } else {
                            var1293 = true;
                        }
                    } else {
                        var1293 = false;
                    }
                } else {
                    var1293 = false;
                }
            } else {
                var1293 = false;
            }
            if (var1293) {
                super.cancelVelocities();
                var var75: Bool;
                var75 =this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && ({ var slopeMap: LevelMap = (this._level == null ? null : this._level.map); var slopeX: Int = this.cx; var slopeY: Int = this.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
                if (var75) {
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
            var var1471: Bool;
            var1471 =this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && ({ var slopeMap: LevelMap = (this._level == null ? null : this._level.map); var slopeX: Int = this.cx; var slopeY: Int = this.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
            if (var1471 || this.wallClimbing) {
                {var cooldown=this.cd;var fpsSource=this.cd;cooldown._setF(734003200,this._level.game.hero.get_infos().props.coyoteTime*fpsSource.baseFps,false);}
            }
            if (!this.cd.fastCheck.exists(538968064) && this.ignoreGround == null) {
                var var1571: Bool;
                if (this.isUsingJumpInputs()) {
                    var var83: Bool;
                    var83 =this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && ({ var slopeMap: LevelMap = (this._level == null ? null : this._level.map); var slopeX: Int = this.cx; var slopeY: Int = this.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
                    var1571 = var83 || this.cd.fastCheck.exists(734003200);
                } else {
                    var1571 = false;
                }
                if (var1571) {
                    if (this.wallClimbing) {
                        var controller9: tool.Controller.ControllerAccess = this.controller;
                        var var1579: Int = (Main.ME.options.invertPlayerMovements ? -1 : 1);
                        var movementSticks6: Array<Int> = controller9.getMovementSticks(true);
                        var var1596: Float = ({var neg=12;var pos=10;var zone=controller9.leftDeadZone;if(controller9.isInputLocked()){0.;}else if(controller9.parent.isHeld(neg)){-1.*var1579;}else if(controller9.parent.isHeld(pos)){1.*var1579;}else if(controller9.parent.gc==null){0.;}else{var total=0.;for(stick in movementSticks6){var gp=controller9.parent.gc;     var requested:Float=zone==null?-1.:({var amount:Float=cast(zone,Float);amount<0.?0.:(amount>1.?1.:amount);});     var result:Float;     if(gp.device!=null){         var idx=GamePad.MAPPING[stick];         var value:Float=idx > -1 && idx < gp.device.values.length ? gp.device.values[idx]:0.;         var dead:Float=requested<0.?gp.deadZone:requested;         result=value > -dead && value < dead?0.:value;     }else result=0.;     total+=result;}total*var1579;}});
                        if (var1596 < 0.0) {
                            super.bump(0.0, 0.5, null);
                            var viewport2: Viewport = this._level.viewport;
                            var cd2: Cooldown = viewport2.cd;
                            cd2._setCd(226492416, 0.4 * viewport2.cd.baseFps, false, null);
                        } else {
                            super.bump(-this.dir * 0.25, 0.0, null);
                            var host=this;                        var var1810: Int = (host.dir * -1 >= 0 ? 1 : -1);
                            if (host.onDirChange != null && host.dir != var1810) {
                                host.onDirChange(var1810);
                            }
                            host.dir = var1810;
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
                var var1957: Bool;
                if (this.ignoreGround == null && !this.wallClimbing) {
                    var var1955: Bool;
                    var1955 =this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && ({ var slopeMap: LevelMap = (this._level == null ? null : this._level.map); var slopeX: Int = this.cx; var slopeY: Int = this.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
                    var1957 = !var1955;
                } else {
                    var1957 = false;
                }
                var var2156: Bool;
                if (var1957 && !this.cd.fastCheck.exists(-1499463680) && this.isUsingAirJumpInputs()) {
                    var controller10: tool.Controller.ControllerAccess = this.controller;
                    var var1969: Int = (Main.ME.options.invertPlayerMovements ? -1 : 1);
                    var movementSticks7: Array<Int> = controller10.getMovementSticks(true);
                    var var1986: Float = ({var neg=12;var pos=10;var zone=controller10.leftDeadZone;if(controller10.isInputLocked()){0.;}else if(controller10.parent.isHeld(neg)){-1.*var1969;}else if(controller10.parent.isHeld(pos)){1.*var1969;}else if(controller10.parent.gc==null){0.;}else{var total=0.;for(stick in movementSticks7){var gp=controller10.parent.gc;     var requested:Float=zone==null?-1.:({var amount:Float=cast(zone,Float);amount<0.?0.:(amount>1.?1.:amount);});     var result:Float;     if(gp.device!=null){         var idx=GamePad.MAPPING[stick];         var value:Float=idx > -1 && idx < gp.device.values.length ? gp.device.values[idx]:0.;         var dead:Float=requested<0.?gp.deadZone:requested;         result=value > -dead && value < dead?0.:value;     }else result=0.;     total+=result;}total*var1969;}});
                    var2156 = var1986 >= 0.0;
                } else {
                    var2156 = false;
                }
                if (var2156 && (!Main.ME.options.holdToJump || !this.isHoldJumpLock)) {
                    this.cd._setF(-1499463680,99999.*this.cd.baseFps,false);
                    this.dy= -(0.8:Float);
                    this.fallStartY = (this.cy + this.yr) * 24.0;
                    var audioRecv = this._level.lAudio;
                    var loader: hxd.res.Loader = hxd.Res.get_loader();
                    audioRecv.playEvent((cast loader.loadCache("sfx/hero/jump.wav", hxd.res.Sound) : hxd.res.Sound), 0.5, null, null);
                    this._level.fx.homunculusJump(this, this.color);
                }
            }
            var var2269: Bool;
            var2269 =this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && ({ var slopeMap: LevelMap = (this._level == null ? null : this._level.map); var slopeX: Int = this.cx; var slopeY: Int = this.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
            if (var2269 && this.cd.fastCheck.exists(-1499463680)) {
                var cd10: tool.Cooldown = this.cd;
                cd10._unsetK(-1499463680);
            }
            var var2347: Bool;
            var2347 =this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && ({ var slopeMap: LevelMap = (this._level == null ? null : this._level.map); var slopeX: Int = this.cx; var slopeY: Int = this.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
            var var2548: Bool;
            if (!var2347 && !this.cd.fastCheck.exists(538968064) && !this.cd.fastCheck.exists(-1497366528)) {
                var controller11: tool.Controller.ControllerAccess = this.controller;
                var var2361: Int = (Main.ME.options.invertPlayerMovements ? -1 : 1);
                var movementSticks8: Array<Int> = controller11.getMovementSticks(true);
                var var2378: Float = ({var neg=12;var pos=10;var zone=controller11.leftDeadZone;if(controller11.isInputLocked()){0.;}else if(controller11.parent.isHeld(neg)){-1.*var2361;}else if(controller11.parent.isHeld(pos)){1.*var2361;}else if(controller11.parent.gc==null){0.;}else{var total=0.;for(stick in movementSticks8){var gp=controller11.parent.gc;     var requested:Float=zone==null?-1.:({var amount:Float=cast(zone,Float);amount<0.?0.:(amount>1.?1.:amount);});     var result:Float;     if(gp.device!=null){         var idx=GamePad.MAPPING[stick];         var value:Float=idx > -1 && idx < gp.device.values.length ? gp.device.values[idx]:0.;         var dead:Float=requested<0.?gp.deadZone:requested;         result=value > -dead && value < dead?0.:value;     }else result=0.;     total+=result;}total*var2361;}});
                var2548 = var2378 < 0.0;
            } else {
                var2548 = false;
            }
            var var2628: Bool;
            if (var2548) {
                var controller12: tool.Controller.ControllerAccess = this.controller;
                var2628 = controller12.isPressed(0);
            } else {
                var2628 = false;
            }
            if (var2628) {
                this.cd._setF(-1497366528,99999.*this.cd.baseFps,false);
                super.bump(0.0, 0.8, null);
                var viewport3: Viewport = this._level.viewport;
                var cd12: Cooldown = viewport3.cd;
                cd12._setCd(226492416,0.5*viewport3.cd.baseFps,false,null);
            }
            var var2768: Bool;
            var2768 =this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && ({ var slopeMap: LevelMap = (this._level == null ? null : this._level.map); var slopeX: Int = this.cx; var slopeY: Int = this.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
            if (var2768 && this.cd.fastCheck.exists(-1497366528)) {
                var cd13: tool.Cooldown = this.cd;
                cd13._unsetK(-1497366528);
            }
            var var2810: Bool;
            if (!this.cd.fastCheck.exists(1166016512)) {
                var var2789: LevelMap = (this._level == null ? null : this._level.map);
                var cx11: Int = this.cx;
                var cy2: Int = this.cy;
                var2810 = !(var2789.hasColl(cx11, cy2));
            } else {
                var2810 = false;
            }
            var var2970: Bool;
            if (var2810 && this.item != null) {
                var controller13: tool.Controller.ControllerAccess = this.controller;
                var var2888: Bool = controller13.isPressed(16);
                if (!var2888) {
                    var controller14: tool.Controller.ControllerAccess = this.controller;
                    var2970 = controller14.isPressed(1);
                } else {
                    var2970 = true;
                }
            } else {
                var2970 = false;
            }
            if (var2970) {
                this.releaseItem(false);
            }
            var var3004: Bool;
            if (!this.cd.fastCheck.exists(736100352) && !this.wallClimbing) {
                var var2983: LevelMap = (this._level == null ? null : this._level.map);
                var cx12: Int = this.cx;
                var cy3: Int = this.cy;
                var3004 = !(var2983.hasColl(cx12, cy3));
            } else {
                var3004 = false;
            }
            var var3258: Bool;
            if (var3004) {
                var var3067: Bool;
                var3067 =this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && ({ var slopeMap: LevelMap = (this._level == null ? null : this._level.map); var slopeX: Int = this.cx; var slopeY: Int = this.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
                if (var3067) {
                    var controller15: tool.Controller.ControllerAccess = this.controller;
                    var var3073: Int = (Main.ME.options.invertPlayerMovements ? -1 : 1);
                    var movementSticks9: Array<Int> = controller15.getMovementSticks(true);
                    var var3090=({var neg=12;var pos=10;var zone=controller15.leftDeadZone;if(controller15.isInputLocked()){0.;}else if(controller15.parent.isHeld(neg)){-1.*var3073;}else if(controller15.parent.isHeld(pos)){1.*var3073;}else if(controller15.parent.gc==null){0.;}else{var total=0.;for(stick in movementSticks9){var gp=controller15.parent.gc;     var requested:Float=zone==null?-1.:({var amount:Float=cast(zone,Float);amount<0.?0.:(amount>1.?1.:amount);});     var result:Float;     if(gp.device!=null){         var idx=GamePad.MAPPING[stick];         var value:Float=idx > -1 && idx < gp.device.values.length ? gp.device.values[idx]:0.;         var dead:Float=requested<0.?gp.deadZone:requested;         result=value > -dead && value < dead?0.:value;     }else result=0.;     total+=result;}total*var3073;}});
                    var3258 = var3090 > 0.0;
                } else {
                    var3258 = true;
                }
            } else {
                var3258 = false;
            }
            if (var3258) {
                var controller16: tool.Controller.ControllerAccess = this.controller;
                var var3266: Int = (Main.ME.options.invertPlayerMovements ? -1 : 1);
                var movementSticks10: Array<Int> = controller16.getMovementSticks(null);
                var var3282=({var neg=11;var pos=13;var zone=controller16.leftDeadZone;if(controller16.isInputLocked()){0.;}else if(controller16.parent.isHeld(neg)){-1.*var3266;}else if(controller16.parent.isHeld(pos)){1.*var3266;}else if(controller16.parent.gc==null){0.;}else{var total=0.;for(stick in movementSticks10){var gp=controller16.parent.gc;     var requested:Float=zone==null?-1.:({var amount:Float=cast(zone,Float);amount<0.?0.:(amount>1.?1.:amount);});     var result:Float;     if(gp.device!=null){         var idx=GamePad.MAPPING[stick];         var value:Float=idx > -1 && idx < gp.device.values.length ? gp.device.values[idx]:0.;         var dead:Float=requested<0.?gp.deadZone:requested;         result=value > -dead && value < dead?0.:value;     }else result=0.;     total+=result;}total*var3266;}});
                var var3479: Bool;
                if (var3282 < 0.0) {
                    var var3457: LevelMap = (this._level == null ? null : this._level.map);
                    var var3461: Int = this.cx + this.dir;
                    var cy4: Int = this.cy;
                    var3479 = var3457.hasColl(var3461, cy4);
                } else {
                    var3479 = false;
                }
                var var3504: Bool;
                if (var3479) {
                    var var3481: LevelMap = (this._level == null ? null : this._level.map);
                    var var3485: Int = this.cx + this.dir;
                    var cy5: Int = this.cy;
                    var3504 = !(var3485 >= 0 && var3485 < var3481.wid && cy5 >= 0 && cy5 < var3481.hei && var3481.collisions[var3485 + cy5 * var3481.wid] & 64 != 0);
                } else {
                    var3504 = false;
                }
                if (var3504 && this.xr <= 0.5) {
                    this.startClimbing();
                    var var3565: Bool;
                    var3565 =this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && ({ var slopeMap: LevelMap = (this._level == null ? null : this._level.map); var slopeX: Int = this.cx; var slopeY: Int = this.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
                    if (var3565) {
                        this.dy = -0.2;
                    }
                } else {
                    var controller17: tool.Controller.ControllerAccess = this.controller;
                    var var3571: Int = (Main.ME.options.invertPlayerMovements ? -1 : 1);
                    var movementSticks11: Array<Int> = controller17.getMovementSticks(null);
                    var var111 = ({var neg=11;var pos=13;var zone=controller17.leftDeadZone;if(controller17.isInputLocked()){0.;}else if(controller17.parent.isHeld(neg)){-1.*var3571;}else if(controller17.parent.isHeld(pos)){1.*var3571;}else if(controller17.parent.gc==null){0.;}else{var total=0.;for(stick in movementSticks11){var gp=controller17.parent.gc;     var requested:Float=zone==null?-1.:({var amount:Float=cast(zone,Float);amount<0.?0.:(amount>1.?1.:amount);});     var result:Float;     if(gp.device!=null){         var idx=GamePad.MAPPING[stick];         var value:Float=idx > -1 && idx < gp.device.values.length ? gp.device.values[idx]:0.;         var dead:Float=requested<0.?gp.deadZone:requested;         result=value > -dead && value < dead?0.:value;     }else result=0.;     total+=result;}total*var3571;}});
                    var var3789: Bool;
                    if (var111 > 0.0) {
                        var var3767: LevelMap = (this._level == null ? null : this._level.map);
                        var var3771: Int = this.cx + this.dir;
                        var cy6: Int = this.cy;
                        var3789 = var3767.hasColl(var3771, cy6);
                    } else {
                        var3789 = false;
                    }
                    var var3814: Bool;
                    if (var3789) {
                        var var3791: LevelMap = (this._level == null ? null : this._level.map);
                        var var3795: Int = this.cx + this.dir;
                        var cy7: Int = this.cy;
                        var3814 = !(var3795 >= 0 && var3795 < var3791.wid && cy7 >= 0 && cy7 < var3791.hei && var3791.collisions[var3795 + cy7 * var3791.wid] & 64 != 0);
                    } else {
                        var3814 = false;
                    }
                    if (var3814 && this.xr >= 0.5) {
                        this.startClimbing();
                        var var3880: Bool;
                        var3880 =this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && ({ var slopeMap: LevelMap = (this._level == null ? null : this._level.map); var slopeX: Int = this.cx; var slopeY: Int = this.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
                        if (var3880) {
                            this.dy = -0.2;
                        }
                    }
                }
            }
            var var4091: Bool;
            if (!this.cd.fastCheck.exists(736100352) && !this.wallClimbing) {
                var controller18: tool.Controller.ControllerAccess = this.controller;
                var var3892: Int = (Main.ME.options.invertPlayerMovements ? -1 : 1);
                var movementSticks12: Array<Int> = controller18.getMovementSticks(true);
                var var3909=({var neg=12;var pos=10;var zone=controller18.leftDeadZone;if(controller18.isInputLocked()){0.;}else if(controller18.parent.isHeld(neg)){-1.*var3892;}else if(controller18.parent.isHeld(pos)){1.*var3892;}else if(controller18.parent.gc==null){0.;}else{var total=0.;for(stick in movementSticks12){var gp=controller18.parent.gc;     var requested:Float=zone==null?-1.:({var amount:Float=cast(zone,Float);amount<0.?0.:(amount>1.?1.:amount);});     var result:Float;     if(gp.device!=null){         var idx=GamePad.MAPPING[stick];         var value:Float=idx > -1 && idx < gp.device.values.length ? gp.device.values[idx]:0.;         var dead:Float=requested<0.?gp.deadZone:requested;         result=value > -dead && value < dead?0.:value;     }else result=0.;     total+=result;}total*var3892;}});
                var4091 = var3909 != 0.0;
            } else {
                var4091 = false;
            }
            if (var4091) {
                var var4093: LevelMap = (this._level == null ? null : this._level.map);                var spotK: Int = 0;
                var var4102: Int = this.cx + -1 + this.cy * var4093.wid;
                var var4105: Bool;
                if (var4102 >= var4093.fastSpots.length) {
                    var4105 = false;
                } else {
                    var var132: SpotFlags = var4093.fastSpots[var4102];
                    if (var132 != null && (spotK > 31 ? var132.high : var132.low) & 1 << spotK != 0) { var4105 = true; } else { var4105 = false; }
                }
                if (var4105) {
                    this.cx += -1;
                    this.startClimbing();
                }
                var var4120: LevelMap = (this._level == null ? null : this._level.map);                var spotK2: Int = 0;
                var var4127: Int = this.cx + this.cy * var4120.wid;
                var var4130: Bool;
                if (var4127 >= var4120.fastSpots.length) {
                    var4130 = false;
                } else {
                    var var4133: SpotFlags = var4120.fastSpots[var4127];
                    if (var4133 != null && (spotK2 > 31 ? var4133.high : var4133.low) & 1 << spotK2 != 0) { var4130 = true; } else { var4130 = false; }
                }
                if (var4130) {
                    this.cx += 0;
                    this.startClimbing();
                }
                var var76: LevelMap = (this._level == null ? null : this._level.map);                var spotK3: Int = 0;
                var var4154: Int = this.cx + 1 + this.cy * var76.wid;
                var var4157: Bool;
                if (var4154 >= var76.fastSpots.length) {
                    var4157 = false;
                } else {
                    var var4160: SpotFlags = var76.fastSpots[var4154];
                    if (var4160 != null && (spotK3 > 31 ? var4160.high : var4160.low) & 1 << spotK3 != 0) { var4157 = true; } else { var4157 = false; }
                }
                if (var4157) {
                    this.cx += 1;
                    this.startClimbing();
                }
            }
            var var4382: Bool;
            if (!this.cd.fastCheck.exists(736100352) && !this.wallClimbing) {
                var controller19: tool.Controller.ControllerAccess = this.controller;
                var var4182: Int = (Main.ME.options.invertPlayerMovements ? -1 : 1);
                var movementSticks13: Array<Int> = controller19.getMovementSticks(true);
                var var4199=({var neg=12;var pos=10;var zone=controller19.leftDeadZone;if(controller19.isInputLocked()){0.;}else if(controller19.parent.isHeld(neg)){-1.*var4182;}else if(controller19.parent.isHeld(pos)){1.*var4182;}else if(controller19.parent.gc==null){0.;}else{var total=0.;for(stick in movementSticks13){var gp=controller19.parent.gc;     var requested:Float=zone==null?-1.:({var amount:Float=cast(zone,Float);amount<0.?0.:(amount>1.?1.:amount);});     var result:Float;     if(gp.device!=null){         var idx=GamePad.MAPPING[stick];         var value:Float=idx > -1 && idx < gp.device.values.length ? gp.device.values[idx]:0.;         var dead:Float=requested<0.?gp.deadZone:requested;         result=value > -dead && value < dead?0.:value;     }else result=0.;     total+=result;}total*var4182;}});
                var4382 = var4199 < -0.6;
            } else {
                var4382 = false;
            }
            if (var4382) {
                var var4384: LevelMap = (this._level == null ? null : this._level.map);                var spotK4: Int = 1;
                var var4393: Int = this.cx + -1 + this.cy * var4384.wid;
                var var4396: Bool;
                if (var4393 >= var4384.fastSpots.length) {
                    var4396 = false;
                } else {
                    var var4399: SpotFlags = var4384.fastSpots[var4393];
                    if (var4399 != null && (spotK4 > 31 ? var4399.high : var4399.low) & 1 << spotK4 != 0) { var4396 = true; } else { var4396 = false; }
                }
                if (var4396) {
                    this.cx += -1;
                    this.cy += 2;
                    this.xr = 0.5;
                    this.yr = 0.0;
                    this.dy = 0.2;
                    this.cd._setF(255852544,0.15*this.cd.baseFps,false);
                    this.startClimbing();
                }
                var var4442: LevelMap = (this._level == null ? null : this._level.map);                var spotK5: Int = 1;
                var var4449: Int = this.cx + this.cy * var4442.wid;
                var var4452: Bool;
                if (var4449 >= var4442.fastSpots.length) {
                    var4452 = false;
                } else {
                    var var4455: SpotFlags = var4442.fastSpots[var4449];
                    if (var4455 != null && (spotK5 > 31 ? var4455.high : var4455.low) & 1 << spotK5 != 0) { var4452 = true; } else { var4452 = false; }
                }
                if (var4452) {
                    this.cx += 0;
                    this.cy += 2;
                    this.xr = 0.5;
                    this.yr = 0.0;
                    this.dy = 0.2;
                    this.cd._setF(255852544,0.15*this.cd.baseFps,false);
                    this.startClimbing();
                }
                var var4498: LevelMap = (this._level == null ? null : this._level.map);                var spotK6: Int = 1;
                var var4507: Int = this.cx + 1 + this.cy * var4498.wid;
                var var4510: Bool;
                if (var4507 >= var4498.fastSpots.length) {
                    var4510 = false;
                } else {
                    var var4513: SpotFlags = var4498.fastSpots[var4507];
                    if (var4513 != null && (spotK6 > 31 ? var4513.high : var4513.low) & 1 << spotK6 != 0) { var4510 = true; } else { var4510 = false; }
                }
                if (var4510) {
                    this.cx += 1;
                    this.cy += 2;
                    this.xr = 0.5;
                    this.yr = 0.0;
                    this.dy = 0.2;
                    this.cd._setF(255852544,0.15*this.cd.baseFps,false);
                    this.startClimbing();
                }
            }
            var var4569: Bool;
            if (this.wallClimbing) {
                var var4557: LevelMap = (this._level == null ? null : this._level.map);                var spotK7: Int = 1;
                var var4566: Int = this.cx + (this.cy - 2) * var4557.wid;
                if (var4566 >= var4557.fastSpots.length) {
                    var4569 = false;
                } else {
                    var var4572: SpotFlags = var4557.fastSpots[var4566];
                    if (var4572 != null && (spotK7 > 31 ? var4572.high : var4572.low) & 1 << spotK7 != 0) { var4569 = true; } else { var4569 = false; }
                }
            } else {
                var4569 = false;
            }
            var var4785: Bool;
            if (var4569) {
                var controller20: tool.Controller.ControllerAccess = this.controller;
                var var4586: Int = (Main.ME.options.invertPlayerMovements ? -1 : 1);
                var movementSticks14: Array<Int> = controller20.getMovementSticks(true);
                var var4603=({var neg=12;var pos=10;var zone=controller20.leftDeadZone;if(controller20.isInputLocked()){0.;}else if(controller20.parent.isHeld(neg)){-1.*var4586;}else if(controller20.parent.isHeld(pos)){1.*var4586;}else if(controller20.parent.gc==null){0.;}else{var total=0.;for(stick in movementSticks14){var gp=controller20.parent.gc;     var requested:Float=zone==null?-1.:({var amount:Float=cast(zone,Float);amount<0.?0.:(amount>1.?1.:amount);});     var result:Float;     if(gp.device!=null){         var idx=GamePad.MAPPING[stick];         var value:Float=idx > -1 && idx < gp.device.values.length ? gp.device.values[idx]:0.;         var dead:Float=requested<0.?gp.deadZone:requested;         result=value > -dead && value < dead?0.:value;     }else result=0.;     total+=result;}total*var4586;}});
                var4785 = var4603 > 0.0;
            } else {
                var4785 = false;
            }
            if (var4785) {
                this.stopClimbing();
                this.cy -= 1;
                this.yr = 0.4;
                this.dy = -0.4;
            }
            var var4803: Bool;
            if (this.wallClimbing) {
                var var4793: LevelMap = (this._level == null ? null : this._level.map);                var spotK8: Int = 0;
                var var4800: Int = this.cx + this.cy * var4793.wid;
                if (var4800 >= var4793.fastSpots.length) {
                    var4803 = false;
                } else {
                    var var4806: SpotFlags = var4793.fastSpots[var4800];
                    if (var4806 != null && (spotK8 > 31 ? var4806.high : var4806.low) & 1 << spotK8 != 0) { var4803 = true; } else { var4803 = false; }
                }
            } else {
                var4803 = false;
            }
            if (var4803) {
                this.xr = 0.5;
            }
            if (this.wallClimbing) {
                var var4818: LevelMap = (this._level == null ? null : this._level.map);
                var cx16: Int = this.cx;
                var var4823: Int = this.cy - 1;
                var var4878: Bool;
                if (!(var4818.hasColl(cx16, var4823))) {
                    var var4842: LevelMap = (this._level == null ? null : this._level.map);
                    var var4846: Int = this.cx + this.dir;
                    var var4849: Int = this.cy - 1;
                    if (!(var4842.hasColl(var4846, var4849))) {
                        var var4868: LevelMap = (this._level == null ? null : this._level.map);                        var spotK9: Int = 0;
                        var var4875: Int = this.cx + this.cy * var4868.wid;
                        if (var4875 >= var4868.fastSpots.length) {
                            var4878 = false;
                        } else {
                            var var4881: SpotFlags = var4868.fastSpots[var4875];
                            if (var4881 != null && (spotK9 > 31 ? var4881.high : var4881.low) & 1 << spotK9 != 0) { var4878 = true; } else { var4878 = false; }
                        }
                    } else {
                        var4878 = true;
                    }
                } else {
                    var4878 = false;
                }
                if (var4878) {
                    var controller21: tool.Controller.ControllerAccess = this.controller;
                    var var4895: Int = (Main.ME.options.invertPlayerMovements ? -1 : 1);
                    var movementSticks15: Array<Int> = controller21.getMovementSticks(true);
                    var var4912=({var neg=12;var pos=10;var zone=controller21.leftDeadZone;if(controller21.isInputLocked()){0.;}else if(controller21.parent.isHeld(neg)){-1.*var4895;}else if(controller21.parent.isHeld(pos)){1.*var4895;}else if(controller21.parent.gc==null){0.;}else{var total=0.;for(stick in movementSticks15){var gp=controller21.parent.gc;     var requested:Float=zone==null?-1.:({var amount:Float=cast(zone,Float);amount<0.?0.:(amount>1.?1.:amount);});     var result:Float;     if(gp.device!=null){         var idx=GamePad.MAPPING[stick];         var value:Float=idx > -1 && idx < gp.device.values.length ? gp.device.values[idx]:0.;         var dead:Float=requested<0.?gp.deadZone:requested;         result=value > -dead && value < dead?0.:value;     }else result=0.;     total+=result;}total*var4895;}});
                    if (var4912 > 0.0) {
                        var controller22: tool.Controller.ControllerAccess = this.controller;
                        var var5097: Int = (Main.ME.options.invertPlayerMovements ? -1 : 1);
                        var movementSticks16: Array<Int> = controller22.getMovementSticks(true);
                        var var111 = ({var neg=12;var pos=10;var zone=controller22.leftDeadZone;if(controller22.isInputLocked()){0.;}else if(controller22.parent.isHeld(neg)){-1.*var5097;}else if(controller22.parent.isHeld(pos)){1.*var5097;}else if(controller22.parent.gc==null){0.;}else{var total=0.;for(stick in movementSticks16){var gp=controller22.parent.gc;     var requested:Float=zone==null?-1.:({var amount:Float=cast(zone,Float);amount<0.?0.:(amount>1.?1.:amount);});     var result:Float;     if(gp.device!=null){         var idx=GamePad.MAPPING[stick];         var value:Float=idx > -1 && idx < gp.device.values.length ? gp.device.values[idx]:0.;         var dead:Float=requested<0.?gp.deadZone:requested;         result=value > -dead && value < dead?0.:value;     }else result=0.;     total+=result;}total*var5097;}});
                        var speed=var111;                    this.frameClimbSpeed = -(speed < 0.0 ? -speed : speed);
                    } else {
                        var var5516: Bool;
                        if (this.dir == 1) {
                            var controller23: tool.Controller.ControllerAccess = this.controller;
                            var var5311: Int = (Main.ME.options.invertPlayerMovements ? -1 : 1);
                            var movementSticks17: Array<Int> = controller23.getMovementSticks(null);
                            var var111 = ({var neg=11;var pos=13;var zone=controller23.leftDeadZone;if(controller23.isInputLocked()){0.;}else if(controller23.parent.isHeld(neg)){-1.*var5311;}else if(controller23.parent.isHeld(pos)){1.*var5311;}else if(controller23.parent.gc==null){0.;}else{var total=0.;for(stick in movementSticks17){var gp=controller23.parent.gc;     var requested:Float=zone==null?-1.:({var amount:Float=cast(zone,Float);amount<0.?0.:(amount>1.?1.:amount);});     var result:Float;     if(gp.device!=null){         var idx=GamePad.MAPPING[stick];         var value:Float=idx > -1 && idx < gp.device.values.length ? gp.device.values[idx]:0.;         var dead:Float=requested<0.?gp.deadZone:requested;         result=value > -dead && value < dead?0.:value;     }else result=0.;     total+=result;}total*var5311;}});
                            var5516 = var111 > 0.0;
                        } else {
                            var5516 = false;
                        }
                        var var5728: Bool;
                        if (!var5516) {
                            if (this.dir == -1) {
                                var controller24: tool.Controller.ControllerAccess = this.controller;
                                var var5524: Int = (Main.ME.options.invertPlayerMovements ? -1 : 1);
                                var movementSticks18: Array<Int> = controller24.getMovementSticks(null);
                                var var111 = ({var neg=11;var pos=13;var zone=controller24.leftDeadZone;if(controller24.isInputLocked()){0.;}else if(controller24.parent.isHeld(neg)){-1.*var5524;}else if(controller24.parent.isHeld(pos)){1.*var5524;}else if(controller24.parent.gc==null){0.;}else{var total=0.;for(stick in movementSticks18){var gp=controller24.parent.gc;     var requested:Float=zone==null?-1.:({var amount:Float=cast(zone,Float);amount<0.?0.:(amount>1.?1.:amount);});     var result:Float;     if(gp.device!=null){         var idx=GamePad.MAPPING[stick];         var value:Float=idx > -1 && idx < gp.device.values.length ? gp.device.values[idx]:0.;         var dead:Float=requested<0.?gp.deadZone:requested;         result=value > -dead && value < dead?0.:value;     }else result=0.;     total+=result;}total*var5524;}});
                                var5728 = var111 < 0.0;
                            } else {
                                var5728 = false;
                            }
                        } else {
                            var5728 = true;
                        }
                        if (var5728) {
                            var controller25: tool.Controller.ControllerAccess = this.controller;
                            var var5734: Int = (Main.ME.options.invertPlayerMovements ? -1 : 1);
                            var movementSticks19: Array<Int> = controller25.getMovementSticks(null);
                            var var111 = ({var neg=11;var pos=13;var zone=controller25.leftDeadZone;if(controller25.isInputLocked()){0.;}else if(controller25.parent.isHeld(neg)){-1.*var5734;}else if(controller25.parent.isHeld(pos)){1.*var5734;}else if(controller25.parent.gc==null){0.;}else{var total=0.;for(stick in movementSticks19){var gp=controller25.parent.gc;     var requested:Float=zone==null?-1.:({var amount:Float=cast(zone,Float);amount<0.?0.:(amount>1.?1.:amount);});     var result:Float;     if(gp.device!=null){         var idx=GamePad.MAPPING[stick];         var value:Float=idx > -1 && idx < gp.device.values.length ? gp.device.values[idx]:0.;         var dead:Float=requested<0.?gp.deadZone:requested;         result=value > -dead && value < dead?0.:value;     }else result=0.;     total+=result;}total*var5734;}});
                            var var5938: Float = var111 * 0.33;
                            this.frameClimbSpeed = -(var5938 < 0.0 ? -var5938 : var5938);
                        }
                    }
                }
                var controller26: tool.Controller.ControllerAccess = this.controller;
                var var5947: Int = (Main.ME.options.invertPlayerMovements ? -1 : 1);
                var movementSticks20: Array<Int> = controller26.getMovementSticks(true);
                var var5964=({var neg=12;var pos=10;var zone=controller26.leftDeadZone;if(controller26.isInputLocked()){0.;}else if(controller26.parent.isHeld(neg)){-1.*var5947;}else if(controller26.parent.isHeld(pos)){1.*var5947;}else if(controller26.parent.gc==null){0.;}else{var total=0.;for(stick in movementSticks20){var gp=controller26.parent.gc;     var requested:Float=zone==null?-1.:({var amount:Float=cast(zone,Float);amount<0.?0.:(amount>1.?1.:amount);});     var result:Float;     if(gp.device!=null){         var idx=GamePad.MAPPING[stick];         var value:Float=idx > -1 && idx < gp.device.values.length ? gp.device.values[idx]:0.;         var dead:Float=requested<0.?gp.deadZone:requested;         result=value > -dead && value < dead?0.:value;     }else result=0.;     total+=result;}total*var5947;}});
                var var6184: Bool;
                if (var5964 < 0.0) {
                    var var6148: LevelMap = (this._level == null ? null : this._level.map);
                    var var6152: Int = this.cx + this.dir;
                    var var6155: Int = this.cy + 1;
                    if (!(var6148.hasColl(var6152, var6155))) {
                        var var6174: LevelMap = (this._level == null ? null : this._level.map);                        var spotK10: Int = 0;
                        var var6181: Int = this.cx + this.cy * var6174.wid;
                        if (var6181 >= var6174.fastSpots.length) {
                            var6184 = false;
                        } else {
                            var var6187: SpotFlags = var6174.fastSpots[var6181];
                            if (var6187 != null && (spotK10 > 31 ? var6187.high : var6187.low) & 1 << spotK10 != 0) { var6184 = true; } else { var6184 = false; }
                        }
                    } else {
                        var6184 = true;
                    }
                } else {
                    var6184 = false;
                }
                if (var6184) {
                    var controller27: tool.Controller.ControllerAccess = this.controller;
                    var var6201: Int = (Main.ME.options.invertPlayerMovements ? -1 : 1);
                    var movementSticks21: Array<Int> = controller27.getMovementSticks(true);
                    var var111 = ({var neg=12;var pos=10;var zone=controller27.leftDeadZone;if(controller27.isInputLocked()){0.;}else if(controller27.parent.isHeld(neg)){-1.*var6201;}else if(controller27.parent.isHeld(pos)){1.*var6201;}else if(controller27.parent.gc==null){0.;}else{var total=0.;for(stick in movementSticks21){var gp=controller27.parent.gc;     var requested:Float=zone==null?-1.:({var amount:Float=cast(zone,Float);amount<0.?0.:(amount>1.?1.:amount);});     var result:Float;     if(gp.device!=null){         var idx=GamePad.MAPPING[stick];         var value:Float=idx > -1 && idx < gp.device.values.length ? gp.device.values[idx]:0.;         var dead:Float=requested<0.?gp.deadZone:requested;         result=value > -dead && value < dead?0.:value;     }else result=0.;     total+=result;}total*var6201;}});
                    var speed=var111;                this.frameClimbSpeed = (speed < 0.0 ? -speed : speed);
                }
            }
            var var6474: Bool;
            if (this.collisionMode != CollisionMode.Ladder && this.collisionMode != CollisionMode.WallGrab) {
                var6474 =this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && ({ var slopeMap: LevelMap = (this._level == null ? null : this._level.map); var slopeX: Int = this.cx; var slopeY: Int = this.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
            } else {
                var6474 = false;
            }
            var var6559: Bool;
            if (var6474 && !this.cd.fastCheck.exists(1166016512) && this.focused != null) {
                var controller28: tool.Controller.ControllerAccess = this.controller;
                var6559 = controller28.isPressed(6);
            } else {
                var6559 = false;
            }
            if (var6559) {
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
            var var21: Bool;
            if (e.visible && e.canBeActivatedByHomunculus(this)) {
                var var42: Float = (this.cx + this.xr) * 24.0;
                var var50: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
                var interactX: Float = e.get_interactX();
                var interactY: Float = e.get_interactY();
                var21 = Math.sqrt((var42 - interactX) * (var42 - interactX) + (var50 - interactY) * (var50 - interactY)) < 48.0;
            } else {
                var21 = false;
            }
            if (var21) {
                all.push(e);
            }
        }
        var dh: tool.DecisionHelper<en.Interactive> = new tool.DecisionHelper<en.Interactive>((cast all : Array<en.Interactive>));
        dh.score(function(element1) {
            var var82: Float = (this.cx + this.xr) * 24.0;
            var var92: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
            var interactX2: Float = element1.get_interactX();
            var interactY2: Float = element1.get_interactY();
            return -Math.sqrt((var82 - interactX2) * (var82 - interactX2) + (var92 - interactY2) * (var92 - interactY2)) / 24.0;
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
        var reverse2: AnimManager = e1.spr.get_anim().play("rebirth", null, null).reverse();
        if (!reverse2.destroyed && reverse2.stack.length > 0) {
            reverse2.stack[reverse2.stack.length - 1].speed = 2.0;
        }
        reverse2.stopOnLastFrame();
        this._level.game.hero.visible = false;
        return e1;
    }

    public override function postUpdate(): Void {
        var var124: Bool;
        if (this.victim != null) {
            var victim2: en.Mob = this.victim;
            var124 = victim2.life > 0 && !victim2.destroyed;
        } else {
            var124 = false;
        }
        var var8: Float;
        var var12: Float;
        var var13: Float;
        if (var124) {
            var headX: Float = this.victim.get_headX();
            var victim3: en.Mob = this.victim;
            var xx=(headX + (victim3.cx+victim3.xr)*24.0)*0.5;var headY=this.victim.get_headY();var victim4=this.victim;this.setPosPixel(xx,(headY+((victim4.cy+victim4.yr)*24.-victim4.hei*0.5))*0.5);
        }
        super.postUpdate();
        if (this.wallClimbing) {
            var spr2: HSprite = this.spr;
            spr2.posChanged = true;
            spr2.x += 5 * this.dir;
        }
        {    var eye2: HSprite = this.eye;
            var deltax=eye2.x+(this.spr.x + this.dir * (this.dx + this.bdx != 0.0 ? 6 : 3) + Math.cos(pr.Game.ME.ftime * 0.052) * 2.0-this.eye.x)*0.6;
            eye2.posChanged = true;
            eye2.x=deltax;}
        {    var eye3: HSprite = this.eye;
            var deltay=eye3.y+(this.spr.y - 9.0 + Math.sin(pr.Game.ME.ftime * 0.07)-this.eye.y)*0.8;
            eye3.posChanged = true;
            eye3.y=deltay;}
        {    var eye4: HSprite = this.eye;
            var eyeX: Float = Std.int(this.eye.x);
            eye4.posChanged = true;
            eye4.x = eyeX;}
        {    var eye5: HSprite = this.eye;
            var eyeY: Float = Std.int(this.eye.y);
            eye5.posChanged = true;
            eye5.y = eyeY;}
        this.eye.set_visible(this.visible && this.bodyScale >= 0.75);
        var fxSb2: HSpriteBatch = this.fxSb;
        fxSb2.posChanged = true;
        fxSb2.x = this.eye.x;
        fxSb2.posChanged = true;
        fxSb2.y = this.eye.y;
        this.fxSb.set_visible(this.visible && this.bodyScale >= 0.75);
        if (this.wallClimbing) {
            var eye6: HSprite = this.eye;
            eye6.posChanged = true;
            eye6.x += 5 * -this.dir;
        }
        var var30: Bool;
        if (this.visible) {
            var30 = this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && ({ var slopeMap: LevelMap = (this._level == null ? null : this._level.map); var slopeX: Int = this.cx; var slopeY: Int = this.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
        } else {
            var30 = false;
        }
        var var11: Float;
        var var256: Bool;
        if (var30 && this.dx + this.bdx != 0.0) {
            var256=!this.cd._hasSetF(1904214016,0.05*this.cd.baseFps,false);
        } else {
            var256 = false;
        }
        var var44: Float;
        var var45: Float;
        var var47: Float;
        var var49: Float;
        var var51: Float;
        var var50: Float;
        var var53: Float;
        var var54: Float;
        if (var256) {
            var fx2: Fx = this._level.fx;
            var baseColor=this.color;var cr=baseColor>>16&255;var cg=baseColor>>8&255;var cb=baseColor&255;var var303=cr/255.;var var306=cg/255.;var var309=cb/255.;
            var var310: Float;
            if (var306 >= var303 && var309 >= var303) {
                var310 = var303;
            } else {
                if (var309 >= var306) {
                    var310 = var306;
                } else {
                    var310 = var309;
                }
            }
            var var47:Float;        if (var303 >= var306 && var303 >= var309) {
                var47 = var303;
            } else {
                if (var306 >= var309) {
                    var47 = var306;
                } else {
                    var47 = var309;
                }
            }
            var var48: Float = var47 - var310;
            var var49: Float = 0.0;
            var var50=0.0; var value=0.0;
            if (var48 != 0.0) {
                var50 = var48 / var47;
                var var316: Float = ((var47 - var303) / 6.0 + var48 / 2.0) / var48;
                var var322: Float = ((var47 - var306) / 6.0 + var48 / 2.0) / var48;
                var var328: Float = ((var47 - var309) / 6.0 + var48 / 2.0) / var48;
                if (var303 == var47) {
                    var49 = var328 - var322;
                } else {
                    if (var306 == var47) {
                        var49 = 0.3333333333333333 + var316 - var328;
                    } else {
                        if (var309 == var47) {
                            var49 = 0.6666666666666666 + var322 - var316;
                        }
                    }
                }
                if (var49 < 0.0) {
                    var49 += 1.0;
                }
                if (var49 > 1.0) {
                    var49 -= 1.0;
                }
            }
            value=0.4;
            var red=0; var green=0; var blue=0;
            var fr=0.0; var fg=0.0; var fb=0.0;
            if(var50==0.0) {
                var n = Math.round(value*255.);
                blue=n; green=n; red=n;
            } else {
                var d=var49*6.;
                var n=Math.floor(d);
                var p=value*(1.0-var50);
                var q=value*(1.0-var50*(d-n));
                var t=value*(1.0-var50*(1.0-(d-n)));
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
        var var357: Bool;
        if (this.hasMoveSounds) {
            var357 = this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && ({ var slopeMap: LevelMap = (this._level == null ? null : this._level.map); var slopeX: Int = this.cx; var slopeY: Int = this.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
        } else {
            var357 = false;
        }
        var var62: Bool;
        if (var357) {
            var var359: Float = this.dx + this.bdx;
            var62 = (var359 < 0.0 ? -var359 : var359) >= 0.05;
        } else {
            var62 = false;
        }
        var var387: Bool;
        if (var62) {
            var387=!this.cd._hasSetF(1906311168,0.5*this.cd.baseFps,false);
        } else {
            var387 = false;
        }
        var var56: Float;
        if (var387) {
            var fx3: Fx = this._level.fx;
            var baseColor=this.color;var cr=baseColor>>16&255;var cg=baseColor>>8&255;var cb=baseColor&255;var var303=cr/255.;var var306=cg/255.;var var309=cb/255.;
            var var310: Float;
            if (var306 >= var303 && var309 >= var303) {
                var310 = var303;
            } else {
                if (var309 >= var306) {
                    var310 = var306;
                } else {
                    var310 = var309;
                }
            }
            var var47:Float;        if (var303 >= var306 && var303 >= var309) {
                var47 = var303;
            } else {
                if (var306 >= var309) {
                    var47 = var306;
                } else {
                    var47 = var309;
                }
            }
            var var48: Float = var47 - var310;
            var var49: Float = 0.0;
            var var50=0.0; var value=0.0;
            if (var48 != 0.0) {
                var50 = var48 / var47;
                var var316: Float = ((var47 - var303) / 6.0 + var48 / 2.0) / var48;
                var var322: Float = ((var47 - var306) / 6.0 + var48 / 2.0) / var48;
                var var328: Float = ((var47 - var309) / 6.0 + var48 / 2.0) / var48;
                if (var303 == var47) {
                    var49 = var328 - var322;
                } else {
                    if (var306 == var47) {
                        var49 = 0.3333333333333333 + var316 - var328;
                    } else {
                        if (var309 == var47) {
                            var49 = 0.6666666666666666 + var322 - var316;
                        }
                    }
                }
                if (var49 < 0.0) {
                    var49 += 1.0;
                }
                if (var49 > 1.0) {
                    var49 -= 1.0;
                }
            }
            value=0.4;
            var red=0; var green=0; var blue=0;
            var fr=0.0; var fg=0.0; var fb=0.0;
            if(var50==0.0) {
                var n = Math.round(value*255.);
                blue=n; green=n; red=n;
            } else {
                var d=var49*6.;
                var n=Math.floor(d);
                var p=value*(1.0-var50);
                var q=value*(1.0-var50*(d-n));
                var t=value*(1.0-var50*(1.0-(d-n)));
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
            var lAudio2: LevelAudio = this._level.lAudio;
            var var73: hxd.res.Sound = (this.moveSoundToggle ? (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/enm/intro_slime_move1.wav", hxd.res.Sound); }) : hxd.res.Sound) : (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/enm/intro_slime_move2.wav", hxd.res.Sound); }) : hxd.res.Sound));
            lAudio2.playEvent(var73, 0.5, null, null);
            var moveSoundToggle2: Bool = this.moveSoundToggle;
            this.moveSoundToggle = !moveSoundToggle2;
        }
        if (this.visible && !this.forCinematic && !this.cd._hasSetF(377487360, 0.03*this.cd.baseFps, false)) {
            this._level.fx.tailLine(this, 16208154, 0.5, 1.0, 0.6);
            var var484: Float = this.dx + this.bdx;
            var var487:Bool; if(!((var484<0.?-var484:var484)>=0.07)){var v=this.dy+this.bdy;var487=(v<0.?-v:v)>=0.07;}else var487=true;if(var487){this._level.fx.tailHomunculus(this,this.color,this.wallClimbing?(this.dir*5:Float):cast 0,cast 0);
            }
        }
        var var564: Bool;
        if (this.visible && this.hasMoveSounds) {
            var564 = this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && ({ var slopeMap: LevelMap = (this._level == null ? null : this._level.map); var slopeX: Int = this.cx; var slopeY: Int = this.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
        } else {
            var564 = false;
        }
        var var78: Bool;
        if (var564) {
            var var567: Float = this.dx + this.bdx;
            var78 = (var567 < 0.0 ? -var567 : var567) >= 0.05;
        } else {
            var78 = false;
        }
        if (var78 && !this.cd.fastCheck.exists(1908408320)) {
            this.cd._setF(1908408320, 99999.0*this.cd.baseFps, false);
            var audioRecv = this._level.lAudio;
            var loader: hxd.res.Loader = hxd.Res.get_loader();
            var e11: Event = audioRecv.playEvent((cast loader.loadCache("sfx/enm/intro_slime_move_loop.wav", hxd.res.Sound) : hxd.res.Sound), 0.7, null, null);
            e11.holdWhile(function(): Bool {
                var headY: LevelMap;
                var var30: Int;
                var var12: LevelMap;
                var var56: LevelMap;
                var lAudio2: Int;
                var var6: Bool;
                if (this.life > 0 && !this.destroyed) {
                    var var21: LevelMap;
                    var var21: Float = this.dx + this.bdx;
                    var6 = (var21 < 0.0 ? -var21 : var21) >= 0.05;
                } else {
                    var6 = false;
                }
                if(var6)return this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && ({ var slopeMap: LevelMap = (this._level == null ? null : this._level.map); var slopeX: Int = this.cx; var slopeY: Int = this.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));return false;
            }, true, (null : Null<(hxd.snd.Channel) -> Void>));
        }
        var var83: Bool;
        if (this.cd.fastCheck.exists(1908408320)) {
            var var610: Float = this.dx + this.bdx;
            var83 = (var610 < 0.0 ? -var610 : var610) < 0.05;
        } else {
            var83 = false;
        }
        if (var83) {
            var cd6: tool.Cooldown = this.cd;
            cd6._unsetK(1908408320);
        }
        if (this.wallClimbing) {
            this.rotation+=(this.dy+this.bdy)*(this.forCinematic?(this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && ({ var slopeMap: LevelMap = (this._level == null ? null : this._level.map); var slopeX: Int = this.cx; var slopeY: Int = this.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }))?0.75+0.25*Math.cos(this.moveCos*0.4):1.):(this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && ({ var slopeMap: LevelMap = (this._level == null ? null : this._level.map); var slopeX: Int = this.cx; var slopeY: Int = this.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }))?0.9+0.1*Math.cos(this.moveCos*0.4):1.))*super.get_tmod();
        } else {
            this.rotation+=((this.dx+this.bdx)*(this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && ({ var slopeMap: LevelMap = (this._level == null ? null : this._level.map); var slopeX: Int = this.cx; var slopeY: Int = this.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }))?1.:0.5)+(this.dy+this.bdy)*0.4)*(this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && ({ var slopeMap: LevelMap = (this._level == null ? null : this._level.map); var slopeX: Int = this.cx; var slopeY: Int = this.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }))?1.:0.5)*(this.forCinematic?(this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && ({ var slopeMap: LevelMap = (this._level == null ? null : this._level.map); var slopeX: Int = this.cx; var slopeY: Int = this.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }))?0.75+0.25*Math.cos(this.moveCos*0.4):1.):(this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && ({ var slopeMap: LevelMap = (this._level == null ? null : this._level.map); var slopeX: Int = this.cx; var slopeY: Int = this.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }))?0.9+0.1*Math.cos(this.moveCos*0.4):1.))*super.get_tmod();
        }
        var pcx=0;var pcy=0;    for (i in 0...this.parts.length) {
            var a=this.rotation+6.28*i/this.parts.length;var var1077:Bool;if(this.collisionMode!=CollisionMode.None){var ground=this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && ({ var slopeMap: LevelMap = (this._level == null ? null : this._level.map); var slopeX: Int = this.cx; var slopeY: Int = this.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));var1077=!ground;}else var1077=false;var fallStretch=var1077&&this.bodyScale>=0.9;
            var e1: HSprite = this.parts[i];
            e1.set_visible(this.visible);
            var spr4: HSprite = this.spr;
            var sprX: Float = spr4.x;
            var var1088: Float = Math.cos(a);
            var var1091: Float = var1088 * (!fallStretch ? 5 : 3);
            var bodyScale2: Float = this.bodyScale;
            var tx: Float = sprX + var1091 * bodyScale2;
            var spr5: HSprite = this.spr;
            var sprY: Float = spr5.y;
            var var1096: Float = Math.sin(a);
            var var1099: Float = var1096 * (!fallStretch ? 8 : 12);
            var bodyScale3: Float = this.bodyScale;
            var ty: Float = sprY + var1099 * bodyScale3;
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
            var var1216: Float = tx - e1X;
            e1.x = e1X + var1216 * 0.75;
            e1.posChanged = true;
            var e1Y: Float = e1.y;
            var e1Y2: Float = e1.y;
            var var1223: Float = ty - e1Y;
            e1.y = e1Y + var1223 * 0.75;
            var bodyScale4: Float = this.bodyScale;
            var scaleFactor=bodyScale4 * (1.0 + 0.3 * Math.cos(pr.Game.ME.ftime * 0.031 + i * 0.9));
            e1.posChanged = true;
            e1.scaleX=scaleFactor;
            var bodyScale5: Float = this.bodyScale;
            var sc=1.0+0.3*Math.sin(pr.Game.ME.ftime * 0.042 + i * 1.2);
            e1.posChanged = true;
            e1.scaleY=bodyScale5*(sc+(!fallStretch?0.:0.2));
            var e2: HSprite = this.backParts[i];
            e2.set_visible(this.visible);
            var spr3: HSprite = this.spr;
            var sprX2: Float = spr3.x;
            var dir2: Int = this.dir;
            var var1270: Float = sprX2 + -dir2;
            var var1271: Float = Math.cos(a);
            var var1274: Float = var1271 * (!fallStretch ? 6 : 4);
            var bodyScale6: Float = this.bodyScale;
            var tx1: Float = var1270 + var1274 * bodyScale6;
            var spr6: HSprite = this.spr;
            var sprY2: Float = spr6.y;
            var var1279: Float = Math.sin(a);
            var var1282: Float = var1279 * (!fallStretch ? 9 : 13);
            var bodyScale7: Float = this.bodyScale;
            var ty1: Float = sprY2 + var1282 * bodyScale7;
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
            var var1398: Float = tx1 - e2X;
            e2.x = e2X + var1398 * 0.75;
            e2.posChanged = true;
            var e2Y: Float = e2.y;
            var e2Y2: Float = e2.y;
            var var1405: Float = ty1 - e2Y;
            e2.y = e2Y + var1405 * 0.75;
            var bodyScale8: Float = this.bodyScale;
            var scaleFactor=bodyScale8 * (1.0 + 0.3 * Math.cos(pr.Game.ME.ftime * 0.031 + i * 1.7));
            e2.posChanged = true;
            e2.scaleX=scaleFactor;
            var bodyScale9: Float = this.bodyScale;
            var sc=1.0+0.3*Math.sin(pr.Game.ME.ftime * 0.042 + i * 0.7);
            e2.posChanged = true;
            e2.scaleY=bodyScale9*(sc+(!fallStretch?0.:0.2));
        }
        if (this.eye.visible && !this.cd._hasSetF(1910505472, 0.02*this.cd.baseFps, false)) {
            var p: HParticle = this.pool.alloc(this.fxSb, this._level.fx.makeFxTile(Assets.fx.getTile("fxDotWhite"), null), Math.random() * 2.0 * (Std.random(2) * 2 - 1), Math.random() * 1.6 * (Std.random(2) * 2 - 1) + 3.0, (null : { var __alloc: Int; }), null);
            var rtChannelWeight1374: Float = 1.0;
            var var1517: Float = (((16777215 : UInt) >>> 16) : UInt);
            var var1524: Float = var1517 + ((((13049661 : UInt) >>> 16) : UInt) - var1517) * rtChannelWeight1374;
            p.r = Std.int((var1524 > 0.0 ? var1524 + 0.5 : (var1524 < 0.0 ? var1524 - 0.5 : 0.0))) / 255.0;
            var var1539: Float = (((16777215 : UInt) >>> 8 & 255) : UInt);
            var var1548: Float = var1539 + ((((13049661 : UInt) >>> 8 & 255) : UInt) - var1539) * rtChannelWeight1374;
            p.g = Std.int((var1548 > 0.0 ? var1548 + 0.5 : (var1548 < 0.0 ? var1548 - 0.5 : 0.0))) / 255.0;
            var var1561: Float = (((16777215 : UInt) & 255) : UInt);
            var var1568: Float = var1561 + ((((13049661 : UInt) & 255) : UInt) - var1561) * rtChannelWeight1374;
            p.b = Std.int((var1568 > 0.0 ? var1568 + 0.5 : (var1568 < 0.0 ? var1568 - 0.5 : 0.0))) / 255.0;
            p.setFadeS(0.2 + Math.random() * 0.2, 0.1, 0.5);
            p.scaleX=p.scaleY=1.0+Math.random();
            p.gy = -(0.02 + Math.random() * 0.06999999999999999);
            p.dr = Math.random() * 0.1 * (Std.random(2) * 2 - 1);
            p.frictX = p.frictY = 0.9;
            p.rotation = Math.random() * 6.28;
            p.scaleMul = 0.97;
            p.set_lifeS(0.2 + Math.random() * 0.3);
            p = this.pool.alloc(this.fxSb, this._level.fx.makeFxTile(Assets.fx.getTile("fxDotWhite"), null), Math.random() * 2.0 * (Std.random(2) * 2 - 1), Math.random() * 1.6 * (Std.random(2) * 2 - 1) + 3.0, (null : { var __alloc: Int; }), null);
            var rtChannelWeight1393: Float = 1.0;
            var var1663: Float = (((16777215 : UInt) >>> 16) : UInt);
            var var1670: Float = var1663 + ((((13049661 : UInt) >>> 16) : UInt) - var1663) * rtChannelWeight1393;
            p.r = Std.int((var1670 > 0.0 ? var1670 + 0.5 : (var1670 < 0.0 ? var1670 - 0.5 : 0.0))) / 255.0;
            var var1685: Float = (((16777215 : UInt) >>> 8 & 255) : UInt);
            var var1694: Float = var1685 + ((((13049661 : UInt) >>> 8 & 255) : UInt) - var1685) * rtChannelWeight1393;
            p.g = Std.int((var1694 > 0.0 ? var1694 + 0.5 : (var1694 < 0.0 ? var1694 - 0.5 : 0.0))) / 255.0;
            var var1707: Float = (((16777215 : UInt) & 255) : UInt);
            var var1714: Float = var1707 + ((((13049661 : UInt) & 255) : UInt) - var1707) * rtChannelWeight1393;
            p.b = Std.int((var1714 > 0.0 ? var1714 + 0.5 : (var1714 < 0.0 ? var1714 - 0.5 : 0.0))) / 255.0;
            p.setFadeS(0.2 + Math.random() * 0.2, 0.1, 0.5);
            p.scaleX=p.scaleY=1.0+Math.random();
            p.gy = -(0.02 + Math.random() * 0.06999999999999999);
            p.dr = Math.random() * 0.1 * (Std.random(2) * 2 - 1);
            p.frictX = p.frictY = 0.9;
            p.rotation = Math.random() * 6.28;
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
                var var1780=this.spr!=null?this.spr.x:(this.cx+this.xr)*24.;var var1788=this.spr!=null?this.spr.y:(this.cy+this.yr)*24.;
                var hei4: Float = this.hei;
                var var1797: Float = var1788 - hei4 * 0.5;
                var var1798: pr.Level = this._level;
                var game2: pr.Game = var1798.game;
                var hero2: en.Hero = game2.hero;
                var headX2: Float = hero2.get_headX();
                var var1801: pr.Level = this._level;
                var game3: pr.Game = var1801.game;
                var hero3: en.Hero = game3.hero;
                var headY2: Float = hero3.get_headY();
                var cd8: tool.Cooldown = this.cd;
                var exists2: Bool = cd8.fastCheck.exists(1166016512);
                var var1810: Float;
                if (exists2) {
                    var1810 = 1.0;
                } else {
                    var var1811: pr.Level = this._level;
                    var gameHero2: en.Hero = var1811.game.hero;
                    var var1815: Float;
                    if (gameHero2 == null) {
                        var1815 = 99999.0;
                    } else {
                        var var1817: Float;
                        if (gameHero2 == null) {
                            var1817 = 99999.0;
                        } else {
                            var ratio=0.020833333333333332;var dx=(this.cx+this.xr)-(gameHero2.cx+gameHero2.xr);var dy=this.cy+this.yr-ratio*this.hei-(gameHero2.cy+gameHero2.yr-ratio*gameHero2.hei);var1817=dx*dx+dy*dy;
                        }
                        var1815 = Math.sqrt(var1817);
                    }
                    var var1847: Float = var1815 / (cast 18);
                    var1810 = (var1847 < 0.0 ? 0.0 : (var1847 > 1.0 ? 1.0 : var1847));
                }
                e.render(var1780, var1797, headX2, headY2, var1810);
                var visible4: Bool = this.visible;
                e.visible = visible4;
                for (var122 in (cast e.parts : Array<HSpriteBE>)) {
                    var122.visible = visible4;
                }
                i1++;
            }
        }
    }

    public function tryToGrabItem(e: Entity): Bool {
        if (e == this.ignoredItem) {
            var var5: Float;
            if (e == null) {
                var5 = 99999.0;
            } else {
                var var74: Float;
                if (e == null) {
                    var74 = 99999.0;
                } else {
                    var roundtripScale:Float = 0.020833333333333332;
                    var var80: Float;
                    var80 = this.cx + this.xr - (e.cx + e.xr);
                    var var93: Float;
                    var93 = this.cy + this.yr - roundtripScale * this.hei - (e.cy + e.yr - roundtripScale * e.hei);
                    var74 = var80 * var80 + var93 * var93;
                }
                var5 = Math.sqrt(var74);
            }
            if (var5 >= 3.0) {
                this.ignoredItem = null;
            } else {
                return false;
            }
        }
        var var19: Bool;
        if (Std.is(e, en.inter.ItemDrop) && (cast e : en.inter.ItemDrop).inArmory || e.life <= 0 || e.destroyed) {
            var19 = true;
        } else {
            var var104: Float;
            if (e == null) {
                var104 = 99999.0;
            } else {
                var var106: Float;
                if (e == null) {
                    var106 = 99999.0;
                } else {
                    var roundtripScale:Float = 0.020833333333333332;
                    var var116: Float;
                    var116 = this.cx + this.xr - (e.cx + e.xr);
                    var var131: Float;
                    var131 = this.cy + this.yr - roundtripScale * this.hei - (e.cy + e.yr - roundtripScale * e.hei);
                    var106 = var116 * var116 + var131 * var131;
                }
                var104 = Math.sqrt(var106);
            }
            var19 = var104 > 2.0;
        }
        var var732: Bool;
        if (!var19) {
            var var137:Bool = false;
            var var20:Null<Int> = null;
            var roundtripReceiver:Entity = this;
            var var26: Bool;
            if (Std.is(e, en.inter.Door) || Std.is(e, en.active.EtheralDoorSocle)) {
                var var24: LevelMap = (this._level == null ? null : this._level.map);
                var eCx: Int;
                eCx = e.cx;
                var eCy: Int;
                eCy = e.cy;
                var26 = var24.hasColl(eCx, eCy);
            } else {
                var26 = false;
            }
            var var166: Bool;
            if (var26) {
                var166 = super.sightCheckCase(e.cx - 1, e.cy, (null : Null<Int>)) || super.sightCheckCase(e.cx + 1, e.cy, (null : Null<Int>));
            } else {
                var var175: Int;
                var175 = Std.int((this.cx + this.xr) * 24.0 / 24.0);
                var var188: Int;
                var188 = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
                var var197: Int;
                var197 = Std.int((e.cx + e.xr) * 24.0 / 24.0);
                var var210: Int;
                var210 = Std.int(((e.cy + e.yr) * 24.0 - e.hei * 0.5) / 24.0);
                if (var20 != null) {
                    var var211: Int;
                    var211 = var175;
                    var var36: Int;
                    var36 = var188;
                    var var37: Int;
                    var37 = var197;
                    var var38: Int;
                    var38 = var210;
                    var var213: LevelMap = ((this : Entity)._level == null ? null : (this : Entity)._level.map);
                    var var29: LevelMap;
                    var var44: Bool;
                    if (!(var175 >= 0 && var175 < var213.wid && var188 >= 0 && var188 < var213.hei) || var213.hasColl(var175, var188) && var213.collisions[var175 + var188 * var213.wid] & 4 == 0) {
                        if (var137) {
                            if ((this : Entity)._level == null) {
                                var29 = null;
                            } else {
                                var29 = (this : Entity)._level.map;
                            }
                            if (var175 >= 0 && var175 < var29.wid && var188 >= 0 && var188 < var29.hei) {
                                if (var29.collisions[var175 + var188 * var29.wid] & 8 != 0) {
                                    if (var29.hasColl(var175, var188 + 1)) {
                                        var roundtripIndex = var188 - 1;
                                        var44 = var175 >= 0 && var175 < var29.wid && roundtripIndex >= 0 && roundtripIndex < var29.hei && var29.collisions[var175 + (roundtripIndex) * var29.wid] & 512 != 0;
                                    } else {
                                        var44 = true;
                                    }
                                } else {
                                    var44 = false;
                                }
                            } else {
                                var44 = false;
                            }
                        } else {
                            var44 = false;
                        }
                    } else {
                        var44 = true;
                    }
                    var var47: Bool;
                    if (!var44) {
                        var var299: LevelMap = ((this : Entity)._level == null ? null : (this : Entity)._level.map);
                        var var301: Int;
                        var301 = cast(var20, Int);
                        var var304: Int;
                        var304 = var175 + var188 * var299.wid;
                        if (var304 >= var299.fastSpots.length) {
                            var47 = false;
                        } else {
                            var var48: SpotFlags;
                            var48 = var299.fastSpots[var304];
                            if (var48 != null && (var301 > 31 ? var48.high : var48.low) & 1 << var301 != 0) { var47 = true; } else { var47 = false; }
                        }
                    } else {
                        var47 = true;
                    }
                    var var425: Bool;
                    if (var47) {
                        var var315: LevelMap = ((this : Entity)._level == null ? null : (this : Entity)._level.map);
                        var var42: LevelMap;
                        var var50: Bool;
                        if (!(var197 >= 0 && var197 < var315.wid && var210 >= 0 && var210 < var315.hei) || var315.hasColl(var197, var210) && var315.collisions[var197 + var210 * var315.wid] & 4 == 0) {
                            if (var137) {
                                if ((this : Entity)._level == null) {
                                    var42 = null;
                                } else {
                                    var42 = (this : Entity)._level.map;
                                }
                                if (var197 >= 0 && var197 < var42.wid && var210 >= 0 && var210 < var42.hei) {
                                    if (var42.collisions[var197 + var210 * var42.wid] & 8 != 0) {
                                        if (var42.hasColl(var197, var210 + 1)) {
                                            var roundtripIndex = var210 - 1;
                                            var50 = var197 >= 0 && var197 < var42.wid && roundtripIndex >= 0 && roundtripIndex < var42.hei && var42.collisions[var197 + (roundtripIndex) * var42.wid] & 512 != 0;
                                        } else {
                                            var50 = true;
                                        }
                                    } else {
                                        var50 = false;
                                    }
                                } else {
                                    var50 = false;
                                }
                            } else {
                                var50 = false;
                            }
                        } else {
                            var50 = true;
                        }
                        var var51: Bool;
                        if (!var50) {
                            var var406: LevelMap = ((this : Entity)._level == null ? null : (this : Entity)._level.map);
                            var var408: Int;
                            var408 = cast(var20, Int);
                            var var411: Int;
                            var411 = var197 + var210 * var406.wid;
                            if (var411 >= var406.fastSpots.length) {
                                var51 = false;
                            } else {
                                var var416: SpotFlags;
                                var416 = var406.fastSpots[var411];
                                if (var416 != null && (var408 > 31 ? var416.high : var416.low) & 1 << var408 != 0) { var51 = true; } else { var51 = false; }
                            }
                        } else {
                            var51 = true;
                        }
                        var425 = !var51;
                    } else {
                        var425 = true;
                    }
                    if (var425) {
                        var166 = false;
                    } else {
                        var var428: Int;
                        var428 = var210 - var188;
                        var var429: Int;
                        var429 = var197 - var175;
                        var var431: Int;
                        var431 = (var428 < 0 ? -var428 : var428);
                        var var433: Int;
                        var433 = (var429 < 0 ? -var429 : var429);
                        var var434: Bool;
                        var434 = var431 > var433;
                        if (var434) {
                            var211 = var188;
                            var36 = var175;
                            var37 = var210;
                            var38 = var197;
                        }
                        if (var37 < var211) {
                            var var435: Int;
                            var435 = var211;
                            var211 = var37;
                            var37 = var435;
                            var var436: Int;
                            var436 = var36;
                            var36 = var38;
                            var38 = var436;
                        }
                        var var437: Int;
                        var437 = var37 - var211;
                        var var438: Int;
                        var438 = var38 - var36;
                        var var440: Int;
                        var var440T: Int = (var438 < 0 ? -var438 : var438);
                        var440 = Math.floor(var440T);
                        var var444: Int;
                        var444 = Math.floor(var437 / 2.0);
                        var var55: Int;
                        var55 = var36;
                        var var56: Int;
                        var56 = (var36 < var38 ? 1 : -1);
                        var var445: Bool;
                        var445 = true;
                        if (var434) {
                            for (var446 in var211...(var37 + 1)) {
                                var var448: LevelMap = (roundtripReceiver._level == null ? null : roundtripReceiver._level.map);
                                var var481: LevelMap;
                                var var64: Bool;
                                if (!(var55 >= 0 && var55 < var448.wid && var446 >= 0 && var446 < var448.hei) || (var55 >= 0 && var55 < var448.wid && var446 >= 0 && var446 < var448.hei ? var448.collisions[var55 + var446 * var448.wid] & 1 != 0 : true) && var448.collisions[var55 + var446 * var448.wid] & 4 == 0) {
                                    if (var137) {
                                        if (roundtripReceiver._level == null) {
                                            var481 = null;
                                        } else {
                                            var481 = roundtripReceiver._level.map;
                                        }
                                        if (var55 >= 0 && var55 < var481.wid && var446 >= 0 && var446 < var481.hei) {
                                            if (var481.collisions[var55 + var446 * var481.wid] & 8 != 0) {
                                                if (var481.hasColl(var55, var446 + 1)) {
                                                    var roundtripIndex = var446 - 1;
                                                    var64 = var55 >= 0 && var55 < var481.wid && roundtripIndex >= 0 && roundtripIndex < var481.hei && var481.collisions[var55 + (roundtripIndex) * var481.wid] & 512 != 0;
                                                } else {
                                                    var64 = true;
                                                }
                                            } else {
                                                var64 = false;
                                            }
                                        } else {
                                            var64 = false;
                                        }
                                    } else {
                                        var64 = false;
                                    }
                                } else {
                                    var64 = true;
                                }
                                var var66: Bool;
                                if (!var64) {
                                    var var535: LevelMap = (roundtripReceiver._level == null ? null : roundtripReceiver._level.map);
                                    var var537: Int;
                                    var537 = cast(var20, Int);
                                    var var540: Int;
                                    var540 = var55 + var446 * var535.wid;
                                    if (var540 >= var535.fastSpots.length) {
                                        var66 = false;
                                    } else {
                                        var var545: SpotFlags;
                                        var545 = var535.fastSpots[var540];
                                        if (var545 != null && (var537 > 31 ? var545.high : var545.low) & 1 << var537 != 0) { var66 = true; } else { var66 = false; }
                                    }
                                } else {
                                    var66 = true;
                                }
                                if (!var66) {
                                    var445 = false;
                                    break;
                                }
                                var var555: Int;
                                var555 = var444 - var440;
                                var444 = var555;
                                if (var555 < 0) {
                                    var55 += var56;
                                    var444 += var437;
                                }
                            }
                        } else {
                            for (var562 in var211...(var37 + 1)) {
                                var var564: LevelMap = (roundtripReceiver._level == null ? null : roundtripReceiver._level.map);
                                var var600: LevelMap;
                                var var655: Bool;
                                if (!(var562 >= 0 && var562 < var564.wid && var55 >= 0 && var55 < var564.hei) || (var562 >= 0 && var562 < var564.wid && var55 >= 0 && var55 < var564.hei ? var564.collisions[var562 + var55 * var564.wid] & 1 != 0 : true) && var564.collisions[var562 + var55 * var564.wid] & 4 == 0) {
                                    if (var137) {
                                        if (roundtripReceiver._level == null) {
                                            var600 = null;
                                        } else {
                                            var600 = roundtripReceiver._level.map;
                                        }
                                        if (var562 >= 0 && var562 < var600.wid && var55 >= 0 && var55 < var600.hei) {
                                            if (var600.collisions[var562 + var55 * var600.wid] & 8 != 0) {
                                                if (var600.hasColl(var562, var55 + 1)) {
                                                    var roundtripIndex = var55 - 1;
                                                    var655 = var562 >= 0 && var562 < var600.wid && roundtripIndex >= 0 && roundtripIndex < var600.hei && var600.collisions[var562 + (roundtripIndex) * var600.wid] & 512 != 0;
                                                } else {
                                                    var655 = true;
                                                }
                                            } else {
                                                var655 = false;
                                            }
                                        } else {
                                            var655 = false;
                                        }
                                    } else {
                                        var655 = false;
                                    }
                                } else {
                                    var655 = true;
                                }
                                var var665: Bool;
                                if (!var655) {
                                    var var657: LevelMap = (roundtripReceiver._level == null ? null : roundtripReceiver._level.map);
                                    var var659: Int;
                                    var659 = cast(var20, Int);
                                    var var662: Int;
                                    var662 = var562 + var55 * var657.wid;
                                    if (var662 >= var657.fastSpots.length) {
                                        var665 = false;
                                    } else {
                                        var var668: SpotFlags;
                                        var668 = var657.fastSpots[var662];
                                        if (var668 != null && (var659 > 31 ? var668.high : var668.low) & 1 << var659 != 0) { var665 = true; } else { var665 = false; }
                                    }
                                } else {
                                    var665 = true;
                                }
                                if (!var665) {
                                    var445 = false;
                                    break;
                                }
                                var var678: Int;
                                var678 = var444 - var440;
                                var444 = var678;
                                if (var678 < 0) {
                                    var55 += var56;
                                    var444 += var437;
                                }
                            }
                        }
                        var166 = var445;
                    }
                } else {
                    var var682: Int;
                    var682 = var175;
                    var var683: Int;
                    var683 = var188;
                    var var684: Int;
                    var684 = var197;
                    var var685: Int;
                    var685 = var210;
                    var var67: ((Int, Int) -> Bool) = (var137 ? this.isPositionEmptyWithoutOneWay : this.isPositionEmpty);
                    if (!(var67(var175, var188) && var67(var197, var210))) {
                        var166 = false;
                    } else {
                        var var689: Int;
                        var689 = var210 - var188;
                        var var690: Int;
                        var690 = var197 - var175;
                        var var692: Int;
                        var692 = (var689 < 0 ? -var689 : var689);
                        var var694: Int;
                        var694 = (var690 < 0 ? -var690 : var690);
                        var var695: Bool;
                        var695 = var692 > var694;
                        if (var695) {
                            var682 = var188;
                            var683 = var175;
                            var684 = var210;
                            var685 = var197;
                        }
                        if (var684 < var682) {
                            var var696: Int;
                            var696 = var682;
                            var682 = var684;
                            var684 = var696;
                            var var697: Int;
                            var697 = var683;
                            var683 = var685;
                            var685 = var697;
                        }
                        var var698: Int;
                        var698 = var684 - var682;
                        var var699: Int;
                        var699 = var685 - var683;
                        var var703: Int;
                        var var703T: Int = (var699 < 0 ? -var699 : var699);
                        var703 = Math.floor(var703T);
                        var var707: Int;
                        var707 = Math.floor(var698 / 2.0);
                        var var708: Int;
                        var708 = var683;
                        var var709: Int;
                        var709 = (var683 < var685 ? 1 : -1);
                        var var710: Bool;
                        var710 = true;
                        if (var695) {
                            for (var714 in var682...(var684 + 1)) {
                                if (!var67(var708, var714)) {
                                    var710 = false;
                                    break;
                                }
                                var var717: Int;
                                var717 = var707 - var703;
                                var707 = var717;
                                if (var717 < 0) {
                                    var708 += var709;
                                    var707 += var698;
                                }
                            }
                        } else {
                            for (var724 in var682...(var684 + 1)) {
                                if (!var67(var724, var708)) {
                                    var710 = false;
                                    break;
                                }
                                var var727: Int;
                                var727 = var707 - var703;
                                var707 = var727;
                                if (var727 < 0) {
                                    var708 += var709;
                                    var707 += var698;
                                }
                            }
                        }
                        var166 = var710;
                    }
                }
            }
            var732 = !var166;
        } else {
            var732 = true;
        }
        if (var732) {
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
            eSpr.posChanged = true;
            eSpr.x = targetSprPosX;
            eSpr.posChanged = true;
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
            var target=a1;        var var178: Float = Math.atan2(this.dy, this.dx);
            var var16=target;
            while (var16 < -3.141592653589793) {
                var16 += 6.283185307179586;
            }
            while (var16 > 3.141592653589793) {
                var16 -= 6.283185307179586;
            }
            target=var16;        var var183: Float = var178;
            while (var183 < -3.141592653589793) {
                var183 += 6.283185307179586;
            }
            while (var183 > 3.141592653589793) {
                var183 -= 6.283185307179586;
            }
            var var189: Float = target - var183;
            while (var189 < -3.141592653589793) {
                var189 += 6.283185307179586;
            }
            while (var189 > 3.141592653589793) {
                var189 -= 6.283185307179586;
            }
            var angleDelta=var189;        this.frict = ((angleDelta < 0.0 ? -angleDelta : angleDelta) >= 0.8 ? 0.5 : 0.8);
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
                var oldPos2: tool.CPoint = this.oldPos;
                oldPos2.cx = this.cx;
                oldPos2.cy = this.cy;
            }
        }
        var var263: Bool;
        if (this.focused != null) {
            var var35 = this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && ({ var slopeMap: LevelMap = (this._level == null ? null : this._level.map); var slopeX: Int = this.cx; var slopeY: Int = this.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
            var263 = !var35 || this.collisionMode == CollisionMode.Ladder || this.collisionMode == CollisionMode.WallGrab;
        } else {
            var263 = false;
        }
        if (var263) {
            this.clearFocus();
        }
        var var276: Bool;
        if (this.attachedToHero) {
            if (this._level.game.hero != null) {
                var gameHero2: en.Hero = this._level.game.hero;
                var276 = !(gameHero2.life > 0 && !gameHero2.destroyed);
            } else {
                var276 = true;
            }
        } else {
            var276 = false;
        }
        if (var276) {
            super.destroy();
            return;
        }
        var var603: Bool;
        var var37: LevelMap;
        var var107: Bool;
        if (!this.cd.fastCheck.exists(1166016512)) {
            var var291: Bool;
            if (!this.cd.fastCheck.exists(1166016512)) {
                var controller2: tool.Controller.ControllerAccess = this.controller;
                var291 = controller2.manualLock || controller2.parent.isLocked || controller2.parent.exclusiveId != null && controller2.parent.exclusiveId != controller2.id || Sys.time() < controller2.parent.suspendTimer;
            } else {
                var291 = true;
            }
            var jumpKeyDown: Bool;
            if (!var291 && !this.forCinematic && !this._level.game.hasCinematic() && !this.cd.fastCheck.exists(255852544) && !this.cd.fastCheck.exists(801112064)) {
                var controller4: tool.Controller.ControllerAccess = this.controller;
                jumpKeyDown = controller4.isDown(0);
            } else {
                jumpKeyDown = false;
            }
            if (jumpKeyDown && this.jumpExtra > 0) {
                this.jumpExtra--;
                this.dy -= 0.15;
            }
            var var455: Bool;
            if (this.jumpExtra > 0) {
                var455 = this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && ({ var slopeMap: LevelMap = (this._level == null ? null : this._level.map); var slopeX: Int = this.cx; var slopeY: Int = this.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
            } else {
                var455 = false;
            }
            if (var455) {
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
            var var806: Bool;
            if (this.wallClimbing) {
                var var781: LevelMap = (this._level == null ? null : this._level.map);
                var var785: Int = this.cx + this.dir;
                var806 = !(var781.hasColl(var785, ((this.cy + 1) : Int)));
            } else {
                var806 = false;
            }
            var var825: Bool;
            if (var806) {
                var var808: LevelMap = (this._level == null ? null : this._level.map);
                var spotK11: Int = 0;            var var815: Int = this.cx + this.cy * var808.wid;
                var var66: Bool;
                if (var815 >= var808.fastSpots.length) {
                    var66 = false;
                } else {
                    var var67: SpotFlags = var808.fastSpots[var815];
                    if (var67 != null && (spotK11 > 31 ? var67.high : var67.low) & 1 << spotK11 != 0) { var66 = true; } else { var66 = false; }
                }
                var825 = !var66;
            } else {
                var825 = false;
            }
            if (var825) {
                this.stopClimbing();
                this.dy = 0.1;
            }
            var var853: Bool;
            if (this.wallClimbing) {
                var var830: LevelMap = (this._level == null ? null : this._level.map);
                var var834: Int = this.cx + this.dir;
                var cy2: Int = this.cy;
                var853 = !(var830.hasColl(var834, cy2));
            } else {
                var853 = false;
            }
            var var876: Bool;
            if (var853) {
                var var855: LevelMap = (this._level == null ? null : this._level.map);
                var spotK12: Int = 0;            var var862: Int = this.cx + this.cy * var855.wid;
                var var70: Bool;
                if (var862 >= var855.fastSpots.length) {
                    var70 = false;
                } else {
                    var var867: SpotFlags = var855.fastSpots[var862];
                    if (var867 != null && (spotK12 > 31 ? var867.high : var867.low) & 1 << spotK12 != 0) { var70 = true; } else { var70 = false; }
                }
                var876 = !var70;
            } else {
                var876 = false;
            }
            if (var876) {
                this.stopClimbing();
            }
            var var879: LevelMap = (this._level == null ? null : this._level.map);
            var spotK13: Int = 0;        var var886: Int = this.cx + this.cy * var879.wid;
            var var889: Bool;
            if (var886 >= var879.fastSpots.length) {
                var889 = false;
            } else {
                var var892: SpotFlags = var879.fastSpots[var886];
                if (var892 != null && (spotK13 > 31 ? var892.high : var892.low) & 1 << spotK13 != 0) { var889 = true; } else { var889 = false; }
            }
            var var73: Bool;
            if((!var889||!this.wallClimbing)&&this.ignoreGround==null){
                var var903: LevelMap = (this._level == null ? null : this._level.map);
                var cx8: Int = this.cx;
                var73 = var903.hasColl(cx8, ((this.cy - 1) : Int));
            }else var73=false;
            var var75: Bool;
            if (var73) {
                var var926: LevelMap = (this._level == null ? null : this._level.map);
                var cx9: Int = this.cx;
                var var931: Int = this.cy - 1;
                if (cx9 >= 0 && cx9 < var926.wid && var931 >= 0 && var931 < var926.hei) {
                    if (var926.collisions[cx9 + var931 * var926.wid] & 8 != 0) {
                        if (var926.hasColl(cx9, var931 + 1)) {
                            var rpAbove = var931 - 1;
                            var75 = cx9 >= 0 && cx9 < var926.wid && rpAbove >= 0 && rpAbove < var926.hei && var926.collisions[cx9 + rpAbove * var926.wid] & 512 != 0;
                        } else {
                            var75 = true;
                        }
                    } else {
                        var75 = false;
                    }
                } else {
                    var75 = false;
                }
            } else {
                var75 = false;
            }
            if (var75 && this.yr <= 0.85) {
                this.stopClimbing();
                super.cancelVelocities();
                this.yr = 0.3;
                super.bump(0.0, -0.52, null);
                var cd2: tool.Cooldown = this.cd;
                cd2._setF(538968064, 0.2 * this.cd.baseFps, false);
            }
            var var1460: Bool;
            if (this.wallClimbing) {
                var controller5: tool.Controller.ControllerAccess = this.controller;
                var var1017: Int = (Main.ME.options.invertPlayerMovements ? -1 : 1);
                var movementSticks: Array<Int> = controller5.getMovementSticks(null);
                var var1034: Float = ({var neg=11;var pos=13;var zone=controller5.leftDeadZone;if(controller5.isInputLocked()){0.;}else if(controller5.parent.isHeld(neg)){-1.*var1017;}else if(controller5.parent.isHeld(pos)){1.*var1017;}else if(controller5.parent.gc==null){0.;}else{var total=0.;for(stick in movementSticks)total+=controller5.parent.gc.stickValue(stick,zone);total*var1017;}});
                var var1231: Bool;
                if (var1034 < 0.0) {
                    var var1209: LevelMap = (this._level == null ? null : this._level.map);
                    var var1213: Int = this.cx - 1;
                    var cy3: Int = this.cy;
                    var1231 = var1213 >= 0 && var1213 < var1209.wid && cy3 >= 0 && cy3 < var1209.hei && var1209.collisions[var1213 + cy3 * var1209.wid] & 64 != 0;
                } else {
                    var1231 = false;
                }
                if (!var1231) {
                    var controller3 = this.controller;
                    var var1236: Int = (Main.ME.options.invertPlayerMovements ? -1 : 1);
                    var movementSticks2: Array<Int> = controller3.getMovementSticks(null);
                    if (((({var neg=11;var pos=13;var zone=controller3.leftDeadZone;if(controller3.isInputLocked()){0.;}else if(controller3.parent.isHeld(neg)){-1.*var1236;}else if(controller3.parent.isHeld(pos)){1.*var1236;}else if(controller3.parent.gc==null){0.;}else{var total=0.;for(stick in movementSticks2)total+=controller3.parent.gc.stickValue(stick,zone);total*var1236;}})) : Float) > 0.0) {
                        var var1437: LevelMap = (this._level == null ? null : this._level.map);
                        var var1441: Int = this.cx + 1;
                        var cy4: Int = this.cy;
                        var1460 = var1441 >= 0 && var1441 < var1437.wid && cy4 >= 0 && cy4 < var1437.hei && var1437.collisions[var1441 + cy4 * var1437.wid] & 64 != 0;
                    } else {
                        var1460 = false;
                    }
                } else {
                    var1460 = true;
                }
            } else {
                var1460 = false;
            }
            if (var1460) {
                this.stopClimbing();
                this.cx += this.dir;
                this.xr = (this.dir == 1 ? 0.1 : 0.9);
                this.yr = 1.0;
            }
            var var1472: LevelMap = (this._level == null ? null : this._level.map);
            var cx10: Int = this.cx;
            var var1477: Int = this.cy - 1;
            var var1520: Bool;
            if (var1472.hasColl(cx10, var1477)) {
                var37 = (this._level == null ? null : this._level.map);
                var var1499: Int = this.cx + this.dir;
                var1520 = !(var37.hasColl(var1499, ((this.cy - 1) : Int)));
            } else {
                var1520 = false;
            }
            var var1548: Bool;
            if (var1520) {
                var var1522: LevelMap = (this._level == null ? null : this._level.map);
                var var1528: Int = this.cx + this.dir * 2;
                var1548 = var1522.hasColl(var1528, ((this.cy - 1) : Int));
            } else {
                var1548 = false;
            }
            if (var1548 && this.dy < 0.0 && (this.dir == 1 && this.xr >= 0.6 || this.dir == -1 && this.xr <= 0.4)) {
                this.cx += this.dir;
                this.dy -= 1.0;
                this.xr = (this.dir == 1 ? 0.1 : 0.9);
                this.yr = 1.0;
            }
            var var1655: Bool;
            if (this.wallClimbing) {
                var var1571: LevelMap = (this._level == null ? null : this._level.map);
                var spotK14: Int = 15;            var var1578: Int = this.cx + this.cy * var1571.wid;
                var var1581: Bool;
                if (var1578 >= var1571.fastSpots.length) {
                    var1581 = false;
                } else {
                    var var1584: SpotFlags = var1571.fastSpots[var1578];
                    if (var1584 != null && (spotK14 > 31 ? var1584.high : var1584.low) & 1 << spotK14 != 0) { var1581 = true; } else { var1581 = false; }
                }
                var var1607: Bool;
                if (var1581) {
                    var var105: LevelMap = (this._level == null ? null : this._level.map);
                    var spotK15: Int = 7;                var var1604: Int = this.cx + this.dir + (this.cy - 1) * var105.wid;
                    if (var1604 >= var105.fastSpots.length) {
                        var1607 = false;
                    } else {
                        var var1610: SpotFlags = var105.fastSpots[var1604];
                        if (var1610 != null && (spotK15 > 31 ? var1610.high : var1610.low) & 1 << spotK15 != 0) { var1607 = true; } else { var1607 = false; }
                    }
                } else {
                    var1607 = false;
                }
                if (!var1607) {
                    var var1620: LevelMap = (this._level == null ? null : this._level.map);
                    var spotK16: Int = 14;                var var1627: Int = this.cx + this.cy * var1620.wid;
                    if (var1627 >= var1620.fastSpots.length) {
                        var107 = false;
                    } else {
                        var var1632: SpotFlags = var1620.fastSpots[var1627];
                        if (var1632 != null && (spotK16 > 31 ? var1632.high : var1632.low) & 1 << spotK16 != 0) { var107 = true; } else { var107 = false; }
                    }
                    if (var107) {
                        var var106: LevelMap = (this._level == null ? null : this._level.map);
                        var spotK17: Int = 8;                    var var1652: Int = this.cx + this.dir + (this.cy - 1) * var106.wid;
                        if (var1652 >= var106.fastSpots.length) {
                            var1655 = false;
                        } else {
                            var var1658: SpotFlags = var106.fastSpots[var1652];
                            var var1667: Bool;
                            if (var1658 != null && (spotK17 > 31 ? var1658.high : var1658.low) & 1 << spotK17 != 0) { var1667 = true; } else { var1667 = false; }
                            var1655 = var1667;
                        }
                    } else {
                        var1655 = false;
                    }
                } else {
                    var1655 = true;
                }
            } else {
                var1655 = false;
            }
            if (var1655) {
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
                var var1723: Int = (Main.ME.options.invertPlayerMovements ? -1 : 1);
                var movementSticks3: Array<Int> = controller6.getMovementSticks(null);
                var var1741: Float = ({var neg=11;var pos=13;var zone=controller6.leftDeadZone;if(controller6.isInputLocked()){0.;}else if(controller6.parent.isHeld(neg)){-1.*var1723;}else if(controller6.parent.isHeld(pos)){1.*var1723;}else if(controller6.parent.gc==null){0.;}else{var total=0.;for(stick in movementSticks3)total+=controller6.parent.gc.stickValue(stick,zone);total*var1723;}});
                var var1948: Bool;
                if (var1741 > 0.0 && this.dir == 1 && this.xr >= 0.55 && this.yr >= 0.6) {
                    var var1936: LevelMap = (this._level == null ? null : this._level.map);
                    var spotK18: Int = 7;                var var1945: Int = this.cx + this.dir + this.cy * var1936.wid;
                    if (var1945 >= var1936.fastSpots.length) {
                        var1948 = false;
                    } else {
                        var var1951: SpotFlags = var1936.fastSpots[var1945];
                        if (var1951 != null && (spotK18 > 31 ? var1951.high : var1951.low) & 1 << spotK18 != 0) { var1948 = true; } else { var1948 = false; }
                    }
                } else {
                    var1948 = false;
                }
                if (var1948) {
                    this.stopClimbing();
                    this.dy = 0.0;
                    super.bump(0.05 * this.dir, -0.15, null);
                    var cd4: tool.Cooldown = this.cd;
                    cd4._setF(-1495269376, 0.1 * this.cd.baseFps, false);
                }
                var controller7: tool.Controller.ControllerAccess = this.controller;
                var var2001: Int = (Main.ME.options.invertPlayerMovements ? -1 : 1);
                var movementSticks4: Array<Int> = controller7.getMovementSticks(null);
                var var2019: Float = ({var neg=11;var pos=13;var zone=controller7.leftDeadZone;if(controller7.isInputLocked()){0.;}else if(controller7.parent.isHeld(neg)){-1.*var2001;}else if(controller7.parent.isHeld(pos)){1.*var2001;}else if(controller7.parent.gc==null){0.;}else{var total=0.;for(stick in movementSticks4)total+=controller7.parent.gc.stickValue(stick,zone);total*var2001;}});
                var var2224: Bool;
                if (var2019 < 0.0 && this.dir == -1 && this.xr <= 0.45 && this.yr >= 0.6) {
                    var var2212: LevelMap = (this._level == null ? null : this._level.map);
                    var spotK19: Int = 8;                var var2221: Int = this.cx + this.dir + this.cy * var2212.wid;
                    if (var2221 >= var2212.fastSpots.length) {
                        var2224 = false;
                    } else {
                        var var2227: SpotFlags = var2212.fastSpots[var2221];
                        if (var2227 != null && (spotK19 > 31 ? var2227.high : var2227.low) & 1 << spotK19 != 0) { var2224 = true; } else { var2224 = false; }
                    }
                } else {
                    var2224 = false;
                }
                if (var2224) {
                    this.stopClimbing();
                    this.dy = 0.0;
                    super.bump(0.05 * this.dir, -0.15, null);
                    var cd5: tool.Cooldown = this.cd;
                    cd5._setF(-1495269376, 0.1 * this.cd.baseFps, false);
                }
            }
            var var2313: Bool;
            if (this.attachedToHero) {
                var gameHero3: en.Hero = this._level.game.hero;
                var var2277: Float;
                if (gameHero3 == null) {
                    var2277 = 99999.0;
                } else {
                    var var2279: Float;
                    if (gameHero3 == null) {
                        var2279 = 99999.0;
                    } else {
                        var rpHalf = 0.020833333333333332;
                        var var2289: Float = this.cx + this.xr - (gameHero3.cx + gameHero3.xr);
                        var var2304: Float = this.cy + this.yr - rpHalf * this.hei - (gameHero3.cy + gameHero3.yr - rpHalf * gameHero3.hei);
                        var2279 = var2289 * var2289 + var2304 * var2304;
                    }
                    var2277 = Math.sqrt(var2279);
                }
                var2313 = var2277 >= (cast 18) * 0.8;
            } else {
                var2313 = false;
            }
            if (var2313) {
                var gameHero4: en.Hero = this._level.game.hero;
                var a1=gameHero4==null?0.:Math.atan2((gameHero4.cy + gameHero4.yr) * 24.0 - gameHero4.hei * 0.5 - ((this.cy + this.yr) * 24.0 - this.hei * 0.5), (gameHero4.cx + gameHero4.xr) * 24.0 - (this.cx + this.xr) * 24.0);
                var gameHero5: en.Hero = this._level.game.hero;
                var var2355: Float;
                if (gameHero5 == null) {
                    var2355 = 99999.0;
                } else {
                    var var2357: Float;
                    if (gameHero5 == null) {
                        var2357 = 99999.0;
                    } else {
                        var rpHalf2 = 0.020833333333333332;
                        var var2367: Float = this.cx + this.xr - (gameHero5.cx + gameHero5.xr);
                        var var2382: Float = this.cy + this.yr - rpHalf2 * this.hei - (gameHero5.cy + gameHero5.yr - rpHalf2 * gameHero5.hei);
                        var2357 = var2367 * var2367 + var2382 * var2382;
                    }
                    var2355 = Math.sqrt(var2357);
                }
                var t: Float = (var2355 - (cast 18) * 0.8) / ((cast 22) - (cast 18) * 0.8);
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
        var var2463: Bool;
        if (this.cd.fastCheck.exists(1166016512)) {
            var var2435: Float = (this.cx + this.xr) * 24.0;
            var var2445: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
            var headX: Float = this._level.game.hero.get_headX();
            var headY: Float = this._level.game.hero.get_headY();
            var2463 = Math.sqrt((var2435 - headX) * (var2435 - headX) + (var2445 - headY) * (var2445 - headY)) <= 36.0;
        } else {
            var2463 = false;
        }
        if (var2463 && !this.cd.fastCheck.exists(1172307968)) {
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
        var var2538: Bool;
        if (this.item != null) {
            var item2: Entity = this.item;
            var2538 = item2.life > 0 && !item2.destroyed;
        } else {
            var2538 = false;
        }
        if (var2538) {
            this.relocate(this.item);
        }
        var var2546: Bool;
        if (this.item != null) {
            var item3: Entity = this.item;
            var2546 = !(item3.life > 0 && !item3.destroyed);
        } else {
            var2546 = false;
        }
        if (var2546) {
            this.item = null;
            this.comeBack();
        }
        var var128: Int;
        if (this.attachedToHero && this.victim == null && this.grabbed == null && !this.cd._hasSetF(-1493172224, 0.03 * this.cd.baseFps, false) && !this.cd.fastCheck.exists(1166016512)) {
            var dh: tool.DecisionHelper<en.Mob> = new tool.DecisionHelper((cast pr.Level.inlineL41(this._level.entitiesByClass, 32068) : Array<en.Mob>));
            for (var2598 in 0...dh.elementsCount) {
                var var3279: Bool;
                if (!dh.all[var2598].out) {
                    var var2606: tool.DecisionHelper.DecisionElement<en.Mob> = dh.all[var2598];
                    var item4: en.Mob = var2606.item;
                    var item5: en.Mob = item4;
                    var var2649: Bool;
                    if (item5.life > 0 && !item5.destroyed && item5.canBeHitBy(this)) {
                        var var2616: Float;
                        if (item5 == null) {
                            var2616 = 99999.0;
                        } else {
                            var var2618: Float;
                            if (item5 == null) {
                                var2618 = 99999.0;
                            } else {
                                var hh=0.020833333333333332;var offX=(self.cx+self.xr)-(item5.cx+item5.xr);var offY=(self.cy+self.yr-hh*self.hei)-(item5.cy+item5.yr-hh*item5.hei);var2618=offX*offX+offY*offY;
                            }
                            var2616 = Math.sqrt(var2618);
                        }
                        var2649 = var2616 > 4.0;
                    } else {
                        var2649 = true;
                    }
                    if (!var2649 && self.isOpponent(item5) && item5.canBeGrabbedByHomunculus()) {
                        var checkPlatforms=false;var spot:Dynamic=null;var host:Entity=self;
                        var var2677:Bool;if(Std.is(item5,en.inter.Door)||Std.is(item5,en.active.EtheralDoorSocle)){var map=(self._level==null?null:self._level.map);var2677=map.hasColl(item5.cx,item5.cy);}else var2677=false;
                        var var2691: Bool;
                        if (var2677) {
                            var2691 = self.sightCheckCase(item5.cx-1,item5.cy,(null:Null<Int>))||self.sightCheckCase(item5.cx+1,item5.cy,(null:Null<Int>));
                        } else {
                            var cx17: Int = self.cx;
                            var cx18: Float = cx17;
                            var xr4: Float = self.xr;
                            var var2700: Int = Std.int((cx18 + xr4) * 24.0 / 24.0);
                            var cy11: Int = self.cy;
                            var cy12: Float = cy11;
                            var yr9: Float = self.yr;
                            var var2706: Float = (cy12 + yr9) * 24.0;
                            var hei4: Float = self.hei;
                            var var2713: Int = Std.int((var2706 - hei4 * 0.5) / 24.0);
                            var cx19: Int = item5.cx;
                            var cx20: Float = cx19;
                            var xr5: Float = item5.xr;
                            var var2722: Int = Std.int((cx20 + xr5) * 24.0 / 24.0);
                            var cy13: Int = item5.cy;
                            var cy14: Float = cy13;
                            var yr10: Float = item5.yr;
                            var var2728: Float = (cy14 + yr10) * 24.0;
                            var hei5: Float = item5.hei;
                            var var2735: Int = Std.int((var2728 - hei5 * 0.5) / 24.0);
                            if(spot!=null){
                                var var2736: Int = var2700;
                                var var2737: Int = var2713;
                                var var2738: Int = var2722;
                                var var2739: Int = var2735;
                                var cellMap=host._level==null?null:host._level.map;var extraMap:LevelMap;            var var2832 = (var2700 >= 0 && var2700 < cellMap.wid && var2713 >= 0 && var2713 < cellMap.hei) && (!(cellMap.hasColl(var2700, var2713) && cellMap.collisions[var2700 + var2713 * cellMap.wid] & 4 == 0)) || (checkPlatforms && ({ extraMap = (host._level == null ? null : host._level.map); var2700 >= 0 && var2700 < extraMap.wid && var2713 >= 0 && var2713 < extraMap.hei && (extraMap.collisions[var2700 + var2713 * extraMap.wid] & 8 != 0 && (!(extraMap.hasColl(var2700, var2713 + 1)) || ({ var probeY: Int = var2713 - 1; var2700 >= 0 && var2700 < extraMap.wid && probeY >= 0 && probeY < extraMap.hei && extraMap.collisions[var2700 + probeY * extraMap.wid] & 512 != 0; }))); }));
                                var var2842: Bool;
                                if (!var2832) {
                                    var var2834: LevelMap = (host._level == null ? null : host._level.map);
                                    var var2836: Int = cast(spot, Int);
                                    var wid12: Int = var2834.wid;
                                    var var2839: Int = var2700 + var2713 * wid12;
                                    if (var2839 >= var2834.fastSpots.length) {
                                        var2842 = false;
                                    } else {
                                        var var2845: SpotFlags = var2834.fastSpots[var2839];
                                        if (var2845 != null && (var2836 > 31 ? var2845.high : var2845.low) & 1 << var2836 != 0) { var2842 = true; } else { var2842 = false; }
                                    }
                                } else {
                                    var2842 = true;
                                }
                                var var2969: Bool;
                                if (var2842) {
                                    var cellMap=host._level==null?null:host._level.map;var extraMap:LevelMap;            var var2946 = (var2722 >= 0 && var2722 < cellMap.wid && var2735 >= 0 && var2735 < cellMap.hei) && (!(cellMap.hasColl(var2722, var2735) && cellMap.collisions[var2722 + var2735 * cellMap.wid] & 4 == 0)) || (checkPlatforms && ({ extraMap = (host._level == null ? null : host._level.map); var2722 >= 0 && var2722 < extraMap.wid && var2735 >= 0 && var2735 < extraMap.hei && (extraMap.collisions[var2722 + var2735 * extraMap.wid] & 8 != 0 && (!(extraMap.hasColl(var2722, var2735 + 1)) || ({ var probeY: Int = var2735 - 1; var2722 >= 0 && var2722 < extraMap.wid && probeY >= 0 && probeY < extraMap.hei && extraMap.collisions[var2722 + probeY * extraMap.wid] & 512 != 0; }))); }));
                                    var var2956: Bool;
                                    if (!var2946) {
                                        var var2948: LevelMap = (host._level == null ? null : host._level.map);
                                        var var2950: Int = cast(spot, Int);
                                        var wid15: Int = var2948.wid;
                                        var var2953: Int = var2722 + var2735 * wid15;
                                        if (var2953 >= var2948.fastSpots.length) {
                                            var2956 = false;
                                        } else {
                                            var var2959: SpotFlags = var2948.fastSpots[var2953];
                                            if (var2959 != null && (var2950 > 31 ? var2959.high : var2959.low) & 1 << var2950 != 0) { var2956 = true; } else { var2956 = false; }
                                        }
                                    } else {
                                        var2956 = true;
                                    }
                                    var2969 = !var2956;
                                } else {
                                    var2969 = true;
                                }
                                if (var2969) {
                                    var2691 = false;
                                } else {
                                    var var2972: Int = var2735 - var2713;
                                    var var2973: Int = var2722 - var2700;
                                    var var2975: Int = (var2972 < 0 ? -var2972 : var2972);
                                    var var2977: Int = (var2973 < 0 ? -var2973 : var2973);
                                    var var2978: Bool = var2975 > var2977;
                                    if(var2978){
                                        var2736 = var2713;
                                        var2737 = var2700;
                                        var2738 = var2735;
                                        var2739 = var2722;
                                    }
                                    if (var2738 < var2736) {
                                        var var2979: Int = var2736;
                                        var2736 = var2738;
                                        var2738 = var2979;
                                        var var2980: Int = var2737;
                                        var2737 = var2739;
                                        var2739 = var2980;
                                    }
                                    var var2981: Int = var2738 - var2736;
                                    var var2982: Int = var2739 - var2737;
                                    var var2985T: Int = (var2982 < 0 ? -var2982 : var2982);
                                    var var2985: Int = Math.floor(var2985T);
                                    var var2989: Int = Math.floor(var2981 / 2.0);
                                    var var125: Int = var2737;
                                    var var126: Int = (var2737 < var2739 ? 1 : -1);
                                    var var2990: Bool = true;
                                    if (var2978) {
                                        var var128=var2738+1;
                                        for (var2991 in var2736...var128) {
                                            var cellMap=host._level==null?null:host._level.map;var extraMap:LevelMap;            var var3079 = (var125 >= 0 && var125 < cellMap.wid && var2991 >= 0 && var2991 < cellMap.hei) && (!(cellMap.hasColl(var125, var2991) && cellMap.collisions[var125 + var2991 * cellMap.wid] & 4 == 0)) || (checkPlatforms && ({ extraMap = (host._level == null ? null : host._level.map); var125 >= 0 && var125 < extraMap.wid && var2991 >= 0 && var2991 < extraMap.hei && (extraMap.collisions[var125 + var2991 * extraMap.wid] & 8 != 0 && (!(extraMap.hasColl(var125, var2991 + 1)) || ({ var probeY: Int = var2991 - 1; var125 >= 0 && var125 < extraMap.wid && probeY >= 0 && probeY < extraMap.hei && extraMap.collisions[var125 + probeY * extraMap.wid] & 512 != 0; }))); }));
                                            var var3089: Bool;
                                            if (!var3079) {
                                                var var3081: LevelMap = (host._level == null ? null : host._level.map);
                                                var var3083: Int = cast(spot, Int);
                                                var wid17: Int = var3081.wid;
                                                var var3086: Int = var125 + var2991 * wid17;
                                                if (var3086 >= var3081.fastSpots.length) {
                                                    var3089 = false;
                                                } else {
                                                    var var3092: SpotFlags = var3081.fastSpots[var3086];
                                                    if (var3092 != null && (var3083 > 31 ? var3092.high : var3092.low) & 1 << var3083 != 0) { var3089 = true; } else { var3089 = false; }
                                                }
                                            } else {
                                                var3089 = true;
                                            }
                                            if (!var3089) {
                                                var2990 = false;
                                                break;
                                            }
                                            var var3102: Int = var2989 - var2985;
                                            var2989 = var3102;
                                            if (var3102 < 0) {
                                                var125 += var126;
                                                var2989 += var2981;
                                            }
                                        }
                                    } else {
                                        for (var3109 in var2736...(var2738 + 1)) {
                                            var cellMap=host._level==null?null:host._level.map;var extraMap:LevelMap;            var var3202 = (var3109 >= 0 && var3109 < cellMap.wid && var125 >= 0 && var125 < cellMap.hei) && (!(cellMap.hasColl(var3109, var125) && cellMap.collisions[var3109 + var125 * cellMap.wid] & 4 == 0)) || (checkPlatforms && ({ extraMap = (host._level == null ? null : host._level.map); var3109 >= 0 && var3109 < extraMap.wid && var125 >= 0 && var125 < extraMap.hei && (extraMap.collisions[var3109 + var125 * extraMap.wid] & 8 != 0 && (!(extraMap.hasColl(var3109, var125 + 1)) || ({ var probeY: Int = var125 - 1; var3109 >= 0 && var3109 < extraMap.wid && probeY >= 0 && probeY < extraMap.hei && extraMap.collisions[var3109 + probeY * extraMap.wid] & 512 != 0; }))); }));
                                            var var3212: Bool;
                                            if (!var3202) {
                                                var var3204: LevelMap = (host._level == null ? null : host._level.map);
                                                var var3206: Int = cast(spot, Int);
                                                var wid20: Int = var3204.wid;
                                                var var3209: Int = var3109 + var125 * wid20;
                                                if (var3209 >= var3204.fastSpots.length) {
                                                    var3212 = false;
                                                } else {
                                                    var var3215: SpotFlags = var3204.fastSpots[var3209];
                                                    if (var3215 != null && (var3206 > 31 ? var3215.high : var3215.low) & 1 << var3206 != 0) { var3212 = true; } else { var3212 = false; }
                                                }
                                            } else {
                                                var3212 = true;
                                            }
                                            if (!var3212) {
                                                var2990 = false;
                                                break;
                                            }
                                            var var3225: Int = var2989 - var2985;
                                            var2989 = var3225;
                                            if (var3225 < 0) {
                                                var125 += var126;
                                                var2989 += var2981;
                                            }
                                        }
                                    }
                                    var2691 = var2990;
                                }
                            } else {
                                var var3229: Int = var2700;
                                var var3230: Int = var2713;
                                var var3231: Int = var2722;
                                var var3232: Int = var2735;
                                var var135=checkPlatforms?host.isPositionEmptyWithoutOneWay:host.isPositionEmpty;
                                if (!(var135(var2700, var2713) && var135(var2722, var2735))) {var2691=false;}else{
                                    var var3236: Int = var2735 - var2713;
                                    var var3237: Int = var2722 - var2700;
                                    var var3239: Int = (var3236 < 0 ? -var3236 : var3236);
                                    var var3241: Int = (var3237 < 0 ? -var3237 : var3237);
                                    var var3242: Bool = var3239 > var3241;
                                    if(var3242){
                                        var3229 = var2713;
                                        var3230 = var2700;
                                        var3231 = var2735;
                                        var3232 = var2722;
                                    }
                                    if (var3231 < var3229) {
                                        var var3243: Int = var3229;
                                        var3229 = var3231;
                                        var3231 = var3243;
                                        var var3244: Int = var3230;
                                        var3230 = var3232;
                                        var3232 = var3244;
                                    }
                                    var var3245: Int = var3231 - var3229;
                                    var var3246: Int = var3232 - var3230;
                                    var var3250T: Int = (var3246 < 0 ? -var3246 : var3246);
                                    var var3250: Int = Math.floor(var3250T);
                                    var var3254: Int = Math.floor(var3245 / 2.0);
                                    var var3255: Int = var3230;
                                    var var3256: Int = (var3230 < var3232 ? 1 : -1);
                                    var var3257: Bool = true;
                                    if (var3242) {
                                        for (var3261 in var3229...(var3231 + 1)) {
                                            if (!((var135(var3255, var3261)) : Bool)) {
                                                var3257 = false;
                                                break;
                                            }
                                            var var3264: Int = var3254 - var3250;
                                            var3254 = var3264;
                                            if (var3264 < 0) {
                                                var3255 += var3256;
                                                var3254 += var3245;
                                            }
                                        }
                                    } else {
                                        for (var3271 in var3229...(var3231 + 1)) {
                                            if (!((var135(var3271, var3255)) : Bool)) {
                                                var3257 = false;
                                                break;
                                            }
                                            var var3274: Int = var3254 - var3250;
                                            var3254 = var3274;
                                            if (var3274 < 0) {
                                                var3255 += var3256;
                                                var3254 += var3245;
                                            }
                                        }
                                    }
                                    var2691 = var3257;
                                }
                            }
                        }
                        var3279 = !var2691;
                    } else {
                        var3279 = true;
                    }
                } else {
                    var3279 = false;
                }
                if (var3279) {
                    dh.all[var2598].out = true;
                }
            }
            for (var3290 in 0...dh.elementsCount) {
                var var3353: Bool;
                if (!dh.all[var3290].out) {
                    var var3299: tool.DecisionHelper.DecisionElement<en.Mob> = dh.all[var3290];
                    var item6: en.Mob = var3299.item;
                    var item7: en.Mob = item6;
                    var cx21: Int = self.cx;
                    var cx22: Float = cx21;
                    var xr6: Float = self.xr;
                    var var3309: Float = (cx22 + xr6) * 24.0;
                    var cx23: Int = item7.cx;
                    var cx24: Float = cx23;
                    var xr7: Float = item7.xr;
                    var var3316: Float = var3309 - (cx24 + xr7) * 24.0;
                    var3353 = (var3316 < 0.0 ? -var3316 : var3316) > 48.0 || (self.cy + self.yr) * 24.0 - self.hei * 0.5 < item7.get_headY() - 36.0 - self.radius || (self.cy + self.yr) * 24.0 - self.hei * 0.5 > (item7.cy + item7.yr) * 24.0 + 15.0;
                } else {
                    var3353 = false;
                }
                if (var3353) {
                    dh.all[var3290].out = true;
                }
            }
            for (var3362 in 0...dh.elementsCount) {
                if (!dh.all[var3362].out) {
                    var var3371: tool.DecisionHelper.DecisionElement<en.Mob> = dh.all[var3362];
                    var score2: Float = var3371.score;
                    var var136: tool.DecisionHelper.DecisionElement<en.Mob> = dh.all[var3362];
                    var item8: en.Mob = var136.item;
                    var item9: en.Mob = item8;
                    var var3382: Float;
                    if (item9 == null) {
                        var3382 = 99999.0;
                    } else {
                        var var3384: Float;
                        if (item9 == null) {
                            var3384 = 99999.0;
                        } else {
                            var hh=0.020833333333333332;var offX=(self.cx+self.xr)-(item9.cx+item9.xr);var offY=(self.cy+self.yr-hh*self.hei)-(item9.cy+item9.yr-hh*item9.hei);var3384=offX*offX+offY*offY;
                        }
                        var3382 = Math.sqrt(var3384);
                    }
                    var3371.score = score2 + -var3382 * 0.5;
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
            var var670:Bool;
            if (e.life > 0 && !e.destroyed && e._targetable) {
                var arg0Dir: Int = this.dir;
                var var69:Int=e==null?this.dir:((this.cx+this.xr)*24.>(e.cx+e.xr)*24.?-1:1);
                if (arg0Dir == var69) {
                    var checkPlatforms=false;var spot:Dynamic=null;var host:Entity=this;
                    var var2677:Bool;if(Std.is(e,en.inter.Door)||Std.is(e,en.active.EtheralDoorSocle)){var map=(this._level==null?null:this._level.map);var2677=map.hasColl(e.cx,e.cy);}else var2677=false;
                    var var2691: Bool;
                    if (var2677) {
                        var2691 = this.sightCheckCase(e.cx-1,e.cy,(null:Null<Int>))||this.sightCheckCase(e.cx+1,e.cy,(null:Null<Int>));
                    } else {
                        var cx17: Int = this.cx;
                        var cx18: Float = cx17;
                        var xr4: Float = this.xr;
                        var var2700: Int = Std.int((cx18 + xr4) * 24.0 / 24.0);
                        var cy11: Int = this.cy;
                        var cy12: Float = cy11;
                        var yr9: Float = this.yr;
                        var var2706: Float = (cy12 + yr9) * 24.0;
                        var hei4: Float = this.hei;
                        var var2713: Int = Std.int((var2706 - hei4 * 0.5) / 24.0);
                        var cx19: Int = e.cx;
                        var cx20: Float = cx19;
                        var xr5: Float = e.xr;
                        var var2722: Int = Std.int((cx20 + xr5) * 24.0 / 24.0);
                        var cy13: Int = e.cy;
                        var cy14: Float = cy13;
                        var yr10: Float = e.yr;
                        var var2728: Float = (cy14 + yr10) * 24.0;
                        var hei5: Float = e.hei;
                        var var2735: Int = Std.int((var2728 - hei5 * 0.5) / 24.0);
                        if(spot!=null){
                            var var2736: Int = var2700;
                            var var2737: Int = var2713;
                            var var2738: Int = var2722;
                            var var2739: Int = var2735;
                            var cellMap=host._level==null?null:host._level.map;var extraMap:LevelMap;            var var2832 = (var2700 >= 0 && var2700 < cellMap.wid && var2713 >= 0 && var2713 < cellMap.hei) && (!(cellMap.hasColl(var2700, var2713) && cellMap.collisions[var2700 + var2713 * cellMap.wid] & 4 == 0)) || (checkPlatforms && ({ extraMap = (host._level == null ? null : host._level.map); var2700 >= 0 && var2700 < extraMap.wid && var2713 >= 0 && var2713 < extraMap.hei && (extraMap.collisions[var2700 + var2713 * extraMap.wid] & 8 != 0 && (!(extraMap.hasColl(var2700, var2713 + 1)) || ({ var probeY: Int = var2713 - 1; var2700 >= 0 && var2700 < extraMap.wid && probeY >= 0 && probeY < extraMap.hei && extraMap.collisions[var2700 + probeY * extraMap.wid] & 512 != 0; }))); }));
                            var var2842: Bool;
                            if (!var2832) {
                                var var2834: LevelMap = (host._level == null ? null : host._level.map);
                                var var2836: Int = cast(spot, Int);
                                var wid12: Int = var2834.wid;
                                var var2839: Int = var2700 + var2713 * wid12;
                                if (var2839 >= var2834.fastSpots.length) {
                                    var2842 = false;
                                } else {
                                    var var2845: SpotFlags = var2834.fastSpots[var2839];
                                    if (var2845 != null && (var2836 > 31 ? var2845.high : var2845.low) & 1 << var2836 != 0) { var2842 = true; } else { var2842 = false; }
                                }
                            } else {
                                var2842 = true;
                            }
                            var var2969: Bool;
                            if (var2842) {
                                var cellMap=host._level==null?null:host._level.map;var extraMap:LevelMap;            var var2946 = (var2722 >= 0 && var2722 < cellMap.wid && var2735 >= 0 && var2735 < cellMap.hei) && (!(cellMap.hasColl(var2722, var2735) && cellMap.collisions[var2722 + var2735 * cellMap.wid] & 4 == 0)) || (checkPlatforms && ({ extraMap = (host._level == null ? null : host._level.map); var2722 >= 0 && var2722 < extraMap.wid && var2735 >= 0 && var2735 < extraMap.hei && (extraMap.collisions[var2722 + var2735 * extraMap.wid] & 8 != 0 && (!(extraMap.hasColl(var2722, var2735 + 1)) || ({ var probeY: Int = var2735 - 1; var2722 >= 0 && var2722 < extraMap.wid && probeY >= 0 && probeY < extraMap.hei && extraMap.collisions[var2722 + probeY * extraMap.wid] & 512 != 0; }))); }));
                                var var2956: Bool;
                                if (!var2946) {
                                    var var2948: LevelMap = (host._level == null ? null : host._level.map);
                                    var var2950: Int = cast(spot, Int);
                                    var wid15: Int = var2948.wid;
                                    var var2953: Int = var2722 + var2735 * wid15;
                                    if (var2953 >= var2948.fastSpots.length) {
                                        var2956 = false;
                                    } else {
                                        var var2959: SpotFlags = var2948.fastSpots[var2953];
                                        if (var2959 != null && (var2950 > 31 ? var2959.high : var2959.low) & 1 << var2950 != 0) { var2956 = true; } else { var2956 = false; }
                                    }
                                } else {
                                    var2956 = true;
                                }
                                var2969 = !var2956;
                            } else {
                                var2969 = true;
                            }
                            if (var2969) {
                                var2691 = false;
                            } else {
                                var var2972: Int = var2735 - var2713;
                                var var2973: Int = var2722 - var2700;
                                var var2975: Int = (var2972 < 0 ? -var2972 : var2972);
                                var var2977: Int = (var2973 < 0 ? -var2973 : var2973);
                                var var2978: Bool = var2975 > var2977;
                                if(var2978){
                                    var2736 = var2713;
                                    var2737 = var2700;
                                    var2738 = var2735;
                                    var2739 = var2722;
                                }
                                if (var2738 < var2736) {
                                    var var2979: Int = var2736;
                                    var2736 = var2738;
                                    var2738 = var2979;
                                    var var2980: Int = var2737;
                                    var2737 = var2739;
                                    var2739 = var2980;
                                }
                                var var2981: Int = var2738 - var2736;
                                var var2982: Int = var2739 - var2737;
                                var var2985T: Int = (var2982 < 0 ? -var2982 : var2982);
                                var var2985: Int = Math.floor(var2985T);
                                var var2989: Int = Math.floor(var2981 / 2.0);
                                var var125: Int = var2737;
                                var var126: Int = (var2737 < var2739 ? 1 : -1);
                                var var2990: Bool = true;
                                if (var2978) {
                                    var var128=var2738+1;
                                    for (var2991 in var2736...var128) {
                                        var cellMap=host._level==null?null:host._level.map;var extraMap:LevelMap;            var var3079 = (var125 >= 0 && var125 < cellMap.wid && var2991 >= 0 && var2991 < cellMap.hei) && (!(cellMap.hasColl(var125, var2991) && cellMap.collisions[var125 + var2991 * cellMap.wid] & 4 == 0)) || (checkPlatforms && ({ extraMap = (host._level == null ? null : host._level.map); var125 >= 0 && var125 < extraMap.wid && var2991 >= 0 && var2991 < extraMap.hei && (extraMap.collisions[var125 + var2991 * extraMap.wid] & 8 != 0 && (!(extraMap.hasColl(var125, var2991 + 1)) || ({ var probeY: Int = var2991 - 1; var125 >= 0 && var125 < extraMap.wid && probeY >= 0 && probeY < extraMap.hei && extraMap.collisions[var125 + probeY * extraMap.wid] & 512 != 0; }))); }));
                                        var var3089: Bool;
                                        if (!var3079) {
                                            var var3081: LevelMap = (host._level == null ? null : host._level.map);
                                            var var3083: Int = cast(spot, Int);
                                            var wid17: Int = var3081.wid;
                                            var var3086: Int = var125 + var2991 * wid17;
                                            if (var3086 >= var3081.fastSpots.length) {
                                                var3089 = false;
                                            } else {
                                                var var3092: SpotFlags = var3081.fastSpots[var3086];
                                                if (var3092 != null && (var3083 > 31 ? var3092.high : var3092.low) & 1 << var3083 != 0) { var3089 = true; } else { var3089 = false; }
                                            }
                                        } else {
                                            var3089 = true;
                                        }
                                        if (!var3089) {
                                            var2990 = false;
                                            break;
                                        }
                                        var var3102: Int = var2989 - var2985;
                                        var2989 = var3102;
                                        if (var3102 < 0) {
                                            var125 += var126;
                                            var2989 += var2981;
                                        }
                                    }
                                } else {
                                    for (var3109 in var2736...(var2738 + 1)) {
                                        var cellMap=host._level==null?null:host._level.map;var extraMap:LevelMap;            var var3202 = (var3109 >= 0 && var3109 < cellMap.wid && var125 >= 0 && var125 < cellMap.hei) && (!(cellMap.hasColl(var3109, var125) && cellMap.collisions[var3109 + var125 * cellMap.wid] & 4 == 0)) || (checkPlatforms && ({ extraMap = (host._level == null ? null : host._level.map); var3109 >= 0 && var3109 < extraMap.wid && var125 >= 0 && var125 < extraMap.hei && (extraMap.collisions[var3109 + var125 * extraMap.wid] & 8 != 0 && (!(extraMap.hasColl(var3109, var125 + 1)) || ({ var probeY: Int = var125 - 1; var3109 >= 0 && var3109 < extraMap.wid && probeY >= 0 && probeY < extraMap.hei && extraMap.collisions[var3109 + probeY * extraMap.wid] & 512 != 0; }))); }));
                                        var var3212: Bool;
                                        if (!var3202) {
                                            var var3204: LevelMap = (host._level == null ? null : host._level.map);
                                            var var3206: Int = cast(spot, Int);
                                            var wid20: Int = var3204.wid;
                                            var var3209: Int = var3109 + var125 * wid20;
                                            if (var3209 >= var3204.fastSpots.length) {
                                                var3212 = false;
                                            } else {
                                                var var3215: SpotFlags = var3204.fastSpots[var3209];
                                                if (var3215 != null && (var3206 > 31 ? var3215.high : var3215.low) & 1 << var3206 != 0) { var3212 = true; } else { var3212 = false; }
                                            }
                                        } else {
                                            var3212 = true;
                                        }
                                        if (!var3212) {
                                            var2990 = false;
                                            break;
                                        }
                                        var var3225: Int = var2989 - var2985;
                                        var2989 = var3225;
                                        if (var3225 < 0) {
                                            var125 += var126;
                                            var2989 += var2981;
                                        }
                                    }
                                }
                                var2691 = var2990;
                            }
                        } else {
                            var var3229: Int = var2700;
                            var var3230: Int = var2713;
                            var var3231: Int = var2722;
                            var var3232: Int = var2735;
                            var var135=checkPlatforms?host.isPositionEmptyWithoutOneWay:host.isPositionEmpty;
                            if (!(var135(var2700, var2713) && var135(var2722, var2735))) {var2691=false;}else{
                                var var3236: Int = var2735 - var2713;
                                var var3237: Int = var2722 - var2700;
                                var var3239: Int = (var3236 < 0 ? -var3236 : var3236);
                                var var3241: Int = (var3237 < 0 ? -var3237 : var3237);
                                var var3242: Bool = var3239 > var3241;
                                if(var3242){
                                    var3229 = var2713;
                                    var3230 = var2700;
                                    var3231 = var2735;
                                    var3232 = var2722;
                                }
                                if (var3231 < var3229) {
                                    var var3243: Int = var3229;
                                    var3229 = var3231;
                                    var3231 = var3243;
                                    var var3244: Int = var3230;
                                    var3230 = var3232;
                                    var3232 = var3244;
                                }
                                var var3245: Int = var3231 - var3229;
                                var var3246: Int = var3232 - var3230;
                                var var3250T: Int = (var3246 < 0 ? -var3246 : var3246);
                                var var3250: Int = Math.floor(var3250T);
                                var var3254: Int = Math.floor(var3245 / 2.0);
                                var var3255: Int = var3230;
                                var var3256: Int = (var3230 < var3232 ? 1 : -1);
                                var var3257: Bool = true;
                                if (var3242) {
                                    for (var3261 in var3229...(var3231 + 1)) {
                                        if (!((var135(var3255, var3261)) : Bool)) {
                                            var3257 = false;
                                            break;
                                        }
                                        var var3264: Int = var3254 - var3250;
                                        var3254 = var3264;
                                        if (var3264 < 0) {
                                            var3255 += var3256;
                                            var3254 += var3245;
                                        }
                                    }
                                } else {
                                    for (var3271 in var3229...(var3231 + 1)) {
                                        if (!((var135(var3271, var3255)) : Bool)) {
                                            var3257 = false;
                                            break;
                                        }
                                        var var3274: Int = var3254 - var3250;
                                        var3254 = var3274;
                                        if (var3274 < 0) {
                                            var3255 += var3256;
                                            var3254 += var3245;
                                        }
                                    }
                                }
                                var2691 = var3257;
                            }
                        }
                    }var var107=var2691;
                    var670 = !var107;
                } else {
                    var670 = true;
                }
            } else {
                var670 = true;
            }
            if (var670) {
                return false;
            }
            var var685: Float = (this.cx + this.xr) * 24.0 - (e.cx + e.xr) * 24.0;
            if ((var685 < 0.0 ? -var685 : var685) > 48.0 || (this.cy + this.yr) * 24.0 - this.hei * 0.5 < e.get_headY() - 36.0 - this.radius || (this.cy + this.yr) * 24.0 - this.hei * 0.5 > (this.cy + this.yr) * 24.0 + 15.0) {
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
            var grabbed2: Entity = this.grabbed;
            if (grabbed2.life > 0 && !grabbed2.destroyed) {
                this.grabbed.setAffectS(38, 0.2);
                this.relocate(this.grabbed);
            } else {
                this.comeBack();
            }
        }
        if ((this.victim != null || this.grabbed != null) && !this.cd.fastCheck.exists(1166016512) && !this.cd.fastCheck.exists(1916796928)) {
            this.comeBack();
        }
        var var3655: Bool;
        if (this.attachedToHero && !this.cd.fastCheck.exists(1166016512)) {
            var gameHero6: en.Hero = this._level.game.hero;
            var var3621: Float;
            if (gameHero6 == null) {
                var3621 = 99999.0;
            } else {
                var var3623: Float;
                if (gameHero6 == null) {
                    var3623 = 99999.0;
                } else {
                    var rpHalf3 = 0.020833333333333332;
                    var var3633: Float = this.cx + this.xr - (gameHero6.cx + gameHero6.xr);
                    var var3648: Float = this.cy + this.yr - rpHalf3 * this.hei - (gameHero6.cy + gameHero6.yr - rpHalf3 * gameHero6.hei);
                    var3623 = var3633 * var3633 + var3648 * var3648;
                }
                var3621 = Math.sqrt(var3623);
            }
            var3655 = var3621 >= (cast 22);
        } else {
            var3655 = false;
        }
        if (var3655) {
            this.comeBack();
        }
        if (this.victim != null) {
            var victim2: en.Mob = this.victim;
            if(victim2.life<=0||victim2.destroyed||!this.victim.canBeGrabbedByHomunculus())this.comeBack();else{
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

    public override function getCLID(): Int {
        return en.Homunculus.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        var var3: Int = (this.forCinematic ? 1 : 0);
        var out2: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
            (@:privateAccess out2.__expand(0));
        }
        var b2: hl.Bytes = (@:privateAccess out2.b);
        var pos2: Int = (@:privateAccess out2.pos);
        @:privateAccess out2.pos = pos2 + 1;
        b2[pos2] = var3;
        var var23: Int = (this.attachedToHero ? 1 : 0);
        var out3: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out3.pos) == (@:privateAccess out3.size)) {
            (@:privateAccess out3.__expand(0));
        }
        var b3: hl.Bytes = (@:privateAccess out3.b);
        var pos3: Int = (@:privateAccess out3.pos);
        @:privateAccess out3.pos = pos3 + 1;
        b3[pos3] = var23;
        var frameWalkSpd2: Float = this.frameWalkSpd;
        var out4: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out4.size) < (@:privateAccess out4.pos) + 4) {
            (@:privateAccess out4.__expand(0));
        }
        if ((@:privateAccess out4.pos) & 3 == 0) {
            (@:privateAccess out4.b).setF32((@:privateAccess out4.pos), frameWalkSpd2);
        } else {
            var bytesAlignBuffer: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer.setF32(0, frameWalkSpd2);
            ((@:privateAccess out4.b)).blit((@:privateAccess out4.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out4.pos += 4;
        var frameClimbSpeed2: Float = this.frameClimbSpeed;
        var out5: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out5.size) < (@:privateAccess out5.pos) + 4) {
            (@:privateAccess out5.__expand(0));
        }
        if ((@:privateAccess out5.pos) & 3 == 0) {
            (@:privateAccess out5.b).setF32((@:privateAccess out5.pos), frameClimbSpeed2);
        } else {
            var bytesAlignBuffer2: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer2.setF32(0, frameClimbSpeed2);
            ((@:privateAccess out5.b)).blit((@:privateAccess out5.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out5.pos += 4;
        var moveCos2: Float = this.moveCos;
        var out6: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out6.size) < (@:privateAccess out6.pos) + 4) {
            (@:privateAccess out6.__expand(0));
        }
        if ((@:privateAccess out6.pos) & 3 == 0) {
            (@:privateAccess out6.b).setF32((@:privateAccess out6.pos), moveCos2);
        } else {
            var bytesAlignBuffer3: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer3.setF32(0, moveCos2);
            ((@:privateAccess out6.b)).blit((@:privateAccess out6.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out6.pos += 4;
        var accelFactor2: Float = this.accelFactor;
        var out7: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out7.size) < (@:privateAccess out7.pos) + 4) {
            (@:privateAccess out7.__expand(0));
        }
        if ((@:privateAccess out7.pos) & 3 == 0) {
            (@:privateAccess out7.b).setF32((@:privateAccess out7.pos), accelFactor2);
        } else {
            var bytesAlignBuffer4: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer4.setF32(0, accelFactor2);
            ((@:privateAccess out7.b)).blit((@:privateAccess out7.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out7.pos += 4;
        var jumpExtra2: Int = this.jumpExtra;
        if (jumpExtra2 >= 0 && jumpExtra2 < 128) {
            var out8: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out8.pos) == (@:privateAccess out8.size)) {
                (@:privateAccess out8.__expand(0));
            }
            var b4: hl.Bytes = (@:privateAccess out8.b);
            var pos4: Int = (@:privateAccess out8.pos);
            @:privateAccess out8.pos = pos4 + 1;
            b4[pos4] = jumpExtra2;
        } else {
            var out9: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out9.pos) == (@:privateAccess out9.size)) {
                (@:privateAccess out9.__expand(0));
            }
            var b5: hl.Bytes = (@:privateAccess out9.b);
            var pos5: Int = (@:privateAccess out9.pos);
            @:privateAccess out9.pos = pos5 + 1;
            b5[pos5] = 128;
            var out10: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out10.size) < (@:privateAccess out10.pos) + 4) {
                (@:privateAccess out10.__expand(0));
            }
            (@:privateAccess out10.b).setI32((@:privateAccess out10.pos), jumpExtra2);
            @:privateAccess out10.pos += 4;
        }
        var var167: Int = (this.wallClimbing ? 1 : 0);
        var out11: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out11.pos) == (@:privateAccess out11.size)) {
            (@:privateAccess out11.__expand(0));
        }
        var b6: hl.Bytes = (@:privateAccess out11.b);
        var pos6: Int = (@:privateAccess out11.pos);
        @:privateAccess out11.pos = pos6 + 1;
        b6[pos6] = var167;
        var rotation2: Float = this.rotation;
        var out12: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out12.size) < (@:privateAccess out12.pos) + 4) {
            (@:privateAccess out12.__expand(0));
        }
        if ((@:privateAccess out12.pos) & 3 == 0) {
            (@:privateAccess out12.b).setF32((@:privateAccess out12.pos), rotation2);
        } else {
            var bytesAlignBuffer5: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer5.setF32(0, rotation2);
            ((@:privateAccess out12.b)).blit((@:privateAccess out12.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out12.pos += 4;
        var color2: Int = this.color;
        if (color2 >= 0 && color2 < 128) {
            var out13: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out13.pos) == (@:privateAccess out13.size)) {
                (@:privateAccess out13.__expand(0));
            }
            var b7: hl.Bytes = (@:privateAccess out13.b);
            var pos7: Int = (@:privateAccess out13.pos);
            @:privateAccess out13.pos = pos7 + 1;
            b7[pos7] = color2;
        } else {
            var out14: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out14.pos) == (@:privateAccess out14.size)) {
                (@:privateAccess out14.__expand(0));
            }
            var b8: hl.Bytes = (@:privateAccess out14.b);
            var pos8: Int = (@:privateAccess out14.pos);
            @:privateAccess out14.pos = pos8 + 1;
            b8[pos8] = 128;
            var out15: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out15.size) < (@:privateAccess out15.pos) + 4) {
                (@:privateAccess out15.__expand(0));
            }
            (@:privateAccess out15.b).setI32((@:privateAccess out15.pos), color2);
            @:privateAccess out15.pos += 4;
        }
        var var235: Int = (this.hasMoveSounds ? 1 : 0);
        var out16: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out16.pos) == (@:privateAccess out16.size)) {
            (@:privateAccess out16.__expand(0));
        }
        var b9: hl.Bytes = (@:privateAccess out16.b);
        var pos9: Int = (@:privateAccess out16.pos);
        @:privateAccess out16.pos = pos9 + 1;
        b9[pos9] = var235;
        __ctx.addKnownRef(this.victim);
        __ctx.addKnownRef(this.grabbed);
        __ctx.addKnownRef(this.item);
        __ctx.addKnownRef(this.ignoredItem);
        __ctx.addKnownRef(this.sourceSkill);
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("forCinematic");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("attachedToHero");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("frameWalkSpd");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("frameClimbSpeed");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("moveCos");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("accelFactor");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("jumpExtra");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("wallClimbing");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("rotation");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("color");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("hasMoveSounds");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("victim");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PSerializable("en.Mob"));
        schema.fieldsNames.push("grabbed");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PSerializable("Entity"));
        schema.fieldsNames.push("item");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PSerializable("Entity"));
        schema.fieldsNames.push("ignoredItem");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PSerializable("Entity"));
        schema.fieldsNames.push("sourceSkill");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PSerializable("tool.mainSkills.Homunculus"));
        schema.isFinal = hxbit.Serializer.isClassFinal(en.Homunculus.__clid);
        return schema;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.frameWalkSpd = 0.0;
        this.frameClimbSpeed = 0.0;
        this.moveCos = 0.0;
        this.accelFactor = 0.0;
        this.jumpExtra = 0;
        this.wallClimbing = false;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        this.forCinematic = __ctx.input.get(__ctx.inPos++) != 0;
        this.attachedToHero = __ctx.input.get(__ctx.inPos++) != 0;
        var float: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.frameWalkSpd = float;
        var float2: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.frameClimbSpeed = float2;
        var float3: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.moveCos = float3;
        var float4: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.accelFactor = float4;
        var var58: Int = __ctx.input.get(__ctx.inPos++);
        if (var58 == 128) {
            var58 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.jumpExtra = var58;
        this.wallClimbing = __ctx.input.get(__ctx.inPos++) != 0;
        var float5: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.rotation = float5;
        var var81: Int = __ctx.input.get(__ctx.inPos++);
        if (var81 == 128) {
            var81 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.color = var81;
        this.hasMoveSounds = __ctx.input.get(__ctx.inPos++) != 0;
        this.victim = (cast __ctx.getRef(en.Mob, en.Mob.__clid) : en.Mob);
        this.grabbed = (cast __ctx.getRef(Entity, Entity.__clid) : Entity);
        this.item = (cast __ctx.getRef(Entity, Entity.__clid) : Entity);
        this.ignoredItem = (cast __ctx.getRef(Entity, Entity.__clid) : Entity);
        this.sourceSkill = (cast __ctx.getRef(tool.mainSkills.Homunculus, tool.mainSkills.Homunculus.__clid) : tool.mainSkills.Homunculus);
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.Homunculus.__eclids;
    }
}
