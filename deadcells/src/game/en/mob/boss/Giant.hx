// This file has been completely decompiled.
package en.mob.boss;

import achievements.EAchievement;
import level.LevelAudio.Event;
import tool.skill.OldSkill;
import level.LevelMap;
import level.Room;
import ui.HUD;
import libs.RandDeck;
import libs.RandMap;
import libs.heaps.HParticle;
import libs.heaps.HParticle.ParticlePool;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.HSpriteBatch;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;
import shader.GlowKey;

enum __ClosureCtx_12071 {
    Ctx(arg0: ((Float, Float) -> Void), arg1: Float, arg2: Float);
}

enum __ClosureCtx_14883 {
    Ctx(arg0: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; }, arg1: tool.skill.OldMobSkill, arg2: en.mob.boss.Giant);
}

enum __ClosureCtx_14905 {
    Ctx(arg0: en.mob.boss.giant.Hand, arg1: Int, arg2: Float, arg3: en.mob.boss.Giant);
}

enum __ClosureCtx_14907 {
    Ctx(arg0: HSprite, arg1: Int, arg2: Float, arg3: en.mob.boss.Giant);
}

enum __ClosureCtx_14909 {
    Ctx(arg0: Bool, arg1: Int, arg2: HSprite, arg3: Array<Dynamic>, arg4: en.mob.boss.Giant);
}

class Giant extends en.mob.Boss implements en.interfaces.BossRushEntity {
    public static var BREATHE_SPEED: Float = 0.04;
    public static var __clid: Int = hxbit.Serializer.registerClass(en.mob.boss.Giant);
    public static var __eclids: Array<Int> = [3736, 44161, 32068, 38538];

    public var leftHand: en.mob.boss.giant.Hand;
    public var rightHand: en.mob.boss.giant.Hand;
    public var hands: Array<en.mob.boss.giant.HandBase>;
    public var eye: en.mob.boss.giant.Eye;
    public var lastGroundedHand: en.mob.boss.giant.Hand;
    public var leftEyeTargetX: Float;
    public var rightEyeTargetX: Float;
    public var leftSuperCharges: Int;
    public var rightSuperCharges: Int;
    public var impulseDir: Int;
    public var weakenedX: Float;
    public var weakenedTime: Float;
    public var lastHeroSide: Bool;
    public var stableHeroTime: Float;
    public var stableHeroSide: Bool;
    public var moveTargetX: Float;
    public var moveTargetY: Float;
    public var moveTargetTime: Float;
    public var moveTargetReached: Bool;
    public var moveTargetReachedSignal: String;
    public var forcedNextAttack: en.mob.boss.giant.GHAction;
    public var bossRushModifiers: { var enabled: Bool; var idleTimeMultiplier: Float; var onLevelUpLockTimeMultiplier: Float; };
    public var body: h2d.Layers;
    public var jaws: HSprite;
    public var torso: HSprite;
    public var leftShoulder: HSprite;
    public var leftShoulderGlow: HSprite;
    public var rightShoulder: HSprite;
    public var rightShoulderGlow: HSprite;
    public var leftShoulderBack: HSprite;
    public var rightShoulderBack: HSprite;
    public var leftShoulderSlots: HSprite;
    public var rightShoulderSlots: HSprite;
    public var leftShoulderFx: HSprite;
    public var rightShoulderFx: HSprite;
    public var ruby: HSprite;
    public var rubyGlow: HSprite;
    public var moveSpeed: Float;
    public var time: Float;
    public var curHeadOffsetX: Float;
    public var curHeadOffsetY: Float;
    public var headOffsetTargetX: Float;
    public var headOffsetTargetY: Float;
    public var jawsOffsetX: Float;
    public var jawsOffsetY: Float;
    public var laughRate: Float;
    public var leftShoulderSlotPoints: Array<h2d.col.Point>;
    public var rightShoulderSlotPoints: Array<h2d.col.Point>;
    public var sbFxNormal: h2d.SpriteBatch;
    public var sbFxAdd: h2d.SpriteBatch;
    public var particlePool: ParticlePool;
    public var glowMaskShader: h3d.shader.AlphaMap;
    public var subSpritesAcquired: Bool;
    public var screamFx: Bool;
    public var torsoPoint: h2d.col.Point;
    public var leftShoulderPoint: h2d.col.Point;
    public var rightShoulderPoint: h2d.col.Point;
    public var leftEyePoint: h2d.col.Point;
    public var rightEyePoint: h2d.col.Point;
    public var combatZoneCXMin: Int;
    public var combatZoneCXMid: Int;
    public var combatZoneCXMax: Int;
    public var combatZoneCYMin: Int;
    public var combatZoneCYMax: Int;
    public var combatZoneCWid: Int;
    public var vx: tool.SmoothDamp.Ref;
    public var vy: tool.SmoothDamp.Ref;
    public var vr: tool.SmoothDamp.Ref;
    public var lvx: tool.SmoothDamp.Ref;
    public var rvx: tool.SmoothDamp.Ref;
    public var portalAng: Float;

    public function new(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int) {
        this.portalAng = 0.0;
        this.rvx = new tool.SmoothDamp.Ref(0.0);
        this.lvx = new tool.SmoothDamp.Ref(0.0);
        this.vr = new tool.SmoothDamp.Ref(0.0);
        this.vy = new tool.SmoothDamp.Ref(0.0);
        this.vx = new tool.SmoothDamp.Ref(0.0);
        super(lvl, x, y, "Giant", dmgTier, lifeTier);
        this.isAlwaysUpdated = true;
        this.radius = 48.0;
        super.disableAllPhysics();
        var hand: en.mob.boss.giant.Hand = new en.mob.boss.giant.Hand(this, false, dmgTier, lifeTier);
        hand.init();
        this.leftHand = hand;
        var hand2: en.mob.boss.giant.Hand = new en.mob.boss.giant.Hand(this, true, dmgTier, lifeTier);
        hand2.init();
        this.rightHand = hand2;
        var eye2: en.mob.boss.giant.Eye = new en.mob.boss.giant.Eye(this, dmgTier, lifeTier);
        eye2.init();
        this.eye = eye2;
        this.leftHand.lockAiS(99999.0);
        this.rightHand.lockAiS(99999.0);
        this.leftHand.collisionMode = CollisionMode.None;
        this.rightHand.collisionMode = CollisionMode.None;
        this.frict = 0.0;
        this.weakenedTime = 0.0;
        super.set_targetable(false);
        this.moveTargetReached = true;
        super.setPosCase(x, y + 16, 0.5, 1.0);
        this.setAffectS(5, 99999.0);
        super.setAffectResist(23, 1.0);
        super.setAffectResist(46, 1.0);
        super.setAffectResist(88, 1.0);
        super.setAffectResist(90, 1.0);
        super.setAffectResist(89, 1.0);
        super.setAffectResist(91, 1.0);
        super.setAffectResist(8, 1.0);
        super.setAffectResist(15, 1.0);
        super.setAffectResist(133, 1.0);
        super.setAffectResist(24, 1.0);
        this.bossRushModifiers = { enabled: false, idleTimeMultiplier: cast 1, onLevelUpLockTimeMultiplier: cast 1 };
    }

    public static function create(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int): en.mob.boss.Giant {
        var e: en.mob.boss.Giant = new en.mob.boss.Giant(lvl, x, y, dmgTier, lifeTier);
        e.init();
        return e;
    }

    public function get_idleX(): Int {
        return this.combatZoneCXMid * 24;
    }

    public function get_idleY(): Int {
        return (this.combatZoneCYMax - 7) * 24;
    }

    public function isOneHandGrounded(): Bool {
        return this.lastGroundedHand != null;
    }

    public override function initSpeechDeck(): Void {
        this.speechSfxDeck = new RandDeck(null);
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/npc_speech_giant1.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/npc_speech_giant2.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/npc_speech_giant3.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/npc_speech_giant4.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/npc_speech_giant5.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/npc_speech_giant6.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/npc_speech_giant7.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/npc_speech_giant8.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.shuffle();
    }

    public override function setAffectS(x: Int, sec: Float, val: Float = 0.0, ignoreResist: Null<Bool> = false): Void {
        super.setAffectS(x, sec, val, ignoreResist);
        if (x == 115) {
            for (hand in this.hands) {
                hand.setAffectS(x, sec, val, ignoreResist);
            }
        }
    }

    public override function canBeGrabbedByHomunculus(): Bool {
        return false;
    }

    public function moveTo(targetX: Float, targetY: Float, time: Float, signal: String, onlyHead: Bool = false): Void {
        this.moveTargetX = targetX;
        this.moveTargetY = targetY;
        this.moveTargetTime = time;
        this.moveTargetReached = false;
        this.moveTargetReachedSignal = signal;
    }

    public function moveToStep(): Void {
        var dt: Float = 0.03333333333333333;
        if (this.moveTargetReached) {
            return;
        }
        var var18: Float = (this.cx + this.xr) * 24.0;
        var var23: Float = (this.cy + this.yr) * 24.0;
        var moveTargetX2: Float = this.moveTargetX;
        if (Math.sqrt((var18 - moveTargetX2) * (var18 - moveTargetX2) + (var23 - this.moveTargetY) * (var23 - this.moveTargetY)) < 2.0) {
            this.moveTargetReached = true;
            if (this.moveTargetReachedSignal != null) {
                this.onMoveTargetReached(this.moveTargetReachedSignal);
                this.moveTargetReachedSignal = null;
            }
        } else {
            tool.SmoothDamp.update((this.cx + this.xr) * 24.0 / 24.0, this.moveTargetX / 24.0, this.vx, this.moveTargetTime, Math.POSITIVE_INFINITY, dt);
            tool.SmoothDamp.update((this.cy + this.yr) * 24.0 / 24.0, this.moveTargetY / 24.0, this.vy, this.moveTargetTime, Math.POSITIVE_INFINITY, dt);
            this.dx = this.vx.value / 30.0;
            this.dy = this.vy.value / 30.0;
            return;
        }
    }

    public override function canBeHitBy(by: Entity): Bool {
        return false;
    }

    public override function init(): Void {
        this.cacheCombatZone("combatZone");
        this.screamFx = true;
        this.disableDeathSplatter = true;
        this.torsoPoint = new h2d.col.Point();
        this.leftShoulderPoint = new h2d.col.Point();
        this.rightShoulderPoint = new h2d.col.Point();
        this.leftShoulderSlotPoints = [new h2d.col.Point(cast 96, cast 138), new h2d.col.Point(cast 73, cast 128), new h2d.col.Point(cast 52, cast 132)];
        this.rightShoulderSlotPoints = [new h2d.col.Point(cast 87, cast 138), new h2d.col.Point(cast 110, cast 128), new h2d.col.Point(cast 131, cast 132)];
        this.leftEyePoint = new h2d.col.Point();
        this.rightEyePoint = new h2d.col.Point();
        if (this._infos == null) {
            this._infos = Data.mob.byId.get(this.type);
        }
        this.moveSpeed = cast(this._infos.props.speed, Float);
        this.hands = [this.leftHand, this.rightHand];
        if (pr.Game.ME.isBossRush()) {
            pr.Game.ME.bossRush.registerBoss(this);
        }
        super.init();
        if (!super.isReady()) {
            for (hand in this.hands) {
                hand.setPosPixel(hand.get_idleX(), ((hand.giant.combatZoneCYMax : Int) - 1 + 1) * 24 + 144.0);
            }
        } else {
            HUD.ME.initBossBar(this.eye, null);
        }
        this.defeatAchievement = EAchievement.FIGHT_BEAT_GIANT;
        this.defeatFlawlessAchievement = EAchievement.FIGHT_BEAT_GIANT_NODAMAGE;
    }

    public override function setReady(): Void {
        super.setReady();
        for (hand in this.hands) {
            hand.unlockAi();
            hand.collisionMode = CollisionMode.Normal;
        }
        this.setAffectS(5, 99999.0);
        HUD.ME.initBossBar(this.eye, null);
    }

    public override function initSkills(): Void {
        super.initSkills();
        var inf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("laserVise");
        var atk: tool.skill.OldMobSkill = super.createOldMobSkill(inf);
        atk.dynOnChargeStart = () -> {
        this.leftEyeTargetX = this.combatZoneCXMin * 24;
        this.rightEyeTargetX = this.combatZoneCXMax * 24;
        atk.playChargeSfx(null, null);
        return;
    };
        atk.dynOnExecute = function(__lam0: Float): Void { __anon_29550(__ClosureCtx_14883.Ctx(inf, atk, this), __lam0); };
        atk.addSurroundingCircle(20.0);
    }

    public function isLasering(): Bool {
        return this.cd.fastCheck.exists(1077936128);
    }

    public override function onBossLevelUp(): Void {
        super.onBossLevelUp();
        var hand: en.mob.boss.giant.HandBase = null;
        for (hand_it in this.hands) {
            hand = hand_it;
            hand.resetAction();
            hand.idleTime = 99999.0;
        }
        var var10: Null<Float> = 0.5;
        var var11: Null<Float> = 0.2;
        if (var11 == null) {
            var11 = 0.1;
        }
        if (var10 == null) {
            var10 = 0.35;
        }
        this._level.fx.customMask(16777215, cast(var10, Float), 0.04, cast(var11, Float), cast(var11, Float) * 1.5, null);
        var var34: Float = (this.bossRushModifiers.enabled ? this.bossRushModifiers.onLevelUpLockTimeMultiplier : 1.0);
        var lockTime: Float = 2.0 * var34;
        super.lockAiS(lockTime);
        for (hand in this.hands) {
            hand.lockAiS(lockTime);
        }
        if (this.bossLevel == 2) {
            this.forcedNextAttack = en.mob.boss.giant.GHAction.GH_ShootGrid;
        } else {
            if (this.bossLevel == 3) {
                this.forcedNextAttack = en.mob.boss.giant.GHAction.GH_DoubleStomp;
            }
        }
        super.cleanDOT();
    }

    public function cacheCombatZone(id: String): Void {
        var var5: Room;
        if (this._level == null) {
            var5 = null;
        } else {
            var var7: LevelMap = (this._level == null ? null : this._level.map);
            var5 = var7.getRoomAt(this.cx, this.cy);
        }
        for (m in var5.getMarkersOfType("CustomSpot")) {
            if (m.customId == id) {
                var var21: Room;
                if (this._level == null) {
                    var21 = null;
                } else {
                    var var23: LevelMap = (this._level == null ? null : this._level.map);
                    var21 = var23.getRoomAt(this.cx, this.cy);
                }
                this.combatZoneCXMin = var21.x + m.cx;
                var var31: Room;
                if (this._level == null) {
                    var31 = null;
                } else {
                    var var33: LevelMap = (this._level == null ? null : this._level.map);
                    var31 = var33.getRoomAt(this.cx, this.cy);
                }
                this.combatZoneCYMin = var31.y + m.cy;
                this.combatZoneCXMax = this.combatZoneCXMin + m.width;
                this.combatZoneCYMax = this.combatZoneCYMin + m.height;
                this.combatZoneCWid = this.combatZoneCXMax - this.combatZoneCXMin;
                this.combatZoneCXMid = this.combatZoneCXMin + (this.combatZoneCWid >> 1);
                break;
            }
        }
    }

