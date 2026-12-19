// This file has been completely decompiled.
package en.mob;

import level.LevelAudio;
import level.LevelAudio.Event;
import level.LevelMap;
import level.LevelTypes.SpotFlags;
import libs.heaps.HParticle;
import libs.heaps.HParticle.ParticlePool;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.HSpriteBE;
import libs.heaps.slib.HSpriteBatch;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;

class WeakHomunculusHead extends Entity {
    public static var __clid: Int = hxbit.Serializer.registerClass(en.mob.WeakHomunculusHead);
    public static var __eclids: Array<Int> = [4821, 38538];

    public var body: en.mob.BootlegHomunculus;
    public var skillInf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; };
    public var comeBackDir: Int;
    public var attachedToBody: Bool;
    public var frameWalkSpd: Float;
    public var frameClimbSpeed: Float;
    public var moveCos: Float;
    public var accelFactor: Float;
    public var jumpExtra: Int;
    public var wallClimbing: Bool;
    public var onHead: Bool;
    public var rotation: Float;
    public var color: Int;
    public var hasMoveSounds: Bool;
    public var victim: Entity;
    public var backParts: Array<HSprite>;
    public var parts: Array<HSprite>;
    public var eye: HSprite;
    public var pool: ParticlePool;
    public var fxSb: HSpriteBatch;
    public var ligamentSb: HSpriteBatch;
    public var ligaments: Array<tool.HomunculusLigament>;
    public var bodyScale: Float;
    public var moveSoundToggle: Bool;

    public function new(lvl: pr.Level, x: Int, y: Int, body: en.mob.BootlegHomunculus, skillInf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; }, attachedToBody: Bool) {
        this.wallClimbing = false;
        this.jumpExtra = 0;
        this.accelFactor = 0.0;
        this.moveCos = 0.0;
        this.frameClimbSpeed = 0.0;
        this.frameWalkSpd = 0.0;
        super(lvl, x, y);
        this.body = body;
        this.skillInf = skillInf;
        this.attachedToBody = attachedToBody;
        this.onHead = true;
        this.xr = 0.5;
        if (body._infos == null) {
            body._infos = Data.mob.byId.get(body.type);
        }
        this.color = cast(body._infos.flesh1, Int);
        this.hei = 15.84;
        super.set_targetable(false);
        super.set_team(this._level.teamMob);
        this.baseWeight = 0.0;
        this.rotation = 0.0;
        this.hasMoveSounds = true;
        var var52: Int = Std.int((body.brutalityTier + body.survivalTier + body.tacticTier) / 3.0);
        super.setBrutalityTier(var52);
        super.setSurvivalTier(var52);
        super.setTacticTier(var52);
        var cd2: tool.Cooldown = this.cd;
        cd2._setF(801112064, 0.28 * this.cd.baseFps, false);
        var cd3: tool.Cooldown = this.cd;
        cd3._setF(803209216, 99999.0 * this.cd.baseFps, false);
    }

    public override function shouldSave(): Bool {
        return false;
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
        for (i in 0...(this.parts.length)) {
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
            var body2: en.mob.BootlegHomunculus;
            body2 = this.body;
            if (body2._infos == null) {
                body2._infos = Data.mob.byId.get(body2.type);
            }
            var var108: { var active: Bool; @:optional var blueprints: Array<Dynamic>; var canBeElite: Bool; @:optional var colorSwaps: Array<Dynamic>; @:optional var dlc: String; @:optional var flesh1: Null<Int>; @:optional var flesh2: Null<Int>; var genTags: Int; @:optional var glowInnerColor: Null<Int>; @:optional var glowOuterColor: Null<Int>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var life: Dynamic; var maxPerPlatform: Int; var maxPerRoom: Int; @:optional var metaItems: Array<Dynamic>; var minPfHeight: Int; var minPfSize: Int; @:optional var mobTags: Array<Dynamic>; @:optional var name: String; @:optional var newSkill: Array<Dynamic>; @:optional var particles: Array<Dynamic>; var pfCost: Float; @:optional var props: { @:optional var actionCost: Null<Float>; @:optional var armor: Null<Float>; @:optional var bloodGauge: Null<Float>; @:optional var bounceFrequence: Null<Float>; @:optional var bounceMagnitude: Null<Float>; @:optional var bumpResistance: Null<Float>; @:optional var cannotBeBackstabbed: Null<Bool>; @:optional var cannotBeHooked: Null<Bool>; @:optional var cannotBeNecromanced: Null<Bool>; @:optional var cannotBeShield: Null<Bool>; @:optional var cannotChangeDir: Null<Bool>; @:optional var cellLoot: Null<Int>; @:optional var cellRatioCount: Null<Float>; @:optional var chainSegmentCount: Null<Int>; @:optional var climbEndDist: Null<Int>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var combatMusic: String; @:optional var combatMusicIntro: String; @:optional var delay: Null<Float>; @:optional var directHitBumpForce: Null<Float>; @:optional var directHitStunChance: Null<Float>; @:optional var directHitStunDuration: Null<Float>; @:optional var disableEliteSidekicks: Null<Bool>; @:optional var dmgSoftCap: Dynamic; @:optional var doNotScaleLife: Null<Bool>; @:optional var dontSpatialiseSounds: Null<Bool>; @:optional var duration: Null<Float>; @:optional var evolveThreshold: Dynamic; @:optional var fallResistance: Null<Float>; @:optional var far: Null<Float>; @:optional var fixedCD: Null<Float>; @:optional var gemDropSize: Null<Int>; @:optional var hideInStatPanel: Null<Bool>; @:optional var highlightOnKill: Null<Bool>; @:optional var idleAnimSpeed: Null<Float>; @:optional var immortalityDuration: Null<Float>; @:optional var immortalityLifeMul: Null<Float>; @:optional var insensitiveSpike: Null<Bool>; @:optional var isTrashMob: Null<Bool>; @:optional var lockAiPhase: Null<Float>; @:optional var maxSpeed: Null<Float>; @:optional var minSpeed: Null<Float>; @:optional var moveCD: Null<Float>; @:optional var movePauseMul: Null<Float>; @:optional var moveSpeedMul: Null<Float>; @:optional var near: Null<Float>; @:optional var noCollideHero: Null<Bool>; @:optional var noContactAttack: Null<Bool>; @:optional var noHitDistort: Null<Bool>; @:optional var obstruateDoors: Null<Bool>; @:optional var pickUpScale: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Null<Float>; @:optional var reducedGravityFactor: Null<Float>; @:optional var runFactor: Null<Float>; @:optional var sfxMaxDistance: Null<Float>; @:optional var speed: Null<Float>; @:optional var stunDurationAfterFall: Null<Float>; @:optional var walkAnimSpeed: Null<Float>; @:optional var yStepOffset: Null<Float>; }; var score: Int; @:optional var skill: Array<Dynamic>; @:optional var volteDelay: Null<Float>; @:optional var weight: Null<Float>; };
            var108 = body2._infos;
            var flesh22: Int;
            flesh22 = cast(body2._infos.flesh2, Int);
            var e1Color: h3d.Vector;
            e1Color = e1.color;
            var var111: Null<Float>;
            var111 = 1.0;
            if (var111 == null) {
                var111 = 1.0;
            }
            var var116: Int;
            var116 = Std.int(cast(var111, Float) * 255.0) << 24 | flesh22;
            e1Color.x = (var116 >> 16 & 255) / 255.0;
            e1Color.y = (var116 >> 8 & 255) / 255.0;
            e1Color.z = (var116 & 255) / 255.0;
            e1Color.w = (var116 >>> 24) / 255.0;
            this._level.scroller.addChildAt(e1, layer);
            this.backParts[i] = e1;
        }
        for (i in 0...(this.parts.length)) {
            var var145: Null<Int>;
            var145 = i % max;
            var var147: Null<Float>;
            var147 = 0.5;
            var var149: Null<Float>;
            var149 = 0.9;
            if (var149 == null) {
                var149 = 0.0;
            }
            if (var147 == null) {
                var147 = 0.0;
            }
            if (var145 == null) {
                var145 = 0;
            }
            var e11: HSprite;
            e11 = new HSprite(Assets.gameElements, "bodyPart", var145, null);
            if (null != null) {
                null.addChild(e11);
            }
            var e11Pivot: SpritePivot;
            e11Pivot = e11.pivot;
            e11Pivot.centerFactorX = cast(var147, Float);
            e11Pivot.centerFactorY = cast(var149, Float);
            e11Pivot.usingFactor = true;
            e11Pivot.isUndefined = false;
            if (null != null) {
                e11.smooth = null;
            }
            var var181: Int;
            if (i % 3 == 0) {
                var body3: en.mob.BootlegHomunculus;
                body3 = this.body;
                if (body3._infos == null) {
                    body3._infos = Data.mob.byId.get(body3.type);
                }
                var181 = cast(body3._infos.flesh2, Int);
            } else {
                var181 = this.color;
            }
            var e11Color: h3d.Vector;
            e11Color = e11.color;
            var var185: Null<Float>;
            var185 = 1.0;
            if (var185 == null) {
                var185 = 1.0;
            }
            var var194: Int;
            var194 = Std.int(cast(var185, Float) * 255.0) << 24 | var181;
            e11Color.x = (var194 >> 16 & 255) / 255.0;
            e11Color.y = (var194 >> 8 & 255) / 255.0;
            e11Color.z = (var194 & 255) / 255.0;
            e11Color.w = (var194 >>> 24) / 255.0;
            this._level.scroller.addChildAt(e11, layer);
            this.parts[i] = e11;
        }
        var var223: Null<Int> = 0;
        var var225: Null<Float> = 0.5;
        var var227: Null<Float> = 0.5;
        if (var227 == null) {
            var227 = 0.0;
        }
        if (var225 == null) {
            var225 = 0.0;
        }
        if (var223 == null) {
            var223 = 0;
        }
        var hSprite: HSprite = new HSprite(Assets.fx, "fxSmallStar", var223, null);
        if (null != null) {
            null.addChild(hSprite);
        }
        var pivot2: SpritePivot = hSprite.pivot;
        pivot2.centerFactorX = cast(var225, Float);
        pivot2.centerFactorY = cast(var227, Float);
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
        var var251: Null<Float> = 1.0;
        if (var251 == null) {
            var251 = 1.0;
        }
        var var260: Int = Std.int(cast(var251, Float) * 255.0) << 24 | 54783;
        eyeColor.x = (var260 >> 16 & 255) / 255.0;
        eyeColor.y = (var260 >> 8 & 255) / 255.0;
        eyeColor.z = (var260 & 255) / 255.0;
        eyeColor.w = (var260 >>> 24) / 255.0;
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
        if (this.attachedToBody) {
            for (i in 0...n) {
                e = new tool.HomunculusLigament(this.ligamentSb, 8 + i, 0.8 + Math.random() * 0.19999999999999996, 8152895);
                e.offX = (2.0 + Math.random() * 7.0) * (Std.random(2) * 2 - 1);
                e.offY = (2.0 + Math.random() * 4.0) * (Std.random(2) * 2 - 1);
                e.curveDist = 70.0 + 30 * i / (4 - 1) + Math.random() * 15.0;
                this.ligaments.push(e);
            }
        }
        super.initSprite(Assets.gameElements, "empty", 0.5, 1.0, layer, null, null, null);
        super.createConfLight("PlayableHomunculus");
        this.bodyScale = 0.2;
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
            return this.attachedToBody;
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

    public override function setSpriteParent(body: h2d.Object<Dynamic>): Void {
        super.setSpriteParent(body);
        var p: HSprite = null;
        for (p_it in this.backParts) {
            p = p_it;
            body.addChild(p);
        }
        for (p in this.parts) {
            body.addChild(p);
        }
        body.addChild(this.fxSb);
        body.addChild(this.eye);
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
    }

    public override function onDie(): Void {
        super.onDie();
        this._level.fx.headDotsExplosion((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 16208154);
        if (this.body != null) {
            this._level.fx.dirtExplosion(this.body.get_headX(), this.body.get_headY(), 24.0, this.color, 4026967);
        }
    }

    public function dash(dir: Int): Void {
        var var2: Int = (dir >= 0 ? 1 : -1);
        if (this.onDirChange != null && this.dir != var2) {
            this.onDirChange(var2);
        }
        this.dir = var2;
        this.collisionMode = CollisionMode.Normal;
        var cd2: tool.Cooldown = this.cd;
        cd2._setF(1170210816, 0.2 * this.cd.baseFps, false);
    }

    public function comeBack(): Void {
        if (this.life <= 0 || this.destroyed || this.cd.fastCheck.exists(1166016512)) {
            return;
        }
        this.body.throwHead.startCooldown(null);
        this.collisionMode = CollisionMode.None;
        super.cancelVelocities();
        var body2: en.mob.BootlegHomunculus = this.body;
        var var25: Int;
        if (body2 == null) {
            var25 = this.dir;
        } else {
            var25 = ((body2.cx + body2.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
        }
        this.comeBackDir = var25;
        this.victim = null;
        var cd2: tool.Cooldown = this.cd;
        cd2._setF(1166016512, 99999.0 * this.cd.baseFps, false);
        var cd3: tool.Cooldown = this.cd;
        cd3._unsetK(1170210816);
        var body3: en.mob.BootlegHomunculus = this.body;
        var a: Float;
        if (body3 == null) {
            a = 0.0;
        } else {
            a = Math.atan2(body3.get_headY() - 4.0 - ((this.cy + this.yr) * 24.0 - this.hei * 0.5), body3.get_headX() - (this.cx + this.xr) * 24.0);
        }
        super.bump(-Math.cos(a) * 0.5, -Math.sin(a) * 0.5, null);
        var cd4: tool.Cooldown = this.cd;
        cd4._setF(1172307968, 0.3 * this.cd.baseFps, false);
    }

    public function isAttachedToVictim(): Bool {
        if (this.victim != null) {
            var victim2: Entity = this.victim;
            if (victim2.life > 0) {
                return !victim2.destroyed;
            }
            return false;
        }
        return false;
    }

    public override function onLand(floors: Float): Void {
        super.onLand(floors);
        if (this.cd.fastCheck.exists(801112064)) {
            var cd2: tool.Cooldown = this.cd;
            cd2._unsetK(801112064);
        }
        if (this.hasMoveSounds) {
            var audioTmp1 = this._level.lAudio;
            var loaderTmp1 = hxd.Res.get_loader();
            audioTmp1.playEvent((cast loaderTmp1.loadCache("sfx/enm/intro_slime_move1.wav", hxd.res.Sound) : hxd.res.Sound), 0.25, null, null);
            var audioTmp2 = this._level.lAudio;
            var loaderTmp2 = hxd.Res.get_loader();
            audioTmp2.playEvent((cast loaderTmp2.loadCache("sfx/enm/intro_slime_land.wav", hxd.res.Sound) : hxd.res.Sound), 0.33, null, null);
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

    public override function postUpdate(): Void {
        var var5: Float;
        var var11: Float;
        var var12: Float;
        if (this.isAttachedToVictim()) {
            var headX: Float = this.victim.get_headX();
            var victim2: Entity = this.victim;
            var5 = (headX + (victim2.cx + victim2.xr) * 24.0) * 0.5;
            var headY: Float = this.victim.get_headY();
            var victim3: Entity = this.victim;
            var11 = (victim3.cy + victim3.yr) * 24.0;
            var12 = victim3.hei * 0.5;
            var11 -= var12;
            this.setPosPixel(var5, (headY + var11) * 0.5);
        }
        super.postUpdate();
        if (this.wallClimbing) {
            var spr2: HSprite = this.spr;
            spr2.posChanged = true;
            spr2.x += 5 * this.dir;
        }
        var eye2: HSprite = this.eye;
        var x2: Float = eye2.x;
        var5 = this.spr.x + this.dir * (this.dx + this.bdx != 0.0 ? 6 : 3) + Math.cos(pr.Game.ME.ftime * 0.052) * 2.0;
        var5 -= this.eye.x;
        var5 *= 0.6;
        eye2.posChanged = true;
        eye2.x = x2 + var5;
        var eye3: HSprite = this.eye;
        var y2: Float = eye3.y;
        var5 = this.spr.y - 9.0 * this.bodyScale + Math.sin(pr.Game.ME.ftime * 0.07);
        var5 -= this.eye.y;
        var5 *= 0.8;
        eye3.posChanged = true;
        eye3.y = y2 + var5;
        var eye4: HSprite = this.eye;
        var eyeX: Int = Std.int(this.eye.x);
        eye4.posChanged = true;
        eye4.x = eyeX;
        var eye5: HSprite = this.eye;
        var eyeY: Int = Std.int(this.eye.y);
        eye5.posChanged = true;
        eye5.y = eyeY;
        this.eye.set_visible(this.visible);
        var fxSb2: HSpriteBatch = this.fxSb;
        fxSb2.posChanged = true;
        fxSb2.x = this.eye.x;
        fxSb2.posChanged = true;
        fxSb2.y = this.eye.y;
        this.fxSb.set_visible(this.visible);
        if (this.wallClimbing) {
            var eye6: HSprite = this.eye;
            eye6.posChanged = true;
            eye6.x += 5 * -this.dir;
        }
        var var44: Float;
        var var49: Float;
        if (!this.onHead) {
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
                        var var180: LevelMap;
                        if (this._level == null) {
                            var180 = null;
                        } else {
                            var180 = this._level.map;
                        }
                        var cx2: Int;
                        cx2 = this.cx;
                        var var184: Int;
                        var184 = this.cy + 1;
                        var var208: LevelMap;
                        var var210: Int;
                        var var211: Int;
                        if (cx2 < 0 || cx2 >= var180.wid || var184 < 0 || var184 >= var180.hei || var180.collisions[cx2 + var184 * var180.wid] & 1 != 0) {
                            var yr2: Float;
                            yr2 = this.yr;
                            var var24: LevelMap;
                            if (this._level == null) {
                                var24 = null;
                            } else {
                                var24 = this._level.map;
                            }
                            var5 = var24.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                            if (yr2 >= var5 && this.dy == 0.0) {
                                var30 = true;
                            } else {
                                if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                                    if (this._level == null) {
                                        var208 = null;
                                    } else {
                                        var208 = this._level.map;
                                    }
                                    var210 = this.cx;
                                    var211 = this.cy;
                                    var30 = var210 >= 0 && var210 < var208.wid && var211 >= 0 && var211 < var208.hei && var208.collisions[var210 + var211 * var208.wid] & 512 != 0;
                                } else {
                                    var30 = false;
                                }
                            }
                        } else {
                            if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                                if (this._level == null) {
                                    var208 = null;
                                } else {
                                    var208 = this._level.map;
                                }
                                var210 = this.cx;
                                var211 = this.cy;
                                var30 = var210 >= 0 && var210 < var208.wid && var211 >= 0 && var211 < var208.hei && var208.collisions[var210 + var211 * var208.wid] & 512 != 0;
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
            var var10: Float;
            var var244: Bool;
            if (var30 && this.dx + this.bdx != 0.0) {
                var cd2: tool.Cooldown;
                cd2 = this.cd;
                var var229: Float;
                var229 = 0.05 * this.cd.baseFps;
                var var37: Bool;
                if (cd2.fastCheck.exists(1904214016)) {
                    var37 = true;
                } else {
                    var10 = Math.ffloor(var229 * 1000.0);
                    var11 = 1000.0;
                    var10 /= 1000.0;
                    var get2: tool.Cooldown.CdInst;
                    get2 = cd2.fastCheck.get(1904214016);
                    if (get2 == null || !(var10 < get2.frames) || !false) {
                        if (var10 <= 0.0 && get2 != null) {
                            if (get2 != null) {
                                cd2.cdList.remove(get2);
                                get2.frames = 0.0;
                                cd2.fastCheck.remove(get2.k);
                            }
                        } else {
                            if (get2 != null) {
                                get2.frames = var10;
                            } else {
                                var cdInst: tool.Cooldown.CdInst;
                                cdInst = new tool.Cooldown.CdInst(1904214016, var10);
                                cd2.fastCheck.set(1904214016, cdInst);
                                cd2.cdList.push(cdInst);
                            }
                        }
                    }
                    var37 = false;
                }
                var244 = !var37;
            } else {
                var244 = false;
            }
            var var9: Float;
            var var45: Float;
            var var47: Float;
            var var48: Float;
            var var50: Float;
            var var51: Float;
            var var53: Float;
            var var54: Float;
            if (var244) {
                var fx2: Fx;
                fx2 = this._level.fx;
                var color2: Int;
                color2 = this.color;
                var var259: Float;
                var259 = (color2 >> 16 & 255) / 255.0;
                var9 = (color2 >> 8 & 255) / 255.0;
                var10 = (color2 & 255) / 255.0;
                if (var9 >= var259 && var10 >= var259) {
                    var11 = var259;
                } else {
                    if (var10 >= var9) {
                        var11 = var9;
                    } else {
                        var11 = var10;
                    }
                }
                if (var259 >= var9 && var259 >= var10) {
                    var12 = var259;
                } else {
                    if (var9 >= var10) {
                        var12 = var9;
                    } else {
                        var12 = var10;
                    }
                }
                var var260: Float;
                var260 = var12 - var11;
                var44 = 0.0;
                var45 = 0.0;
                if (var260 != 0.0) {
                    var45 = var260 / var12;
                    var47 = ((var12 - var259) / 6.0 + var260 / 2.0) / var260;
                    var48 = ((var12 - var9) / 6.0 + var260 / 2.0) / var260;
                    var49 = ((var12 - var10) / 6.0 + var260 / 2.0) / var260;
                    if (var259 == var12) {
                        var44 = var49 - var48;
                    } else {
                        if (var9 == var12) {
                            var44 = 0.3333333333333333 + var47 - var49;
                        } else {
                            if (var10 == var12) {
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
                var var264: Int;
                var var265: Int;
                var var266: Int;
                if (var45 == 0.0) {
                    var var52: Int;
                    var52 = Math.round(0.4 * 255.0);
                    var264 = var52;
                    var265 = var52;
                    var266 = var52;
                } else {
                    var50 = var44 * 6.0;
                    var var267: Int;
                    var267 = Math.floor(var44 * 6.0);
                    var51 = 0.4 * (1.0 - var45);
                    var53 = 0.4 * (1.0 - var45 * (var50 - var267));
                    var54 = 0.4 * (1.0 - var45 * (1.0 - (var50 - var267)));
                    if (var267 != 0 && var267 != 6) {
                        switch (var267) {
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
                    var266 = Math.round(var47 * 255.0);
                    var265 = Math.round(var48 * 255.0);
                    var264 = Math.round(var49 * 255.0);
                }
                fx2.homunculusWalk(this, var266 << 16 | var265 << 8 | var264);
            }
            var var354: Bool;
            if (this.hasMoveSounds) {
                if (this._level != null) {
                    var var295: LevelMap;
                    if (this._level == null) {
                        var295 = null;
                    } else {
                        var295 = this._level.map;
                    }
                    if (var295 != null) {
                        var var298: LevelMap;
                        if (this._level == null) {
                            var298 = null;
                        } else {
                            var298 = this._level.map;
                        }
                        var cx3: Int;
                        cx3 = this.cx;
                        var var303: Int;
                        var303 = this.cy + 1;
                        var var334: LevelMap;
                        var var336: Int;
                        var var337: Int;
                        if (cx3 < 0 || cx3 >= var298.wid || var303 < 0 || var303 >= var298.hei || var298.collisions[cx3 + var303 * var298.wid] & 1 != 0) {
                            var yr3: Float;
                            yr3 = this.yr;
                            var var323: LevelMap;
                            if (this._level == null) {
                                var323 = null;
                            } else {
                                var323 = this._level.map;
                            }
                            var9 = var323.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                            if (yr3 >= var9 && this.dy == 0.0) {
                                var354 = true;
                            } else {
                                if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                                    if (this._level == null) {
                                        var334 = null;
                                    } else {
                                        var334 = this._level.map;
                                    }
                                    var336 = this.cx;
                                    var337 = this.cy;
                                    var354 = var336 >= 0 && var336 < var334.wid && var337 >= 0 && var337 < var334.hei && var334.collisions[var336 + var337 * var334.wid] & 512 != 0;
                                } else {
                                    var354 = false;
                                }
                            }
                        } else {
                            if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                                if (this._level == null) {
                                    var334 = null;
                                } else {
                                    var334 = this._level.map;
                                }
                                var336 = this.cx;
                                var337 = this.cy;
                                var354 = var336 >= 0 && var336 < var334.wid && var337 >= 0 && var337 < var334.hei && var334.collisions[var336 + var337 * var334.wid] & 512 != 0;
                            } else {
                                var354 = false;
                            }
                        }
                    } else {
                        var354 = false;
                    }
                } else {
                    var354 = false;
                }
            } else {
                var354 = false;
            }
            var var62: Bool;
            if (var354) {
                var var356: Float;
                var356 = this.dx + this.bdx;
                var62 = (var356 < 0.0 ? -var356 : var356) >= 0.05;
            } else {
                var62 = false;
            }
            var var384: Bool;
            if (var62) {
                var cd3: tool.Cooldown;
                cd3 = this.cd;
                var var360: Float;
                var360 = 0.5 * this.cd.baseFps;
                var var63: Bool;
                if (cd3.fastCheck.exists(1906311168)) {
                    var63 = true;
                } else {
                    var12 = Math.ffloor(var360 * 1000.0);
                    var12 /= 1000.0;
                    var get3: tool.Cooldown.CdInst;
                    get3 = cd3.fastCheck.get(1906311168);
                    if (get3 == null || !(var12 < get3.frames) || !false) {
                        if (var12 <= 0.0 && get3 != null) {
                            if (get3 != null) {
                                cd3.cdList.remove(get3);
                                get3.frames = 0.0;
                                cd3.fastCheck.remove(get3.k);
                            }
                        } else {
                            if (get3 != null) {
                                get3.frames = var12;
                            } else {
                                var cdInst2: tool.Cooldown.CdInst;
                                cdInst2 = new tool.Cooldown.CdInst(1906311168, var12);
                                cd3.fastCheck.set(1906311168, cdInst2);
                                cd3.cdList.push(cdInst2);
                            }
                        }
                    }
                    var63 = false;
                }
                var384 = !var63;
            } else {
                var384 = false;
            }
            var lAudio2: LevelAudio;
            if (var384) {
                var fx3: Fx;
                fx3 = this._level.fx;
                var color3: Int;
                color3 = this.color;
                var var400: Float;
                var400 = (color3 >> 16 & 255) / 255.0;
                var11 = (color3 >> 8 & 255) / 255.0;
                var12 = (color3 & 255) / 255.0;
                var var402: Float;
                if (var11 >= var400 && var12 >= var400) {
                    var402 = var400;
                } else {
                    if (var12 >= var11) {
                        var402 = var11;
                    } else {
                        var402 = var12;
                    }
                }
                if (var400 >= var11 && var400 >= var12) {
                    var44 = var400;
                } else {
                    if (var11 >= var12) {
                        var44 = var11;
                    } else {
                        var44 = var12;
                    }
                }
                var45 = var44 - var402;
                var var46: Float;
                var46 = 0.0;
                var47 = 0.0;
                if (var45 != 0.0) {
                    var47 = var45 / var44;
                    var49 = ((var44 - var400) / 6.0 + var45 / 2.0) / var45;
                    var50 = ((var44 - var11) / 6.0 + var45 / 2.0) / var45;
                    var51 = ((var44 - var12) / 6.0 + var45 / 2.0) / var45;
                    if (var400 == var44) {
                        var46 = var51 - var50;
                    } else {
                        if (var11 == var44) {
                            var46 = 0.3333333333333333 + var49 - var51;
                        } else {
                            if (var12 == var44) {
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
                var48 = 0.4;
                var49 = 0.0;
                var50 = 0.0;
                var51 = 0.0;
                var var407: Int;
                var var408: Int;
                var var409: Int;
                if (var47 == 0.0) {
                    var var406: Int;
                    var406 = Math.round(0.4 * 255.0);
                    var407 = var406;
                    var408 = var406;
                    var409 = var406;
                } else {
                    var53 = var46 * 6.0;
                    var var410: Int;
                    var410 = Math.floor(var46 * 6.0);
                    var54 = 0.4 * (1.0 - var47);
                    var var418: Float;
                    var418 = 0.4 * (1.0 - var47 * (var53 - var410));
                    var var424: Float;
                    var424 = 0.4 * (1.0 - var47 * (1.0 - (var53 - var410)));
                    if (var410 != 0 && var410 != 6) {
                        switch (var410) {
                            case 1:
                                var49 = var418;
                                var50 = 0.4;
                                var51 = var54;
                            case 2:
                                var49 = var54;
                                var50 = 0.4;
                                var51 = var424;
                            case 3:
                                var49 = var54;
                                var50 = var418;
                                var51 = 0.4;
                            case 4:
                                var49 = var424;
                                var50 = var54;
                                var51 = 0.4;
                            default:
                                var49 = 0.4;
                                var50 = var54;
                                var51 = var418;
                        }
                    } else {
                        var49 = 0.4;
                        var50 = var424;
                        var51 = var54;
                    }
                    var409 = Math.round(var49 * 255.0);
                    var408 = Math.round(var50 * 255.0);
                    var407 = Math.round(var51 * 255.0);
                }
                fx3.homunculusWalk(this, var409 << 16 | var408 << 8 | var407);
                lAudio2 = this._level.lAudio;
                var var73: hxd.res.Sound;
                if (this.moveSoundToggle) {
                    var73 = (cast hxd.Res.get_loader().loadCache("sfx/enm/intro_slime_move1.wav", hxd.res.Sound) : hxd.res.Sound);
                } else {
                    var73 = (cast hxd.Res.get_loader().loadCache("sfx/enm/intro_slime_move2.wav", hxd.res.Sound) : hxd.res.Sound);
                }
                lAudio2.playEvent(var73, 0.5, null, null);
                var moveSoundToggle2: Bool;
                moveSoundToggle2 = this.moveSoundToggle;
                this.moveSoundToggle = !moveSoundToggle2;
            }
            if (this.visible && !this.cd._hasSetS(377487360, 0.03, false)) {
                this._level.fx.tailLine(this, 16208154, 0.5, 1.0, 0.6);
                var var494: Float;
                var494 = this.dx + this.bdx;
                var11 = (var494 < 0.0 ? -var494 : var494);
                var var497: Bool;
                if (!(var11 >= 0.07)) {
                    var11 = this.dy + this.bdy;
                    var497 = (var11 < 0.0 ? -var11 : var11) >= 0.07;
                } else {
                    var497 = true;
                }
                if (var497) {
                    var fx4: Fx;
                    fx4 = this._level.fx;
                    var color4: Int;
                    color4 = this.color;
                    var var505: Null<Float>;
                    if (this.wallClimbing) {
                        var505 = (this.dir * 5 : Float);
                    } else {
                        var505 = cast 0;
                    }
                    fx4.tailHomunculus(this, color4, var505, cast 0);
                }
            }
            var var574: Bool;
            if (this.visible && this.hasMoveSounds) {
                if (this._level != null) {
                    var var513: LevelMap;
                    if (this._level == null) {
                        var513 = null;
                    } else {
                        var513 = this._level.map;
                    }
                    if (var513 != null) {
                        var var516: LevelMap;
                        if (this._level == null) {
                            var516 = null;
                        } else {
                            var516 = this._level.map;
                        }
                        var cx4: Int;
                        cx4 = this.cx;
                        var var521: Int;
                        var521 = this.cy + 1;
                        var var554: LevelMap;
                        var var556: Int;
                        var var557: Int;
                        if (cx4 < 0 || cx4 >= var516.wid || var521 < 0 || var521 >= var516.hei || var516.collisions[cx4 + var521 * var516.wid] & 1 != 0) {
                            var yr4: Float;
                            yr4 = this.yr;
                            var var541: LevelMap;
                            if (this._level == null) {
                                var541 = null;
                            } else {
                                var541 = this._level.map;
                            }
                            var11 = var541.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                            if (yr4 >= var11 && this.dy == 0.0) {
                                var574 = true;
                            } else {
                                if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                                    if (this._level == null) {
                                        var554 = null;
                                    } else {
                                        var554 = this._level.map;
                                    }
                                    var556 = this.cx;
                                    var557 = this.cy;
                                    var574 = var556 >= 0 && var556 < var554.wid && var557 >= 0 && var557 < var554.hei && var554.collisions[var556 + var557 * var554.wid] & 512 != 0;
                                } else {
                                    var574 = false;
                                }
                            }
                        } else {
                            if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                                if (this._level == null) {
                                    var554 = null;
                                } else {
                                    var554 = this._level.map;
                                }
                                var556 = this.cx;
                                var557 = this.cy;
                                var574 = var556 >= 0 && var556 < var554.wid && var557 >= 0 && var557 < var554.hei && var554.collisions[var556 + var557 * var554.wid] & 512 != 0;
                            } else {
                                var574 = false;
                            }
                        }
                    } else {
                        var574 = false;
                    }
                } else {
                    var574 = false;
                }
            } else {
                var574 = false;
            }
            var var78: Bool;
            if (var574) {
                var var577: Float;
                var577 = this.dx + this.bdx;
                var78 = (var577 < 0.0 ? -var577 : var577) >= 0.05;
            } else {
                var78 = false;
            }
            if (var78 && !this.cd.fastCheck.exists(1908408320)) {
                this.cd._setS(1908408320, 99999.0, false);
                var audioTmp3 = this._level.lAudio;
                var loaderTmp3 = hxd.Res.get_loader();
                var e11: Event;
                e11 = audioTmp3.playEvent((cast loaderTmp3.loadCache("sfx/enm/intro_slime_move_loop.wav", hxd.res.Sound) : hxd.res.Sound), 0.7, null, null);
                e11.holdWhile(function(): Bool {
        var headY: Bool;
        var var9: LevelMap;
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
            headY = (var21 < 0.0 ? -var21 : var21) >= 0.05;
        } else {
            headY = false;
        }
        if (headY) {
            if (this._level != null) {
                if (this._level == null) {
                    var9 = null;
                } else {
                    var9 = this._level.map;
                }
                if (var9 != null) {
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
                var var620: Float;
                var620 = this.dx + this.bdx;
                var83 = (var620 < 0.0 ? -var620 : var620) < 0.05;
            } else {
                var83 = false;
            }
            if (var83) {
                var cd6: tool.Cooldown;
                cd6 = this.cd;
                cd6._unsetK(1908408320);
            }
            if (this.wallClimbing) {
                var rotation2: Float;
                rotation2 = this.rotation;
                var var636: Float;
                var636 = this.dy + this.bdy;
                var var84: Bool;
                if (this._level != null) {
                    var var639: LevelMap;
                    if (this._level == null) {
                        var639 = null;
                    } else {
                        var639 = this._level.map;
                    }
                    if (var639 != null) {
                        var var642: LevelMap;
                        if (this._level == null) {
                            var642 = null;
                        } else {
                            var642 = this._level.map;
                        }
                        var cx5: Int;
                        cx5 = this.cx;
                        var var647: Int;
                        var647 = this.cy + 1;
                        var var674: LevelMap;
                        var var676: Int;
                        var var677: Int;
                        if (cx5 < 0 || cx5 >= var642.wid || var647 < 0 || var647 >= var642.hei || var642.collisions[cx5 + var647 * var642.wid] & 1 != 0) {
                            var44 = this.yr;
                            var var666: LevelMap;
                            if (this._level == null) {
                                var666 = null;
                            } else {
                                var666 = this._level.map;
                            }
                            var45 = var666.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                            if (var44 >= var45 && this.dy == 0.0) {
                                var84 = true;
                            } else {
                                if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                                    if (this._level == null) {
                                        var674 = null;
                                    } else {
                                        var674 = this._level.map;
                                    }
                                    var676 = this.cx;
                                    var677 = this.cy;
                                    var84 = var676 >= 0 && var676 < var674.wid && var677 >= 0 && var677 < var674.hei && var674.collisions[var676 + var677 * var674.wid] & 512 != 0;
                                } else {
                                    var84 = false;
                                }
                            }
                        } else {
                            if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                                if (this._level == null) {
                                    var674 = null;
                                } else {
                                    var674 = this._level.map;
                                }
                                var676 = this.cx;
                                var677 = this.cy;
                                var84 = var676 >= 0 && var676 < var674.wid && var677 >= 0 && var677 < var674.hei && var674.collisions[var676 + var677 * var674.wid] & 512 != 0;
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
                    var48 = 0.9 + 0.1 * Math.cos(this.moveCos * 0.4);
                } else {
                    var48 = 1.0;
                }
                this.rotation = rotation2 + var636 * var48 * super.get_tmod();
            } else {
                var rotation3: Float;
                rotation3 = this.rotation;
                var var696: Float;
                var696 = this.dx + this.bdx;
                var var754: Bool;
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
                        var cx6: Int;
                        cx6 = this.cx;
                        var var707: Int;
                        var707 = this.cy + 1;
                        var var734: LevelMap;
                        var var736: Int;
                        var var737: Int;
                        if (cx6 < 0 || cx6 >= var702.wid || var707 < 0 || var707 >= var702.hei || var702.collisions[cx6 + var707 * var702.wid] & 1 != 0) {
                            var44 = this.yr;
                            var var726: LevelMap;
                            if (this._level == null) {
                                var726 = null;
                            } else {
                                var726 = this._level.map;
                            }
                            var47 = var726.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                            if (var44 >= var47 && this.dy == 0.0) {
                                var754 = true;
                            } else {
                                if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                                    if (this._level == null) {
                                        var734 = null;
                                    } else {
                                        var734 = this._level.map;
                                    }
                                    var736 = this.cx;
                                    var737 = this.cy;
                                    var754 = var736 >= 0 && var736 < var734.wid && var737 >= 0 && var737 < var734.hei && var734.collisions[var736 + var737 * var734.wid] & 512 != 0;
                                } else {
                                    var754 = false;
                                }
                            }
                        } else {
                            if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                                if (this._level == null) {
                                    var734 = null;
                                } else {
                                    var734 = this._level.map;
                                }
                                var736 = this.cx;
                                var737 = this.cy;
                                var754 = var736 >= 0 && var736 < var734.wid && var737 >= 0 && var737 < var734.hei && var734.collisions[var736 + var737 * var734.wid] & 512 != 0;
                            } else {
                                var754 = false;
                            }
                        }
                    } else {
                        var754 = false;
                    }
                } else {
                    var754 = false;
                }
                var44 = var696 * (var754 ? 1.0 : 0.5);
                var49 = (this.dy + this.bdy) * 0.4;
                var44 += var49;
                var var812: Bool;
                if (this._level != null) {
                    var var757: LevelMap;
                    if (this._level == null) {
                        var757 = null;
                    } else {
                        var757 = this._level.map;
                    }
                    if (var757 != null) {
                        var var760: LevelMap;
                        if (this._level == null) {
                            var760 = null;
                        } else {
                            var760 = this._level.map;
                        }
                        var cx7: Int;
                        cx7 = this.cx;
                        var var765: Int;
                        var765 = this.cy + 1;
                        var var792: LevelMap;
                        var var794: Int;
                        var var795: Int;
                        if (cx7 < 0 || cx7 >= var760.wid || var765 < 0 || var765 >= var760.hei || var760.collisions[cx7 + var765 * var760.wid] & 1 != 0) {
                            var49 = this.yr;
                            var var784: LevelMap;
                            if (this._level == null) {
                                var784 = null;
                            } else {
                                var784 = this._level.map;
                            }
                            var50 = var784.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                            if (var49 >= var50 && this.dy == 0.0) {
                                var812 = true;
                            } else {
                                if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                                    if (this._level == null) {
                                        var792 = null;
                                    } else {
                                        var792 = this._level.map;
                                    }
                                    var794 = this.cx;
                                    var795 = this.cy;
                                    var812 = var794 >= 0 && var794 < var792.wid && var795 >= 0 && var795 < var792.hei && var792.collisions[var794 + var795 * var792.wid] & 512 != 0;
                                } else {
                                    var812 = false;
                                }
                            }
                        } else {
                            if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                                if (this._level == null) {
                                    var792 = null;
                                } else {
                                    var792 = this._level.map;
                                }
                                var794 = this.cx;
                                var795 = this.cy;
                                var812 = var794 >= 0 && var794 < var792.wid && var795 >= 0 && var795 < var792.hei && var792.collisions[var794 + var795 * var792.wid] & 512 != 0;
                            } else {
                                var812 = false;
                            }
                        }
                    } else {
                        var812 = false;
                    }
                } else {
                    var812 = false;
                }
                var var86: Bool;
                if (this._level != null) {
                    var var818: LevelMap;
                    if (this._level == null) {
                        var818 = null;
                    } else {
                        var818 = this._level.map;
                    }
                    if (var818 != null) {
                        var var821: LevelMap;
                        if (this._level == null) {
                            var821 = null;
                        } else {
                            var821 = this._level.map;
                        }
                        var cx8: Int;
                        cx8 = this.cx;
                        var var826: Int;
                        var826 = this.cy + 1;
                        var var855: LevelMap;
                        var var857: Int;
                        var var858: Int;
                        if (cx8 < 0 || cx8 >= var821.wid || var826 < 0 || var826 >= var821.hei || var821.collisions[cx8 + var826 * var821.wid] & 1 != 0) {
                            var49 = this.yr;
                            var var845: LevelMap;
                            if (this._level == null) {
                                var845 = null;
                            } else {
                                var845 = this._level.map;
                            }
                            var53 = var845.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                            if (var49 >= var53 && this.dy == 0.0) {
                                var86 = true;
                            } else {
                                if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                                    if (this._level == null) {
                                        var855 = null;
                                    } else {
                                        var855 = this._level.map;
                                    }
                                    var857 = this.cx;
                                    var858 = this.cy;
                                    var86 = var857 >= 0 && var857 < var855.wid && var858 >= 0 && var858 < var855.hei && var855.collisions[var857 + var858 * var855.wid] & 512 != 0;
                                } else {
                                    var86 = false;
                                }
                            }
                        } else {
                            if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                                if (this._level == null) {
                                    var855 = null;
                                } else {
                                    var855 = this._level.map;
                                }
                                var857 = this.cx;
                                var858 = this.cy;
                                var86 = var857 >= 0 && var857 < var855.wid && var858 >= 0 && var858 < var855.hei && var855.collisions[var857 + var858 * var855.wid] & 512 != 0;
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
                if (var86) {
                    var49 = 0.9 + 0.1 * Math.cos(this.moveCos * 0.4);
                } else {
                    var49 = 1.0;
                }
                this.rotation = rotation3 + var44 * (var812 ? 1.0 : 0.5) * var49 * super.get_tmod();
            }
        }
        var pcx: Int = 0;
        var pcy: Int = 0;
        for (i in 0...(this.parts.length)) {
            var44 = i;
            var var892: Float;
            var892 = 6.28 * var44;
            var parts2: Array<HSprite>;
            parts2 = cast this.parts;
            var44 = this.parts.length;
            var a: Float;
            a = this.rotation + var892 / var44;
            var collisionMode2: CollisionMode;
            collisionMode2 = this.collisionMode;
            var var88: CollisionMode;
            var88 = CollisionMode.None;
            var var959: Bool;
            if (collisionMode2 != var88) {
                var var957: Bool;
                if (this._level != null) {
                    var var898: LevelMap;
                    if (this._level == null) {
                        var898 = null;
                    } else {
                        var898 = this._level.map;
                    }
                    if (var898 != null) {
                        var var901: LevelMap;
                        if (this._level == null) {
                            var901 = null;
                        } else {
                            var901 = this._level.map;
                        }
                        var cx9: Int;
                        cx9 = this.cx;
                        var cy2: Int;
                        cy2 = this.cy;
                        var var906: Int;
                        var906 = this.cy + 1;
                        var var923: Bool;
                        if (cx9 >= 0 && cx9 < var901.wid && var906 >= 0 && var906 < var901.hei) {
                            var wid2: Int;
                            wid2 = var901.wid;
                            var923 = var901.collisions[cx9 + var906 * var901.wid] & 1 != 0;
                        } else {
                            var923 = true;
                        }
                        var var939: LevelMap;
                        var var941: Int;
                        var var942: Int;
                        if (var923) {
                            var yr5: Float;
                            yr5 = this.yr;
                            var var926: LevelMap;
                            if (this._level == null) {
                                var926 = null;
                            } else {
                                var926 = this._level.map;
                            }
                            var44 = this.xr;
                            var49 = this.yr;
                            var44 = var926.getGroundYr(this.cx, this.cy, var44, var49);
                            if (yr5 >= var44 && this.dy == 0.0) {
                                var957 = true;
                            } else {
                                if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                                    if (this._level == null) {
                                        var939 = null;
                                    } else {
                                        var939 = this._level.map;
                                    }
                                    var941 = this.cx;
                                    var942 = this.cy;
                                    var957 = var941 >= 0 && var941 < var939.wid && var942 >= 0 && var942 < var939.hei && var939.collisions[var941 + var942 * var939.wid] & 512 != 0;
                                } else {
                                    var957 = false;
                                }
                            }
                        } else {
                            if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                                if (this._level == null) {
                                    var939 = null;
                                } else {
                                    var939 = this._level.map;
                                }
                                var941 = this.cx;
                                var942 = this.cy;
                                var957 = var941 >= 0 && var941 < var939.wid && var942 >= 0 && var942 < var939.hei && var939.collisions[var941 + var942 * var939.wid] & 512 != 0;
                            } else {
                                var957 = false;
                            }
                        }
                    } else {
                        var957 = false;
                    }
                } else {
                    var957 = false;
                }
                var959 = !var957;
            } else {
                var959 = false;
            }
            var fallStretch: Bool;
            fallStretch = var959 && this.bodyScale >= 0.9;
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
            var var970: Float;
            var970 = Math.cos(a);
            var var973: Float;
            var973 = var970 * (!fallStretch ? 5 : 3);
            var bodyScale2: Float;
            bodyScale2 = this.bodyScale;
            var tx: Float;
            tx = sprX + var973 * this.bodyScale;
            var spr5: HSprite;
            spr5 = this.spr;
            var sprY: Float;
            sprY = this.spr.y;
            var var978: Float;
            var978 = Math.sin(a);
            var var981: Float;
            var981 = var978 * (!fallStretch ? 8 : 12);
            var bodyScale3: Float;
            bodyScale3 = this.bodyScale;
            var ty: Float;
            ty = sprY + var981 * this.bodyScale;
            pcx = Std.int(tx / 24.0);
            pcy = Std.int(ty / 24.0);
            var var991: LevelMap;
            if (this._level == null) {
                var991 = null;
            } else {
                var991 = this._level.map;
            }
            var var1009: Bool;
            if (pcx >= 0 && pcx < var991.wid && pcy >= 0 && pcy < var991.hei) {
                var wid3: Int;
                wid3 = var991.wid;
                var1009 = var991.collisions[pcx + pcy * var991.wid] & 1 != 0;
            } else {
                var1009 = true;
            }
            var var1030: Bool;
            if (var1009) {
                var var1011: LevelMap;
                if (this._level == null) {
                    var1011 = null;
                } else {
                    var1011 = this._level.map;
                }
                var var1029: Bool;
                if (pcx >= 0 && pcx < var1011.wid && pcy >= 0 && pcy < var1011.hei) {
                    var wid4: Int;
                    wid4 = var1011.wid;
                    var1029 = var1011.collisions[pcx + pcy * var1011.wid] & 64 != 0;
                } else {
                    var1029 = false;
                }
                var1030 = !var1029;
            } else {
                var1030 = false;
            }
            var var1089: Bool;
            if (var1030) {
                var var1032: LevelMap;
                if (this._level == null) {
                    var1032 = null;
                } else {
                    var1032 = this._level.map;
                }
                var var1087: Bool;
                if (pcx >= 0 && pcx < var1032.wid && pcy >= 0 && pcy < var1032.hei) {
                    var wid5: Int;
                    wid5 = var1032.wid;
                    if (var1032.collisions[pcx + pcy * var1032.wid] & 8 != 0) {
                        var var1051: Int;
                        var1051 = pcy + 1;
                        var var1068: Bool;
                        if (pcx >= 0 && pcx < var1032.wid && pcy + 1 >= 0 && pcy + 1 < var1032.hei) {
                            var wid6: Int;
                            wid6 = var1032.wid;
                            var1068 = var1032.collisions[pcx + var1051 * var1032.wid] & 1 != 0;
                        } else {
                            var1068 = true;
                        }
                        if (var1068) {
                            if (pcx >= 0 && pcx < var1032.wid && pcy - 1 >= 0 && pcy - 1 < var1032.hei) {
                                var wid7: Int;
                                wid7 = var1032.wid;
                                var1087 = var1032.collisions[pcx + (pcy - 1) * var1032.wid] & 512 != 0;
                            } else {
                                var1087 = false;
                            }
                        } else {
                            var1087 = true;
                        }
                    } else {
                        var1087 = false;
                    }
                } else {
                    var1087 = false;
                }
                var1089 = !var1087;
            } else {
                var1089 = false;
            }
            if (var1089) {
                var var1092: Float;
                var1092 = ty / 24.0;
                ty = Std.int(var1092) * 24;
            }
            e1.posChanged = true;
            var e1X: Float;
            e1X = e1.x;
            var e1X2: Float;
            e1X2 = e1.x;
            var var1100: Float;
            var1100 = tx - e1.x;
            e1.x = e1X + var1100 * 0.75;
            e1.posChanged = true;
            var e1Y: Float;
            e1Y = e1.y;
            var e1Y2: Float;
            e1Y2 = e1.y;
            var var1107: Float;
            var1107 = ty - e1.y;
            e1.y = e1Y + var1107 * 0.75;
            var bodyScale4: Float;
            bodyScale4 = this.bodyScale;
            var var1115: pr.Game;
            var1115 = pr.Game.ME;
            var ftime2: Float;
            ftime2 = var1115.ftime;
            var var1123: Float;
            var1123 = Math.cos(var1115.ftime * 0.031 + i * 0.9);
            e1.posChanged = true;
            e1.scaleX = bodyScale4 * (1.0 + 0.3 * var1123);
            var bodyScale5: Float;
            bodyScale5 = this.bodyScale;
            var var1132: pr.Game;
            var1132 = pr.Game.ME;
            var ftime3: Float;
            ftime3 = var1132.ftime;
            var var1140: Float;
            var1140 = Math.sin(var1132.ftime * 0.042 + i * 1.2);
            e1.posChanged = true;
            e1.scaleY = bodyScale5 * (1.0 + 0.3 * var1140 + (!fallStretch ? 0.0 : 0.2));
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
            var var1157: Float;
            var1157 = sprX2 + -this.dir;
            var var1158: Float;
            var1158 = Math.cos(a);
            var var1161: Float;
            var1161 = var1158 * (!fallStretch ? 6 : 4);
            var bodyScale6: Float;
            bodyScale6 = this.bodyScale;
            var tx1: Float;
            tx1 = var1157 + var1161 * this.bodyScale;
            var spr6: HSprite;
            spr6 = this.spr;
            var sprY2: Float;
            sprY2 = this.spr.y;
            var var1166: Float;
            var1166 = Math.sin(a);
            var var1169: Float;
            var1169 = var1166 * (!fallStretch ? 9 : 13);
            var bodyScale7: Float;
            bodyScale7 = this.bodyScale;
            var ty1: Float;
            ty1 = sprY2 + var1169 * this.bodyScale;
            pcx = Std.int(tx1 / 24.0);
            pcy = Std.int(ty1 / 24.0);
            var var1179: LevelMap;
            if (this._level == null) {
                var1179 = null;
            } else {
                var1179 = this._level.map;
            }
            var var1197: Bool;
            if (pcx >= 0 && pcx < var1179.wid && pcy >= 0 && pcy < var1179.hei) {
                var wid8: Int;
                wid8 = var1179.wid;
                var1197 = var1179.collisions[pcx + pcy * var1179.wid] & 1 != 0;
            } else {
                var1197 = true;
            }
            var var1217: Bool;
            if (var1197) {
                var var32: LevelMap;
                if (this._level == null) {
                    var32 = null;
                } else {
                    var32 = this._level.map;
                }
                var var1216: Bool;
                if (pcx >= 0 && pcx < var32.wid && pcy >= 0 && pcy < var32.hei) {
                    var wid9: Int;
                    wid9 = var32.wid;
                    var1216 = var32.collisions[pcx + pcy * var32.wid] & 64 != 0;
                } else {
                    var1216 = false;
                }
                var1217 = !var1216;
            } else {
                var1217 = false;
            }
            var var1276: Bool;
            if (var1217) {
                var var1219: LevelMap;
                if (this._level == null) {
                    var1219 = null;
                } else {
                    var1219 = this._level.map;
                }
                var var1274: Bool;
                if (pcx >= 0 && pcx < var1219.wid && pcy >= 0 && pcy < var1219.hei) {
                    var wid10: Int;
                    wid10 = var1219.wid;
                    if (var1219.collisions[pcx + pcy * var1219.wid] & 8 != 0) {
                        var var1238: Int;
                        var1238 = pcy + 1;
                        var var1255: Bool;
                        if (pcx >= 0 && pcx < var1219.wid && pcy + 1 >= 0 && pcy + 1 < var1219.hei) {
                            var wid11: Int;
                            wid11 = var1219.wid;
                            var1255 = var1219.collisions[pcx + var1238 * var1219.wid] & 1 != 0;
                        } else {
                            var1255 = true;
                        }
                        if (var1255) {
                            if (pcx >= 0 && pcx < var1219.wid && pcy - 1 >= 0 && pcy - 1 < var1219.hei) {
                                var wid12: Int;
                                wid12 = var1219.wid;
                                var1274 = var1219.collisions[pcx + (pcy - 1) * var1219.wid] & 512 != 0;
                            } else {
                                var1274 = false;
                            }
                        } else {
                            var1274 = true;
                        }
                    } else {
                        var1274 = false;
                    }
                } else {
                    var1274 = false;
                }
                var1276 = !var1274;
            } else {
                var1276 = false;
            }
            if (var1276) {
                var var1279: Float;
                var1279 = ty1 / 24.0;
                ty1 = Std.int(var1279) * 24;
            }
            e2.posChanged = true;
            var e2X: Float;
            e2X = e2.x;
            var e2X2: Float;
            e2X2 = e2.x;
            var var1287: Float;
            var1287 = tx1 - e2.x;
            e2.x = e2X + var1287 * 0.75;
            e2.posChanged = true;
            var e2Y: Float;
            e2Y = e2.y;
            var e2Y2: Float;
            e2Y2 = e2.y;
            var var1294: Float;
            var1294 = ty1 - e2.y;
            e2.y = e2Y + var1294 * 0.75;
            var bodyScale8: Float;
            bodyScale8 = this.bodyScale;
            var var1302: pr.Game;
            var1302 = pr.Game.ME;
            var ftime4: Float;
            ftime4 = var1302.ftime;
            var var1308: Float;
            var1308 = Math.cos(var1302.ftime * 0.031 + i * 1.7);
            e2.posChanged = true;
            e2.scaleX = bodyScale8 * (1.0 + 0.3 * var1308);
            var bodyScale9: Float;
            bodyScale9 = this.bodyScale;
            var var1317: pr.Game;
            var1317 = pr.Game.ME;
            var ftime5: Float;
            ftime5 = var1317.ftime;
            var var1325: Float;
            var1325 = Math.sin(var1317.ftime * 0.042 + i * 0.7);
            e2.posChanged = true;
            e2.scaleY = bodyScale9 * (1.0 + 0.3 * var1325 + (!fallStretch ? 0.0 : 0.2));
        }
        if (this.eye.visible && !this.cd._hasSetS(1910505472, 0.02, false)) {
            var assetsFxTile: tool.FxTileCache = Assets.fxTile;
            var p: HParticle = this.pool.alloc(this.fxSb, assetsFxTile._fxDotWhite[Std.random(assetsFxTile._fxDotWhite.length)], Math.random() * 2.0 * (Std.random(2) * 2 - 1), Math.random() * 1.6 * (Std.random(2) * 2 - 1) + 3.0, false, null, null);
            var body2: en.mob.BootlegHomunculus = this.body;
            if (body2._infos == null) {
                body2._infos = Data.mob.byId.get(body2.type);
            }
            var propsColor: Int = cast(body2._infos.props.color, Int);
            var var1412: Float = 16777215 >>> 16;
            var var1418: Float = var1412 + ((propsColor >>> 16) - var1412) * 1.0;
            p.r = Std.int((var1418 > 0.0 ? var1418 + 0.5 : (var1418 < 0.0 ? var1418 - 0.5 : 0.0))) / 255.0;
            var var1433: Float = 16777215 >>> 8 & 255;
            var var1441: Float = var1433 + ((propsColor >>> 8 & 255) - var1433) * 1.0;
            p.g = Std.int((var1441 > 0.0 ? var1441 + 0.5 : (var1441 < 0.0 ? var1441 - 0.5 : 0.0))) / 255.0;
            var var1454: Float = 16777215 & 255;
            var var1460: Float = var1454 + ((propsColor & 255) - var1454) * 1.0;
            p.b = Std.int((var1460 > 0.0 ? var1460 + 0.5 : (var1460 < 0.0 ? var1460 - 0.5 : 0.0))) / 255.0;
            p.setFadeS(0.2 + Math.random() * 0.2, 0.1, 0.5);
            var random2: Float = Math.random();
            p.scaleX = p.scaleY = 1.0 + random2;
            p.gy = -(0.02 + Math.random() * 0.06999999999999999);
            p.dr = Math.random() * 0.1 * (Std.random(2) * 2 - 1);
            p.frictX = p.frictY = 0.9;
            p.rotation = Math.random() * 6.28;
            p.scaleMul = 0.97;
            p.set_lifeS(0.2 + Math.random() * 0.3);
            var assetsFxTile2: tool.FxTileCache = Assets.fxTile;
            p = this.pool.alloc(this.fxSb, assetsFxTile2._fxDotWhite[Std.random(assetsFxTile2._fxDotWhite.length)], Math.random() * 2.0 * (Std.random(2) * 2 - 1), Math.random() * 1.6 * (Std.random(2) * 2 - 1) + 3.0, false, null, null);
            var body4: en.mob.BootlegHomunculus = this.body;
            if (body4._infos == null) {
                body4._infos = Data.mob.byId.get(body4.type);
            }
            var propsColor2: Int = cast(body4._infos.props.color, Int);
            var var1565: Float = 16777215 >>> 16;
            var var1571: Float = var1565 + ((propsColor2 >>> 16) - var1565) * 1.0;
            p.r = Std.int((var1571 > 0.0 ? var1571 + 0.5 : (var1571 < 0.0 ? var1571 - 0.5 : 0.0))) / 255.0;
            var var1586: Float = 16777215 >>> 8 & 255;
            var var1594: Float = var1586 + ((propsColor2 >>> 8 & 255) - var1586) * 1.0;
            p.g = Std.int((var1594 > 0.0 ? var1594 + 0.5 : (var1594 < 0.0 ? var1594 - 0.5 : 0.0))) / 255.0;
            var var1607: Float = 16777215 & 255;
            var var1613: Float = var1607 + ((propsColor2 & 255) - var1607) * 1.0;
            p.b = Std.int((var1613 > 0.0 ? var1613 + 0.5 : (var1613 < 0.0 ? var1613 - 0.5 : 0.0))) / 255.0;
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
        var body5: en.mob.BootlegHomunculus = this.body;
        if (body5.life <= 0 || body5.destroyed) {
            return;
        }
        if (this.attachedToBody) {
            for (e in this.ligaments) {
                var var1678: Bool;
                var1678 = this.visible && !this.onHead;
                e.visible = var1678;
                for (var114 in (cast e.parts : Array<HSpriteBE>)) {
                    var114.visible = var1678;
                }
                if (!this.onHead) {
                    var var1688: Float;
                    if (this.spr != null) {
                        var1688 = this.spr.x;
                    } else {
                        var cx10: Int;
                        cx10 = this.cx;
                        var cx11: Float;
                        cx11 = this.cx;
                        var xr2: Float;
                        xr2 = this.xr;
                        var1688 = (cx11 + this.xr) * 24.0;
                    }
                    var var1696: Float;
                    if (this.spr != null) {
                        var1696 = this.spr.y;
                    } else {
                        var cy3: Int;
                        cy3 = this.cy;
                        var cy4: Float;
                        cy4 = this.cy;
                        var yr6: Float;
                        yr6 = this.yr;
                        var1696 = (cy4 + this.yr) * 24.0;
                    }
                    var hei4: Float;
                    hei4 = this.hei;
                    var var1705: Float;
                    var1705 = var1696 - this.hei * 0.5;
                    var body3: en.mob.BootlegHomunculus;
                    body3 = this.body;
                    var headX2: Float;
                    headX2 = this.body.get_headX();
                    var body6: en.mob.BootlegHomunculus;
                    body6 = this.body;
                    var headY2: Float;
                    headY2 = this.body.get_headY();
                    var cd8: tool.Cooldown;
                    cd8 = this.cd;
                    var exists2: Bool;
                    exists2 = this.cd.fastCheck.exists(1166016512);
                    var var1714: Float;
                    if (exists2) {
                        var1714 = 1.0;
                    } else {
                        var body7: en.mob.BootlegHomunculus;
                        body7 = this.body;
                        var var1717: Float;
                        if (body7 == null) {
                            var1717 = 99999.0;
                        } else {
                            var var1719: Float;
                            if (body7 == null) {
                                var1719 = 99999.0;
                            } else {
                                var cx12: Int;
                                cx12 = this.cx;
                                var cx13: Float;
                                cx13 = this.cx;
                                var xr3: Float;
                                xr3 = this.xr;
                                var var1724: Float;
                                var1724 = cx13 + this.xr;
                                var cx14: Int;
                                cx14 = body7.cx;
                                var cx15: Float;
                                cx15 = body7.cx;
                                var xr4: Float;
                                xr4 = body7.xr;
                                var var1729: Float;
                                var1729 = var1724 - (cx15 + body7.xr);
                                var cy5: Int;
                                cy5 = this.cy;
                                var cy6: Float;
                                cy6 = this.cy;
                                var yr7: Float;
                                yr7 = this.yr;
                                var var1733: Float;
                                var1733 = cy6 + this.yr;
                                var hei2: Float;
                                hei2 = this.hei;
                                var var1735: Float;
                                var1735 = var1733 - 0.020833333333333332 * this.hei;
                                var cy7: Int;
                                cy7 = body7.cy;
                                var cy8: Float;
                                cy8 = body7.cy;
                                var yr8: Float;
                                yr8 = body7.yr;
                                var var1739: Float;
                                var1739 = cy8 + body7.yr;
                                var hei3: Float;
                                hei3 = body7.hei;
                                var var1741: Float;
                                var1741 = var1739 - 0.020833333333333332 * body7.hei;
                                var1719 = var1729 * var1729 + (var1735 - var1741) * (var1735 - var1741);
                            }
                            var1717 = Math.sqrt(var1719);
                        }
                        var skillInf2: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; };
                        skillInf2 = this.skillInf;
                        var skillInfProps: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; };
                        skillInfProps = this.skillInf.props;
                        var range2: Null<Int>;
                        range2 = skillInfProps.range;
                        var var1750: Float;
                        var1750 = var1717 / cast(skillInfProps.range, Int);
                        var1714 = (var1750 < 0.0 ? 0.0 : (var1750 > 1.0 ? 1.0 : var1750));
                    }
                    e.render(var1688, var1705, headX2, headY2, var1714);
                }
            }
        }
    }

    public override function onTouchWall(wDir: Int): Void {
        super.onTouchWall(wDir);
        var cd2: tool.Cooldown = this.cd;
        cd2._setF(1912602624, 99999.0 * this.cd.baseFps, false);
    }

    public override function onTouchGround(): Void {
        super.onTouchGround();
        var cd2: tool.Cooldown = this.cd;
        cd2._setF(1912602624, 99999.0 * this.cd.baseFps, false);
    }

    public override function fixedUpdate(): Void {
        if (this.cd.fastCheck.exists(1170210816)) {
            this.bdx = this.dir * 0.95;
        }
        if (!this._level.game.hasCinematic()) {
            this.hasGravity = this.victim == null && !this.cd.fastCheck.exists(1170210816) && !this.wallClimbing && !this.cd.fastCheck.exists(1166016512);
        }
        if (this.cd.fastCheck.exists(1166016512)) {
            var body2: en.mob.BootlegHomunculus = this.body;
            var a1: Float;
            if (body2 == null) {
                a1 = 0.0;
            } else {
                a1 = Math.atan2(body2.get_headY() - 4.0 - ((this.cy + this.yr) * 24.0 - this.hei * 0.5), body2.get_headX() - (this.cx + this.xr) * 24.0);
            }
            this.dx += Math.cos(a1) * 0.45;
            this.dy += Math.sin(a1) * 0.45;
            var var144: Float = Math.atan2(this.dy, this.dx);
            var var145: Float = a1;
            while (var145 < -3.141592653589793) {
                var145 += 6.283185307179586;
            }
            while (var145 > 3.141592653589793) {
                var145 -= 6.283185307179586;
            }
            var var151: Float = var144;
            while (var151 < -3.141592653589793) {
                var151 += 6.283185307179586;
            }
            while (var151 > 3.141592653589793) {
                var151 -= 6.283185307179586;
            }
            var var157: Float = var145 - var151;
            while (var157 < -3.141592653589793) {
                var157 += 6.283185307179586;
            }
            while (var157 > 3.141592653589793) {
                var157 -= 6.283185307179586;
            }
            this.frict = ((var157 < 0.0 ? -var157 : var157) >= 0.8 ? 0.5 : 0.8);
        }
        super.fixedUpdate();
        var var170: Bool;
        if (this.body != null) {
            var body4: en.mob.BootlegHomunculus = this.body;
            var170 = !(body4.life > 0 && !body4.destroyed);
        } else {
            var170 = true;
        }
        if (var170) {
            super.kill();
            return;
        }
        var var25: Bool;
        if (this.cd.fastCheck.exists(1166016512)) {
            var var180: Float = (this.cx + this.xr) * 24.0;
            var var190: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
            var headX: Float = this.body.get_headX();
            var headY: Float = this.body.get_headY();
            var25 = Math.sqrt((var180 - headX) * (var180 - headX) + (var190 - headY) * (var190 - headY)) <= 36.0;
        } else {
            var25 = false;
        }
        if (var25 && !this.cd.fastCheck.exists(1172307968)) {
            var cd2: tool.Cooldown = this.cd;
            cd2._unsetK(1166016512);
            this.onReattach();
        }
        var atk: tool.atk.AttackData;
        if (!this.onHead && this.victim == null && !this.cd.fastCheck.exists(1914699776) && (!this.cd.fastCheck.exists(1912602624) || this.cd.fastCheck.exists(1166016512))) {
            var body5: en.mob.BootlegHomunculus = this.body;
            var var32: tool.Team.TeamIterator;
            if (body5._team == null) {
                var32 = null;
            } else {
                var var231: tool.Team;
                var231 = body5._team;
                var32 = var231.opponentsIterator.reset(var231);
            }
            var dh: tool.DecisionHelper = new tool.DecisionHelper((cast var32.toArray() : Array<Dynamic>));
            for (var35 in 0...(dh.elementsCount)) {
                var dhAll: Array<tool.DecisionHelper.DecisionElement>;
                dhAll = cast dh.all;
                var var883: Bool;
                if (!dh.all[var35].out) {
                    var dhAll2: Array<tool.DecisionHelper.DecisionElement>;
                    dhAll2 = cast dh.all;
                    var var241: tool.DecisionHelper.DecisionElement;
                    var241 = dh.all[var35];
                    var item2: Dynamic;
                    item2 = var241.item;
                    var item3: Entity;
                    item3 = var241.item;
                    var var40: Bool;
                    if (item3.life > 0 && !item3.destroyed && item3.canBeHitBy(this)) {
                        var var250: Float;
                        if (item3 == null) {
                            var250 = 99999.0;
                        } else {
                            var var252: Float;
                            if (item3 == null) {
                                var252 = 99999.0;
                            } else {
                                var cx2: Int;
                                cx2 = this.cx;
                                var cx3: Float;
                                cx3 = this.cx;
                                var xr2: Float;
                                xr2 = this.xr;
                                var var257: Float;
                                var257 = cx3 + this.xr;
                                var cx4: Int;
                                cx4 = item3.cx;
                                var cx5: Float;
                                cx5 = item3.cx;
                                var xr3: Float;
                                xr3 = item3.xr;
                                var var262: Float;
                                var262 = var257 - (cx5 + item3.xr);
                                var cy2: Int;
                                cy2 = this.cy;
                                var cy3: Float;
                                cy3 = this.cy;
                                var yr2: Float;
                                yr2 = this.yr;
                                var var266: Float;
                                var266 = cy3 + this.yr;
                                var hei2: Float;
                                hei2 = this.hei;
                                var var269: Float;
                                var269 = var266 - 0.020833333333333332 * this.hei;
                                var cy4: Int;
                                cy4 = item3.cy;
                                var cy5: Float;
                                cy5 = item3.cy;
                                var yr3: Float;
                                yr3 = item3.yr;
                                var var273: Float;
                                var273 = cy5 + item3.yr;
                                var hei3: Float;
                                hei3 = item3.hei;
                                var var276: Float;
                                var276 = var273 - 0.020833333333333332 * item3.hei;
                                var252 = var262 * var262 + (var269 - var276) * (var269 - var276);
                            }
                            var250 = Math.sqrt(var252);
                        }
                        var40 = var250 > 4.0;
                    } else {
                        var40 = true;
                    }
                    if (!var40 && super.isOpponent(item3) && item3.canBeHitBy(this)) {
                        var is2: Bool;
                        is2 = Std.is(item3, en.inter.Door);
                        var var46: Bool;
                        if (!is2 && !Std.is(item3, en.active.EtheralDoorSocle)) {
                            var46 = false;
                        } else {
                            var var45: LevelMap;
                            if (this._level == null) {
                                var45 = null;
                            } else {
                                var45 = this._level.map;
                            }
                            var cx6: Int;
                            cx6 = item3.cx;
                            var cy6: Int;
                            cy6 = item3.cy;
                            if (cx6 >= 0 && cx6 < var45.wid && cy6 >= 0 && cy6 < var45.hei) {
                                var wid2: Int;
                                wid2 = var45.wid;
                                var46 = var45.collisions[cx6 + cy6 * var45.wid] & 1 != 0;
                            } else {
                                var46 = true;
                            }
                        }
                        var var314: Bool;
                        if (var46) {
                            var cx7: Int;
                            cx7 = item3.cx;
                            var var304: Int;
                            var304 = item3.cx - 1;
                            var cy7: Int;
                            cy7 = item3.cy;
                            var314 = super.sightCheckCase(var304, item3.cy, false, null) || super.sightCheckCase(item3.cx + 1, item3.cy, false, null);
                        } else {
                            var cx8: Int;
                            cx8 = this.cx;
                            var cx9: Float;
                            cx9 = this.cx;
                            var xr4: Float;
                            xr4 = this.xr;
                            var var323: Int;
                            var323 = Std.int((cx9 + this.xr) * 24.0 / 24.0);
                            var cy8: Int;
                            cy8 = this.cy;
                            var cy9: Float;
                            cy9 = this.cy;
                            var yr4: Float;
                            yr4 = this.yr;
                            var var329: Float;
                            var329 = (cy9 + this.yr) * 24.0;
                            var hei4: Float;
                            hei4 = this.hei;
                            var var336: Int;
                            var336 = Std.int((var329 - this.hei * 0.5) / 24.0);
                            var cx10: Int;
                            cx10 = item3.cx;
                            var cx11: Float;
                            cx11 = item3.cx;
                            var xr5: Float;
                            xr5 = item3.xr;
                            var var345: Int;
                            var345 = Std.int((cx11 + item3.xr) * 24.0 / 24.0);
                            var cy10: Int;
                            cy10 = item3.cy;
                            var cy11: Float;
                            cy11 = item3.cy;
                            var yr5: Float;
                            yr5 = item3.yr;
                            var var351: Float;
                            var351 = (cy11 + item3.yr) * 24.0;
                            var hei5: Float;
                            hei5 = item3.hei;
                            var var358: Int;
                            var358 = Std.int((var351 - item3.hei * 0.5) / 24.0);
                            if (null != null) {
                                var var359: Int;
                                var359 = var323;
                                var var56: Int;
                                var56 = var336;
                                var var57: Int;
                                var57 = var345;
                                var var58: Int;
                                var58 = var358;
                                var var361: LevelMap;
                                if (this._level == null) {
                                    var361 = null;
                                } else {
                                    var361 = this._level.map;
                                }
                                var var49: LevelMap;
                                var var399: Array<Int>;
                                var var400: Int;
                                var var402: Int;
                                var var404: Int;
                                var var64: Bool;
                                if (var323 >= 0 && var323 < var361.wid && var336 >= 0 && var336 < var361.hei) {
                                    var var380: Bool;
                                    if (var323 >= 0 && var323 < var361.wid && var336 >= 0 && var336 < var361.hei) {
                                        var wid3: Int;
                                        wid3 = var361.wid;
                                        var380 = var361.collisions[var323 + var336 * var361.wid] & 1 != 0;
                                    } else {
                                        var380 = true;
                                    }
                                    if (var380) {
                                        var wid5: Int;
                                        wid5 = var361.wid;
                                        if (var361.collisions[var323 + var336 * var361.wid] & 4 == 0) {
                                            if (false) {
                                                if (this._level == null) {
                                                    var49 = null;
                                                } else {
                                                    var49 = this._level.map;
                                                }
                                                if (var323 >= 0 && var323 < var49.wid && var336 >= 0 && var336 < var49.hei) {
                                                    var399 = var49.collisions;
                                                    var400 = var49.wid;
                                                    var402 = var323 + var336 * var400;
                                                    var404 = var399[var402];
                                                    if (var404 & 8 != 0) {
                                                        if (var323 < 0 || var323 >= var49.wid || var336 + 1 < 0 || var336 + 1 >= var49.hei || var49.collisions[var323 + (var336 + 1) * var49.wid] & 1 != 0) {
                                                            var64 = var323 >= 0 && var323 < var49.wid && var336 - 1 >= 0 && var336 - 1 < var49.hei && var49.collisions[var323 + (var336 - 1) * var49.wid] & 512 != 0;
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
                                            var49 = null;
                                        } else {
                                            var49 = this._level.map;
                                        }
                                        if (var323 >= 0 && var323 < var49.wid && var336 >= 0 && var336 < var49.hei) {
                                            var399 = var49.collisions;
                                            var400 = var49.wid;
                                            var402 = var323 + var336 * var400;
                                            var404 = var399[var402];
                                            if (var404 & 8 != 0) {
                                                if (var323 < 0 || var323 >= var49.wid || var336 + 1 < 0 || var336 + 1 >= var49.hei || var49.collisions[var323 + (var336 + 1) * var49.wid] & 1 != 0) {
                                                    var64 = var323 >= 0 && var323 < var49.wid && var336 - 1 >= 0 && var336 - 1 < var49.hei && var49.collisions[var323 + (var336 - 1) * var49.wid] & 512 != 0;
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
                                    var var447: LevelMap;
                                    if (this._level == null) {
                                        var447 = null;
                                    } else {
                                        var447 = this._level.map;
                                    }
                                    var var449: Int;
                                    var449 = cast(null, Int);
                                    var wid6: Int;
                                    wid6 = var447.wid;
                                    var var452: Int;
                                    var452 = var323 + var336 * var447.wid;
                                    if (var452 >= var447.fastSpots.length) {
                                        var66 = false;
                                    } else {
                                        var fastSpots2: Array<SpotFlags>;
                                        fastSpots2 = cast var447.fastSpots;
                                        var var67: SpotFlags;
                                        var67 = var447.fastSpots[var452];
                                        if (var67 != null) {
                                            var var460: Int;
                                            if (var449 > 31) {
                                                var460 = var67.high;
                                            } else {
                                                var460 = var67.low;
                                            }
                                            var66 = var460 & 1 << var449 != 0;
                                        } else {
                                            var66 = false;
                                        }
                                    }
                                } else {
                                    var66 = true;
                                }
                                var var576: Bool;
                                if (var66) {
                                    var var466: LevelMap;
                                    if (this._level == null) {
                                        var466 = null;
                                    } else {
                                        var466 = this._level.map;
                                    }
                                    var var62: LevelMap;
                                    var var507: Array<Int>;
                                    var var508: Int;
                                    var var510: Int;
                                    var var512: Int;
                                    var var68: Bool;
                                    if (var345 >= 0 && var345 < var466.wid && var358 >= 0 && var358 < var466.hei) {
                                        var var488: Bool;
                                        if (var345 >= 0 && var345 < var466.wid && var358 >= 0 && var358 < var466.hei) {
                                            var wid7: Int;
                                            wid7 = var466.wid;
                                            var488 = var466.collisions[var345 + var358 * var466.wid] & 1 != 0;
                                        } else {
                                            var488 = true;
                                        }
                                        if (var488) {
                                            var wid8: Int;
                                            wid8 = var466.wid;
                                            if (var466.collisions[var345 + var358 * var466.wid] & 4 == 0) {
                                                if (false) {
                                                    if (this._level == null) {
                                                        var62 = null;
                                                    } else {
                                                        var62 = this._level.map;
                                                    }
                                                    if (var345 >= 0 && var345 < var62.wid && var358 >= 0 && var358 < var62.hei) {
                                                        var507 = var62.collisions;
                                                        var508 = var62.wid;
                                                        var510 = var345 + var358 * var508;
                                                        var512 = var507[var510];
                                                        if (var512 & 8 != 0) {
                                                            if (var345 < 0 || var345 >= var62.wid || var358 + 1 < 0 || var358 + 1 >= var62.hei || var62.collisions[var345 + (var358 + 1) * var62.wid] & 1 != 0) {
                                                                var68 = var345 >= 0 && var345 < var62.wid && var358 - 1 >= 0 && var358 - 1 < var62.hei && var62.collisions[var345 + (var358 - 1) * var62.wid] & 512 != 0;
                                                            } else {
                                                                var68 = true;
                                                            }
                                                        } else {
                                                            var68 = false;
                                                        }
                                                    } else {
                                                        var68 = false;
                                                    }
                                                } else {
                                                    var68 = false;
                                                }
                                            } else {
                                                var68 = true;
                                            }
                                        } else {
                                            var68 = true;
                                        }
                                    } else {
                                        if (false) {
                                            if (this._level == null) {
                                                var62 = null;
                                            } else {
                                                var62 = this._level.map;
                                            }
                                            if (var345 >= 0 && var345 < var62.wid && var358 >= 0 && var358 < var62.hei) {
                                                var507 = var62.collisions;
                                                var508 = var62.wid;
                                                var510 = var345 + var358 * var508;
                                                var512 = var507[var510];
                                                if (var512 & 8 != 0) {
                                                    if (var345 < 0 || var345 >= var62.wid || var358 + 1 < 0 || var358 + 1 >= var62.hei || var62.collisions[var345 + (var358 + 1) * var62.wid] & 1 != 0) {
                                                        var68 = var345 >= 0 && var345 < var62.wid && var358 - 1 >= 0 && var358 - 1 < var62.hei && var62.collisions[var345 + (var358 - 1) * var62.wid] & 512 != 0;
                                                    } else {
                                                        var68 = true;
                                                    }
                                                } else {
                                                    var68 = false;
                                                }
                                            } else {
                                                var68 = false;
                                            }
                                        } else {
                                            var68 = false;
                                        }
                                    }
                                    var var69: Bool;
                                    if (!var68) {
                                        var var557: LevelMap;
                                        if (this._level == null) {
                                            var557 = null;
                                        } else {
                                            var557 = this._level.map;
                                        }
                                        var var559: Int;
                                        var559 = cast(null, Int);
                                        var wid9: Int;
                                        wid9 = var557.wid;
                                        var var562: Int;
                                        var562 = var345 + var358 * var557.wid;
                                        if (var562 >= var557.fastSpots.length) {
                                            var69 = false;
                                        } else {
                                            var fastSpots3: Array<SpotFlags>;
                                            fastSpots3 = cast var557.fastSpots;
                                            var var567: SpotFlags;
                                            var567 = var557.fastSpots[var562];
                                            if (var567 != null) {
                                                var var571: Int;
                                                if (var559 > 31) {
                                                    var571 = var567.high;
                                                } else {
                                                    var571 = var567.low;
                                                }
                                                var69 = var571 & 1 << var559 != 0;
                                            } else {
                                                var69 = false;
                                            }
                                        }
                                    } else {
                                        var69 = true;
                                    }
                                    var576 = !var69;
                                } else {
                                    var576 = true;
                                }
                                if (var576) {
                                    var314 = false;
                                } else {
                                    var var579: Int;
                                    var579 = var358 - var336;
                                    var var580: Int;
                                    var580 = var345 - var323;
                                    var var582: Int;
                                    var582 = (var579 < 0 ? -var579 : var579);
                                    var var584: Int;
                                    var584 = (var580 < 0 ? -var580 : var580);
                                    var var585: Bool;
                                    var585 = var582 > var584;
                                    if (var582 > var584) {
                                        var359 = var336;
                                        var56 = var323;
                                        var57 = var358;
                                        var58 = var345;
                                    }
                                    if (var57 < var359) {
                                        var var586: Int;
                                        var586 = var359;
                                        var359 = var57;
                                        var57 = var586;
                                        var var587: Int;
                                        var587 = var56;
                                        var56 = var58;
                                        var58 = var587;
                                    }
                                    var var588: Int;
                                    var588 = var57 - var359;
                                    var var589: Int;
                                    var589 = var58 - var56;
                                    var var591: Int;
                                    var591 = Math.floor((var58 - var56 < 0 ? -var589 : var589));
                                    var var595: Int;
                                    var595 = Math.floor(var588 / 2.0);
                                    var var73: Int;
                                    var73 = var56;
                                    var var74: Int;
                                    var74 = (var56 < var58 ? 1 : -1);
                                    var var596: Bool;
                                    var596 = true;
                                    if (var585) {
                                        var var76: Int;
                                        var76 = var57 + 1;
                                        for (var597 in var359...var76) {
                                            var var599: LevelMap;
                                            if (this._level == null) {
                                                var599 = null;
                                            } else {
                                                var599 = this._level.map;
                                            }
                                            var var632: LevelMap;
                                            var var638: Array<Int>;
                                            var var639: Int;
                                            var var641: Int;
                                            var var643: Int;
                                            var var82: Bool;
                                            if (var73 >= 0 && var73 < var599.wid && var597 >= 0 && var597 < var599.hei) {
                                                var var618: Bool;
                                                if (var73 >= 0 && var73 < var599.wid && var597 >= 0 && var597 < var599.hei) {
                                                    var wid4: Int;
                                                    wid4 = var599.wid;
                                                    var618 = var599.collisions[var73 + var597 * var599.wid] & 1 != 0;
                                                } else {
                                                    var618 = true;
                                                }
                                                if (var618) {
                                                    var wid10: Int;
                                                    wid10 = var599.wid;
                                                    if (var599.collisions[var73 + var597 * var599.wid] & 4 == 0) {
                                                        if (false) {
                                                            if (this._level == null) {
                                                                var632 = null;
                                                            } else {
                                                                var632 = this._level.map;
                                                            }
                                                            if (var73 >= 0 && var73 < var632.wid && var597 >= 0 && var597 < var632.hei) {
                                                                var638 = var632.collisions;
                                                                var639 = var632.wid;
                                                                var641 = var73 + var597 * var639;
                                                                var643 = var638[var641];
                                                                if (var643 & 8 != 0) {
                                                                    if (var73 < 0 || var73 >= var632.wid || var597 + 1 < 0 || var597 + 1 >= var632.hei || var632.collisions[var73 + (var597 + 1) * var632.wid] & 1 != 0) {
                                                                        var82 = var73 >= 0 && var73 < var632.wid && var597 - 1 >= 0 && var597 - 1 < var632.hei && var632.collisions[var73 + (var597 - 1) * var632.wid] & 512 != 0;
                                                                    } else {
                                                                        var82 = true;
                                                                    }
                                                                } else {
                                                                    var82 = false;
                                                                }
                                                            } else {
                                                                var82 = false;
                                                            }
                                                        } else {
                                                            var82 = false;
                                                        }
                                                    } else {
                                                        var82 = true;
                                                    }
                                                } else {
                                                    var82 = true;
                                                }
                                            } else {
                                                if (false) {
                                                    if (this._level == null) {
                                                        var632 = null;
                                                    } else {
                                                        var632 = this._level.map;
                                                    }
                                                    if (var73 >= 0 && var73 < var632.wid && var597 >= 0 && var597 < var632.hei) {
                                                        var638 = var632.collisions;
                                                        var639 = var632.wid;
                                                        var641 = var73 + var597 * var639;
                                                        var643 = var638[var641];
                                                        if (var643 & 8 != 0) {
                                                            if (var73 < 0 || var73 >= var632.wid || var597 + 1 < 0 || var597 + 1 >= var632.hei || var632.collisions[var73 + (var597 + 1) * var632.wid] & 1 != 0) {
                                                                var82 = var73 >= 0 && var73 < var632.wid && var597 - 1 >= 0 && var597 - 1 < var632.hei && var632.collisions[var73 + (var597 - 1) * var632.wid] & 512 != 0;
                                                            } else {
                                                                var82 = true;
                                                            }
                                                        } else {
                                                            var82 = false;
                                                        }
                                                    } else {
                                                        var82 = false;
                                                    }
                                                } else {
                                                    var82 = false;
                                                }
                                            }
                                            var var84: Bool;
                                            if (!var82) {
                                                var var686: LevelMap;
                                                if (this._level == null) {
                                                    var686 = null;
                                                } else {
                                                    var686 = this._level.map;
                                                }
                                                var var688: Int;
                                                var688 = cast(null, Int);
                                                var wid11: Int;
                                                wid11 = var686.wid;
                                                var var691: Int;
                                                var691 = var73 + var597 * var686.wid;
                                                if (var691 >= var686.fastSpots.length) {
                                                    var84 = false;
                                                } else {
                                                    var fastSpots4: Array<SpotFlags>;
                                                    fastSpots4 = cast var686.fastSpots;
                                                    var var696: SpotFlags;
                                                    var696 = var686.fastSpots[var691];
                                                    if (var696 != null) {
                                                        var var700: Int;
                                                        if (var688 > 31) {
                                                            var700 = var696.high;
                                                        } else {
                                                            var700 = var696.low;
                                                        }
                                                        var84 = var700 & 1 << var688 != 0;
                                                    } else {
                                                        var84 = false;
                                                    }
                                                }
                                            } else {
                                                var84 = true;
                                            }
                                            if (!var84) {
                                                var596 = false;
                                                break;
                                            }
                                            var var706: Int;
                                            var706 = var595 - var591;
                                            var595 = var706;
                                            if (var706 < 0) {
                                                var73 += var74;
                                                var595 += var588;
                                            }
                                        }
                                    } else {
                                        var var712: Int;
                                        var712 = var57 + 1;
                                        for (var713 in var359...var712) {
                                            var var715: LevelMap;
                                            if (this._level == null) {
                                                var715 = null;
                                            } else {
                                                var715 = this._level.map;
                                            }
                                            var var751: LevelMap;
                                            var var757: Array<Int>;
                                            var var758: Int;
                                            var var760: Int;
                                            var var762: Int;
                                            var var806: Bool;
                                            if (var713 >= 0 && var713 < var715.wid && var73 >= 0 && var73 < var715.hei) {
                                                var var737: Bool;
                                                if (var713 >= 0 && var713 < var715.wid && var73 >= 0 && var73 < var715.hei) {
                                                    var wid12: Int;
                                                    wid12 = var715.wid;
                                                    var737 = var715.collisions[var713 + var73 * var715.wid] & 1 != 0;
                                                } else {
                                                    var737 = true;
                                                }
                                                if (var737) {
                                                    var wid13: Int;
                                                    wid13 = var715.wid;
                                                    if (var715.collisions[var713 + var73 * var715.wid] & 4 == 0) {
                                                        if (false) {
                                                            if (this._level == null) {
                                                                var751 = null;
                                                            } else {
                                                                var751 = this._level.map;
                                                            }
                                                            if (var713 >= 0 && var713 < var751.wid && var73 >= 0 && var73 < var751.hei) {
                                                                var757 = var751.collisions;
                                                                var758 = var751.wid;
                                                                var760 = var713 + var73 * var758;
                                                                var762 = var757[var760];
                                                                if (var762 & 8 != 0) {
                                                                    if (var713 < 0 || var713 >= var751.wid || var73 + 1 < 0 || var73 + 1 >= var751.hei || var751.collisions[var713 + (var73 + 1) * var751.wid] & 1 != 0) {
                                                                        var806 = var713 >= 0 && var713 < var751.wid && var73 - 1 >= 0 && var73 - 1 < var751.hei && var751.collisions[var713 + (var73 - 1) * var751.wid] & 512 != 0;
                                                                    } else {
                                                                        var806 = true;
                                                                    }
                                                                } else {
                                                                    var806 = false;
                                                                }
                                                            } else {
                                                                var806 = false;
                                                            }
                                                        } else {
                                                            var806 = false;
                                                        }
                                                    } else {
                                                        var806 = true;
                                                    }
                                                } else {
                                                    var806 = true;
                                                }
                                            } else {
                                                if (false) {
                                                    if (this._level == null) {
                                                        var751 = null;
                                                    } else {
                                                        var751 = this._level.map;
                                                    }
                                                    if (var713 >= 0 && var713 < var751.wid && var73 >= 0 && var73 < var751.hei) {
                                                        var757 = var751.collisions;
                                                        var758 = var751.wid;
                                                        var760 = var713 + var73 * var758;
                                                        var762 = var757[var760];
                                                        if (var762 & 8 != 0) {
                                                            if (var713 < 0 || var713 >= var751.wid || var73 + 1 < 0 || var73 + 1 >= var751.hei || var751.collisions[var713 + (var73 + 1) * var751.wid] & 1 != 0) {
                                                                var806 = var713 >= 0 && var713 < var751.wid && var73 - 1 >= 0 && var73 - 1 < var751.hei && var751.collisions[var713 + (var73 - 1) * var751.wid] & 512 != 0;
                                                            } else {
                                                                var806 = true;
                                                            }
                                                        } else {
                                                            var806 = false;
                                                        }
                                                    } else {
                                                        var806 = false;
                                                    }
                                                } else {
                                                    var806 = false;
                                                }
                                            }
                                            var var816: Bool;
                                            if (!var806) {
                                                var var808: LevelMap;
                                                if (this._level == null) {
                                                    var808 = null;
                                                } else {
                                                    var808 = this._level.map;
                                                }
                                                var var810: Int;
                                                var810 = cast(null, Int);
                                                var wid14: Int;
                                                wid14 = var808.wid;
                                                var var813: Int;
                                                var813 = var713 + var73 * var808.wid;
                                                if (var813 >= var808.fastSpots.length) {
                                                    var816 = false;
                                                } else {
                                                    var fastSpots5: Array<SpotFlags>;
                                                    fastSpots5 = cast var808.fastSpots;
                                                    var var819: SpotFlags;
                                                    var819 = var808.fastSpots[var813];
                                                    if (var819 != null) {
                                                        var var823: Int;
                                                        if (var810 > 31) {
                                                            var823 = var819.high;
                                                        } else {
                                                            var823 = var819.low;
                                                        }
                                                        var816 = var823 & 1 << var810 != 0;
                                                    } else {
                                                        var816 = false;
                                                    }
                                                }
                                            } else {
                                                var816 = true;
                                            }
                                            if (!var816) {
                                                var596 = false;
                                                break;
                                            }
                                            var var829: Int;
                                            var829 = var595 - var591;
                                            var595 = var829;
                                            if (var829 < 0) {
                                                var73 += var74;
                                                var595 += var588;
                                            }
                                        }
                                    }
                                    var314 = var596;
                                }
                            } else {
                                var var833: Int;
                                var833 = var323;
                                var var834: Int;
                                var834 = var336;
                                var var835: Int;
                                var835 = var345;
                                var var836: Int;
                                var836 = var358;
                                var var85: ((Int, Int) -> Bool);
                                if (false) {
                                    var85 = this.isPositionEmptyWithoutOneWay;
                                } else {
                                    var85 = this.isPositionEmpty;
                                }
                                if (var85(var323, var336) && var85(var345, var358)) {
                                    var var840: Int;
                                    var840 = var358 - var336;
                                    var var841: Int;
                                    var841 = var345 - var323;
                                    var var843: Int;
                                    var843 = (var840 < 0 ? -var840 : var840);
                                    var var845: Int;
                                    var845 = (var841 < 0 ? -var841 : var841);
                                    var var846: Bool;
                                    var846 = var843 > var845;
                                    if (var843 > var845) {
                                        var833 = var336;
                                        var834 = var323;
                                        var835 = var358;
                                        var836 = var345;
                                    }
                                    if (var835 < var833) {
                                        var var847: Int;
                                        var847 = var833;
                                        var833 = var835;
                                        var835 = var847;
                                        var var848: Int;
                                        var848 = var834;
                                        var834 = var836;
                                        var836 = var848;
                                    }
                                    var var849: Int;
                                    var849 = var835 - var833;
                                    var var850: Int;
                                    var850 = var836 - var834;
                                    var var854: Int;
                                    var854 = Math.floor((var836 - var834 < 0 ? -var850 : var850));
                                    var var858: Int;
                                    var858 = Math.floor(var849 / 2.0);
                                    var var859: Int;
                                    var859 = var834;
                                    var var860: Int;
                                    var860 = (var834 < var836 ? 1 : -1);
                                    var var861: Bool;
                                    var861 = true;
                                    if (var846) {
                                        var var864: Int;
                                        var864 = var835 + 1;
                                        for (var865 in var833...var864) {
                                            var var866: Bool;
                                            var866 = var85(var859, var865);
                                            if (!var866) {
                                                var861 = false;
                                                break;
                                            }
                                            var var868: Int;
                                            var868 = var858 - var854;
                                            var858 = var868;
                                            if (var868 < 0) {
                                                var859 += var860;
                                                var858 += var849;
                                            }
                                        }
                                    } else {
                                        var var874: Int;
                                        var874 = var835 + 1;
                                        for (var875 in var833...var874) {
                                            var var876: Bool;
                                            var876 = var85(var875, var859);
                                            if (!var876) {
                                                var861 = false;
                                                break;
                                            }
                                            var var878: Int;
                                            var878 = var858 - var854;
                                            var858 = var878;
                                            if (var878 < 0) {
                                                var859 += var860;
                                                var858 += var849;
                                            }
                                        }
                                    }
                                    var314 = var861;
                                } else {
                                    var314 = false;
                                }
                            }
                        }
                        var883 = !var314;
                    } else {
                        var883 = true;
                    }
                } else {
                    var883 = false;
                }
                if (var883) {
                    var dhAll3: Array<tool.DecisionHelper.DecisionElement>;
                    dhAll3 = cast dh.all;
                    dh.all[var35].out = true;
                }
            }
            for (var894 in 0...(dh.elementsCount)) {
                var dhAll4: Array<tool.DecisionHelper.DecisionElement>;
                dhAll4 = cast dh.all;
                var var957: Bool;
                if (!dh.all[var894].out) {
                    var dhAll5: Array<tool.DecisionHelper.DecisionElement>;
                    dhAll5 = cast dh.all;
                    var var903: tool.DecisionHelper.DecisionElement;
                    var903 = dh.all[var894];
                    var item4: Dynamic;
                    item4 = var903.item;
                    var item5: Entity;
                    item5 = var903.item;
                    var cx12: Int;
                    cx12 = this.cx;
                    var cx13: Float;
                    cx13 = this.cx;
                    var xr6: Float;
                    xr6 = this.xr;
                    var var913: Float;
                    var913 = (cx13 + this.xr) * 24.0;
                    var cx14: Int;
                    cx14 = item5.cx;
                    var cx15: Float;
                    cx15 = item5.cx;
                    var xr7: Float;
                    xr7 = item5.xr;
                    var var920: Float;
                    var920 = var913 - (cx15 + item5.xr) * 24.0;
                    var957 = (var920 < 0.0 ? -var920 : var920) > 48.0 || (this.cy + this.yr) * 24.0 - this.hei * 0.5 < item5.get_headY() - 36.0 - this.radius || (item5.cy + item5.yr) * 24.0 + 15.0 < (this.cy + this.yr) * 24.0 - this.hei * 0.5;
                } else {
                    var957 = false;
                }
                if (var957) {
                    var dhAll6: Array<tool.DecisionHelper.DecisionElement>;
                    dhAll6 = cast dh.all;
                    dh.all[var894].out = true;
                }
            }
            for (var966 in 0...(dh.elementsCount)) {
                var dhAll7: Array<tool.DecisionHelper.DecisionElement>;
                dhAll7 = cast dh.all;
                var var998: Bool;
                if (!dh.all[var966].out) {
                    var dhAll8: Array<tool.DecisionHelper.DecisionElement>;
                    dhAll8 = cast dh.all;
                    var var975: tool.DecisionHelper.DecisionElement;
                    var975 = dh.all[var966];
                    var item6: Dynamic;
                    item6 = var975.item;
                    var item7: Entity;
                    item7 = var975.item;
                    var cd3: tool.Cooldown;
                    cd3 = this.cd;
                    if (this.cd.fastCheck.exists(1166016512)) {
                        var body3: en.mob.BootlegHomunculus;
                        body3 = this.body;
                        var var984: Int;
                        if (item7 == null) {
                            var984 = body3.dir;
                        } else {
                            var cx16: Int;
                            cx16 = body3.cx;
                            var cx17: Float;
                            cx17 = body3.cx;
                            var xr8: Float;
                            xr8 = body3.xr;
                            var var988: Float;
                            var988 = cx17 + body3.xr;
                            var cx18: Int;
                            cx18 = item7.cx;
                            var cx19: Float;
                            cx19 = item7.cx;
                            var xr9: Float;
                            xr9 = item7.xr;
                            var984 = ((cx19 + item7.xr) * 24.0 < var988 * 24.0 ? -1 : 1);
                        }
                        var998 = var984 == this.comeBackDir;
                    } else {
                        var998 = false;
                    }
                } else {
                    var998 = false;
                }
                if (var998) {
                    var dhAll9: Array<tool.DecisionHelper.DecisionElement>;
                    dhAll9 = cast dh.all;
                    dh.all[var966].out = true;
                }
            }
            for (var1007 in 0...(dh.elementsCount)) {
                var dhAll10: Array<tool.DecisionHelper.DecisionElement>;
                dhAll10 = cast dh.all;
                if (!dh.all[var1007].out) {
                    var dhAll11: Array<tool.DecisionHelper.DecisionElement>;
                    dhAll11 = cast dh.all;
                    var var1016: tool.DecisionHelper.DecisionElement;
                    var1016 = dh.all[var1007];
                    var score2: Float;
                    score2 = var1016.score;
                    var dhAll12: Array<tool.DecisionHelper.DecisionElement>;
                    dhAll12 = cast dh.all;
                    var var86: tool.DecisionHelper.DecisionElement;
                    var86 = dh.all[var1007];
                    var item8: Dynamic;
                    item8 = var86.item;
                    var item9: Entity;
                    item9 = var86.item;
                    var var1027: Float;
                    if (item9 == null) {
                        var1027 = 99999.0;
                    } else {
                        var var1029: Float;
                        if (item9 == null) {
                            var1029 = 99999.0;
                        } else {
                            var cx20: Int;
                            cx20 = this.cx;
                            var cx21: Float;
                            cx21 = this.cx;
                            var xr10: Float;
                            xr10 = this.xr;
                            var var1034: Float;
                            var1034 = cx21 + this.xr;
                            var cx22: Int;
                            cx22 = item9.cx;
                            var cx23: Float;
                            cx23 = item9.cx;
                            var xr11: Float;
                            xr11 = item9.xr;
                            var var1039: Float;
                            var1039 = var1034 - (cx23 + item9.xr);
                            var cy12: Int;
                            cy12 = this.cy;
                            var cy13: Float;
                            cy13 = this.cy;
                            var yr6: Float;
                            yr6 = this.yr;
                            var var1043: Float;
                            var1043 = cy13 + this.yr;
                            var hei6: Float;
                            hei6 = this.hei;
                            var var1046: Float;
                            var1046 = var1043 - 0.020833333333333332 * this.hei;
                            var cy14: Int;
                            cy14 = item9.cy;
                            var cy15: Float;
                            cy15 = item9.cy;
                            var yr7: Float;
                            yr7 = item9.yr;
                            var var1050: Float;
                            var1050 = cy15 + item9.yr;
                            var hei7: Float;
                            hei7 = item9.hei;
                            var var1053: Float;
                            var1053 = var1050 - 0.020833333333333332 * item9.hei;
                            var1029 = var1039 * var1039 + (var1046 - var1053) * (var1046 - var1053);
                        }
                        var1027 = Math.sqrt(var1029);
                    }
                    var1016.score = score2 + -var1027 * 0.5;
                }
            }
            var e: Entity = dh.getBest();
            if (e != null) {
                atk = tool.atk.AttackUtils.createFromMob(this.body, this.skillInf.power, null);
                tool.atk.AttackUtils.hit(atk, e);
                if (atk.isSuccess() && !Std.is(e, en.PerfectDodgeCollision)) {
                    var cd4: tool.Cooldown;
                    cd4 = this.cd;
                    cd4._setF(1916796928, cast(this.skillInf.props.duration, Float) * this.cd.baseFps, false);
                    this.victim = e;
                    this.collisionMode = CollisionMode.None;
                    if (cast(this.skillInf.props.duration2, Float) > 0.0) {
                        this.victim.setAffectS(15, cast(this.skillInf.props.duration2, Float));
                    }
                    var cd5: tool.Cooldown;
                    cd5 = this.cd;
                    cd5._unsetK(1170210816);
                    var cd6: tool.Cooldown;
                    cd6 = this.cd;
                    cd6._unsetK(1166016512);
                    var cd7: tool.Cooldown;
                    cd7 = this.cd;
                    cd7._setF(1918894080, cast(this.skillInf.props.tick, Float) * this.cd.baseFps, false);
                    var cd8: tool.Cooldown;
                    cd8 = this.cd;
                    cd8._setF(1914699776, 99999.0 * this.cd.baseFps, false);
                }
            }
        }
        if (this.victim != null && !this.cd.fastCheck.exists(1166016512) && !this.cd.fastCheck.exists(1916796928)) {
            this.comeBack();
        }
        var var1243: Bool;
        if (this.attachedToBody && !this.cd.fastCheck.exists(1166016512)) {
            var body6: en.mob.BootlegHomunculus = this.body;
            var var1207: Float;
            if (body6 == null) {
                var1207 = 99999.0;
            } else {
                var var1209: Float;
                if (body6 == null) {
                    var1209 = 99999.0;
                } else {
                    var var1219: Float;
                    var1219 = this.cx + this.xr - (body6.cx + body6.xr);
                    var var1234: Float;
                    var1234 = this.cy + this.yr - 0.020833333333333332 * this.hei - (body6.cy + body6.yr - 0.020833333333333332 * body6.hei);
                    var1209 = var1219 * var1219 + var1234 * var1234;
                }
                var1207 = Math.sqrt(var1209);
            }
            var1243 = var1207 >= cast(this.skillInf.props.distance, Float);
        } else {
            var1243 = false;
        }
        if (var1243) {
            if (this.victim != null) {
                super.kill();
                this.body.kill();
            } else {
                this.comeBack();
            }
        }
        if (this.victim != null) {
            var victim2: Entity = this.victim;
            if (victim2.life > 0 && !victim2.destroyed) {
                super.cancelVelocities();
                if (!this.cd._hasSetF(1918894080, cast(this.skillInf.props.tick, Float) * this.cd.baseFps, false)) {
                    var a: tool.atk.AttackData;
                    a = tool.atk.AttackUtils.createFromMob(this.body, cast(this.skillInf.props.dps, Int) * cast(this.skillInf.props.tick, Float), null);
                    a.addTags([7, 4, 9]);
                    tool.atk.AttackUtils.hit(a, this.victim);
                }
            } else {
                this.comeBack();
            }
        }
        if (!this._level.game.hasCinematic()) {
            var bodyScale2: Float = this.bodyScale;
            var var1326: Float = (1.0 - this.bodyScale) * 0.3;
            this.bodyScale = bodyScale2 + var1326;
        }
    }

    public override function getCLID(): Int {
        return en.mob.WeakHomunculusHead.__clid;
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
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.WeakHomunculusHead.__eclids;
    }

    public dynamic function onReattach(): Void {
    }
}
