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
        var h: en.Homunculus;
        if (var40 && (homuncSkill.hero._level.entitiesByClass.get(17969) : Array<Dynamic>).length > 0) {
            h = (homuncSkill.hero._level.entitiesByClass.get(17969) : Array<Dynamic>)[0];
        } else {
            return;
        }
        if (h != null && h.life > 0 && !h.destroyed && h.cx == cx && h.cy == cy && h.attachedToHero) {
            h.comeBack();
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
            var var17: Int;
            if (heroSurvivalTier < heroTacticTier) {
                var17 = heroTacticTier;
            } else {
                var17 = heroSurvivalTier;
            }
            var var18: Int;
            if (var17 < heroBrutalityTier) {
                var18 = heroBrutalityTier;
            } else {
                var18 = var17;
            }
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
        var n: Int = 0;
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
        if (0 < 0 || !assetsGameElements.groups.exists("bodyPart") || (assetsGameElements.groups.get("bodyPart") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "bodyPart";
        }
        var max: Int = (assetsGameElements.groups.get("bodyPart") : LibGroup).frames.length;
        var partsLength: Int = this.parts.length;
        for (i in 0...partsLength) {
            var var28: Null<Int>;
            var28 = i % max;
            var var29: Null<Float>;
            var29 = 0.5;
            var var30: Null<Float>;
            var30 = 0.9;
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
            e1 = new HSprite(Assets.gameElements, "bodyPart", var28, null);
            if (null != null) {
                null.addChild(e1);
            }
            var e1Pivot: SpritePivot;
            e1Pivot = e1.pivot;
            e1Pivot.centerFactorX = cast(var29, Float);
            e1Pivot.centerFactorY = cast(var30, Float);
            e1Pivot.usingFactor = true;
            e1Pivot.isUndefined = false;
            if (null != null) {
                e1.smooth = null;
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
        var partsLength3: Int = this.parts.length;
        for (i in 0...partsLength3) {
            var var138: Null<Int>;
            var138 = i % max;
            var var140: Null<Float>;
            var140 = 0.5;
            var var142: Null<Float>;
            var142 = 0.9;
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
            e11 = new HSprite(Assets.gameElements, "bodyPart", var138, null);
            if (null != null) {
                null.addChild(e11);
            }
            var e11Pivot: SpritePivot;
            e11Pivot = e11.pivot;
            e11Pivot.centerFactorX = cast(var140, Float);
            e11Pivot.centerFactorY = cast(var142, Float);
            e11Pivot.usingFactor = true;
            e11Pivot.isUndefined = false;
            if (null != null) {
                e11.smooth = null;
            }
            var var163: Int;
            if (i % 3 == 0) {
                var163 = 5189122;
            } else {
                var163 = this.color;
            }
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
        if (var207 == null) {
            var207 = 0.0;
        }
        if (var205 == null) {
            var205 = 0.0;
        }
        if (var203 == null) {
            var203 = 0;
        }
        var hSprite: HSprite = new HSprite(Assets.fx, "fxSmallStar", var203, null);
        if (null != null) {
            null.addChild(hSprite);
        }
        var pivot2: SpritePivot = hSprite.pivot;
        pivot2.centerFactorX = cast(var205, Float);
        pivot2.centerFactorY = cast(var207, Float);
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        if (null != null) {
            hSprite.smooth = null;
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
            for (i in 0...n) {
                e = new tool.HomunculusLigament(this.ligamentSb, 8 + i, 0.8 + Math.random() * 0.19999999999999996, null);
                e.offX = (2.0 + Math.random() * 7.0) * (Std.random(2) * 2 - 1);
                e.offY = (2.0 + Math.random() * 4.0) * (Std.random(2) * 2 - 1);
                e.curveDist = 70.0 + 30 * i / (4 - 1) + Math.random() * 15.0;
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
        var a: Float;
        if (gameHero == null) {
            a = 0.0;
        } else {
            a = Math.atan2(gameHero.get_headY() - 4.0 - ((this.cy + this.yr) * 24.0 - this.hei * 0.5), gameHero.get_headX() - (this.cx + this.xr) * 24.0);
        }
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
        var var3: LevelMap;
        if (this._level == null) {
            var3 = null;
        } else {
            var3 = this._level.map;
        }
        var var17: Int;
        if (x >= 0 && x < var3.wid && y >= 0 && y < var3.hei) {
            var17 = var3.collisions[x + y * var3.wid];
        } else {
            return false;
        }
        return var17 & 64 != 0;
    }

    public function isUsingJumpInputs(): Bool {
        var var53: Int;
        var var61: Bool;
        var var65: Int;
        var var17: Bool;
        var var77: Int;
        var var19: Bool;
        var var87: Bool;
        var parent3: tool.Controller;
        var var131: Int;
        var var141: Bool;
        var var145: Int;
        var var154: Bool;
        var var158: Int;
        var var21: Bool;
        var var168: Bool;
        var controller2: tool.Controller.ControllerAccess = this.controller;
        if (!controller2.manualLock && !controller2.parent.isLocked && (controller2.parent.exclusiveId == null || controller2.parent.exclusiveId == controller2.id) && !(Sys.time() < controller2.parent.suspendTimer)) {
            var parent2: tool.Controller = controller2.parent;
            if (!parent2.padIsPressed(parent2.get_bindings().padA[0]) && !parent2.padIsPressed(parent2.get_bindings().padB[0]) && !parent2.padIsPressed(parent2.get_bindings().padC[0])) {
                var53 = parent2.get_bindings().primary[0];
                if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var53 >= 0) {
                    var61 = hxd.Key.isPressed(var53);
                } else {
                    var61 = false;
                }
                if (!var61) {
                    var65 = parent2.get_bindings().secondary[0];
                    if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var65 >= 0) {
                        var17 = hxd.Key.isPressed(var65);
                    } else {
                        var17 = false;
                    }
                } else {
                    var17 = true;
                }
                if (!var17) {
                    var77 = parent2.get_bindings().third[0];
                    if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var77 >= 0) {
                        var19 = hxd.Key.isPressed(var77);
                    } else {
                        var19 = false;
                    }
                    var87 = var19;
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
            if (!controller3.manualLock && !controller3.parent.isLocked && (controller3.parent.exclusiveId == null || controller3.parent.exclusiveId == controller3.id) && !(Sys.time() < controller3.parent.suspendTimer)) {
                parent3 = controller3.parent;
                if (!parent3.padIsDown(parent3.get_bindings().padA[0]) && !parent3.padIsDown(parent3.get_bindings().padB[0]) && !parent3.padIsDown(parent3.get_bindings().padC[0])) {
                    var131 = parent3.get_bindings().primary[0];
                    if (parent3.mode & tool.Controller.ENABLE_KEY != 0 && var131 >= 0) {
                        var141 = hxd.Key.isDown(var131);
                    } else {
                        var141 = false;
                    }
                    if (!var141) {
                        var145 = parent3.get_bindings().secondary[0];
                        if (parent3.mode & tool.Controller.ENABLE_KEY != 0 && var145 >= 0) {
                            var154 = hxd.Key.isDown(var145);
                        } else {
                            var154 = false;
                        }
                    } else {
                        var154 = true;
                    }
                    if (!var154) {
                        var158 = parent3.get_bindings().third[0];
                        if (parent3.mode & tool.Controller.ENABLE_KEY != 0 && var158 >= 0) {
                            var21 = hxd.Key.isDown(var158);
                        } else {
                            var21 = false;
                        }
                        var168 = var21;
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
        var controller2: tool.Controller.ControllerAccess = this.controller;
        var var86: Bool;
        if (!controller2.manualLock && !controller2.parent.isLocked && (controller2.parent.exclusiveId == null || controller2.parent.exclusiveId == controller2.id) && !(Sys.time() < controller2.parent.suspendTimer)) {
            var parent2: tool.Controller = controller2.parent;
            if (!parent2.padIsPressed(parent2.get_bindings().padA[0]) && !parent2.padIsPressed(parent2.get_bindings().padB[0]) && !parent2.padIsPressed(parent2.get_bindings().padC[0])) {
                var var52: Int;
                var52 = parent2.get_bindings().primary[0];
                var var60: Bool;
                if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var52 >= 0) {
                    var60 = hxd.Key.isPressed(var52);
                } else {
                    var60 = false;
                }
                var var17: Bool;
                if (!var60) {
                    var var64: Int;
                    var64 = parent2.get_bindings().secondary[0];
                    if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var64 >= 0) {
                        var17 = hxd.Key.isPressed(var64);
                    } else {
                        var17 = false;
                    }
                } else {
                    var17 = true;
                }
                if (!var17) {
                    var var76: Int;
                    var76 = parent2.get_bindings().third[0];
                    var var19: Bool;
                    if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var76 >= 0) {
                        var19 = hxd.Key.isPressed(var76);
                    } else {
                        var19 = false;
                    }
                    var86 = var19;
                } else {
                    var86 = true;
                }
            } else {
                var86 = true;
            }
        } else {
            var86 = false;
        }
        if (!var86) {
            if (Main.ME.options.holdToJump) {
                var controller3: tool.Controller.ControllerAccess;
                controller3 = this.controller;
                var parent3: tool.Controller;
                var var107: Int;
                if (!controller3.manualLock && !controller3.parent.isLocked && (controller3.parent.exclusiveId == null || controller3.parent.exclusiveId == controller3.id) && !(Sys.time() < controller3.parent.suspendTimer)) {
                    parent3 = controller3.parent;
                    var107 = parent3.get_bindings().padA[0];
                } else {
                    return false;
                }
                var padIsDown2: Bool;
                padIsDown2 = parent3.padIsDown(var107);
                if (!padIsDown2 && !parent3.padIsDown(parent3.get_bindings().padB[0]) && !parent3.padIsDown(parent3.get_bindings().padC[0])) {
                    var var131: Int;
                    var131 = parent3.get_bindings().primary[0];
                    var var141: Bool;
                    if (parent3.mode & tool.Controller.ENABLE_KEY != 0 && var131 >= 0) {
                        var141 = hxd.Key.isDown(var131);
                    } else {
                        var141 = false;
                    }
                    var var154: Bool;
                    if (!var141) {
                        var var145: Int;
                        var145 = parent3.get_bindings().secondary[0];
                        if (parent3.mode & tool.Controller.ENABLE_KEY != 0 && var145 >= 0) {
                            var154 = hxd.Key.isDown(var145);
                        } else {
                            var154 = false;
                        }
                    } else {
                        var154 = true;
                    }
                    var var158: Int;
                    if (!var154) {
                        var158 = parent3.get_bindings().third[0];
                    } else {
                        return true;
                    }
                    if (parent3.mode & tool.Controller.ENABLE_KEY != 0 && var158 >= 0) {
                        return hxd.Key.isDown(var158);
                    }
                    return false;
                }
                return true;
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
            var var22: Float;
            var var48: Float;
            var var50: Float;
            var var57: Float;
            if (!this.wallClimbing) {
                var controller5: tool.Controller.ControllerAccess;
                controller5 = this.controller;
                var var170: Int;
                var170 = (Main.ME.options.invertPlayerMovements ? -1 : 1);
                var movementSticks: Array<Int>;
                movementSticks = controller5.getMovementSticks(null);
                var leftDeadZone2: Null<Float>;
                leftDeadZone2 = controller5.leftDeadZone;
                var var183: Float;
                if (!controller5.manualLock && !controller5.parent.isLocked && (controller5.parent.exclusiveId == null || controller5.parent.exclusiveId == controller5.id) && !(Sys.time() < controller5.parent.suspendTimer)) {
                    var parent3: tool.Controller;
                    parent3 = controller5.parent;
                    var var33: Int;
                    var33 = parent3.get_bindings().primary[11];
                    var var191: Bool;
                    if (parent3.mode & tool.Controller.ENABLE_KEY != 0 && var33 >= 0) {
                        var191 = hxd.Key.isDown(var33);
                    } else {
                        var191 = false;
                    }
                    var var38: Bool;
                    if (!var191) {
                        var var195: Int;
                        var195 = parent3.get_bindings().secondary[11];
                        if (parent3.mode & tool.Controller.ENABLE_KEY != 0 && var195 >= 0) {
                            var38 = hxd.Key.isDown(var195);
                        } else {
                            var38 = false;
                        }
                    } else {
                        var38 = true;
                    }
                    var var40: Bool;
                    if (!var38) {
                        var var207: Int;
                        var207 = parent3.get_bindings().third[11];
                        if (parent3.mode & tool.Controller.ENABLE_KEY != 0 && var207 >= 0) {
                            var40 = hxd.Key.isDown(var207);
                        } else {
                            var40 = false;
                        }
                    } else {
                        var40 = true;
                    }
                    if (!(!var40 && !parent3.padIsDown(parent3.get_bindings().padA[11]) && !parent3.padIsDown(parent3.get_bindings().padB[11])) || parent3.padIsDown(parent3.get_bindings().padC[11])) {
                        var22 = -1.0 * var170;
                        var183 = var22;
                    } else {
                        var parent2: tool.Controller;
                        parent2 = controller5.parent;
                        var var244: Int;
                        var244 = parent2.get_bindings().primary[13];
                        var var254: Bool;
                        if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var244 >= 0) {
                            var254 = hxd.Key.isDown(var244);
                        } else {
                            var254 = false;
                        }
                        var var43: Bool;
                        if (!var254) {
                            var var258: Int;
                            var258 = parent2.get_bindings().secondary[13];
                            if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var258 >= 0) {
                                var43 = hxd.Key.isDown(var258);
                            } else {
                                var43 = false;
                            }
                        } else {
                            var43 = true;
                        }
                        var var45: Bool;
                        if (!var43) {
                            var var270: Int;
                            var270 = parent2.get_bindings().third[13];
                            if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var270 >= 0) {
                                var45 = hxd.Key.isDown(var270);
                            } else {
                                var45 = false;
                            }
                        } else {
                            var45 = true;
                        }
                        if (!(!var45 && !parent2.padIsDown(parent2.get_bindings().padA[13]) && !parent2.padIsDown(parent2.get_bindings().padB[13])) || parent2.padIsDown(parent2.get_bindings().padC[13])) {
                            var22 = 1.0 * var170;
                            var183 = var22;
                        } else {
                            if (controller5.parent.gc == null) {
                                var183 = 0.0;
                            } else {
                                var22 = 0.0;
                                for (var308 in movementSticks) {
                                    var parent4: tool.Controller;
                                    parent4 = controller5.parent;
                                    var parentGc: GamePad;
                                    parentGc = controller5.parent.gc;
                                    var var314: Float;
                                    if (leftDeadZone2 == null) {
                                        var48 = -1.0;
                                        var314 = -1.0;
                                    } else {
                                        var48 = cast(leftDeadZone2, Float);
                                        var50 = 0.0;
                                        var314 = (var48 < 0.0 ? 0.0 : (var48 > 1.0 ? 1.0 : var48));
                                    }
                                    if (parentGc.device != null) {
                                        var var316: Int;
                                        var316 = GamePad.MAPPING[var308];
                                        if (var316 > -1 && var316 < parentGc.device.values.length) {
                                            var device2: hxd.Pad;
                                            device2 = parentGc.device;
                                            var48 = parentGc.device.values[var316];
                                        } else {
                                            var48 = 0.0;
                                        }
                                        var var328: Float;
                                        if (var314 < 0.0) {
                                            var328 = parentGc.deadZone;
                                        } else {
                                            var328 = var314;
                                        }
                                        var50 = (-var328 < var48 && var48 < var328 ? 0.0 : var48);
                                    } else {
                                        var50 = 0.0;
                                    }
                                    var48 = var22 + var50;
                                    var22 = var48;
                                }
                                var48 = var170;
                                var183 = var22 * var48;
                            }
                        }
                    }
                } else {
                    var183 = 0.0;
                }
                if (var183 < 0.0) {
                    if (this.dir != -1 && this.dx != 0.0) {
                        this.accelFactor = 0.0;
                    }
                    if (this.onDirChange != null && this.dir != -1) {
                        this.onDirChange(-1);
                    }
                    this.dir = -1;
                    var controller3: tool.Controller.ControllerAccess;
                    controller3 = this.controller;
                    var var341: Int;
                    var341 = (Main.ME.options.invertPlayerMovements ? -1 : 1);
                    var movementSticks2: Array<Int>;
                    movementSticks2 = controller3.getMovementSticks(null);
                    var leftDeadZone3: Null<Float>;
                    leftDeadZone3 = controller3.leftDeadZone;
                    if (!controller3.manualLock && !controller3.parent.isLocked && (controller3.parent.exclusiveId == null || controller3.parent.exclusiveId == controller3.id) && !(Sys.time() < controller3.parent.suspendTimer)) {
                        var parent5: tool.Controller;
                        parent5 = controller3.parent;
                        var var360: Int;
                        var360 = parent5.get_bindings().primary[11];
                        var var370: Bool;
                        if (parent5.mode & tool.Controller.ENABLE_KEY != 0 && var360 >= 0) {
                            var370 = hxd.Key.isDown(var360);
                        } else {
                            var370 = false;
                        }
                        var var384: Bool;
                        if (!var370) {
                            var var374: Int;
                            var374 = parent5.get_bindings().secondary[11];
                            if (parent5.mode & tool.Controller.ENABLE_KEY != 0 && var374 >= 0) {
                                var384 = hxd.Key.isDown(var374);
                            } else {
                                var384 = false;
                            }
                        } else {
                            var384 = true;
                        }
                        var var398: Bool;
                        if (!var384) {
                            var var388: Int;
                            var388 = parent5.get_bindings().third[11];
                            if (parent5.mode & tool.Controller.ENABLE_KEY != 0 && var388 >= 0) {
                                var398 = hxd.Key.isDown(var388);
                            } else {
                                var398 = false;
                            }
                        } else {
                            var398 = true;
                        }
                        if (!(!var398 && !parent5.padIsDown(parent5.get_bindings().padA[11]) && !parent5.padIsDown(parent5.get_bindings().padB[11])) || parent5.padIsDown(parent5.get_bindings().padC[11])) {
                            var22 = -1.0 * var341;
                        } else {
                            var parent6: tool.Controller;
                            parent6 = controller3.parent;
                            var var429: Int;
                            var429 = parent6.get_bindings().primary[13];
                            var var439: Bool;
                            if (parent6.mode & tool.Controller.ENABLE_KEY != 0 && var429 >= 0) {
                                var439 = hxd.Key.isDown(var429);
                            } else {
                                var439 = false;
                            }
                            var var452: Bool;
                            if (!var439) {
                                var var443: Int;
                                var443 = parent6.get_bindings().secondary[13];
                                if (parent6.mode & tool.Controller.ENABLE_KEY != 0 && var443 >= 0) {
                                    var452 = hxd.Key.isDown(var443);
                                } else {
                                    var452 = false;
                                }
                            } else {
                                var452 = true;
                            }
                            var var466: Bool;
                            if (!var452) {
                                var var456: Int;
                                var456 = parent6.get_bindings().third[13];
                                if (parent6.mode & tool.Controller.ENABLE_KEY != 0 && var456 >= 0) {
                                    var466 = hxd.Key.isDown(var456);
                                } else {
                                    var466 = false;
                                }
                            } else {
                                var466 = true;
                            }
                            if (!(!var466 && !parent6.padIsDown(parent6.get_bindings().padA[13]) && !parent6.padIsDown(parent6.get_bindings().padB[13])) || parent6.padIsDown(parent6.get_bindings().padC[13])) {
                                var22 = 1.0 * var341;
                            } else {
                                if (controller3.parent.gc == null) {
                                    var22 = 0.0;
                                } else {
                                    var var496: Float;
                                    var496 = 0.0;
                                    for (var500 in movementSticks2) {
                                        var parent7: tool.Controller;
                                        parent7 = controller3.parent;
                                        var parentGc2: GamePad;
                                        parentGc2 = controller3.parent.gc;
                                        if (leftDeadZone3 == null) {
                                            var48 = -1.0;
                                        } else {
                                            var var507: Float;
                                            var507 = cast(leftDeadZone3, Float);
                                            var50 = (var507 < 0.0 ? 0.0 : (var507 > 1.0 ? 1.0 : var507));
                                            var48 = var50;
                                        }
                                        var var528: Float;
                                        if (parentGc2.device != null) {
                                            var var513: Int;
                                            var513 = GamePad.MAPPING[var500];
                                            var var523: Float;
                                            if (var513 > -1 && var513 < parentGc2.device.values.length) {
                                                var device3: hxd.Pad;
                                                device3 = parentGc2.device;
                                                var523 = parentGc2.device.values[var513];
                                            } else {
                                                var523 = 0.0;
                                            }
                                            if (var48 < 0.0) {
                                                var50 = parentGc2.deadZone;
                                            } else {
                                                var50 = var48;
                                            }
                                            var57 = (-var50 < var523 && var523 < var50 ? 0.0 : var523);
                                            var528 = var57;
                                        } else {
                                            var528 = 0.0;
                                        }
                                        var496 += var528;
                                    }
                                    var22 = var496 * var341;
                                }
                            }
                        }
                    } else {
                        var22 = 0.0;
                    }
                    var48 = (var22 < 0.0 ? -var22 : var22);
                    this.frameWalkSpd = var48;
                }
                var controller6: tool.Controller.ControllerAccess;
                controller6 = this.controller;
                var var538: Int;
                var538 = (Main.ME.options.invertPlayerMovements ? -1 : 1);
                var movementSticks3: Array<Int>;
                movementSticks3 = controller6.getMovementSticks(null);
                var leftDeadZone5: Null<Float>;
                leftDeadZone5 = controller6.leftDeadZone;
                if (!controller6.manualLock && !controller6.parent.isLocked && (controller6.parent.exclusiveId == null || controller6.parent.exclusiveId == controller6.id) && !(Sys.time() < controller6.parent.suspendTimer)) {
                    var parent8: tool.Controller;
                    parent8 = controller6.parent;
                    var var559: Int;
                    var559 = parent8.get_bindings().primary[11];
                    var var569: Bool;
                    if (parent8.mode & tool.Controller.ENABLE_KEY != 0 && var559 >= 0) {
                        var569 = hxd.Key.isDown(var559);
                    } else {
                        var569 = false;
                    }
                    var var583: Bool;
                    if (!var569) {
                        var var573: Int;
                        var573 = parent8.get_bindings().secondary[11];
                        if (parent8.mode & tool.Controller.ENABLE_KEY != 0 && var573 >= 0) {
                            var583 = hxd.Key.isDown(var573);
                        } else {
                            var583 = false;
                        }
                    } else {
                        var583 = true;
                    }
                    var var597: Bool;
                    if (!var583) {
                        var var587: Int;
                        var587 = parent8.get_bindings().third[11];
                        if (parent8.mode & tool.Controller.ENABLE_KEY != 0 && var587 >= 0) {
                            var597 = hxd.Key.isDown(var587);
                        } else {
                            var597 = false;
                        }
                    } else {
                        var597 = true;
                    }
                    if (!(!var597 && !parent8.padIsDown(parent8.get_bindings().padA[11]) && !parent8.padIsDown(parent8.get_bindings().padB[11])) || parent8.padIsDown(parent8.get_bindings().padC[11])) {
                        var22 = -1.0 * var538;
                    } else {
                        var parent9: tool.Controller;
                        parent9 = controller6.parent;
                        var var628: Int;
                        var628 = parent9.get_bindings().primary[13];
                        var var638: Bool;
                        if (parent9.mode & tool.Controller.ENABLE_KEY != 0 && var628 >= 0) {
                            var638 = hxd.Key.isDown(var628);
                        } else {
                            var638 = false;
                        }
                        var var652: Bool;
                        if (!var638) {
                            var var642: Int;
                            var642 = parent9.get_bindings().secondary[13];
                            if (parent9.mode & tool.Controller.ENABLE_KEY != 0 && var642 >= 0) {
                                var652 = hxd.Key.isDown(var642);
                            } else {
                                var652 = false;
                            }
                        } else {
                            var652 = true;
                        }
                        var var666: Bool;
                        if (!var652) {
                            var var656: Int;
                            var656 = parent9.get_bindings().third[13];
                            if (parent9.mode & tool.Controller.ENABLE_KEY != 0 && var656 >= 0) {
                                var666 = hxd.Key.isDown(var656);
                            } else {
                                var666 = false;
                            }
                        } else {
                            var666 = true;
                        }
                        if (!(!var666 && !parent9.padIsDown(parent9.get_bindings().padA[13]) && !parent9.padIsDown(parent9.get_bindings().padB[13])) || parent9.padIsDown(parent9.get_bindings().padC[13])) {
                            var22 = 1.0 * var538;
                        } else {
                            if (controller6.parent.gc == null) {
                                var22 = 0.0;
                            } else {
                                var var696: Float;
                                var696 = 0.0;
                                for (var700 in movementSticks3) {
                                    var parent10: tool.Controller;
                                    parent10 = controller6.parent;
                                    var parentGc3: GamePad;
                                    parentGc3 = controller6.parent.gc;
                                    if (leftDeadZone5 == null) {
                                        var48 = -1.0;
                                    } else {
                                        var var707: Float;
                                        var707 = cast(leftDeadZone5, Float);
                                        var50 = (var707 < 0.0 ? 0.0 : (var707 > 1.0 ? 1.0 : var707));
                                        var48 = var50;
                                    }
                                    var var731: Float;
                                    if (parentGc3.device != null) {
                                        var var714: Int;
                                        var714 = GamePad.MAPPING[var700];
                                        var var725: Float;
                                        if (var714 > -1 && var714 < parentGc3.device.values.length) {
                                            var device4: hxd.Pad;
                                            device4 = parentGc3.device;
                                            var725 = parentGc3.device.values[var714];
                                        } else {
                                            var725 = 0.0;
                                        }
                                        if (var48 < 0.0) {
                                            var50 = parentGc3.deadZone;
                                        } else {
                                            var50 = var48;
                                        }
                                        var57 = (-var50 < var725 && var725 < var50 ? 0.0 : var725);
                                        var731 = var57;
                                    } else {
                                        var731 = 0.0;
                                    }
                                    var696 += var731;
                                }
                                var22 = var696 * var538;
                            }
                        }
                    }
                } else {
                    var22 = 0.0;
                }
                var48 = 0.0;
                if (var22 > 0.0) {
                    if (this.dir != 1 && this.dx != 0.0) {
                        this.accelFactor = 0.0;
                    }
                    if (this.onDirChange != null && this.dir != 1) {
                        this.onDirChange(1);
                    }
                    this.dir = 1;
                    var controller4: tool.Controller.ControllerAccess;
                    controller4 = this.controller;
                    var var747: Int;
                    var747 = (Main.ME.options.invertPlayerMovements ? -1 : 1);
                    var movementSticks4: Array<Int>;
                    movementSticks4 = controller4.getMovementSticks(null);
                    var leftDeadZone4: Null<Float>;
                    leftDeadZone4 = controller4.leftDeadZone;
                    var var762: Float;
                    if (!controller4.manualLock && !controller4.parent.isLocked && (controller4.parent.exclusiveId == null || controller4.parent.exclusiveId == controller4.id) && !(Sys.time() < controller4.parent.suspendTimer)) {
                        var parent11: tool.Controller;
                        parent11 = controller4.parent;
                        var var766: Int;
                        var766 = parent11.get_bindings().primary[11];
                        var var776: Bool;
                        if (parent11.mode & tool.Controller.ENABLE_KEY != 0 && var766 >= 0) {
                            var776 = hxd.Key.isDown(var766);
                        } else {
                            var776 = false;
                        }
                        var var790: Bool;
                        if (!var776) {
                            var var780: Int;
                            var780 = parent11.get_bindings().secondary[11];
                            if (parent11.mode & tool.Controller.ENABLE_KEY != 0 && var780 >= 0) {
                                var790 = hxd.Key.isDown(var780);
                            } else {
                                var790 = false;
                            }
                        } else {
                            var790 = true;
                        }
                        var var804: Bool;
                        if (!var790) {
                            var var794: Int;
                            var794 = parent11.get_bindings().third[11];
                            if (parent11.mode & tool.Controller.ENABLE_KEY != 0 && var794 >= 0) {
                                var804 = hxd.Key.isDown(var794);
                            } else {
                                var804 = false;
                            }
                        } else {
                            var804 = true;
                        }
                        if (!(!var804 && !parent11.padIsDown(parent11.get_bindings().padA[11]) && !parent11.padIsDown(parent11.get_bindings().padB[11])) || parent11.padIsDown(parent11.get_bindings().padC[11])) {
                            var48 = -1.0 * var747;
                            var762 = var48;
                        } else {
                            var parent12: tool.Controller;
                            parent12 = controller4.parent;
                            var var834: Int;
                            var834 = parent12.get_bindings().primary[13];
                            var var844: Bool;
                            if (parent12.mode & tool.Controller.ENABLE_KEY != 0 && var834 >= 0) {
                                var844 = hxd.Key.isDown(var834);
                            } else {
                                var844 = false;
                            }
                            var var857: Bool;
                            if (!var844) {
                                var var848: Int;
                                var848 = parent12.get_bindings().secondary[13];
                                if (parent12.mode & tool.Controller.ENABLE_KEY != 0 && var848 >= 0) {
                                    var857 = hxd.Key.isDown(var848);
                                } else {
                                    var857 = false;
                                }
                            } else {
                                var857 = true;
                            }
                            var var871: Bool;
                            if (!var857) {
                                var var861: Int;
                                var861 = parent12.get_bindings().third[13];
                                if (parent12.mode & tool.Controller.ENABLE_KEY != 0 && var861 >= 0) {
                                    var871 = hxd.Key.isDown(var861);
                                } else {
                                    var871 = false;
                                }
                            } else {
                                var871 = true;
                            }
                            if (!(!var871 && !parent12.padIsDown(parent12.get_bindings().padA[13]) && !parent12.padIsDown(parent12.get_bindings().padB[13])) || parent12.padIsDown(parent12.get_bindings().padC[13])) {
                                var48 = 1.0 * var747;
                                var762 = var48;
                            } else {
                                if (controller4.parent.gc == null) {
                                    var762 = 0.0;
                                } else {
                                    var48 = 0.0;
                                    for (var902 in movementSticks4) {
                                        var parent13: tool.Controller;
                                        parent13 = controller4.parent;
                                        var parentGc4: GamePad;
                                        parentGc4 = controller4.parent.gc;
                                        var var908: Float;
                                        if (leftDeadZone4 == null) {
                                            var50 = -1.0;
                                            var908 = -1.0;
                                        } else {
                                            var50 = cast(leftDeadZone4, Float);
                                            var57 = 0.0;
                                            var908 = (var50 < 0.0 ? 0.0 : (var50 > 1.0 ? 1.0 : var50));
                                        }
                                        if (parentGc4.device != null) {
                                            var var913: Int;
                                            var913 = GamePad.MAPPING[var902];
                                            if (var913 > -1 && var913 < parentGc4.device.values.length) {
                                                var device5: hxd.Pad;
                                                device5 = parentGc4.device;
                                                var50 = parentGc4.device.values[var913];
                                            } else {
                                                var50 = 0.0;
                                            }
                                            var var926: Float;
                                            if (var908 < 0.0) {
                                                var926 = parentGc4.deadZone;
                                            } else {
                                                var926 = var908;
                                            }
                                            var57 = (-var926 < var50 && var50 < var926 ? 0.0 : var50);
                                        } else {
                                            var57 = 0.0;
                                        }
                                        var50 = var48 + var57;
                                        var48 = var50;
                                    }
                                    var50 = var747;
                                    var762 = var48 * var50;
                                }
                            }
                        }
                    } else {
                        var762 = 0.0;
                    }
                    this.frameWalkSpd = (var762 < 0.0 ? -var762 : var762);
                }
            }
            var var1125: Bool;
            if (super.distToGroundCase() <= 0.5) {
                var controller7: tool.Controller.ControllerAccess;
                controller7 = this.controller;
                var var936: Int;
                var936 = (Main.ME.options.invertPlayerMovements ? -1 : 1);
                var movementSticks5: Array<Int>;
                movementSticks5 = controller7.getMovementSticks(true);
                var leftDeadZone6: Null<Float>;
                leftDeadZone6 = controller7.leftDeadZone;
                var var953: Float;
                if (!controller7.manualLock && !controller7.parent.isLocked && (controller7.parent.exclusiveId == null || controller7.parent.exclusiveId == controller7.id) && !(Sys.time() < controller7.parent.suspendTimer)) {
                    var parent14: tool.Controller;
                    parent14 = controller7.parent;
                    var var958: Int;
                    var958 = parent14.get_bindings().primary[12];
                    var var968: Bool;
                    if (parent14.mode & tool.Controller.ENABLE_KEY != 0 && var958 >= 0) {
                        var968 = hxd.Key.isDown(var958);
                    } else {
                        var968 = false;
                    }
                    var var982: Bool;
                    if (!var968) {
                        var var972: Int;
                        var972 = parent14.get_bindings().secondary[12];
                        if (parent14.mode & tool.Controller.ENABLE_KEY != 0 && var972 >= 0) {
                            var982 = hxd.Key.isDown(var972);
                        } else {
                            var982 = false;
                        }
                    } else {
                        var982 = true;
                    }
                    var var996: Bool;
                    if (!var982) {
                        var var986: Int;
                        var986 = parent14.get_bindings().third[12];
                        if (parent14.mode & tool.Controller.ENABLE_KEY != 0 && var986 >= 0) {
                            var996 = hxd.Key.isDown(var986);
                        } else {
                            var996 = false;
                        }
                    } else {
                        var996 = true;
                    }
                    if (!(!var996 && !parent14.padIsDown(parent14.get_bindings().padA[12]) && !parent14.padIsDown(parent14.get_bindings().padB[12])) || parent14.padIsDown(parent14.get_bindings().padC[12])) {
                        var953 = -1.0 * var936;
                    } else {
                        var parent15: tool.Controller;
                        parent15 = controller7.parent;
                        var var1026: Int;
                        var1026 = parent15.get_bindings().primary[10];
                        var var1036: Bool;
                        if (parent15.mode & tool.Controller.ENABLE_KEY != 0 && var1026 >= 0) {
                            var1036 = hxd.Key.isDown(var1026);
                        } else {
                            var1036 = false;
                        }
                        var var1050: Bool;
                        if (!var1036) {
                            var var1040: Int;
                            var1040 = parent15.get_bindings().secondary[10];
                            if (parent15.mode & tool.Controller.ENABLE_KEY != 0 && var1040 >= 0) {
                                var1050 = hxd.Key.isDown(var1040);
                            } else {
                                var1050 = false;
                            }
                        } else {
                            var1050 = true;
                        }
                        var var1064: Bool;
                        if (!var1050) {
                            var var1054: Int;
                            var1054 = parent15.get_bindings().third[10];
                            if (parent15.mode & tool.Controller.ENABLE_KEY != 0 && var1054 >= 0) {
                                var1064 = hxd.Key.isDown(var1054);
                            } else {
                                var1064 = false;
                            }
                        } else {
                            var1064 = true;
                        }
                        if (!(!var1064 && !parent15.padIsDown(parent15.get_bindings().padA[10]) && !parent15.padIsDown(parent15.get_bindings().padB[10])) || parent15.padIsDown(parent15.get_bindings().padC[10])) {
                            var953 = 1.0 * var936;
                        } else {
                            if (controller7.parent.gc == null) {
                                var953 = 0.0;
                            } else {
                                var22 = 0.0;
                                for (var1095 in movementSticks5) {
                                    var parent16: tool.Controller;
                                    parent16 = controller7.parent;
                                    var parentGc5: GamePad;
                                    parentGc5 = controller7.parent.gc;
                                    var var1101: Float;
                                    if (leftDeadZone6 == null) {
                                        var48 = -1.0;
                                        var1101 = -1.0;
                                    } else {
                                        var48 = cast(leftDeadZone6, Float);
                                        var50 = 0.0;
                                        var1101 = (var48 < 0.0 ? 0.0 : (var48 > 1.0 ? 1.0 : var48));
                                    }
                                    if (parentGc5.device != null) {
                                        var var1107: Int;
                                        var1107 = GamePad.MAPPING[var1095];
                                        if (var1107 > -1 && var1107 < parentGc5.device.values.length) {
                                            var device6: hxd.Pad;
                                            device6 = parentGc5.device;
                                            var48 = parentGc5.device.values[var1107];
                                        } else {
                                            var48 = 0.0;
                                        }
                                        var var1121: Float;
                                        if (var1101 < 0.0) {
                                            var1121 = parentGc5.deadZone;
                                        } else {
                                            var1121 = var1101;
                                        }
                                        var50 = (-var1121 < var48 && var48 < var1121 ? 0.0 : var48);
                                    } else {
                                        var50 = 0.0;
                                    }
                                    var48 = var22 + var50;
                                    var22 = var48;
                                }
                                var953 = var22 * var936;
                            }
                        }
                    }
                } else {
                    var953 = 0.0;
                }
                var1125 = var953 < 0.0;
            } else {
                var1125 = false;
            }
            var var1205: Bool;
            if (var1125) {
                var controller8: tool.Controller.ControllerAccess;
                controller8 = this.controller;
                if (!controller8.manualLock && !controller8.parent.isLocked && (controller8.parent.exclusiveId == null || controller8.parent.exclusiveId == controller8.id) && !(Sys.time() < controller8.parent.suspendTimer)) {
                    var parent17: tool.Controller;
                    parent17 = controller8.parent;
                    if (!parent17.padIsPressed(parent17.get_bindings().padA[0]) && !parent17.padIsPressed(parent17.get_bindings().padB[0]) && !parent17.padIsPressed(parent17.get_bindings().padC[0])) {
                        var var1166: Int;
                        var1166 = parent17.get_bindings().primary[0];
                        var var1176: Bool;
                        if (parent17.mode & tool.Controller.ENABLE_KEY != 0 && var1166 >= 0) {
                            var1176 = hxd.Key.isPressed(var1166);
                        } else {
                            var1176 = false;
                        }
                        var var1190: Bool;
                        if (!var1176) {
                            var var1180: Int;
                            var1180 = parent17.get_bindings().secondary[0];
                            if (parent17.mode & tool.Controller.ENABLE_KEY != 0 && var1180 >= 0) {
                                var1190 = hxd.Key.isPressed(var1180);
                            } else {
                                var1190 = false;
                            }
                        } else {
                            var1190 = true;
                        }
                        if (!var1190) {
                            var var1194: Int;
                            var1194 = parent17.get_bindings().third[0];
                            var var1204: Bool;
                            if (parent17.mode & tool.Controller.ENABLE_KEY != 0 && var1194 >= 0) {
                                var1204 = hxd.Key.isPressed(var1194);
                            } else {
                                var1204 = false;
                            }
                            var1205 = var1204;
                        } else {
                            var1205 = true;
                        }
                    } else {
                        var1205 = true;
                    }
                } else {
                    var1205 = false;
                }
            } else {
                var1205 = false;
            }
            var var1232: Bool;
            if (var1205) {
                var var71: LevelMap;
                if (this._level == null) {
                    var71 = null;
                } else {
                    var71 = this._level.map;
                }
                var cx2: Int;
                cx2 = this.cx;
                var var1215: Int;
                var1215 = this.cy + 1;
                var1232 = cx2 < 0 || cx2 >= var71.wid || var1215 < 0 || var1215 >= var71.hei || var71.collisions[cx2 + var1215 * var71.wid] & 1 != 0;
            } else {
                var1232 = false;
            }
            var var1293: Bool;
            if (var1232) {
                var var1234: LevelMap;
                if (this._level == null) {
                    var1234 = null;
                } else {
                    var1234 = this._level.map;
                }
                var cx3: Int;
                cx3 = this.cx;
                var var1239: Int;
                var1239 = this.cy + 1;
                if (cx3 >= 0 && cx3 < var1234.wid && var1239 >= 0 && var1239 < var1234.hei) {
                    if (var1234.collisions[cx3 + var1239 * var1234.wid] & 8 != 0) {
                        if (cx3 < 0 || cx3 >= var1234.wid || var1239 + 1 < 0 || var1239 + 1 >= var1234.hei || var1234.collisions[cx3 + (var1239 + 1) * var1234.wid] & 1 != 0) {
                            var1293 = cx3 >= 0 && cx3 < var1234.wid && var1239 - 1 >= 0 && var1239 - 1 < var1234.hei && var1234.collisions[cx3 + (var1239 - 1) * var1234.wid] & 512 != 0;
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
                if (this._level != null) {
                    var var1296: LevelMap;
                    if (this._level == null) {
                        var1296 = null;
                    } else {
                        var1296 = this._level.map;
                    }
                    if (var1296 != null) {
                        var var1299: LevelMap;
                        if (this._level == null) {
                            var1299 = null;
                        } else {
                            var1299 = this._level.map;
                        }
                        var cx4: Int;
                        cx4 = this.cx;
                        var var1304: Int;
                        var1304 = this.cy + 1;
                        var var1333: LevelMap;
                        var var1335: Int;
                        var var1336: Int;
                        if (cx4 < 0 || cx4 >= var1299.wid || var1304 < 0 || var1304 >= var1299.hei || var1299.collisions[cx4 + var1304 * var1299.wid] & 1 != 0) {
                            var yr2: Float;
                            yr2 = this.yr;
                            var var72: LevelMap;
                            if (this._level == null) {
                                var72 = null;
                            } else {
                                var72 = this._level.map;
                            }
                            var22 = var72.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                            if (yr2 >= var22 && this.dy == 0.0) {
                                var75 = true;
                            } else {
                                if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                                    if (this._level == null) {
                                        var1333 = null;
                                    } else {
                                        var1333 = this._level.map;
                                    }
                                    var1335 = this.cx;
                                    var1336 = this.cy;
                                    var75 = var1335 >= 0 && var1335 < var1333.wid && var1336 >= 0 && var1336 < var1333.hei && var1333.collisions[var1335 + var1336 * var1333.wid] & 512 != 0;
                                } else {
                                    var75 = false;
                                }
                            }
                        } else {
                            if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                                if (this._level == null) {
                                    var1333 = null;
                                } else {
                                    var1333 = this._level.map;
                                }
                                var1335 = this.cx;
                                var1336 = this.cy;
                                var75 = var1335 >= 0 && var1335 < var1333.wid && var1336 >= 0 && var1336 < var1333.hei && var1333.collisions[var1335 + var1336 * var1333.wid] & 512 != 0;
                            } else {
                                var75 = false;
                            }
                        }
                    } else {
                        var75 = false;
                    }
                } else {
                    var75 = false;
                }
                if (var75) {
                    this.dy = -0.1;
                } else {
                    this.dy = 0.2;
                }
                this.ignoreGround = { cx: this.cx, untilY: this.cy + 1 };
                var cd3: tool.Cooldown;
                cd3 = this.cd;
                var48 = Math.ffloor(0.1 * this.cd.baseFps * 1000.0);
                var48 /= 1000.0;
                var get2: tool.Cooldown.CdInst;
                get2 = cd3.fastCheck.get(538968064);
                if (get2 == null || !(var48 < get2.frames) || !false) {
                    if (var48 <= 0.0 && get2 != null) {
                        if (get2 != null) {
                            cd3.cdList.remove(get2);
                            get2.frames = 0.0;
                            cd3.fastCheck.remove(get2.k);
                        }
                    } else {
                        if (get2 != null) {
                            get2.frames = var48;
                        } else {
                            var cdInst: tool.Cooldown.CdInst;
                            cdInst = new tool.Cooldown.CdInst(538968064, var48);
                            cd3.fastCheck.set(538968064, cdInst);
                            cd3.cdList.push(cdInst);
                        }
                    }
                }
                if (Main.ME.options.holdToJump) {
                    this.isHoldJumpLock = true;
                    var cd4: tool.Cooldown;
                    cd4 = this.cd;
                    var48 = Math.ffloor(this.holdNormalJumpLock * this.cd.baseFps * 1000.0);
                    var48 /= 1000.0;
                    var get3: tool.Cooldown.CdInst;
                    get3 = cd4.fastCheck.get(1174405120);
                    if (get3 == null || !(var48 < get3.frames) || !false) {
                        if (var48 <= 0.0 && get3 != null) {
                            if (get3 != null) {
                                cd4.cdList.remove(get3);
                                get3.frames = 0.0;
                                cd4.fastCheck.remove(get3.k);
                            }
                        } else {
                            if (get3 != null) {
                                get3.frames = var48;
                            } else {
                                var cdInst2: tool.Cooldown.CdInst;
                                cdInst2 = new tool.Cooldown.CdInst(1174405120, var48);
                                cd4.fastCheck.set(1174405120, cdInst2);
                                cd4.cdList.push(cdInst2);
                            }
                        }
                    }
                }
            }
            var var1471: Bool;
            if (this._level != null) {
                var var1411: LevelMap;
                if (this._level == null) {
                    var1411 = null;
                } else {
                    var1411 = this._level.map;
                }
                if (var1411 != null) {
                    var var1414: LevelMap;
                    if (this._level == null) {
                        var1414 = null;
                    } else {
                        var1414 = this._level.map;
                    }
                    var cx5: Int;
                    cx5 = this.cx;
                    var var1419: Int;
                    var1419 = this.cy + 1;
                    var var1451: LevelMap;
                    var var1453: Int;
                    var var1454: Int;
                    if (cx5 < 0 || cx5 >= var1414.wid || var1419 < 0 || var1419 >= var1414.hei || var1414.collisions[cx5 + var1419 * var1414.wid] & 1 != 0) {
                        var yr3: Float;
                        yr3 = this.yr;
                        var var1439: LevelMap;
                        if (this._level == null) {
                            var1439 = null;
                        } else {
                            var1439 = this._level.map;
                        }
                        var48 = var1439.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                        if (yr3 >= var48 && this.dy == 0.0) {
                            var1471 = true;
                        } else {
                            if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                                if (this._level == null) {
                                    var1451 = null;
                                } else {
                                    var1451 = this._level.map;
                                }
                                var1453 = this.cx;
                                var1454 = this.cy;
                                var1471 = var1453 >= 0 && var1453 < var1451.wid && var1454 >= 0 && var1454 < var1451.hei && var1451.collisions[var1453 + var1454 * var1451.wid] & 512 != 0;
                            } else {
                                var1471 = false;
                            }
                        }
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            if (this._level == null) {
                                var1451 = null;
                            } else {
                                var1451 = this._level.map;
                            }
                            var1453 = this.cx;
                            var1454 = this.cy;
                            var1471 = var1453 >= 0 && var1453 < var1451.wid && var1454 >= 0 && var1454 < var1451.hei && var1451.collisions[var1453 + var1454 * var1451.wid] & 512 != 0;
                        } else {
                            var1471 = false;
                        }
                    }
                } else {
                    var1471 = false;
                }
            } else {
                var1471 = false;
            }
            if (var1471 || this.wallClimbing) {
                var cd5: tool.Cooldown;
                cd5 = this.cd;
                var50 = this._level.game.hero.get_infos().props.coyoteTime * this.cd.baseFps * 1000.0;
                var50 = Math.ffloor(var50);
                var50 /= 1000.0;
                var get4: tool.Cooldown.CdInst;
                get4 = cd5.fastCheck.get(734003200);
                if (get4 == null || !(var50 < get4.frames) || !false) {
                    if (var50 <= 0.0 && get4 != null) {
                        if (get4 != null) {
                            cd5.cdList.remove(get4);
                            get4.frames = 0.0;
                            cd5.fastCheck.remove(get4.k);
                        }
                    } else {
                        if (get4 != null) {
                            get4.frames = var50;
                        } else {
                            var cdInst3: tool.Cooldown.CdInst;
                            cdInst3 = new tool.Cooldown.CdInst(734003200, var50);
                            cd5.fastCheck.set(734003200, cdInst3);
                            cd5.cdList.push(cdInst3);
                        }
                    }
                }
            }
            var var70: Float;
            var var89: Float;
            var var91: Float;
            if (!this.cd.fastCheck.exists(538968064) && this.ignoreGround == null) {
                var var1571: Bool;
                if (this.isUsingJumpInputs()) {
                    var var83: Bool;
                    if (this._level != null) {
                        var var1507: LevelMap;
                        if (this._level == null) {
                            var1507 = null;
                        } else {
                            var1507 = this._level.map;
                        }
                        if (var1507 != null) {
                            var var1510: LevelMap;
                            if (this._level == null) {
                                var1510 = null;
                            } else {
                                var1510 = this._level.map;
                            }
                            var cx6: Int;
                            cx6 = this.cx;
                            var var1515: Int;
                            var1515 = this.cy + 1;
                            var var1547: LevelMap;
                            var var1549: Int;
                            var var1550: Int;
                            if (cx6 < 0 || cx6 >= var1510.wid || var1515 < 0 || var1515 >= var1510.hei || var1510.collisions[cx6 + var1515 * var1510.wid] & 1 != 0) {
                                var yr4: Float;
                                yr4 = this.yr;
                                var var1535: LevelMap;
                                if (this._level == null) {
                                    var1535 = null;
                                } else {
                                    var1535 = this._level.map;
                                }
                                var50 = var1535.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                                if (yr4 >= var50 && this.dy == 0.0) {
                                    var83 = true;
                                } else {
                                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                                        if (this._level == null) {
                                            var1547 = null;
                                        } else {
                                            var1547 = this._level.map;
                                        }
                                        var1549 = this.cx;
                                        var1550 = this.cy;
                                        var83 = var1549 >= 0 && var1549 < var1547.wid && var1550 >= 0 && var1550 < var1547.hei && var1547.collisions[var1549 + var1550 * var1547.wid] & 512 != 0;
                                    } else {
                                        var83 = false;
                                    }
                                }
                            } else {
                                if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                                    if (this._level == null) {
                                        var1547 = null;
                                    } else {
                                        var1547 = this._level.map;
                                    }
                                    var1549 = this.cx;
                                    var1550 = this.cy;
                                    var83 = var1549 >= 0 && var1549 < var1547.wid && var1550 >= 0 && var1550 < var1547.hei && var1547.collisions[var1549 + var1550 * var1547.wid] & 512 != 0;
                                } else {
                                    var83 = false;
                                }
                            }
                        } else {
                            var83 = false;
                        }
                    } else {
                        var83 = false;
                    }
                    var1571 = var83 || this.cd.fastCheck.exists(734003200);
                } else {
                    var1571 = false;
                }
                if (var1571) {
                    if (this.wallClimbing) {
                        var controller9: tool.Controller.ControllerAccess;
                        controller9 = this.controller;
                        var var1579: Int;
                        var1579 = (Main.ME.options.invertPlayerMovements ? -1 : 1);
                        var movementSticks6: Array<Int>;
                        movementSticks6 = controller9.getMovementSticks(true);
                        var leftDeadZone7: Null<Float>;
                        leftDeadZone7 = controller9.leftDeadZone;
                        var var1596: Float;
                        if (!controller9.manualLock && !controller9.parent.isLocked && (controller9.parent.exclusiveId == null || controller9.parent.exclusiveId == controller9.id) && !(Sys.time() < controller9.parent.suspendTimer)) {
                            var parent18: tool.Controller;
                            parent18 = controller9.parent;
                            var var1601: Int;
                            var1601 = parent18.get_bindings().primary[12];
                            var var1611: Bool;
                            if (parent18.mode & tool.Controller.ENABLE_KEY != 0 && var1601 >= 0) {
                                var1611 = hxd.Key.isDown(var1601);
                            } else {
                                var1611 = false;
                            }
                            var var1625: Bool;
                            if (!var1611) {
                                var var1615: Int;
                                var1615 = parent18.get_bindings().secondary[12];
                                if (parent18.mode & tool.Controller.ENABLE_KEY != 0 && var1615 >= 0) {
                                    var1625 = hxd.Key.isDown(var1615);
                                } else {
                                    var1625 = false;
                                }
                            } else {
                                var1625 = true;
                            }
                            var var85: Bool;
                            if (!var1625) {
                                var var1629: Int;
                                var1629 = parent18.get_bindings().third[12];
                                if (parent18.mode & tool.Controller.ENABLE_KEY != 0 && var1629 >= 0) {
                                    var85 = hxd.Key.isDown(var1629);
                                } else {
                                    var85 = false;
                                }
                            } else {
                                var85 = true;
                            }
                            if (!(!var85 && !parent18.padIsDown(parent18.get_bindings().padA[12]) && !parent18.padIsDown(parent18.get_bindings().padB[12])) || parent18.padIsDown(parent18.get_bindings().padC[12])) {
                                var1596 = -1.0 * var1579;
                            } else {
                                var parent19: tool.Controller;
                                parent19 = controller9.parent;
                                var var1668: Int;
                                var1668 = parent19.get_bindings().primary[10];
                                var var1678: Bool;
                                if (parent19.mode & tool.Controller.ENABLE_KEY != 0 && var1668 >= 0) {
                                    var1678 = hxd.Key.isDown(var1668);
                                } else {
                                    var1678 = false;
                                }
                                var var86: Bool;
                                if (!var1678) {
                                    var var1682: Int;
                                    var1682 = parent19.get_bindings().secondary[10];
                                    if (parent19.mode & tool.Controller.ENABLE_KEY != 0 && var1682 >= 0) {
                                        var86 = hxd.Key.isDown(var1682);
                                    } else {
                                        var86 = false;
                                    }
                                } else {
                                    var86 = true;
                                }
                                var var87: Bool;
                                if (!var86) {
                                    var var1695: Int;
                                    var1695 = parent19.get_bindings().third[10];
                                    if (parent19.mode & tool.Controller.ENABLE_KEY != 0 && var1695 >= 0) {
                                        var87 = hxd.Key.isDown(var1695);
                                    } else {
                                        var87 = false;
                                    }
                                } else {
                                    var87 = true;
                                }
                                if (!(!var87 && !parent19.padIsDown(parent19.get_bindings().padA[10]) && !parent19.padIsDown(parent19.get_bindings().padB[10])) || parent19.padIsDown(parent19.get_bindings().padC[10])) {
                                    var1596 = 1.0 * var1579;
                                } else {
                                    if (controller9.parent.gc == null) {
                                        var1596 = 0.0;
                                    } else {
                                        var57 = 0.0;
                                        for (var1735 in movementSticks6) {
                                            var parent20: tool.Controller;
                                            parent20 = controller9.parent;
                                            var parentGc6: GamePad;
                                            parentGc6 = controller9.parent.gc;
                                            var var1741: Float;
                                            if (leftDeadZone7 == null) {
                                                var70 = -1.0;
                                                var1741 = -1.0;
                                            } else {
                                                var70 = cast(leftDeadZone7, Float);
                                                var89 = 0.0;
                                                var1741 = (var70 < 0.0 ? 0.0 : (var70 > 1.0 ? 1.0 : var70));
                                            }
                                            if (parentGc6.device != null) {
                                                var var1746: Int;
                                                var1746 = GamePad.MAPPING[var1735];
                                                if (var1746 > -1 && var1746 < parentGc6.device.values.length) {
                                                    var device7: hxd.Pad;
                                                    device7 = parentGc6.device;
                                                    var70 = parentGc6.device.values[var1746];
                                                } else {
                                                    var70 = 0.0;
                                                }
                                                var var1760: Float;
                                                if (var1741 < 0.0) {
                                                    var1760 = parentGc6.deadZone;
                                                } else {
                                                    var1760 = var1741;
                                                }
                                                var89 = (-var1760 < var70 && var70 < var1760 ? 0.0 : var70);
                                            } else {
                                                var89 = 0.0;
                                            }
                                            var70 = var57 + var89;
                                            var57 = var70;
                                        }
                                        var1596 = var57 * var1579;
                                    }
                                }
                            }
                        } else {
                            var1596 = 0.0;
                        }
                        if (var1596 < 0.0) {
                            super.bump(0.0, 0.5, null);
                            var viewport2: Viewport;
                            viewport2 = this._level.viewport;
                            var cd2: Cooldown;
                            cd2 = viewport2.cd;
                            cd2._setCd(226492416, 0.4 * viewport2.cd.baseFps, null);
                        } else {
                            super.bump(-this.dir * 0.25, 0.0, null);
                            var var1810: Int;
                            var1810 = (this.dir * -1 >= 0 ? 1 : -1);
                            if (this.onDirChange != null && this.dir != var1810) {
                                this.onDirChange(var1810);
                            }
                            this.dir = var1810;
                        }
                        this.accelFactor = 1.0;
                    }
                    this.stopClimbing();
                    this._level.fx.homunculusJump(this, this.color);
                    var cd6: tool.Cooldown;
                    cd6 = this.cd;
                    cd6._unsetK(734003200);
                    var cd7: tool.Cooldown;
                    cd7 = this.cd;
                    var57 = Math.ffloor(0.06 * this.cd.baseFps * 1000.0);
                    var57 /= 1000.0;
                    var get6: tool.Cooldown.CdInst;
                    get6 = cd7.fastCheck.get(-1499463680);
                    if (get6 == null || !(var57 < get6.frames) || !false) {
                        if (var57 <= 0.0 && get6 != null) {
                            if (get6 != null) {
                                cd7.cdList.remove(get6);
                                get6.frames = 0.0;
                                cd7.fastCheck.remove(get6.k);
                            }
                        } else {
                            if (get6 != null) {
                                get6.frames = var57;
                            } else {
                                var cdInst4: tool.Cooldown.CdInst;
                                cdInst4 = new tool.Cooldown.CdInst(-1499463680, var57);
                                cd7.fastCheck.set(-1499463680, cdInst4);
                                cd7.cdList.push(cdInst4);
                            }
                        }
                    }
                    this.dy = -0.4;
                    this.jumpExtra = Std.int(cast 3);
                    var audioRecv1 = this._level.lAudio;
                    var loader1: hxd.res.Loader = hxd.Res.get_loader();
                    audioRecv1.playEvent((cast loader1.loadCache("sfx/hero/jump.wav", hxd.res.Sound) : hxd.res.Sound), 0.5, null, null);
                    if (Main.ME.options.holdToJump) {
                        this.isHoldJumpLock = true;
                        var cd8: tool.Cooldown;
                        cd8 = this.cd;
                        var57 = Math.ffloor(this.holdNormalJumpLock * this.cd.baseFps * 1000.0);
                        var57 /= 1000.0;
                        var get7: tool.Cooldown.CdInst;
                        get7 = cd8.fastCheck.get(1174405120);
                        if (get7 == null || !(var57 < get7.frames) || !false) {
                            if (var57 <= 0.0 && get7 != null) {
                                if (get7 != null) {
                                    cd8.cdList.remove(get7);
                                    get7.frames = 0.0;
                                    cd8.fastCheck.remove(get7.k);
                                }
                            } else {
                                if (get7 != null) {
                                    get7.frames = var57;
                                } else {
                                    var cdInst5: tool.Cooldown.CdInst;
                                    cdInst5 = new tool.Cooldown.CdInst(1174405120, var57);
                                    cd8.fastCheck.set(1174405120, cdInst5);
                                    cd8.cdList.push(cdInst5);
                                }
                            }
                        }
                    }
                }
                var var1957: Bool;
                if (this.ignoreGround == null && !this.wallClimbing) {
                    var var1955: Bool;
                    if (this._level != null) {
                        var var1895: LevelMap;
                        if (this._level == null) {
                            var1895 = null;
                        } else {
                            var1895 = this._level.map;
                        }
                        if (var1895 != null) {
                            var var1898: LevelMap;
                            if (this._level == null) {
                                var1898 = null;
                            } else {
                                var1898 = this._level.map;
                            }
                            var cx7: Int;
                            cx7 = this.cx;
                            var var1903: Int;
                            var1903 = this.cy + 1;
                            var var1935: LevelMap;
                            var var1937: Int;
                            var var1938: Int;
                            if (cx7 < 0 || cx7 >= var1898.wid || var1903 < 0 || var1903 >= var1898.hei || var1898.collisions[cx7 + var1903 * var1898.wid] & 1 != 0) {
                                var yr5: Float;
                                yr5 = this.yr;
                                var var1923: LevelMap;
                                if (this._level == null) {
                                    var1923 = null;
                                } else {
                                    var1923 = this._level.map;
                                }
                                var57 = var1923.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                                if (yr5 >= var57 && this.dy == 0.0) {
                                    var1955 = true;
                                } else {
                                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                                        if (this._level == null) {
                                            var1935 = null;
                                        } else {
                                            var1935 = this._level.map;
                                        }
                                        var1937 = this.cx;
                                        var1938 = this.cy;
                                        var1955 = var1937 >= 0 && var1937 < var1935.wid && var1938 >= 0 && var1938 < var1935.hei && var1935.collisions[var1937 + var1938 * var1935.wid] & 512 != 0;
                                    } else {
                                        var1955 = false;
                                    }
                                }
                            } else {
                                if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                                    if (this._level == null) {
                                        var1935 = null;
                                    } else {
                                        var1935 = this._level.map;
                                    }
                                    var1937 = this.cx;
                                    var1938 = this.cy;
                                    var1955 = var1937 >= 0 && var1937 < var1935.wid && var1938 >= 0 && var1938 < var1935.hei && var1935.collisions[var1937 + var1938 * var1935.wid] & 512 != 0;
                                } else {
                                    var1955 = false;
                                }
                            }
                        } else {
                            var1955 = false;
                        }
                    } else {
                        var1955 = false;
                    }
                    var1957 = !var1955;
                } else {
                    var1957 = false;
                }
                var var2156: Bool;
                if (var1957 && !this.cd.fastCheck.exists(-1499463680) && this.isUsingAirJumpInputs()) {
                    var controller10: tool.Controller.ControllerAccess;
                    controller10 = this.controller;
                    var var1969: Int;
                    var1969 = (Main.ME.options.invertPlayerMovements ? -1 : 1);
                    var movementSticks7: Array<Int>;
                    movementSticks7 = controller10.getMovementSticks(true);
                    var leftDeadZone8: Null<Float>;
                    leftDeadZone8 = controller10.leftDeadZone;
                    var var1986: Float;
                    if (!controller10.manualLock && !controller10.parent.isLocked && (controller10.parent.exclusiveId == null || controller10.parent.exclusiveId == controller10.id) && !(Sys.time() < controller10.parent.suspendTimer)) {
                        var parent21: tool.Controller;
                        parent21 = controller10.parent;
                        var var1991: Int;
                        var1991 = parent21.get_bindings().primary[12];
                        var var2001: Bool;
                        if (parent21.mode & tool.Controller.ENABLE_KEY != 0 && var1991 >= 0) {
                            var2001 = hxd.Key.isDown(var1991);
                        } else {
                            var2001 = false;
                        }
                        var var2015: Bool;
                        if (!var2001) {
                            var var2005: Int;
                            var2005 = parent21.get_bindings().secondary[12];
                            if (parent21.mode & tool.Controller.ENABLE_KEY != 0 && var2005 >= 0) {
                                var2015 = hxd.Key.isDown(var2005);
                            } else {
                                var2015 = false;
                            }
                        } else {
                            var2015 = true;
                        }
                        var var2029: Bool;
                        if (!var2015) {
                            var var2019: Int;
                            var2019 = parent21.get_bindings().third[12];
                            if (parent21.mode & tool.Controller.ENABLE_KEY != 0 && var2019 >= 0) {
                                var2029 = hxd.Key.isDown(var2019);
                            } else {
                                var2029 = false;
                            }
                        } else {
                            var2029 = true;
                        }
                        if (!(!var2029 && !parent21.padIsDown(parent21.get_bindings().padA[12]) && !parent21.padIsDown(parent21.get_bindings().padB[12])) || parent21.padIsDown(parent21.get_bindings().padC[12])) {
                            var1986 = -1.0 * var1969;
                        } else {
                            var parent22: tool.Controller;
                            parent22 = controller10.parent;
                            var var2059: Int;
                            var2059 = parent22.get_bindings().primary[10];
                            var var2069: Bool;
                            if (parent22.mode & tool.Controller.ENABLE_KEY != 0 && var2059 >= 0) {
                                var2069 = hxd.Key.isDown(var2059);
                            } else {
                                var2069 = false;
                            }
                            var var2083: Bool;
                            if (!var2069) {
                                var var2073: Int;
                                var2073 = parent22.get_bindings().secondary[10];
                                if (parent22.mode & tool.Controller.ENABLE_KEY != 0 && var2073 >= 0) {
                                    var2083 = hxd.Key.isDown(var2073);
                                } else {
                                    var2083 = false;
                                }
                            } else {
                                var2083 = true;
                            }
                            var var107: Bool;
                            if (!var2083) {
                                var var2087: Int;
                                var2087 = parent22.get_bindings().third[10];
                                if (parent22.mode & tool.Controller.ENABLE_KEY != 0 && var2087 >= 0) {
                                    var107 = hxd.Key.isDown(var2087);
                                } else {
                                    var107 = false;
                                }
                            } else {
                                var107 = true;
                            }
                            if (!(!var107 && !parent22.padIsDown(parent22.get_bindings().padA[10]) && !parent22.padIsDown(parent22.get_bindings().padB[10])) || parent22.padIsDown(parent22.get_bindings().padC[10])) {
                                var1986 = 1.0 * var1969;
                            } else {
                                if (controller10.parent.gc == null) {
                                    var1986 = 0.0;
                                } else {
                                    var70 = 0.0;
                                    for (var2127 in movementSticks7) {
                                        var parent23: tool.Controller;
                                        parent23 = controller10.parent;
                                        var parentGc7: GamePad;
                                        parentGc7 = controller10.parent.gc;
                                        var var2133: Float;
                                        if (leftDeadZone8 == null) {
                                            var89 = -1.0;
                                            var2133 = -1.0;
                                        } else {
                                            var89 = cast(leftDeadZone8, Float);
                                            var91 = 0.0;
                                            var2133 = (var89 < 0.0 ? 0.0 : (var89 > 1.0 ? 1.0 : var89));
                                        }
                                        if (parentGc7.device != null) {
                                            var var2139: Int;
                                            var2139 = GamePad.MAPPING[var2127];
                                            if (var2139 > -1 && var2139 < parentGc7.device.values.length) {
                                                var device8: hxd.Pad;
                                                device8 = parentGc7.device;
                                                var89 = parentGc7.device.values[var2139];
                                            } else {
                                                var89 = 0.0;
                                            }
                                            var var2153: Float;
                                            if (var2133 < 0.0) {
                                                var2153 = parentGc7.deadZone;
                                            } else {
                                                var2153 = var2133;
                                            }
                                            var91 = (-var2153 < var89 && var89 < var2153 ? 0.0 : var89);
                                        } else {
                                            var91 = 0.0;
                                        }
                                        var89 = var70 + var91;
                                        var70 = var89;
                                    }
                                    var1986 = var70 * var1969;
                                }
                            }
                        }
                    } else {
                        var1986 = 0.0;
                    }
                    var2156 = var1986 >= 0.0;
                } else {
                    var2156 = false;
                }
                if (var2156 && (!Main.ME.options.holdToJump || !this.isHoldJumpLock)) {
                    var cd9: tool.Cooldown;
                    cd9 = this.cd;
                    var70 = Math.ffloor(99999.0 * this.cd.baseFps * 1000.0);
                    var70 /= 1000.0;
                    var get8: tool.Cooldown.CdInst;
                    get8 = cd9.fastCheck.get(-1499463680);
                    if (get8 == null || !(var70 < get8.frames) || !false) {
                        if (var70 <= 0.0 && get8 != null) {
                            if (get8 != null) {
                                cd9.cdList.remove(get8);
                                get8.frames = 0.0;
                                cd9.fastCheck.remove(get8.k);
                            }
                        } else {
                            if (get8 != null) {
                                get8.frames = var70;
                            } else {
                                var cdInst6: tool.Cooldown.CdInst;
                                cdInst6 = new tool.Cooldown.CdInst(-1499463680, var70);
                                cd9.fastCheck.set(-1499463680, cdInst6);
                                cd9.cdList.push(cdInst6);
                            }
                        }
                    }
                    this.dy = -0.8;
                    this.fallStartY = (this.cy + this.yr) * 24.0;
                    var audioRecv = this._level.lAudio;
                    var loader: hxd.res.Loader = hxd.Res.get_loader();
                    audioRecv.playEvent((cast loader.loadCache("sfx/hero/jump.wav", hxd.res.Sound) : hxd.res.Sound), 0.5, null, null);
                    this._level.fx.homunculusJump(this, this.color);
                }
            }
            var var2269: Bool;
            if (this._level != null) {
                var var2209: LevelMap;
                if (this._level == null) {
                    var2209 = null;
                } else {
                    var2209 = this._level.map;
                }
                if (var2209 != null) {
                    var var2212: LevelMap;
                    if (this._level == null) {
                        var2212 = null;
                    } else {
                        var2212 = this._level.map;
                    }
                    var cx8: Int;
                    cx8 = this.cx;
                    var var2217: Int;
                    var2217 = this.cy + 1;
                    var var2249: LevelMap;
                    var var2251: Int;
                    var var2252: Int;
                    if (cx8 < 0 || cx8 >= var2212.wid || var2217 < 0 || var2217 >= var2212.hei || var2212.collisions[cx8 + var2217 * var2212.wid] & 1 != 0) {
                        var yr6: Float;
                        yr6 = this.yr;
                        var var2237: LevelMap;
                        if (this._level == null) {
                            var2237 = null;
                        } else {
                            var2237 = this._level.map;
                        }
                        var70 = var2237.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                        if (yr6 >= var70 && this.dy == 0.0) {
                            var2269 = true;
                        } else {
                            if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                                if (this._level == null) {
                                    var2249 = null;
                                } else {
                                    var2249 = this._level.map;
                                }
                                var2251 = this.cx;
                                var2252 = this.cy;
                                var2269 = var2251 >= 0 && var2251 < var2249.wid && var2252 >= 0 && var2252 < var2249.hei && var2249.collisions[var2251 + var2252 * var2249.wid] & 512 != 0;
                            } else {
                                var2269 = false;
                            }
                        }
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            if (this._level == null) {
                                var2249 = null;
                            } else {
                                var2249 = this._level.map;
                            }
                            var2251 = this.cx;
                            var2252 = this.cy;
                            var2269 = var2251 >= 0 && var2251 < var2249.wid && var2252 >= 0 && var2252 < var2249.hei && var2249.collisions[var2251 + var2252 * var2249.wid] & 512 != 0;
                        } else {
                            var2269 = false;
                        }
                    }
                } else {
                    var2269 = false;
                }
            } else {
                var2269 = false;
            }
            if (var2269 && this.cd.fastCheck.exists(-1499463680)) {
                var cd10: tool.Cooldown;
                cd10 = this.cd;
                cd10._unsetK(-1499463680);
            }
            var var2347: Bool;
            if (this._level != null) {
                var var2287: LevelMap;
                if (this._level == null) {
                    var2287 = null;
                } else {
                    var2287 = this._level.map;
                }
                if (var2287 != null) {
                    var var2290: LevelMap;
                    if (this._level == null) {
                        var2290 = null;
                    } else {
                        var2290 = this._level.map;
                    }
                    var cx9: Int;
                    cx9 = this.cx;
                    var var2295: Int;
                    var2295 = this.cy + 1;
                    var var2327: LevelMap;
                    var var2329: Int;
                    var var2330: Int;
                    if (cx9 < 0 || cx9 >= var2290.wid || var2295 < 0 || var2295 >= var2290.hei || var2290.collisions[cx9 + var2295 * var2290.wid] & 1 != 0) {
                        var yr7: Float;
                        yr7 = this.yr;
                        var var2315: LevelMap;
                        if (this._level == null) {
                            var2315 = null;
                        } else {
                            var2315 = this._level.map;
                        }
                        var89 = var2315.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                        if (yr7 >= var89 && this.dy == 0.0) {
                            var2347 = true;
                        } else {
                            if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                                if (this._level == null) {
                                    var2327 = null;
                                } else {
                                    var2327 = this._level.map;
                                }
                                var2329 = this.cx;
                                var2330 = this.cy;
                                var2347 = var2329 >= 0 && var2329 < var2327.wid && var2330 >= 0 && var2330 < var2327.hei && var2327.collisions[var2329 + var2330 * var2327.wid] & 512 != 0;
                            } else {
                                var2347 = false;
                            }
                        }
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            if (this._level == null) {
                                var2327 = null;
                            } else {
                                var2327 = this._level.map;
                            }
                            var2329 = this.cx;
                            var2330 = this.cy;
                            var2347 = var2329 >= 0 && var2329 < var2327.wid && var2330 >= 0 && var2330 < var2327.hei && var2327.collisions[var2329 + var2330 * var2327.wid] & 512 != 0;
                        } else {
                            var2347 = false;
                        }
                    }
                } else {
                    var2347 = false;
                }
            } else {
                var2347 = false;
            }
            var var109: Float;
            var var111: Float;
            var var112: Float;
            var var2548: Bool;
            if (!var2347 && !this.cd.fastCheck.exists(538968064) && !this.cd.fastCheck.exists(-1497366528)) {
                var controller11: tool.Controller.ControllerAccess;
                controller11 = this.controller;
                var var2361: Int;
                var2361 = (Main.ME.options.invertPlayerMovements ? -1 : 1);
                var movementSticks8: Array<Int>;
                movementSticks8 = controller11.getMovementSticks(true);
                var leftDeadZone9: Null<Float>;
                leftDeadZone9 = controller11.leftDeadZone;
                var var2378: Float;
                if (!controller11.manualLock && !controller11.parent.isLocked && (controller11.parent.exclusiveId == null || controller11.parent.exclusiveId == controller11.id) && !(Sys.time() < controller11.parent.suspendTimer)) {
                    var parent24: tool.Controller;
                    parent24 = controller11.parent;
                    var var2383: Int;
                    var2383 = parent24.get_bindings().primary[12];
                    var var2393: Bool;
                    if (parent24.mode & tool.Controller.ENABLE_KEY != 0 && var2383 >= 0) {
                        var2393 = hxd.Key.isDown(var2383);
                    } else {
                        var2393 = false;
                    }
                    var var2407: Bool;
                    if (!var2393) {
                        var var2397: Int;
                        var2397 = parent24.get_bindings().secondary[12];
                        if (parent24.mode & tool.Controller.ENABLE_KEY != 0 && var2397 >= 0) {
                            var2407 = hxd.Key.isDown(var2397);
                        } else {
                            var2407 = false;
                        }
                    } else {
                        var2407 = true;
                    }
                    var var2421: Bool;
                    if (!var2407) {
                        var var2411: Int;
                        var2411 = parent24.get_bindings().third[12];
                        if (parent24.mode & tool.Controller.ENABLE_KEY != 0 && var2411 >= 0) {
                            var2421 = hxd.Key.isDown(var2411);
                        } else {
                            var2421 = false;
                        }
                    } else {
                        var2421 = true;
                    }
                    if (!(!var2421 && !parent24.padIsDown(parent24.get_bindings().padA[12]) && !parent24.padIsDown(parent24.get_bindings().padB[12])) || parent24.padIsDown(parent24.get_bindings().padC[12])) {
                        var2378 = -1.0 * var2361;
                    } else {
                        var parent25: tool.Controller;
                        parent25 = controller11.parent;
                        var var2451: Int;
                        var2451 = parent25.get_bindings().primary[10];
                        var var2461: Bool;
                        if (parent25.mode & tool.Controller.ENABLE_KEY != 0 && var2451 >= 0) {
                            var2461 = hxd.Key.isDown(var2451);
                        } else {
                            var2461 = false;
                        }
                        var var2475: Bool;
                        if (!var2461) {
                            var var2465: Int;
                            var2465 = parent25.get_bindings().secondary[10];
                            if (parent25.mode & tool.Controller.ENABLE_KEY != 0 && var2465 >= 0) {
                                var2475 = hxd.Key.isDown(var2465);
                            } else {
                                var2475 = false;
                            }
                        } else {
                            var2475 = true;
                        }
                        var var2489: Bool;
                        if (!var2475) {
                            var var2479: Int;
                            var2479 = parent25.get_bindings().third[10];
                            if (parent25.mode & tool.Controller.ENABLE_KEY != 0 && var2479 >= 0) {
                                var2489 = hxd.Key.isDown(var2479);
                            } else {
                                var2489 = false;
                            }
                        } else {
                            var2489 = true;
                        }
                        if (!(!var2489 && !parent25.padIsDown(parent25.get_bindings().padA[10]) && !parent25.padIsDown(parent25.get_bindings().padB[10])) || parent25.padIsDown(parent25.get_bindings().padC[10])) {
                            var2378 = 1.0 * var2361;
                        } else {
                            if (controller11.parent.gc == null) {
                                var2378 = 0.0;
                            } else {
                                var91 = 0.0;
                                for (var2520 in movementSticks8) {
                                    var parent26: tool.Controller;
                                    parent26 = controller11.parent;
                                    var parentGc8: GamePad;
                                    parentGc8 = controller11.parent.gc;
                                    var var2526: Float;
                                    if (leftDeadZone9 == null) {
                                        var109 = -1.0;
                                        var2526 = -1.0;
                                    } else {
                                        var109 = cast(leftDeadZone9, Float);
                                        var111 = 0.0;
                                        var2526 = (var109 < 0.0 ? 0.0 : (var109 > 1.0 ? 1.0 : var109));
                                    }
                                    if (parentGc8.device != null) {
                                        var var2531: Int;
                                        var2531 = GamePad.MAPPING[var2520];
                                        if (var2531 > -1 && var2531 < parentGc8.device.values.length) {
                                            var device9: hxd.Pad;
                                            device9 = parentGc8.device;
                                            var109 = parentGc8.device.values[var2531];
                                        } else {
                                            var109 = 0.0;
                                        }
                                        var var2545: Float;
                                        if (var2526 < 0.0) {
                                            var2545 = parentGc8.deadZone;
                                        } else {
                                            var2545 = var2526;
                                        }
                                        var112 = (-var2545 < var109 && var109 < var2545 ? 0.0 : var109);
                                        var111 = var112;
                                    } else {
                                        var111 = 0.0;
                                    }
                                    var109 = var91 + var111;
                                    var91 = var109;
                                }
                                var2378 = var91 * var2361;
                            }
                        }
                    }
                } else {
                    var2378 = 0.0;
                }
                var2548 = var2378 < 0.0;
            } else {
                var2548 = false;
            }
            var var2628: Bool;
            if (var2548) {
                var controller12: tool.Controller.ControllerAccess;
                controller12 = this.controller;
                if (!controller12.manualLock && !controller12.parent.isLocked && (controller12.parent.exclusiveId == null || controller12.parent.exclusiveId == controller12.id) && !(Sys.time() < controller12.parent.suspendTimer)) {
                    var parent27: tool.Controller;
                    parent27 = controller12.parent;
                    if (!parent27.padIsPressed(parent27.get_bindings().padA[0]) && !parent27.padIsPressed(parent27.get_bindings().padB[0]) && !parent27.padIsPressed(parent27.get_bindings().padC[0])) {
                        var var2589: Int;
                        var2589 = parent27.get_bindings().primary[0];
                        var var2599: Bool;
                        if (parent27.mode & tool.Controller.ENABLE_KEY != 0 && var2589 >= 0) {
                            var2599 = hxd.Key.isPressed(var2589);
                        } else {
                            var2599 = false;
                        }
                        var var2613: Bool;
                        if (!var2599) {
                            var var2603: Int;
                            var2603 = parent27.get_bindings().secondary[0];
                            if (parent27.mode & tool.Controller.ENABLE_KEY != 0 && var2603 >= 0) {
                                var2613 = hxd.Key.isPressed(var2603);
                            } else {
                                var2613 = false;
                            }
                        } else {
                            var2613 = true;
                        }
                        if (!var2613) {
                            var var2617: Int;
                            var2617 = parent27.get_bindings().third[0];
                            var var2627: Bool;
                            if (parent27.mode & tool.Controller.ENABLE_KEY != 0 && var2617 >= 0) {
                                var2627 = hxd.Key.isPressed(var2617);
                            } else {
                                var2627 = false;
                            }
                            var2628 = var2627;
                        } else {
                            var2628 = true;
                        }
                    } else {
                        var2628 = true;
                    }
                } else {
                    var2628 = false;
                }
            } else {
                var2628 = false;
            }
            if (var2628) {
                var cd11: tool.Cooldown;
                cd11 = this.cd;
                var91 = Math.ffloor(99999.0 * this.cd.baseFps * 1000.0);
                var91 /= 1000.0;
                var get10: tool.Cooldown.CdInst;
                get10 = cd11.fastCheck.get(-1497366528);
                if (get10 == null || !(var91 < get10.frames) || !false) {
                    if (var91 <= 0.0 && get10 != null) {
                        if (get10 != null) {
                            cd11.cdList.remove(get10);
                            get10.frames = 0.0;
                            cd11.fastCheck.remove(get10.k);
                        }
                    } else {
                        if (get10 != null) {
                            get10.frames = var91;
                        } else {
                            var cdInst7: tool.Cooldown.CdInst;
                            cdInst7 = new tool.Cooldown.CdInst(-1497366528, var91);
                            cd11.fastCheck.set(-1497366528, cdInst7);
                            cd11.cdList.push(cdInst7);
                        }
                    }
                }
                super.bump(0.0, 0.8, null);
                var viewport3: Viewport;
                viewport3 = this._level.viewport;
                var cd12: Cooldown;
                cd12 = viewport3.cd;
                var91 = Math.ffloor(0.5 * viewport3.cd.baseFps * 1000.0);
                var91 /= 1000.0;
                var var2670: CdInst;
                var2670 = cd12._getCdObject(226492416);
                if (var2670 == null || !(var91 < var2670.frames) || !false) {
                    if (var91 <= 0.0) {
                        if (var2670 != null) {
                            cd12.cdList.remove(var2670);
                            var2670.frames = 0.0;
                            var2670.cb = null;
                            cd12.fastCheck.remove(var2670.k);
                        }
                    } else {
                        cd12.fastCheck.set(226492416, true);
                        if (var2670 != null) {
                            var2670.frames = var91;
                        } else {
                            cd12.cdList.push(new CdInst(226492416, var91));
                        }
                    }
                    if (null != null) {
                        if (var91 <= 0.0) {
                            (null : () -> Dynamic)();
                        } else {
                            var var2690: CdInst;
                            var2690 = cd12._getCdObject(226492416);
                            if (var2690 == null) {
                                throw 'cannot bind onComplete(${226492416}): cooldown ${226492416} isn\'t running';
                            }
                            var2690.cb = null;
                        }
                    }
                }
            }
            var var2768: Bool;
            if (this._level != null) {
                var var2708: LevelMap;
                if (this._level == null) {
                    var2708 = null;
                } else {
                    var2708 = this._level.map;
                }
                if (var2708 != null) {
                    var var2711: LevelMap;
                    if (this._level == null) {
                        var2711 = null;
                    } else {
                        var2711 = this._level.map;
                    }
                    var cx10: Int;
                    cx10 = this.cx;
                    var var2716: Int;
                    var2716 = this.cy + 1;
                    var var2748: LevelMap;
                    var var2750: Int;
                    var var2751: Int;
                    if (cx10 < 0 || cx10 >= var2711.wid || var2716 < 0 || var2716 >= var2711.hei || var2711.collisions[cx10 + var2716 * var2711.wid] & 1 != 0) {
                        var yr8: Float;
                        yr8 = this.yr;
                        var var2736: LevelMap;
                        if (this._level == null) {
                            var2736 = null;
                        } else {
                            var2736 = this._level.map;
                        }
                        var91 = var2736.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                        if (yr8 >= var91 && this.dy == 0.0) {
                            var2768 = true;
                        } else {
                            if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                                if (this._level == null) {
                                    var2748 = null;
                                } else {
                                    var2748 = this._level.map;
                                }
                                var2750 = this.cx;
                                var2751 = this.cy;
                                var2768 = var2750 >= 0 && var2750 < var2748.wid && var2751 >= 0 && var2751 < var2748.hei && var2748.collisions[var2750 + var2751 * var2748.wid] & 512 != 0;
                            } else {
                                var2768 = false;
                            }
                        }
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            if (this._level == null) {
                                var2748 = null;
                            } else {
                                var2748 = this._level.map;
                            }
                            var2750 = this.cx;
                            var2751 = this.cy;
                            var2768 = var2750 >= 0 && var2750 < var2748.wid && var2751 >= 0 && var2751 < var2748.hei && var2748.collisions[var2750 + var2751 * var2748.wid] & 512 != 0;
                        } else {
                            var2768 = false;
                        }
                    }
                } else {
                    var2768 = false;
                }
            } else {
                var2768 = false;
            }
            if (var2768 && this.cd.fastCheck.exists(-1497366528)) {
                var cd13: tool.Cooldown;
                cd13 = this.cd;
                cd13._unsetK(-1497366528);
            }
            var var2810: Bool;
            if (!this.cd.fastCheck.exists(1166016512)) {
                var var2789: LevelMap;
                if (this._level == null) {
                    var2789 = null;
                } else {
                    var2789 = this._level.map;
                }
                var cx11: Int;
                cx11 = this.cx;
                var cy2: Int;
                cy2 = this.cy;
                var2810 = !(cx11 < 0 || cx11 >= var2789.wid || cy2 < 0 || cy2 >= var2789.hei || var2789.collisions[cx11 + cy2 * var2789.wid] & 1 != 0);
            } else {
                var2810 = false;
            }
            var var2970: Bool;
            if (var2810 && this.item != null) {
                var controller13: tool.Controller.ControllerAccess;
                controller13 = this.controller;
                var var2888: Bool;
                if (!controller13.manualLock && !controller13.parent.isLocked && (controller13.parent.exclusiveId == null || controller13.parent.exclusiveId == controller13.id) && !(Sys.time() < controller13.parent.suspendTimer)) {
                    var parent28: tool.Controller;
                    parent28 = controller13.parent;
                    if (!parent28.padIsPressed(parent28.get_bindings().padA[16]) && !parent28.padIsPressed(parent28.get_bindings().padB[16]) && !parent28.padIsPressed(parent28.get_bindings().padC[16])) {
                        var var2851: Int;
                        var2851 = parent28.get_bindings().primary[16];
                        var var2861: Bool;
                        if (parent28.mode & tool.Controller.ENABLE_KEY != 0 && var2851 >= 0) {
                            var2861 = hxd.Key.isPressed(var2851);
                        } else {
                            var2861 = false;
                        }
                        var var115: Bool;
                        if (!var2861) {
                            var var2865: Int;
                            var2865 = parent28.get_bindings().secondary[16];
                            if (parent28.mode & tool.Controller.ENABLE_KEY != 0 && var2865 >= 0) {
                                var115 = hxd.Key.isPressed(var2865);
                            } else {
                                var115 = false;
                            }
                        } else {
                            var115 = true;
                        }
                        if (!var115) {
                            var var2878: Int;
                            var2878 = parent28.get_bindings().third[16];
                            var var116: Bool;
                            if (parent28.mode & tool.Controller.ENABLE_KEY != 0 && var2878 >= 0) {
                                var116 = hxd.Key.isPressed(var2878);
                            } else {
                                var116 = false;
                            }
                            var2888 = var116;
                        } else {
                            var2888 = true;
                        }
                    } else {
                        var2888 = true;
                    }
                } else {
                    var2888 = false;
                }
                if (!var2888) {
                    var controller14: tool.Controller.ControllerAccess;
                    controller14 = this.controller;
                    if (!controller14.manualLock && !controller14.parent.isLocked && (controller14.parent.exclusiveId == null || controller14.parent.exclusiveId == controller14.id) && !(Sys.time() < controller14.parent.suspendTimer)) {
                        var parent29: tool.Controller;
                        parent29 = controller14.parent;
                        if (!parent29.padIsPressed(parent29.get_bindings().padA[1]) && !parent29.padIsPressed(parent29.get_bindings().padB[1]) && !parent29.padIsPressed(parent29.get_bindings().padC[1])) {
                            var var2932: Int;
                            var2932 = parent29.get_bindings().primary[1];
                            var var2942: Bool;
                            if (parent29.mode & tool.Controller.ENABLE_KEY != 0 && var2932 >= 0) {
                                var2942 = hxd.Key.isPressed(var2932);
                            } else {
                                var2942 = false;
                            }
                            var var2956: Bool;
                            if (!var2942) {
                                var var2946: Int;
                                var2946 = parent29.get_bindings().secondary[1];
                                if (parent29.mode & tool.Controller.ENABLE_KEY != 0 && var2946 >= 0) {
                                    var2956 = hxd.Key.isPressed(var2946);
                                } else {
                                    var2956 = false;
                                }
                            } else {
                                var2956 = true;
                            }
                            if (!var2956) {
                                var var2960: Int;
                                var2960 = parent29.get_bindings().third[1];
                                var var117: Bool;
                                if (parent29.mode & tool.Controller.ENABLE_KEY != 0 && var2960 >= 0) {
                                    var117 = hxd.Key.isPressed(var2960);
                                } else {
                                    var117 = false;
                                }
                                var2970 = var117;
                            } else {
                                var2970 = true;
                            }
                        } else {
                            var2970 = true;
                        }
                    } else {
                        var2970 = false;
                    }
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
                var var2983: LevelMap;
                if (this._level == null) {
                    var2983 = null;
                } else {
                    var2983 = this._level.map;
                }
                var cx12: Int;
                cx12 = this.cx;
                var cy3: Int;
                cy3 = this.cy;
                var3004 = !(cx12 < 0 || cx12 >= var2983.wid || cy3 < 0 || cy3 >= var2983.hei || var2983.collisions[cx12 + cy3 * var2983.wid] & 1 != 0);
            } else {
                var3004 = false;
            }
            var var123: Float;
            var var3258: Bool;
            if (var3004) {
                var var3067: Bool;
                if (this._level != null) {
                    var var3007: LevelMap;
                    if (this._level == null) {
                        var3007 = null;
                    } else {
                        var3007 = this._level.map;
                    }
                    if (var3007 != null) {
                        var var3010: LevelMap;
                        if (this._level == null) {
                            var3010 = null;
                        } else {
                            var3010 = this._level.map;
                        }
                        var cx13: Int;
                        cx13 = this.cx;
                        var var3015: Int;
                        var3015 = this.cy + 1;
                        var var3047: LevelMap;
                        var var3049: Int;
                        var var3050: Int;
                        if (cx13 < 0 || cx13 >= var3010.wid || var3015 < 0 || var3015 >= var3010.hei || var3010.collisions[cx13 + var3015 * var3010.wid] & 1 != 0) {
                            var yr9: Float;
                            yr9 = this.yr;
                            var var3035: LevelMap;
                            if (this._level == null) {
                                var3035 = null;
                            } else {
                                var3035 = this._level.map;
                            }
                            var109 = var3035.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                            if (yr9 >= var109 && this.dy == 0.0) {
                                var3067 = true;
                            } else {
                                if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                                    if (this._level == null) {
                                        var3047 = null;
                                    } else {
                                        var3047 = this._level.map;
                                    }
                                    var3049 = this.cx;
                                    var3050 = this.cy;
                                    var3067 = var3049 >= 0 && var3049 < var3047.wid && var3050 >= 0 && var3050 < var3047.hei && var3047.collisions[var3049 + var3050 * var3047.wid] & 512 != 0;
                                } else {
                                    var3067 = false;
                                }
                            }
                        } else {
                            if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                                if (this._level == null) {
                                    var3047 = null;
                                } else {
                                    var3047 = this._level.map;
                                }
                                var3049 = this.cx;
                                var3050 = this.cy;
                                var3067 = var3049 >= 0 && var3049 < var3047.wid && var3050 >= 0 && var3050 < var3047.hei && var3047.collisions[var3049 + var3050 * var3047.wid] & 512 != 0;
                            } else {
                                var3067 = false;
                            }
                        }
                    } else {
                        var3067 = false;
                    }
                } else {
                    var3067 = false;
                }
                if (var3067) {
                    var controller15: tool.Controller.ControllerAccess;
                    controller15 = this.controller;
                    var var3073: Int;
                    var3073 = (Main.ME.options.invertPlayerMovements ? -1 : 1);
                    var movementSticks9: Array<Int>;
                    movementSticks9 = controller15.getMovementSticks(true);
                    var leftDeadZone10: Null<Float>;
                    leftDeadZone10 = controller15.leftDeadZone;
                    var var3090: Float;
                    if (!controller15.manualLock && !controller15.parent.isLocked && (controller15.parent.exclusiveId == null || controller15.parent.exclusiveId == controller15.id) && !(Sys.time() < controller15.parent.suspendTimer)) {
                        var parent30: tool.Controller;
                        parent30 = controller15.parent;
                        var var3095: Int;
                        var3095 = parent30.get_bindings().primary[12];
                        var var3105: Bool;
                        if (parent30.mode & tool.Controller.ENABLE_KEY != 0 && var3095 >= 0) {
                            var3105 = hxd.Key.isDown(var3095);
                        } else {
                            var3105 = false;
                        }
                        var var118: Bool;
                        if (!var3105) {
                            var var3109: Int;
                            var3109 = parent30.get_bindings().secondary[12];
                            if (parent30.mode & tool.Controller.ENABLE_KEY != 0 && var3109 >= 0) {
                                var118 = hxd.Key.isDown(var3109);
                            } else {
                                var118 = false;
                            }
                        } else {
                            var118 = true;
                        }
                        var var119: Bool;
                        if (!var118) {
                            var var3122: Int;
                            var3122 = parent30.get_bindings().third[12];
                            if (parent30.mode & tool.Controller.ENABLE_KEY != 0 && var3122 >= 0) {
                                var119 = hxd.Key.isDown(var3122);
                            } else {
                                var119 = false;
                            }
                        } else {
                            var119 = true;
                        }
                        if (!(!var119 && !parent30.padIsDown(parent30.get_bindings().padA[12]) && !parent30.padIsDown(parent30.get_bindings().padB[12])) || parent30.padIsDown(parent30.get_bindings().padC[12])) {
                            var112 = var3073;
                            var111 = -1.0 * var112;
                            var3090 = var111;
                        } else {
                            var parent31: tool.Controller;
                            parent31 = controller15.parent;
                            var var3160: Int;
                            var3160 = parent31.get_bindings().primary[10];
                            var var3170: Bool;
                            if (parent31.mode & tool.Controller.ENABLE_KEY != 0 && var3160 >= 0) {
                                var3170 = hxd.Key.isDown(var3160);
                            } else {
                                var3170 = false;
                            }
                            var var120: Bool;
                            if (!var3170) {
                                var var3174: Int;
                                var3174 = parent31.get_bindings().secondary[10];
                                if (parent31.mode & tool.Controller.ENABLE_KEY != 0 && var3174 >= 0) {
                                    var120 = hxd.Key.isDown(var3174);
                                } else {
                                    var120 = false;
                                }
                            } else {
                                var120 = true;
                            }
                            var var121: Bool;
                            if (!var120) {
                                var var3187: Int;
                                var3187 = parent31.get_bindings().third[10];
                                if (parent31.mode & tool.Controller.ENABLE_KEY != 0 && var3187 >= 0) {
                                    var121 = hxd.Key.isDown(var3187);
                                } else {
                                    var121 = false;
                                }
                            } else {
                                var121 = true;
                            }
                            if (!(!var121 && !parent31.padIsDown(parent31.get_bindings().padA[10]) && !parent31.padIsDown(parent31.get_bindings().padB[10])) || parent31.padIsDown(parent31.get_bindings().padC[10])) {
                                var112 = var3073;
                                var111 = 1.0 * var112;
                                var3090 = var111;
                            } else {
                                if (controller15.parent.gc == null) {
                                    var3090 = 0.0;
                                } else {
                                    var111 = 0.0;
                                    for (var3226 in movementSticks9) {
                                        var parent32: tool.Controller;
                                        parent32 = controller15.parent;
                                        var parentGc9: GamePad;
                                        parentGc9 = controller15.parent.gc;
                                        if (leftDeadZone10 == null) {
                                            var112 = -1.0;
                                        } else {
                                            var var3233: Float;
                                            var3233 = cast(leftDeadZone10, Float);
                                            var123 = 0.0;
                                            var112 = (var3233 < 0.0 ? 0.0 : (var3233 > 1.0 ? 1.0 : var3233));
                                        }
                                        if (parentGc9.device != null) {
                                            var var3238: Int;
                                            var3238 = GamePad.MAPPING[var3226];
                                            var var3249: Float;
                                            if (var3238 > -1 && var3238 < parentGc9.device.values.length) {
                                                var device10: hxd.Pad;
                                                device10 = parentGc9.device;
                                                var3249 = parentGc9.device.values[var3238];
                                            } else {
                                                var3249 = 0.0;
                                            }
                                            var var3253: Float;
                                            if (var112 < 0.0) {
                                                var3253 = parentGc9.deadZone;
                                            } else {
                                                var3253 = var112;
                                            }
                                            var123 = (-var3253 < var3249 && var3249 < var3253 ? 0.0 : var3249);
                                        } else {
                                            var123 = 0.0;
                                        }
                                        var111 += var123;
                                    }
                                    var3090 = var111 * var3073;
                                }
                            }
                        }
                    } else {
                        var3090 = 0.0;
                    }
                    var3258 = var3090 > 0.0;
                } else {
                    var3258 = true;
                }
            } else {
                var3258 = false;
            }
            if (var3258) {
                var controller16: tool.Controller.ControllerAccess;
                controller16 = this.controller;
                var var3266: Int;
                var3266 = (Main.ME.options.invertPlayerMovements ? -1 : 1);
                var movementSticks10: Array<Int>;
                movementSticks10 = controller16.getMovementSticks(null);
                var leftDeadZone11: Null<Float>;
                leftDeadZone11 = controller16.leftDeadZone;
                var var3282: Float;
                if (!controller16.manualLock && !controller16.parent.isLocked && (controller16.parent.exclusiveId == null || controller16.parent.exclusiveId == controller16.id) && !(Sys.time() < controller16.parent.suspendTimer)) {
                    var parent33: tool.Controller;
                    parent33 = controller16.parent;
                    var var3287: Int;
                    var3287 = parent33.get_bindings().primary[11];
                    var var3297: Bool;
                    if (parent33.mode & tool.Controller.ENABLE_KEY != 0 && var3287 >= 0) {
                        var3297 = hxd.Key.isDown(var3287);
                    } else {
                        var3297 = false;
                    }
                    var var3311: Bool;
                    if (!var3297) {
                        var var3301: Int;
                        var3301 = parent33.get_bindings().secondary[11];
                        if (parent33.mode & tool.Controller.ENABLE_KEY != 0 && var3301 >= 0) {
                            var3311 = hxd.Key.isDown(var3301);
                        } else {
                            var3311 = false;
                        }
                    } else {
                        var3311 = true;
                    }
                    var var3325: Bool;
                    if (!var3311) {
                        var var3315: Int;
                        var3315 = parent33.get_bindings().third[11];
                        if (parent33.mode & tool.Controller.ENABLE_KEY != 0 && var3315 >= 0) {
                            var3325 = hxd.Key.isDown(var3315);
                        } else {
                            var3325 = false;
                        }
                    } else {
                        var3325 = true;
                    }
                    if (!(!var3325 && !parent33.padIsDown(parent33.get_bindings().padA[11]) && !parent33.padIsDown(parent33.get_bindings().padB[11])) || parent33.padIsDown(parent33.get_bindings().padC[11])) {
                        var111 = -1.0 * var3266;
                        var3282 = var111;
                    } else {
                        var parent34: tool.Controller;
                        parent34 = controller16.parent;
                        var var3354: Int;
                        var3354 = parent34.get_bindings().primary[13];
                        var var3364: Bool;
                        if (parent34.mode & tool.Controller.ENABLE_KEY != 0 && var3354 >= 0) {
                            var3364 = hxd.Key.isDown(var3354);
                        } else {
                            var3364 = false;
                        }
                        var var3378: Bool;
                        if (!var3364) {
                            var var3368: Int;
                            var3368 = parent34.get_bindings().secondary[13];
                            if (parent34.mode & tool.Controller.ENABLE_KEY != 0 && var3368 >= 0) {
                                var3378 = hxd.Key.isDown(var3368);
                            } else {
                                var3378 = false;
                            }
                        } else {
                            var3378 = true;
                        }
                        var var3392: Bool;
                        if (!var3378) {
                            var var3382: Int;
                            var3382 = parent34.get_bindings().third[13];
                            if (parent34.mode & tool.Controller.ENABLE_KEY != 0 && var3382 >= 0) {
                                var3392 = hxd.Key.isDown(var3382);
                            } else {
                                var3392 = false;
                            }
                        } else {
                            var3392 = true;
                        }
                        if (!(!var3392 && !parent34.padIsDown(parent34.get_bindings().padA[13]) && !parent34.padIsDown(parent34.get_bindings().padB[13])) || parent34.padIsDown(parent34.get_bindings().padC[13])) {
                            var111 = 1.0 * var3266;
                            var3282 = var111;
                        } else {
                            if (controller16.parent.gc == null) {
                                var3282 = 0.0;
                            } else {
                                var111 = 0.0;
                                for (var3422 in movementSticks10) {
                                    var parent35: tool.Controller;
                                    parent35 = controller16.parent;
                                    var parentGc10: GamePad;
                                    parentGc10 = controller16.parent.gc;
                                    if (leftDeadZone11 == null) {
                                        var112 = -1.0;
                                    } else {
                                        var var3429: Float;
                                        var3429 = cast(leftDeadZone11, Float);
                                        var123 = 0.0;
                                        var112 = (var3429 < 0.0 ? 0.0 : (var3429 > 1.0 ? 1.0 : var3429));
                                    }
                                    if (parentGc10.device != null) {
                                        var var3435: Int;
                                        var3435 = GamePad.MAPPING[var3422];
                                        var var3446: Float;
                                        if (var3435 > -1 && var3435 < parentGc10.device.values.length) {
                                            var device11: hxd.Pad;
                                            device11 = parentGc10.device;
                                            var3446 = parentGc10.device.values[var3435];
                                        } else {
                                            var3446 = 0.0;
                                        }
                                        var var3450: Float;
                                        if (var112 < 0.0) {
                                            var3450 = parentGc10.deadZone;
                                        } else {
                                            var3450 = var112;
                                        }
                                        var123 = (-var3450 < var3446 && var3446 < var3450 ? 0.0 : var3446);
                                    } else {
                                        var123 = 0.0;
                                    }
                                    var111 += var123;
                                }
                                var3282 = var111 * var3266;
                            }
                        }
                    }
                } else {
                    var3282 = 0.0;
                }
                var var3479: Bool;
                if (var3282 < 0.0) {
                    var var3457: LevelMap;
                    if (this._level == null) {
                        var3457 = null;
                    } else {
                        var3457 = this._level.map;
                    }
                    var var3461: Int;
                    var3461 = this.cx + this.dir;
                    var cy4: Int;
                    cy4 = this.cy;
                    var3479 = var3461 < 0 || var3461 >= var3457.wid || cy4 < 0 || cy4 >= var3457.hei || var3457.collisions[var3461 + cy4 * var3457.wid] & 1 != 0;
                } else {
                    var3479 = false;
                }
                var var3504: Bool;
                if (var3479) {
                    var var3481: LevelMap;
                    if (this._level == null) {
                        var3481 = null;
                    } else {
                        var3481 = this._level.map;
                    }
                    var var3485: Int;
                    var3485 = this.cx + this.dir;
                    var cy5: Int;
                    cy5 = this.cy;
                    var3504 = !(var3485 >= 0 && var3485 < var3481.wid && cy5 >= 0 && cy5 < var3481.hei && var3481.collisions[var3485 + cy5 * var3481.wid] & 64 != 0);
                } else {
                    var3504 = false;
                }
                if (var3504 && this.xr <= 0.5) {
                    this.startClimbing();
                    var var3565: Bool;
                    if (this._level != null) {
                        var var3507: LevelMap;
                        if (this._level == null) {
                            var3507 = null;
                        } else {
                            var3507 = this._level.map;
                        }
                        if (var3507 != null) {
                            var var3510: LevelMap;
                            if (this._level == null) {
                                var3510 = null;
                            } else {
                                var3510 = this._level.map;
                            }
                            var cx14: Int;
                            cx14 = this.cx;
                            var var3515: Int;
                            var3515 = this.cy + 1;
                            var var3545: LevelMap;
                            var var3547: Int;
                            var var3548: Int;
                            if (cx14 < 0 || cx14 >= var3510.wid || var3515 < 0 || var3515 >= var3510.hei || var3510.collisions[cx14 + var3515 * var3510.wid] & 1 != 0) {
                                var111 = this.yr;
                                var var3534: LevelMap;
                                if (this._level == null) {
                                    var3534 = null;
                                } else {
                                    var3534 = this._level.map;
                                }
                                var112 = var3534.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                                if (var111 >= var112 && this.dy == 0.0) {
                                    var3565 = true;
                                } else {
                                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                                        if (this._level == null) {
                                            var3545 = null;
                                        } else {
                                            var3545 = this._level.map;
                                        }
                                        var3547 = this.cx;
                                        var3548 = this.cy;
                                        var3565 = var3547 >= 0 && var3547 < var3545.wid && var3548 >= 0 && var3548 < var3545.hei && var3545.collisions[var3547 + var3548 * var3545.wid] & 512 != 0;
                                    } else {
                                        var3565 = false;
                                    }
                                }
                            } else {
                                if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                                    if (this._level == null) {
                                        var3545 = null;
                                    } else {
                                        var3545 = this._level.map;
                                    }
                                    var3547 = this.cx;
                                    var3548 = this.cy;
                                    var3565 = var3547 >= 0 && var3547 < var3545.wid && var3548 >= 0 && var3548 < var3545.hei && var3545.collisions[var3547 + var3548 * var3545.wid] & 512 != 0;
                                } else {
                                    var3565 = false;
                                }
                            }
                        } else {
                            var3565 = false;
                        }
                    } else {
                        var3565 = false;
                    }
                    if (var3565) {
                        this.dy = -0.2;
                    }
                } else {
                    var controller17: tool.Controller.ControllerAccess;
                    controller17 = this.controller;
                    var var3571: Int;
                    var3571 = (Main.ME.options.invertPlayerMovements ? -1 : 1);
                    var movementSticks11: Array<Int>;
                    movementSticks11 = controller17.getMovementSticks(null);
                    var leftDeadZone12: Null<Float>;
                    leftDeadZone12 = controller17.leftDeadZone;
                    if (!controller17.manualLock && !controller17.parent.isLocked && (controller17.parent.exclusiveId == null || controller17.parent.exclusiveId == controller17.id) && !(Sys.time() < controller17.parent.suspendTimer)) {
                        var parent36: tool.Controller;
                        parent36 = controller17.parent;
                        var var3592: Int;
                        var3592 = parent36.get_bindings().primary[11];
                        var var3602: Bool;
                        if (parent36.mode & tool.Controller.ENABLE_KEY != 0 && var3592 >= 0) {
                            var3602 = hxd.Key.isDown(var3592);
                        } else {
                            var3602 = false;
                        }
                        var var3616: Bool;
                        if (!var3602) {
                            var var3606: Int;
                            var3606 = parent36.get_bindings().secondary[11];
                            if (parent36.mode & tool.Controller.ENABLE_KEY != 0 && var3606 >= 0) {
                                var3616 = hxd.Key.isDown(var3606);
                            } else {
                                var3616 = false;
                            }
                        } else {
                            var3616 = true;
                        }
                        var var3630: Bool;
                        if (!var3616) {
                            var var3620: Int;
                            var3620 = parent36.get_bindings().third[11];
                            if (parent36.mode & tool.Controller.ENABLE_KEY != 0 && var3620 >= 0) {
                                var3630 = hxd.Key.isDown(var3620);
                            } else {
                                var3630 = false;
                            }
                        } else {
                            var3630 = true;
                        }
                        if (!(!var3630 && !parent36.padIsDown(parent36.get_bindings().padA[11]) && !parent36.padIsDown(parent36.get_bindings().padB[11])) || parent36.padIsDown(parent36.get_bindings().padC[11])) {
                            var111 = -1.0 * var3571;
                        } else {
                            var parent37: tool.Controller;
                            parent37 = controller17.parent;
                            var var3661: Int;
                            var3661 = parent37.get_bindings().primary[13];
                            var var3671: Bool;
                            if (parent37.mode & tool.Controller.ENABLE_KEY != 0 && var3661 >= 0) {
                                var3671 = hxd.Key.isDown(var3661);
                            } else {
                                var3671 = false;
                            }
                            var var126: Bool;
                            if (!var3671) {
                                var var3675: Int;
                                var3675 = parent37.get_bindings().secondary[13];
                                if (parent37.mode & tool.Controller.ENABLE_KEY != 0 && var3675 >= 0) {
                                    var126 = hxd.Key.isDown(var3675);
                                } else {
                                    var126 = false;
                                }
                            } else {
                                var126 = true;
                            }
                            var var127: Bool;
                            if (!var126) {
                                var var3688: Int;
                                var3688 = parent37.get_bindings().third[13];
                                if (parent37.mode & tool.Controller.ENABLE_KEY != 0 && var3688 >= 0) {
                                    var127 = hxd.Key.isDown(var3688);
                                } else {
                                    var127 = false;
                                }
                            } else {
                                var127 = true;
                            }
                            if (!(!var127 && !parent37.padIsDown(parent37.get_bindings().padA[13]) && !parent37.padIsDown(parent37.get_bindings().padB[13])) || parent37.padIsDown(parent37.get_bindings().padC[13])) {
                                var111 = 1.0 * var3571;
                            } else {
                                if (controller17.parent.gc == null) {
                                    var111 = 0.0;
                                } else {
                                    var var3727: Float;
                                    var3727 = 0.0;
                                    for (var3731 in movementSticks11) {
                                        var parent38: tool.Controller;
                                        parent38 = controller17.parent;
                                        var parentGc11: GamePad;
                                        parentGc11 = controller17.parent.gc;
                                        if (leftDeadZone12 == null) {
                                            var123 = -1.0;
                                        } else {
                                            var var3738: Float;
                                            var3738 = cast(leftDeadZone12, Float);
                                            var123 = (var3738 < 0.0 ? 0.0 : (var3738 > 1.0 ? 1.0 : var3738));
                                        }
                                        var var3762: Float;
                                        if (parentGc11.device != null) {
                                            var var3745: Int;
                                            var3745 = GamePad.MAPPING[var3731];
                                            var var3756: Float;
                                            if (var3745 > -1 && var3745 < parentGc11.device.values.length) {
                                                var device12: hxd.Pad;
                                                device12 = parentGc11.device;
                                                var3756 = parentGc11.device.values[var3745];
                                            } else {
                                                var3756 = 0.0;
                                            }
                                            var var3761: Float;
                                            if (var123 < 0.0) {
                                                var3761 = parentGc11.deadZone;
                                            } else {
                                                var3761 = var123;
                                            }
                                            var3762 = (-var3761 < var3756 && var3756 < var3761 ? 0.0 : var3756);
                                        } else {
                                            var3762 = 0.0;
                                        }
                                        var3727 += var3762;
                                    }
                                    var111 = var3727 * var3571;
                                }
                            }
                        }
                    } else {
                        var111 = 0.0;
                    }
                    var var3789: Bool;
                    if (var111 > 0.0) {
                        var var3767: LevelMap;
                        if (this._level == null) {
                            var3767 = null;
                        } else {
                            var3767 = this._level.map;
                        }
                        var var3771: Int;
                        var3771 = this.cx + this.dir;
                        var cy6: Int;
                        cy6 = this.cy;
                        var3789 = var3771 < 0 || var3771 >= var3767.wid || cy6 < 0 || cy6 >= var3767.hei || var3767.collisions[var3771 + cy6 * var3767.wid] & 1 != 0;
                    } else {
                        var3789 = false;
                    }
                    var var3814: Bool;
                    if (var3789) {
                        var var3791: LevelMap;
                        if (this._level == null) {
                            var3791 = null;
                        } else {
                            var3791 = this._level.map;
                        }
                        var var3795: Int;
                        var3795 = this.cx + this.dir;
                        var cy7: Int;
                        cy7 = this.cy;
                        var3814 = !(var3795 >= 0 && var3795 < var3791.wid && cy7 >= 0 && cy7 < var3791.hei && var3791.collisions[var3795 + cy7 * var3791.wid] & 64 != 0);
                    } else {
                        var3814 = false;
                    }
                    if (var3814 && this.xr >= 0.5) {
                        this.startClimbing();
                        var var3880: Bool;
                        if (this._level != null) {
                            var var3818: LevelMap;
                            if (this._level == null) {
                                var3818 = null;
                            } else {
                                var3818 = this._level.map;
                            }
                            if (var3818 != null) {
                                var var3821: LevelMap;
                                if (this._level == null) {
                                    var3821 = null;
                                } else {
                                    var3821 = this._level.map;
                                }
                                var cx15: Int;
                                cx15 = this.cx;
                                var var3826: Int;
                                var3826 = this.cy + 1;
                                var var3860: LevelMap;
                                var var3862: Int;
                                var var3863: Int;
                                if (cx15 < 0 || cx15 >= var3821.wid || var3826 < 0 || var3826 >= var3821.hei || var3821.collisions[cx15 + var3826 * var3821.wid] & 1 != 0) {
                                    var yr10: Float;
                                    yr10 = this.yr;
                                    var var3846: LevelMap;
                                    if (this._level == null) {
                                        var3846 = null;
                                    } else {
                                        var3846 = this._level.map;
                                    }
                                    var123 = var3846.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                                    if (yr10 >= var123 && this.dy == 0.0) {
                                        var3880 = true;
                                    } else {
                                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                                            if (this._level == null) {
                                                var3860 = null;
                                            } else {
                                                var3860 = this._level.map;
                                            }
                                            var3862 = this.cx;
                                            var3863 = this.cy;
                                            var3880 = var3862 >= 0 && var3862 < var3860.wid && var3863 >= 0 && var3863 < var3860.hei && var3860.collisions[var3862 + var3863 * var3860.wid] & 512 != 0;
                                        } else {
                                            var3880 = false;
                                        }
                                    }
                                } else {
                                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                                        if (this._level == null) {
                                            var3860 = null;
                                        } else {
                                            var3860 = this._level.map;
                                        }
                                        var3862 = this.cx;
                                        var3863 = this.cy;
                                        var3880 = var3862 >= 0 && var3862 < var3860.wid && var3863 >= 0 && var3863 < var3860.hei && var3860.collisions[var3862 + var3863 * var3860.wid] & 512 != 0;
                                    } else {
                                        var3880 = false;
                                    }
                                }
                            } else {
                                var3880 = false;
                            }
                        } else {
                            var3880 = false;
                        }
                        if (var3880) {
                            this.dy = -0.2;
                        }
                    }
                }
            }
            var var4091: Bool;
            if (!this.cd.fastCheck.exists(736100352) && !this.wallClimbing) {
                var controller18: tool.Controller.ControllerAccess;
                controller18 = this.controller;
                var var3892: Int;
                var3892 = (Main.ME.options.invertPlayerMovements ? -1 : 1);
                var movementSticks12: Array<Int>;
                movementSticks12 = controller18.getMovementSticks(true);
                var leftDeadZone13: Null<Float>;
                leftDeadZone13 = controller18.leftDeadZone;
                var var3909: Float;
                if (!controller18.manualLock && !controller18.parent.isLocked && (controller18.parent.exclusiveId == null || controller18.parent.exclusiveId == controller18.id) && !(Sys.time() < controller18.parent.suspendTimer)) {
                    var parent39: tool.Controller;
                    parent39 = controller18.parent;
                    var var3914: Int;
                    var3914 = parent39.get_bindings().primary[12];
                    var var3924: Bool;
                    if (parent39.mode & tool.Controller.ENABLE_KEY != 0 && var3914 >= 0) {
                        var3924 = hxd.Key.isDown(var3914);
                    } else {
                        var3924 = false;
                    }
                    var var3938: Bool;
                    if (!var3924) {
                        var var3928: Int;
                        var3928 = parent39.get_bindings().secondary[12];
                        if (parent39.mode & tool.Controller.ENABLE_KEY != 0 && var3928 >= 0) {
                            var3938 = hxd.Key.isDown(var3928);
                        } else {
                            var3938 = false;
                        }
                    } else {
                        var3938 = true;
                    }
                    var var3952: Bool;
                    if (!var3938) {
                        var var3942: Int;
                        var3942 = parent39.get_bindings().third[12];
                        if (parent39.mode & tool.Controller.ENABLE_KEY != 0 && var3942 >= 0) {
                            var3952 = hxd.Key.isDown(var3942);
                        } else {
                            var3952 = false;
                        }
                    } else {
                        var3952 = true;
                    }
                    if (!(!var3952 && !parent39.padIsDown(parent39.get_bindings().padA[12]) && !parent39.padIsDown(parent39.get_bindings().padB[12])) || parent39.padIsDown(parent39.get_bindings().padC[12])) {
                        var111 = -1.0 * var3892;
                        var3909 = var111;
                    } else {
                        var parent40: tool.Controller;
                        parent40 = controller18.parent;
                        var var3982: Int;
                        var3982 = parent40.get_bindings().primary[10];
                        var var3992: Bool;
                        if (parent40.mode & tool.Controller.ENABLE_KEY != 0 && var3982 >= 0) {
                            var3992 = hxd.Key.isDown(var3982);
                        } else {
                            var3992 = false;
                        }
                        var var4006: Bool;
                        if (!var3992) {
                            var var3996: Int;
                            var3996 = parent40.get_bindings().secondary[10];
                            if (parent40.mode & tool.Controller.ENABLE_KEY != 0 && var3996 >= 0) {
                                var4006 = hxd.Key.isDown(var3996);
                            } else {
                                var4006 = false;
                            }
                        } else {
                            var4006 = true;
                        }
                        var var4020: Bool;
                        if (!var4006) {
                            var var4010: Int;
                            var4010 = parent40.get_bindings().third[10];
                            if (parent40.mode & tool.Controller.ENABLE_KEY != 0 && var4010 >= 0) {
                                var4020 = hxd.Key.isDown(var4010);
                            } else {
                                var4020 = false;
                            }
                        } else {
                            var4020 = true;
                        }
                        if (!(!var4020 && !parent40.padIsDown(parent40.get_bindings().padA[10]) && !parent40.padIsDown(parent40.get_bindings().padB[10])) || parent40.padIsDown(parent40.get_bindings().padC[10])) {
                            var111 = 1.0 * var3892;
                            var3909 = var111;
                        } else {
                            if (controller18.parent.gc == null) {
                                var3909 = 0.0;
                            } else {
                                var111 = 0.0;
                                for (var4051 in movementSticks12) {
                                    var parent41: tool.Controller;
                                    parent41 = controller18.parent;
                                    var parentGc12: GamePad;
                                    parentGc12 = controller18.parent.gc;
                                    var var4058: Float;
                                    if (leftDeadZone13 == null) {
                                        var4058 = -1.0;
                                    } else {
                                        var var4059: Float;
                                        var4059 = cast(leftDeadZone13, Float);
                                        var4058 = (var4059 < 0.0 ? 0.0 : (var4059 > 1.0 ? 1.0 : var4059));
                                    }
                                    var var4085: Float;
                                    if (parentGc12.device != null) {
                                        var var4067: Int;
                                        var4067 = GamePad.MAPPING[var4051];
                                        var var4078: Float;
                                        if (var4067 > -1 && var4067 < parentGc12.device.values.length) {
                                            var device13: hxd.Pad;
                                            device13 = parentGc12.device;
                                            var4078 = parentGc12.device.values[var4067];
                                        } else {
                                            var4078 = 0.0;
                                        }
                                        var var4083: Float;
                                        if (var4058 < 0.0) {
                                            var4083 = parentGc12.deadZone;
                                        } else {
                                            var4083 = var4058;
                                        }
                                        var4085 = (-var4083 < var4078 && var4078 < var4083 ? 0.0 : var4078);
                                    } else {
                                        var4085 = 0.0;
                                    }
                                    var111 += var4085;
                                }
                                var3909 = var111 * var3892;
                            }
                        }
                    }
                } else {
                    var3909 = 0.0;
                }
                var4091 = var3909 != 0.0;
            } else {
                var4091 = false;
            }
            if (var4091) {
                var var4093: LevelMap;
                if (this._level == null) {
                    var4093 = null;
                } else {
                    var4093 = this._level.map;
                }
                var var4102: Int;
                var4102 = this.cx + -1 + this.cy * var4093.wid;
                var var4105: Bool;
                if (var4102 >= var4093.fastSpots.length) {
                    var4105 = false;
                } else {
                    var var132: SpotFlags;
                    var132 = var4093.fastSpots[var4102];
                    if (var132 != null) {
                        var var4111: Int;
                        if (31 < 0) {
                            var4111 = var132.high;
                        } else {
                            var4111 = var132.low;
                        }
                        var4105 = var4111 & 1 << 0 != 0;
                    } else {
                        var4105 = false;
                    }
                }
                if (var4105) {
                    this.cx += -1;
                    this.startClimbing();
                }
                var var4120: LevelMap;
                if (this._level == null) {
                    var4120 = null;
                } else {
                    var4120 = this._level.map;
                }
                var var4127: Int;
                var4127 = this.cx + this.cy * var4120.wid;
                var var4130: Bool;
                if (var4127 >= var4120.fastSpots.length) {
                    var4130 = false;
                } else {
                    var var4133: SpotFlags;
                    var4133 = var4120.fastSpots[var4127];
                    if (var4133 != null) {
                        var var4137: Int;
                        if (31 < 0) {
                            var4137 = var4133.high;
                        } else {
                            var4137 = var4133.low;
                        }
                        var4130 = var4137 & 1 << 0 != 0;
                    } else {
                        var4130 = false;
                    }
                }
                if (var4130) {
                    this.cx += 0;
                    this.startClimbing();
                }
                var var76: LevelMap;
                if (this._level == null) {
                    var76 = null;
                } else {
                    var76 = this._level.map;
                }
                var var4154: Int;
                var4154 = this.cx + 1 + this.cy * var76.wid;
                var var4157: Bool;
                if (var4154 >= var76.fastSpots.length) {
                    var4157 = false;
                } else {
                    var var4160: SpotFlags;
                    var4160 = var76.fastSpots[var4154];
                    if (var4160 != null) {
                        var var4164: Int;
                        if (31 < 0) {
                            var4164 = var4160.high;
                        } else {
                            var4164 = var4160.low;
                        }
                        var4157 = var4164 & 1 << 0 != 0;
                    } else {
                        var4157 = false;
                    }
                }
                if (var4157) {
                    this.cx += 1;
                    this.startClimbing();
                }
            }
            var var4382: Bool;
            if (!this.cd.fastCheck.exists(736100352) && !this.wallClimbing) {
                var controller19: tool.Controller.ControllerAccess;
                controller19 = this.controller;
                var var4182: Int;
                var4182 = (Main.ME.options.invertPlayerMovements ? -1 : 1);
                var movementSticks13: Array<Int>;
                movementSticks13 = controller19.getMovementSticks(true);
                var leftDeadZone14: Null<Float>;
                leftDeadZone14 = controller19.leftDeadZone;
                var var4199: Float;
                if (!controller19.manualLock && !controller19.parent.isLocked && (controller19.parent.exclusiveId == null || controller19.parent.exclusiveId == controller19.id) && !(Sys.time() < controller19.parent.suspendTimer)) {
                    var parent42: tool.Controller;
                    parent42 = controller19.parent;
                    var var4204: Int;
                    var4204 = parent42.get_bindings().primary[12];
                    var var4214: Bool;
                    if (parent42.mode & tool.Controller.ENABLE_KEY != 0 && var4204 >= 0) {
                        var4214 = hxd.Key.isDown(var4204);
                    } else {
                        var4214 = false;
                    }
                    var var4228: Bool;
                    if (!var4214) {
                        var var4218: Int;
                        var4218 = parent42.get_bindings().secondary[12];
                        if (parent42.mode & tool.Controller.ENABLE_KEY != 0 && var4218 >= 0) {
                            var4228 = hxd.Key.isDown(var4218);
                        } else {
                            var4228 = false;
                        }
                    } else {
                        var4228 = true;
                    }
                    var var4242: Bool;
                    if (!var4228) {
                        var var4232: Int;
                        var4232 = parent42.get_bindings().third[12];
                        if (parent42.mode & tool.Controller.ENABLE_KEY != 0 && var4232 >= 0) {
                            var4242 = hxd.Key.isDown(var4232);
                        } else {
                            var4242 = false;
                        }
                    } else {
                        var4242 = true;
                    }
                    if (!(!var4242 && !parent42.padIsDown(parent42.get_bindings().padA[12]) && !parent42.padIsDown(parent42.get_bindings().padB[12])) || parent42.padIsDown(parent42.get_bindings().padC[12])) {
                        var111 = -1.0 * var4182;
                        var4199 = var111;
                    } else {
                        var parent43: tool.Controller;
                        parent43 = controller19.parent;
                        var var4272: Int;
                        var4272 = parent43.get_bindings().primary[10];
                        var var4282: Bool;
                        if (parent43.mode & tool.Controller.ENABLE_KEY != 0 && var4272 >= 0) {
                            var4282 = hxd.Key.isDown(var4272);
                        } else {
                            var4282 = false;
                        }
                        var var4296: Bool;
                        if (!var4282) {
                            var var4286: Int;
                            var4286 = parent43.get_bindings().secondary[10];
                            if (parent43.mode & tool.Controller.ENABLE_KEY != 0 && var4286 >= 0) {
                                var4296 = hxd.Key.isDown(var4286);
                            } else {
                                var4296 = false;
                            }
                        } else {
                            var4296 = true;
                        }
                        var var4310: Bool;
                        if (!var4296) {
                            var var4300: Int;
                            var4300 = parent43.get_bindings().third[10];
                            if (parent43.mode & tool.Controller.ENABLE_KEY != 0 && var4300 >= 0) {
                                var4310 = hxd.Key.isDown(var4300);
                            } else {
                                var4310 = false;
                            }
                        } else {
                            var4310 = true;
                        }
                        if (!(!var4310 && !parent43.padIsDown(parent43.get_bindings().padA[10]) && !parent43.padIsDown(parent43.get_bindings().padB[10])) || parent43.padIsDown(parent43.get_bindings().padC[10])) {
                            var111 = 1.0 * var4182;
                            var4199 = var111;
                        } else {
                            if (controller19.parent.gc == null) {
                                var4199 = 0.0;
                            } else {
                                var111 = 0.0;
                                for (var4341 in movementSticks13) {
                                    var parent44: tool.Controller;
                                    parent44 = controller19.parent;
                                    var parentGc13: GamePad;
                                    parentGc13 = controller19.parent.gc;
                                    var var4348: Float;
                                    if (leftDeadZone14 == null) {
                                        var4348 = -1.0;
                                    } else {
                                        var var4349: Float;
                                        var4349 = cast(leftDeadZone14, Float);
                                        var4348 = (var4349 < 0.0 ? 0.0 : (var4349 > 1.0 ? 1.0 : var4349));
                                    }
                                    var var4376: Float;
                                    if (parentGc13.device != null) {
                                        var var4357: Int;
                                        var4357 = GamePad.MAPPING[var4341];
                                        var var4368: Float;
                                        if (var4357 > -1 && var4357 < parentGc13.device.values.length) {
                                            var device14: hxd.Pad;
                                            device14 = parentGc13.device;
                                            var4368 = parentGc13.device.values[var4357];
                                        } else {
                                            var4368 = 0.0;
                                        }
                                        var var4373: Float;
                                        if (var4348 < 0.0) {
                                            var4373 = parentGc13.deadZone;
                                        } else {
                                            var4373 = var4348;
                                        }
                                        var4376 = (-var4373 < var4368 && var4368 < var4373 ? 0.0 : var4368);
                                    } else {
                                        var4376 = 0.0;
                                    }
                                    var111 += var4376;
                                }
                                var4199 = var111 * var4182;
                            }
                        }
                    }
                } else {
                    var4199 = 0.0;
                }
                var4382 = var4199 < -0.6;
            } else {
                var4382 = false;
            }
            if (var4382) {
                var var4384: LevelMap;
                if (this._level == null) {
                    var4384 = null;
                } else {
                    var4384 = this._level.map;
                }
                var var4393: Int;
                var4393 = this.cx + -1 + this.cy * var4384.wid;
                var var4396: Bool;
                if (var4393 >= var4384.fastSpots.length) {
                    var4396 = false;
                } else {
                    var var4399: SpotFlags;
                    var4399 = var4384.fastSpots[var4393];
                    if (var4399 != null) {
                        var var4403: Int;
                        if (31 < 1) {
                            var4403 = var4399.high;
                        } else {
                            var4403 = var4399.low;
                        }
                        var4396 = var4403 & 1 << 1 != 0;
                    } else {
                        var4396 = false;
                    }
                }
                if (var4396) {
                    this.cx += -1;
                    this.cy += 2;
                    this.xr = 0.5;
                    this.yr = 0.0;
                    this.dy = 0.2;
                    var cd14: tool.Cooldown;
                    cd14 = this.cd;
                    var111 = Math.ffloor(0.15 * this.cd.baseFps * 1000.0);
                    var111 /= 1000.0;
                    var get12: tool.Cooldown.CdInst;
                    get12 = cd14.fastCheck.get(255852544);
                    if (get12 == null || !(var111 < get12.frames) || !false) {
                        if (var111 <= 0.0 && get12 != null) {
                            if (get12 != null) {
                                cd14.cdList.remove(get12);
                                get12.frames = 0.0;
                                cd14.fastCheck.remove(get12.k);
                            }
                        } else {
                            if (get12 != null) {
                                get12.frames = var111;
                            } else {
                                var cdInst8: tool.Cooldown.CdInst;
                                cdInst8 = new tool.Cooldown.CdInst(255852544, var111);
                                cd14.fastCheck.set(255852544, cdInst8);
                                cd14.cdList.push(cdInst8);
                            }
                        }
                    }
                    this.startClimbing();
                }
                var var4442: LevelMap;
                if (this._level == null) {
                    var4442 = null;
                } else {
                    var4442 = this._level.map;
                }
                var var4449: Int;
                var4449 = this.cx + this.cy * var4442.wid;
                var var4452: Bool;
                if (var4449 >= var4442.fastSpots.length) {
                    var4452 = false;
                } else {
                    var var4455: SpotFlags;
                    var4455 = var4442.fastSpots[var4449];
                    if (var4455 != null) {
                        var var4459: Int;
                        if (31 < 1) {
                            var4459 = var4455.high;
                        } else {
                            var4459 = var4455.low;
                        }
                        var4452 = var4459 & 1 << 1 != 0;
                    } else {
                        var4452 = false;
                    }
                }
                if (var4452) {
                    this.cx += 0;
                    this.cy += 2;
                    this.xr = 0.5;
                    this.yr = 0.0;
                    this.dy = 0.2;
                    var cd15: tool.Cooldown;
                    cd15 = this.cd;
                    var111 = Math.ffloor(0.15 * this.cd.baseFps * 1000.0);
                    var111 /= 1000.0;
                    var get13: tool.Cooldown.CdInst;
                    get13 = cd15.fastCheck.get(255852544);
                    if (get13 == null || !(var111 < get13.frames) || !false) {
                        if (var111 <= 0.0 && get13 != null) {
                            if (get13 != null) {
                                cd15.cdList.remove(get13);
                                get13.frames = 0.0;
                                cd15.fastCheck.remove(get13.k);
                            }
                        } else {
                            if (get13 != null) {
                                get13.frames = var111;
                            } else {
                                var cdInst9: tool.Cooldown.CdInst;
                                cdInst9 = new tool.Cooldown.CdInst(255852544, var111);
                                cd15.fastCheck.set(255852544, cdInst9);
                                cd15.cdList.push(cdInst9);
                            }
                        }
                    }
                    this.startClimbing();
                }
                var var4498: LevelMap;
                if (this._level == null) {
                    var4498 = null;
                } else {
                    var4498 = this._level.map;
                }
                var var4507: Int;
                var4507 = this.cx + 1 + this.cy * var4498.wid;
                var var4510: Bool;
                if (var4507 >= var4498.fastSpots.length) {
                    var4510 = false;
                } else {
                    var var4513: SpotFlags;
                    var4513 = var4498.fastSpots[var4507];
                    if (var4513 != null) {
                        var var4517: Int;
                        if (31 < 1) {
                            var4517 = var4513.high;
                        } else {
                            var4517 = var4513.low;
                        }
                        var4510 = var4517 & 1 << 1 != 0;
                    } else {
                        var4510 = false;
                    }
                }
                if (var4510) {
                    this.cx += 1;
                    this.cy += 2;
                    this.xr = 0.5;
                    this.yr = 0.0;
                    this.dy = 0.2;
                    var cd16: tool.Cooldown;
                    cd16 = this.cd;
                    var111 = Math.ffloor(0.15 * this.cd.baseFps * 1000.0);
                    var111 /= 1000.0;
                    var get14: tool.Cooldown.CdInst;
                    get14 = cd16.fastCheck.get(255852544);
                    if (get14 == null || !(var111 < get14.frames) || !false) {
                        if (var111 <= 0.0 && get14 != null) {
                            if (get14 != null) {
                                cd16.cdList.remove(get14);
                                get14.frames = 0.0;
                                cd16.fastCheck.remove(get14.k);
                            }
                        } else {
                            if (get14 != null) {
                                get14.frames = var111;
                            } else {
                                var cdInst10: tool.Cooldown.CdInst;
                                cdInst10 = new tool.Cooldown.CdInst(255852544, var111);
                                cd16.fastCheck.set(255852544, cdInst10);
                                cd16.cdList.push(cdInst10);
                            }
                        }
                    }
                    this.startClimbing();
                }
            }
            var var4569: Bool;
            if (this.wallClimbing) {
                var var4557: LevelMap;
                if (this._level == null) {
                    var4557 = null;
                } else {
                    var4557 = this._level.map;
                }
                var var4566: Int;
                var4566 = this.cx + (this.cy - 2) * var4557.wid;
                if (var4566 >= var4557.fastSpots.length) {
                    var4569 = false;
                } else {
                    var var4572: SpotFlags;
                    var4572 = var4557.fastSpots[var4566];
                    if (var4572 != null) {
                        var var4576: Int;
                        if (31 < 1) {
                            var4576 = var4572.high;
                        } else {
                            var4576 = var4572.low;
                        }
                        var4569 = var4576 & 1 << 1 != 0;
                    } else {
                        var4569 = false;
                    }
                }
            } else {
                var4569 = false;
            }
            var var4785: Bool;
            if (var4569) {
                var controller20: tool.Controller.ControllerAccess;
                controller20 = this.controller;
                var var4586: Int;
                var4586 = (Main.ME.options.invertPlayerMovements ? -1 : 1);
                var movementSticks14: Array<Int>;
                movementSticks14 = controller20.getMovementSticks(true);
                var leftDeadZone15: Null<Float>;
                leftDeadZone15 = controller20.leftDeadZone;
                var var4603: Float;
                if (!controller20.manualLock && !controller20.parent.isLocked && (controller20.parent.exclusiveId == null || controller20.parent.exclusiveId == controller20.id) && !(Sys.time() < controller20.parent.suspendTimer)) {
                    var parent45: tool.Controller;
                    parent45 = controller20.parent;
                    var var4608: Int;
                    var4608 = parent45.get_bindings().primary[12];
                    var var4618: Bool;
                    if (parent45.mode & tool.Controller.ENABLE_KEY != 0 && var4608 >= 0) {
                        var4618 = hxd.Key.isDown(var4608);
                    } else {
                        var4618 = false;
                    }
                    var var4632: Bool;
                    if (!var4618) {
                        var var4622: Int;
                        var4622 = parent45.get_bindings().secondary[12];
                        if (parent45.mode & tool.Controller.ENABLE_KEY != 0 && var4622 >= 0) {
                            var4632 = hxd.Key.isDown(var4622);
                        } else {
                            var4632 = false;
                        }
                    } else {
                        var4632 = true;
                    }
                    var var4646: Bool;
                    if (!var4632) {
                        var var4636: Int;
                        var4636 = parent45.get_bindings().third[12];
                        if (parent45.mode & tool.Controller.ENABLE_KEY != 0 && var4636 >= 0) {
                            var4646 = hxd.Key.isDown(var4636);
                        } else {
                            var4646 = false;
                        }
                    } else {
                        var4646 = true;
                    }
                    if (!(!var4646 && !parent45.padIsDown(parent45.get_bindings().padA[12]) && !parent45.padIsDown(parent45.get_bindings().padB[12])) || parent45.padIsDown(parent45.get_bindings().padC[12])) {
                        var111 = -1.0 * var4586;
                        var4603 = var111;
                    } else {
                        var parent46: tool.Controller;
                        parent46 = controller20.parent;
                        var var4676: Int;
                        var4676 = parent46.get_bindings().primary[10];
                        var var4686: Bool;
                        if (parent46.mode & tool.Controller.ENABLE_KEY != 0 && var4676 >= 0) {
                            var4686 = hxd.Key.isDown(var4676);
                        } else {
                            var4686 = false;
                        }
                        var var4700: Bool;
                        if (!var4686) {
                            var var4690: Int;
                            var4690 = parent46.get_bindings().secondary[10];
                            if (parent46.mode & tool.Controller.ENABLE_KEY != 0 && var4690 >= 0) {
                                var4700 = hxd.Key.isDown(var4690);
                            } else {
                                var4700 = false;
                            }
                        } else {
                            var4700 = true;
                        }
                        var var133: Bool;
                        if (!var4700) {
                            var var4704: Int;
                            var4704 = parent46.get_bindings().third[10];
                            if (parent46.mode & tool.Controller.ENABLE_KEY != 0 && var4704 >= 0) {
                                var133 = hxd.Key.isDown(var4704);
                            } else {
                                var133 = false;
                            }
                        } else {
                            var133 = true;
                        }
                        if (!(!var133 && !parent46.padIsDown(parent46.get_bindings().padA[10]) && !parent46.padIsDown(parent46.get_bindings().padB[10])) || parent46.padIsDown(parent46.get_bindings().padC[10])) {
                            var111 = 1.0 * var4586;
                            var4603 = var111;
                        } else {
                            if (controller20.parent.gc == null) {
                                var4603 = 0.0;
                            } else {
                                var111 = 0.0;
                                for (var4744 in movementSticks14) {
                                    var parent47: tool.Controller;
                                    parent47 = controller20.parent;
                                    var parentGc14: GamePad;
                                    parentGc14 = controller20.parent.gc;
                                    var var4751: Float;
                                    if (leftDeadZone15 == null) {
                                        var4751 = -1.0;
                                    } else {
                                        var var4752: Float;
                                        var4752 = cast(leftDeadZone15, Float);
                                        var4751 = (var4752 < 0.0 ? 0.0 : (var4752 > 1.0 ? 1.0 : var4752));
                                    }
                                    var var4779: Float;
                                    if (parentGc14.device != null) {
                                        var var4760: Int;
                                        var4760 = GamePad.MAPPING[var4744];
                                        var var4771: Float;
                                        if (var4760 > -1 && var4760 < parentGc14.device.values.length) {
                                            var device15: hxd.Pad;
                                            device15 = parentGc14.device;
                                            var4771 = parentGc14.device.values[var4760];
                                        } else {
                                            var4771 = 0.0;
                                        }
                                        var var4776: Float;
                                        if (var4751 < 0.0) {
                                            var4776 = parentGc14.deadZone;
                                        } else {
                                            var4776 = var4751;
                                        }
                                        var4779 = (-var4776 < var4771 && var4771 < var4776 ? 0.0 : var4771);
                                    } else {
                                        var4779 = 0.0;
                                    }
                                    var111 += var4779;
                                }
                                var4603 = var111 * var4586;
                            }
                        }
                    }
                } else {
                    var4603 = 0.0;
                }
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
                var var4793: LevelMap;
                if (this._level == null) {
                    var4793 = null;
                } else {
                    var4793 = this._level.map;
                }
                var var4800: Int;
                var4800 = this.cx + this.cy * var4793.wid;
                if (var4800 >= var4793.fastSpots.length) {
                    var4803 = false;
                } else {
                    var var4806: SpotFlags;
                    var4806 = var4793.fastSpots[var4800];
                    if (var4806 != null) {
                        var var4810: Int;
                        if (31 < 0) {
                            var4810 = var4806.high;
                        } else {
                            var4810 = var4806.low;
                        }
                        var4803 = var4810 & 1 << 0 != 0;
                    } else {
                        var4803 = false;
                    }
                }
            } else {
                var4803 = false;
            }
            if (var4803) {
                this.xr = 0.5;
            }
            if (this.wallClimbing) {
                var var4818: LevelMap;
                if (this._level == null) {
                    var4818 = null;
                } else {
                    var4818 = this._level.map;
                }
                var cx16: Int;
                cx16 = this.cx;
                var var4823: Int;
                var4823 = this.cy - 1;
                var var4878: Bool;
                if (!(cx16 < 0 || cx16 >= var4818.wid || var4823 < 0 || var4823 >= var4818.hei || var4818.collisions[cx16 + var4823 * var4818.wid] & 1 != 0)) {
                    var var4842: LevelMap;
                    if (this._level == null) {
                        var4842 = null;
                    } else {
                        var4842 = this._level.map;
                    }
                    var var4846: Int;
                    var4846 = this.cx + this.dir;
                    var var4849: Int;
                    var4849 = this.cy - 1;
                    if (!(var4846 < 0 || var4846 >= var4842.wid || var4849 < 0 || var4849 >= var4842.hei || var4842.collisions[var4846 + var4849 * var4842.wid] & 1 != 0)) {
                        var var4868: LevelMap;
                        if (this._level == null) {
                            var4868 = null;
                        } else {
                            var4868 = this._level.map;
                        }
                        var var4875: Int;
                        var4875 = this.cx + this.cy * var4868.wid;
                        if (var4875 >= var4868.fastSpots.length) {
                            var4878 = false;
                        } else {
                            var var4881: SpotFlags;
                            var4881 = var4868.fastSpots[var4875];
                            if (var4881 != null) {
                                var var4885: Int;
                                if (31 < 0) {
                                    var4885 = var4881.high;
                                } else {
                                    var4885 = var4881.low;
                                }
                                var4878 = var4885 & 1 << 0 != 0;
                            } else {
                                var4878 = false;
                            }
                        }
                    } else {
                        var4878 = true;
                    }
                } else {
                    var4878 = false;
                }
                if (var4878) {
                    var controller21: tool.Controller.ControllerAccess;
                    controller21 = this.controller;
                    var var4895: Int;
                    var4895 = (Main.ME.options.invertPlayerMovements ? -1 : 1);
                    var movementSticks15: Array<Int>;
                    movementSticks15 = controller21.getMovementSticks(true);
                    var leftDeadZone16: Null<Float>;
                    leftDeadZone16 = controller21.leftDeadZone;
                    var var4912: Float;
                    if (!controller21.manualLock && !controller21.parent.isLocked && (controller21.parent.exclusiveId == null || controller21.parent.exclusiveId == controller21.id) && !(Sys.time() < controller21.parent.suspendTimer)) {
                        var parent48: tool.Controller;
                        parent48 = controller21.parent;
                        var var4917: Int;
                        var4917 = parent48.get_bindings().primary[12];
                        var var4927: Bool;
                        if (parent48.mode & tool.Controller.ENABLE_KEY != 0 && var4917 >= 0) {
                            var4927 = hxd.Key.isDown(var4917);
                        } else {
                            var4927 = false;
                        }
                        var var4941: Bool;
                        if (!var4927) {
                            var var4931: Int;
                            var4931 = parent48.get_bindings().secondary[12];
                            if (parent48.mode & tool.Controller.ENABLE_KEY != 0 && var4931 >= 0) {
                                var4941 = hxd.Key.isDown(var4931);
                            } else {
                                var4941 = false;
                            }
                        } else {
                            var4941 = true;
                        }
                        var var134: Bool;
                        if (!var4941) {
                            var var4945: Int;
                            var4945 = parent48.get_bindings().third[12];
                            if (parent48.mode & tool.Controller.ENABLE_KEY != 0 && var4945 >= 0) {
                                var134 = hxd.Key.isDown(var4945);
                            } else {
                                var134 = false;
                            }
                        } else {
                            var134 = true;
                        }
                        if (!(!var134 && !parent48.padIsDown(parent48.get_bindings().padA[12]) && !parent48.padIsDown(parent48.get_bindings().padB[12])) || parent48.padIsDown(parent48.get_bindings().padC[12])) {
                            var111 = -1.0 * var4895;
                            var4912 = var111;
                        } else {
                            var parent49: tool.Controller;
                            parent49 = controller21.parent;
                            var var4984: Int;
                            var4984 = parent49.get_bindings().primary[10];
                            var var4994: Bool;
                            if (parent49.mode & tool.Controller.ENABLE_KEY != 0 && var4984 >= 0) {
                                var4994 = hxd.Key.isDown(var4984);
                            } else {
                                var4994 = false;
                            }
                            var var135: Bool;
                            if (!var4994) {
                                var var4998: Int;
                                var4998 = parent49.get_bindings().secondary[10];
                                if (parent49.mode & tool.Controller.ENABLE_KEY != 0 && var4998 >= 0) {
                                    var135 = hxd.Key.isDown(var4998);
                                } else {
                                    var135 = false;
                                }
                            } else {
                                var135 = true;
                            }
                            var var136: Bool;
                            if (!var135) {
                                var var5011: Int;
                                var5011 = parent49.get_bindings().third[10];
                                if (parent49.mode & tool.Controller.ENABLE_KEY != 0 && var5011 >= 0) {
                                    var136 = hxd.Key.isDown(var5011);
                                } else {
                                    var136 = false;
                                }
                            } else {
                                var136 = true;
                            }
                            if (!(!var136 && !parent49.padIsDown(parent49.get_bindings().padA[10]) && !parent49.padIsDown(parent49.get_bindings().padB[10])) || parent49.padIsDown(parent49.get_bindings().padC[10])) {
                                var111 = 1.0 * var4895;
                                var4912 = var111;
                            } else {
                                if (controller21.parent.gc == null) {
                                    var4912 = 0.0;
                                } else {
                                    var111 = 0.0;
                                    for (var5051 in movementSticks15) {
                                        var parent50: tool.Controller;
                                        parent50 = controller21.parent;
                                        var parentGc15: GamePad;
                                        parentGc15 = controller21.parent.gc;
                                        var var5058: Float;
                                        if (leftDeadZone16 == null) {
                                            var5058 = -1.0;
                                        } else {
                                            var var5059: Float;
                                            var5059 = cast(leftDeadZone16, Float);
                                            var5058 = (var5059 < 0.0 ? 0.0 : (var5059 > 1.0 ? 1.0 : var5059));
                                        }
                                        var var5086: Float;
                                        if (parentGc15.device != null) {
                                            var var5067: Int;
                                            var5067 = GamePad.MAPPING[var5051];
                                            var var5078: Float;
                                            if (var5067 > -1 && var5067 < parentGc15.device.values.length) {
                                                var device16: hxd.Pad;
                                                device16 = parentGc15.device;
                                                var5078 = parentGc15.device.values[var5067];
                                            } else {
                                                var5078 = 0.0;
                                            }
                                            var var5083: Float;
                                            if (var5058 < 0.0) {
                                                var5083 = parentGc15.deadZone;
                                            } else {
                                                var5083 = var5058;
                                            }
                                            var5086 = (-var5083 < var5078 && var5078 < var5083 ? 0.0 : var5078);
                                        } else {
                                            var5086 = 0.0;
                                        }
                                        var111 += var5086;
                                    }
                                    var4912 = var111 * var4895;
                                }
                            }
                        }
                    } else {
                        var4912 = 0.0;
                    }
                    if (var4912 > 0.0) {
                        var controller22: tool.Controller.ControllerAccess;
                        controller22 = this.controller;
                        var var5097: Int;
                        var5097 = (Main.ME.options.invertPlayerMovements ? -1 : 1);
                        var movementSticks16: Array<Int>;
                        movementSticks16 = controller22.getMovementSticks(true);
                        var leftDeadZone17: Null<Float>;
                        leftDeadZone17 = controller22.leftDeadZone;
                        if (!controller22.manualLock && !controller22.parent.isLocked && (controller22.parent.exclusiveId == null || controller22.parent.exclusiveId == controller22.id) && !(Sys.time() < controller22.parent.suspendTimer)) {
                            var parent51: tool.Controller;
                            parent51 = controller22.parent;
                            var var5119: Int;
                            var5119 = parent51.get_bindings().primary[12];
                            var var5129: Bool;
                            if (parent51.mode & tool.Controller.ENABLE_KEY != 0 && var5119 >= 0) {
                                var5129 = hxd.Key.isDown(var5119);
                            } else {
                                var5129 = false;
                            }
                            var var5143: Bool;
                            if (!var5129) {
                                var var5133: Int;
                                var5133 = parent51.get_bindings().secondary[12];
                                if (parent51.mode & tool.Controller.ENABLE_KEY != 0 && var5133 >= 0) {
                                    var5143 = hxd.Key.isDown(var5133);
                                } else {
                                    var5143 = false;
                                }
                            } else {
                                var5143 = true;
                            }
                            var var5157: Bool;
                            if (!var5143) {
                                var var5147: Int;
                                var5147 = parent51.get_bindings().third[12];
                                if (parent51.mode & tool.Controller.ENABLE_KEY != 0 && var5147 >= 0) {
                                    var5157 = hxd.Key.isDown(var5147);
                                } else {
                                    var5157 = false;
                                }
                            } else {
                                var5157 = true;
                            }
                            if (!(!var5157 && !parent51.padIsDown(parent51.get_bindings().padA[12]) && !parent51.padIsDown(parent51.get_bindings().padB[12])) || parent51.padIsDown(parent51.get_bindings().padC[12])) {
                                var111 = -1.0 * var5097;
                            } else {
                                var parent52: tool.Controller;
                                parent52 = controller22.parent;
                                var var5189: Int;
                                var5189 = parent52.get_bindings().primary[10];
                                var var5199: Bool;
                                if (parent52.mode & tool.Controller.ENABLE_KEY != 0 && var5189 >= 0) {
                                    var5199 = hxd.Key.isDown(var5189);
                                } else {
                                    var5199 = false;
                                }
                                var var5213: Bool;
                                if (!var5199) {
                                    var var5203: Int;
                                    var5203 = parent52.get_bindings().secondary[10];
                                    if (parent52.mode & tool.Controller.ENABLE_KEY != 0 && var5203 >= 0) {
                                        var5213 = hxd.Key.isDown(var5203);
                                    } else {
                                        var5213 = false;
                                    }
                                } else {
                                    var5213 = true;
                                }
                                var var5227: Bool;
                                if (!var5213) {
                                    var var5217: Int;
                                    var5217 = parent52.get_bindings().third[10];
                                    if (parent52.mode & tool.Controller.ENABLE_KEY != 0 && var5217 >= 0) {
                                        var5227 = hxd.Key.isDown(var5217);
                                    } else {
                                        var5227 = false;
                                    }
                                } else {
                                    var5227 = true;
                                }
                                if (!(!var5227 && !parent52.padIsDown(parent52.get_bindings().padA[10]) && !parent52.padIsDown(parent52.get_bindings().padB[10])) || parent52.padIsDown(parent52.get_bindings().padC[10])) {
                                    var111 = 1.0 * var5097;
                                } else {
                                    if (controller22.parent.gc == null) {
                                        var111 = 0.0;
                                    } else {
                                        var var5258: Float;
                                        var5258 = 0.0;
                                        for (var5262 in movementSticks16) {
                                            var parent53: tool.Controller;
                                            parent53 = controller22.parent;
                                            var parentGc16: GamePad;
                                            parentGc16 = controller22.parent.gc;
                                            var var5269: Float;
                                            if (leftDeadZone17 == null) {
                                                var5269 = -1.0;
                                            } else {
                                                var var5270: Float;
                                                var5270 = cast(leftDeadZone17, Float);
                                                var5269 = (var5270 < 0.0 ? 0.0 : (var5270 > 1.0 ? 1.0 : var5270));
                                            }
                                            var var5296: Float;
                                            if (parentGc16.device != null) {
                                                var var5278: Int;
                                                var5278 = GamePad.MAPPING[var5262];
                                                var var5289: Float;
                                                if (var5278 > -1 && var5278 < parentGc16.device.values.length) {
                                                    var device17: hxd.Pad;
                                                    device17 = parentGc16.device;
                                                    var5289 = parentGc16.device.values[var5278];
                                                } else {
                                                    var5289 = 0.0;
                                                }
                                                var var5294: Float;
                                                if (var5269 < 0.0) {
                                                    var5294 = parentGc16.deadZone;
                                                } else {
                                                    var5294 = var5269;
                                                }
                                                var5296 = (-var5294 < var5289 && var5289 < var5294 ? 0.0 : var5289);
                                            } else {
                                                var5296 = 0.0;
                                            }
                                            var5258 += var5296;
                                        }
                                        var111 = var5258 * var5097;
                                    }
                                }
                            }
                        } else {
                            var111 = 0.0;
                        }
                        this.frameClimbSpeed = -(var111 < 0.0 ? -var111 : var111);
                    } else {
                        var var5516: Bool;
                        if (this.dir == 1) {
                            var controller23: tool.Controller.ControllerAccess;
                            controller23 = this.controller;
                            var var5311: Int;
                            var5311 = (Main.ME.options.invertPlayerMovements ? -1 : 1);
                            var movementSticks17: Array<Int>;
                            movementSticks17 = controller23.getMovementSticks(null);
                            var leftDeadZone18: Null<Float>;
                            leftDeadZone18 = controller23.leftDeadZone;
                            if (!controller23.manualLock && !controller23.parent.isLocked && (controller23.parent.exclusiveId == null || controller23.parent.exclusiveId == controller23.id) && !(Sys.time() < controller23.parent.suspendTimer)) {
                                var parent54: tool.Controller;
                                parent54 = controller23.parent;
                                var var5332: Int;
                                var5332 = parent54.get_bindings().primary[11];
                                var var5342: Bool;
                                if (parent54.mode & tool.Controller.ENABLE_KEY != 0 && var5332 >= 0) {
                                    var5342 = hxd.Key.isDown(var5332);
                                } else {
                                    var5342 = false;
                                }
                                var var5356: Bool;
                                if (!var5342) {
                                    var var5346: Int;
                                    var5346 = parent54.get_bindings().secondary[11];
                                    if (parent54.mode & tool.Controller.ENABLE_KEY != 0 && var5346 >= 0) {
                                        var5356 = hxd.Key.isDown(var5346);
                                    } else {
                                        var5356 = false;
                                    }
                                } else {
                                    var5356 = true;
                                }
                                var var5370: Bool;
                                if (!var5356) {
                                    var var5360: Int;
                                    var5360 = parent54.get_bindings().third[11];
                                    if (parent54.mode & tool.Controller.ENABLE_KEY != 0 && var5360 >= 0) {
                                        var5370 = hxd.Key.isDown(var5360);
                                    } else {
                                        var5370 = false;
                                    }
                                } else {
                                    var5370 = true;
                                }
                                if (!(!var5370 && !parent54.padIsDown(parent54.get_bindings().padA[11]) && !parent54.padIsDown(parent54.get_bindings().padB[11])) || parent54.padIsDown(parent54.get_bindings().padC[11])) {
                                    var111 = -1.0 * var5311;
                                } else {
                                    var parent55: tool.Controller;
                                    parent55 = controller23.parent;
                                    var var5402: Int;
                                    var5402 = parent55.get_bindings().primary[13];
                                    var var5412: Bool;
                                    if (parent55.mode & tool.Controller.ENABLE_KEY != 0 && var5402 >= 0) {
                                        var5412 = hxd.Key.isDown(var5402);
                                    } else {
                                        var5412 = false;
                                    }
                                    var var5426: Bool;
                                    if (!var5412) {
                                        var var5416: Int;
                                        var5416 = parent55.get_bindings().secondary[13];
                                        if (parent55.mode & tool.Controller.ENABLE_KEY != 0 && var5416 >= 0) {
                                            var5426 = hxd.Key.isDown(var5416);
                                        } else {
                                            var5426 = false;
                                        }
                                    } else {
                                        var5426 = true;
                                    }
                                    var var5440: Bool;
                                    if (!var5426) {
                                        var var5430: Int;
                                        var5430 = parent55.get_bindings().third[13];
                                        if (parent55.mode & tool.Controller.ENABLE_KEY != 0 && var5430 >= 0) {
                                            var5440 = hxd.Key.isDown(var5430);
                                        } else {
                                            var5440 = false;
                                        }
                                    } else {
                                        var5440 = true;
                                    }
                                    if (!(!var5440 && !parent55.padIsDown(parent55.get_bindings().padA[13]) && !parent55.padIsDown(parent55.get_bindings().padB[13])) || parent55.padIsDown(parent55.get_bindings().padC[13])) {
                                        var111 = 1.0 * var5311;
                                    } else {
                                        if (controller23.parent.gc == null) {
                                            var111 = 0.0;
                                        } else {
                                            var var5471: Float;
                                            var5471 = 0.0;
                                            for (var5475 in movementSticks17) {
                                                var parent56: tool.Controller;
                                                parent56 = controller23.parent;
                                                var parentGc17: GamePad;
                                                parentGc17 = controller23.parent.gc;
                                                var var5482: Float;
                                                if (leftDeadZone18 == null) {
                                                    var5482 = -1.0;
                                                } else {
                                                    var var5483: Float;
                                                    var5483 = cast(leftDeadZone18, Float);
                                                    var5482 = (var5483 < 0.0 ? 0.0 : (var5483 > 1.0 ? 1.0 : var5483));
                                                }
                                                var var5510: Float;
                                                if (parentGc17.device != null) {
                                                    var var5491: Int;
                                                    var5491 = GamePad.MAPPING[var5475];
                                                    var var5502: Float;
                                                    if (var5491 > -1 && var5491 < parentGc17.device.values.length) {
                                                        var device18: hxd.Pad;
                                                        device18 = parentGc17.device;
                                                        var5502 = parentGc17.device.values[var5491];
                                                    } else {
                                                        var5502 = 0.0;
                                                    }
                                                    var var5507: Float;
                                                    if (var5482 < 0.0) {
                                                        var5507 = parentGc17.deadZone;
                                                    } else {
                                                        var5507 = var5482;
                                                    }
                                                    var5510 = (-var5507 < var5502 && var5502 < var5507 ? 0.0 : var5502);
                                                } else {
                                                    var5510 = 0.0;
                                                }
                                                var5471 += var5510;
                                            }
                                            var111 = var5471 * var5311;
                                        }
                                    }
                                }
                            } else {
                                var111 = 0.0;
                            }
                            var5516 = var111 > 0.0;
                        } else {
                            var5516 = false;
                        }
                        var var5728: Bool;
                        if (!var5516) {
                            if (this.dir == -1) {
                                var controller24: tool.Controller.ControllerAccess;
                                controller24 = this.controller;
                                var var5524: Int;
                                var5524 = (Main.ME.options.invertPlayerMovements ? -1 : 1);
                                var movementSticks18: Array<Int>;
                                movementSticks18 = controller24.getMovementSticks(null);
                                var leftDeadZone19: Null<Float>;
                                leftDeadZone19 = controller24.leftDeadZone;
                                if (!controller24.manualLock && !controller24.parent.isLocked && (controller24.parent.exclusiveId == null || controller24.parent.exclusiveId == controller24.id) && !(Sys.time() < controller24.parent.suspendTimer)) {
                                    var parent57: tool.Controller;
                                    parent57 = controller24.parent;
                                    var var5545: Int;
                                    var5545 = parent57.get_bindings().primary[11];
                                    var var5555: Bool;
                                    if (parent57.mode & tool.Controller.ENABLE_KEY != 0 && var5545 >= 0) {
                                        var5555 = hxd.Key.isDown(var5545);
                                    } else {
                                        var5555 = false;
                                    }
                                    var var5569: Bool;
                                    if (!var5555) {
                                        var var5559: Int;
                                        var5559 = parent57.get_bindings().secondary[11];
                                        if (parent57.mode & tool.Controller.ENABLE_KEY != 0 && var5559 >= 0) {
                                            var5569 = hxd.Key.isDown(var5559);
                                        } else {
                                            var5569 = false;
                                        }
                                    } else {
                                        var5569 = true;
                                    }
                                    var var5583: Bool;
                                    if (!var5569) {
                                        var var5573: Int;
                                        var5573 = parent57.get_bindings().third[11];
                                        if (parent57.mode & tool.Controller.ENABLE_KEY != 0 && var5573 >= 0) {
                                            var5583 = hxd.Key.isDown(var5573);
                                        } else {
                                            var5583 = false;
                                        }
                                    } else {
                                        var5583 = true;
                                    }
                                    if (!(!var5583 && !parent57.padIsDown(parent57.get_bindings().padA[11]) && !parent57.padIsDown(parent57.get_bindings().padB[11])) || parent57.padIsDown(parent57.get_bindings().padC[11])) {
                                        var111 = -1.0 * var5524;
                                    } else {
                                        var parent58: tool.Controller;
                                        parent58 = controller24.parent;
                                        var var5615: Int;
                                        var5615 = parent58.get_bindings().primary[13];
                                        var var5625: Bool;
                                        if (parent58.mode & tool.Controller.ENABLE_KEY != 0 && var5615 >= 0) {
                                            var5625 = hxd.Key.isDown(var5615);
                                        } else {
                                            var5625 = false;
                                        }
                                        var var5639: Bool;
                                        if (!var5625) {
                                            var var5629: Int;
                                            var5629 = parent58.get_bindings().secondary[13];
                                            if (parent58.mode & tool.Controller.ENABLE_KEY != 0 && var5629 >= 0) {
                                                var5639 = hxd.Key.isDown(var5629);
                                            } else {
                                                var5639 = false;
                                            }
                                        } else {
                                            var5639 = true;
                                        }
                                        var var138: Bool;
                                        if (!var5639) {
                                            var var5643: Int;
                                            var5643 = parent58.get_bindings().third[13];
                                            if (parent58.mode & tool.Controller.ENABLE_KEY != 0 && var5643 >= 0) {
                                                var138 = hxd.Key.isDown(var5643);
                                            } else {
                                                var138 = false;
                                            }
                                        } else {
                                            var138 = true;
                                        }
                                        if (!(!var138 && !parent58.padIsDown(parent58.get_bindings().padA[13]) && !parent58.padIsDown(parent58.get_bindings().padB[13])) || parent58.padIsDown(parent58.get_bindings().padC[13])) {
                                            var111 = 1.0 * var5524;
                                        } else {
                                            if (controller24.parent.gc == null) {
                                                var111 = 0.0;
                                            } else {
                                                var var5683: Float;
                                                var5683 = 0.0;
                                                for (var5687 in movementSticks18) {
                                                    var parent59: tool.Controller;
                                                    parent59 = controller24.parent;
                                                    var parentGc18: GamePad;
                                                    parentGc18 = controller24.parent.gc;
                                                    var var5694: Float;
                                                    if (leftDeadZone19 == null) {
                                                        var5694 = -1.0;
                                                    } else {
                                                        var var5695: Float;
                                                        var5695 = cast(leftDeadZone19, Float);
                                                        var5694 = (var5695 < 0.0 ? 0.0 : (var5695 > 1.0 ? 1.0 : var5695));
                                                    }
                                                    var var5722: Float;
                                                    if (parentGc18.device != null) {
                                                        var var5703: Int;
                                                        var5703 = GamePad.MAPPING[var5687];
                                                        var var5714: Float;
                                                        if (var5703 > -1 && var5703 < parentGc18.device.values.length) {
                                                            var device19: hxd.Pad;
                                                            device19 = parentGc18.device;
                                                            var5714 = parentGc18.device.values[var5703];
                                                        } else {
                                                            var5714 = 0.0;
                                                        }
                                                        var var5719: Float;
                                                        if (var5694 < 0.0) {
                                                            var5719 = parentGc18.deadZone;
                                                        } else {
                                                            var5719 = var5694;
                                                        }
                                                        var5722 = (-var5719 < var5714 && var5714 < var5719 ? 0.0 : var5714);
                                                    } else {
                                                        var5722 = 0.0;
                                                    }
                                                    var5683 += var5722;
                                                }
                                                var111 = var5683 * var5524;
                                            }
                                        }
                                    }
                                } else {
                                    var111 = 0.0;
                                }
                                var5728 = var111 < 0.0;
                            } else {
                                var5728 = false;
                            }
                        } else {
                            var5728 = true;
                        }
                        if (var5728) {
                            var controller25: tool.Controller.ControllerAccess;
                            controller25 = this.controller;
                            var var5734: Int;
                            var5734 = (Main.ME.options.invertPlayerMovements ? -1 : 1);
                            var movementSticks19: Array<Int>;
                            movementSticks19 = controller25.getMovementSticks(null);
                            var leftDeadZone20: Null<Float>;
                            leftDeadZone20 = controller25.leftDeadZone;
                            if (!controller25.manualLock && !controller25.parent.isLocked && (controller25.parent.exclusiveId == null || controller25.parent.exclusiveId == controller25.id) && !(Sys.time() < controller25.parent.suspendTimer)) {
                                var parent60: tool.Controller;
                                parent60 = controller25.parent;
                                var var5755: Int;
                                var5755 = parent60.get_bindings().primary[11];
                                var var5765: Bool;
                                if (parent60.mode & tool.Controller.ENABLE_KEY != 0 && var5755 >= 0) {
                                    var5765 = hxd.Key.isDown(var5755);
                                } else {
                                    var5765 = false;
                                }
                                var var5779: Bool;
                                if (!var5765) {
                                    var var5769: Int;
                                    var5769 = parent60.get_bindings().secondary[11];
                                    if (parent60.mode & tool.Controller.ENABLE_KEY != 0 && var5769 >= 0) {
                                        var5779 = hxd.Key.isDown(var5769);
                                    } else {
                                        var5779 = false;
                                    }
                                } else {
                                    var5779 = true;
                                }
                                var var5793: Bool;
                                if (!var5779) {
                                    var var5783: Int;
                                    var5783 = parent60.get_bindings().third[11];
                                    if (parent60.mode & tool.Controller.ENABLE_KEY != 0 && var5783 >= 0) {
                                        var5793 = hxd.Key.isDown(var5783);
                                    } else {
                                        var5793 = false;
                                    }
                                } else {
                                    var5793 = true;
                                }
                                if (!(!var5793 && !parent60.padIsDown(parent60.get_bindings().padA[11]) && !parent60.padIsDown(parent60.get_bindings().padB[11])) || parent60.padIsDown(parent60.get_bindings().padC[11])) {
                                    var111 = -1.0 * var5734;
                                } else {
                                    var parent61: tool.Controller;
                                    parent61 = controller25.parent;
                                    var var5825: Int;
                                    var5825 = parent61.get_bindings().primary[13];
                                    var var5835: Bool;
                                    if (parent61.mode & tool.Controller.ENABLE_KEY != 0 && var5825 >= 0) {
                                        var5835 = hxd.Key.isDown(var5825);
                                    } else {
                                        var5835 = false;
                                    }
                                    var var5849: Bool;
                                    if (!var5835) {
                                        var var5839: Int;
                                        var5839 = parent61.get_bindings().secondary[13];
                                        if (parent61.mode & tool.Controller.ENABLE_KEY != 0 && var5839 >= 0) {
                                            var5849 = hxd.Key.isDown(var5839);
                                        } else {
                                            var5849 = false;
                                        }
                                    } else {
                                        var5849 = true;
                                    }
                                    var var139: Bool;
                                    if (!var5849) {
                                        var var5853: Int;
                                        var5853 = parent61.get_bindings().third[13];
                                        if (parent61.mode & tool.Controller.ENABLE_KEY != 0 && var5853 >= 0) {
                                            var139 = hxd.Key.isDown(var5853);
                                        } else {
                                            var139 = false;
                                        }
                                    } else {
                                        var139 = true;
                                    }
                                    if (!(!var139 && !parent61.padIsDown(parent61.get_bindings().padA[13]) && !parent61.padIsDown(parent61.get_bindings().padB[13])) || parent61.padIsDown(parent61.get_bindings().padC[13])) {
                                        var111 = 1.0 * var5734;
                                    } else {
                                        if (controller25.parent.gc == null) {
                                            var111 = 0.0;
                                        } else {
                                            var var5893: Float;
                                            var5893 = 0.0;
                                            for (var5897 in movementSticks19) {
                                                var parent62: tool.Controller;
                                                parent62 = controller25.parent;
                                                var parentGc19: GamePad;
                                                parentGc19 = controller25.parent.gc;
                                                var var5904: Float;
                                                if (leftDeadZone20 == null) {
                                                    var5904 = -1.0;
                                                } else {
                                                    var var5905: Float;
                                                    var5905 = cast(leftDeadZone20, Float);
                                                    var5904 = (var5905 < 0.0 ? 0.0 : (var5905 > 1.0 ? 1.0 : var5905));
                                                }
                                                var var5932: Float;
                                                if (parentGc19.device != null) {
                                                    var var5913: Int;
                                                    var5913 = GamePad.MAPPING[var5897];
                                                    var var5924: Float;
                                                    if (var5913 > -1 && var5913 < parentGc19.device.values.length) {
                                                        var device20: hxd.Pad;
                                                        device20 = parentGc19.device;
                                                        var5924 = parentGc19.device.values[var5913];
                                                    } else {
                                                        var5924 = 0.0;
                                                    }
                                                    var var5929: Float;
                                                    if (var5904 < 0.0) {
                                                        var5929 = parentGc19.deadZone;
                                                    } else {
                                                        var5929 = var5904;
                                                    }
                                                    var5932 = (-var5929 < var5924 && var5924 < var5929 ? 0.0 : var5924);
                                                } else {
                                                    var5932 = 0.0;
                                                }
                                                var5893 += var5932;
                                            }
                                            var111 = var5893 * var5734;
                                        }
                                    }
                                }
                            } else {
                                var111 = 0.0;
                            }
                            var var5938: Float;
                            var5938 = var111 * 0.33;
                            this.frameClimbSpeed = -(var111 * 0.33 < 0.0 ? -var5938 : var5938);
                        }
                    }
                }
                var controller26: tool.Controller.ControllerAccess;
                controller26 = this.controller;
                var var5947: Int;
                var5947 = (Main.ME.options.invertPlayerMovements ? -1 : 1);
                var movementSticks20: Array<Int>;
                movementSticks20 = controller26.getMovementSticks(true);
                var leftDeadZone21: Null<Float>;
                leftDeadZone21 = controller26.leftDeadZone;
                var var5964: Float;
                if (!controller26.manualLock && !controller26.parent.isLocked && (controller26.parent.exclusiveId == null || controller26.parent.exclusiveId == controller26.id) && !(Sys.time() < controller26.parent.suspendTimer)) {
                    var parent63: tool.Controller;
                    parent63 = controller26.parent;
                    var var5969: Int;
                    var5969 = parent63.get_bindings().primary[12];
                    var var5979: Bool;
                    if (parent63.mode & tool.Controller.ENABLE_KEY != 0 && var5969 >= 0) {
                        var5979 = hxd.Key.isDown(var5969);
                    } else {
                        var5979 = false;
                    }
                    var var5993: Bool;
                    if (!var5979) {
                        var var5983: Int;
                        var5983 = parent63.get_bindings().secondary[12];
                        if (parent63.mode & tool.Controller.ENABLE_KEY != 0 && var5983 >= 0) {
                            var5993 = hxd.Key.isDown(var5983);
                        } else {
                            var5993 = false;
                        }
                    } else {
                        var5993 = true;
                    }
                    var var6007: Bool;
                    if (!var5993) {
                        var var5997: Int;
                        var5997 = parent63.get_bindings().third[12];
                        if (parent63.mode & tool.Controller.ENABLE_KEY != 0 && var5997 >= 0) {
                            var6007 = hxd.Key.isDown(var5997);
                        } else {
                            var6007 = false;
                        }
                    } else {
                        var6007 = true;
                    }
                    if (!(!var6007 && !parent63.padIsDown(parent63.get_bindings().padA[12]) && !parent63.padIsDown(parent63.get_bindings().padB[12])) || parent63.padIsDown(parent63.get_bindings().padC[12])) {
                        var111 = -1.0 * var5947;
                        var5964 = var111;
                    } else {
                        var parent64: tool.Controller;
                        parent64 = controller26.parent;
                        var var6037: Int;
                        var6037 = parent64.get_bindings().primary[10];
                        var var6047: Bool;
                        if (parent64.mode & tool.Controller.ENABLE_KEY != 0 && var6037 >= 0) {
                            var6047 = hxd.Key.isDown(var6037);
                        } else {
                            var6047 = false;
                        }
                        var var6061: Bool;
                        if (!var6047) {
                            var var6051: Int;
                            var6051 = parent64.get_bindings().secondary[10];
                            if (parent64.mode & tool.Controller.ENABLE_KEY != 0 && var6051 >= 0) {
                                var6061 = hxd.Key.isDown(var6051);
                            } else {
                                var6061 = false;
                            }
                        } else {
                            var6061 = true;
                        }
                        var var6075: Bool;
                        if (!var6061) {
                            var var6065: Int;
                            var6065 = parent64.get_bindings().third[10];
                            if (parent64.mode & tool.Controller.ENABLE_KEY != 0 && var6065 >= 0) {
                                var6075 = hxd.Key.isDown(var6065);
                            } else {
                                var6075 = false;
                            }
                        } else {
                            var6075 = true;
                        }
                        if (!(!var6075 && !parent64.padIsDown(parent64.get_bindings().padA[10]) && !parent64.padIsDown(parent64.get_bindings().padB[10])) || parent64.padIsDown(parent64.get_bindings().padC[10])) {
                            var111 = 1.0 * var5947;
                            var5964 = var111;
                        } else {
                            if (controller26.parent.gc == null) {
                                var5964 = 0.0;
                            } else {
                                var111 = 0.0;
                                for (var6106 in movementSticks20) {
                                    var parent65: tool.Controller;
                                    parent65 = controller26.parent;
                                    var parentGc20: GamePad;
                                    parentGc20 = controller26.parent.gc;
                                    var var6113: Float;
                                    if (leftDeadZone21 == null) {
                                        var6113 = -1.0;
                                    } else {
                                        var var6114: Float;
                                        var6114 = cast(leftDeadZone21, Float);
                                        var6113 = (var6114 < 0.0 ? 0.0 : (var6114 > 1.0 ? 1.0 : var6114));
                                    }
                                    var var6141: Float;
                                    if (parentGc20.device != null) {
                                        var var6122: Int;
                                        var6122 = GamePad.MAPPING[var6106];
                                        var var6133: Float;
                                        if (var6122 > -1 && var6122 < parentGc20.device.values.length) {
                                            var device21: hxd.Pad;
                                            device21 = parentGc20.device;
                                            var6133 = parentGc20.device.values[var6122];
                                        } else {
                                            var6133 = 0.0;
                                        }
                                        var var6138: Float;
                                        if (var6113 < 0.0) {
                                            var6138 = parentGc20.deadZone;
                                        } else {
                                            var6138 = var6113;
                                        }
                                        var6141 = (-var6138 < var6133 && var6133 < var6138 ? 0.0 : var6133);
                                    } else {
                                        var6141 = 0.0;
                                    }
                                    var111 += var6141;
                                }
                                var5964 = var111 * var5947;
                            }
                        }
                    }
                } else {
                    var5964 = 0.0;
                }
                var var6184: Bool;
                if (var5964 < 0.0) {
                    var var6148: LevelMap;
                    if (this._level == null) {
                        var6148 = null;
                    } else {
                        var6148 = this._level.map;
                    }
                    var var6152: Int;
                    var6152 = this.cx + this.dir;
                    var var6155: Int;
                    var6155 = this.cy + 1;
                    if (!(var6152 < 0 || var6152 >= var6148.wid || var6155 < 0 || var6155 >= var6148.hei || var6148.collisions[var6152 + var6155 * var6148.wid] & 1 != 0)) {
                        var var6174: LevelMap;
                        if (this._level == null) {
                            var6174 = null;
                        } else {
                            var6174 = this._level.map;
                        }
                        var var6181: Int;
                        var6181 = this.cx + this.cy * var6174.wid;
                        if (var6181 >= var6174.fastSpots.length) {
                            var6184 = false;
                        } else {
                            var var6187: SpotFlags;
                            var6187 = var6174.fastSpots[var6181];
                            if (var6187 != null) {
                                var var6191: Int;
                                if (31 < 0) {
                                    var6191 = var6187.high;
                                } else {
                                    var6191 = var6187.low;
                                }
                                var6184 = var6191 & 1 << 0 != 0;
                            } else {
                                var6184 = false;
                            }
                        }
                    } else {
                        var6184 = true;
                    }
                } else {
                    var6184 = false;
                }
                if (var6184) {
                    var controller27: tool.Controller.ControllerAccess;
                    controller27 = this.controller;
                    var var6201: Int;
                    var6201 = (Main.ME.options.invertPlayerMovements ? -1 : 1);
                    var movementSticks21: Array<Int>;
                    movementSticks21 = controller27.getMovementSticks(true);
                    var leftDeadZone22: Null<Float>;
                    leftDeadZone22 = controller27.leftDeadZone;
                    if (!controller27.manualLock && !controller27.parent.isLocked && (controller27.parent.exclusiveId == null || controller27.parent.exclusiveId == controller27.id) && !(Sys.time() < controller27.parent.suspendTimer)) {
                        var parent66: tool.Controller;
                        parent66 = controller27.parent;
                        var var6223: Int;
                        var6223 = parent66.get_bindings().primary[12];
                        var var6233: Bool;
                        if (parent66.mode & tool.Controller.ENABLE_KEY != 0 && var6223 >= 0) {
                            var6233 = hxd.Key.isDown(var6223);
                        } else {
                            var6233 = false;
                        }
                        var var6247: Bool;
                        if (!var6233) {
                            var var6237: Int;
                            var6237 = parent66.get_bindings().secondary[12];
                            if (parent66.mode & tool.Controller.ENABLE_KEY != 0 && var6237 >= 0) {
                                var6247 = hxd.Key.isDown(var6237);
                            } else {
                                var6247 = false;
                            }
                        } else {
                            var6247 = true;
                        }
                        var var6261: Bool;
                        if (!var6247) {
                            var var6251: Int;
                            var6251 = parent66.get_bindings().third[12];
                            if (parent66.mode & tool.Controller.ENABLE_KEY != 0 && var6251 >= 0) {
                                var6261 = hxd.Key.isDown(var6251);
                            } else {
                                var6261 = false;
                            }
                        } else {
                            var6261 = true;
                        }
                        if (!(!var6261 && !parent66.padIsDown(parent66.get_bindings().padA[12]) && !parent66.padIsDown(parent66.get_bindings().padB[12])) || parent66.padIsDown(parent66.get_bindings().padC[12])) {
                            var111 = -1.0 * var6201;
                        } else {
                            var parent67: tool.Controller;
                            parent67 = controller27.parent;
                            var var6293: Int;
                            var6293 = parent67.get_bindings().primary[10];
                            var var6303: Bool;
                            if (parent67.mode & tool.Controller.ENABLE_KEY != 0 && var6293 >= 0) {
                                var6303 = hxd.Key.isDown(var6293);
                            } else {
                                var6303 = false;
                            }
                            var var6317: Bool;
                            if (!var6303) {
                                var var6307: Int;
                                var6307 = parent67.get_bindings().secondary[10];
                                if (parent67.mode & tool.Controller.ENABLE_KEY != 0 && var6307 >= 0) {
                                    var6317 = hxd.Key.isDown(var6307);
                                } else {
                                    var6317 = false;
                                }
                            } else {
                                var6317 = true;
                            }
                            var var6331: Bool;
                            if (!var6317) {
                                var var6321: Int;
                                var6321 = parent67.get_bindings().third[10];
                                if (parent67.mode & tool.Controller.ENABLE_KEY != 0 && var6321 >= 0) {
                                    var6331 = hxd.Key.isDown(var6321);
                                } else {
                                    var6331 = false;
                                }
                            } else {
                                var6331 = true;
                            }
                            if (!(!var6331 && !parent67.padIsDown(parent67.get_bindings().padA[10]) && !parent67.padIsDown(parent67.get_bindings().padB[10])) || parent67.padIsDown(parent67.get_bindings().padC[10])) {
                                var111 = 1.0 * var6201;
                            } else {
                                if (controller27.parent.gc == null) {
                                    var111 = 0.0;
                                } else {
                                    var var6362: Float;
                                    var6362 = 0.0;
                                    for (var6366 in movementSticks21) {
                                        var parent68: tool.Controller;
                                        parent68 = controller27.parent;
                                        var parentGc21: GamePad;
                                        parentGc21 = controller27.parent.gc;
                                        var var6373: Float;
                                        if (leftDeadZone22 == null) {
                                            var6373 = -1.0;
                                        } else {
                                            var var6374: Float;
                                            var6374 = cast(leftDeadZone22, Float);
                                            var6373 = (var6374 < 0.0 ? 0.0 : (var6374 > 1.0 ? 1.0 : var6374));
                                        }
                                        var var6401: Float;
                                        if (parentGc21.device != null) {
                                            var var6382: Int;
                                            var6382 = GamePad.MAPPING[var6366];
                                            var var6393: Float;
                                            if (var6382 > -1 && var6382 < parentGc21.device.values.length) {
                                                var device22: hxd.Pad;
                                                device22 = parentGc21.device;
                                                var6393 = parentGc21.device.values[var6382];
                                            } else {
                                                var6393 = 0.0;
                                            }
                                            var var6398: Float;
                                            if (var6373 < 0.0) {
                                                var6398 = parentGc21.deadZone;
                                            } else {
                                                var6398 = var6373;
                                            }
                                            var6401 = (-var6398 < var6393 && var6393 < var6398 ? 0.0 : var6393);
                                        } else {
                                            var6401 = 0.0;
                                        }
                                        var6362 += var6401;
                                    }
                                    var111 = var6362 * var6201;
                                }
                            }
                        }
                    } else {
                        var111 = 0.0;
                    }
                    this.frameClimbSpeed = (var111 < 0.0 ? -var111 : var111);
                }
            }
            var var6474: Bool;
            if (this.collisionMode != CollisionMode.Ladder && this.collisionMode != CollisionMode.WallGrab) {
                if (this._level != null) {
                    var var6412: LevelMap;
                    if (this._level == null) {
                        var6412 = null;
                    } else {
                        var6412 = this._level.map;
                    }
                    if (var6412 != null) {
                        var var6415: LevelMap;
                        if (this._level == null) {
                            var6415 = null;
                        } else {
                            var6415 = this._level.map;
                        }
                        var cx17: Int;
                        cx17 = this.cx;
                        var var6420: Int;
                        var6420 = this.cy + 1;
                        var var6454: LevelMap;
                        var var6456: Int;
                        var var6457: Int;
                        if (cx17 < 0 || cx17 >= var6415.wid || var6420 < 0 || var6420 >= var6415.hei || var6415.collisions[cx17 + var6420 * var6415.wid] & 1 != 0) {
                            var yr11: Float;
                            yr11 = this.yr;
                            var var6440: LevelMap;
                            if (this._level == null) {
                                var6440 = null;
                            } else {
                                var6440 = this._level.map;
                            }
                            var111 = var6440.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                            if (yr11 >= var111 && this.dy == 0.0) {
                                var6474 = true;
                            } else {
                                if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                                    if (this._level == null) {
                                        var6454 = null;
                                    } else {
                                        var6454 = this._level.map;
                                    }
                                    var6456 = this.cx;
                                    var6457 = this.cy;
                                    var6474 = var6456 >= 0 && var6456 < var6454.wid && var6457 >= 0 && var6457 < var6454.hei && var6454.collisions[var6456 + var6457 * var6454.wid] & 512 != 0;
                                } else {
                                    var6474 = false;
                                }
                            }
                        } else {
                            if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                                if (this._level == null) {
                                    var6454 = null;
                                } else {
                                    var6454 = this._level.map;
                                }
                                var6456 = this.cx;
                                var6457 = this.cy;
                                var6474 = var6456 >= 0 && var6456 < var6454.wid && var6457 >= 0 && var6457 < var6454.hei && var6454.collisions[var6456 + var6457 * var6454.wid] & 512 != 0;
                            } else {
                                var6474 = false;
                            }
                        }
                    } else {
                        var6474 = false;
                    }
                } else {
                    var6474 = false;
                }
            } else {
                var6474 = false;
            }
            var var6559: Bool;
            if (var6474 && !this.cd.fastCheck.exists(1166016512) && this.focused != null) {
                var controller28: tool.Controller.ControllerAccess;
                controller28 = this.controller;
                if (!controller28.manualLock && !controller28.parent.isLocked && (controller28.parent.exclusiveId == null || controller28.parent.exclusiveId == controller28.id) && !(Sys.time() < controller28.parent.suspendTimer)) {
                    var parent69: tool.Controller;
                    parent69 = controller28.parent;
                    if (!parent69.padIsPressed(parent69.get_bindings().padA[6]) && !parent69.padIsPressed(parent69.get_bindings().padB[6]) && !parent69.padIsPressed(parent69.get_bindings().padC[6])) {
                        var var6520: Int;
                        var6520 = parent69.get_bindings().primary[6];
                        var var6530: Bool;
                        if (parent69.mode & tool.Controller.ENABLE_KEY != 0 && var6520 >= 0) {
                            var6530 = hxd.Key.isPressed(var6520);
                        } else {
                            var6530 = false;
                        }
                        var var6544: Bool;
                        if (!var6530) {
                            var var6534: Int;
                            var6534 = parent69.get_bindings().secondary[6];
                            if (parent69.mode & tool.Controller.ENABLE_KEY != 0 && var6534 >= 0) {
                                var6544 = hxd.Key.isPressed(var6534);
                            } else {
                                var6544 = false;
                            }
                        } else {
                            var6544 = true;
                        }
                        if (!var6544) {
                            var var6548: Int;
                            var6548 = parent69.get_bindings().third[6];
                            var var6558: Bool;
                            if (parent69.mode & tool.Controller.ENABLE_KEY != 0 && var6548 >= 0) {
                                var6558 = hxd.Key.isPressed(var6548);
                            } else {
                                var6558 = false;
                            }
                            var6559 = var6558;
                        } else {
                            var6559 = true;
                        }
                    } else {
                        var6559 = true;
                    }
                } else {
                    var6559 = false;
                }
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
        var e: en.Interactive = null;
        for (e_it in (cast pr.Level.inlineL41(this._level.entitiesByClass, 47977) : Array<en.Interactive>)) {
            e = e_it;
            var var21: Bool;
            if (e.visible && e.canBeActivatedByHomunculus(this)) {
                var var42: Float;
                var42 = (this.cx + this.xr) * 24.0;
                var var50: Float;
                var50 = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
                var interactX: Float;
                interactX = e.get_interactX();
                var interactY: Float;
                interactY = e.get_interactY();
                var21 = Math.sqrt((var42 - interactX) * (var42 - interactX) + (var50 - interactY) * (var50 - interactY)) < 48.0;
            } else {
                var21 = false;
            }
            if (var21) {
                all.push(e);
            }
        }
        var dh: tool.DecisionHelper = new tool.DecisionHelper((cast all : Array<Dynamic>));
        var dhElementsCount: Int = dh.elementsCount;
        for (var62 in 0...dhElementsCount) {
            if (!dh.all[var62].out) {
                var var69: tool.DecisionHelper.DecisionElement;
                var69 = dh.all[var62];
                var score2: Float;
                score2 = var69.score;
                var item2: en.Interactive;
                item2 = dh.all[var62].item;
                var var82: Float;
                var82 = (this.cx + this.xr) * 24.0;
                var var92: Float;
                var92 = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
                var interactX2: Float;
                interactX2 = item2.get_interactX();
                var interactY2: Float;
                interactY2 = item2.get_interactY();
                var69.score = score2 + -Math.sqrt((var82 - interactX2) * (var82 - interactX2) + (var92 - interactY2) * (var92 - interactY2)) / 24.0;
            }
        }
        var dhElementsCount2: Int = dh.elementsCount;
        for (var107 in 0...dhElementsCount2) {
            if (!dh.all[var107].out) {
                var var116: tool.DecisionHelper.DecisionElement;
                var116 = dh.all[var107];
                var116.score += (dh.all[var107].item : en.Interactive).activationPriority;
            }
        }
        var dhElementsCount3: Int = dh.elementsCount;
        for (var131 in 0...dhElementsCount3) {
            if (!dh.all[var131].out) {
                var item3: en.Interactive;
                item3 = dh.all[var131].item;
                var var147: tool.DecisionHelper.DecisionElement;
                var147 = dh.all[var131];
                var147.score += (this.cx == item3.cx && this.cy == item3.cy ? 10.0 : 0.0);
            }
        }
        var dhElementsCount4: Int = dh.elementsCount;
        for (var159 in 0...dhElementsCount4) {
            if (!dh.all[var159].out) {
                var item4: en.Interactive;
                item4 = dh.all[var159].item;
                var var175: tool.DecisionHelper.DecisionElement;
                var175 = dh.all[var159];
                var175.score += (this.cx == item4.cx && this.cy == item4.cy + 1 ? 5.0 : 0.0);
            }
        }
        e = dh.getBest();
        if (e == null) {
            this.clearFocus();
        } else {
            if (e != null && old != e) {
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
            var8 = (headX + (victim3.cx + victim3.xr) * 24.0) * 0.5;
            var headY: Float = this.victim.get_headY();
            var victim4: en.Mob = this.victim;
            var12 = (victim4.cy + victim4.yr) * 24.0;
            var13 = victim4.hei * 0.5;
            var12 -= var13;
            this.setPosPixel(var8, (headY + var12) * 0.5);
        }
        super.postUpdate();
        if (this.wallClimbing) {
            var spr2: HSprite = this.spr;
            spr2.posChanged = true;
            spr2.x += 5 * this.dir;
        }
        var eye2: HSprite = this.eye;
        var x2: Float = eye2.x;
        var8 = this.spr.x + this.dir * (this.dx + this.bdx != 0.0 ? 6 : 3) + Math.cos(pr.Game.ME.ftime * 0.052) * 2.0;
        var8 -= this.eye.x;
        var8 *= 0.6;
        eye2.posChanged = true;
        eye2.x = x2 + var8;
        var eye3: HSprite = this.eye;
        var y2: Float = eye3.y;
        var8 = this.spr.y - 9.0 + Math.sin(pr.Game.ME.ftime * 0.07);
        var8 -= this.eye.y;
        var8 *= 0.8;
        eye3.posChanged = true;
        eye3.y = y2 + var8;
        var eye4: HSprite = this.eye;
        var eyeX: Int = Std.int(this.eye.x);
        eye4.posChanged = true;
        eye4.x = eyeX;
        var eye5: HSprite = this.eye;
        var eyeY: Int = Std.int(this.eye.y);
        eye5.posChanged = true;
        eye5.y = eyeY;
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
        var var21: LevelMap;
        var var30: Bool;
        if (this.visible) {
            if (this._level != null) {
                if (this._level == null) {
                    var21 = null;
                } else {
                    var21 = this._level.map;
                }
                if (var21 != null) {
                    var var192: LevelMap;
                    if (this._level == null) {
                        var192 = null;
                    } else {
                        var192 = this._level.map;
                    }
                    var cx2: Int;
                    cx2 = this.cx;
                    var var196: Int;
                    var196 = this.cy + 1;
                    var var220: LevelMap;
                    var var222: Int;
                    var var223: Int;
                    if (cx2 < 0 || cx2 >= var192.wid || var196 < 0 || var196 >= var192.hei || var192.collisions[cx2 + var196 * var192.wid] & 1 != 0) {
                        var yr2: Float;
                        yr2 = this.yr;
                        var var24: LevelMap;
                        if (this._level == null) {
                            var24 = null;
                        } else {
                            var24 = this._level.map;
                        }
                        var8 = var24.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                        if (yr2 >= var8 && this.dy == 0.0) {
                            var30 = true;
                        } else {
                            if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                                if (this._level == null) {
                                    var220 = null;
                                } else {
                                    var220 = this._level.map;
                                }
                                var222 = this.cx;
                                var223 = this.cy;
                                var30 = var222 >= 0 && var222 < var220.wid && var223 >= 0 && var223 < var220.hei && var220.collisions[var222 + var223 * var220.wid] & 512 != 0;
                            } else {
                                var30 = false;
                            }
                        }
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            if (this._level == null) {
                                var220 = null;
                            } else {
                                var220 = this._level.map;
                            }
                            var222 = this.cx;
                            var223 = this.cy;
                            var30 = var222 >= 0 && var222 < var220.wid && var223 >= 0 && var223 < var220.hei && var220.collisions[var222 + var223 * var220.wid] & 512 != 0;
                        } else {
                            var30 = false;
                        }
                    }
                } else {
                    var30 = false;
                }
            } else {
                var30 = false;
            }
        } else {
            var30 = false;
        }
        var var11: Float;
        var var256: Bool;
        if (var30 && this.dx + this.bdx != 0.0) {
            var cd2: tool.Cooldown = this.cd;
            var var241: Float = 0.05 * this.cd.baseFps;
            var var37: Bool;
            if (cd2.fastCheck.exists(1904214016)) {
                var37 = true;
            } else {
                var11 = Math.ffloor(var241 * 1000.0);
                var12 = 1000.0;
                var11 /= 1000.0;
                var get2: tool.Cooldown.CdInst;
                get2 = cd2.fastCheck.get(1904214016);
                if (get2 == null || !(var11 < get2.frames) || !false) {
                    if (var11 <= 0.0 && get2 != null) {
                        if (get2 != null) {
                            cd2.cdList.remove(get2);
                            get2.frames = 0.0;
                            cd2.fastCheck.remove(get2.k);
                        }
                    } else {
                        if (get2 != null) {
                            get2.frames = var11;
                        } else {
                            var cdInst: tool.Cooldown.CdInst;
                            cdInst = new tool.Cooldown.CdInst(1904214016, var11);
                            cd2.fastCheck.set(1904214016, cdInst);
                            cd2.cdList.push(cdInst);
                        }
                    }
                }
                var37 = false;
            }
            var256 = !var37;
        } else {
            var256 = false;
        }
        var var10: Float;
        var var44: Float;
        var var45: Float;
        var var47: Float;
        var var48: Float;
        var var49: Float;
        var var51: Float;
        var var50: Float;
        var var53: Float;
        var var54: Float;
        if (var256) {
            var fx2: Fx = this._level.fx;
            var color2: Int = this.color;
            var var271: Float = (color2 >> 16 & 255) / 255.0;
            var10 = (color2 >> 8 & 255) / 255.0;
            var11 = (color2 & 255) / 255.0;
            if (var10 >= var271 && var11 >= var271) {
                var12 = var271;
            } else {
                if (var11 >= var10) {
                    var12 = var10;
                } else {
                    var12 = var11;
                }
            }
            if (var271 >= var10 && var271 >= var11) {
                var13 = var271;
            } else {
                if (var10 >= var11) {
                    var13 = var10;
                } else {
                    var13 = var11;
                }
            }
            var var272: Float = var13 - var12;
            var44 = 0.0;
            var45 = 0.0;
            if (var272 != 0.0) {
                var45 = var272 / var13;
                var47 = ((var13 - var271) / 6.0 + var272 / 2.0) / var272;
                var48 = ((var13 - var10) / 6.0 + var272 / 2.0) / var272;
                var49 = ((var13 - var11) / 6.0 + var272 / 2.0) / var272;
                if (var271 == var13) {
                    var44 = var49 - var48;
                } else {
                    if (var10 == var13) {
                        var44 = 0.3333333333333333 + var47 - var49;
                    } else {
                        if (var11 == var13) {
                            var44 = 0.6666666666666666 + var48 - var47;
                        }
                    }
                }
                if (var44 < 0.0) {
                    var44 += 1.0;
                }
                if (var44 > 1.0) {
                    var44 -= 1.0;
                }
            }
            var47 = 0.0;
            var48 = 0.0;
            var49 = 0.0;
            var51 = 0.0;
            var var276: Int;
            var var277: Int;
            var var278: Int;
            if (var45 == 0.0) {
                var var52: Int;
                var52 = Math.round(0.4 * 255.0);
                var276 = var52;
                var277 = var52;
                var278 = var52;
            } else {
                var50 = var44 * 6.0;
                var var279: Int;
                var279 = Math.floor(var44 * 6.0);
                var51 = 0.4 * (1.0 - var45);
                var53 = 0.4 * (1.0 - var45 * (var50 - var279));
                var54 = 0.4 * (1.0 - var45 * (1.0 - (var50 - var279)));
                if (var279 != 0 && var279 != 6) {
                    switch (var279) {
                        case 1:
                            var47 = var53;
                            var48 = 0.4;
                            var49 = var51;
                        case 2:
                            var47 = var51;
                            var48 = 0.4;
                            var49 = var54;
                        case 3:
                            var47 = var51;
                            var48 = var53;
                            var49 = 0.4;
                        case 4:
                            var47 = var54;
                            var48 = var51;
                            var49 = 0.4;
                        default:
                            var47 = 0.4;
                            var48 = var51;
                            var49 = var53;
                    }
                } else {
                    var47 = 0.4;
                    var48 = var54;
                    var49 = var51;
                }
                var278 = Math.round(var47 * 255.0);
                var277 = Math.round(var48 * 255.0);
                var276 = Math.round(var49 * 255.0);
            }
            fx2.homunculusWalk(this, var278 << 16 | var277 << 8 | var276);
        }
        var var357: Bool;
        if (this.hasMoveSounds) {
            if (this._level != null) {
                var var298: LevelMap;
                if (this._level == null) {
                    var298 = null;
                } else {
                    var298 = this._level.map;
                }
                if (var298 != null) {
                    var var301: LevelMap;
                    if (this._level == null) {
                        var301 = null;
                    } else {
                        var301 = this._level.map;
                    }
                    var cx3: Int;
                    cx3 = this.cx;
                    var var306: Int;
                    var306 = this.cy + 1;
                    var var337: LevelMap;
                    var var339: Int;
                    var var340: Int;
                    if (cx3 < 0 || cx3 >= var301.wid || var306 < 0 || var306 >= var301.hei || var301.collisions[cx3 + var306 * var301.wid] & 1 != 0) {
                        var yr3: Float;
                        yr3 = this.yr;
                        var var326: LevelMap;
                        if (this._level == null) {
                            var326 = null;
                        } else {
                            var326 = this._level.map;
                        }
                        var10 = var326.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                        if (yr3 >= var10 && this.dy == 0.0) {
                            var357 = true;
                        } else {
                            if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                                if (this._level == null) {
                                    var337 = null;
                                } else {
                                    var337 = this._level.map;
                                }
                                var339 = this.cx;
                                var340 = this.cy;
                                var357 = var339 >= 0 && var339 < var337.wid && var340 >= 0 && var340 < var337.hei && var337.collisions[var339 + var340 * var337.wid] & 512 != 0;
                            } else {
                                var357 = false;
                            }
                        }
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            if (this._level == null) {
                                var337 = null;
                            } else {
                                var337 = this._level.map;
                            }
                            var339 = this.cx;
                            var340 = this.cy;
                            var357 = var339 >= 0 && var339 < var337.wid && var340 >= 0 && var340 < var337.hei && var337.collisions[var339 + var340 * var337.wid] & 512 != 0;
                        } else {
                            var357 = false;
                        }
                    }
                } else {
                    var357 = false;
                }
            } else {
                var357 = false;
            }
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
            var cd3: tool.Cooldown = this.cd;
            var var363: Float = 0.5 * this.cd.baseFps;
            var var63: Bool;
            if (cd3.fastCheck.exists(1906311168)) {
                var63 = true;
            } else {
                var13 = Math.ffloor(var363 * 1000.0);
                var13 /= 1000.0;
                var get3: tool.Cooldown.CdInst;
                get3 = cd3.fastCheck.get(1906311168);
                if (get3 == null || !(var13 < get3.frames) || !false) {
                    if (var13 <= 0.0 && get3 != null) {
                        if (get3 != null) {
                            cd3.cdList.remove(get3);
                            get3.frames = 0.0;
                            cd3.fastCheck.remove(get3.k);
                        }
                    } else {
                        if (get3 != null) {
                            get3.frames = var13;
                        } else {
                            var cdInst2: tool.Cooldown.CdInst;
                            cdInst2 = new tool.Cooldown.CdInst(1906311168, var13);
                            cd3.fastCheck.set(1906311168, cdInst2);
                            cd3.cdList.push(cdInst2);
                        }
                    }
                }
                var63 = false;
            }
            var387 = !var63;
        } else {
            var387 = false;
        }
        var var55: Float;
        var var56: Float;
        if (var387) {
            var fx3: Fx = this._level.fx;
            var color3: Int = this.color;
            var var403: Float = (color3 >> 16 & 255) / 255.0;
            var12 = (color3 >> 8 & 255) / 255.0;
            var13 = (color3 & 255) / 255.0;
            var var405: Float;
            if (var12 >= var403 && var13 >= var403) {
                var405 = var403;
            } else {
                if (var13 >= var12) {
                    var405 = var12;
                } else {
                    var405 = var13;
                }
            }
            if (var403 >= var12 && var403 >= var13) {
                var44 = var403;
            } else {
                if (var12 >= var13) {
                    var44 = var12;
                } else {
                    var44 = var13;
                }
            }
            var45 = var44 - var405;
            var var46: Float = 0.0;
            var47 = 0.0;
            if (var45 != 0.0) {
                var47 = var45 / var44;
                var49 = ((var44 - var403) / 6.0 + var45 / 2.0) / var45;
                var50 = ((var44 - var12) / 6.0 + var45 / 2.0) / var45;
                var51 = ((var44 - var13) / 6.0 + var45 / 2.0) / var45;
                if (var403 == var44) {
                    var46 = var51 - var50;
                } else {
                    if (var12 == var44) {
                        var46 = 0.3333333333333333 + var49 - var51;
                    } else {
                        if (var13 == var44) {
                            var46 = 0.6666666666666666 + var50 - var49;
                        }
                    }
                }
                if (var46 < 0.0) {
                    var46 += 1.0;
                }
                if (var46 > 1.0) {
                    var46 -= 1.0;
                }
            }
            var49 = 0.0;
            var50 = 0.0;
            var51 = 0.0;
            var var410: Int;
            var var411: Int;
            var var412: Int;
            if (var47 == 0.0) {
                var var409: Int;
                var409 = Math.round(0.4 * 255.0);
                var410 = var409;
                var411 = var409;
                var412 = var409;
            } else {
                var53 = var46 * 6.0;
                var var413: Int;
                var413 = Math.floor(var46 * 6.0);
                var54 = 0.4 * (1.0 - var47);
                var55 = 0.4 * (1.0 - var47 * (var53 - var413));
                var56 = 0.4 * (1.0 - var47 * (1.0 - (var53 - var413)));
                if (var413 != 0 && var413 != 6) {
                    switch (var413) {
                        case 1:
                            var49 = var55;
                            var50 = 0.4;
                            var51 = var54;
                        case 2:
                            var49 = var54;
                            var50 = 0.4;
                            var51 = var56;
                        case 3:
                            var49 = var54;
                            var50 = var55;
                            var51 = 0.4;
                        case 4:
                            var49 = var56;
                            var50 = var54;
                            var51 = 0.4;
                        default:
                            var49 = 0.4;
                            var50 = var54;
                            var51 = var55;
                    }
                } else {
                    var49 = 0.4;
                    var50 = var56;
                    var51 = var54;
                }
                var412 = Math.round(var49 * 255.0);
                var411 = Math.round(var50 * 255.0);
                var410 = Math.round(var51 * 255.0);
            }
            fx3.homunculusWalk(this, var412 << 16 | var411 << 8 | var410);
            var lAudio2: LevelAudio = this._level.lAudio;
            var var73: hxd.res.Sound;
            if (this.moveSoundToggle) {
                var73 = (cast hxd.Res.get_loader().loadCache("sfx/enm/intro_slime_move1.wav", hxd.res.Sound) : hxd.res.Sound);
            } else {
                var73 = (cast hxd.Res.get_loader().loadCache("sfx/enm/intro_slime_move2.wav", hxd.res.Sound) : hxd.res.Sound);
            }
            lAudio2.playEvent(var73, 0.5, null, null);
            var moveSoundToggle2: Bool = this.moveSoundToggle;
            this.moveSoundToggle = !moveSoundToggle2;
        }
        if (this.visible && !this.forCinematic && !this.cd._hasSetS(377487360, 0.03, false)) {
            this._level.fx.tailLine(this, 16208154, 0.5, 1.0, 0.6);
            var var484: Float = this.dx + this.bdx;
            var12 = (var484 < 0.0 ? -var484 : var484);
            var var487: Bool;
            if (!(var12 >= 0.07)) {
                var12 = this.dy + this.bdy;
                var487 = (var12 < 0.0 ? -var12 : var12) >= 0.07;
            } else {
                var487 = true;
            }
            if (var487) {
                var fx4: Fx;
                fx4 = this._level.fx;
                var color4: Int;
                color4 = this.color;
                var var495: Null<Float>;
                if (this.wallClimbing) {
                    var495 = (this.dir * 5 : Float);
                } else {
                    var495 = cast 0;
                }
                fx4.tailHomunculus(this, color4, var495, cast 0);
            }
        }
        var var564: Bool;
        if (this.visible && this.hasMoveSounds) {
            if (this._level != null) {
                var var503: LevelMap;
                if (this._level == null) {
                    var503 = null;
                } else {
                    var503 = this._level.map;
                }
                if (var503 != null) {
                    var var506: LevelMap;
                    if (this._level == null) {
                        var506 = null;
                    } else {
                        var506 = this._level.map;
                    }
                    var cx4: Int;
                    cx4 = this.cx;
                    var var511: Int;
                    var511 = this.cy + 1;
                    var var544: LevelMap;
                    var var546: Int;
                    var var547: Int;
                    if (cx4 < 0 || cx4 >= var506.wid || var511 < 0 || var511 >= var506.hei || var506.collisions[cx4 + var511 * var506.wid] & 1 != 0) {
                        var yr4: Float;
                        yr4 = this.yr;
                        var var531: LevelMap;
                        if (this._level == null) {
                            var531 = null;
                        } else {
                            var531 = this._level.map;
                        }
                        var12 = var531.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                        if (yr4 >= var12 && this.dy == 0.0) {
                            var564 = true;
                        } else {
                            if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                                if (this._level == null) {
                                    var544 = null;
                                } else {
                                    var544 = this._level.map;
                                }
                                var546 = this.cx;
                                var547 = this.cy;
                                var564 = var546 >= 0 && var546 < var544.wid && var547 >= 0 && var547 < var544.hei && var544.collisions[var546 + var547 * var544.wid] & 512 != 0;
                            } else {
                                var564 = false;
                            }
                        }
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            if (this._level == null) {
                                var544 = null;
                            } else {
                                var544 = this._level.map;
                            }
                            var546 = this.cx;
                            var547 = this.cy;
                            var564 = var546 >= 0 && var546 < var544.wid && var547 >= 0 && var547 < var544.hei && var544.collisions[var546 + var547 * var544.wid] & 512 != 0;
                        } else {
                            var564 = false;
                        }
                    }
                } else {
                    var564 = false;
                }
            } else {
                var564 = false;
            }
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
            this.cd._setS(1908408320, 99999.0, false);
            var audioRecv = this._level.lAudio;
            var loader: hxd.res.Loader = hxd.Res.get_loader();
            var e11: Event = audioRecv.playEvent((cast loader.loadCache("sfx/enm/intro_slime_move_loop.wav", hxd.res.Sound) : hxd.res.Sound), 0.7, null, null);
            e11.holdWhile(function(): Bool {
        var var6: Bool;
        var headY: LevelMap;
        var var26: LevelMap;
        var arg0Cx: Int;
        var var30: Int;
        var arg0Yr: Float;
        var var12: LevelMap;
        var var56: LevelMap;
        var arg0Cx2: Int;
        var arg0Cy: Int;
        var lAudio2: Int;
        if (this.life > 0 && !this.destroyed) {
            var var21: Float = this.dx + this.bdx;
            var6 = (var21 < 0.0 ? -var21 : var21) >= 0.05;
        } else {
            var6 = false;
        }
        if (var6) {
            if (this._level != null) {
                if (this._level == null) {
                    headY = null;
                } else {
                    headY = this._level.map;
                }
                if (headY != null) {
                    if (this._level == null) {
                        var26 = null;
                    } else {
                        var26 = this._level.map;
                    }
                    arg0Cx = this.cx;
                    var30 = this.cy + 1;
                    if (arg0Cx < 0 || arg0Cx >= var26.wid || var30 < 0 || var30 >= var26.hei || var26.collisions[arg0Cx + var30 * var26.wid] & 1 != 0) {
                        arg0Yr = this.yr;
                        if (this._level == null) {
                            var12 = null;
                        } else {
                            var12 = this._level.map;
                        }
                        if (arg0Yr >= var12.getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0) {
                            return true;
                        }
                    }
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        if (this._level == null) {
                            var56 = null;
                        } else {
                            var56 = this._level.map;
                        }
                    } else {
                        return false;
                    }
                    arg0Cx2 = this.cx;
                    arg0Cy = this.cy;
                    if (arg0Cx2 >= 0 && arg0Cx2 < var56.wid && arg0Cy >= 0 && arg0Cy < var56.hei) {
                        lAudio2 = var56.collisions[arg0Cx2 + arg0Cy * var56.wid];
                    } else {
                        return false;
                    }
                    return lAudio2 & 512 != 0;
                }
            }
            return false;
        }
        return false;
    }, true, 0.0, null);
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
            var rotation2: Float = this.rotation;
            var44 = this.bdy;
            var var626: Float = this.dy + var44;
            if (this.forCinematic) {
                var var84: Bool;
                if (this._level != null) {
                    var var630: LevelMap;
                    if (this._level == null) {
                        var630 = null;
                    } else {
                        var630 = this._level.map;
                    }
                    if (var630 != null) {
                        var var633: LevelMap;
                        if (this._level == null) {
                            var633 = null;
                        } else {
                            var633 = this._level.map;
                        }
                        var cx5: Int;
                        cx5 = this.cx;
                        var var638: Int;
                        var638 = this.cy + 1;
                        var var665: LevelMap;
                        var var667: Int;
                        var var668: Int;
                        if (cx5 < 0 || cx5 >= var633.wid || var638 < 0 || var638 >= var633.hei || var633.collisions[cx5 + var638 * var633.wid] & 1 != 0) {
                            var44 = this.yr;
                            var var657: LevelMap;
                            if (this._level == null) {
                                var657 = null;
                            } else {
                                var657 = this._level.map;
                            }
                            var45 = var657.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                            if (var44 >= var45 && this.dy == 0.0) {
                                var84 = true;
                            } else {
                                if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                                    if (this._level == null) {
                                        var665 = null;
                                    } else {
                                        var665 = this._level.map;
                                    }
                                    var667 = this.cx;
                                    var668 = this.cy;
                                    var84 = var667 >= 0 && var667 < var665.wid && var668 >= 0 && var668 < var665.hei && var665.collisions[var667 + var668 * var665.wid] & 512 != 0;
                                } else {
                                    var84 = false;
                                }
                            }
                        } else {
                            if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                                if (this._level == null) {
                                    var665 = null;
                                } else {
                                    var665 = this._level.map;
                                }
                                var667 = this.cx;
                                var668 = this.cy;
                                var84 = var667 >= 0 && var667 < var665.wid && var668 >= 0 && var668 < var665.hei && var665.collisions[var667 + var668 * var665.wid] & 512 != 0;
                            } else {
                                var84 = false;
                            }
                        }
                    } else {
                        var84 = false;
                    }
                } else {
                    var84 = false;
                }
                if (var84) {
                    var47 = 0.75 + 0.25 * Math.cos(this.moveCos * 0.4);
                } else {
                    var47 = 1.0;
                }
                var44 = var47;
            } else {
                var var742: Bool;
                if (this._level != null) {
                    var var687: LevelMap;
                    if (this._level == null) {
                        var687 = null;
                    } else {
                        var687 = this._level.map;
                    }
                    if (var687 != null) {
                        var var690: LevelMap;
                        if (this._level == null) {
                            var690 = null;
                        } else {
                            var690 = this._level.map;
                        }
                        var cx6: Int;
                        cx6 = this.cx;
                        var var695: Int;
                        var695 = this.cy + 1;
                        var var722: LevelMap;
                        var var724: Int;
                        var var725: Int;
                        if (cx6 < 0 || cx6 >= var690.wid || var695 < 0 || var695 >= var690.hei || var690.collisions[cx6 + var695 * var690.wid] & 1 != 0) {
                            var47 = this.yr;
                            var var714: LevelMap;
                            if (this._level == null) {
                                var714 = null;
                            } else {
                                var714 = this._level.map;
                            }
                            var48 = var714.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                            if (var47 >= var48 && this.dy == 0.0) {
                                var742 = true;
                            } else {
                                if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                                    if (this._level == null) {
                                        var722 = null;
                                    } else {
                                        var722 = this._level.map;
                                    }
                                    var724 = this.cx;
                                    var725 = this.cy;
                                    var742 = var724 >= 0 && var724 < var722.wid && var725 >= 0 && var725 < var722.hei && var722.collisions[var724 + var725 * var722.wid] & 512 != 0;
                                } else {
                                    var742 = false;
                                }
                            }
                        } else {
                            if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                                if (this._level == null) {
                                    var722 = null;
                                } else {
                                    var722 = this._level.map;
                                }
                                var724 = this.cx;
                                var725 = this.cy;
                                var742 = var724 >= 0 && var724 < var722.wid && var725 >= 0 && var725 < var722.hei && var722.collisions[var724 + var725 * var722.wid] & 512 != 0;
                            } else {
                                var742 = false;
                            }
                        }
                    } else {
                        var742 = false;
                    }
                } else {
                    var742 = false;
                }
                if (var742) {
                    var47 = 0.9 + 0.1 * Math.cos(this.moveCos * 0.4);
                } else {
                    var47 = 1.0;
                }
                var44 = var47;
            }
            this.rotation = rotation2 + var626 * var44 * super.get_tmod();
        } else {
            var rotation3: Float = this.rotation;
            var var745: Float = this.dx + this.bdx;
            var var803: Bool;
            if (this._level != null) {
                var var748: LevelMap;
                if (this._level == null) {
                    var748 = null;
                } else {
                    var748 = this._level.map;
                }
                if (var748 != null) {
                    var var751: LevelMap;
                    if (this._level == null) {
                        var751 = null;
                    } else {
                        var751 = this._level.map;
                    }
                    var cx7: Int;
                    cx7 = this.cx;
                    var var756: Int;
                    var756 = this.cy + 1;
                    var var783: LevelMap;
                    var var785: Int;
                    var var786: Int;
                    if (cx7 < 0 || cx7 >= var751.wid || var756 < 0 || var756 >= var751.hei || var751.collisions[cx7 + var756 * var751.wid] & 1 != 0) {
                        var44 = this.yr;
                        var var775: LevelMap;
                        if (this._level == null) {
                            var775 = null;
                        } else {
                            var775 = this._level.map;
                        }
                        var47 = var775.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                        if (var44 >= var47 && this.dy == 0.0) {
                            var803 = true;
                        } else {
                            if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                                if (this._level == null) {
                                    var783 = null;
                                } else {
                                    var783 = this._level.map;
                                }
                                var785 = this.cx;
                                var786 = this.cy;
                                var803 = var785 >= 0 && var785 < var783.wid && var786 >= 0 && var786 < var783.hei && var783.collisions[var785 + var786 * var783.wid] & 512 != 0;
                            } else {
                                var803 = false;
                            }
                        }
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            if (this._level == null) {
                                var783 = null;
                            } else {
                                var783 = this._level.map;
                            }
                            var785 = this.cx;
                            var786 = this.cy;
                            var803 = var785 >= 0 && var785 < var783.wid && var786 >= 0 && var786 < var783.hei && var783.collisions[var785 + var786 * var783.wid] & 512 != 0;
                        } else {
                            var803 = false;
                        }
                    }
                } else {
                    var803 = false;
                }
            } else {
                var803 = false;
            }
            var44 = var745 * (var803 ? 1.0 : 0.5);
            var51 = (this.dy + this.bdy) * 0.4;
            var44 += var51;
            var var861: Bool;
            if (this._level != null) {
                var var806: LevelMap;
                if (this._level == null) {
                    var806 = null;
                } else {
                    var806 = this._level.map;
                }
                if (var806 != null) {
                    var var809: LevelMap;
                    if (this._level == null) {
                        var809 = null;
                    } else {
                        var809 = this._level.map;
                    }
                    var cx8: Int;
                    cx8 = this.cx;
                    var var814: Int;
                    var814 = this.cy + 1;
                    var var841: LevelMap;
                    var var843: Int;
                    var var844: Int;
                    if (cx8 < 0 || cx8 >= var809.wid || var814 < 0 || var814 >= var809.hei || var809.collisions[cx8 + var814 * var809.wid] & 1 != 0) {
                        var51 = this.yr;
                        var var833: LevelMap;
                        if (this._level == null) {
                            var833 = null;
                        } else {
                            var833 = this._level.map;
                        }
                        var53 = var833.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                        if (var51 >= var53 && this.dy == 0.0) {
                            var861 = true;
                        } else {
                            if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                                if (this._level == null) {
                                    var841 = null;
                                } else {
                                    var841 = this._level.map;
                                }
                                var843 = this.cx;
                                var844 = this.cy;
                                var861 = var843 >= 0 && var843 < var841.wid && var844 >= 0 && var844 < var841.hei && var841.collisions[var843 + var844 * var841.wid] & 512 != 0;
                            } else {
                                var861 = false;
                            }
                        }
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            if (this._level == null) {
                                var841 = null;
                            } else {
                                var841 = this._level.map;
                            }
                            var843 = this.cx;
                            var844 = this.cy;
                            var861 = var843 >= 0 && var843 < var841.wid && var844 >= 0 && var844 < var841.hei && var841.collisions[var843 + var844 * var841.wid] & 512 != 0;
                        } else {
                            var861 = false;
                        }
                    }
                } else {
                    var861 = false;
                }
            } else {
                var861 = false;
            }
            if (this.forCinematic) {
                var var86: Bool;
                if (this._level != null) {
                    var var868: LevelMap;
                    if (this._level == null) {
                        var868 = null;
                    } else {
                        var868 = this._level.map;
                    }
                    if (var868 != null) {
                        var var871: LevelMap;
                        if (this._level == null) {
                            var871 = null;
                        } else {
                            var871 = this._level.map;
                        }
                        var cx9: Int;
                        cx9 = this.cx;
                        var var876: Int;
                        var876 = this.cy + 1;
                        var var905: LevelMap;
                        var var907: Int;
                        var var908: Int;
                        if (cx9 < 0 || cx9 >= var871.wid || var876 < 0 || var876 >= var871.hei || var871.collisions[cx9 + var876 * var871.wid] & 1 != 0) {
                            var51 = this.yr;
                            var var895: LevelMap;
                            if (this._level == null) {
                                var895 = null;
                            } else {
                                var895 = this._level.map;
                            }
                            var55 = var895.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                            if (var51 >= var55 && this.dy == 0.0) {
                                var86 = true;
                            } else {
                                if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                                    if (this._level == null) {
                                        var905 = null;
                                    } else {
                                        var905 = this._level.map;
                                    }
                                    var907 = this.cx;
                                    var908 = this.cy;
                                    var86 = var907 >= 0 && var907 < var905.wid && var908 >= 0 && var908 < var905.hei && var905.collisions[var907 + var908 * var905.wid] & 512 != 0;
                                } else {
                                    var86 = false;
                                }
                            }
                        } else {
                            if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                                if (this._level == null) {
                                    var905 = null;
                                } else {
                                    var905 = this._level.map;
                                }
                                var907 = this.cx;
                                var908 = this.cy;
                                var86 = var907 >= 0 && var907 < var905.wid && var908 >= 0 && var908 < var905.hei && var905.collisions[var907 + var908 * var905.wid] & 512 != 0;
                            } else {
                                var86 = false;
                            }
                        }
                    } else {
                        var86 = false;
                    }
                } else {
                    var86 = false;
                }
                var var927: Float;
                if (var86) {
                    var927 = 0.75 + 0.25 * Math.cos(this.moveCos * 0.4);
                } else {
                    var927 = 1.0;
                }
                var51 = var927;
            } else {
                var var991: Bool;
                if (this._level != null) {
                    var var930: LevelMap;
                    if (this._level == null) {
                        var930 = null;
                    } else {
                        var930 = this._level.map;
                    }
                    if (var930 != null) {
                        var var933: LevelMap;
                        if (this._level == null) {
                            var933 = null;
                        } else {
                            var933 = this._level.map;
                        }
                        var cx10: Int;
                        cx10 = this.cx;
                        var var938: Int;
                        var938 = this.cy + 1;
                        var var971: LevelMap;
                        var var973: Int;
                        var var974: Int;
                        if (cx10 < 0 || cx10 >= var933.wid || var938 < 0 || var938 >= var933.hei || var933.collisions[cx10 + var938 * var933.wid] & 1 != 0) {
                            var yr5: Float;
                            yr5 = this.yr;
                            var var958: LevelMap;
                            if (this._level == null) {
                                var958 = null;
                            } else {
                                var958 = this._level.map;
                            }
                            var groundYr: Float;
                            groundYr = var958.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                            if (yr5 >= groundYr && this.dy == 0.0) {
                                var991 = true;
                            } else {
                                if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                                    if (this._level == null) {
                                        var971 = null;
                                    } else {
                                        var971 = this._level.map;
                                    }
                                    var973 = this.cx;
                                    var974 = this.cy;
                                    var991 = var973 >= 0 && var973 < var971.wid && var974 >= 0 && var974 < var971.hei && var971.collisions[var973 + var974 * var971.wid] & 512 != 0;
                                } else {
                                    var991 = false;
                                }
                            }
                        } else {
                            if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                                if (this._level == null) {
                                    var971 = null;
                                } else {
                                    var971 = this._level.map;
                                }
                                var973 = this.cx;
                                var974 = this.cy;
                                var991 = var973 >= 0 && var973 < var971.wid && var974 >= 0 && var974 < var971.hei && var971.collisions[var973 + var974 * var971.wid] & 512 != 0;
                            } else {
                                var991 = false;
                            }
                        }
                    } else {
                        var991 = false;
                    }
                } else {
                    var991 = false;
                }
                var var998: Float;
                if (var991) {
                    var998 = 0.9 + 0.1 * Math.cos(this.moveCos * 0.4);
                } else {
                    var998 = 1.0;
                }
                var51 = var998;
            }
            this.rotation = rotation3 + var44 * (var861 ? 1.0 : 0.5) * var51 * super.get_tmod();
        }
        var pcx: Int = 0;
        var pcy: Int = 0;
        var partsLength: Int = this.parts.length;
        for (i in 0...partsLength) {
            var44 = i;
            var var1010: Float;
            var1010 = 6.28 * var44;
            var parts2: Array<HSprite>;
            parts2 = cast this.parts;
            var44 = this.parts.length;
            var a: Float;
            a = this.rotation + var1010 / var44;
            var collisionMode2: CollisionMode;
            collisionMode2 = this.collisionMode;
            var var89: CollisionMode;
            var89 = CollisionMode.None;
            var var1077: Bool;
            if (collisionMode2 != var89) {
                var var1075: Bool;
                if (this._level != null) {
                    var var1016: LevelMap;
                    if (this._level == null) {
                        var1016 = null;
                    } else {
                        var1016 = this._level.map;
                    }
                    if (var1016 != null) {
                        var var1019: LevelMap;
                        if (this._level == null) {
                            var1019 = null;
                        } else {
                            var1019 = this._level.map;
                        }
                        var cx11: Int;
                        cx11 = this.cx;
                        var cy2: Int;
                        cy2 = this.cy;
                        var var1024: Int;
                        var1024 = this.cy + 1;
                        var var1041: Bool;
                        if (cx11 >= 0 && cx11 < var1019.wid && var1024 >= 0 && var1024 < var1019.hei) {
                            var wid2: Int;
                            wid2 = var1019.wid;
                            var1041 = var1019.collisions[cx11 + var1024 * var1019.wid] & 1 != 0;
                        } else {
                            var1041 = true;
                        }
                        var var1057: LevelMap;
                        var var1059: Int;
                        var var1060: Int;
                        if (var1041) {
                            var yr6: Float;
                            yr6 = this.yr;
                            var var1044: LevelMap;
                            if (this._level == null) {
                                var1044 = null;
                            } else {
                                var1044 = this._level.map;
                            }
                            var44 = this.xr;
                            var51 = this.yr;
                            var44 = var1044.getGroundYr(this.cx, this.cy, var44, var51);
                            if (yr6 >= var44 && this.dy == 0.0) {
                                var1075 = true;
                            } else {
                                if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                                    if (this._level == null) {
                                        var1057 = null;
                                    } else {
                                        var1057 = this._level.map;
                                    }
                                    var1059 = this.cx;
                                    var1060 = this.cy;
                                    var1075 = var1059 >= 0 && var1059 < var1057.wid && var1060 >= 0 && var1060 < var1057.hei && var1057.collisions[var1059 + var1060 * var1057.wid] & 512 != 0;
                                } else {
                                    var1075 = false;
                                }
                            }
                        } else {
                            if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                                if (this._level == null) {
                                    var1057 = null;
                                } else {
                                    var1057 = this._level.map;
                                }
                                var1059 = this.cx;
                                var1060 = this.cy;
                                var1075 = var1059 >= 0 && var1059 < var1057.wid && var1060 >= 0 && var1060 < var1057.hei && var1057.collisions[var1059 + var1060 * var1057.wid] & 512 != 0;
                            } else {
                                var1075 = false;
                            }
                        }
                    } else {
                        var1075 = false;
                    }
                } else {
                    var1075 = false;
                }
                var1077 = !var1075;
            } else {
                var1077 = false;
            }
            var fallStretch: Bool;
            fallStretch = var1077 && this.bodyScale >= 0.9;
            var parts3: Array<HSprite>;
            parts3 = cast this.parts;
            var e1: HSprite;
            e1 = this.parts[i];
            var visible2: Bool;
            visible2 = this.visible;
            e1.set_visible(this.visible);
            var spr4: HSprite;
            spr4 = this.spr;
            var sprX: Float;
            sprX = this.spr.x;
            var var1088: Float;
            var1088 = Math.cos(a);
            var var1091: Float;
            var1091 = var1088 * (!fallStretch ? 5 : 3);
            var bodyScale2: Float;
            bodyScale2 = this.bodyScale;
            var tx: Float;
            tx = sprX + var1091 * this.bodyScale;
            var spr5: HSprite;
            spr5 = this.spr;
            var sprY: Float;
            sprY = this.spr.y;
            var var1096: Float;
            var1096 = Math.sin(a);
            var var1099: Float;
            var1099 = var1096 * (!fallStretch ? 8 : 12);
            var bodyScale3: Float;
            bodyScale3 = this.bodyScale;
            var ty: Float;
            ty = sprY + var1099 * this.bodyScale;
            pcx = Std.int(tx / 24.0);
            pcy = Std.int(ty / 24.0);
            var var1109: LevelMap;
            if (this._level == null) {
                var1109 = null;
            } else {
                var1109 = this._level.map;
            }
            var var1127: Bool;
            if (pcx >= 0 && pcx < var1109.wid && pcy >= 0 && pcy < var1109.hei) {
                var wid3: Int;
                wid3 = var1109.wid;
                var1127 = var1109.collisions[pcx + pcy * var1109.wid] & 1 != 0;
            } else {
                var1127 = true;
            }
            var var1148: Bool;
            if (var1127) {
                var var1129: LevelMap;
                if (this._level == null) {
                    var1129 = null;
                } else {
                    var1129 = this._level.map;
                }
                var var1147: Bool;
                if (pcx >= 0 && pcx < var1129.wid && pcy >= 0 && pcy < var1129.hei) {
                    var wid4: Int;
                    wid4 = var1129.wid;
                    var1147 = var1129.collisions[pcx + pcy * var1129.wid] & 64 != 0;
                } else {
                    var1147 = false;
                }
                var1148 = !var1147;
            } else {
                var1148 = false;
            }
            var var1205: Bool;
            if (var1148) {
                var var1150: LevelMap;
                if (this._level == null) {
                    var1150 = null;
                } else {
                    var1150 = this._level.map;
                }
                var var93: Bool;
                if (pcx >= 0 && pcx < var1150.wid && pcy >= 0 && pcy < var1150.hei) {
                    var wid5: Int;
                    wid5 = var1150.wid;
                    if (var1150.collisions[pcx + pcy * var1150.wid] & 8 != 0) {
                        var var1169: Int;
                        var1169 = pcy + 1;
                        var var1186: Bool;
                        if (pcx >= 0 && pcx < var1150.wid && pcy + 1 >= 0 && pcy + 1 < var1150.hei) {
                            var wid6: Int;
                            wid6 = var1150.wid;
                            var1186 = var1150.collisions[pcx + var1169 * var1150.wid] & 1 != 0;
                        } else {
                            var1186 = true;
                        }
                        if (var1186) {
                            if (pcx >= 0 && pcx < var1150.wid && pcy - 1 >= 0 && pcy - 1 < var1150.hei) {
                                var wid7: Int;
                                wid7 = var1150.wid;
                                var93 = var1150.collisions[pcx + (pcy - 1) * var1150.wid] & 512 != 0;
                            } else {
                                var93 = false;
                            }
                        } else {
                            var93 = true;
                        }
                    } else {
                        var93 = false;
                    }
                } else {
                    var93 = false;
                }
                var1205 = !var93;
            } else {
                var1205 = false;
            }
            if (var1205) {
                var var1208: Float;
                var1208 = ty / 24.0;
                ty = Std.int(var1208) * 24;
            }
            e1.posChanged = true;
            var e1X: Float;
            e1X = e1.x;
            var e1X2: Float;
            e1X2 = e1.x;
            var var1216: Float;
            var1216 = tx - e1.x;
            e1.x = e1X + var1216 * 0.75;
            e1.posChanged = true;
            var e1Y: Float;
            e1Y = e1.y;
            var e1Y2: Float;
            e1Y2 = e1.y;
            var var1223: Float;
            var1223 = ty - e1.y;
            e1.y = e1Y + var1223 * 0.75;
            var bodyScale4: Float;
            bodyScale4 = this.bodyScale;
            var var1231: pr.Game;
            var1231 = pr.Game.ME;
            var ftime2: Float;
            ftime2 = var1231.ftime;
            var var1236: Float;
            var1236 = Math.cos(var1231.ftime * 0.031 + i * 0.9);
            e1.posChanged = true;
            e1.scaleX = bodyScale4 * (1.0 + 0.3 * var1236);
            var bodyScale5: Float;
            bodyScale5 = this.bodyScale;
            var var1245: pr.Game;
            var1245 = pr.Game.ME;
            var ftime3: Float;
            ftime3 = var1245.ftime;
            var var1253: Float;
            var1253 = Math.sin(var1245.ftime * 0.042 + i * 1.2);
            e1.posChanged = true;
            e1.scaleY = bodyScale5 * (1.0 + 0.3 * var1253 + (!fallStretch ? 0.0 : 0.2));
            var backParts2: Array<HSprite>;
            backParts2 = cast this.backParts;
            var e2: HSprite;
            e2 = this.backParts[i];
            var visible3: Bool;
            visible3 = this.visible;
            e2.set_visible(this.visible);
            var spr3: HSprite;
            spr3 = this.spr;
            var sprX2: Float;
            sprX2 = this.spr.x;
            var dir2: Int;
            dir2 = this.dir;
            var var1270: Float;
            var1270 = sprX2 + -this.dir;
            var var1271: Float;
            var1271 = Math.cos(a);
            var var1274: Float;
            var1274 = var1271 * (!fallStretch ? 6 : 4);
            var bodyScale6: Float;
            bodyScale6 = this.bodyScale;
            var tx1: Float;
            tx1 = var1270 + var1274 * this.bodyScale;
            var spr6: HSprite;
            spr6 = this.spr;
            var sprY2: Float;
            sprY2 = this.spr.y;
            var var1279: Float;
            var1279 = Math.sin(a);
            var var1282: Float;
            var1282 = var1279 * (!fallStretch ? 9 : 13);
            var bodyScale7: Float;
            bodyScale7 = this.bodyScale;
            var ty1: Float;
            ty1 = sprY2 + var1282 * this.bodyScale;
            pcx = Std.int(tx1 / 24.0);
            pcy = Std.int(ty1 / 24.0);
            var var1292: LevelMap;
            if (this._level == null) {
                var1292 = null;
            } else {
                var1292 = this._level.map;
            }
            var var1310: Bool;
            if (pcx >= 0 && pcx < var1292.wid && pcy >= 0 && pcy < var1292.hei) {
                var wid8: Int;
                wid8 = var1292.wid;
                var1310 = var1292.collisions[pcx + pcy * var1292.wid] & 1 != 0;
            } else {
                var1310 = true;
            }
            var var1330: Bool;
            if (var1310) {
                var var32: LevelMap;
                if (this._level == null) {
                    var32 = null;
                } else {
                    var32 = this._level.map;
                }
                var var1329: Bool;
                if (pcx >= 0 && pcx < var32.wid && pcy >= 0 && pcy < var32.hei) {
                    var wid9: Int;
                    wid9 = var32.wid;
                    var1329 = var32.collisions[pcx + pcy * var32.wid] & 64 != 0;
                } else {
                    var1329 = false;
                }
                var1330 = !var1329;
            } else {
                var1330 = false;
            }
            var var1387: Bool;
            if (var1330) {
                var var1332: LevelMap;
                if (this._level == null) {
                    var1332 = null;
                } else {
                    var1332 = this._level.map;
                }
                var var99: Bool;
                if (pcx >= 0 && pcx < var1332.wid && pcy >= 0 && pcy < var1332.hei) {
                    var wid10: Int;
                    wid10 = var1332.wid;
                    if (var1332.collisions[pcx + pcy * var1332.wid] & 8 != 0) {
                        var var1351: Int;
                        var1351 = pcy + 1;
                        var var1368: Bool;
                        if (pcx >= 0 && pcx < var1332.wid && pcy + 1 >= 0 && pcy + 1 < var1332.hei) {
                            var wid11: Int;
                            wid11 = var1332.wid;
                            var1368 = var1332.collisions[pcx + var1351 * var1332.wid] & 1 != 0;
                        } else {
                            var1368 = true;
                        }
                        if (var1368) {
                            if (pcx >= 0 && pcx < var1332.wid && pcy - 1 >= 0 && pcy - 1 < var1332.hei) {
                                var wid12: Int;
                                wid12 = var1332.wid;
                                var99 = var1332.collisions[pcx + (pcy - 1) * var1332.wid] & 512 != 0;
                            } else {
                                var99 = false;
                            }
                        } else {
                            var99 = true;
                        }
                    } else {
                        var99 = false;
                    }
                } else {
                    var99 = false;
                }
                var1387 = !var99;
            } else {
                var1387 = false;
            }
            if (var1387) {
                var var1390: Float;
                var1390 = ty1 / 24.0;
                ty1 = Std.int(var1390) * 24;
            }
            e2.posChanged = true;
            var e2X: Float;
            e2X = e2.x;
            var e2X2: Float;
            e2X2 = e2.x;
            var var1398: Float;
            var1398 = tx1 - e2.x;
            e2.x = e2X + var1398 * 0.75;
            e2.posChanged = true;
            var e2Y: Float;
            e2Y = e2.y;
            var e2Y2: Float;
            e2Y2 = e2.y;
            var var1405: Float;
            var1405 = ty1 - e2.y;
            e2.y = e2Y + var1405 * 0.75;
            var bodyScale8: Float;
            bodyScale8 = this.bodyScale;
            var var1413: pr.Game;
            var1413 = pr.Game.ME;
            var ftime4: Float;
            ftime4 = var1413.ftime;
            var var1419: Float;
            var1419 = Math.cos(var1413.ftime * 0.031 + i * 1.7);
            e2.posChanged = true;
            e2.scaleX = bodyScale8 * (1.0 + 0.3 * var1419);
            var bodyScale9: Float;
            bodyScale9 = this.bodyScale;
            var var1428: pr.Game;
            var1428 = pr.Game.ME;
            var ftime5: Float;
            ftime5 = var1428.ftime;
            var var1436: Float;
            var1436 = Math.sin(var1428.ftime * 0.042 + i * 0.7);
            e2.posChanged = true;
            e2.scaleY = bodyScale9 * (1.0 + 0.3 * var1436 + (!fallStretch ? 0.0 : 0.2));
        }
        if (this.eye.visible && !this.cd._hasSetS(1910505472, 0.02, false)) {
            var p: HParticle = this.pool.alloc(this.fxSb, this._level.fx.makeFxTile(Assets.fx.getTile("fxDotWhite", 0, (null : libs.heaps.slib.TileFlipMode)), null), Math.random() * 2.0 * (Std.random(2) * 2 - 1), Math.random() * 1.6 * (Std.random(2) * 2 - 1) + 3.0, false, null, null);
            var var1517: Float = 16777215 >>> 16;
            var var1524: Float = var1517 + ((13049661 >>> 16) - var1517) * 1.0;
            p.r = Std.int((var1524 > 0.0 ? var1524 + 0.5 : (var1524 < 0.0 ? var1524 - 0.5 : 0.0))) / 255.0;
            var var1539: Float = 16777215 >>> 8 & 255;
            var var1548: Float = var1539 + ((13049661 >>> 8 & 255) - var1539) * 1.0;
            p.g = Std.int((var1548 > 0.0 ? var1548 + 0.5 : (var1548 < 0.0 ? var1548 - 0.5 : 0.0))) / 255.0;
            var var1561: Float = 16777215 & 255;
            var var1568: Float = var1561 + ((13049661 & 255) - var1561) * 1.0;
            p.b = Std.int((var1568 > 0.0 ? var1568 + 0.5 : (var1568 < 0.0 ? var1568 - 0.5 : 0.0))) / 255.0;
            p.setFadeS(0.2 + Math.random() * 0.2, 0.1, 0.5);
            var random2: Float = Math.random();
            p.scaleX = p.scaleY = 1.0 + random2;
            p.gy = -(0.02 + Math.random() * 0.06999999999999999);
            p.dr = Math.random() * 0.1 * (Std.random(2) * 2 - 1);
            p.frictX = p.frictY = 0.9;
            p.rotation = Math.random() * 6.28;
            p.scaleMul = 0.97;
            p.set_lifeS(0.2 + Math.random() * 0.3);
            p = this.pool.alloc(this.fxSb, this._level.fx.makeFxTile(Assets.fx.getTile("fxDotWhite", 0, (null : libs.heaps.slib.TileFlipMode)), null), Math.random() * 2.0 * (Std.random(2) * 2 - 1), Math.random() * 1.6 * (Std.random(2) * 2 - 1) + 3.0, false, null, null);
            var var1663: Float = 16777215 >>> 16;
            var var1670: Float = var1663 + ((13049661 >>> 16) - var1663) * 1.0;
            p.r = Std.int((var1670 > 0.0 ? var1670 + 0.5 : (var1670 < 0.0 ? var1670 - 0.5 : 0.0))) / 255.0;
            var var1685: Float = 16777215 >>> 8 & 255;
            var var1694: Float = var1685 + ((13049661 >>> 8 & 255) - var1685) * 1.0;
            p.g = Std.int((var1694 > 0.0 ? var1694 + 0.5 : (var1694 < 0.0 ? var1694 - 0.5 : 0.0))) / 255.0;
            var var1707: Float = 16777215 & 255;
            var var1714: Float = var1707 + ((13049661 & 255) - var1707) * 1.0;
            p.b = Std.int((var1714 > 0.0 ? var1714 + 0.5 : (var1714 < 0.0 ? var1714 - 0.5 : 0.0))) / 255.0;
            p.setFadeS(0.2 + Math.random() * 0.2, 0.1, 0.5);
            var random3: Float = Math.random();
            p.scaleX = p.scaleY = 1.0 + random3;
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
                var var1780: Float;
                if (this.spr != null) {
                    var1780 = this.spr.x;
                } else {
                    var cx12: Int;
                    cx12 = this.cx;
                    var cx13: Float;
                    cx13 = this.cx;
                    var xr2: Float;
                    xr2 = this.xr;
                    var1780 = (cx13 + this.xr) * 24.0;
                }
                var var1788: Float;
                if (this.spr != null) {
                    var1788 = this.spr.y;
                } else {
                    var cy3: Int;
                    cy3 = this.cy;
                    var cy4: Float;
                    cy4 = this.cy;
                    var yr7: Float;
                    yr7 = this.yr;
                    var1788 = (cy4 + this.yr) * 24.0;
                }
                var hei4: Float;
                hei4 = this.hei;
                var var1797: Float;
                var1797 = var1788 - this.hei * 0.5;
                var var1798: pr.Level;
                var1798 = this._level;
                var game2: pr.Game;
                game2 = this._level.game;
                var hero2: en.Hero;
                hero2 = game2.hero;
                var headX2: Float;
                headX2 = game2.hero.get_headX();
                var var1801: pr.Level;
                var1801 = this._level;
                var game3: pr.Game;
                game3 = this._level.game;
                var hero3: en.Hero;
                hero3 = game3.hero;
                var headY2: Float;
                headY2 = game3.hero.get_headY();
                var cd8: tool.Cooldown;
                cd8 = this.cd;
                var exists2: Bool;
                exists2 = this.cd.fastCheck.exists(1166016512);
                var var1810: Float;
                if (exists2) {
                    var1810 = 1.0;
                } else {
                    var var1811: pr.Level;
                    var1811 = this._level;
                    var gameHero2: en.Hero;
                    gameHero2 = this._level.game.hero;
                    var var1815: Float;
                    if (gameHero2 == null) {
                        var1815 = 99999.0;
                    } else {
                        var var1817: Float;
                        if (gameHero2 == null) {
                            var1817 = 99999.0;
                        } else {
                            var cx14: Int;
                            cx14 = this.cx;
                            var cx15: Float;
                            cx15 = this.cx;
                            var xr3: Float;
                            xr3 = this.xr;
                            var var1822: Float;
                            var1822 = cx15 + this.xr;
                            var cx16: Int;
                            cx16 = gameHero2.cx;
                            var cx17: Float;
                            cx17 = gameHero2.cx;
                            var xr4: Float;
                            xr4 = gameHero2.xr;
                            var var1827: Float;
                            var1827 = var1822 - (cx17 + gameHero2.xr);
                            var cy5: Int;
                            cy5 = this.cy;
                            var cy6: Float;
                            cy6 = this.cy;
                            var yr8: Float;
                            yr8 = this.yr;
                            var var1831: Float;
                            var1831 = cy6 + this.yr;
                            var hei2: Float;
                            hei2 = this.hei;
                            var var1833: Float;
                            var1833 = var1831 - 0.020833333333333332 * this.hei;
                            var cy7: Int;
                            cy7 = gameHero2.cy;
                            var cy8: Float;
                            cy8 = gameHero2.cy;
                            var yr9: Float;
                            yr9 = gameHero2.yr;
                            var var1837: Float;
                            var1837 = cy8 + gameHero2.yr;
                            var hei3: Float;
                            hei3 = gameHero2.hei;
                            var var1839: Float;
                            var1839 = var1837 - 0.020833333333333332 * gameHero2.hei;
                            var1817 = var1827 * var1827 + (var1833 - var1839) * (var1833 - var1839);
                        }
                        var1815 = Math.sqrt(var1817);
                    }
                    var var1847: Float;
                    var1847 = var1815 / (cast 18);
                    var1810 = (var1847 < 0.0 ? 0.0 : (var1847 > 1.0 ? 1.0 : var1847));
                }
                e.render(var1780, var1797, headX2, headY2, var1810);
                var visible4: Bool;
                visible4 = this.visible;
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
                    var var80: Float;
                    var80 = this.cx + this.xr - (e.cx + e.xr);
                    var var93: Float;
                    var93 = this.cy + this.yr - 0.020833333333333332 * this.hei - (e.cy + e.yr - 0.020833333333333332 * e.hei);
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
                    var var116: Float;
                    var116 = this.cx + this.xr - (e.cx + e.xr);
                    var var131: Float;
                    var131 = this.cy + this.yr - 0.020833333333333332 * this.hei - (e.cy + e.yr - 0.020833333333333332 * e.hei);
                    var106 = var116 * var116 + var131 * var131;
                }
                var104 = Math.sqrt(var106);
            }
            var19 = var104 > 2.0;
        }
        var var732: Bool;
        if (!var19) {
            var var26: Bool;
            if (!Std.is(e, en.inter.Door) && !Std.is(e, en.active.EtheralDoorSocle)) {
                var26 = false;
            } else {
                var var24: LevelMap;
                if (this._level == null) {
                    var24 = null;
                } else {
                    var24 = this._level.map;
                }
                var eCx: Int;
                eCx = e.cx;
                var eCy: Int;
                eCy = e.cy;
                var26 = eCx < 0 || eCx >= var24.wid || eCy < 0 || eCy >= var24.hei || var24.collisions[eCx + eCy * var24.wid] & 1 != 0;
            }
            var var166: Bool;
            if (var26) {
                var166 = super.sightCheckCase(e.cx - 1, e.cy, false, null) || super.sightCheckCase(e.cx + 1, e.cy, false, null);
            } else {
                var var175: Int;
                var175 = Std.int((this.cx + this.xr) * 24.0 / 24.0);
                var var188: Int;
                var188 = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
                var var197: Int;
                var197 = Std.int((e.cx + e.xr) * 24.0 / 24.0);
                var var210: Int;
                var210 = Std.int(((e.cy + e.yr) * 24.0 - e.hei * 0.5) / 24.0);
                if (null != null) {
                    var var211: Int;
                    var211 = var175;
                    var var36: Int;
                    var36 = var188;
                    var var37: Int;
                    var37 = var197;
                    var var38: Int;
                    var38 = var210;
                    var var213: LevelMap;
                    if (this._level == null) {
                        var213 = null;
                    } else {
                        var213 = this._level.map;
                    }
                    var var29: LevelMap;
                    var var44: Bool;
                    if (var175 >= 0 && var175 < var213.wid && var188 >= 0 && var188 < var213.hei) {
                        if (var175 < 0 || var175 >= var213.wid || var188 < 0 || var188 >= var213.hei || var213.collisions[var175 + var188 * var213.wid] & 1 != 0 && var213.collisions[var175 + var188 * var213.wid] & 4 == 0) {
                            if (false) {
                                if (this._level == null) {
                                    var29 = null;
                                } else {
                                    var29 = this._level.map;
                                }
                                if (var175 >= 0 && var175 < var29.wid && var188 >= 0 && var188 < var29.hei) {
                                    if (var29.collisions[var175 + var188 * var29.wid] & 8 != 0) {
                                        if (var175 < 0 || var175 >= var29.wid || var188 + 1 < 0 || var188 + 1 >= var29.hei || var29.collisions[var175 + (var188 + 1) * var29.wid] & 1 != 0) {
                                            var44 = var175 >= 0 && var175 < var29.wid && var188 - 1 >= 0 && var188 - 1 < var29.hei && var29.collisions[var175 + (var188 - 1) * var29.wid] & 512 != 0;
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
                    } else {
                        if (false) {
                            if (this._level == null) {
                                var29 = null;
                            } else {
                                var29 = this._level.map;
                            }
                            if (var175 >= 0 && var175 < var29.wid && var188 >= 0 && var188 < var29.hei) {
                                if (var29.collisions[var175 + var188 * var29.wid] & 8 != 0) {
                                    if (var175 < 0 || var175 >= var29.wid || var188 + 1 < 0 || var188 + 1 >= var29.hei || var29.collisions[var175 + (var188 + 1) * var29.wid] & 1 != 0) {
                                        var44 = var175 >= 0 && var175 < var29.wid && var188 - 1 >= 0 && var188 - 1 < var29.hei && var29.collisions[var175 + (var188 - 1) * var29.wid] & 512 != 0;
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
                    }
                    var var47: Bool;
                    if (!var44) {
                        var var299: LevelMap;
                        if (this._level == null) {
                            var299 = null;
                        } else {
                            var299 = this._level.map;
                        }
                        var var301: Int;
                        var301 = cast(null, Int);
                        var var304: Int;
                        var304 = var175 + var188 * var299.wid;
                        if (var304 >= var299.fastSpots.length) {
                            var47 = false;
                        } else {
                            var var48: SpotFlags;
                            var48 = var299.fastSpots[var304];
                            if (var48 != null) {
                                var var309: Int;
                                if (var301 > 31) {
                                    var309 = var48.high;
                                } else {
                                    var309 = var48.low;
                                }
                                var47 = var309 & 1 << var301 != 0;
                            } else {
                                var47 = false;
                            }
                        }
                    } else {
                        var47 = true;
                    }
                    var var425: Bool;
                    if (var47) {
                        var var315: LevelMap;
                        if (this._level == null) {
                            var315 = null;
                        } else {
                            var315 = this._level.map;
                        }
                        var var42: LevelMap;
                        var var50: Bool;
                        if (var197 >= 0 && var197 < var315.wid && var210 >= 0 && var210 < var315.hei) {
                            if (var197 < 0 || var197 >= var315.wid || var210 < 0 || var210 >= var315.hei || var315.collisions[var197 + var210 * var315.wid] & 1 != 0 && var315.collisions[var197 + var210 * var315.wid] & 4 == 0) {
                                if (false) {
                                    if (this._level == null) {
                                        var42 = null;
                                    } else {
                                        var42 = this._level.map;
                                    }
                                    if (var197 >= 0 && var197 < var42.wid && var210 >= 0 && var210 < var42.hei) {
                                        if (var42.collisions[var197 + var210 * var42.wid] & 8 != 0) {
                                            if (var197 < 0 || var197 >= var42.wid || var210 + 1 < 0 || var210 + 1 >= var42.hei || var42.collisions[var197 + (var210 + 1) * var42.wid] & 1 != 0) {
                                                var50 = var197 >= 0 && var197 < var42.wid && var210 - 1 >= 0 && var210 - 1 < var42.hei && var42.collisions[var197 + (var210 - 1) * var42.wid] & 512 != 0;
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
                        } else {
                            if (false) {
                                if (this._level == null) {
                                    var42 = null;
                                } else {
                                    var42 = this._level.map;
                                }
                                if (var197 >= 0 && var197 < var42.wid && var210 >= 0 && var210 < var42.hei) {
                                    if (var42.collisions[var197 + var210 * var42.wid] & 8 != 0) {
                                        if (var197 < 0 || var197 >= var42.wid || var210 + 1 < 0 || var210 + 1 >= var42.hei || var42.collisions[var197 + (var210 + 1) * var42.wid] & 1 != 0) {
                                            var50 = var197 >= 0 && var197 < var42.wid && var210 - 1 >= 0 && var210 - 1 < var42.hei && var42.collisions[var197 + (var210 - 1) * var42.wid] & 512 != 0;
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
                        }
                        var var51: Bool;
                        if (!var50) {
                            var var406: LevelMap;
                            if (this._level == null) {
                                var406 = null;
                            } else {
                                var406 = this._level.map;
                            }
                            var var408: Int;
                            var408 = cast(null, Int);
                            var var411: Int;
                            var411 = var197 + var210 * var406.wid;
                            if (var411 >= var406.fastSpots.length) {
                                var51 = false;
                            } else {
                                var var416: SpotFlags;
                                var416 = var406.fastSpots[var411];
                                if (var416 != null) {
                                    var var420: Int;
                                    if (var408 > 31) {
                                        var420 = var416.high;
                                    } else {
                                        var420 = var416.low;
                                    }
                                    var51 = var420 & 1 << var408 != 0;
                                } else {
                                    var51 = false;
                                }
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
                        if (var431 > var433) {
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
                        var440 = Math.floor((var38 - var36 < 0 ? -var438 : var438));
                        var var444: Int;
                        var444 = Math.floor(var437 / 2.0);
                        var var55: Int;
                        var55 = var36;
                        var var56: Int;
                        var56 = (var36 < var38 ? 1 : -1);
                        var var445: Bool;
                        var445 = true;
                        if (var434) {
                            var var58: Int;
                            var58 = var37 + 1;
                            for (var446 in var211...var58) {
                                var var448: LevelMap;
                                if (this._level == null) {
                                    var448 = null;
                                } else {
                                    var448 = this._level.map;
                                }
                                var var481: LevelMap;
                                var var64: Bool;
                                if (var55 >= 0 && var55 < var448.wid && var446 >= 0 && var446 < var448.hei) {
                                    var var467: Bool;
                                    if (var55 >= 0 && var55 < var448.wid && var446 >= 0 && var446 < var448.hei) {
                                        var wid2: Int;
                                        wid2 = var448.wid;
                                        var467 = var448.collisions[var55 + var446 * var448.wid] & 1 != 0;
                                    } else {
                                        var467 = true;
                                    }
                                    if (var467) {
                                        var wid3: Int;
                                        wid3 = var448.wid;
                                        if (var448.collisions[var55 + var446 * var448.wid] & 4 == 0) {
                                            if (false) {
                                                if (this._level == null) {
                                                    var481 = null;
                                                } else {
                                                    var481 = this._level.map;
                                                }
                                                if (var55 >= 0 && var55 < var481.wid && var446 >= 0 && var446 < var481.hei) {
                                                    if (var481.collisions[var55 + var446 * var481.wid] & 8 != 0) {
                                                        if (var55 < 0 || var55 >= var481.wid || var446 + 1 < 0 || var446 + 1 >= var481.hei || var481.collisions[var55 + (var446 + 1) * var481.wid] & 1 != 0) {
                                                            var64 = var55 >= 0 && var55 < var481.wid && var446 - 1 >= 0 && var446 - 1 < var481.hei && var481.collisions[var55 + (var446 - 1) * var481.wid] & 512 != 0;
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
                                    } else {
                                        var64 = true;
                                    }
                                } else {
                                    if (false) {
                                        if (this._level == null) {
                                            var481 = null;
                                        } else {
                                            var481 = this._level.map;
                                        }
                                        if (var55 >= 0 && var55 < var481.wid && var446 >= 0 && var446 < var481.hei) {
                                            if (var481.collisions[var55 + var446 * var481.wid] & 8 != 0) {
                                                if (var55 < 0 || var55 >= var481.wid || var446 + 1 < 0 || var446 + 1 >= var481.hei || var481.collisions[var55 + (var446 + 1) * var481.wid] & 1 != 0) {
                                                    var64 = var55 >= 0 && var55 < var481.wid && var446 - 1 >= 0 && var446 - 1 < var481.hei && var481.collisions[var55 + (var446 - 1) * var481.wid] & 512 != 0;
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
                                }
                                var var66: Bool;
                                if (!var64) {
                                    var var535: LevelMap;
                                    if (this._level == null) {
                                        var535 = null;
                                    } else {
                                        var535 = this._level.map;
                                    }
                                    var var537: Int;
                                    var537 = cast(null, Int);
                                    var wid4: Int;
                                    wid4 = var535.wid;
                                    var var540: Int;
                                    var540 = var55 + var446 * var535.wid;
                                    if (var540 >= var535.fastSpots.length) {
                                        var66 = false;
                                    } else {
                                        var var545: SpotFlags;
                                        var545 = var535.fastSpots[var540];
                                        if (var545 != null) {
                                            var var549: Int;
                                            if (var537 > 31) {
                                                var549 = var545.high;
                                            } else {
                                                var549 = var545.low;
                                            }
                                            var66 = var549 & 1 << var537 != 0;
                                        } else {
                                            var66 = false;
                                        }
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
                            var var561: Int;
                            var561 = var37 + 1;
                            for (var562 in var211...var561) {
                                var var564: LevelMap;
                                if (this._level == null) {
                                    var564 = null;
                                } else {
                                    var564 = this._level.map;
                                }
                                var var600: LevelMap;
                                var var655: Bool;
                                if (var562 >= 0 && var562 < var564.wid && var55 >= 0 && var55 < var564.hei) {
                                    var var586: Bool;
                                    if (var562 >= 0 && var562 < var564.wid && var55 >= 0 && var55 < var564.hei) {
                                        var wid5: Int;
                                        wid5 = var564.wid;
                                        var586 = var564.collisions[var562 + var55 * var564.wid] & 1 != 0;
                                    } else {
                                        var586 = true;
                                    }
                                    if (var586) {
                                        var wid6: Int;
                                        wid6 = var564.wid;
                                        if (var564.collisions[var562 + var55 * var564.wid] & 4 == 0) {
                                            if (false) {
                                                if (this._level == null) {
                                                    var600 = null;
                                                } else {
                                                    var600 = this._level.map;
                                                }
                                                if (var562 >= 0 && var562 < var600.wid && var55 >= 0 && var55 < var600.hei) {
                                                    if (var600.collisions[var562 + var55 * var600.wid] & 8 != 0) {
                                                        if (var562 < 0 || var562 >= var600.wid || var55 + 1 < 0 || var55 + 1 >= var600.hei || var600.collisions[var562 + (var55 + 1) * var600.wid] & 1 != 0) {
                                                            var655 = var562 >= 0 && var562 < var600.wid && var55 - 1 >= 0 && var55 - 1 < var600.hei && var600.collisions[var562 + (var55 - 1) * var600.wid] & 512 != 0;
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
                                    } else {
                                        var655 = true;
                                    }
                                } else {
                                    if (false) {
                                        if (this._level == null) {
                                            var600 = null;
                                        } else {
                                            var600 = this._level.map;
                                        }
                                        if (var562 >= 0 && var562 < var600.wid && var55 >= 0 && var55 < var600.hei) {
                                            if (var600.collisions[var562 + var55 * var600.wid] & 8 != 0) {
                                                if (var562 < 0 || var562 >= var600.wid || var55 + 1 < 0 || var55 + 1 >= var600.hei || var600.collisions[var562 + (var55 + 1) * var600.wid] & 1 != 0) {
                                                    var655 = var562 >= 0 && var562 < var600.wid && var55 - 1 >= 0 && var55 - 1 < var600.hei && var600.collisions[var562 + (var55 - 1) * var600.wid] & 512 != 0;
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
                                }
                                var var665: Bool;
                                if (!var655) {
                                    var var657: LevelMap;
                                    if (this._level == null) {
                                        var657 = null;
                                    } else {
                                        var657 = this._level.map;
                                    }
                                    var var659: Int;
                                    var659 = cast(null, Int);
                                    var wid7: Int;
                                    wid7 = var657.wid;
                                    var var662: Int;
                                    var662 = var562 + var55 * var657.wid;
                                    if (var662 >= var657.fastSpots.length) {
                                        var665 = false;
                                    } else {
                                        var var668: SpotFlags;
                                        var668 = var657.fastSpots[var662];
                                        if (var668 != null) {
                                            var var672: Int;
                                            if (var659 > 31) {
                                                var672 = var668.high;
                                            } else {
                                                var672 = var668.low;
                                            }
                                            var665 = var672 & 1 << var659 != 0;
                                        } else {
                                            var665 = false;
                                        }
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
                    var var67: ((Int, Int) -> Bool);
                    if (false) {
                        var67 = this.isPositionEmptyWithoutOneWay;
                    } else {
                        var67 = this.isPositionEmpty;
                    }
                    if (var67(var175, var188) && var67(var197, var210)) {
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
                        if (var692 > var694) {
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
                        var703 = Math.floor((var685 - var683 < 0 ? -var699 : var699));
                        var var707: Int;
                        var707 = Math.floor(var698 / 2.0);
                        var var708: Int;
                        var708 = var683;
                        var var709: Int;
                        var709 = (var683 < var685 ? 1 : -1);
                        var var710: Bool;
                        var710 = true;
                        if (var695) {
                            var var713: Int;
                            var713 = var684 + 1;
                            for (var714 in var682...var713) {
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
                            var var723: Int;
                            var723 = var684 + 1;
                            for (var724 in var682...var723) {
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
                    } else {
                        var166 = false;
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
        if (this.cd.fastCheck.exists(1170210816)) {
            this.bdx = this.dir * 0.95;
        }
        if (!this._level.game.hasCinematic()) {
            this.hasGravity = this.victim == null && !this.cd.fastCheck.exists(1170210816) && !this.wallClimbing && !this.cd.fastCheck.exists(1166016512);
        }
        var a1: Float;
        var var8: Float;
        var var16: Float;
        if (this.cd.fastCheck.exists(1166016512)) {
            var gameHero: en.Hero = this._level.game.hero;
            if (gameHero == null) {
                a1 = 0.0;
            } else {
                var var168: Float;
                var168 = gameHero.get_headY() - 4.0 - ((this.cy + this.yr) * 24.0 - this.hei * 0.5);
                var8 = gameHero.get_headX();
                var8 -= (this.cx + this.xr) * 24.0;
                a1 = Math.atan2(var168, var8);
            }
            this.dx += Math.cos(a1) * 0.45;
            this.dy += Math.sin(a1) * 0.45;
            var var178: Float = Math.atan2(this.dy, this.dx);
            var16 = a1;
            while (var16 < -3.141592653589793) {
                var16 += 6.283185307179586;
            }
            while (var16 > 3.141592653589793) {
                var16 -= 6.283185307179586;
            }
            var var183: Float = var178;
            while (var183 < -3.141592653589793) {
                var183 += 6.283185307179586;
            }
            while (var183 > 3.141592653589793) {
                var183 -= 6.283185307179586;
            }
            var var189: Float = var16 - var183;
            while (var189 < -3.141592653589793) {
                var189 += 6.283185307179586;
            }
            while (var189 > 3.141592653589793) {
                var189 -= 6.283185307179586;
            }
            this.frict = ((var189 < 0.0 ? -var189 : var189) >= 0.8 ? 0.5 : 0.8);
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
                var oldPos2: tool.CPoint;
                oldPos2 = this.oldPos;
                oldPos2.cx = this.cx;
                oldPos2.cy = this.cy;
            }
        }
        var var29: LevelMap;
        var var35: Bool;
        var var263: Bool;
        if (this.focused != null) {
            if (this._level != null) {
                var var26: LevelMap;
                if (this._level == null) {
                    var26 = null;
                } else {
                    var26 = this._level.map;
                }
                if (var26 != null) {
                    var var214: LevelMap;
                    if (this._level == null) {
                        var214 = null;
                    } else {
                        var214 = this._level.map;
                    }
                    var cx2: Int;
                    cx2 = this.cx;
                    var var218: Int;
                    var218 = this.cy + 1;
                    var var243: LevelMap;
                    var var245: Int;
                    var var246: Int;
                    if (cx2 < 0 || cx2 >= var214.wid || var218 < 0 || var218 >= var214.hei || var214.collisions[cx2 + var218 * var214.wid] & 1 != 0) {
                        var yr2: Float;
                        yr2 = this.yr;
                        if (this._level == null) {
                            var29 = null;
                        } else {
                            var29 = this._level.map;
                        }
                        var8 = var29.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                        if (yr2 >= var8 && this.dy == 0.0) {
                            var35 = true;
                        } else {
                            if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                                if (this._level == null) {
                                    var243 = null;
                                } else {
                                    var243 = this._level.map;
                                }
                                var245 = this.cx;
                                var246 = this.cy;
                                var35 = var245 >= 0 && var245 < var243.wid && var246 >= 0 && var246 < var243.hei && var243.collisions[var245 + var246 * var243.wid] & 512 != 0;
                            } else {
                                var35 = false;
                            }
                        }
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            if (this._level == null) {
                                var243 = null;
                            } else {
                                var243 = this._level.map;
                            }
                            var245 = this.cx;
                            var246 = this.cy;
                            var35 = var245 >= 0 && var245 < var243.wid && var246 >= 0 && var246 < var243.hei && var243.collisions[var245 + var246 * var243.wid] & 512 != 0;
                        } else {
                            var35 = false;
                        }
                    }
                } else {
                    var35 = false;
                }
            } else {
                var35 = false;
            }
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
                var gameHero2: en.Hero;
                gameHero2 = this._level.game.hero;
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
        var var52: Bool;
        var var369: Int;
        var yr3: Float;
        var var483: LevelMap;
        var var603: Bool;
        var var632: LevelMap;
        var cx6: Int;
        var var637: Int;
        var yr5: Float;
        var groundYr3: Float;
        var controller3: tool.Controller.ControllerAccess;
        var var37: LevelMap;
        var var107: Bool;
        if (!this.cd.fastCheck.exists(1166016512)) {
            var var291: Bool;
            if (!this.cd.fastCheck.exists(1166016512)) {
                var controller2: tool.Controller.ControllerAccess;
                controller2 = this.controller;
                var291 = controller2.manualLock || controller2.parent.isLocked || controller2.parent.exclusiveId != null && controller2.parent.exclusiveId != controller2.id || Sys.time() < controller2.parent.suspendTimer;
            } else {
                var291 = true;
            }
            var jumpKeyDown: Bool;
            if (!var291 && !this.forCinematic && !this._level.game.hasCinematic() && !this.cd.fastCheck.exists(255852544) && !this.cd.fastCheck.exists(801112064)) {
                var controller4: tool.Controller.ControllerAccess;
                controller4 = this.controller;
                if (!controller4.manualLock && !controller4.parent.isLocked && (controller4.parent.exclusiveId == null || controller4.parent.exclusiveId == controller4.id) && !(Sys.time() < controller4.parent.suspendTimer)) {
                    var parent3: tool.Controller;
                    parent3 = controller4.parent;
                    if (!parent3.padIsDown(parent3.get_bindings().padA[0]) && !parent3.padIsDown(parent3.get_bindings().padB[0]) && !parent3.padIsDown(parent3.get_bindings().padC[0])) {
                        var var343: Int;
                        var343 = parent3.get_bindings().primary[0];
                        var var352: Bool;
                        if (parent3.mode & tool.Controller.ENABLE_KEY != 0 && var343 >= 0) {
                            var352 = hxd.Key.isDown(var343);
                        } else {
                            var352 = false;
                        }
                        if (!var352) {
                            var var356: Int;
                            var356 = parent3.get_bindings().secondary[0];
                            if (parent3.mode & tool.Controller.ENABLE_KEY != 0 && var356 >= 0) {
                                var52 = hxd.Key.isDown(var356);
                            } else {
                                var52 = false;
                            }
                        } else {
                            var52 = true;
                        }
                        if (!var52) {
                            var369 = parent3.get_bindings().third[0];
                            var var53: Bool;
                            if (parent3.mode & tool.Controller.ENABLE_KEY != 0 && var369 >= 0) {
                                var53 = hxd.Key.isDown(var369);
                            } else {
                                var53 = false;
                            }
                            jumpKeyDown = var53;
                        } else {
                            jumpKeyDown = true;
                        }
                    } else {
                        jumpKeyDown = true;
                    }
                } else {
                    jumpKeyDown = false;
                }
            } else {
                jumpKeyDown = false;
            }
            if (jumpKeyDown && this.jumpExtra > 0) {
                this.jumpExtra--;
                this.dy -= 0.15;
            }
            var var455: Bool;
            if (this.jumpExtra > 0) {
                if (this._level != null) {
                    var var393: LevelMap;
                    if (this._level == null) {
                        var393 = null;
                    } else {
                        var393 = this._level.map;
                    }
                    if (var393 != null) {
                        var var396: LevelMap;
                        if (this._level == null) {
                            var396 = null;
                        } else {
                            var396 = this._level.map;
                        }
                        var cx3: Int;
                        cx3 = this.cx;
                        var var401: Int;
                        var401 = this.cy + 1;
                        var var435: LevelMap;
                        var var437: Int;
                        var var438: Int;
                        if (cx3 < 0 || cx3 >= var396.wid || var401 < 0 || var401 >= var396.hei || var396.collisions[cx3 + var401 * var396.wid] & 1 != 0) {
                            yr3 = this.yr;
                            var var421: LevelMap;
                            if (this._level == null) {
                                var421 = null;
                            } else {
                                var421 = this._level.map;
                            }
                            var16 = var421.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                            if (yr3 >= var16 && this.dy == 0.0) {
                                var455 = true;
                            } else {
                                if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                                    if (this._level == null) {
                                        var435 = null;
                                    } else {
                                        var435 = this._level.map;
                                    }
                                    var437 = this.cx;
                                    var438 = this.cy;
                                    var455 = var437 >= 0 && var437 < var435.wid && var438 >= 0 && var438 < var435.hei && var435.collisions[var437 + var438 * var435.wid] & 512 != 0;
                                } else {
                                    var455 = false;
                                }
                            }
                        } else {
                            if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                                if (this._level == null) {
                                    var435 = null;
                                } else {
                                    var435 = this._level.map;
                                }
                                var437 = this.cx;
                                var438 = this.cy;
                                var455 = var437 >= 0 && var437 < var435.wid && var438 >= 0 && var438 < var435.hei && var435.collisions[var437 + var438 * var435.wid] & 512 != 0;
                            } else {
                                var455 = false;
                            }
                        }
                    } else {
                        var455 = false;
                    }
                } else {
                    var455 = false;
                }
            } else {
                var455 = false;
            }
            if (var455) {
                this.jumpExtra = 0;
            }
            var var54: Float;
            if (this.frameWalkSpd > 0.0) {
                var accelFactor2: Float;
                accelFactor2 = this.accelFactor;
                var var462: Float;
                var462 = 1.0 - this.accelFactor;
                this.accelFactor = accelFactor2 + var462 * (this.forCinematic ? 0.15 : 0.6);
                var dx2: Float;
                dx2 = this.dx;
                var var476: Float;
                var476 = (this.forCinematic ? 0.2 : 0.25) * this.accelFactor * this.dir * this.frameWalkSpd;
                var var542: Float;
                if (this.forCinematic) {
                    var var55: Bool;
                    if (this._level != null) {
                        var var480: LevelMap;
                        if (this._level == null) {
                            var480 = null;
                        } else {
                            var480 = this._level.map;
                        }
                        if (var480 != null) {
                            if (this._level == null) {
                                var483 = null;
                            } else {
                                var483 = this._level.map;
                            }
                            var cx4: Int;
                            cx4 = this.cx;
                            var var488: Int;
                            var488 = this.cy + 1;
                            var var520: LevelMap;
                            var var522: Int;
                            var var523: Int;
                            if (cx4 < 0 || cx4 >= var483.wid || var488 < 0 || var488 >= var483.hei || var483.collisions[cx4 + var488 * var483.wid] & 1 != 0) {
                                var yr4: Float;
                                yr4 = this.yr;
                                var var508: LevelMap;
                                if (this._level == null) {
                                    var508 = null;
                                } else {
                                    var508 = this._level.map;
                                }
                                var groundYr: Float;
                                groundYr = var508.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                                if (yr4 >= groundYr && this.dy == 0.0) {
                                    var55 = true;
                                } else {
                                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                                        if (this._level == null) {
                                            var520 = null;
                                        } else {
                                            var520 = this._level.map;
                                        }
                                        var522 = this.cx;
                                        var523 = this.cy;
                                        var55 = var522 >= 0 && var522 < var520.wid && var523 >= 0 && var523 < var520.hei && var520.collisions[var522 + var523 * var520.wid] & 512 != 0;
                                    } else {
                                        var55 = false;
                                    }
                                }
                            } else {
                                if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                                    if (this._level == null) {
                                        var520 = null;
                                    } else {
                                        var520 = this._level.map;
                                    }
                                    var522 = this.cx;
                                    var523 = this.cy;
                                    var55 = var522 >= 0 && var522 < var520.wid && var523 >= 0 && var523 < var520.hei && var520.collisions[var522 + var523 * var520.wid] & 512 != 0;
                                } else {
                                    var55 = false;
                                }
                            }
                        } else {
                            var55 = false;
                        }
                    } else {
                        var55 = false;
                    }
                    if (var55) {
                        var54 = 0.75 + 0.25 * Math.cos(this.moveCos * 0.4);
                    } else {
                        var54 = 1.0;
                    }
                    var542 = var54;
                } else {
                    if (this._level != null) {
                        var var545: LevelMap;
                        if (this._level == null) {
                            var545 = null;
                        } else {
                            var545 = this._level.map;
                        }
                        if (var545 != null) {
                            var var548: LevelMap;
                            if (this._level == null) {
                                var548 = null;
                            } else {
                                var548 = this._level.map;
                            }
                            var cx5: Int;
                            cx5 = this.cx;
                            var var553: Int;
                            var553 = this.cy + 1;
                            var var583: LevelMap;
                            var var585: Int;
                            var var586: Int;
                            if (cx5 < 0 || cx5 >= var548.wid || var553 < 0 || var553 >= var548.hei || var548.collisions[cx5 + var553 * var548.wid] & 1 != 0) {
                                var54 = this.yr;
                                var var572: LevelMap;
                                if (this._level == null) {
                                    var572 = null;
                                } else {
                                    var572 = this._level.map;
                                }
                                var groundYr2: Float;
                                groundYr2 = var572.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                                if (var54 >= groundYr2 && this.dy == 0.0) {
                                    var603 = true;
                                } else {
                                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                                        if (this._level == null) {
                                            var583 = null;
                                        } else {
                                            var583 = this._level.map;
                                        }
                                        var585 = this.cx;
                                        var586 = this.cy;
                                        var603 = var585 >= 0 && var585 < var583.wid && var586 >= 0 && var586 < var583.hei && var583.collisions[var585 + var586 * var583.wid] & 512 != 0;
                                    } else {
                                        var603 = false;
                                    }
                                }
                            } else {
                                if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                                    if (this._level == null) {
                                        var583 = null;
                                    } else {
                                        var583 = this._level.map;
                                    }
                                    var585 = this.cx;
                                    var586 = this.cy;
                                    var603 = var585 >= 0 && var585 < var583.wid && var586 >= 0 && var586 < var583.hei && var583.collisions[var585 + var586 * var583.wid] & 512 != 0;
                                } else {
                                    var603 = false;
                                }
                            }
                        } else {
                            var603 = false;
                        }
                    } else {
                        var603 = false;
                    }
                    if (var603) {
                        var54 = 0.9 + 0.1 * Math.cos(this.moveCos * 0.4);
                    } else {
                        var54 = 1.0;
                    }
                    var542 = var54;
                }
                this.dx = dx2 + var476 * var542;
            }
            if (this.frameClimbSpeed != 0.0) {
                var accelFactor3: Float;
                accelFactor3 = this.accelFactor;
                var var614: Float;
                var614 = 1.0 - this.accelFactor;
                this.accelFactor = accelFactor3 + var614 * (this.forCinematic ? 0.15 : 0.6);
                var dy2: Float;
                dy2 = this.dy;
                var var625: Float;
                var625 = (this.forCinematic ? 0.2 : 0.25) * this.accelFactor * this.frameClimbSpeed;
                var var696: Float;
                if (this.forCinematic) {
                    var var691: Bool;
                    if (this._level != null) {
                        var var629: LevelMap;
                        if (this._level == null) {
                            var629 = null;
                        } else {
                            var629 = this._level.map;
                        }
                        if (var629 != null) {
                            if (this._level == null) {
                                var632 = null;
                            } else {
                                var632 = this._level.map;
                            }
                            cx6 = this.cx;
                            var637 = this.cy + 1;
                            var var671: LevelMap;
                            var var673: Int;
                            var var674: Int;
                            if (cx6 < 0 || cx6 >= var632.wid || var637 < 0 || var637 >= var632.hei || var632.collisions[cx6 + var637 * var632.wid] & 1 != 0) {
                                yr5 = this.yr;
                                var var657: LevelMap;
                                if (this._level == null) {
                                    var657 = null;
                                } else {
                                    var657 = this._level.map;
                                }
                                var54 = var657.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                                if (yr5 >= var54 && this.dy == 0.0) {
                                    var691 = true;
                                } else {
                                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                                        if (this._level == null) {
                                            var671 = null;
                                        } else {
                                            var671 = this._level.map;
                                        }
                                        var673 = this.cx;
                                        var674 = this.cy;
                                        var691 = var673 >= 0 && var673 < var671.wid && var674 >= 0 && var674 < var671.hei && var671.collisions[var673 + var674 * var671.wid] & 512 != 0;
                                    } else {
                                        var691 = false;
                                    }
                                }
                            } else {
                                if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                                    if (this._level == null) {
                                        var671 = null;
                                    } else {
                                        var671 = this._level.map;
                                    }
                                    var673 = this.cx;
                                    var674 = this.cy;
                                    var691 = var673 >= 0 && var673 < var671.wid && var674 >= 0 && var674 < var671.hei && var671.collisions[var673 + var674 * var671.wid] & 512 != 0;
                                } else {
                                    var691 = false;
                                }
                            }
                        } else {
                            var691 = false;
                        }
                    } else {
                        var691 = false;
                    }
                    var var695: Float;
                    if (var691) {
                        var695 = 0.75 + 0.25 * Math.cos(this.moveCos * 0.4);
                    } else {
                        var695 = 1.0;
                    }
                    var696 = var695;
                } else {
                    var var761: Bool;
                    if (this._level != null) {
                        var var699: LevelMap;
                        if (this._level == null) {
                            var699 = null;
                        } else {
                            var699 = this._level.map;
                        }
                        if (var699 != null) {
                            var var702: LevelMap;
                            if (this._level == null) {
                                var702 = null;
                            } else {
                                var702 = this._level.map;
                            }
                            var cx7: Int;
                            cx7 = this.cx;
                            var var707: Int;
                            var707 = this.cy + 1;
                            var var741: LevelMap;
                            var var743: Int;
                            var var744: Int;
                            if (cx7 < 0 || cx7 >= var702.wid || var707 < 0 || var707 >= var702.hei || var702.collisions[cx7 + var707 * var702.wid] & 1 != 0) {
                                var yr6: Float;
                                yr6 = this.yr;
                                var var727: LevelMap;
                                if (this._level == null) {
                                    var727 = null;
                                } else {
                                    var727 = this._level.map;
                                }
                                groundYr3 = var727.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                                if (yr6 >= groundYr3 && this.dy == 0.0) {
                                    var761 = true;
                                } else {
                                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                                        if (this._level == null) {
                                            var741 = null;
                                        } else {
                                            var741 = this._level.map;
                                        }
                                        var743 = this.cx;
                                        var744 = this.cy;
                                        var761 = var743 >= 0 && var743 < var741.wid && var744 >= 0 && var744 < var741.hei && var741.collisions[var743 + var744 * var741.wid] & 512 != 0;
                                    } else {
                                        var761 = false;
                                    }
                                }
                            } else {
                                if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                                    if (this._level == null) {
                                        var741 = null;
                                    } else {
                                        var741 = this._level.map;
                                    }
                                    var743 = this.cx;
                                    var744 = this.cy;
                                    var761 = var743 >= 0 && var743 < var741.wid && var744 >= 0 && var744 < var741.hei && var741.collisions[var743 + var744 * var741.wid] & 512 != 0;
                                } else {
                                    var761 = false;
                                }
                            }
                        } else {
                            var761 = false;
                        }
                    } else {
                        var761 = false;
                    }
                    var var767: Float;
                    if (var761) {
                        var767 = 0.9 + 0.1 * Math.cos(this.moveCos * 0.4);
                    } else {
                        var767 = 1.0;
                    }
                    var696 = var767;
                }
                this.dy = dy2 + var625 * var696;
            }
            this.moveCos += 1.0;
            if (this.wallClimbing && super.distToGroundCase() <= 1.5 && this.dy > 0.0) {
                this.stopClimbing();
                this.dy = 0.3;
            }
            var var806: Bool;
            if (this.wallClimbing) {
                var var781: LevelMap;
                if (this._level == null) {
                    var781 = null;
                } else {
                    var781 = this._level.map;
                }
                var var785: Int;
                var785 = this.cx + this.dir;
                var var788: Int;
                var788 = this.cy + 1;
                var806 = !(var785 < 0 || var785 >= var781.wid || var788 < 0 || var788 >= var781.hei || var781.collisions[var785 + var788 * var781.wid] & 1 != 0);
            } else {
                var806 = false;
            }
            var var825: Bool;
            if (var806) {
                var var808: LevelMap;
                if (this._level == null) {
                    var808 = null;
                } else {
                    var808 = this._level.map;
                }
                var var815: Int;
                var815 = this.cx + this.cy * var808.wid;
                var var66: Bool;
                if (var815 >= var808.fastSpots.length) {
                    var66 = false;
                } else {
                    var var67: SpotFlags;
                    var67 = var808.fastSpots[var815];
                    if (var67 != null) {
                        var var820: Int;
                        if (31 < 0) {
                            var820 = var67.high;
                        } else {
                            var820 = var67.low;
                        }
                        var66 = var820 & 1 << 0 != 0;
                    } else {
                        var66 = false;
                    }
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
                var var830: LevelMap;
                if (this._level == null) {
                    var830 = null;
                } else {
                    var830 = this._level.map;
                }
                var var834: Int;
                var834 = this.cx + this.dir;
                var cy2: Int;
                cy2 = this.cy;
                var853 = !(var834 < 0 || var834 >= var830.wid || cy2 < 0 || cy2 >= var830.hei || var830.collisions[var834 + cy2 * var830.wid] & 1 != 0);
            } else {
                var853 = false;
            }
            var var876: Bool;
            if (var853) {
                var var855: LevelMap;
                if (this._level == null) {
                    var855 = null;
                } else {
                    var855 = this._level.map;
                }
                var var862: Int;
                var862 = this.cx + this.cy * var855.wid;
                var var70: Bool;
                if (var862 >= var855.fastSpots.length) {
                    var70 = false;
                } else {
                    var var867: SpotFlags;
                    var867 = var855.fastSpots[var862];
                    if (var867 != null) {
                        var var871: Int;
                        if (31 < 0) {
                            var871 = var867.high;
                        } else {
                            var871 = var867.low;
                        }
                        var70 = var871 & 1 << 0 != 0;
                    } else {
                        var70 = false;
                    }
                }
                var876 = !var70;
            } else {
                var876 = false;
            }
            if (var876) {
                this.stopClimbing();
            }
            var var879: LevelMap;
            if (this._level == null) {
                var879 = null;
            } else {
                var879 = this._level.map;
            }
            var var886: Int = this.cx + this.cy * var879.wid;
            var var889: Bool;
            if (var886 >= var879.fastSpots.length) {
                var889 = false;
            } else {
                var var892: SpotFlags;
                var892 = var879.fastSpots[var886];
                if (var892 != null) {
                    var var896: Int;
                    if (31 < 0) {
                        var896 = var892.high;
                    } else {
                        var896 = var892.low;
                    }
                    var889 = var896 & 1 << 0 != 0;
                } else {
                    var889 = false;
                }
            }
            var var73: Bool;
            if (var889 && this.wallClimbing || this.ignoreGround != null) {
                var73 = false;
            } else {
                var var903: LevelMap;
                if (this._level == null) {
                    var903 = null;
                } else {
                    var903 = this._level.map;
                }
                var cx8: Int;
                cx8 = this.cx;
                var var908: Int;
                var908 = this.cy - 1;
                var73 = cx8 < 0 || cx8 >= var903.wid || var908 < 0 || var908 >= var903.hei || var903.collisions[cx8 + var908 * var903.wid] & 1 != 0;
            }
            var var75: Bool;
            if (var73) {
                var var926: LevelMap;
                if (this._level == null) {
                    var926 = null;
                } else {
                    var926 = this._level.map;
                }
                var cx9: Int;
                cx9 = this.cx;
                var var931: Int;
                var931 = this.cy - 1;
                if (cx9 >= 0 && cx9 < var926.wid && var931 >= 0 && var931 < var926.hei) {
                    if (var926.collisions[cx9 + var931 * var926.wid] & 8 != 0) {
                        if (cx9 < 0 || cx9 >= var926.wid || var931 + 1 < 0 || var931 + 1 >= var926.hei || var926.collisions[cx9 + (var931 + 1) * var926.wid] & 1 != 0) {
                            var75 = cx9 >= 0 && cx9 < var926.wid && var931 - 1 >= 0 && var931 - 1 < var926.hei && var926.collisions[cx9 + (var931 - 1) * var926.wid] & 512 != 0;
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
                var cd2: tool.Cooldown;
                cd2 = this.cd;
                cd2._setF(538968064, 0.2 * this.cd.baseFps, false);
            }
            var var1460: Bool;
            if (this.wallClimbing) {
                var controller5: tool.Controller.ControllerAccess;
                controller5 = this.controller;
                var var1017: Int;
                var1017 = (Main.ME.options.invertPlayerMovements ? -1 : 1);
                var movementSticks: Array<Int>;
                movementSticks = controller5.getMovementSticks(null);
                var leftDeadZone2: Null<Float>;
                leftDeadZone2 = controller5.leftDeadZone;
                var var1034: Float;
                if (!controller5.manualLock && !controller5.parent.isLocked && (controller5.parent.exclusiveId == null || controller5.parent.exclusiveId == controller5.id) && !(Sys.time() < controller5.parent.suspendTimer)) {
                    var parent4: tool.Controller;
                    parent4 = controller5.parent;
                    var var1038: Int;
                    var1038 = parent4.get_bindings().primary[11];
                    var var1048: Bool;
                    if (parent4.mode & tool.Controller.ENABLE_KEY != 0 && var1038 >= 0) {
                        var1048 = hxd.Key.isDown(var1038);
                    } else {
                        var1048 = false;
                    }
                    var var86: Bool;
                    if (!var1048) {
                        var var1052: Int;
                        var1052 = parent4.get_bindings().secondary[11];
                        if (parent4.mode & tool.Controller.ENABLE_KEY != 0 && var1052 >= 0) {
                            var86 = hxd.Key.isDown(var1052);
                        } else {
                            var86 = false;
                        }
                    } else {
                        var86 = true;
                    }
                    var var87: Bool;
                    if (!var86) {
                        var var1065: Int;
                        var1065 = parent4.get_bindings().third[11];
                        if (parent4.mode & tool.Controller.ENABLE_KEY != 0 && var1065 >= 0) {
                            var87 = hxd.Key.isDown(var1065);
                        } else {
                            var87 = false;
                        }
                    } else {
                        var87 = true;
                    }
                    if (!(!var87 && !parent4.padIsDown(parent4.get_bindings().padA[11]) && !parent4.padIsDown(parent4.get_bindings().padB[11])) || parent4.padIsDown(parent4.get_bindings().padC[11])) {
                        var1034 = -1.0 * var1017;
                    } else {
                        var parent2: tool.Controller;
                        parent2 = controller5.parent;
                        var var1105: Int;
                        var1105 = parent2.get_bindings().primary[13];
                        var var1115: Bool;
                        if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var1105 >= 0) {
                            var1115 = hxd.Key.isDown(var1105);
                        } else {
                            var1115 = false;
                        }
                        var var88: Bool;
                        if (!var1115) {
                            var var1119: Int;
                            var1119 = parent2.get_bindings().secondary[13];
                            if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var1119 >= 0) {
                                var88 = hxd.Key.isDown(var1119);
                            } else {
                                var88 = false;
                            }
                        } else {
                            var88 = true;
                        }
                        var var90: Bool;
                        if (!var88) {
                            var var1131: Int;
                            var1131 = parent2.get_bindings().third[13];
                            if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var1131 >= 0) {
                                var90 = hxd.Key.isDown(var1131);
                            } else {
                                var90 = false;
                            }
                        } else {
                            var90 = true;
                        }
                        if (!(!var90 && !parent2.padIsDown(parent2.get_bindings().padA[13]) && !parent2.padIsDown(parent2.get_bindings().padB[13])) || parent2.padIsDown(parent2.get_bindings().padC[13])) {
                            var1034 = 1.0 * var1017;
                        } else {
                            if (controller5.parent.gc == null) {
                                var1034 = 0.0;
                            } else {
                                var var1169: Float;
                                var1169 = 0.0;
                                for (var1173 in movementSticks) {
                                    var parent5: tool.Controller;
                                    parent5 = controller5.parent;
                                    var parentGc: GamePad;
                                    parentGc = controller5.parent.gc;
                                    var var1180: Float;
                                    if (leftDeadZone2 == null) {
                                        var1180 = -1.0;
                                    } else {
                                        var var1181: Float;
                                        var1181 = cast(leftDeadZone2, Float);
                                        var1180 = (var1181 < 0.0 ? 0.0 : (var1181 > 1.0 ? 1.0 : var1181));
                                    }
                                    var var1202: Float;
                                    if (parentGc.device != null) {
                                        var var1186: Int;
                                        var1186 = GamePad.MAPPING[var1173];
                                        var var1195: Float;
                                        if (var1186 > -1 && var1186 < parentGc.device.values.length) {
                                            var device2: hxd.Pad;
                                            device2 = parentGc.device;
                                            var1195 = parentGc.device.values[var1186];
                                        } else {
                                            var1195 = 0.0;
                                        }
                                        var var1200: Float;
                                        if (var1180 < 0.0) {
                                            var1200 = parentGc.deadZone;
                                        } else {
                                            var1200 = var1180;
                                        }
                                        var1202 = (-var1200 < var1195 && var1195 < var1200 ? 0.0 : var1195);
                                    } else {
                                        var1202 = 0.0;
                                    }
                                    var1169 += var1202;
                                }
                                var1034 = var1169 * var1017;
                            }
                        }
                    }
                } else {
                    var1034 = 0.0;
                }
                var var1231: Bool;
                if (var1034 < 0.0) {
                    var var1209: LevelMap;
                    if (this._level == null) {
                        var1209 = null;
                    } else {
                        var1209 = this._level.map;
                    }
                    var var1213: Int;
                    var1213 = this.cx - 1;
                    var cy3: Int;
                    cy3 = this.cy;
                    var1231 = var1213 >= 0 && var1213 < var1209.wid && cy3 >= 0 && cy3 < var1209.hei && var1209.collisions[var1213 + cy3 * var1209.wid] & 64 != 0;
                } else {
                    var1231 = false;
                }
                if (!var1231) {
                    controller3 = this.controller;
                    var var1236: Int;
                    var1236 = (Main.ME.options.invertPlayerMovements ? -1 : 1);
                    var movementSticks2: Array<Int>;
                    movementSticks2 = controller3.getMovementSticks(null);
                    var leftDeadZone3: Null<Float>;
                    leftDeadZone3 = controller3.leftDeadZone;
                    var var1253: Float;
                    if (!controller3.manualLock && !controller3.parent.isLocked && (controller3.parent.exclusiveId == null || controller3.parent.exclusiveId == controller3.id) && !(Sys.time() < controller3.parent.suspendTimer)) {
                        var parent6: tool.Controller;
                        parent6 = controller3.parent;
                        var var1257: Int;
                        var1257 = parent6.get_bindings().primary[11];
                        var var1267: Bool;
                        if (parent6.mode & tool.Controller.ENABLE_KEY != 0 && var1257 >= 0) {
                            var1267 = hxd.Key.isDown(var1257);
                        } else {
                            var1267 = false;
                        }
                        var var1281: Bool;
                        if (!var1267) {
                            var var1271: Int;
                            var1271 = parent6.get_bindings().secondary[11];
                            if (parent6.mode & tool.Controller.ENABLE_KEY != 0 && var1271 >= 0) {
                                var1281 = hxd.Key.isDown(var1271);
                            } else {
                                var1281 = false;
                            }
                        } else {
                            var1281 = true;
                        }
                        var var1295: Bool;
                        if (!var1281) {
                            var var1285: Int;
                            var1285 = parent6.get_bindings().third[11];
                            if (parent6.mode & tool.Controller.ENABLE_KEY != 0 && var1285 >= 0) {
                                var1295 = hxd.Key.isDown(var1285);
                            } else {
                                var1295 = false;
                            }
                        } else {
                            var1295 = true;
                        }
                        if (!(!var1295 && !parent6.padIsDown(parent6.get_bindings().padA[11]) && !parent6.padIsDown(parent6.get_bindings().padB[11])) || parent6.padIsDown(parent6.get_bindings().padC[11])) {
                            var1253 = -1.0 * var1236;
                        } else {
                            var parent7: tool.Controller;
                            parent7 = controller3.parent;
                            var var1327: Int;
                            var1327 = parent7.get_bindings().primary[13];
                            var var1337: Bool;
                            if (parent7.mode & tool.Controller.ENABLE_KEY != 0 && var1327 >= 0) {
                                var1337 = hxd.Key.isDown(var1327);
                            } else {
                                var1337 = false;
                            }
                            var var1350: Bool;
                            if (!var1337) {
                                var var1341: Int;
                                var1341 = parent7.get_bindings().secondary[13];
                                if (parent7.mode & tool.Controller.ENABLE_KEY != 0 && var1341 >= 0) {
                                    var1350 = hxd.Key.isDown(var1341);
                                } else {
                                    var1350 = false;
                                }
                            } else {
                                var1350 = true;
                            }
                            var var101: Bool;
                            if (!var1350) {
                                var var1354: Int;
                                var1354 = parent7.get_bindings().third[13];
                                if (parent7.mode & tool.Controller.ENABLE_KEY != 0 && var1354 >= 0) {
                                    var101 = hxd.Key.isDown(var1354);
                                } else {
                                    var101 = false;
                                }
                            } else {
                                var101 = true;
                            }
                            if (!(!var101 && !parent7.padIsDown(parent7.get_bindings().padA[13]) && !parent7.padIsDown(parent7.get_bindings().padB[13])) || parent7.padIsDown(parent7.get_bindings().padC[13])) {
                                var1253 = 1.0 * var1236;
                            } else {
                                if (controller3.parent.gc == null) {
                                    var1253 = 0.0;
                                } else {
                                    var var1394: Float;
                                    var1394 = 0.0;
                                    for (var1398 in movementSticks2) {
                                        var parent8: tool.Controller;
                                        parent8 = controller3.parent;
                                        var parentGc2: GamePad;
                                        parentGc2 = controller3.parent.gc;
                                        var var1405: Float;
                                        if (leftDeadZone3 == null) {
                                            var1405 = -1.0;
                                        } else {
                                            var var1406: Float;
                                            var1406 = cast(leftDeadZone3, Float);
                                            var1405 = (var1406 < 0.0 ? 0.0 : (var1406 > 1.0 ? 1.0 : var1406));
                                        }
                                        var var1430: Float;
                                        if (parentGc2.device != null) {
                                            var var1413: Int;
                                            var1413 = GamePad.MAPPING[var1398];
                                            var var1423: Float;
                                            if (var1413 > -1 && var1413 < parentGc2.device.values.length) {
                                                var device3: hxd.Pad;
                                                device3 = parentGc2.device;
                                                var1423 = parentGc2.device.values[var1413];
                                            } else {
                                                var1423 = 0.0;
                                            }
                                            var var1428: Float;
                                            if (var1405 < 0.0) {
                                                var1428 = parentGc2.deadZone;
                                            } else {
                                                var1428 = var1405;
                                            }
                                            var1430 = (-var1428 < var1423 && var1423 < var1428 ? 0.0 : var1423);
                                        } else {
                                            var1430 = 0.0;
                                        }
                                        var1394 += var1430;
                                    }
                                    var1253 = var1394 * var1236;
                                }
                            }
                        }
                    } else {
                        var1253 = 0.0;
                    }
                    if (var1253 > 0.0) {
                        var var1437: LevelMap;
                        if (this._level == null) {
                            var1437 = null;
                        } else {
                            var1437 = this._level.map;
                        }
                        var var1441: Int;
                        var1441 = this.cx + 1;
                        var cy4: Int;
                        cy4 = this.cy;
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
            var var1472: LevelMap;
            if (this._level == null) {
                var1472 = null;
            } else {
                var1472 = this._level.map;
            }
            var cx10: Int = this.cx;
            var var1477: Int = this.cy - 1;
            var var1520: Bool;
            if (cx10 < 0 || cx10 >= var1472.wid || var1477 < 0 || var1477 >= var1472.hei || var1472.collisions[cx10 + var1477 * var1472.wid] & 1 != 0) {
                if (this._level == null) {
                    var37 = null;
                } else {
                    var37 = this._level.map;
                }
                var var1499: Int;
                var1499 = this.cx + this.dir;
                var var1502: Int;
                var1502 = this.cy - 1;
                var1520 = !(var1499 < 0 || var1499 >= var37.wid || var1502 < 0 || var1502 >= var37.hei || var37.collisions[var1499 + var1502 * var37.wid] & 1 != 0);
            } else {
                var1520 = false;
            }
            var var1548: Bool;
            if (var1520) {
                var var1522: LevelMap;
                if (this._level == null) {
                    var1522 = null;
                } else {
                    var1522 = this._level.map;
                }
                var var1528: Int;
                var1528 = this.cx + this.dir * 2;
                var var1531: Int;
                var1531 = this.cy - 1;
                var1548 = var1528 < 0 || var1528 >= var1522.wid || var1531 < 0 || var1531 >= var1522.hei || var1522.collisions[var1528 + var1531 * var1522.wid] & 1 != 0;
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
                var var1571: LevelMap;
                if (this._level == null) {
                    var1571 = null;
                } else {
                    var1571 = this._level.map;
                }
                var var1578: Int;
                var1578 = this.cx + this.cy * var1571.wid;
                var var1581: Bool;
                if (var1578 >= var1571.fastSpots.length) {
                    var1581 = false;
                } else {
                    var var1584: SpotFlags;
                    var1584 = var1571.fastSpots[var1578];
                    if (var1584 != null) {
                        var var1588: Int;
                        if (31 < 15) {
                            var1588 = var1584.high;
                        } else {
                            var1588 = var1584.low;
                        }
                        var1581 = var1588 & 1 << 15 != 0;
                    } else {
                        var1581 = false;
                    }
                }
                var var1607: Bool;
                if (var1581) {
                    var var105: LevelMap;
                    if (this._level == null) {
                        var105 = null;
                    } else {
                        var105 = this._level.map;
                    }
                    var var1604: Int;
                    var1604 = this.cx + this.dir + (this.cy - 1) * var105.wid;
                    if (var1604 >= var105.fastSpots.length) {
                        var1607 = false;
                    } else {
                        var var1610: SpotFlags;
                        var1610 = var105.fastSpots[var1604];
                        if (var1610 != null) {
                            var var1614: Int;
                            if (31 < 7) {
                                var1614 = var1610.high;
                            } else {
                                var1614 = var1610.low;
                            }
                            var1607 = var1614 & 1 << 7 != 0;
                        } else {
                            var1607 = false;
                        }
                    }
                } else {
                    var1607 = false;
                }
                if (!var1607) {
                    var var1620: LevelMap;
                    if (this._level == null) {
                        var1620 = null;
                    } else {
                        var1620 = this._level.map;
                    }
                    var var1627: Int;
                    var1627 = this.cx + this.cy * var1620.wid;
                    if (var1627 >= var1620.fastSpots.length) {
                        var107 = false;
                    } else {
                        var var1632: SpotFlags;
                        var1632 = var1620.fastSpots[var1627];
                        if (var1632 != null) {
                            var var1636: Int;
                            if (31 < 14) {
                                var1636 = var1632.high;
                            } else {
                                var1636 = var1632.low;
                            }
                            var107 = var1636 & 1 << 14 != 0;
                        } else {
                            var107 = false;
                        }
                    }
                    if (var107) {
                        var var106: LevelMap;
                        if (this._level == null) {
                            var106 = null;
                        } else {
                            var106 = this._level.map;
                        }
                        var var1652: Int;
                        var1652 = this.cx + this.dir + (this.cy - 1) * var106.wid;
                        if (var1652 >= var106.fastSpots.length) {
                            var1655 = false;
                        } else {
                            var var1658: SpotFlags;
                            var1658 = var106.fastSpots[var1652];
                            var var1667: Bool;
                            if (var1658 != null) {
                                var var1662: Int;
                                if (31 < 8) {
                                    var1662 = var1658.high;
                                } else {
                                    var1662 = var1658.low;
                                }
                                var1667 = var1662 & 1 << 8 != 0;
                            } else {
                                var1667 = false;
                            }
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
                var cd3: tool.Cooldown;
                cd3 = this.cd;
                cd3._setF(538968064, 0.1 * this.cd.baseFps, false);
            }
            if (!this.cd.fastCheck.exists(-1495269376) && this.dy > 0.0) {
                var controller6: tool.Controller.ControllerAccess;
                controller6 = this.controller;
                var var1723: Int;
                var1723 = (Main.ME.options.invertPlayerMovements ? -1 : 1);
                var movementSticks3: Array<Int>;
                movementSticks3 = controller6.getMovementSticks(null);
                var leftDeadZone4: Null<Float>;
                leftDeadZone4 = controller6.leftDeadZone;
                var var1741: Float;
                if (!controller6.manualLock && !controller6.parent.isLocked && (controller6.parent.exclusiveId == null || controller6.parent.exclusiveId == controller6.id) && !(Sys.time() < controller6.parent.suspendTimer)) {
                    var parent9: tool.Controller;
                    parent9 = controller6.parent;
                    var var1746: Int;
                    var1746 = parent9.get_bindings().primary[11];
                    var var1756: Bool;
                    if (parent9.mode & tool.Controller.ENABLE_KEY != 0 && var1746 >= 0) {
                        var1756 = hxd.Key.isDown(var1746);
                    } else {
                        var1756 = false;
                    }
                    var var1770: Bool;
                    if (!var1756) {
                        var var1760: Int;
                        var1760 = parent9.get_bindings().secondary[11];
                        if (parent9.mode & tool.Controller.ENABLE_KEY != 0 && var1760 >= 0) {
                            var1770 = hxd.Key.isDown(var1760);
                        } else {
                            var1770 = false;
                        }
                    } else {
                        var1770 = true;
                    }
                    var var1784: Bool;
                    if (!var1770) {
                        var var1774: Int;
                        var1774 = parent9.get_bindings().third[11];
                        if (parent9.mode & tool.Controller.ENABLE_KEY != 0 && var1774 >= 0) {
                            var1784 = hxd.Key.isDown(var1774);
                        } else {
                            var1784 = false;
                        }
                    } else {
                        var1784 = true;
                    }
                    if (!(!var1784 && !parent9.padIsDown(parent9.get_bindings().padA[11]) && !parent9.padIsDown(parent9.get_bindings().padB[11])) || parent9.padIsDown(parent9.get_bindings().padC[11])) {
                        var1741 = -1.0 * var1723;
                    } else {
                        var parent10: tool.Controller;
                        parent10 = controller6.parent;
                        var var1816: Int;
                        var1816 = parent10.get_bindings().primary[13];
                        var var1826: Bool;
                        if (parent10.mode & tool.Controller.ENABLE_KEY != 0 && var1816 >= 0) {
                            var1826 = hxd.Key.isDown(var1816);
                        } else {
                            var1826 = false;
                        }
                        var var1840: Bool;
                        if (!var1826) {
                            var var1830: Int;
                            var1830 = parent10.get_bindings().secondary[13];
                            if (parent10.mode & tool.Controller.ENABLE_KEY != 0 && var1830 >= 0) {
                                var1840 = hxd.Key.isDown(var1830);
                            } else {
                                var1840 = false;
                            }
                        } else {
                            var1840 = true;
                        }
                        var var109: Bool;
                        if (!var1840) {
                            var var1844: Int;
                            var1844 = parent10.get_bindings().third[13];
                            if (parent10.mode & tool.Controller.ENABLE_KEY != 0 && var1844 >= 0) {
                                var109 = hxd.Key.isDown(var1844);
                            } else {
                                var109 = false;
                            }
                        } else {
                            var109 = true;
                        }
                        if (!(!var109 && !parent10.padIsDown(parent10.get_bindings().padA[13]) && !parent10.padIsDown(parent10.get_bindings().padB[13])) || parent10.padIsDown(parent10.get_bindings().padC[13])) {
                            var1741 = 1.0 * var1723;
                        } else {
                            if (controller6.parent.gc == null) {
                                var1741 = 0.0;
                            } else {
                                var var1884: Float;
                                var1884 = 0.0;
                                for (var1888 in movementSticks3) {
                                    var parent11: tool.Controller;
                                    parent11 = controller6.parent;
                                    var parentGc3: GamePad;
                                    parentGc3 = controller6.parent.gc;
                                    var var1895: Float;
                                    if (leftDeadZone4 == null) {
                                        var1895 = -1.0;
                                    } else {
                                        var var1896: Float;
                                        var1896 = cast(leftDeadZone4, Float);
                                        var1895 = (var1896 < 0.0 ? 0.0 : (var1896 > 1.0 ? 1.0 : var1896));
                                    }
                                    var var1923: Float;
                                    if (parentGc3.device != null) {
                                        var var1904: Int;
                                        var1904 = GamePad.MAPPING[var1888];
                                        var var1915: Float;
                                        if (var1904 > -1 && var1904 < parentGc3.device.values.length) {
                                            var device4: hxd.Pad;
                                            device4 = parentGc3.device;
                                            var1915 = parentGc3.device.values[var1904];
                                        } else {
                                            var1915 = 0.0;
                                        }
                                        var var1920: Float;
                                        if (var1895 < 0.0) {
                                            var1920 = parentGc3.deadZone;
                                        } else {
                                            var1920 = var1895;
                                        }
                                        var1923 = (-var1920 < var1915 && var1915 < var1920 ? 0.0 : var1915);
                                    } else {
                                        var1923 = 0.0;
                                    }
                                    var1884 += var1923;
                                }
                                var1741 = var1884 * var1723;
                            }
                        }
                    }
                } else {
                    var1741 = 0.0;
                }
                var var1948: Bool;
                if (var1741 > 0.0 && this.dir == 1 && this.xr >= 0.55 && this.yr >= 0.6) {
                    var var1936: LevelMap;
                    if (this._level == null) {
                        var1936 = null;
                    } else {
                        var1936 = this._level.map;
                    }
                    var var1945: Int;
                    var1945 = this.cx + this.dir + this.cy * var1936.wid;
                    if (var1945 >= var1936.fastSpots.length) {
                        var1948 = false;
                    } else {
                        var var1951: SpotFlags;
                        var1951 = var1936.fastSpots[var1945];
                        if (var1951 != null) {
                            var var1955: Int;
                            if (31 < 7) {
                                var1955 = var1951.high;
                            } else {
                                var1955 = var1951.low;
                            }
                            var1948 = var1955 & 1 << 7 != 0;
                        } else {
                            var1948 = false;
                        }
                    }
                } else {
                    var1948 = false;
                }
                if (var1948) {
                    this.stopClimbing();
                    this.dy = 0.0;
                    super.bump(0.05 * this.dir, -0.15, null);
                    var cd4: tool.Cooldown;
                    cd4 = this.cd;
                    cd4._setF(-1495269376, 0.1 * this.cd.baseFps, false);
                }
                var controller7: tool.Controller.ControllerAccess;
                controller7 = this.controller;
                var var2001: Int;
                var2001 = (Main.ME.options.invertPlayerMovements ? -1 : 1);
                var movementSticks4: Array<Int>;
                movementSticks4 = controller7.getMovementSticks(null);
                var leftDeadZone5: Null<Float>;
                leftDeadZone5 = controller7.leftDeadZone;
                var var2019: Float;
                if (!controller7.manualLock && !controller7.parent.isLocked && (controller7.parent.exclusiveId == null || controller7.parent.exclusiveId == controller7.id) && !(Sys.time() < controller7.parent.suspendTimer)) {
                    var parent12: tool.Controller;
                    parent12 = controller7.parent;
                    var var2024: Int;
                    var2024 = parent12.get_bindings().primary[11];
                    var var2034: Bool;
                    if (parent12.mode & tool.Controller.ENABLE_KEY != 0 && var2024 >= 0) {
                        var2034 = hxd.Key.isDown(var2024);
                    } else {
                        var2034 = false;
                    }
                    var var2048: Bool;
                    if (!var2034) {
                        var var2038: Int;
                        var2038 = parent12.get_bindings().secondary[11];
                        if (parent12.mode & tool.Controller.ENABLE_KEY != 0 && var2038 >= 0) {
                            var2048 = hxd.Key.isDown(var2038);
                        } else {
                            var2048 = false;
                        }
                    } else {
                        var2048 = true;
                    }
                    var var2062: Bool;
                    if (!var2048) {
                        var var2052: Int;
                        var2052 = parent12.get_bindings().third[11];
                        if (parent12.mode & tool.Controller.ENABLE_KEY != 0 && var2052 >= 0) {
                            var2062 = hxd.Key.isDown(var2052);
                        } else {
                            var2062 = false;
                        }
                    } else {
                        var2062 = true;
                    }
                    if (!(!var2062 && !parent12.padIsDown(parent12.get_bindings().padA[11]) && !parent12.padIsDown(parent12.get_bindings().padB[11])) || parent12.padIsDown(parent12.get_bindings().padC[11])) {
                        var2019 = -1.0 * var2001;
                    } else {
                        var parent13: tool.Controller;
                        parent13 = controller7.parent;
                        var var2094: Int;
                        var2094 = parent13.get_bindings().primary[13];
                        var var2104: Bool;
                        if (parent13.mode & tool.Controller.ENABLE_KEY != 0 && var2094 >= 0) {
                            var2104 = hxd.Key.isDown(var2094);
                        } else {
                            var2104 = false;
                        }
                        var var2118: Bool;
                        if (!var2104) {
                            var var2108: Int;
                            var2108 = parent13.get_bindings().secondary[13];
                            if (parent13.mode & tool.Controller.ENABLE_KEY != 0 && var2108 >= 0) {
                                var2118 = hxd.Key.isDown(var2108);
                            } else {
                                var2118 = false;
                            }
                        } else {
                            var2118 = true;
                        }
                        var var110: Bool;
                        if (!var2118) {
                            var var2122: Int;
                            var2122 = parent13.get_bindings().third[13];
                            if (parent13.mode & tool.Controller.ENABLE_KEY != 0 && var2122 >= 0) {
                                var110 = hxd.Key.isDown(var2122);
                            } else {
                                var110 = false;
                            }
                        } else {
                            var110 = true;
                        }
                        if (!(!var110 && !parent13.padIsDown(parent13.get_bindings().padA[13]) && !parent13.padIsDown(parent13.get_bindings().padB[13])) || parent13.padIsDown(parent13.get_bindings().padC[13])) {
                            var2019 = 1.0 * var2001;
                        } else {
                            if (controller7.parent.gc == null) {
                                var2019 = 0.0;
                            } else {
                                var var2162: Float;
                                var2162 = 0.0;
                                for (var2166 in movementSticks4) {
                                    var parent14: tool.Controller;
                                    parent14 = controller7.parent;
                                    var parentGc4: GamePad;
                                    parentGc4 = controller7.parent.gc;
                                    var var2173: Float;
                                    if (leftDeadZone5 == null) {
                                        var2173 = -1.0;
                                    } else {
                                        var var2174: Float;
                                        var2174 = cast(leftDeadZone5, Float);
                                        var2173 = (var2174 < 0.0 ? 0.0 : (var2174 > 1.0 ? 1.0 : var2174));
                                    }
                                    var var2199: Float;
                                    if (parentGc4.device != null) {
                                        var var2181: Int;
                                        var2181 = GamePad.MAPPING[var2166];
                                        var var2191: Float;
                                        if (var2181 > -1 && var2181 < parentGc4.device.values.length) {
                                            var device5: hxd.Pad;
                                            device5 = parentGc4.device;
                                            var2191 = parentGc4.device.values[var2181];
                                        } else {
                                            var2191 = 0.0;
                                        }
                                        var var2196: Float;
                                        if (var2173 < 0.0) {
                                            var2196 = parentGc4.deadZone;
                                        } else {
                                            var2196 = var2173;
                                        }
                                        var2199 = (-var2196 < var2191 && var2191 < var2196 ? 0.0 : var2191);
                                    } else {
                                        var2199 = 0.0;
                                    }
                                    var2162 += var2199;
                                }
                                var2019 = var2162 * var2001;
                            }
                        }
                    }
                } else {
                    var2019 = 0.0;
                }
                var var2224: Bool;
                if (var2019 < 0.0 && this.dir == -1 && this.xr <= 0.45 && this.yr >= 0.6) {
                    var var2212: LevelMap;
                    if (this._level == null) {
                        var2212 = null;
                    } else {
                        var2212 = this._level.map;
                    }
                    var var2221: Int;
                    var2221 = this.cx + this.dir + this.cy * var2212.wid;
                    if (var2221 >= var2212.fastSpots.length) {
                        var2224 = false;
                    } else {
                        var var2227: SpotFlags;
                        var2227 = var2212.fastSpots[var2221];
                        if (var2227 != null) {
                            var var2231: Int;
                            if (31 < 8) {
                                var2231 = var2227.high;
                            } else {
                                var2231 = var2227.low;
                            }
                            var2224 = var2231 & 1 << 8 != 0;
                        } else {
                            var2224 = false;
                        }
                    }
                } else {
                    var2224 = false;
                }
                if (var2224) {
                    this.stopClimbing();
                    this.dy = 0.0;
                    super.bump(0.05 * this.dir, -0.15, null);
                    var cd5: tool.Cooldown;
                    cd5 = this.cd;
                    cd5._setF(-1495269376, 0.1 * this.cd.baseFps, false);
                }
            }
            var var2313: Bool;
            if (this.attachedToHero) {
                var gameHero3: en.Hero;
                gameHero3 = this._level.game.hero;
                var var2277: Float;
                if (gameHero3 == null) {
                    var2277 = 99999.0;
                } else {
                    var var2279: Float;
                    if (gameHero3 == null) {
                        var2279 = 99999.0;
                    } else {
                        var var2289: Float;
                        var2289 = this.cx + this.xr - (gameHero3.cx + gameHero3.xr);
                        var var2304: Float;
                        var2304 = this.cy + this.yr - 0.020833333333333332 * this.hei - (gameHero3.cy + gameHero3.yr - 0.020833333333333332 * gameHero3.hei);
                        var2279 = var2289 * var2289 + var2304 * var2304;
                    }
                    var2277 = Math.sqrt(var2279);
                }
                var2313 = var2277 >= (cast 18) * 0.8;
            } else {
                var2313 = false;
            }
            if (var2313) {
                var gameHero4: en.Hero;
                gameHero4 = this._level.game.hero;
                if (gameHero4 == null) {
                    a1 = 0.0;
                } else {
                    a1 = Math.atan2((gameHero4.cy + gameHero4.yr) * 24.0 - gameHero4.hei * 0.5 - ((this.cy + this.yr) * 24.0 - this.hei * 0.5), (gameHero4.cx + gameHero4.xr) * 24.0 - (this.cx + this.xr) * 24.0);
                }
                var gameHero5: en.Hero;
                gameHero5 = this._level.game.hero;
                var var2355: Float;
                if (gameHero5 == null) {
                    var2355 = 99999.0;
                } else {
                    var var2357: Float;
                    if (gameHero5 == null) {
                        var2357 = 99999.0;
                    } else {
                        var var2367: Float;
                        var2367 = this.cx + this.xr - (gameHero5.cx + gameHero5.xr);
                        var var2382: Float;
                        var2382 = this.cy + this.yr - 0.020833333333333332 * this.hei - (gameHero5.cy + gameHero5.yr - 0.020833333333333332 * gameHero5.hei);
                        var2357 = var2367 * var2367 + var2382 * var2382;
                    }
                    var2355 = Math.sqrt(var2357);
                }
                var t: Float;
                t = (var2355 - (cast 18) * 0.8) / ((cast 22) - (cast 18) * 0.8);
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
            var dh: tool.DecisionHelper = new tool.DecisionHelper((cast pr.Level.inlineL41(this._level.entitiesByClass, 32068) : Array<Dynamic>));
            var dhElementsCount: Int = dh.elementsCount;
            for (var2598 in 0...dhElementsCount) {
                var dhAll: Array<tool.DecisionHelper.DecisionElement>;
                dhAll = cast dh.all;
                var var3279: Bool;
                if (!dh.all[var2598].out) {
                    var dhAll2: Array<tool.DecisionHelper.DecisionElement>;
                    dhAll2 = cast dh.all;
                    var var2606: tool.DecisionHelper.DecisionElement;
                    var2606 = dh.all[var2598];
                    var item4: Dynamic;
                    item4 = var2606.item;
                    var item5: en.Mob;
                    item5 = var2606.item;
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
                                var cx11: Int;
                                cx11 = this.cx;
                                var cx12: Float;
                                cx12 = this.cx;
                                var xr2: Float;
                                xr2 = this.xr;
                                var var2623: Float;
                                var2623 = cx12 + this.xr;
                                var cx13: Int;
                                cx13 = item5.cx;
                                var cx14: Float;
                                cx14 = item5.cx;
                                var xr3: Float;
                                xr3 = item5.xr;
                                var var2628: Float;
                                var2628 = var2623 - (cx14 + item5.xr);
                                var cy5: Int;
                                cy5 = this.cy;
                                var cy6: Float;
                                cy6 = this.cy;
                                var yr7: Float;
                                yr7 = this.yr;
                                var var2632: Float;
                                var2632 = cy6 + this.yr;
                                var hei2: Float;
                                hei2 = this.hei;
                                var var2635: Float;
                                var2635 = var2632 - 0.020833333333333332 * this.hei;
                                var cy7: Int;
                                cy7 = item5.cy;
                                var cy8: Float;
                                cy8 = item5.cy;
                                var yr8: Float;
                                yr8 = item5.yr;
                                var var2639: Float;
                                var2639 = cy8 + item5.yr;
                                var hei3: Float;
                                hei3 = item5.hei;
                                var var2642: Float;
                                var2642 = var2639 - 0.020833333333333332 * item5.hei;
                                var2618 = var2628 * var2628 + (var2635 - var2642) * (var2635 - var2642);
                            }
                            var2616 = Math.sqrt(var2618);
                        }
                        var2649 = var2616 > 4.0;
                    } else {
                        var2649 = true;
                    }
                    if (!var2649 && super.isOpponent(item5) && item5.canBeGrabbedByHomunculus()) {
                        var is2: Bool;
                        is2 = Std.is(item5, en.inter.Door);
                        var var2677: Bool;
                        if (!is2 && !Std.is(item5, en.active.EtheralDoorSocle)) {
                            var2677 = false;
                        } else {
                            var var2657: LevelMap;
                            if (this._level == null) {
                                var2657 = null;
                            } else {
                                var2657 = this._level.map;
                            }
                            var cx15: Int;
                            cx15 = item5.cx;
                            var cy9: Int;
                            cy9 = item5.cy;
                            if (cx15 >= 0 && cx15 < var2657.wid && cy9 >= 0 && cy9 < var2657.hei) {
                                var wid9: Int;
                                wid9 = var2657.wid;
                                var2677 = var2657.collisions[cx15 + cy9 * var2657.wid] & 1 != 0;
                            } else {
                                var2677 = true;
                            }
                        }
                        var var2691: Bool;
                        if (var2677) {
                            var cx16: Int;
                            cx16 = item5.cx;
                            var var2680: Int;
                            var2680 = item5.cx - 1;
                            var cy10: Int;
                            cy10 = item5.cy;
                            var2691 = super.sightCheckCase(var2680, item5.cy, false, null) || super.sightCheckCase(item5.cx + 1, item5.cy, false, null);
                        } else {
                            var cx17: Int;
                            cx17 = this.cx;
                            var cx18: Float;
                            cx18 = this.cx;
                            var xr4: Float;
                            xr4 = this.xr;
                            var var2700: Int;
                            var2700 = Std.int((cx18 + this.xr) * 24.0 / 24.0);
                            var cy11: Int;
                            cy11 = this.cy;
                            var cy12: Float;
                            cy12 = this.cy;
                            var yr9: Float;
                            yr9 = this.yr;
                            var var2706: Float;
                            var2706 = (cy12 + this.yr) * 24.0;
                            var hei4: Float;
                            hei4 = this.hei;
                            var var2713: Int;
                            var2713 = Std.int((var2706 - this.hei * 0.5) / 24.0);
                            var cx19: Int;
                            cx19 = item5.cx;
                            var cx20: Float;
                            cx20 = item5.cx;
                            var xr5: Float;
                            xr5 = item5.xr;
                            var var2722: Int;
                            var2722 = Std.int((cx20 + item5.xr) * 24.0 / 24.0);
                            var cy13: Int;
                            cy13 = item5.cy;
                            var cy14: Float;
                            cy14 = item5.cy;
                            var yr10: Float;
                            yr10 = item5.yr;
                            var var2728: Float;
                            var2728 = (cy14 + item5.yr) * 24.0;
                            var hei5: Float;
                            hei5 = item5.hei;
                            var var2735: Int;
                            var2735 = Std.int((var2728 - item5.hei * 0.5) / 24.0);
                            if (null != null) {
                                var var2736: Int;
                                var2736 = var2700;
                                var var2737: Int;
                                var2737 = var2713;
                                var var2738: Int;
                                var2738 = var2722;
                                var var2739: Int;
                                var2739 = var2735;
                                var var2741: LevelMap;
                                if (this._level == null) {
                                    var2741 = null;
                                } else {
                                    var2741 = this._level.map;
                                }
                                var var2777: LevelMap;
                                var var2783: Array<Int>;
                                var var2784: Int;
                                var var2786: Int;
                                var var2788: Int;
                                var var2832: Bool;
                                if (var2700 >= 0 && var2700 < var2741.wid && var2713 >= 0 && var2713 < var2741.hei) {
                                    var var2763: Bool;
                                    if (var2700 >= 0 && var2700 < var2741.wid && var2713 >= 0 && var2713 < var2741.hei) {
                                        var wid10: Int;
                                        wid10 = var2741.wid;
                                        var2763 = var2741.collisions[var2700 + var2713 * var2741.wid] & 1 != 0;
                                    } else {
                                        var2763 = true;
                                    }
                                    if (var2763) {
                                        var wid11: Int;
                                        wid11 = var2741.wid;
                                        if (var2741.collisions[var2700 + var2713 * var2741.wid] & 4 == 0) {
                                            if (false) {
                                                if (this._level == null) {
                                                    var2777 = null;
                                                } else {
                                                    var2777 = this._level.map;
                                                }
                                                if (var2700 >= 0 && var2700 < var2777.wid && var2713 >= 0 && var2713 < var2777.hei) {
                                                    var2783 = var2777.collisions;
                                                    var2784 = var2777.wid;
                                                    var2786 = var2700 + var2713 * var2784;
                                                    var2788 = var2783[var2786];
                                                    if (var2788 & 8 != 0) {
                                                        if (var2700 < 0 || var2700 >= var2777.wid || var2713 + 1 < 0 || var2713 + 1 >= var2777.hei || var2777.collisions[var2700 + (var2713 + 1) * var2777.wid] & 1 != 0) {
                                                            var2832 = var2700 >= 0 && var2700 < var2777.wid && var2713 - 1 >= 0 && var2713 - 1 < var2777.hei && var2777.collisions[var2700 + (var2713 - 1) * var2777.wid] & 512 != 0;
                                                        } else {
                                                            var2832 = true;
                                                        }
                                                    } else {
                                                        var2832 = false;
                                                    }
                                                } else {
                                                    var2832 = false;
                                                }
                                            } else {
                                                var2832 = false;
                                            }
                                        } else {
                                            var2832 = true;
                                        }
                                    } else {
                                        var2832 = true;
                                    }
                                } else {
                                    if (false) {
                                        if (this._level == null) {
                                            var2777 = null;
                                        } else {
                                            var2777 = this._level.map;
                                        }
                                        if (var2700 >= 0 && var2700 < var2777.wid && var2713 >= 0 && var2713 < var2777.hei) {
                                            var2783 = var2777.collisions;
                                            var2784 = var2777.wid;
                                            var2786 = var2700 + var2713 * var2784;
                                            var2788 = var2783[var2786];
                                            if (var2788 & 8 != 0) {
                                                if (var2700 < 0 || var2700 >= var2777.wid || var2713 + 1 < 0 || var2713 + 1 >= var2777.hei || var2777.collisions[var2700 + (var2713 + 1) * var2777.wid] & 1 != 0) {
                                                    var2832 = var2700 >= 0 && var2700 < var2777.wid && var2713 - 1 >= 0 && var2713 - 1 < var2777.hei && var2777.collisions[var2700 + (var2713 - 1) * var2777.wid] & 512 != 0;
                                                } else {
                                                    var2832 = true;
                                                }
                                            } else {
                                                var2832 = false;
                                            }
                                        } else {
                                            var2832 = false;
                                        }
                                    } else {
                                        var2832 = false;
                                    }
                                }
                                var var2842: Bool;
                                if (!var2832) {
                                    var var2834: LevelMap;
                                    if (this._level == null) {
                                        var2834 = null;
                                    } else {
                                        var2834 = this._level.map;
                                    }
                                    var var2836: Int;
                                    var2836 = cast(null, Int);
                                    var wid12: Int;
                                    wid12 = var2834.wid;
                                    var var2839: Int;
                                    var2839 = var2700 + var2713 * var2834.wid;
                                    if (var2839 >= var2834.fastSpots.length) {
                                        var2842 = false;
                                    } else {
                                        var fastSpots2: Array<SpotFlags>;
                                        fastSpots2 = cast var2834.fastSpots;
                                        var var2845: SpotFlags;
                                        var2845 = var2834.fastSpots[var2839];
                                        if (var2845 != null) {
                                            var var2849: Int;
                                            if (var2836 > 31) {
                                                var2849 = var2845.high;
                                            } else {
                                                var2849 = var2845.low;
                                            }
                                            var2842 = var2849 & 1 << var2836 != 0;
                                        } else {
                                            var2842 = false;
                                        }
                                    }
                                } else {
                                    var2842 = true;
                                }
                                var var2969: Bool;
                                if (var2842) {
                                    var var2855: LevelMap;
                                    if (this._level == null) {
                                        var2855 = null;
                                    } else {
                                        var2855 = this._level.map;
                                    }
                                    var var2891: LevelMap;
                                    var var2897: Array<Int>;
                                    var var2898: Int;
                                    var var2900: Int;
                                    var var2902: Int;
                                    var var2946: Bool;
                                    if (var2722 >= 0 && var2722 < var2855.wid && var2735 >= 0 && var2735 < var2855.hei) {
                                        var var2877: Bool;
                                        if (var2722 >= 0 && var2722 < var2855.wid && var2735 >= 0 && var2735 < var2855.hei) {
                                            var wid13: Int;
                                            wid13 = var2855.wid;
                                            var2877 = var2855.collisions[var2722 + var2735 * var2855.wid] & 1 != 0;
                                        } else {
                                            var2877 = true;
                                        }
                                        if (var2877) {
                                            var wid14: Int;
                                            wid14 = var2855.wid;
                                            if (var2855.collisions[var2722 + var2735 * var2855.wid] & 4 == 0) {
                                                if (false) {
                                                    if (this._level == null) {
                                                        var2891 = null;
                                                    } else {
                                                        var2891 = this._level.map;
                                                    }
                                                    if (var2722 >= 0 && var2722 < var2891.wid && var2735 >= 0 && var2735 < var2891.hei) {
                                                        var2897 = var2891.collisions;
                                                        var2898 = var2891.wid;
                                                        var2900 = var2722 + var2735 * var2898;
                                                        var2902 = var2897[var2900];
                                                        if (var2902 & 8 != 0) {
                                                            if (var2722 < 0 || var2722 >= var2891.wid || var2735 + 1 < 0 || var2735 + 1 >= var2891.hei || var2891.collisions[var2722 + (var2735 + 1) * var2891.wid] & 1 != 0) {
                                                                var2946 = var2722 >= 0 && var2722 < var2891.wid && var2735 - 1 >= 0 && var2735 - 1 < var2891.hei && var2891.collisions[var2722 + (var2735 - 1) * var2891.wid] & 512 != 0;
                                                            } else {
                                                                var2946 = true;
                                                            }
                                                        } else {
                                                            var2946 = false;
                                                        }
                                                    } else {
                                                        var2946 = false;
                                                    }
                                                } else {
                                                    var2946 = false;
                                                }
                                            } else {
                                                var2946 = true;
                                            }
                                        } else {
                                            var2946 = true;
                                        }
                                    } else {
                                        if (false) {
                                            if (this._level == null) {
                                                var2891 = null;
                                            } else {
                                                var2891 = this._level.map;
                                            }
                                            if (var2722 >= 0 && var2722 < var2891.wid && var2735 >= 0 && var2735 < var2891.hei) {
                                                var2897 = var2891.collisions;
                                                var2898 = var2891.wid;
                                                var2900 = var2722 + var2735 * var2898;
                                                var2902 = var2897[var2900];
                                                if (var2902 & 8 != 0) {
                                                    if (var2722 < 0 || var2722 >= var2891.wid || var2735 + 1 < 0 || var2735 + 1 >= var2891.hei || var2891.collisions[var2722 + (var2735 + 1) * var2891.wid] & 1 != 0) {
                                                        var2946 = var2722 >= 0 && var2722 < var2891.wid && var2735 - 1 >= 0 && var2735 - 1 < var2891.hei && var2891.collisions[var2722 + (var2735 - 1) * var2891.wid] & 512 != 0;
                                                    } else {
                                                        var2946 = true;
                                                    }
                                                } else {
                                                    var2946 = false;
                                                }
                                            } else {
                                                var2946 = false;
                                            }
                                        } else {
                                            var2946 = false;
                                        }
                                    }
                                    var var2956: Bool;
                                    if (!var2946) {
                                        var var2948: LevelMap;
                                        if (this._level == null) {
                                            var2948 = null;
                                        } else {
                                            var2948 = this._level.map;
                                        }
                                        var var2950: Int;
                                        var2950 = cast(null, Int);
                                        var wid15: Int;
                                        wid15 = var2948.wid;
                                        var var2953: Int;
                                        var2953 = var2722 + var2735 * var2948.wid;
                                        if (var2953 >= var2948.fastSpots.length) {
                                            var2956 = false;
                                        } else {
                                            var fastSpots3: Array<SpotFlags>;
                                            fastSpots3 = cast var2948.fastSpots;
                                            var var2959: SpotFlags;
                                            var2959 = var2948.fastSpots[var2953];
                                            if (var2959 != null) {
                                                var var2963: Int;
                                                if (var2950 > 31) {
                                                    var2963 = var2959.high;
                                                } else {
                                                    var2963 = var2959.low;
                                                }
                                                var2956 = var2963 & 1 << var2950 != 0;
                                            } else {
                                                var2956 = false;
                                            }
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
                                    var var2972: Int;
                                    var2972 = var2735 - var2713;
                                    var var2973: Int;
                                    var2973 = var2722 - var2700;
                                    var var2975: Int;
                                    var2975 = (var2972 < 0 ? -var2972 : var2972);
                                    var var2977: Int;
                                    var2977 = (var2973 < 0 ? -var2973 : var2973);
                                    var var2978: Bool;
                                    var2978 = var2975 > var2977;
                                    if (var2975 > var2977) {
                                        var2736 = var2713;
                                        var2737 = var2700;
                                        var2738 = var2735;
                                        var2739 = var2722;
                                    }
                                    if (var2738 < var2736) {
                                        var var2979: Int;
                                        var2979 = var2736;
                                        var2736 = var2738;
                                        var2738 = var2979;
                                        var var2980: Int;
                                        var2980 = var2737;
                                        var2737 = var2739;
                                        var2739 = var2980;
                                    }
                                    var var2981: Int;
                                    var2981 = var2738 - var2736;
                                    var var2982: Int;
                                    var2982 = var2739 - var2737;
                                    var var2985: Int;
                                    var2985 = Math.floor((var2739 - var2737 < 0 ? -var2982 : var2982));
                                    var var2989: Int;
                                    var2989 = Math.floor(var2981 / 2.0);
                                    var var125: Int;
                                    var125 = var2737;
                                    var var126: Int;
                                    var126 = (var2737 < var2739 ? 1 : -1);
                                    var var2990: Bool;
                                    var2990 = true;
                                    if (var2978) {
                                        var128 = var2738 + 1;
                                        for (var2991 in var2736...var128) {
                                            var var2993: LevelMap;
                                            if (this._level == null) {
                                                var2993 = null;
                                            } else {
                                                var2993 = this._level.map;
                                            }
                                            var var3026: LevelMap;
                                            var var3032: Array<Int>;
                                            var var3033: Int;
                                            var var3035: Int;
                                            var var3037: Int;
                                            var var3079: Bool;
                                            if (var125 >= 0 && var125 < var2993.wid && var2991 >= 0 && var2991 < var2993.hei) {
                                                var var3012: Bool;
                                                if (var125 >= 0 && var125 < var2993.wid && var2991 >= 0 && var2991 < var2993.hei) {
                                                    var wid8: Int;
                                                    wid8 = var2993.wid;
                                                    var3012 = var2993.collisions[var125 + var2991 * var2993.wid] & 1 != 0;
                                                } else {
                                                    var3012 = true;
                                                }
                                                if (var3012) {
                                                    var wid16: Int;
                                                    wid16 = var2993.wid;
                                                    if (var2993.collisions[var125 + var2991 * var2993.wid] & 4 == 0) {
                                                        if (false) {
                                                            if (this._level == null) {
                                                                var3026 = null;
                                                            } else {
                                                                var3026 = this._level.map;
                                                            }
                                                            if (var125 >= 0 && var125 < var3026.wid && var2991 >= 0 && var2991 < var3026.hei) {
                                                                var3032 = var3026.collisions;
                                                                var3033 = var3026.wid;
                                                                var3035 = var125 + var2991 * var3033;
                                                                var3037 = var3032[var3035];
                                                                if (var3037 & 8 != 0) {
                                                                    if (var125 < 0 || var125 >= var3026.wid || var2991 + 1 < 0 || var2991 + 1 >= var3026.hei || var3026.collisions[var125 + (var2991 + 1) * var3026.wid] & 1 != 0) {
                                                                        var3079 = var125 >= 0 && var125 < var3026.wid && var2991 - 1 >= 0 && var2991 - 1 < var3026.hei && var3026.collisions[var125 + (var2991 - 1) * var3026.wid] & 512 != 0;
                                                                    } else {
                                                                        var3079 = true;
                                                                    }
                                                                } else {
                                                                    var3079 = false;
                                                                }
                                                            } else {
                                                                var3079 = false;
                                                            }
                                                        } else {
                                                            var3079 = false;
                                                        }
                                                    } else {
                                                        var3079 = true;
                                                    }
                                                } else {
                                                    var3079 = true;
                                                }
                                            } else {
                                                if (false) {
                                                    if (this._level == null) {
                                                        var3026 = null;
                                                    } else {
                                                        var3026 = this._level.map;
                                                    }
                                                    if (var125 >= 0 && var125 < var3026.wid && var2991 >= 0 && var2991 < var3026.hei) {
                                                        var3032 = var3026.collisions;
                                                        var3033 = var3026.wid;
                                                        var3035 = var125 + var2991 * var3033;
                                                        var3037 = var3032[var3035];
                                                        if (var3037 & 8 != 0) {
                                                            if (var125 < 0 || var125 >= var3026.wid || var2991 + 1 < 0 || var2991 + 1 >= var3026.hei || var3026.collisions[var125 + (var2991 + 1) * var3026.wid] & 1 != 0) {
                                                                var3079 = var125 >= 0 && var125 < var3026.wid && var2991 - 1 >= 0 && var2991 - 1 < var3026.hei && var3026.collisions[var125 + (var2991 - 1) * var3026.wid] & 512 != 0;
                                                            } else {
                                                                var3079 = true;
                                                            }
                                                        } else {
                                                            var3079 = false;
                                                        }
                                                    } else {
                                                        var3079 = false;
                                                    }
                                                } else {
                                                    var3079 = false;
                                                }
                                            }
                                            var var3089: Bool;
                                            if (!var3079) {
                                                var var3081: LevelMap;
                                                if (this._level == null) {
                                                    var3081 = null;
                                                } else {
                                                    var3081 = this._level.map;
                                                }
                                                var var3083: Int;
                                                var3083 = cast(null, Int);
                                                var wid17: Int;
                                                wid17 = var3081.wid;
                                                var var3086: Int;
                                                var3086 = var125 + var2991 * var3081.wid;
                                                if (var3086 >= var3081.fastSpots.length) {
                                                    var3089 = false;
                                                } else {
                                                    var fastSpots4: Array<SpotFlags>;
                                                    fastSpots4 = cast var3081.fastSpots;
                                                    var var3092: SpotFlags;
                                                    var3092 = var3081.fastSpots[var3086];
                                                    if (var3092 != null) {
                                                        var var3096: Int;
                                                        if (var3083 > 31) {
                                                            var3096 = var3092.high;
                                                        } else {
                                                            var3096 = var3092.low;
                                                        }
                                                        var3089 = var3096 & 1 << var3083 != 0;
                                                    } else {
                                                        var3089 = false;
                                                    }
                                                }
                                            } else {
                                                var3089 = true;
                                            }
                                            if (!var3089) {
                                                var2990 = false;
                                                break;
                                            }
                                            var var3102: Int;
                                            var3102 = var2989 - var2985;
                                            var2989 = var3102;
                                            if (var3102 < 0) {
                                                var125 += var126;
                                                var2989 += var2981;
                                            }
                                        }
                                    } else {
                                        var var3108: Int;
                                        var3108 = var2738 + 1;
                                        for (var3109 in var2736...var3108) {
                                            var var3111: LevelMap;
                                            if (this._level == null) {
                                                var3111 = null;
                                            } else {
                                                var3111 = this._level.map;
                                            }
                                            var var3147: LevelMap;
                                            var var3153: Array<Int>;
                                            var var3154: Int;
                                            var var3156: Int;
                                            var var3158: Int;
                                            var var3202: Bool;
                                            if (var3109 >= 0 && var3109 < var3111.wid && var125 >= 0 && var125 < var3111.hei) {
                                                var var3133: Bool;
                                                if (var3109 >= 0 && var3109 < var3111.wid && var125 >= 0 && var125 < var3111.hei) {
                                                    var wid18: Int;
                                                    wid18 = var3111.wid;
                                                    var3133 = var3111.collisions[var3109 + var125 * var3111.wid] & 1 != 0;
                                                } else {
                                                    var3133 = true;
                                                }
                                                if (var3133) {
                                                    var wid19: Int;
                                                    wid19 = var3111.wid;
                                                    if (var3111.collisions[var3109 + var125 * var3111.wid] & 4 == 0) {
                                                        if (false) {
                                                            if (this._level == null) {
                                                                var3147 = null;
                                                            } else {
                                                                var3147 = this._level.map;
                                                            }
                                                            if (var3109 >= 0 && var3109 < var3147.wid && var125 >= 0 && var125 < var3147.hei) {
                                                                var3153 = var3147.collisions;
                                                                var3154 = var3147.wid;
                                                                var3156 = var3109 + var125 * var3154;
                                                                var3158 = var3153[var3156];
                                                                if (var3158 & 8 != 0) {
                                                                    if (var3109 < 0 || var3109 >= var3147.wid || var125 + 1 < 0 || var125 + 1 >= var3147.hei || var3147.collisions[var3109 + (var125 + 1) * var3147.wid] & 1 != 0) {
                                                                        var3202 = var3109 >= 0 && var3109 < var3147.wid && var125 - 1 >= 0 && var125 - 1 < var3147.hei && var3147.collisions[var3109 + (var125 - 1) * var3147.wid] & 512 != 0;
                                                                    } else {
                                                                        var3202 = true;
                                                                    }
                                                                } else {
                                                                    var3202 = false;
                                                                }
                                                            } else {
                                                                var3202 = false;
                                                            }
                                                        } else {
                                                            var3202 = false;
                                                        }
                                                    } else {
                                                        var3202 = true;
                                                    }
                                                } else {
                                                    var3202 = true;
                                                }
                                            } else {
                                                if (false) {
                                                    if (this._level == null) {
                                                        var3147 = null;
                                                    } else {
                                                        var3147 = this._level.map;
                                                    }
                                                    if (var3109 >= 0 && var3109 < var3147.wid && var125 >= 0 && var125 < var3147.hei) {
                                                        var3153 = var3147.collisions;
                                                        var3154 = var3147.wid;
                                                        var3156 = var3109 + var125 * var3154;
                                                        var3158 = var3153[var3156];
                                                        if (var3158 & 8 != 0) {
                                                            if (var3109 < 0 || var3109 >= var3147.wid || var125 + 1 < 0 || var125 + 1 >= var3147.hei || var3147.collisions[var3109 + (var125 + 1) * var3147.wid] & 1 != 0) {
                                                                var3202 = var3109 >= 0 && var3109 < var3147.wid && var125 - 1 >= 0 && var125 - 1 < var3147.hei && var3147.collisions[var3109 + (var125 - 1) * var3147.wid] & 512 != 0;
                                                            } else {
                                                                var3202 = true;
                                                            }
                                                        } else {
                                                            var3202 = false;
                                                        }
                                                    } else {
                                                        var3202 = false;
                                                    }
                                                } else {
                                                    var3202 = false;
                                                }
                                            }
                                            var var3212: Bool;
                                            if (!var3202) {
                                                var var3204: LevelMap;
                                                if (this._level == null) {
                                                    var3204 = null;
                                                } else {
                                                    var3204 = this._level.map;
                                                }
                                                var var3206: Int;
                                                var3206 = cast(null, Int);
                                                var wid20: Int;
                                                wid20 = var3204.wid;
                                                var var3209: Int;
                                                var3209 = var3109 + var125 * var3204.wid;
                                                if (var3209 >= var3204.fastSpots.length) {
                                                    var3212 = false;
                                                } else {
                                                    var fastSpots5: Array<SpotFlags>;
                                                    fastSpots5 = cast var3204.fastSpots;
                                                    var var3215: SpotFlags;
                                                    var3215 = var3204.fastSpots[var3209];
                                                    if (var3215 != null) {
                                                        var var3219: Int;
                                                        if (var3206 > 31) {
                                                            var3219 = var3215.high;
                                                        } else {
                                                            var3219 = var3215.low;
                                                        }
                                                        var3212 = var3219 & 1 << var3206 != 0;
                                                    } else {
                                                        var3212 = false;
                                                    }
                                                }
                                            } else {
                                                var3212 = true;
                                            }
                                            if (!var3212) {
                                                var2990 = false;
                                                break;
                                            }
                                            var var3225: Int;
                                            var3225 = var2989 - var2985;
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
                                var var3229: Int;
                                var3229 = var2700;
                                var var3230: Int;
                                var3230 = var2713;
                                var var3231: Int;
                                var3231 = var2722;
                                var var3232: Int;
                                var3232 = var2735;
                                var var135: ((Int, Int) -> Bool);
                                if (false) {
                                    var135 = this.isPositionEmptyWithoutOneWay;
                                } else {
                                    var135 = this.isPositionEmpty;
                                }
                                if (var135(var2700, var2713) && var135(var2722, var2735)) {
                                    var var3236: Int;
                                    var3236 = var2735 - var2713;
                                    var var3237: Int;
                                    var3237 = var2722 - var2700;
                                    var var3239: Int;
                                    var3239 = (var3236 < 0 ? -var3236 : var3236);
                                    var var3241: Int;
                                    var3241 = (var3237 < 0 ? -var3237 : var3237);
                                    var var3242: Bool;
                                    var3242 = var3239 > var3241;
                                    if (var3239 > var3241) {
                                        var3229 = var2713;
                                        var3230 = var2700;
                                        var3231 = var2735;
                                        var3232 = var2722;
                                    }
                                    if (var3231 < var3229) {
                                        var var3243: Int;
                                        var3243 = var3229;
                                        var3229 = var3231;
                                        var3231 = var3243;
                                        var var3244: Int;
                                        var3244 = var3230;
                                        var3230 = var3232;
                                        var3232 = var3244;
                                    }
                                    var var3245: Int;
                                    var3245 = var3231 - var3229;
                                    var var3246: Int;
                                    var3246 = var3232 - var3230;
                                    var var3250: Int;
                                    var3250 = Math.floor((var3232 - var3230 < 0 ? -var3246 : var3246));
                                    var var3254: Int;
                                    var3254 = Math.floor(var3245 / 2.0);
                                    var var3255: Int;
                                    var3255 = var3230;
                                    var var3256: Int;
                                    var3256 = (var3230 < var3232 ? 1 : -1);
                                    var var3257: Bool;
                                    var3257 = true;
                                    if (var3242) {
                                        var var3260: Int;
                                        var3260 = var3231 + 1;
                                        for (var3261 in var3229...var3260) {
                                            var var3262: Bool;
                                            var3262 = var135(var3255, var3261);
                                            if (!var3262) {
                                                var3257 = false;
                                                break;
                                            }
                                            var var3264: Int;
                                            var3264 = var3254 - var3250;
                                            var3254 = var3264;
                                            if (var3264 < 0) {
                                                var3255 += var3256;
                                                var3254 += var3245;
                                            }
                                        }
                                    } else {
                                        var var3270: Int;
                                        var3270 = var3231 + 1;
                                        for (var3271 in var3229...var3270) {
                                            var var3272: Bool;
                                            var3272 = var135(var3271, var3255);
                                            if (!var3272) {
                                                var3257 = false;
                                                break;
                                            }
                                            var var3274: Int;
                                            var3274 = var3254 - var3250;
                                            var3254 = var3274;
                                            if (var3274 < 0) {
                                                var3255 += var3256;
                                                var3254 += var3245;
                                            }
                                        }
                                    }
                                    var2691 = var3257;
                                } else {
                                    var2691 = false;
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
                    var dhAll3: Array<tool.DecisionHelper.DecisionElement>;
                    dhAll3 = cast dh.all;
                    dh.all[var2598].out = true;
                }
            }
            var dhElementsCount2: Int = dh.elementsCount;
            for (var3290 in 0...dhElementsCount2) {
                var dhAll4: Array<tool.DecisionHelper.DecisionElement>;
                dhAll4 = cast dh.all;
                var var3353: Bool;
                if (!dh.all[var3290].out) {
                    var dhAll5: Array<tool.DecisionHelper.DecisionElement>;
                    dhAll5 = cast dh.all;
                    var var3299: tool.DecisionHelper.DecisionElement;
                    var3299 = dh.all[var3290];
                    var item6: Dynamic;
                    item6 = var3299.item;
                    var item7: en.Mob;
                    item7 = var3299.item;
                    var cx21: Int;
                    cx21 = this.cx;
                    var cx22: Float;
                    cx22 = this.cx;
                    var xr6: Float;
                    xr6 = this.xr;
                    var var3309: Float;
                    var3309 = (cx22 + this.xr) * 24.0;
                    var cx23: Int;
                    cx23 = item7.cx;
                    var cx24: Float;
                    cx24 = item7.cx;
                    var xr7: Float;
                    xr7 = item7.xr;
                    var var3316: Float;
                    var3316 = var3309 - (cx24 + item7.xr) * 24.0;
                    var3353 = (var3316 < 0.0 ? -var3316 : var3316) > 48.0 || (this.cy + this.yr) * 24.0 - this.hei * 0.5 < item7.get_headY() - 36.0 - this.radius || (item7.cy + item7.yr) * 24.0 + 15.0 < (this.cy + this.yr) * 24.0 - this.hei * 0.5;
                } else {
                    var3353 = false;
                }
                if (var3353) {
                    var dhAll6: Array<tool.DecisionHelper.DecisionElement>;
                    dhAll6 = cast dh.all;
                    dh.all[var3290].out = true;
                }
            }
            var dhElementsCount3: Int = dh.elementsCount;
            for (var3362 in 0...dhElementsCount3) {
                var dhAll7: Array<tool.DecisionHelper.DecisionElement>;
                dhAll7 = cast dh.all;
                if (!dh.all[var3362].out) {
                    var dhAll8: Array<tool.DecisionHelper.DecisionElement>;
                    dhAll8 = cast dh.all;
                    var var3371: tool.DecisionHelper.DecisionElement;
                    var3371 = dh.all[var3362];
                    var score2: Float;
                    score2 = var3371.score;
                    var dhAll9: Array<tool.DecisionHelper.DecisionElement>;
                    dhAll9 = cast dh.all;
                    var var136: tool.DecisionHelper.DecisionElement;
                    var136 = dh.all[var3362];
                    var item8: Dynamic;
                    item8 = var136.item;
                    var item9: en.Mob;
                    item9 = var136.item;
                    var var3382: Float;
                    if (item9 == null) {
                        var3382 = 99999.0;
                    } else {
                        var var3384: Float;
                        if (item9 == null) {
                            var3384 = 99999.0;
                        } else {
                            var cx25: Int;
                            cx25 = this.cx;
                            var cx26: Float;
                            cx26 = this.cx;
                            var xr8: Float;
                            xr8 = this.xr;
                            var var3389: Float;
                            var3389 = cx26 + this.xr;
                            var cx27: Int;
                            cx27 = item9.cx;
                            var cx28: Float;
                            cx28 = item9.cx;
                            var xr9: Float;
                            xr9 = item9.xr;
                            var var3394: Float;
                            var3394 = var3389 - (cx28 + item9.xr);
                            var cy15: Int;
                            cy15 = this.cy;
                            var cy16: Float;
                            cy16 = this.cy;
                            var yr11: Float;
                            yr11 = this.yr;
                            var var3398: Float;
                            var3398 = cy16 + this.yr;
                            var hei6: Float;
                            hei6 = this.hei;
                            var var3401: Float;
                            var3401 = var3398 - 0.020833333333333332 * this.hei;
                            var cy17: Int;
                            cy17 = item9.cy;
                            var cy18: Float;
                            cy18 = item9.cy;
                            var yr12: Float;
                            yr12 = item9.yr;
                            var var3405: Float;
                            var3405 = cy18 + item9.yr;
                            var hei7: Float;
                            hei7 = item9.hei;
                            var var3408: Float;
                            var3408 = var3405 - 0.020833333333333332 * item9.hei;
                            var3384 = var3394 * var3394 + (var3401 - var3408) * (var3401 - var3408);
                        }
                        var3382 = Math.sqrt(var3384);
                    }
                    var3371.score = score2 + -var3382 * 0.5;
                }
            }
            var e4: en.Mob = dh.getBest();
            if (e4 != null) {
                var cd8: tool.Cooldown;
                cd8 = this.cd;
                cd8._setF(1916796928, (cast 8) * this.cd.baseFps, false);
                this.releaseItem(false);
                this.controlsToHero();
                this.victim = e4;
                this.stopClimbing();
                this.collisionMode = CollisionMode.None;
                var cd9: tool.Cooldown;
                cd9 = this.cd;
                cd9._unsetK(1170210816);
                if (0.0 < 0.15) {
                    var cd10: tool.Cooldown;
                    cd10 = this.cd;
                    cd10._setF(-1491075072, 0.15 * this.cd.baseFps, false);
                }
                var cd11: tool.Cooldown;
                cd11 = this.cd;
                cd11._setF(-1493172224, 99999.0 * this.cd.baseFps, false);
            }
        }
        var tryGrabStuff: ((Entity) -> Bool) = function(e: Entity): Bool {
        var var69: Int;
        var var16: Bool;
        var var14: LevelMap;
        var eCx: Int;
        var eCy: Int;
        var var107: Bool;
        var var116: Int;
        var var128: Int;
        var var137: Int;
        var var148: Int;
        var var149: Int;
        var var29: Int;
        var var30: Int;
        var var31: Int;
        var var151: LevelMap;
        var var19: LevelMap;
        var var37: Bool;
        var var237: LevelMap;
        var var239: Int;
        var var242: Int;
        var var40: Bool;
        var var41: SpotFlags;
        var var247: Int;
        var var253: LevelMap;
        var var35: LevelMap;
        var controller3: Bool;
        var var344: LevelMap;
        var var346: Int;
        var var349: Int;
        var var45: Bool;
        var var354: SpotFlags;
        var var358: Int;
        var var363: Bool;
        var var366: Int;
        var var367: Int;
        var var369: Int;
        var var371: Int;
        var var372: Bool;
        var var373: Int;
        var var374: Int;
        var var375: Int;
        var var376: Int;
        var var378: Int;
        var var382: Int;
        var var49: Int;
        var var50: Int;
        var var383: Bool;
        var var52: Int;
        var var386: LevelMap;
        var wid2: Int;
        var var405: Bool;
        var wid3: Int;
        var yr3: LevelMap;
        var var58: Bool;
        var var473: LevelMap;
        var var475: Int;
        var wid4: Int;
        var var478: Int;
        var groundYr3: Bool;
        var var483: SpotFlags;
        var var487: Int;
        var var493: Int;
        var var499: Int;
        var var502: LevelMap;
        var wid5: Int;
        var var524: Bool;
        var wid6: Int;
        var var538: LevelMap;
        var var593: Bool;
        var var595: LevelMap;
        var var597: Int;
        var wid7: Int;
        var var600: Int;
        var var603: Bool;
        var var606: SpotFlags;
        var var610: Int;
        var var616: Int;
        var var620: Int;
        var var621: Int;
        var var622: Int;
        var var623: Int;
        var var61: ((Int, Int) -> Bool);
        var var627: Int;
        var var628: Int;
        var var630: Int;
        var var632: Int;
        var var633: Bool;
        var cx6: Int;
        var var635: Int;
        var var636: Int;
        var var637: Int;
        var var641: Int;
        var var645: Int;
        var var646: Int;
        var var647: Int;
        var var648: Bool;
        var var651: Int;
        var yr5: Int;
        var var661: Int;
        var var665: Int;
        var var670: Bool;
        if (e.life > 0 && !e.destroyed && e._targetable) {
            var arg0Dir: Int = this.dir;
            if (e == null) {
                var69 = this.dir;
            } else {
                var69 = ((e.cx + e.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
            }
            if (arg0Dir == var69) {
                if (!Std.is(e, en.inter.Door) && !Std.is(e, en.active.EtheralDoorSocle)) {
                    var16 = false;
                } else {
                    if (this._level == null) {
                        var14 = null;
                    } else {
                        var14 = this._level.map;
                    }
                    eCx = e.cx;
                    eCy = e.cy;
                    var16 = eCx < 0 || eCx >= var14.wid || eCy < 0 || eCy >= var14.hei || var14.collisions[eCx + eCy * var14.wid] & 1 != 0;
                }
                if (var16) {
                    var107 = this.sightCheckCase(e.cx - 1, e.cy, false, null) || this.sightCheckCase(e.cx + 1, e.cy, false, null);
                } else {
                    var116 = Std.int((this.cx + this.xr) * 24.0 / 24.0);
                    var128 = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
                    var137 = Std.int((e.cx + e.xr) * 24.0 / 24.0);
                    var148 = Std.int(((e.cy + e.yr) * 24.0 - e.hei * 0.5) / 24.0);
                    if (null != null) {
                        var149 = var116;
                        var29 = var128;
                        var30 = var137;
                        var31 = var148;
                        if (this._level == null) {
                            var151 = null;
                        } else {
                            var151 = this._level.map;
                        }
                        if (var116 >= 0 && var116 < var151.wid && var128 >= 0 && var128 < var151.hei) {
                            if (var116 < 0 || var116 >= var151.wid || var128 < 0 || var128 >= var151.hei || var151.collisions[var116 + var128 * var151.wid] & 1 != 0 && var151.collisions[var116 + var128 * var151.wid] & 4 == 0) {
                                if (false) {
                                    if (this._level == null) {
                                        var19 = null;
                                    } else {
                                        var19 = this._level.map;
                                    }
                                    if (var116 >= 0 && var116 < var19.wid && var128 >= 0 && var128 < var19.hei) {
                                        if (var19.collisions[var116 + var128 * var19.wid] & 8 != 0) {
                                            if (var116 < 0 || var116 >= var19.wid || var128 + 1 < 0 || var128 + 1 >= var19.hei || var19.collisions[var116 + (var128 + 1) * var19.wid] & 1 != 0) {
                                                var37 = var116 >= 0 && var116 < var19.wid && var128 - 1 >= 0 && var128 - 1 < var19.hei && var19.collisions[var116 + (var128 - 1) * var19.wid] & 512 != 0;
                                            } else {
                                                var37 = true;
                                            }
                                        } else {
                                            var37 = false;
                                        }
                                    } else {
                                        var37 = false;
                                    }
                                } else {
                                    var37 = false;
                                }
                            } else {
                                var37 = true;
                            }
                        } else {
                            if (false) {
                                if (this._level == null) {
                                    var19 = null;
                                } else {
                                    var19 = this._level.map;
                                }
                                if (var116 >= 0 && var116 < var19.wid && var128 >= 0 && var128 < var19.hei) {
                                    if (var19.collisions[var116 + var128 * var19.wid] & 8 != 0) {
                                        if (var116 < 0 || var116 >= var19.wid || var128 + 1 < 0 || var128 + 1 >= var19.hei || var19.collisions[var116 + (var128 + 1) * var19.wid] & 1 != 0) {
                                            var37 = var116 >= 0 && var116 < var19.wid && var128 - 1 >= 0 && var128 - 1 < var19.hei && var19.collisions[var116 + (var128 - 1) * var19.wid] & 512 != 0;
                                        } else {
                                            var37 = true;
                                        }
                                    } else {
                                        var37 = false;
                                    }
                                } else {
                                    var37 = false;
                                }
                            } else {
                                var37 = false;
                            }
                        }
                        if (!var37) {
                            if (this._level == null) {
                                var237 = null;
                            } else {
                                var237 = this._level.map;
                            }
                            var239 = cast(null, Int);
                            var242 = var116 + var128 * var237.wid;
                            if (var242 >= var237.fastSpots.length) {
                                var40 = false;
                            } else {
                                var41 = var237.fastSpots[var242];
                                if (var41 != null) {
                                    if (var239 > 31) {
                                        var247 = var41.high;
                                    } else {
                                        var247 = var41.low;
                                    }
                                    var40 = var247 & 1 << var239 != 0;
                                } else {
                                    var40 = false;
                                }
                            }
                        } else {
                            var40 = true;
                        }
                        if (var40) {
                            if (this._level == null) {
                                var253 = null;
                            } else {
                                var253 = this._level.map;
                            }
                            if (var137 >= 0 && var137 < var253.wid && var148 >= 0 && var148 < var253.hei) {
                                if (var137 < 0 || var137 >= var253.wid || var148 < 0 || var148 >= var253.hei || var253.collisions[var137 + var148 * var253.wid] & 1 != 0 && var253.collisions[var137 + var148 * var253.wid] & 4 == 0) {
                                    if (false) {
                                        if (this._level == null) {
                                            var35 = null;
                                        } else {
                                            var35 = this._level.map;
                                        }
                                        if (var137 >= 0 && var137 < var35.wid && var148 >= 0 && var148 < var35.hei) {
                                            if (var35.collisions[var137 + var148 * var35.wid] & 8 != 0) {
                                                if (var137 < 0 || var137 >= var35.wid || var148 + 1 < 0 || var148 + 1 >= var35.hei || var35.collisions[var137 + (var148 + 1) * var35.wid] & 1 != 0) {
                                                    controller3 = var137 >= 0 && var137 < var35.wid && var148 - 1 >= 0 && var148 - 1 < var35.hei && var35.collisions[var137 + (var148 - 1) * var35.wid] & 512 != 0;
                                                } else {
                                                    controller3 = true;
                                                }
                                            } else {
                                                controller3 = false;
                                            }
                                        } else {
                                            controller3 = false;
                                        }
                                    } else {
                                        controller3 = false;
                                    }
                                } else {
                                    controller3 = true;
                                }
                            } else {
                                if (false) {
                                    if (this._level == null) {
                                        var35 = null;
                                    } else {
                                        var35 = this._level.map;
                                    }
                                    if (var137 >= 0 && var137 < var35.wid && var148 >= 0 && var148 < var35.hei) {
                                        if (var35.collisions[var137 + var148 * var35.wid] & 8 != 0) {
                                            if (var137 < 0 || var137 >= var35.wid || var148 + 1 < 0 || var148 + 1 >= var35.hei || var35.collisions[var137 + (var148 + 1) * var35.wid] & 1 != 0) {
                                                controller3 = var137 >= 0 && var137 < var35.wid && var148 - 1 >= 0 && var148 - 1 < var35.hei && var35.collisions[var137 + (var148 - 1) * var35.wid] & 512 != 0;
                                            } else {
                                                controller3 = true;
                                            }
                                        } else {
                                            controller3 = false;
                                        }
                                    } else {
                                        controller3 = false;
                                    }
                                } else {
                                    controller3 = false;
                                }
                            }
                            if (!controller3) {
                                if (this._level == null) {
                                    var344 = null;
                                } else {
                                    var344 = this._level.map;
                                }
                                var346 = cast(null, Int);
                                var349 = var137 + var148 * var344.wid;
                                if (var349 >= var344.fastSpots.length) {
                                    var45 = false;
                                } else {
                                    var354 = var344.fastSpots[var349];
                                    if (var354 != null) {
                                        if (var346 > 31) {
                                            var358 = var354.high;
                                        } else {
                                            var358 = var354.low;
                                        }
                                        var45 = var358 & 1 << var346 != 0;
                                    } else {
                                        var45 = false;
                                    }
                                }
                            } else {
                                var45 = true;
                            }
                            var363 = !var45;
                        } else {
                            var363 = true;
                        }
                        if (var363) {
                            var107 = false;
                        } else {
                            var366 = var148 - var128;
                            var367 = var137 - var116;
                            var369 = (var366 < 0 ? -var366 : var366);
                            var371 = (var367 < 0 ? -var367 : var367);
                            var372 = var369 > var371;
                            if (var369 > var371) {
                                var149 = var128;
                                var29 = var116;
                                var30 = var148;
                                var31 = var137;
                            }
                            if (var30 < var149) {
                                var373 = var149;
                                var149 = var30;
                                var30 = var373;
                                var374 = var29;
                                var29 = var31;
                                var31 = var374;
                            }
                            var375 = var30 - var149;
                            var376 = var31 - var29;
                            var378 = Math.floor((var31 - var29 < 0 ? -var376 : var376));
                            var382 = Math.floor(var375 / 2.0);
                            var49 = var29;
                            var50 = (var29 < var31 ? 1 : -1);
                            var383 = true;
                            if (var372) {
                                var52 = var30 + 1;
                                for (var384 in var149...var52) {
                                    if (this._level == null) {
                                        var386 = null;
                                    } else {
                                        var386 = this._level.map;
                                    }
                                    if (var49 >= 0 && var49 < var386.wid && var384 >= 0 && var384 < var386.hei) {
                                        if (var49 >= 0 && var49 < var386.wid && var384 >= 0 && var384 < var386.hei) {
                                            wid2 = var386.wid;
                                            var405 = var386.collisions[var49 + var384 * var386.wid] & 1 != 0;
                                        } else {
                                            var405 = true;
                                        }
                                        if (var405) {
                                            wid3 = var386.wid;
                                            if (var386.collisions[var49 + var384 * var386.wid] & 4 == 0) {
                                                if (false) {
                                                    if (this._level == null) {
                                                        yr3 = null;
                                                    } else {
                                                        yr3 = this._level.map;
                                                    }
                                                    if (var49 >= 0 && var49 < yr3.wid && var384 >= 0 && var384 < yr3.hei) {
                                                        if (yr3.collisions[var49 + var384 * yr3.wid] & 8 != 0) {
                                                            if (var49 < 0 || var49 >= yr3.wid || var384 + 1 < 0 || var384 + 1 >= yr3.hei || yr3.collisions[var49 + (var384 + 1) * yr3.wid] & 1 != 0) {
                                                                var58 = var49 >= 0 && var49 < yr3.wid && var384 - 1 >= 0 && var384 - 1 < yr3.hei && yr3.collisions[var49 + (var384 - 1) * yr3.wid] & 512 != 0;
                                                            } else {
                                                                var58 = true;
                                                            }
                                                        } else {
                                                            var58 = false;
                                                        }
                                                    } else {
                                                        var58 = false;
                                                    }
                                                } else {
                                                    var58 = false;
                                                }
                                            } else {
                                                var58 = true;
                                            }
                                        } else {
                                            var58 = true;
                                        }
                                    } else {
                                        if (false) {
                                            if (this._level == null) {
                                                yr3 = null;
                                            } else {
                                                yr3 = this._level.map;
                                            }
                                            if (var49 >= 0 && var49 < yr3.wid && var384 >= 0 && var384 < yr3.hei) {
                                                if (yr3.collisions[var49 + var384 * yr3.wid] & 8 != 0) {
                                                    if (var49 < 0 || var49 >= yr3.wid || var384 + 1 < 0 || var384 + 1 >= yr3.hei || yr3.collisions[var49 + (var384 + 1) * yr3.wid] & 1 != 0) {
                                                        var58 = var49 >= 0 && var49 < yr3.wid && var384 - 1 >= 0 && var384 - 1 < yr3.hei && yr3.collisions[var49 + (var384 - 1) * yr3.wid] & 512 != 0;
                                                    } else {
                                                        var58 = true;
                                                    }
                                                } else {
                                                    var58 = false;
                                                }
                                            } else {
                                                var58 = false;
                                            }
                                        } else {
                                            var58 = false;
                                        }
                                    }
                                    if (!var58) {
                                        if (this._level == null) {
                                            var473 = null;
                                        } else {
                                            var473 = this._level.map;
                                        }
                                        var475 = cast(null, Int);
                                        wid4 = var473.wid;
                                        var478 = var49 + var384 * var473.wid;
                                        if (var478 >= var473.fastSpots.length) {
                                            groundYr3 = false;
                                        } else {
                                            var483 = var473.fastSpots[var478];
                                            if (var483 != null) {
                                                if (var475 > 31) {
                                                    var487 = var483.high;
                                                } else {
                                                    var487 = var483.low;
                                                }
                                                groundYr3 = var487 & 1 << var475 != 0;
                                            } else {
                                                groundYr3 = false;
                                            }
                                        }
                                    } else {
                                        groundYr3 = true;
                                    }
                                    if (!groundYr3) {
                                        var383 = false;
                                        break;
                                    }
                                    var493 = var382 - var378;
                                    var382 = var493;
                                    if (var493 < 0) {
                                        var49 += var50;
                                        var382 += var375;
                                    }
                                }
                            } else {
                                var499 = var30 + 1;
                                for (var500 in var149...var499) {
                                    if (this._level == null) {
                                        var502 = null;
                                    } else {
                                        var502 = this._level.map;
                                    }
                                    if (var500 >= 0 && var500 < var502.wid && var49 >= 0 && var49 < var502.hei) {
                                        if (var500 >= 0 && var500 < var502.wid && var49 >= 0 && var49 < var502.hei) {
                                            wid5 = var502.wid;
                                            var524 = var502.collisions[var500 + var49 * var502.wid] & 1 != 0;
                                        } else {
                                            var524 = true;
                                        }
                                        if (var524) {
                                            wid6 = var502.wid;
                                            if (var502.collisions[var500 + var49 * var502.wid] & 4 == 0) {
                                                if (false) {
                                                    if (this._level == null) {
                                                        var538 = null;
                                                    } else {
                                                        var538 = this._level.map;
                                                    }
                                                    if (var500 >= 0 && var500 < var538.wid && var49 >= 0 && var49 < var538.hei) {
                                                        if (var538.collisions[var500 + var49 * var538.wid] & 8 != 0) {
                                                            if (var500 < 0 || var500 >= var538.wid || var49 + 1 < 0 || var49 + 1 >= var538.hei || var538.collisions[var500 + (var49 + 1) * var538.wid] & 1 != 0) {
                                                                var593 = var500 >= 0 && var500 < var538.wid && var49 - 1 >= 0 && var49 - 1 < var538.hei && var538.collisions[var500 + (var49 - 1) * var538.wid] & 512 != 0;
                                                            } else {
                                                                var593 = true;
                                                            }
                                                        } else {
                                                            var593 = false;
                                                        }
                                                    } else {
                                                        var593 = false;
                                                    }
                                                } else {
                                                    var593 = false;
                                                }
                                            } else {
                                                var593 = true;
                                            }
                                        } else {
                                            var593 = true;
                                        }
                                    } else {
                                        if (false) {
                                            if (this._level == null) {
                                                var538 = null;
                                            } else {
                                                var538 = this._level.map;
                                            }
                                            if (var500 >= 0 && var500 < var538.wid && var49 >= 0 && var49 < var538.hei) {
                                                if (var538.collisions[var500 + var49 * var538.wid] & 8 != 0) {
                                                    if (var500 < 0 || var500 >= var538.wid || var49 + 1 < 0 || var49 + 1 >= var538.hei || var538.collisions[var500 + (var49 + 1) * var538.wid] & 1 != 0) {
                                                        var593 = var500 >= 0 && var500 < var538.wid && var49 - 1 >= 0 && var49 - 1 < var538.hei && var538.collisions[var500 + (var49 - 1) * var538.wid] & 512 != 0;
                                                    } else {
                                                        var593 = true;
                                                    }
                                                } else {
                                                    var593 = false;
                                                }
                                            } else {
                                                var593 = false;
                                            }
                                        } else {
                                            var593 = false;
                                        }
                                    }
                                    if (!var593) {
                                        if (this._level == null) {
                                            var595 = null;
                                        } else {
                                            var595 = this._level.map;
                                        }
                                        var597 = cast(null, Int);
                                        wid7 = var595.wid;
                                        var600 = var500 + var49 * var595.wid;
                                        if (var600 >= var595.fastSpots.length) {
                                            var603 = false;
                                        } else {
                                            var606 = var595.fastSpots[var600];
                                            if (var606 != null) {
                                                if (var597 > 31) {
                                                    var610 = var606.high;
                                                } else {
                                                    var610 = var606.low;
                                                }
                                                var603 = var610 & 1 << var597 != 0;
                                            } else {
                                                var603 = false;
                                            }
                                        }
                                    } else {
                                        var603 = true;
                                    }
                                    if (!var603) {
                                        var383 = false;
                                        break;
                                    }
                                    var616 = var382 - var378;
                                    var382 = var616;
                                    if (var616 < 0) {
                                        var49 += var50;
                                        var382 += var375;
                                    }
                                }
                            }
                            var107 = var383;
                        }
                    } else {
                        var620 = var116;
                        var621 = var128;
                        var622 = var137;
                        var623 = var148;
                        if (false) {
                            var61 = this.isPositionEmptyWithoutOneWay;
                        } else {
                            var61 = this.isPositionEmpty;
                        }
                        if (var61(var116, var128) && var61(var137, var148)) {
                            var627 = var148 - var128;
                            var628 = var137 - var116;
                            var630 = (var627 < 0 ? -var627 : var627);
                            var632 = (var628 < 0 ? -var628 : var628);
                            var633 = var630 > var632;
                            if (var630 > var632) {
                                var620 = var128;
                                var621 = var116;
                                var622 = var148;
                                var623 = var137;
                            }
                            if (var622 < var620) {
                                cx6 = var620;
                                var620 = var622;
                                var622 = cx6;
                                var635 = var621;
                                var621 = var623;
                                var623 = var635;
                            }
                            var636 = var622 - var620;
                            var637 = var623 - var621;
                            var641 = Math.floor((var623 - var621 < 0 ? -var637 : var637));
                            var645 = Math.floor(var636 / 2.0);
                            var646 = var621;
                            var647 = (var621 < var623 ? 1 : -1);
                            var648 = true;
                            if (var633) {
                                var651 = var622 + 1;
                                for (var652 in var620...var651) {
                                    if (!var61(var646, var652)) {
                                        var648 = false;
                                        break;
                                    }
                                    yr5 = var645 - var641;
                                    var645 = yr5;
                                    if (yr5 < 0) {
                                        var646 += var647;
                                        var645 += var636;
                                    }
                                }
                            } else {
                                var661 = var622 + 1;
                                for (var662 in var620...var661) {
                                    if (!var61(var662, var646)) {
                                        var648 = false;
                                        break;
                                    }
                                    var665 = var645 - var641;
                                    var645 = var665;
                                    if (var665 < 0) {
                                        var646 += var647;
                                        var645 += var636;
                                    }
                                }
                            }
                            var107 = var648;
                        } else {
                            var107 = false;
                        }
                    }
                }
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
        if ((var685 < 0.0 ? -var685 : var685) > 48.0 || (this.cy + this.yr) * 24.0 - this.hei * 0.5 < e.get_headY() - 36.0 - this.radius || (this.cy + this.yr) * 24.0 + 15.0 < (this.cy + this.yr) * 24.0 - this.hei * 0.5) {
            return false;
        }
        var arg0Cd: tool.Cooldown = this.cd;
        arg0Cd._setF(1916796928, (cast 8) * this.cd.baseFps, false);
        this.releaseItem(false);
        this.grabbed = e;
        var arg0Cd2: tool.Cooldown = this.cd;
        arg0Cd2._unsetK(1170210816);
        var arg0Cd3: tool.Cooldown = this.cd;
        arg0Cd3._setF(-1488977920, 99999.0 * this.cd.baseFps, false);
        var arg0Cd4: tool.Cooldown = this.cd;
        arg0Cd4._setF(-1493172224, 99999.0 * this.cd.baseFps, false);
        return true;
    };
        if (this.attachedToHero && this.victim == null && this.grabbed == null && !this.cd._hasSetF(-1488977920, 0.03 * this.cd.baseFps, false) && !this.cd.fastCheck.exists(1166016512)) {
            for (e2 in (cast pr.Level.inlineL41(this._level.entitiesByClass, 41031) : Array<en.active.Turret>)) {
                if (e2.canBeGrabbedByHomunculus() && !super.isOpponent(e2) && tryGrabStuff(e2)) {
                    break;
                }
            }
            if (this.grabbed == null) {
                for (e3 in (cast pr.Level.inlineL41(this._level.entitiesByClass, 51275) : Array<en.inter.ExplosiveBarrel>)) {
                    var canBeGrabbedByHomunculus2: Bool;
                    canBeGrabbedByHomunculus2 = e3.canBeGrabbedByHomunculus();
                    if (!canBeGrabbedByHomunculus2 || !tryGrabStuff(e3)) {
                        continue;
                    }
                    e3.setActivatedByHero(true);
                    e3.activate();
                    break;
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
                    var var3633: Float;
                    var3633 = this.cx + this.xr - (gameHero6.cx + gameHero6.xr);
                    var var3648: Float;
                    var3648 = this.cy + this.yr - 0.020833333333333332 * this.hei - (gameHero6.cy + gameHero6.yr - 0.020833333333333332 * gameHero6.hei);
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
            if (victim2.life > 0 && !victim2.destroyed && this.victim.canBeGrabbedByHomunculus()) {
                super.cancelVelocities();
                if (this.cd.fastCheck.exists(-1491075072)) {
                    this.victim.setAffectS(15, 0.1);
                }
                if (0.0 < 0.15 && (cast 0) != 0.0) {
                    this.victim.setAffectS(15, 0.15);
                }
                if (!this.cd._hasSetF(1918894080, 0.2 * this.cd.baseFps, false)) {
                    var a: tool.atk.AttackData;
                    a = tool.atk.AttackUtils.createFromHero(this, (cast 60) * 0.2, null);
                    a.addTag(7);
                    tool.atk.AttackUtils.hit(a, this.victim);
                    if (this._level.game.user.br_hasAggressiveMobs() && Std.is(this.victim, en.Mob)) {
                        this.victim.setNemesisTarget(this._level.game.hero);
                    }
                }
            } else {
                this.comeBack();
            }
        }
        if (!this._level.game.hasCinematic()) {
            var bodyScale2: Float = this.bodyScale;
            var var3739: Float = (1.0 - this.bodyScale) * 0.3;
            this.bodyScale = bodyScale2 + var3739;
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