    public override function initGfx(): Void {
        var var19: User;
        var var154: User;
        var get11: SpriteLib;
        var var164: Null<Float>;
        var var166: Null<Float>;
        var spr2: h2d.Object<Dynamic>;
        var hSprite10: HSprite;
        var pivot2: SpritePivot;
        var get2: SpriteLib;
        var var183: Null<Float>;
        var var30: Null<Float>;
        var spr3: h2d.Object<Dynamic>;
        var hSprite11: HSprite;
        var pivot3: SpritePivot;
        var var136: h2d.col.IPoint;
        super.initGfx();
        super.set_easeSpritePos(true);
        this.time = 0.0;
        super.initSprite(Assets.lib.get("atlas/giant.atlas"), "headMiddle", 0.5, 0.75, null, null, null, null);
        this.spr.blendMode = h2d.BlendMode.Alpha;
        if (!this._level.game.get_isInSubMode()) {
            if (this._level == null) {
                var19 = null;
            } else {
                var19 = this._level.game.user;
            }
            var br_numActivated2: Int = var19.br_numActivated();
            if (br_numActivated2 == 4) {
                if (this._level == null) {
                    var154 = null;
                } else {
                    var154 = this._level.game.user;
                }
                if (!var154.itemMeta.hasPermanentItem("BossRune5")) {
                    get11 = Assets.lib.get("atlas/giant.atlas");
                    var164 = 0.5;
                    var166 = 0.75;
                    spr2 = this.spr;
                    if (var166 == null) {
                        var166 = 0.0;
                    }
                    if (var164 == null) {
                        var164 = 0.0;
                    }
                    hSprite10 = new HSprite(get11, "rubyLeft", 0, null);
                    if (spr2 != null) {
                        spr2.addChild(hSprite10);
                    }
                    pivot2 = hSprite10.pivot;
                    pivot2.centerFactorX = cast(var164, Float);
                    pivot2.centerFactorY = cast(var166, Float);
                    pivot2.usingFactor = true;
                    pivot2.isUndefined = false;
                    if (null != null) {
                        hSprite10.smooth = null;
                    }
                    this.ruby = hSprite10;
                    get2 = Assets.lib.get("atlas/giant.atlas");
                    var183 = 0.5;
                    var30 = 0.75;
                    spr3 = this.spr;
                    if (var30 == null) {
                        var30 = 0.0;
                    }
                    if (var183 == null) {
                        var183 = 0.0;
                    }
                    hSprite11 = new HSprite(get2, "rubyLeftAdd", 0, null);
                    if (spr3 != null) {
                        spr3.addChild(hSprite11);
                    }
                    pivot3 = hSprite11.pivot;
                    pivot3.centerFactorX = cast(var183, Float);
                    pivot3.centerFactorY = cast(var30, Float);
                    pivot3.usingFactor = true;
                    pivot3.isUndefined = false;
                    if (null != null) {
                        hSprite11.smooth = null;
                    }
                    this.rubyGlow = hSprite11;
                    this.rubyGlow.blendMode = h2d.BlendMode.Add;
                }
            }
        }
        var assetsFx2: SpriteLib = Assets.fx;
        if (assetsFx2.pages.length > 1) {
            throw "Cannot access tile when there is multiple pages";
        }
        this.particlePool = new ParticlePool(assetsFx2.pages[0], 2048, 30);
        var assetsFx3: SpriteLib = Assets.fx;
        if (assetsFx3.pages.length > 1) {
            throw "Cannot access tile when there is multiple pages";
        }
        this.sbFxNormal = new HSpriteBatch(assetsFx3.pages[0], null);
        this.sbFxNormal.hasRotationScale = true;
        var assetsFx: SpriteLib = Assets.fx;
        if (assetsFx.pages.length > 1) {
            throw "Cannot access tile when there is multiple pages";
        }
        this.sbFxAdd = new HSpriteBatch(assetsFx.pages[0], null);
        this.sbFxAdd.hasRotationScale = true;
        this.sbFxAdd.blendMode = h2d.BlendMode.Add;
        this.body = new h2d.Layers(null);
        this._level.scroller.addChildAt(this.body, Const.DP_ROOM_BACK);
        var get3: SpriteLib = Assets.lib.get("atlas/giant.atlas");
        var var231: Null<Int> = 0;
        var var233: Null<Float> = 0.5;
        var var235: Null<Float> = 0.75;
        if (var235 == null) {
            var235 = 0.0;
        }
        if (var233 == null) {
            var233 = 0.0;
        }
        if (var231 == null) {
            var231 = 0;
        }
        var hSprite12: HSprite = new HSprite(get3, "leftMouthSide", var231, null);
        if (null != null) {
            null.addChild(hSprite12);
        }
        var pivot4: SpritePivot = hSprite12.pivot;
        pivot4.centerFactorX = cast(var233, Float);
        pivot4.centerFactorY = cast(var235, Float);
        pivot4.usingFactor = true;
        pivot4.isUndefined = false;
        if (null != null) {
            hSprite12.smooth = null;
        }
        this.jaws = hSprite12;
        var get4: SpriteLib = Assets.lib.get("atlas/giant.atlas");
        var var255: Null<Float> = 0.5;
        var var257: Null<Float> = 0.25;
        if (var257 == null) {
            var257 = 0.0;
        }
        if (var255 == null) {
            var255 = 0.0;
        }
        var hSprite13: HSprite = new HSprite(get4, "body", 0, null);
        if (null != null) {
            null.addChild(hSprite13);
        }
        var pivot5: SpritePivot = hSprite13.pivot;
        pivot5.centerFactorX = cast(var255, Float);
        pivot5.centerFactorY = cast(var257, Float);
        pivot5.usingFactor = true;
        pivot5.isUndefined = false;
        if (null != null) {
            hSprite13.smooth = null;
        }
        this.torso = hSprite13;
        var get5: SpriteLib = Assets.lib.get("atlas/giant.atlas");
        var var277: Null<Float> = 0.66;
        var var52: Null<Float> = 0.5;
        if (var52 == null) {
            var52 = 0.0;
        }
        if (var277 == null) {
            var277 = 0.0;
        }
        var hSprite14: HSprite = new HSprite(get5, "leftShoulder", 0, null);
        if (null != null) {
            null.addChild(hSprite14);
        }
        var pivot6: SpritePivot = hSprite14.pivot;
        pivot6.centerFactorX = cast(var277, Float);
        pivot6.centerFactorY = cast(var52, Float);
        pivot6.usingFactor = true;
        pivot6.isUndefined = false;
        if (null != null) {
            hSprite14.smooth = null;
        }
        this.leftShoulder = hSprite14;
        var get6: SpriteLib = Assets.lib.get("atlas/giant.atlas");
        var var295: Null<Float> = 0.66;
        var var59: Null<Float> = 0.5;
        if (var59 == null) {
            var59 = 0.0;
        }
        if (var295 == null) {
            var295 = 0.0;
        }
        var hSprite: HSprite = new HSprite(get6, "leftShoulderBack", 0, null);
        if (null != null) {
            null.addChild(hSprite);
        }
        var pivot7: SpritePivot = hSprite.pivot;
        pivot7.centerFactorX = cast(var295, Float);
        pivot7.centerFactorY = cast(var59, Float);
        pivot7.usingFactor = true;
        pivot7.isUndefined = false;
        if (null != null) {
            hSprite.smooth = null;
        }
        this.leftShoulderBack = hSprite;
        var get7: SpriteLib = Assets.lib.get("atlas/giant.atlas");
        var var312: Null<Float> = 0.66;
        var var66: Null<Float> = 0.5;
        if (var66 == null) {
            var66 = 0.0;
        }
        if (var312 == null) {
            var312 = 0.0;
        }
        var hSprite2: HSprite = new HSprite(get7, "leftShoulderGlow", 0, null);
        if (null != null) {
            null.addChild(hSprite2);
        }
        var pivot8: SpritePivot = hSprite2.pivot;
        pivot8.centerFactorX = cast(var312, Float);
        pivot8.centerFactorY = cast(var66, Float);
        pivot8.usingFactor = true;
        pivot8.isUndefined = false;
        if (null != null) {
            hSprite2.smooth = null;
        }
        this.leftShoulderGlow = hSprite2;
        var get8: SpriteLib = Assets.lib.get("atlas/giant.atlas");
        var var329: Null<Float> = 0.33;
        var var73: Null<Float> = 0.5;
        if (var73 == null) {
            var73 = 0.0;
        }
        if (var329 == null) {
            var329 = 0.0;
        }
        var hSprite3: HSprite = new HSprite(get8, "rightShoulder", 0, null);
        if (null != null) {
            null.addChild(hSprite3);
        }
        var pivot9: SpritePivot = hSprite3.pivot;
        pivot9.centerFactorX = cast(var329, Float);
        pivot9.centerFactorY = cast(var73, Float);
        pivot9.usingFactor = true;
        pivot9.isUndefined = false;
        if (null != null) {
            hSprite3.smooth = null;
        }
        this.rightShoulder = hSprite3;
        var get9: SpriteLib = Assets.lib.get("atlas/giant.atlas");
        var var346: Null<Float> = 0.33;
        var var80: Null<Float> = 0.5;
        if (var80 == null) {
            var80 = 0.0;
        }
        if (var346 == null) {
            var346 = 0.0;
        }
        var hSprite4: HSprite = new HSprite(get9, "rightShoulderBack", 0, null);
        if (null != null) {
            null.addChild(hSprite4);
        }
        var pivot10: SpritePivot = hSprite4.pivot;
        pivot10.centerFactorX = cast(var346, Float);
        pivot10.centerFactorY = cast(var80, Float);
        pivot10.usingFactor = true;
        pivot10.isUndefined = false;
        if (null != null) {
            hSprite4.smooth = null;
        }
        this.rightShoulderBack = hSprite4;
        var get10: SpriteLib = Assets.lib.get("atlas/giant.atlas");
        var var363: Null<Float> = 0.33;
        var var87: Null<Float> = 0.5;
        if (var87 == null) {
            var87 = 0.0;
        }
        if (var363 == null) {
            var363 = 0.0;
        }
        var hSprite5: HSprite = new HSprite(get10, "rightShoulderGlow", 0, null);
        if (null != null) {
            null.addChild(hSprite5);
        }
        var pivot11: SpritePivot = hSprite5.pivot;
        pivot11.centerFactorX = cast(var363, Float);
        pivot11.centerFactorY = cast(var87, Float);
        pivot11.usingFactor = true;
        pivot11.isUndefined = false;
        if (null != null) {
            hSprite5.smooth = null;
        }
        this.rightShoulderGlow = hSprite5;
        var var377: Null<Float> = 0.66;
        var var94: Null<Float> = 0.5;
        if (var94 == null) {
            var94 = 0.0;
        }
        if (var377 == null) {
            var377 = 0.0;
        }
        var hSprite6: HSprite = new HSprite(Assets.gameElements, "empty", 0, null);
        if (null != null) {
            null.addChild(hSprite6);
        }
        var pivot12: SpritePivot = hSprite6.pivot;
        pivot12.centerFactorX = cast(var377, Float);
        pivot12.centerFactorY = cast(var94, Float);
        pivot12.usingFactor = true;
        pivot12.isUndefined = false;
        if (null != null) {
            hSprite6.smooth = null;
        }
        this.leftShoulderSlots = hSprite6;
        var var392: Null<Float> = 0.33;
        var var100: Null<Float> = 0.5;
        if (var100 == null) {
            var100 = 0.0;
        }
        if (var392 == null) {
            var392 = 0.0;
        }
        var hSprite7: HSprite = new HSprite(Assets.gameElements, "empty", 0, null);
        if (null != null) {
            null.addChild(hSprite7);
        }
        var pivot13: SpritePivot = hSprite7.pivot;
        pivot13.centerFactorX = cast(var392, Float);
        pivot13.centerFactorY = cast(var100, Float);
        pivot13.usingFactor = true;
        pivot13.isUndefined = false;
        if (null != null) {
            hSprite7.smooth = null;
        }
        this.rightShoulderSlots = hSprite7;
        var var408: Null<Float> = 0.66;
        var var106: Null<Float> = 0.5;
        if (var106 == null) {
            var106 = 0.0;
        }
        if (var408 == null) {
            var408 = 0.0;
        }
        var hSprite8: HSprite = new HSprite(Assets.gameElements, "empty", 0, null);
        if (null != null) {
            null.addChild(hSprite8);
        }
        var pivot14: SpritePivot = hSprite8.pivot;
        pivot14.centerFactorX = cast(var408, Float);
        pivot14.centerFactorY = cast(var106, Float);
        pivot14.usingFactor = true;
        pivot14.isUndefined = false;
        if (null != null) {
            hSprite8.smooth = null;
        }
        this.leftShoulderFx = hSprite8;
        var var424: Null<Float> = 0.33;
        var var112: Null<Float> = 0.5;
        if (var112 == null) {
            var112 = 0.0;
        }
        if (var424 == null) {
            var424 = 0.0;
        }
        var hSprite9: HSprite = new HSprite(Assets.gameElements, "empty", 0, null);
        if (null != null) {
            null.addChild(hSprite9);
        }
        var pivot15: SpritePivot = hSprite9.pivot;
        pivot15.centerFactorX = cast(var424, Float);
        pivot15.centerFactorY = cast(var112, Float);
        pivot15.usingFactor = true;
        pivot15.isUndefined = false;
        if (null != null) {
            hSprite9.smooth = null;
        }
        this.rightShoulderFx = hSprite9;
        this.leftShoulderFx.blendMode = h2d.BlendMode.Add;
        this.rightShoulderFx.blendMode = h2d.BlendMode.Add;
        this.body.addChildAt(this.leftShoulderBack, 2);
        this.body.addChildAt(this.rightShoulderBack, 2);
        this.body.addChildAt(this.torso, 4);
        this.body.addChildAt(this.jaws, 6);
        this.body.addChildAt(this.spr, 8);
        this.body.addChildAt(this.leftShoulder, 12);
        this.body.addChildAt(this.leftShoulderGlow, 12);
        this.body.addChildAt(this.leftShoulderSlots, 14);
        this.body.addChildAt(this.leftShoulderFx, 16);
        this.body.addChildAt(this.rightShoulder, 12);
        this.body.addChildAt(this.rightShoulderGlow, 12);
        this.body.addChildAt(this.rightShoulderSlots, 14);
        this.body.addChildAt(this.rightShoulderFx, 16);
        this.body.addChildAt(this.sbFxNormal, 30);
        this.body.addChildAt(this.sbFxAdd, 33);
        var colorsData: Array<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = [{ inner: 15554833, outer: 15026451 }];
        var glowShader: GlowKey = new GlowKey(colorsData);
        (cast this.leftShoulderGlow.addShader(glowShader) : GlowKey);
        (cast this.rightShoulderGlow.addShader(glowShader) : GlowKey);
        var t: h3d.mat.Texture = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("textures/impulse.png", hxd.res.Image); }) : hxd.res.Image).toTexture();
        t.set_wrap(h3d.mat.Wrap.Repeat);
        this.glowMaskShader = new h3d.shader.AlphaMap(t);
        var glowMaskShaderUvScale__: h3d.Vector = this.glowMaskShader.uvScale__;
        var leftShoulder2: HSprite = this.leftShoulder;
        if (!leftShoulder2.destroyed && leftShoulder2.lib != null && leftShoulder2.groupName != null && leftShoulder2.frameData != null) {
            var frameData2: FrameData = leftShoulder2.frameData;
            leftShoulder2.rawTile.setPosition(frameData2.x, frameData2.y);
            leftShoulder2.rawTile.setSize(frameData2.wid, frameData2.hei);
            var realX2: Float = frameData2.realX;
            var realY2: Float = frameData2.realY;
            var realWid2: Float = frameData2.realWid;
            var realHei2: Float = frameData2.realHei;
            var136 = new h2d.col.IPoint();
            if (!leftShoulder2.pivot.isUndefined && !leftShoulder2.pivot.usingFactor) {
                var136.x = -Std.int(leftShoulder2.pivot.coordX + realX2);
                var136.y = -Std.int(leftShoulder2.pivot.coordY + realY2);
            } else {
                if (!leftShoulder2.pivot.isUndefined && leftShoulder2.pivot.usingFactor) {
                    var136.x = -Std.int(realWid2 * leftShoulder2.pivot.centerFactorX + realX2);
                    var136.y = -Std.int(realHei2 * leftShoulder2.pivot.centerFactorY + realY2);
                }
            }
        } else {
            var rawTileWidth: Float = leftShoulder2.rawTile.width;
            var rawTileHeight: Float = leftShoulder2.rawTile.height;
            var136 = new h2d.col.IPoint();
            if (!leftShoulder2.pivot.isUndefined && !leftShoulder2.pivot.usingFactor) {
                var136.x = -Std.int(leftShoulder2.pivot.coordX);
                var136.y = -Std.int(leftShoulder2.pivot.coordY);
            } else {
                if (!leftShoulder2.pivot.isUndefined && leftShoulder2.pivot.usingFactor) {
                    var136.x = -Std.int(rawTileWidth * leftShoulder2.pivot.centerFactorX);
                    var136.y = -Std.int(rawTileHeight * leftShoulder2.pivot.centerFactorY);
                }
            }
        }
        leftShoulder2.rawTile.dx = var136.x;
        leftShoulder2.rawTile.dy = var136.y;
        glowMaskShaderUvScale__.x = 1.0;
        glowMaskShaderUvScale__.y = leftShoulder2.rawTile.height / t.height * 2.0;
        glowMaskShaderUvScale__.z = 0.0;
        glowMaskShaderUvScale__.w = 1.0;
        (cast this.leftShoulderGlow.addShader(this.glowMaskShader) : h3d.shader.AlphaMap);
        (cast this.rightShoulderGlow.addShader(this.glowMaskShader) : h3d.shader.AlphaMap);
        this.setGlowAlpha(0.0, false, 1);
        this.setGlowAlpha(0.0, true, 1);
        this.updateSuperCharges(false, this.leftSuperCharges, false);
        this.updateSuperCharges(true, this.rightSuperCharges, false);
        this.headOffsetTargetX = this.headOffsetTargetY = this.curHeadOffsetX = this.curHeadOffsetY = 0.0;
        this.jawsOffsetX = this.jawsOffsetY = 0.0;
        this.laughRate = 0.0;
    }

    public override function getMobSprites(): Array<h2d.Drawable> {
        return super.getMobSprites().concat([this.spr, this.jaws, this.torso, this.leftShoulder, this.rightShoulder, this.leftShoulderBack, this.rightShoulderBack, this.leftShoulderSlots, this.rightShoulderSlots]);
    }

    public function setGlowAlpha(v: Float, right: Bool, dir: Int): Void {
        this.impulseDir = dir;
        var shoulderGlow: HSprite = (right ? this.rightShoulderGlow : this.leftShoulderGlow);
        shoulderGlow.alpha = v;
        for (hand in this.hands) {
            if (hand.right == right) {
                hand.setGlowAlpha(v, dir);
            }
        }
    }

    public function interruptAllSkills(): Void {
        if (!this.initDone) {
            return;
        }
        super.interruptSkills();
        if (this.cd != null) {
            var cd2: tool.Cooldown = this.cd;
            cd2._unsetK(1077936128);
        }
        if (this.delayer != null) {
            this.delayer.cancelById("popAdds");
        }
    }

    public function applyLaser(fromX: Float, fromY: Float, toX: Float, dir: Int): Void {
        var toY: Int = this.combatZoneCYMax * 24;
        this._level.fx.giantLaserBeam(fromX, fromY, toX, toY, dir);
        var e: tool.Team.TeamIterator;
        if (this._team == null) {
            e = null;
        } else {
            var var44: tool.Team = this._team;
            e = var44.opponentsIterator.reset(var44);
        }
        while (e.hasNext()) {
            var e1: Entity = e.next();
            var var50: Float = (e1.cx + e1.xr) * 24.0;
            var var59: Float = (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5;
            var var66: Float = (fromX - toX) * (fromX - toX) + (fromY - toY) * (fromY - toY);
            var var74: Float;
            if (var66 == 0.0) {
                var74 = (var50 - fromX) * (var50 - fromX) + (var59 - fromY) * (var59 - fromY);
            } else {
                var var83: Float = ((var50 - fromX) * (toX - fromX) + (var59 - fromY) * (toY - fromY)) / var66;
                var var85: Float = (var83 < 0.0 ? 0.0 : (var83 > 1.0 ? 1.0 : var83));
                var var87: Float = fromX + var85 * (toX - fromX);
                var var90: Float = fromY + var85 * (toY - fromY);
                var74 = (var50 - var87) * (var50 - var87) + (var59 - var90) * (var59 - var90);
            }
            var d: Float;
            d = Math.sqrt(var74);
            if (d < 6.0) {
                e1.cancelVelocities();
                var gameHero: en.Hero = this._level.game.hero;
                var dist: Float = this.combatZoneCXMid * 24 - (gameHero.cx + gameHero.xr) * 24.0;
                dir = (dist > 0.0 ? 1 : -1);
                var strength: Float = Math.max(Math.abs(dist / 24.0), 2.0);
                e1.bump(dir * strength / 30.0 * 2.0, 0.0, null);
                if (e1.life > 0 && !e1.destroyed && e1.canBeHitBy(this) && !e1.cd._hasSetF(1654652928, e1.cd.baseFps, false)) {
                    var inf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; };
                    inf = super.getOldSkillInfos("laserVise");
                    var a: tool.atk.AttackData;
                    a = tool.atk.AttackUtils.createFromMob(this, inf.power, null);
                    tool.atk.AttackUtils.hit(a, e1);
                }
            }
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        this.time += super.get_tmod();
        if (this.lastGroundedHand != null) {
            this.weakenedTime += super.get_tmod() / 60.0;
        }
        if (this.cd.fastCheck.exists(1602224128)) {
            if (!this.cd._hasSetF(-1625292800, 0.05 * this.cd.baseFps, false)) {
                this.jawsOffsetX = (2.0 + Math.random() * 2.0) * (Std.random(2) * 2 - 1);
            }
            var rate: Float = this.cd._getRatio(1602224128);
            if (rate < 0.25) {
                this.jawsOffsetY = rate / 0.25 * (cast 24);
            } else {
                if (rate < 0.75) {
                    this.jawsOffsetY = cast 24;
                    var cd3: tool.Cooldown;
                    cd3 = this.cd;
                    var var123: Float;
                    var123 = 0.1 * this.cd.baseFps;
                    var var19: Bool;
                    if (cd3.fastCheck.exists(-1623195648)) {
                        var19 = true;
                    } else {
                        cd3._setF(-1623195648, var123, false);
                        var19 = false;
                    }
                    if (!var19 && this.screamFx) {
                        this._level.fx.giantScream((this.cx + this.xr) * 24.0 + this.curHeadOffsetX, (this.cy + this.yr) * 24.0 - this.hei * 0.5 + this.curHeadOffsetY + 72.0);
                    }
                } else {
                    this.jawsOffsetY = (1.0 - (rate - 0.75) / 0.25) * (cast 24);
                }
            }
        } else {
            if (this.lastSay != null && this.lastSay.cd.fastCheck.exists(817889280)) {
                var sayTime: Float;
                sayTime = this.lastSay.ftime / 60.0;
                var openRate: Float;
                openRate = sayTime / 0.1;
                if (openRate > 1.0) {
                    openRate = 1.0;
                }
                this.jawsOffsetX = 0.0;
                this.jawsOffsetY = openRate * 8.0 + 2.0 * Math.sin(sayTime * 8.0 * Math.PI) * openRate;
                var cd4: tool.Cooldown;
                cd4 = this.cd;
                cd4._setF(-1621098496, 0.2 * this.cd.baseFps, false);
            } else {
                if (this.cd.fastCheck.exists(-1621098496)) {
                    this.jawsOffsetX = 0.0;
                    this.jawsOffsetY = 8.0 * this.cd._getRatio(-1621098496);
                } else {
                    if (this.lastGroundedHand != null) {
                        var var241: Float;
                        var241 = this.weakenedTime / 0.2;
                        var var2243: Float;
                        var2243 = (var241 > 1.0 ? 1.0 : var241);
                        this.jawsOffsetX = 0.0;
                        this.jawsOffsetY = var2243 * 24.0;
                    } else {
                        this.jawsOffsetX = 0.0;
                        this.jawsOffsetY = 0.0;
                    }
                }
            }
        }
        var spr2: HSprite = this.spr;
        spr2.posChanged = true;
        spr2.x += this.curHeadOffsetX;
        var spr3: HSprite = this.spr;
        spr3.posChanged = true;
        spr3.y += this.curHeadOffsetY;
        var spr4: HSprite = this.spr;
        var var267: Float = spr4.y + Math.cos(pr.Game.ME.ftime * en.mob.boss.Giant.BREATHE_SPEED) * 2.0;
        spr4.posChanged = true;
        spr4.y = var267;
        var shoulderOffsetY: Float = Math.cos(pr.Game.ME.ftime * en.mob.boss.Giant.BREATHE_SPEED + 0.2) * 2.0 + Math.sin(this.laughRate) * 8.0;
        var jaws2: HSprite = this.jaws;
        var var288: Float = this.spr.x + this.jawsOffsetX;
        var var304: Float = this.spr.y + Math.cos(pr.Game.ME.ftime * en.mob.boss.Giant.BREATHE_SPEED + 0.1) * 2.0 + this.jawsOffsetY;
        jaws2.posChanged = true;
        jaws2.x = var288;
        jaws2.posChanged = true;
        jaws2.y = var304;
        var torso2: HSprite = this.torso;
        var var313: Float = this.spr.x - this.curHeadOffsetX * 0.3;
        var var334: Float = this.spr.y - this.curHeadOffsetY * 0.3 + shoulderOffsetY * 0.5 + Math.cos(pr.Game.ME.ftime * en.mob.boss.Giant.BREATHE_SPEED + 0.5) * 2.0;
        torso2.posChanged = true;
        torso2.x = var313;
        torso2.posChanged = true;
        torso2.y = var334;
        var torsoPoint2: h2d.col.Point = this.torsoPoint;
        torsoPoint2.x = this.torso.x;
        torsoPoint2.y = this.torso.y;
        var leftShoulderPoint2: h2d.col.Point = this.leftShoulderPoint;
        leftShoulderPoint2.x = this.torso.x - 150.0;
        leftShoulderPoint2.y = this.torso.y;
        var rightShoulderPoint2: h2d.col.Point = this.rightShoulderPoint;
        rightShoulderPoint2.x = this.torso.x + 150.0;
        rightShoulderPoint2.y = this.torso.y;
        var leftShoulder2: HSprite = this.leftShoulder;
        leftShoulder2.posChanged = true;
        leftShoulder2.x = this.leftShoulderPoint.x;
        leftShoulder2.posChanged = true;
        leftShoulder2.y = this.leftShoulderPoint.y + shoulderOffsetY;
        var rightShoulder2: HSprite = this.rightShoulder;
        rightShoulder2.posChanged = true;
        rightShoulder2.x = this.rightShoulderPoint.x;
        rightShoulder2.posChanged = true;
        rightShoulder2.y = this.rightShoulderPoint.y + shoulderOffsetY;
        var leftShoulder3: HSprite = this.leftShoulder;
        var max2: Float = Math.max(this.leftHand.arm.upper.rotation - 0.25 * Math.PI, 0.0);
        leftShoulder3.posChanged = true;
        leftShoulder3.rotation = max2;
        var rightShoulder3: HSprite = this.rightShoulder;
        var min2: Float = Math.min(this.rightHand.arm.upper.rotation + 0.28 * Math.PI, 0.0);
        rightShoulder3.posChanged = true;
        rightShoulder3.rotation = min2;
        var leftShoulderBack2: HSprite = this.leftShoulderBack;
        leftShoulderBack2.posChanged = true;
        leftShoulderBack2.x = this.leftShoulder.x;
        leftShoulderBack2.posChanged = true;
        leftShoulderBack2.y = this.leftShoulder.y;
        var leftShoulderBack3: HSprite = this.leftShoulderBack;
        leftShoulderBack3.posChanged = true;
        leftShoulderBack3.rotation = this.leftShoulder.rotation;
        var rightShoulderBack2: HSprite = this.rightShoulderBack;
        rightShoulderBack2.posChanged = true;
        rightShoulderBack2.x = this.rightShoulder.x;
        rightShoulderBack2.posChanged = true;
        rightShoulderBack2.y = this.rightShoulder.y;
        var rightShoulderBack3: HSprite = this.rightShoulderBack;
        rightShoulderBack3.posChanged = true;
        rightShoulderBack3.rotation = this.rightShoulder.rotation;
        var leftShoulderSlots2: HSprite = this.leftShoulderSlots;
        leftShoulderSlots2.posChanged = true;
        leftShoulderSlots2.x = this.leftShoulder.x;
        leftShoulderSlots2.posChanged = true;
        leftShoulderSlots2.y = this.leftShoulder.y;
        var leftShoulderSlots3: HSprite = this.leftShoulderSlots;
        leftShoulderSlots3.posChanged = true;
        leftShoulderSlots3.rotation = this.leftShoulder.rotation;
        var rightShoulderSlots2: HSprite = this.rightShoulderSlots;
        rightShoulderSlots2.posChanged = true;
        rightShoulderSlots2.x = this.rightShoulder.x;
        rightShoulderSlots2.posChanged = true;
        rightShoulderSlots2.y = this.rightShoulder.y;
        var rightShoulderSlots3: HSprite = this.rightShoulderSlots;
        rightShoulderSlots3.posChanged = true;
        rightShoulderSlots3.rotation = this.rightShoulder.rotation;
        var leftShoulderFx2: HSprite = this.leftShoulderFx;
        leftShoulderFx2.posChanged = true;
        leftShoulderFx2.x = this.leftShoulder.x;
        leftShoulderFx2.posChanged = true;
        leftShoulderFx2.y = this.leftShoulder.y;
        var leftShoulderFx3: HSprite = this.leftShoulderFx;
        leftShoulderFx3.posChanged = true;
        leftShoulderFx3.rotation = this.leftShoulder.rotation;
        var rightShoulderFx2: HSprite = this.rightShoulderFx;
        rightShoulderFx2.posChanged = true;
        rightShoulderFx2.x = this.rightShoulder.x;
        rightShoulderFx2.posChanged = true;
        rightShoulderFx2.y = this.rightShoulder.y;
        var rightShoulderFx3: HSprite = this.rightShoulderFx;
        rightShoulderFx3.posChanged = true;
        rightShoulderFx3.rotation = this.rightShoulder.rotation;
        var leftShoulderGlow2: HSprite = this.leftShoulderGlow;
        leftShoulderGlow2.posChanged = true;
        leftShoulderGlow2.x = this.leftShoulder.x;
        leftShoulderGlow2.posChanged = true;
        leftShoulderGlow2.y = this.leftShoulder.y;
        var leftShoulderGlow3: HSprite = this.leftShoulderGlow;
        leftShoulderGlow3.posChanged = true;
        leftShoulderGlow3.rotation = this.leftShoulder.rotation;
        var rightShoulderGlow2: HSprite = this.rightShoulderGlow;
        rightShoulderGlow2.posChanged = true;
        rightShoulderGlow2.x = this.rightShoulder.x;
        rightShoulderGlow2.posChanged = true;
        rightShoulderGlow2.y = this.rightShoulder.y;
        var rightShoulderGlow3: HSprite = this.rightShoulderGlow;
        rightShoulderGlow3.posChanged = true;
        rightShoulderGlow3.rotation = this.rightShoulder.rotation;
        var var491: Float = Math.cos(pr.Game.ME.ftime * en.mob.boss.Giant.BREATHE_SPEED + 0.3);
        this.leftShoulderFx.alpha = 0.7 + (var491 + 1.0) * 0.5 * 0.3;
        var var509: Float = Math.cos(pr.Game.ME.ftime * en.mob.boss.Giant.BREATHE_SPEED + 0.4);
        this.rightShoulderFx.alpha = 0.7 + (var509 + 1.0) * 0.5 * 0.3;
        var var519: Int = this.bossLevel - 1;
        var var9100: Int = (var519 > 2 ? 2 : var519);
        if (!this._level.game.hasCinematic()) {
            var gameHero: en.Hero = this._level.game.hero;
            var heroSide: Bool = (gameHero.cx + gameHero.xr) * 24.0 > (this.cx + this.xr) * 24.0;
            if (heroSide == this.lastHeroSide) {
                this.stableHeroTime += super.get_tmod() / 60.0;
            } else {
                this.stableHeroTime = 0.0;
            }
            if (this.lastGroundedHand != null) {
                var cd5: tool.Cooldown;
                cd5 = this.cd;
                cd5._setF(-1619001344, this.cd.baseFps, false);
            }
            if (this.cd.fastCheck.exists(-1619001344) && this.lastGroundedHand != null) {
                this.jaws.set_visible(true);
                if ((this.lastGroundedHand.cx + this.lastGroundedHand.xr) * 24.0 < this.weakenedX) {
                    var spr5: HSprite;
                    spr5 = this.spr;
                                        spr5.set(null, "leftHeadSide", var9100);
                    var jaws3: HSprite;
                    jaws3 = this.jaws;
                                        jaws3.set(null, "leftMouthSide", var9100);
                } else {
                    var spr6: HSprite;
                    spr6 = this.spr;
                                        spr6.set(null, "rightHeadSide", var9100);
                    var jaws4: HSprite;
                    jaws4 = this.jaws;
                                        jaws4.set(null, "rightMouthSide", var9100);
                }
            } else {
                if (this.cd.fastCheck.exists(1077936128)) {
                    this.jaws.set_visible(false);
                    var spr7: HSprite;
                    spr7 = this.spr;
                                        spr7.set(null, "headMiddle", var9100);
                } else {
                    if (this.stableHeroTime > 0.2) {
                        if (this.stableHeroTime < 0.3 && this.stableHeroSide != heroSide) {
                            var spr8: HSprite;
                            spr8 = this.spr;
                                                        spr8.set(null, "headMiddle", var9100);
                            var jaws5: HSprite;
                            jaws5 = this.jaws;
                                                        jaws5.set(null, "rightMouthSide", var9100);
                            this.jaws.set_visible(false);
                        } else {
                            this.jaws.set_visible(true);
                            if (heroSide) {
                                var spr9: HSprite;
                                spr9 = this.spr;
                                                                spr9.set(null, "rightHeadSide", var9100);
                                var jaws6: HSprite;
                                jaws6 = this.jaws;
                                                                jaws6.set(null, "rightMouthSide", var9100);
                            } else {
                                var spr10: HSprite;
                                spr10 = this.spr;
                                                                spr10.set(null, "leftHeadSide", var9100);
                                var jaws7: HSprite;
                                jaws7 = this.jaws;
                                                                jaws7.set(null, "leftMouthSide", var9100);
                            }
                            this.stableHeroSide = heroSide;
                        }
                    }
                }
            }
            this.lastHeroSide = heroSide;
        } else {
            var jaws8: HSprite = this.jaws;
                        jaws8.set(null, "leftMouthSide", var9100);
            this.jaws.set_visible(true);
        }
        if (this.ruby != null) {
            if (this.spr.groupName == "rightHeadSide") {
                var ruby2: HSprite;
                ruby2 = this.ruby;
                                ruby2.set(null, "rubyRight");
                var rubyGlow2: HSprite;
                rubyGlow2 = this.rubyGlow;
                                rubyGlow2.set(null, "rubyRightAdd");
            } else {
                if (this.spr.groupName == "headMiddle") {
                    var ruby3: HSprite;
                    ruby3 = this.ruby;
                                        ruby3.set(null, "rubyMiddle");
                    var rubyGlow3: HSprite;
                    rubyGlow3 = this.rubyGlow;
                                        rubyGlow3.set(null, "rubyMiddleAdd");
                } else {
                    var ruby4: HSprite;
                    ruby4 = this.ruby;
                                        ruby4.set(null, "rubyLeft");
                    var rubyGlow4: HSprite;
                    rubyGlow4 = this.rubyGlow;
                                        rubyGlow4.set(null, "rubyLeftAdd");
                }
            }
        }
        var leftEyePoint2: h2d.col.Point = this.leftEyePoint;
        leftEyePoint2.x = this.spr.x - 24.0;
        leftEyePoint2.y = this.spr.y - 24.0;
        var rightEyePoint2: h2d.col.Point = this.rightEyePoint;
        rightEyePoint2.x = this.spr.x + 24.0;
        rightEyePoint2.y = this.spr.y - 24.0;
        var length2: Int = (this._level.entitiesByClass.get(23388) : Array<Dynamic>).length;
        if (length2 > 0 && this.cd.fastCheck.exists(-1633681408)) {
            this._level.fx.giantRumble(this._level.lDisp.biomeFxColor);
        }
        this.particlePool.update(super.get_tmod() * 0.5, null);
        var glowMaskShaderUvDelta__: h3d.Vector = this.glowMaskShader.uvDelta__;
        glowMaskShaderUvDelta__.x = 0.0;
        glowMaskShaderUvDelta__.y = this.time * 0.015;
        glowMaskShaderUvDelta__.z = 0.0;
        glowMaskShaderUvDelta__.w = 1.0;
        var glowMaskShaderUvScale__: h3d.Vector = this.glowMaskShader.uvScale__;
        glowMaskShaderUvScale__.x = 0.0;
        glowMaskShaderUvScale__.y = this.impulseDir;
        glowMaskShaderUvScale__.z = 0.0;
        glowMaskShaderUvScale__.w = 1.0;
        if (super.isChargingSkill("laserVise")) {
            var chargingOldSkill: OldSkill = super.getChargingOldSkill();
            var r: Float;
            if (chargingOldSkill.chargeF <= 0.01) {
                r = 1.0;
            } else {
                var var2174: Float;
                var2174 = 1.0 - chargingOldSkill.chargeF / (chargingOldSkill.chargeMaxF * chargingOldSkill.chargeMul);
                r = (var2174 < 0.0 ? 0.0 : (var2174 > 1.0 ? 1.0 : var2174));
            }
            var toY: Int = this.combatZoneCYMax * 24;
            if (!this.cd._hasSetF(1656750080, 0.03 * this.cd.baseFps, false)) {
                this._level.fx.chargeGiantEye(r, this.leftEyePoint.x, this.leftEyePoint.y, 15229200);
                this._level.fx.chargeGiantEye(r, this.rightEyePoint.x, this.rightEyePoint.y, 15229200);
                this._level.fx.warnGiantLaserBeam(r, this.leftEyePoint.x, this.leftEyePoint.y, this.leftEyeTargetX, toY, 15229200);
                this._level.fx.warnGiantLaserBeam(r, this.rightEyePoint.x, this.rightEyePoint.y, this.rightEyeTargetX, toY, 15229200);
            }
        }
    }

    public function createStalactite(x: Float, y: Float): Void {
        if (!this._level.game.hasCinematic() && this.life > 0 && !this.destroyed) {
            var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(this, 10, null);
            atk.addTag(19);
            var bu: en.bu.Stalactite = new en.bu.Stalactite(this, atk);
            bu.init();
            var audioTmp1 = this._level.lAudio;
            var loaderTmp1 = hxd.Res.get_loader();
            audioTmp1.playEventOn((cast loaderTmp1.loadCache("sfx/enm/enm_giant_stalactite.wav", hxd.res.Sound) : hxd.res.Sound), this, null, null, null);
            bu.initOrigin(x, y);
            return;
        }
    }

    public function createStalactiteWave(): Void {
        var NOISE_FREQS: Array<Float> = [1.0, 2.0, 4.0, 8.0, 16.0, 32.0];
        var NOISE_WEIGHTS: Array<Float> = [0.2, 0.5, 1.0, 0.7, 0.5, 0.4];
        var wid: Int = this.combatZoneCXMax - this.combatZoneCXMin >> 1;
        var rmap: RandMap = new RandMap(wid, NOISE_FREQS, NOISE_WEIGHTS, null);
        var v: Float;
        for (i in 0...wid) {
            v = rmap.data[i];
            var var19: (Void -> Void);
            var19 = () -> __anon_29555(__ClosureCtx_12071.Ctx(this.createStalactite, this.combatZoneCXMin * 24 + i * 2 * 24, this.combatZoneCYMin * 24));
            this.delayer.addS(null, var19, v * 2.0);
        }
        rmap.shuffle();
        for (i in 0...wid) {
            v = rmap.data[i];
            var var127: (Void -> Void);
            var127 = () -> __anon_29556(__ClosureCtx_12071.Ctx(this.createStalactite, this.combatZoneCXMin * 24 + i * 2 * 24, this.combatZoneCYMin * 24));
            this.delayer.addS(null, var127, 3.0 + v * 2.0);
        }
        var cd2: tool.Cooldown = this.cd;
        cd2._setF(-1633681408, 3.0 * this.cd.baseFps, false);
        var oldSkill: OldSkill = super.getOldSkill("laserVise");
        var secToFrames2: Float = oldSkill.secToFrames(10.0);
        oldSkill.coolDownF = secToFrames2;
        oldSkill.onSetCooldown(secToFrames2);
    }

    public override function canReceiveAttack(a: tool.atk.AttackData): Bool {
        return false;
    }

    public override function onLeaveMap(): Void {
    }

    public function onHandGrounded(hand: en.mob.boss.giant.Hand): Void {
        this.lastGroundedHand = hand;
        if (this.lastGroundedHand == null) {
            this.weakenedTime = 0.0;
        }
        this.interruptAllSkills();
        var lastGroundedHand3: en.mob.boss.giant.Hand = this.lastGroundedHand;
        var lastGroundedHand2: en.mob.boss.giant.Hand = this.lastGroundedHand;
        this.weakenedX = (lastGroundedHand3.cx + lastGroundedHand3.xr) * 24.0 + 96 * ((lastGroundedHand2.cx + lastGroundedHand2.xr) * 24.0 - (this.cx + this.xr) * 24.0 > 0.0 ? -1 : 1);
        this.moveTo(this.weakenedX, this.get_idleY() + 24, 0.1, "weakPosition");
    }

    public function onHandRecover(hand: en.mob.boss.giant.Hand): Void {
        if (this.leftHand.curAction != en.mob.boss.giant.GHAction.GH_Grounded && this.rightHand.curAction != en.mob.boss.giant.GHAction.GH_Grounded) {
            this.lastGroundedHand = null;
            this.eye.popIn();
            this.moveTo(this.get_idleX(), this.get_idleY(), 0.25, null);
        }
    }

    public function handSecondActionDeck(): Bool {
        return this.bossLevel >= 3;
    }

    public function hasLaserVise(): Bool {
        if (this.bossLevel > 1) {
            return !this.bossRushModifiers.enabled;
        }
        return false;
    }

    public override function fixedUpdate(): Void {
        this.moveToStep();
        if (this.onDirChange != null && this.dir != 1) {
            this.onDirChange(1);
        }
        this.dir = 1;
        var curHeadOffsetX2: Float = this.curHeadOffsetX;
        var var23: Float = (this.headOffsetTargetX - this.curHeadOffsetX) * 0.2;
        this.curHeadOffsetX = curHeadOffsetX2 + var23;
        var curHeadOffsetY2: Float = this.curHeadOffsetY;
        var var30: Float = (this.headOffsetTargetY - this.curHeadOffsetY) * 0.2;
        this.curHeadOffsetY = curHeadOffsetY2 + var30;
        super.fixedUpdate();
        if (this.cd.fastCheck.exists(1077936128)) {
            var inf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("laserVise");
            var dt: Float = 0.03333333333333333;
            var leftEyeTargetX2: Float = this.leftEyeTargetX;
            this.leftEyeTargetX = tool.SmoothDamp.update(leftEyeTargetX2, this.leftEyePoint.x, this.lvx, cast(inf.props.duration, Float) / 3.0, Math.POSITIVE_INFINITY, dt);
            var rightEyeTargetX2: Float = this.rightEyeTargetX;
            this.rightEyeTargetX = tool.SmoothDamp.update(rightEyeTargetX2, this.rightEyePoint.x, this.rvx, cast(inf.props.duration, Float) / 3.0, Math.POSITIVE_INFINITY, dt);
            this.applyLaser(this.leftEyePoint.x, this.leftEyePoint.y, this.leftEyeTargetX, 1);
            this.applyLaser(this.rightEyePoint.x, this.rightEyePoint.y, this.rightEyeTargetX, -1);
        }
    }

    public function onMoveTargetReached(signal: String): Void {
        if (signal == "weakPosition" && !this.eye.poppedOut) {
            var lastGroundedHand2: en.mob.boss.giant.Hand = this.lastGroundedHand;
            this.eye.popOut((this.cx + this.xr) * 24.0 < (lastGroundedHand2.cx + lastGroundedHand2.xr) * 24.0);
        }
    }

    public override function onScream(): Void {
        super.onScream();
        this._level.viewport.shakeS(3.0, 3.0, 3.0);
        var cd2: tool.Cooldown = this.cd;
        cd2._setF(1602224128, 2.0 * this.cd.baseFps, false);
        var audioTmp2 = this._level.lAudio;
        var loaderTmp2 = hxd.Res.get_loader();
        audioTmp2.playEvent((cast loaderTmp2.loadCache("sfx/cine/rtc_giant_shout.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null);
        if (!this._level.game.hasCinematic()) {
            var viewport2: Viewport = this._level.viewport;
            var tw2: Tweenie = viewport2.tw;
            tw2.create_(function(): Dynamic {
                return viewport2.zoom;
            }, function(var1: Dynamic): Void {
                viewport2.set_zoom(cast(var1, Float));
            }, null, 1.1, null, 1500.0).update(viewport2.updateSizes);
            var cd3: tool.Cooldown = this.cd;
            cd3._setF(1837105152, 0.5 * this.cd.baseFps, false);
        }
    }

    public override function onCooldownEnd(k: String, idx: Int): Void {
        super.onCooldownEnd(k, idx);
        switch (k) {
            case "screamBump":
                var var42: Int = 0;
                var var11: Array<en.Hero> = pr.Level.inlineL41(this._level.entitiesByClass, 60929);
                while (true) {
                    if (var42 >= var11.length) {
                        break;
                    }
                    var h: en.Hero;
                    h = var11[var42];
                    var42++;
                    h.cancelVelocities();
                    h.setAffectS(8, 1.0);
                }
            case "screaming":
                if (!this._level.game.hasCinematic()) {
                    var viewport2: Viewport;
                    viewport2 = this._level.viewport;
                    var tw2: Tweenie;
                    tw2 = viewport2.tw;
                    

                    
                    
                    

                    

                    tw2.create_(function(): Dynamic { return viewport2.zoom; }, function(var1: Dynamic): Void { viewport2.set_zoom(cast(var1, Float)); }, null, 1.0, null, 500.0).update(viewport2.updateSizes);
                }
        }
    }

    public override function preUpdate(): Void {
        super.preUpdate();
        if (!this.subSpritesAcquired) {
            for (hand in this.hands) {
                hand.addToBody(this.body);
            }
            this.body.addChildAt(this.eye.nerve, 36);
            this.body.addChildAt(this.eye.spr, 36);
            this.subSpritesAcquired = true;
        }
        if (this.aTarget == null) {
            super.setNemesisTarget(this._level.game.hero);
        }
    }

    public function laserVise(): Void {
        var oldSkill: OldSkill = super.getOldSkill("laserVise");
        if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
            throw "Not a OldMobSkill: " + "laserVise";
        }
        Std.downcast(oldSkill, tool.skill.OldMobSkill).prepareOnOwnerTarget(null, null);
    }

    public function fxBulletPortal(x: Float, y: Float, radius: Float, dir: Int, c: Int): Void {
        var s: Float = radius / 24.0;
        this.portalAng += super.get_tmod() * 0.2;
        var n: Int = 20 + Std.random(5);
        var i: Int;
        var p: HParticle;
        for (i in 0...n) {
            var a: Float;
            a = this.portalAng + 6.28 * i / n + Math.random() * 0.1 * (Std.random(2) * 2 - 1);
            var d: Float;
            d = radius * (0.7 + Math.random() * 0.30000000000000004);
            var assetsFxTile: tool.FxTileCache;
            assetsFxTile = Assets.fxTile;
            var var25: Array<Dynamic>;
            var25 = assetsFxTile._fxDirt;
            p = this.particlePool.alloc(this.sbFxAdd, assetsFxTile._fxDirt[Std.random(assetsFxTile._fxDirt.length)], x + Math.cos(a) * d * 0.5 + Math.random() * 3.0 * (Std.random(2) * 2 - 1), y + Math.sin(a) * d + Math.random() * 3.0 * (Std.random(2) * 2 - 1), false, null, null);
            var var111: Float;
            var111 = 0.25 + Math.random() * 0.55;
            var var118: Float;
            var118 = Std.random(2) * 2 - 1;
            p.scaleX = p.scaleY = var111 * var118 * s;
            var var125: Float;
            var125 = 16777215 >>> 16;
            var var130: Float;
            var130 = (((c >>> 16)) - var125) * 1.0;
            var var131: Float;
            var131 = var125 + var130;
            p.r = Std.int((var125 + var130 > 0.0 ? var131 + 0.5 : (var131 < 0.0 ? var131 - 0.5 : 0.0))) / 255.0;
            var var145: Float;
            var145 = 16777215 >>> 8 & 255;
            var var152: Float;
            var152 = var145 + (((c >>> 8 & 255)) - var145) * 1.0;
            p.g = Std.int((var152 > 0.0 ? var152 + 0.5 : (var152 < 0.0 ? var152 - 0.5 : 0.0))) / 255.0;
            var var164: Float;
            var164 = 16777215 & 255;
            var var168: Float;
            var168 = (((c & 255 : UInt)) - var164) * 1.0;
            var var169: Float;
            var169 = var164 + var168;
            p.b = Std.int((var164 + var168 > 0.0 ? var169 + 0.5 : (var169 < 0.0 ? var169 - 0.5 : 0.0))) / 255.0;
            var var182: Float;
            var182 = 0.85 + Math.random() * 0.15000000000000002;
            if (var182 < p.a) {
                p.a = var182;
            }
            p.maxAlpha = var182;
            var var189: Float;
            var189 = a + 1.57 + 0.7 * dir;
            var var195: Float;
            var195 = (1.0 + Math.random()) * s * dir;
            p.moveAng(var189, var195);
            p.dr = (0.07 + Math.random() * 0.03) * dir;
            p.alphaFlicker = 0.6;
            p.rotation = a + 1.57;
            p.scaleMul = 0.9;
            p.frictX = p.frictY = 0.96;
            p.set_lifeS(0.1 + Math.random() * 0.15);
        }
        n = 4;
        var i1: Int = 0;
        while (i1 < n) {
            i1++;
            var assetsFxTile2: tool.FxTileCache = Assets.fxTile;
            var particlePool2: ParticlePool = this.particlePool;
            var sbFxNormal2: h2d.SpriteBatch = this.sbFxNormal;
            var var222: Array<Dynamic> = assetsFxTile2._fxSmokeWhite;
            var var223: Array<Dynamic> = assetsFxTile2._fxSmokeWhite;
            var random2: Int = Std.random(assetsFxTile2._fxSmokeWhite.length);
            p = particlePool2.alloc(sbFxNormal2, var222[random2], x + radius * 0.5 * (Math.random() * 0.2) * 0.5, y + radius * (Math.random() * 0.2), false, null, null);
            var var252: Float = 0.7 + Math.random() * 0.30000000000000004;
            var var255: Float = ((c >>> 16 : UInt));
            var var262: Float = var255 + ((0 >>> 16) - var255) * var252;
            var var267: Float = ((c >>> 8 & 255 : UInt));
            var var276: Float = var267 + ((0 >>> 8 & 255) - var267) * var252;
            var var279: Float = (c & 255 : UInt);
            var var286: Float = var279 + ((0 & 255) - var279) * var252;
            var var309: Int = Std.int((var262 > 0.0 ? var262 + 0.5 : (var262 < 0.0 ? var262 - 0.5 : 0.0))) << 16 | Std.int((var276 > 0.0 ? var276 + 0.5 : (var276 < 0.0 ? var276 - 0.5 : 0.0))) << 8 | Std.int((var286 > 0.0 ? var286 + 0.5 : (var286 < 0.0 ? var286 - 0.5 : 0.0)));
            var var314: Float = 16777215 >>> 16;
            var var317: Float = ((var309 >>> 16 : UInt));
            var var320: Float = var314 + (var317 - var314) * 1.0;
            p.r = Std.int((var314 + (var317 - var314) * 1.0 > 0.0 ? var320 + 0.5 : (var320 < 0.0 ? var320 - 0.5 : 0.0))) / 255.0;
            var var334: Float = 16777215 >>> 8 & 255;
            var var43: Float = ((var309 >>> 8 & 255 : UInt));
            var var341: Float = var334 + (var43 - var334) * 1.0;
            p.g = Std.int((var334 + (var43 - var334) * 1.0 > 0.0 ? var341 + 0.5 : (var341 < 0.0 ? var341 - 0.5 : 0.0))) / 255.0;
            var var353: Float = 16777215 & 255;
            var var45: Float = (var309 & 255 : UInt);
            var var358: Float = var353 + (var45 - var353) * 1.0;
            p.b = Std.int((var353 + (var45 - var353) * 1.0 > 0.0 ? var358 + 0.5 : (var358 < 0.0 ? var358 - 0.5 : 0.0))) / 255.0;
            p.setFadeS(0.8 + Math.random() * 0.19999999999999996, 0.2, 0.2);
            p.alphaFlicker = 0.3;
            var var380: Float = (0.6 + Math.random() * 0.20000000000000007) * radius;
            var pT: h2d.Tile = p.t;
            p.scaleX = var380 / p.t.width;
            var var391: Float = (0.6 + Math.random() * 0.20000000000000007) * 2.0 * radius;
            var pT2: h2d.Tile = p.t;
            p.scaleY = var391 / p.t.height;
            p.rotation = Math.random() * 0.5 * (Std.random(2) * 2 - 1);
            p.ds = Math.random() * 0.02 * (Std.random(2) * 2 - 1);
            p.set_lifeS(0.3);
        }
        n = 4;
        i = 0;
        while (i < n) {
            i++;
            var assetsFxTile3: tool.FxTileCache = Assets.fxTile;
            var particlePool3: ParticlePool = this.particlePool;
            var sbFxNormal3: h2d.SpriteBatch = this.sbFxNormal;
            var var425: Array<Dynamic> = assetsFxTile3._fxSmokeWhite;
            var var426: Array<Dynamic> = assetsFxTile3._fxSmokeWhite;
            var random3: Int = Std.random(assetsFxTile3._fxSmokeWhite.length);
            p = particlePool3.alloc(sbFxNormal3, var425[random3], x + radius * (Math.random() * 0.2) * 0.5, y + radius * (Math.random() * 0.2), false, null, null);
            var var454: Float = 0.7 + Math.random() * 0.30000000000000004;
            var var457: Float = ((c >>> 16 : UInt));
            var var464: Float = var457 + ((0 >>> 16) - var457) * var454;
            var var469: Float = ((c >>> 8 & 255 : UInt));
            var var478: Float = var469 + ((0 >>> 8 & 255) - var469) * var454;
            var var481: Float = (c & 255 : UInt);
            var var488: Float = var481 + ((0 & 255) - var481) * var454;
            var var511: Int = Std.int((var464 > 0.0 ? var464 + 0.5 : (var464 < 0.0 ? var464 - 0.5 : 0.0))) << 16 | Std.int((var478 > 0.0 ? var478 + 0.5 : (var478 < 0.0 ? var478 - 0.5 : 0.0))) << 8 | Std.int((var488 > 0.0 ? var488 + 0.5 : (var488 < 0.0 ? var488 - 0.5 : 0.0)));
            var var516: Float = 16777215 >>> 16;
            var var519: Float = ((var511 >>> 16 : UInt));
            var var522: Float = var516 + (var519 - var516) * 1.0;
            p.r = Std.int((var516 + (var519 - var516) * 1.0 > 0.0 ? var522 + 0.5 : (var522 < 0.0 ? var522 - 0.5 : 0.0))) / 255.0;
            var var537: Float = 16777215 >>> 8 & 255;
            var var542: Float = ((var511 >>> 8 & 255 : UInt));
            var var545: Float = var537 + (var542 - var537) * 1.0;
            p.g = Std.int((var537 + (var542 - var537) * 1.0 > 0.0 ? var545 + 0.5 : (var545 < 0.0 ? var545 - 0.5 : 0.0))) / 255.0;
            var var558: Float = 16777215 & 255;
            var var561: Float = (var511 & 255 : UInt);
            var var564: Float = var558 + (var561 - var558) * 1.0;
            p.b = Std.int((var558 + (var561 - var558) * 1.0 > 0.0 ? var564 + 0.5 : (var564 < 0.0 ? var564 - 0.5 : 0.0))) / 255.0;
            p.setFadeS(0.8 + Math.random() * 0.19999999999999996, 0.2, 0.5);
            p.alphaFlicker = 0.3;
            var var587: Float = (0.4 + Math.random() * 0.29999999999999993) * radius;
            var pT3: h2d.Tile = p.t;
            p.scaleX = var587 / p.t.width;
            var var599: Float = (0.4 + Math.random() * 0.29999999999999993) * 2.0 * radius;
            var pT4: h2d.Tile = p.t;
            p.scaleY = var599 / p.t.height;
            p.rotation = Math.random() * 0.5 * (Std.random(2) * 2 - 1);
            p.scaleMul = 1.0 + Math.random() * 0.020000000000000018;
            p.set_lifeS(0.3 + Math.random() * 0.2);
        }
    }

    public function fxEyeSmoke(x: Float, y: Float, c: Int): Void {
        var i: Int = 0;
        var p: HParticle;
        while (i < 15) {
            i++;
            var assetsFxTile: tool.FxTileCache = Assets.fxTile;
            var particlePool2: ParticlePool = this.particlePool;
            var sbFxNormal2: h2d.SpriteBatch = this.sbFxNormal;
            var var12: Array<Dynamic> = assetsFxTile._fxBlurrySmoke;
            var var13: Array<Dynamic> = assetsFxTile._fxBlurrySmoke;
            var random2: Int = Std.random(assetsFxTile._fxBlurrySmoke.length);
            p = particlePool2.alloc(sbFxNormal2, var12[random2], x + Math.random() * 10.0 * (Std.random(2) * 2 - 1), y + Math.random() * 6.0 * (Std.random(2) * 2 - 1), false, null, null);
            p.colorAnimS(c, 394771, 0.2 + Math.random() * 0.7);
            p.setFadeS(0.6 + Math.random() * 0.20000000000000007, 0.1, 0.25 + Math.random() * 0.5);
            p.scaleX = 0.4 + Math.random() * 0.19999999999999996;
            var pScaleX: Float = p.scaleX;
            var var77: Float = p.scaleX * (0.5 + Math.random() * 0.19999999999999996);
            p.scaleY = var77;
            p.scaleMul = 0.95 + Math.random() * 0.040000000000000036;
            p.dx = Math.random() * 2.0 * (Std.random(2) * 2 - 1);
            p.dy = Math.random() * 2.0 * (Std.random(2) * 2 - 1);
            p.gy = -(Math.random() * 0.4);
            var var112: Float = Math.random() * 0.050000000000000044;
            p.frictX = p.frictY = 0.85 + var112;
            p.rotation = Math.random() * 6.28;
            p.dr = Math.random() * 0.03 * (Std.random(2) * 2 - 1);
            p.set_lifeS(0.5);
        }
        i = 0;
        while (i < 10) {
            i++;
            var assetsFxTile2: tool.FxTileCache = Assets.fxTile;
            var particlePool3: ParticlePool = this.particlePool;
            var sbFxNormal3: h2d.SpriteBatch = this.sbFxNormal;
            var var135: Array<Dynamic> = assetsFxTile2._fxDotWhite;
            var var136: Array<Dynamic> = assetsFxTile2._fxDotWhite;
            var random3: Int = Std.random(assetsFxTile2._fxDotWhite.length);
            p = particlePool3.alloc(sbFxNormal3, var135[random3], x + Math.random() * 10.0 * (Std.random(2) * 2 - 1), y + Math.random() * 6.0 * (Std.random(2) * 2 - 1), false, null, null);
            p.colorAnimS(c, 394771, 0.2 + Math.random() * 0.7);
            p.setFadeS(0.6 + Math.random() * 0.20000000000000007, 0.1, 0.25 + Math.random() * 0.5);
            p.dx = Math.random() * 4.0 * (Std.random(2) * 2 - 1);
            p.dy = Math.random() * 4.0 * (Std.random(2) * 2 - 1);
            var var214: Float = Math.random() * 0.050000000000000044;
            p.frictX = p.frictY = 0.85 + var214;
            p.set_lifeS(0.1 + Math.random() * 0.4);
        }
    }

    public function subColorBlink(s: HSprite, c: Int, pow_: Null<Float> = 1.0, t: Null<Float> = 0.1): Void {
        if (this.destroyed || s == null) {
            return;
        }
        if (s.get_colorMatrix() == null) {
            s.set_colorMatrix(h3d.Matrix.I());
        }
        var powers = new hl.NativeArray<Null<Float>>(1);
        powers[0] = pow_;
        var blinkPow: Array<Null<Float>> = cast hl.types.ArrayObj.alloc(powers);
        var _tween: Tween = Tweenie.inlineL357(this.tw, function(): Dynamic {
            return blinkPow[0];
        }, function(_setV: Dynamic): Void {
            blinkPow[0] = _setV;
        }, null, 0.0, cast(t, Float) * 1000.0);
        var tween: Tween = _tween;
        _tween.onUpdate = () -> {
        if (this.destroyed) {
            _tween.endWithoutCallbacks();
            return;
        }
        var colorMatrix: h3d.Matrix = s.get_colorMatrix();
        this.colorBlend(colorMatrix, c, cast(blinkPow[0], Float));
        return;
    };
        _tween.onEnd = () -> {
        if (this.destroyed) {
            return;
        }
        s.set_colorMatrix(this.colorMatrix);
        return;
    };
    }

    public function setHeadOffset(tx: Float, ty: Float, fromX: Null<Float>, fromY: Null<Float>): Void {
        this.headOffsetTargetX = tx;
        this.headOffsetTargetY = ty;
        if (fromX != null) {
            this.curHeadOffsetX = cast(fromX, Float);
        }
        if (fromY != null) {
            this.curHeadOffsetY = cast(fromY, Float);
        }
    }

    public function fxChargeBulletGrid(uid: Int, x: Float, y: Float, radius: Float, ratio: Float, c: Int): Void {
        var cd2: tool.Cooldown = this.cd;
        var var47: Int = -1631584256 | (uid & 2097151);
        var var48: Float = 0.02 * this.cd.baseFps;
        var var17: Bool;
        if (cd2.fastCheck.exists(var47)) {
            var17 = true;
        } else {
            cd2._setF(var47, var48, false);
            var17 = false;
        }
        if (var17) {
            return;
        }
        var i: Int = 0;
        while (i < 20) {
            i++;
            var a: Float = Math.random() * 3.14 * (Std.random(2) * 2 - 1);
            var d: Float = radius * (1.0 - ratio + Math.random() * 0.2);
            var assetsFxTile: tool.FxTileCache = Assets.fxTile;
            var particlePool2: ParticlePool = this.particlePool;
            var sbFxAdd2: h2d.SpriteBatch = this.sbFxAdd;
            var var77: Array<tool.FxTileCache.FxTile> = cast assetsFxTile._fxLineWhite;
            var var33: Array<tool.FxTileCache.FxTile> = cast assetsFxTile._fxLineWhite;
            var random2: Int = Std.random(assetsFxTile._fxLineWhite.length);
            var var34: tool.FxTileCache.FxTile = var77[random2];
            var var82: Float = Math.cos(a);
            var var85: Float = Math.sin(a);
            var p: HParticle = particlePool2.alloc(sbFxAdd2, var34, x + var82 * d, y + var85 * d, false, null, null);
            var var92: Float = 16777215 >>> 16;
            var var96: Float = ((((c >>> 16 : UInt))) - var92) * 1.0;
            var var97: Float = var92 + var96;
            p.r = Std.int((var92 + var96 > 0.0 ? var97 + 0.5 : (var97 < 0.0 ? var97 - 0.5 : 0.0))) / 255.0;
            var var111: Float = 16777215 >>> 8 & 255;
            var var118: Float = var111 + ((((c >>> 8 & 255 : UInt))) - var111) * 1.0;
            p.g = Std.int((var118 > 0.0 ? var118 + 0.5 : (var118 < 0.0 ? var118 - 0.5 : 0.0))) / 255.0;
            var var130: Float = 16777215 & 255;
            var var134: Float = (((c & 255 : UInt)) - var130) * 1.0;
            var var135: Float = var130 + var134;
            p.b = Std.int((var130 + var134 > 0.0 ? var135 + 0.5 : (var135 < 0.0 ? var135 - 0.5 : 0.0))) / 255.0;
            p.scaleX = 1.75 + Math.random() * 0.5;
            p.rotation = a;
            p.set_lifeS(0.05 + Math.random() * 0.05);
        }
    }

    public function updateSlotsGfx(right: Bool, level_: Int): Void {
        if (right) {
            if (this.rightSuperCharges == 0) {
                var rightShoulderSlots2: HSprite;
                rightShoulderSlots2 = this.rightShoulderSlots;
                var assetsGameElements: SpriteLib;
                assetsGameElements = Assets.gameElements;
                                rightShoulderSlots2.set(assetsGameElements, "empty");
                var rightShoulderFx2: HSprite;
                rightShoulderFx2 = this.rightShoulderFx;
                var assetsGameElements2: SpriteLib;
                assetsGameElements2 = Assets.gameElements;
                                rightShoulderFx2.set(assetsGameElements2, "empty");
            } else {
                var rightShoulderSlots3: HSprite;
                rightShoulderSlots3 = this.rightShoulderSlots;
                var get2: SpriteLib;
                get2 = Assets.lib.get("atlas/giant.atlas");
                var var189: String;
                var189 = "rightShoulderCharge" + this.rightSuperCharges;
                                rightShoulderSlots3.set(get2, var189);
                var rightShoulderFx3: HSprite;
                rightShoulderFx3 = this.rightShoulderFx;
                var get3: SpriteLib;
                get3 = Assets.lib.get("atlas/giant.atlas");
                var var285: String;
                var285 = "rightShoulderCharge" + this.rightSuperCharges + "Glow";
                                rightShoulderFx3.set(get3, var285);
            }
        } else {
            if (this.leftSuperCharges == 0) {
                var leftShoulderSlots2: HSprite;
                leftShoulderSlots2 = this.leftShoulderSlots;
                var assetsGameElements3: SpriteLib;
                assetsGameElements3 = Assets.gameElements;
                                leftShoulderSlots2.set(assetsGameElements3, "empty");
                var leftShoulderFx2: HSprite;
                leftShoulderFx2 = this.leftShoulderFx;
                var assetsGameElements4: SpriteLib;
                assetsGameElements4 = Assets.gameElements;
                                leftShoulderFx2.set(assetsGameElements4, "empty");
            } else {
                var leftShoulderSlots3: HSprite;
                leftShoulderSlots3 = this.leftShoulderSlots;
                var get4: SpriteLib;
                get4 = Assets.lib.get("atlas/giant.atlas");
                var var554: String;
                var554 = "leftShoulderCharge" + this.leftSuperCharges;
                                leftShoulderSlots3.set(get4, var554);
                var leftShoulderFx3: HSprite;
                leftShoulderFx3 = this.leftShoulderFx;
                var get5: SpriteLib;
                get5 = Assets.lib.get("atlas/giant.atlas");
                var var651: String;
                var651 = "leftShoulderCharge" + this.leftSuperCharges + "Glow";
                                leftShoulderFx3.set(get5, var651);
            }
        }
    }

    public function fxSlot(pt: h2d.col.Point, spr: HSprite, nparts: Int, glowAlpha: Float): Void {
        var tmpPoint: h2d.col.Point = new h2d.col.Point();
        tmpPoint.x = pt.x;
        tmpPoint.y = pt.y;
        var tmpPointX: Float = tmpPoint.x;
        var var18: Float;
        var var19: Float;
        var var21: h2d.col.IPoint;
        if (!spr.destroyed && spr.lib != null && spr.groupName != null && spr.frameData != null) {
            var sprFrameData: FrameData = spr.frameData;
            spr.rawTile.setPosition(sprFrameData.x, sprFrameData.y);
            spr.rawTile.setSize(sprFrameData.wid, sprFrameData.hei);
            var realX2: Float = sprFrameData.realX;
            var18 = sprFrameData.realY;
            var19 = sprFrameData.realWid;
            var realHei2: Float = sprFrameData.realHei;
            var21 = new h2d.col.IPoint();
            if (!spr.pivot.isUndefined && !spr.pivot.usingFactor) {
                var21.x = -Std.int(spr.pivot.coordX + realX2);
                var21.y = -Std.int(spr.pivot.coordY + var18);
            } else {
                if (!spr.pivot.isUndefined && spr.pivot.usingFactor) {
                    var21.x = -Std.int(var19 * spr.pivot.centerFactorX + realX2);
                    var21.y = -Std.int(realHei2 * spr.pivot.centerFactorY + var18);
                }
            }
        } else {
            var rawTileWidth: Float = spr.rawTile.width;
            var18 = spr.rawTile.height;
            var21 = new h2d.col.IPoint();
            if (!spr.pivot.isUndefined && !spr.pivot.usingFactor) {
                var21.x = -Std.int(spr.pivot.coordX);
                var21.y = -Std.int(spr.pivot.coordY);
            } else {
                if (!spr.pivot.isUndefined && spr.pivot.usingFactor) {
                    var21.x = -Std.int(rawTileWidth * spr.pivot.centerFactorX);
                    var21.y = -Std.int(var18 * spr.pivot.centerFactorY);
                }
            }
        }
        spr.rawTile.dx = var21.x;
        spr.rawTile.dy = var21.y;
        tmpPoint.x = tmpPointX + spr.rawTile.dx;
        var tmpPointY: Float = tmpPoint.y;
        var var144: h2d.col.IPoint;
        if (!spr.destroyed && spr.lib != null && spr.groupName != null && spr.frameData != null) {
            var sprFrameData2: FrameData = spr.frameData;
            spr.rawTile.setPosition(sprFrameData2.x, sprFrameData2.y);
            spr.rawTile.setSize(sprFrameData2.wid, sprFrameData2.hei);
            var18 = sprFrameData2.realX;
            var19 = sprFrameData2.realY;
            var realWid2: Float = sprFrameData2.realWid;
            var realHei3: Float = sprFrameData2.realHei;
            var144 = new h2d.col.IPoint();
            if (!spr.pivot.isUndefined && !spr.pivot.usingFactor) {
                var144.x = -Std.int(spr.pivot.coordX + var18);
                var144.y = -Std.int(spr.pivot.coordY + var19);
            } else {
                if (!spr.pivot.isUndefined && spr.pivot.usingFactor) {
                    var144.x = -Std.int(realWid2 * spr.pivot.centerFactorX + var18);
                    var144.y = -Std.int(realHei3 * spr.pivot.centerFactorY + var19);
                }
            }
        } else {
            var18 = spr.rawTile.width;
            var19 = spr.rawTile.height;
            var144 = new h2d.col.IPoint();
            if (!spr.pivot.isUndefined && !spr.pivot.usingFactor) {
                var144.x = -Std.int(spr.pivot.coordX);
                var144.y = -Std.int(spr.pivot.coordY);
            } else {
                if (!spr.pivot.isUndefined && spr.pivot.usingFactor) {
                    var144.x = -Std.int(var18 * spr.pivot.centerFactorX);
                    var144.y = -Std.int(var19 * spr.pivot.centerFactorY);
                }
            }
        }
        spr.rawTile.dx = var144.x;
        spr.rawTile.dy = var144.y;
        tmpPoint.y = tmpPointY + spr.rawTile.dy;
        pt = spr.localToGlobal(tmpPoint);
        pt = this._level.scroller.globalToLocal(pt);
        var i: Int = 0;
        var a: Float;
        var p: HParticle;
        while (i < nparts) {
            i++;
            var18 = Math.random();
            var18 *= 3.14;
            a = var18 * (Std.random(2) * 2 - 1);
            var assetsFxTile: tool.FxTileCache = Assets.fxTile;
            var particlePool2: ParticlePool = this.particlePool;
            var sbFxAdd2: h2d.SpriteBatch = this.sbFxAdd;
            var var42: Array<Dynamic> = assetsFxTile._fxCircleWhite;
            var var43: Array<Dynamic> = assetsFxTile._fxCircleWhite;
            var random2: Int = Std.random(assetsFxTile._fxCircleWhite.length);
            p = particlePool2.alloc(sbFxAdd2, var42[random2], pt.x, pt.y, false, null, null);
            var var223: Float = 16777215 >>> 16;
            var var229: Float = ((16753408 >>> 16) - var223) * 1.0;
            var var230: Float = var223 + var229;
            p.r = Std.int((var223 + var229 > 0.0 ? var230 + 0.5 : (var230 < 0.0 ? var230 - 0.5 : 0.0))) / 255.0;
            var var245: Float = 16777215 >>> 8 & 255;
            var var254: Float = var245 + ((16753408 >>> 8 & 255) - var245) * 1.0;
            p.g = Std.int((var254 > 0.0 ? var254 + 0.5 : (var254 < 0.0 ? var254 - 0.5 : 0.0))) / 255.0;
            var var266: Float = 16777215 & 255;
            var var271: Float = ((16753408 & 255) - var266) * 1.0;
            var var272: Float = var266 + var271;
            p.b = Std.int((var266 + var271 > 0.0 ? var272 + 0.5 : (var272 < 0.0 ? var272 - 0.5 : 0.0))) / 255.0;
            var19 = 5.0 + Math.random() * 7.0;
            var var284: Float = Math.cos(a);
            p.dx = var284 * var19;
            var var286: Float = Math.sin(a);
            p.dy = var286 * var19;
            p.setFadeS(0.5 + Math.random() * 0.30000000000000004, 0.0, 0.3);
            p.rotation = a;
            p.set_lifeS(0.2 + Math.random() * 0.6000000000000001);
            var19 = 0.87 + Math.random() * 0.06000000000000005;
            p.frictY = var19;
            p.frictX = var19;
            var19 = 0.2 + Math.random() * 0.2;
            p.setScale(var19);
            p.gx = 0.02 + Math.random() * 0.039999999999999994;
            var19 = 0.08 + Math.random() * 0.06999999999999999;
            p.gy = var19;
        }
        i = 0;
        while (i < nparts) {
            i++;
            var18 = Math.random();
            var18 *= 3.14;
            a = var18 * (Std.random(2) * 2 - 1);
            var assetsFxTile2: tool.FxTileCache = Assets.fxTile;
            var particlePool3: ParticlePool = this.particlePool;
            var sbFxAdd3: h2d.SpriteBatch = this.sbFxAdd;
            p = particlePool3.alloc(sbFxAdd3, assetsFxTile2._fxLineWhite[Std.random(assetsFxTile2._fxLineWhite.length)], pt.x, pt.y, false, null, null);
            var var336: Float = 16777215 >>> 16;
            var var342: Float = ((16753408 >>> 16) - var336) * 1.0;
            var var343: Float = var336 + var342;
            p.r = Std.int((var336 + var342 > 0.0 ? var343 + 0.5 : (var343 < 0.0 ? var343 - 0.5 : 0.0))) / 255.0;
            var var358: Float = 16777215 >>> 8 & 255;
            var var367: Float = var358 + ((16753408 >>> 8 & 255) - var358) * 1.0;
            p.g = Std.int((var367 > 0.0 ? var367 + 0.5 : (var367 < 0.0 ? var367 - 0.5 : 0.0))) / 255.0;
            var var380: Float = 16777215 & 255;
            var var386: Float = ((16753408 & 255) - var380) * 1.0;
            var var387: Float = var380 + var386;
            p.b = Std.int((var380 + var386 > 0.0 ? var387 + 0.5 : (var387 < 0.0 ? var387 - 0.5 : 0.0))) / 255.0;
            var19 = 8.0 + Math.random() * 8.0;
            var var400: Float = Math.cos(a);
            p.dx = var400 * var19;
            var var402: Float = Math.sin(a);
            p.dy = var402 * var19;
            p.setFadeS(0.5 + Math.random() * 0.30000000000000004, 0.0, 0.2);
            p.scaleX = 1.0 + Math.random() * 0.5;
            p.rotation = a;
            p.set_lifeS(0.1 + Math.random() * 0.4);
            var19 = 0.8 + Math.random() * 0.04999999999999993;
            p.frictY = var19;
            p.frictX = var19;
            var19 = 1.0 + Math.random() * 0.8;
            p.scaleX = var19;
        }
        p = this.particlePool.alloc(this.sbFxAdd, this._level.fx.makeFxTile(Assets.fx.getTile("fxGlowYellow", 0, 0.5, 0.5, null), null), pt.x, pt.y, false, null, null);
        var var443: Float = 16777215 >>> 16;
        var var450: Float = var443 + ((16753408 >>> 16) - var443) * 1.0;
        p.r = Std.int((var450 > 0.0 ? var450 + 0.5 : (var450 < 0.0 ? var450 - 0.5 : 0.0))) / 255.0;
        var var465: Float = 16777215 >>> 8 & 255;
        var var474: Float = var465 + ((16753408 >>> 8 & 255) - var465) * 1.0;
        p.g = Std.int((var474 > 0.0 ? var474 + 0.5 : (var474 < 0.0 ? var474 - 0.5 : 0.0))) / 255.0;
        var var487: Float = 16777215 & 255;
        var var494: Float = var487 + ((16753408 & 255) - var487) * 1.0;
        p.b = Std.int((var494 > 0.0 ? var494 + 0.5 : (var494 < 0.0 ? var494 - 0.5 : 0.0))) / 255.0;
        p.set_lifeS(0.2);
        p.setFadeS(glowAlpha, 0.0, 0.8);
        p.scaleX = p.scaleY = 3.0;
    }

    public function updateSuperCharges(right: Bool, newCharges: Int, withFx: Bool = true): Void {
        var oldCharges: Int = (right ? this.rightSuperCharges : this.leftSuperCharges);
        if (right) {
            this.rightSuperCharges = newCharges;
        } else {
            this.leftSuperCharges = newCharges;
        }
        if (!withFx) {
            this.updateSlotsGfx(right, newCharges);
            return;
        }
        var hand: en.mob.boss.giant.Hand = (right ? this.rightHand : this.leftHand);
        var shoulder: HSprite = (right ? this.rightShoulder : this.leftShoulder);
        var color: Int = 16753408;
        var fadeOutTime: Float = 0.3;
        var points: Array<h2d.col.Point> = (right ? cast this.rightShoulderSlotPoints : cast this.leftShoulderSlotPoints);
        if (oldCharges < newCharges) {
            this.delayer.addS("handCharge", () -> __anon_29565(__ClosureCtx_14905.Ctx(hand, color, fadeOutTime, this)), 0.05);
            this.delayer.addS("braceCharge", () -> __anon_29566(__ClosureCtx_14905.Ctx(hand, color, fadeOutTime, this)), 0.1);
            this.delayer.addS("lowerCharge", () -> __anon_29567(__ClosureCtx_14905.Ctx(hand, color, fadeOutTime, this)), 0.15);
            this.delayer.addS("upperCharge", () -> __anon_29568(__ClosureCtx_14905.Ctx(hand, color, fadeOutTime, this)), 0.2);
            this.delayer.addS("shoulderCharge", () -> __anon_29569(__ClosureCtx_14907.Ctx(shoulder, color, fadeOutTime, this)), 0.25);
            this.delayer.addS("shoulderSlot", () -> __anon_29570(__ClosureCtx_14909.Ctx(right, newCharges, shoulder, points, this)), 0.3);
        } else {
            if (newCharges < oldCharges) {
                var diff: Int;
                diff = oldCharges - newCharges;
                for (i in newCharges...oldCharges) {
                    var pt: h2d.col.Point;
                    pt = points[i];
                    this.fxSlot(pt, shoulder, Std.int(30 / diff), 1.0 / diff);
                }
                this.updateSlotsGfx(right, newCharges);
            }
        }
    }

    public override function onDie(): Void {
        if (this._level.game.isBossRush()) {
            this._level.game.bossRush.onBossDeath(this);
        }
        super.onDie();
        var audio = Audio.ME;
        var loader = hxd.Res.get_loader();
        audio.playUIEvent(loader.loadCache("sfx/gpfeedback/jingle_boss_win.wav", hxd.res.Sound), null);
        for (hand in this.hands) {
            hand.kill();
        }
        this.eye.kill();
        var body2: h2d.Layers = this.body;
        if (body2 != null && body2.parent != null) {
            body2.parent.removeChild(body2);
        }
        this.setLeftFloorState(true);
        this.setRightFloorState(true);
        if (!this._level.game.isTraining()) {
            for (e in (cast pr.Level.inlineL41(this._level.entitiesByClass, 30847) : Array<en.inter.door.BossDoor>)) {
                e.openAndUnlock();
            }
            var game = this._level == null ? null : this._level.game;
            game.user.story.counters.set("giantKilled", 1);
            super.giveAchievements();
        }
        this._level.game.hero.noDamageDuringBossBattle = null;
    }

    public override function disposeGfx(): Void {
        super.disposeGfx();
        this.particlePool.dispose();
    }

    public function setLeftFloorState(walkable: Bool): Void {
        for (e in (cast pr.Level.inlineL41(this._level.entitiesByClass, 4391) : Array<en.ltrap.TriggeredPF>)) {
            if (e.cx < this.combatZoneCXMid) {
                if (walkable) {
                    e.close();
                } else {
                    e.open();
                }
            }
        }
    }

    public function setRightFloorState(walkable: Bool): Void {
        for (e in (cast pr.Level.inlineL41(this._level.entitiesByClass, 4391) : Array<en.ltrap.TriggeredPF>)) {
            if (e.cx > this.combatZoneCXMid) {
                if (walkable) {
                    e.close();
                } else {
                    e.open();
                }
            }
        }
    }

    public function applyBossRushModifier(bossRushProps: { @:optional var buff: Null<Float>; @:optional var cd: Null<Float>; @:optional var charge: Null<Float>; @:optional var delay: Null<Float>; @:optional var extraAtk: Null<Bool>; @:optional var extraMob0: Null<Bool>; @:optional var extraMob1: Null<Bool>; @:optional var heal: Null<Float>; @:optional var invincibility: Null<Bool>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var mul: Null<Float>; @:optional var speed: Null<Float>; @:optional var teleportExit: Null<Bool>; }): Void {
        if (this.bossRushModifiers.enabled) {
            return;
        }
        this.bossRushModifiers.enabled = true;
        if (bossRushProps.cd != null) {
            this.bossRushModifiers.idleTimeMultiplier = cast(bossRushProps.cd, Float);
        }
        if (bossRushProps.lock != null) {
            this.bossRushModifiers.onLevelUpLockTimeMultiplier = cast(bossRushProps.lock, Float);
        }
        var leftSecondHand: en.mob.boss.giant.SecondaryHand = new en.mob.boss.giant.SecondaryHand(this, false, Std.int((this.brutalityTier + this.survivalTier + this.tacticTier) / 3.0), this.trueLifeTier);
        leftSecondHand.init();
        var rightSecondHand: en.mob.boss.giant.SecondaryHand = new en.mob.boss.giant.SecondaryHand(this, true, Std.int((this.brutalityTier + this.survivalTier + this.tacticTier) / 3.0), this.trueLifeTier);
        rightSecondHand.init();
        if (this.body != null) {
            leftSecondHand.addToBody(this.body);
            rightSecondHand.addToBody(this.body);
        }
        leftSecondHand.lockAiS(99999.0);
        rightSecondHand.lockAiS(99999.0);
        this.hands.push(leftSecondHand);
        this.hands.push(rightSecondHand);
        this.bossLevel = 2;
        for (h in this.hands) {
            var var58: Float;
            var58 = h.getIdleMinTime() * 0.9;
            h.idleTime = Math.random() * var58;
        }
    }

    public override function getCLID(): Int {
        return en.mob.boss.Giant.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        __ctx.addKnownRef(this.leftHand);
        __ctx.addKnownRef(this.rightHand);
        var hands2: Array<en.mob.boss.giant.HandBase> = cast this.hands;
        if (hands2 == null) {
            var out2: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
                (@:privateAccess out2.__expand(0));
            }
            var b2: hl.Bytes = (@:privateAccess out2.b);
            var pos2: Int = (@:privateAccess out2.pos);
            @:privateAccess out2.pos = pos2 + 1;
            b2[pos2] = 0;
        } else {
            var var35: Int = hands2.length + 1;
            if (var35 >= 0 && var35 < 128) {
                var out3: haxe.io.BytesBuffer;
                out3 = __ctx.out;
                if ((@:privateAccess out3.pos) == (@:privateAccess out3.size)) {
                    (@:privateAccess out3.__expand(0));
                }
                var b3: hl.Bytes;
                b3 = (@:privateAccess out3.b);
                var pos3: Int;
                pos3 = (@:privateAccess out3.pos);
                @:privateAccess out3.pos = pos3 + 1;
                b3[pos3] = var35;
            } else {
                var out4: haxe.io.BytesBuffer;
                out4 = __ctx.out;
                if ((@:privateAccess out4.pos) == (@:privateAccess out4.size)) {
                    (@:privateAccess out4.__expand(0));
                }
                var b4: hl.Bytes;
                b4 = (@:privateAccess out4.b);
                var pos4: Int;
                pos4 = (@:privateAccess out4.pos);
                @:privateAccess out4.pos = pos4 + 1;
                b4[pos4] = 128;
                var out5: haxe.io.BytesBuffer;
                out5 = __ctx.out;
                if ((@:privateAccess out5.size) < (@:privateAccess out5.pos) + 4) {
                    (@:privateAccess out5.__expand(0));
                }
                (@:privateAccess out5.b).setI32((@:privateAccess out5.pos), var35);
                @:privateAccess out5.pos += 4;
            }
            for (var13 in hands2) {
                __ctx.addKnownRef(var13);
            }
        }
        __ctx.addKnownRef(this.eye);
        __ctx.addKnownRef(this.lastGroundedHand);
        var leftEyeTargetX2: Float = this.leftEyeTargetX;
        var out6: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out6.size) < (@:privateAccess out6.pos) + 4) {
            (@:privateAccess out6.__expand(0));
        }
        if ((@:privateAccess out6.pos) & 3 == 0) {
            (@:privateAccess out6.b).setF32((@:privateAccess out6.pos), leftEyeTargetX2);
        } else {
            var bytesAlignBuffer: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer.setF32(0, leftEyeTargetX2);
            ((@:privateAccess out6.b)).blit((@:privateAccess out6.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out6.pos += 4;
        var rightEyeTargetX2: Float = this.rightEyeTargetX;
        var out7: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out7.size) < (@:privateAccess out7.pos) + 4) {
            (@:privateAccess out7.__expand(0));
        }
        if ((@:privateAccess out7.pos) & 3 == 0) {
            (@:privateAccess out7.b).setF32((@:privateAccess out7.pos), rightEyeTargetX2);
        } else {
            var bytesAlignBuffer2: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer2.setF32(0, rightEyeTargetX2);
            ((@:privateAccess out7.b)).blit((@:privateAccess out7.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out7.pos += 4;
        var leftSuperCharges2: Int = this.leftSuperCharges;
        if (leftSuperCharges2 >= 0 && leftSuperCharges2 < 128) {
            var out8: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out8.pos) == (@:privateAccess out8.size)) {
                (@:privateAccess out8.__expand(0));
            }
            var b5: hl.Bytes = (@:privateAccess out8.b);
            var pos5: Int = (@:privateAccess out8.pos);
            @:privateAccess out8.pos = pos5 + 1;
            b5[pos5] = leftSuperCharges2;
        } else {
            var out9: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out9.pos) == (@:privateAccess out9.size)) {
                (@:privateAccess out9.__expand(0));
            }
            var b6: hl.Bytes = (@:privateAccess out9.b);
            var pos6: Int = (@:privateAccess out9.pos);
            @:privateAccess out9.pos = pos6 + 1;
            b6[pos6] = 128;
            var out10: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out10.size) < (@:privateAccess out10.pos) + 4) {
                (@:privateAccess out10.__expand(0));
            }
            (@:privateAccess out10.b).setI32((@:privateAccess out10.pos), leftSuperCharges2);
            @:privateAccess out10.pos += 4;
        }
        var rightSuperCharges2: Int = this.rightSuperCharges;
        if (rightSuperCharges2 >= 0 && rightSuperCharges2 < 128) {
            var out11: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out11.pos) == (@:privateAccess out11.size)) {
                (@:privateAccess out11.__expand(0));
            }
            var b7: hl.Bytes = (@:privateAccess out11.b);
            var pos7: Int = (@:privateAccess out11.pos);
            @:privateAccess out11.pos = pos7 + 1;
            b7[pos7] = rightSuperCharges2;
        } else {
            var out12: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out12.pos) == (@:privateAccess out12.size)) {
                (@:privateAccess out12.__expand(0));
            }
            var b8: hl.Bytes = (@:privateAccess out12.b);
            var pos8: Int = (@:privateAccess out12.pos);
            @:privateAccess out12.pos = pos8 + 1;
            b8[pos8] = 128;
            var out13: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out13.size) < (@:privateAccess out13.pos) + 4) {
                (@:privateAccess out13.__expand(0));
            }
            (@:privateAccess out13.b).setI32((@:privateAccess out13.pos), rightSuperCharges2);
            @:privateAccess out13.pos += 4;
        }
        var impulseDir2: Int = this.impulseDir;
        if (impulseDir2 >= 0 && impulseDir2 < 128) {
            var out14: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out14.pos) == (@:privateAccess out14.size)) {
                (@:privateAccess out14.__expand(0));
            }
            var b9: hl.Bytes = (@:privateAccess out14.b);
            var pos9: Int = (@:privateAccess out14.pos);
            @:privateAccess out14.pos = pos9 + 1;
            b9[pos9] = impulseDir2;
        } else {
            var out15: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out15.pos) == (@:privateAccess out15.size)) {
                (@:privateAccess out15.__expand(0));
            }
            var b10: hl.Bytes = (@:privateAccess out15.b);
            var pos10: Int = (@:privateAccess out15.pos);
            @:privateAccess out15.pos = pos10 + 1;
            b10[pos10] = 128;
            var out16: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out16.size) < (@:privateAccess out16.pos) + 4) {
                (@:privateAccess out16.__expand(0));
            }
            (@:privateAccess out16.b).setI32((@:privateAccess out16.pos), impulseDir2);
            @:privateAccess out16.pos += 4;
        }
        var weakenedX2: Float = this.weakenedX;
        var out17: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out17.size) < (@:privateAccess out17.pos) + 4) {
            (@:privateAccess out17.__expand(0));
        }
        if ((@:privateAccess out17.pos) & 3 == 0) {
            (@:privateAccess out17.b).setF32((@:privateAccess out17.pos), weakenedX2);
        } else {
            var bytesAlignBuffer3: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer3.setF32(0, weakenedX2);
            ((@:privateAccess out17.b)).blit((@:privateAccess out17.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out17.pos += 4;
        var weakenedTime2: Float = this.weakenedTime;
        var out18: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out18.size) < (@:privateAccess out18.pos) + 4) {
            (@:privateAccess out18.__expand(0));
        }
        if ((@:privateAccess out18.pos) & 3 == 0) {
            (@:privateAccess out18.b).setF32((@:privateAccess out18.pos), weakenedTime2);
        } else {
            var bytesAlignBuffer4: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer4.setF32(0, weakenedTime2);
            ((@:privateAccess out18.b)).blit((@:privateAccess out18.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out18.pos += 4;
        var var269: Int = (this.lastHeroSide ? 1 : 0);
        var out19: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out19.pos) == (@:privateAccess out19.size)) {
            (@:privateAccess out19.__expand(0));
        }
        var b11: hl.Bytes = (@:privateAccess out19.b);
        var pos11: Int = (@:privateAccess out19.pos);
        @:privateAccess out19.pos = pos11 + 1;
        b11[pos11] = var269;
        var stableHeroTime2: Float = this.stableHeroTime;
        var out20: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out20.size) < (@:privateAccess out20.pos) + 4) {
            (@:privateAccess out20.__expand(0));
        }
        if ((@:privateAccess out20.pos) & 3 == 0) {
            (@:privateAccess out20.b).setF32((@:privateAccess out20.pos), stableHeroTime2);
        } else {
            var bytesAlignBuffer5: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer5.setF32(0, stableHeroTime2);
            ((@:privateAccess out20.b)).blit((@:privateAccess out20.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out20.pos += 4;
        var var306: Int = (this.stableHeroSide ? 1 : 0);
        var out21: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out21.pos) == (@:privateAccess out21.size)) {
            (@:privateAccess out21.__expand(0));
        }
        var b12: hl.Bytes = (@:privateAccess out21.b);
        var pos12: Int = (@:privateAccess out21.pos);
        @:privateAccess out21.pos = pos12 + 1;
        b12[pos12] = var306;
        var moveTargetX2: Float = this.moveTargetX;
        var out22: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out22.size) < (@:privateAccess out22.pos) + 4) {
            (@:privateAccess out22.__expand(0));
        }
        if ((@:privateAccess out22.pos) & 3 == 0) {
            (@:privateAccess out22.b).setF32((@:privateAccess out22.pos), moveTargetX2);
        } else {
            var bytesAlignBuffer6: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer6.setF32(0, moveTargetX2);
            ((@:privateAccess out22.b)).blit((@:privateAccess out22.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out22.pos += 4;
        var moveTargetY2: Float = this.moveTargetY;
        var out23: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out23.size) < (@:privateAccess out23.pos) + 4) {
            (@:privateAccess out23.__expand(0));
        }
        if ((@:privateAccess out23.pos) & 3 == 0) {
            (@:privateAccess out23.b).setF32((@:privateAccess out23.pos), moveTargetY2);
        } else {
            var bytesAlignBuffer7: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer7.setF32(0, moveTargetY2);
            ((@:privateAccess out23.b)).blit((@:privateAccess out23.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out23.pos += 4;
        var moveTargetTime2: Float = this.moveTargetTime;
        var out24: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out24.size) < (@:privateAccess out24.pos) + 4) {
            (@:privateAccess out24.__expand(0));
        }
        if ((@:privateAccess out24.pos) & 3 == 0) {
            (@:privateAccess out24.b).setF32((@:privateAccess out24.pos), moveTargetTime2);
        } else {
            var bytesAlignBuffer8: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer8.setF32(0, moveTargetTime2);
            ((@:privateAccess out24.b)).blit((@:privateAccess out24.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out24.pos += 4;
        var var397: Int = (this.moveTargetReached ? 1 : 0);
        var out25: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out25.pos) == (@:privateAccess out25.size)) {
            (@:privateAccess out25.__expand(0));
        }
        var b13: hl.Bytes = (@:privateAccess out25.b);
        var pos13: Int = (@:privateAccess out25.pos);
        @:privateAccess out25.pos = pos13 + 1;
        b13[pos13] = var397;
        var moveTargetReachedSignal2: String = this.moveTargetReachedSignal;
        if (moveTargetReachedSignal2 == null) {
            var out26: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out26.pos) == (@:privateAccess out26.size)) {
                (@:privateAccess out26.__expand(0));
            }
            var b14: hl.Bytes = (@:privateAccess out26.b);
            var pos14: Int = (@:privateAccess out26.pos);
            @:privateAccess out26.pos = pos14 + 1;
            b14[pos14] = 0;
        } else {
            var ofString2: haxe.io.Bytes = haxe.io.Bytes.ofString(moveTargetReachedSignal2, null);
            var var417: Int = ofString2.length + 1;
            if (var417 >= 0 && var417 < 128) {
                var out27: haxe.io.BytesBuffer;
                out27 = __ctx.out;
                if ((@:privateAccess out27.pos) == (@:privateAccess out27.size)) {
                    (@:privateAccess out27.__expand(0));
                }
                var b15: hl.Bytes;
                b15 = (@:privateAccess out27.b);
                var pos15: Int;
                pos15 = (@:privateAccess out27.pos);
                @:privateAccess out27.pos = pos15 + 1;
                b15[pos15] = var417;
            } else {
                var out28: haxe.io.BytesBuffer;
                out28 = __ctx.out;
                if ((@:privateAccess out28.pos) == (@:privateAccess out28.size)) {
                    (@:privateAccess out28.__expand(0));
                }
                var b16: hl.Bytes;
                b16 = (@:privateAccess out28.b);
                var pos16: Int;
                pos16 = (@:privateAccess out28.pos);
                @:privateAccess out28.pos = pos16 + 1;
                b16[pos16] = 128;
                var out29: haxe.io.BytesBuffer;
                out29 = __ctx.out;
                if ((@:privateAccess out29.size) < (@:privateAccess out29.pos) + 4) {
                    (@:privateAccess out29.__expand(0));
                }
                (@:privateAccess out29.b).setI32((@:privateAccess out29.pos), var417);
                @:privateAccess out29.pos += 4;
            }
            (@:privateAccess __ctx.out.__add((@:privateAccess ofString2.b), 0, ofString2.length));
        }
        hxbit.enumSer.Macros.En_mob_boss_giant_GHAction.doSerialize(__ctx, this.forcedNextAttack);
        var v: { var enabled: Bool; var idleTimeMultiplier: Float; var onLevelUpLockTimeMultiplier: Float; } = this.bossRushModifiers;
        if (v == null) {
            var out30: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out30.pos) == (@:privateAccess out30.size)) {
                (@:privateAccess out30.__expand(0));
            }
            var b17: hl.Bytes = (@:privateAccess out30.b);
            var pos17: Int = (@:privateAccess out30.pos);
            @:privateAccess out30.pos = pos17 + 1;
            b17[pos17] = 0;
        } else {
            var fbits: Int = 0;
            var var462: Int = fbits + 1;
            if (fbits + 1 >= 0 && fbits + 1 < 128) {
                var out31: haxe.io.BytesBuffer;
                out31 = __ctx.out;
                if ((@:privateAccess out31.pos) == (@:privateAccess out31.size)) {
                    (@:privateAccess out31.__expand(0));
                }
                var b18: hl.Bytes;
                b18 = (@:privateAccess out31.b);
                var pos18: Int;
                pos18 = (@:privateAccess out31.pos);
                @:privateAccess out31.pos = pos18 + 1;
                b18[pos18] = var462;
            } else {
                var out32: haxe.io.BytesBuffer;
                out32 = __ctx.out;
                if ((@:privateAccess out32.pos) == (@:privateAccess out32.size)) {
                    (@:privateAccess out32.__expand(0));
                }
                var b19: hl.Bytes;
                b19 = (@:privateAccess out32.b);
                var pos19: Int;
                pos19 = (@:privateAccess out32.pos);
                @:privateAccess out32.pos = pos19 + 1;
                b19[pos19] = 128;
                var out33: haxe.io.BytesBuffer;
                out33 = __ctx.out;
                if ((@:privateAccess out33.size) < (@:privateAccess out33.pos) + 4) {
                    (@:privateAccess out33.__expand(0));
                }
                (@:privateAccess out33.b).setI32((@:privateAccess out33.pos), var462);
                @:privateAccess out33.pos += 4;
            }
            var var493: Int = (v.enabled ? 1 : 0);
            var out34: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out34.pos) == (@:privateAccess out34.size)) {
                (@:privateAccess out34.__expand(0));
            }
            var b20: hl.Bytes = (@:privateAccess out34.b);
            var pos20: Int = (@:privateAccess out34.pos);
            @:privateAccess out34.pos = pos20 + 1;
            b20[pos20] = var493;
            var vIdleTimeMultiplier: Float = v.idleTimeMultiplier;
            var out35: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out35.size) < (@:privateAccess out35.pos) + 4) {
                (@:privateAccess out35.__expand(0));
            }
            if ((@:privateAccess out35.pos) & 3 == 0) {
                (@:privateAccess out35.b).setF32((@:privateAccess out35.pos), vIdleTimeMultiplier);
            } else {
                var bytesAlignBuffer9: hl.Bytes;
                bytesAlignBuffer9 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                bytesAlignBuffer9.setF32(0, vIdleTimeMultiplier);
                ((@:privateAccess out35.b)).blit((@:privateAccess out35.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
            }
            @:privateAccess out35.pos += 4;
            var vOnLevelUpLockTimeMultiplier: Float = v.onLevelUpLockTimeMultiplier;
            var out36: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out36.size) < (@:privateAccess out36.pos) + 4) {
                (@:privateAccess out36.__expand(0));
            }
            if ((@:privateAccess out36.pos) & 3 == 0) {
                (@:privateAccess out36.b).setF32((@:privateAccess out36.pos), vOnLevelUpLockTimeMultiplier);
            } else {
                var bytesAlignBuffer10: hl.Bytes;
                bytesAlignBuffer10 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                bytesAlignBuffer10.setF32(0, vOnLevelUpLockTimeMultiplier);
                ((@:privateAccess out36.b)).blit((@:privateAccess out36.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
            }
            @:privateAccess out36.pos += 4;
        }
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("leftHand");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PSerializable("en.mob.boss.giant.Hand"));
        schema.fieldsNames.push("rightHand");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PSerializable("en.mob.boss.giant.Hand"));
        schema.fieldsNames.push("hands");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PArray((hxbit.PropTypeDesc.PSerializable("en.mob.boss.giant.HandBase") : Dynamic)));
        schema.fieldsNames.push("eye");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PSerializable("en.mob.boss.giant.Eye"));
        schema.fieldsNames.push("lastGroundedHand");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PSerializable("en.mob.boss.giant.Hand"));
        schema.fieldsNames.push("leftEyeTargetX");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("rightEyeTargetX");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("leftSuperCharges");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("rightSuperCharges");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("impulseDir");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("weakenedX");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("weakenedTime");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("lastHeroSide");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("stableHeroTime");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("stableHeroSide");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("moveTargetX");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("moveTargetY");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("moveTargetTime");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("moveTargetReached");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("moveTargetReachedSignal");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PString);
        schema.fieldsNames.push("forcedNextAttack");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PEnum("en.mob.boss.giant.GHAction"));
        schema.fieldsNames.push("bossRushModifiers");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PObj([{ name: "enabled", opt: false, type: hxbit.PropTypeDesc.PBool }, { name: "idleTimeMultiplier", opt: false, type: hxbit.PropTypeDesc.PFloat }, { name: "onLevelUpLockTimeMultiplier", opt: false, type: hxbit.PropTypeDesc.PFloat }]));
        schema.isFinal = hxbit.Serializer.isClassFinal(en.mob.boss.Giant.__clid);
        return schema;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.vx = new tool.SmoothDamp.Ref(0.0);
        this.vy = new tool.SmoothDamp.Ref(0.0);
        this.vr = new tool.SmoothDamp.Ref(0.0);
        this.lvx = new tool.SmoothDamp.Ref(0.0);
        this.rvx = new tool.SmoothDamp.Ref(0.0);
        this.portalAng = 0.0;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        this.leftHand = (cast __ctx.getRef(en.mob.boss.giant.Hand, en.mob.boss.giant.Hand.__clid) : en.mob.boss.giant.Hand);
        this.rightHand = (cast __ctx.getRef(en.mob.boss.giant.Hand, en.mob.boss.giant.Hand.__clid) : en.mob.boss.giant.Hand);
        var var48: Int = __ctx.input.get(__ctx.inPos++);
        if (var48 == 128) {
            var48 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        var var12: Array<en.mob.boss.giant.HandBase>;
        if (var48 == 0) {
            var12 = null;
        } else {
            var12 = ([] : Array<en.mob.boss.giant.HandBase>);
            var var59: Int = var48 - 1;
            for (var15 in 0...var59) {
                var e0: en.mob.boss.giant.HandBase;
                e0 = (cast __ctx.getRef(en.mob.boss.giant.HandBase, en.mob.boss.giant.HandBase.__clid) : en.mob.boss.giant.HandBase);
                var12[var15] = e0;
            }
        }
        this.hands = var12;
        this.eye = (cast __ctx.getRef(en.mob.boss.giant.Eye, en.mob.boss.giant.Eye.__clid) : en.mob.boss.giant.Eye);
        this.lastGroundedHand = (cast __ctx.getRef(en.mob.boss.giant.Hand, en.mob.boss.giant.Hand.__clid) : en.mob.boss.giant.Hand);
        var float: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.leftEyeTargetX = float;
        var float2: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.rightEyeTargetX = float2;
        var var83: Int = __ctx.input.get(__ctx.inPos++);
        if (var83 == 128) {
            var83 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.leftSuperCharges = var83;
        var var95: Int = __ctx.input.get(__ctx.inPos++);
        if (var95 == 128) {
            var95 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.rightSuperCharges = var95;
        var var107: Int = __ctx.input.get(__ctx.inPos++);
        if (var107 == 128) {
            var107 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.impulseDir = var107;
        var float3: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.weakenedX = float3;
        var float4: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.weakenedTime = float4;
        this.lastHeroSide = __ctx.input.get(__ctx.inPos++) != 0;
        var float5: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.stableHeroTime = float5;
        this.stableHeroSide = __ctx.input.get(__ctx.inPos++) != 0;
        var float6: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.moveTargetX = float6;
        var float7: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.moveTargetY = float7;
        var float8: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.moveTargetTime = float8;
        this.moveTargetReached = __ctx.input.get(__ctx.inPos++) != 0;
        var var169: Int = __ctx.input.get(__ctx.inPos++);
        if (var169 == 128) {
            var169 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        var var34: String;
        if (var169 == 0) {
            var34 = null;
        } else {
            var34 = __ctx.input.getString(__ctx.inPos, var169 - 1, null);
            __ctx.inPos += var169 - 1;
        }
        this.moveTargetReachedSignal = var34;
        var __e: en.mob.boss.giant.GHAction = hxbit.enumSer.Macros.En_mob_boss_giant_GHAction.doUnserialize(__ctx);
        this.forcedNextAttack = __e;
        var var188: Int = __ctx.input.get(__ctx.inPos++);
        if (var188 == 128) {
            var188 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        var fbits: Int = var188;
        if (var188 == 0) {
            this.bossRushModifiers = null;
        } else {
            fbits--;
            var enabled: Bool = __ctx.input.get(__ctx.inPos++) != 0;
            var idleTimeMultiplier: Float = __ctx.input.getFloat(__ctx.inPos);
            __ctx.inPos += 4;
            var onLevelUpLockTimeMultiplier: Float = __ctx.input.getFloat(__ctx.inPos);
            __ctx.inPos += 4;
            this.bossRushModifiers = { enabled: enabled, idleTimeMultiplier: idleTimeMultiplier, onLevelUpLockTimeMultiplier: onLevelUpLockTimeMultiplier };
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.boss.Giant.__eclids;
    }

    public static function __anon_29550(inf: __ClosureCtx_14883, atk: Float): Void {
        var cd2: tool.Cooldown = (switch (inf) { case __ClosureCtx_14883.Ctx(_, _, __param): __param; }).cd;
        var var5: Float = cast((switch (inf) { case __ClosureCtx_14883.Ctx(__param, _, _): __param; }).props.duration, Float);
        var5 *= (switch (inf) { case __ClosureCtx_14883.Ctx(_, _, __param): __param; }).cd.baseFps;
        cd2._setF(1077936128, var5, false);
        (switch (inf) { case __ClosureCtx_14883.Ctx(_, __param, _): __param; }).playReleaseSfx(null, null);
        var e: Event = (switch (inf) { case __ClosureCtx_14883.Ctx(_, _, __param): __param; })._level.lAudio.playEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/enm/enm_giant_laser_loop.wav", hxd.res.Sound); }) : hxd.res.Sound), 0.5, null, null);
        e.holdWhile((switch (inf) { case __ClosureCtx_14883.Ctx(_, _, __param): __param; }).isLasering, true, 0.2, null);
    }

    public static function __anon_29555(f: __ClosureCtx_12071): Void {
        (switch (f) { case __ClosureCtx_12071.Ctx(__param, _, _): __param; })((switch (f) { case __ClosureCtx_12071.Ctx(_, __param, _): __param; }), (switch (f) { case __ClosureCtx_12071.Ctx(_, _, __param): __param; }));
    }

    public static function __anon_29556(f: __ClosureCtx_12071): Void {
        (switch (f) { case __ClosureCtx_12071.Ctx(__param, _, _): __param; })((switch (f) { case __ClosureCtx_12071.Ctx(_, __param, _): __param; }), (switch (f) { case __ClosureCtx_12071.Ctx(_, _, __param): __param; }));
    }

    public static function __anon_29565(hand: __ClosureCtx_14905): Void {
        (switch (hand) { case __ClosureCtx_14905.Ctx(_, _, _, __param): __param; }).subColorBlink((switch (hand) { case __ClosureCtx_14905.Ctx(__param, _, _, _): __param; }).spr, (switch (hand) { case __ClosureCtx_14905.Ctx(_, __param, _, _): __param; }), 1.0, (switch (hand) { case __ClosureCtx_14905.Ctx(_, _, __param, _): __param; }));
    }

    public static function __anon_29566(hand: __ClosureCtx_14905): Void {
        (switch (hand) { case __ClosureCtx_14905.Ctx(_, _, _, __param): __param; }).subColorBlink((switch (hand) { case __ClosureCtx_14905.Ctx(__param, _, _, _): __param; }).arm.bracelet, (switch (hand) { case __ClosureCtx_14905.Ctx(_, __param, _, _): __param; }), 1.0, (switch (hand) { case __ClosureCtx_14905.Ctx(_, _, __param, _): __param; }));
    }

    public static function __anon_29567(hand: __ClosureCtx_14905): Void {
        (switch (hand) { case __ClosureCtx_14905.Ctx(_, _, _, __param): __param; }).subColorBlink((switch (hand) { case __ClosureCtx_14905.Ctx(__param, _, _, _): __param; }).arm.lower, (switch (hand) { case __ClosureCtx_14905.Ctx(_, __param, _, _): __param; }), 1.0, (switch (hand) { case __ClosureCtx_14905.Ctx(_, _, __param, _): __param; }));
    }

    public static function __anon_29568(hand: __ClosureCtx_14905): Void {
        (switch (hand) { case __ClosureCtx_14905.Ctx(_, _, _, __param): __param; }).subColorBlink((switch (hand) { case __ClosureCtx_14905.Ctx(__param, _, _, _): __param; }).arm.upper, (switch (hand) { case __ClosureCtx_14905.Ctx(_, __param, _, _): __param; }), 1.0, (switch (hand) { case __ClosureCtx_14905.Ctx(_, _, __param, _): __param; }));
    }

    public static function __anon_29569(shoulder: __ClosureCtx_14907): Void {
        (switch (shoulder) { case __ClosureCtx_14907.Ctx(_, _, _, __param): __param; }).subColorBlink((switch (shoulder) { case __ClosureCtx_14907.Ctx(__param, _, _, _): __param; }), (switch (shoulder) { case __ClosureCtx_14907.Ctx(_, __param, _, _): __param; }), 1.0, (switch (shoulder) { case __ClosureCtx_14907.Ctx(_, _, __param, _): __param; }));
    }

    public static function __anon_29570(right: __ClosureCtx_14909): Void {
        (switch (right) { case __ClosureCtx_14909.Ctx(_, _, _, _, __param): __param; }).updateSlotsGfx((switch (right) { case __ClosureCtx_14909.Ctx(__param, _, _, _, _): __param; }), (switch (right) { case __ClosureCtx_14909.Ctx(_, __param, _, _, _): __param; }));
        var pt: h2d.col.Point = (switch (right) { case __ClosureCtx_14909.Ctx(_, _, _, __param, _): __param; })[(switch (right) { case __ClosureCtx_14909.Ctx(_, __param, _, _, _): __param; }) - 1];
        (switch (right) { case __ClosureCtx_14909.Ctx(_, _, _, _, __param): __param; }).fxSlot(pt, (switch (right) { case __ClosureCtx_14909.Ctx(_, _, __param, _, _): __param; }), 30, 1.0);
    }
}
