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
        this.setAffectS(5, 99999.0, 0.0, null);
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
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/npc_speech_giant1.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/npc_speech_giant2.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/npc_speech_giant3.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/npc_speech_giant4.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/npc_speech_giant5.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/npc_speech_giant6.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/npc_speech_giant7.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/npc_speech_giant8.wav", hxd.res.Sound) : hxd.res.Sound));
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
        this.setAffectS(5, 99999.0, 0.0, null);
        HUD.ME.initBossBar(this.eye, null);
    }

    public override function initSkills(): Void {
        super.initSkills();
        var inf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("laserVise");
        var atk: tool.skill.OldMobSkill = super.createOldMobSkill(inf);
        atk.dynOnChargeStart = () -> {
        this.leftEyeTargetX = this.combatZoneCXMin * 24;
        this.rightEyeTargetX = this.combatZoneCXMax * 24;
        atk.playChargeSfx(null, null, false, 0.0, null);
        return;
    };
        atk.dynOnExecute = (__anon_29550).bind(__ClosureCtx_14883.Ctx(inf, atk, this), _);
        atk.addSurroundingCircle(20.0);
    }

    public function isLasering(): Bool {
        return this.cd.fastCheck.exists(1077936128);
    }

    public override function onBossLevelUp(): Void {
        var var34: Float;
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
        if (this.bossRushModifiers.enabled) {
            var34 = this.bossRushModifiers.onLevelUpLockTimeMultiplier;
        } else {
            var34 = 1.0;
        }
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
        var var7: LevelMap;
        var var21: Room;
        var var23: LevelMap;
        var var31: Room;
        var var33: LevelMap;
        if (this._level == null) {
            var5 = null;
        } else {
            if (this._level == null) {
                var7 = null;
            } else {
                var7 = this._level.map;
            }
            var5 = var7.getRoomAt(this.cx, this.cy);
        }
        for (m in var5.getMarkersOfType("CustomSpot")) {
            if (m.customId == id) {
                if (this._level == null) {
                    var21 = null;
                } else {
                    if (this._level == null) {
                        var23 = null;
                    } else {
                        var23 = this._level.map;
                    }
                    var21 = var23.getRoomAt(this.cx, this.cy);
                }
                this.combatZoneCXMin = var21.x + m.cx;
                if (this._level == null) {
                    var31 = null;
                } else {
                    if (this._level == null) {
                        var33 = null;
                    } else {
                        var33 = this._level.map;
                    }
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
        var var487: hl.NativeArray<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = new hl.NativeArray<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }>(1);
        var487[0] = cast { inner: 15554833, outer: 15026451 };
        var colorsData: Array<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = cast hl.types.ArrayObj.alloc(var487);
        var glowShader: GlowKey = new GlowKey(colorsData);
        (cast this.leftShoulderGlow.addShader(glowShader) : GlowKey);
        (cast this.rightShoulderGlow.addShader(glowShader) : GlowKey);
        var t: h3d.mat.Texture = (cast hxd.Res.get_loader().loadCache("textures/impulse.png", hxd.res.Image) : hxd.res.Image).toTexture();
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
        var shoulderGlow: HSprite;
        this.impulseDir = dir;
        if (right) {
            shoulderGlow = this.rightShoulderGlow;
        } else {
            shoulderGlow = this.leftShoulderGlow;
        }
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
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(1077936128);
            if (get2 != null) {
                cd2.cdList.remove(get2);
                get2.frames = 0.0;
                cd2.fastCheck.remove(get2.k);
            }
        }
        if (this.delayer != null) {
            this.delayer.cancelById("popAdds");
        }
    }

    public function applyLaser(fromX: Float, fromY: Float, toX: Float, dir: Int): Void {
        var e: tool.Team.TeamIterator;
        var var74: Float;
        var d: Float;
        var e1Cd: tool.Cooldown;
        var cdBaseFps: Float;
        var var34: Bool;
        var var130: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var var146: Bool;
        var inf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; };
        var a: tool.atk.AttackData;
        var toY: Int = this.combatZoneCYMax * 24;
        this._level.fx.giantLaserBeam(fromX, fromY, toX, toY, dir);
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
            if (var66 == 0.0) {
                var74 = (var50 - fromX) * (var50 - fromX) + (var59 - fromY) * (var59 - fromY);
            } else {
                var var83: Float = ((var50 - fromX) * (toX - fromX) + (var59 - fromY) * (toY - fromY)) / var66;
                var var85: Float = (var83 < 0.0 ? 0.0 : (var83 > 1.0 ? 1.0 : var83));
                var var87: Float = fromX + var85 * (toX - fromX);
                var var90: Float = fromY + var85 * (toY - fromY);
                var74 = (var50 - var87) * (var50 - var87) + (var59 - var90) * (var59 - var90);
            }
            d = Math.sqrt(var74);
            if (d < 6.0) {
                e1.cancelVelocities();
                var gameHero: en.Hero = this._level.game.hero;
                var dist: Float = this.combatZoneCXMid * 24 - (gameHero.cx + gameHero.xr) * 24.0;
                dir = (dist > 0.0 ? 1 : -1);
                var strength: Float = Math.max(Math.abs(dist / 24.0), 2.0);
                e1.bump(dir * strength / 30.0 * 2.0, 0.0, null);
                if (e1.life > 0 && !e1.destroyed && e1.canBeHitBy(this)) {
                    e1Cd = e1.cd;
                    cdBaseFps = e1.cd.baseFps;
                    if (e1Cd.fastCheck.exists(1654652928)) {
                        var34 = true;
                    } else {
                        var130 = Math.ffloor(cdBaseFps * 1000.0) / 1000.0;
                        get2 = e1Cd.fastCheck.get(1654652928);
                        if (get2 == null || var130 >= get2.frames || !false) {
                            if (var130 <= 0.0 && get2 != null) {
                                if (get2 != null) {
                                    e1Cd.cdList.remove(get2);
                                    get2.frames = 0.0;
                                    e1Cd.fastCheck.remove(get2.k);
                                }
                            } else {
                                if (get2 != null) {
                                    get2.frames = var130;
                                } else {
                                    cdInst = new tool.Cooldown.CdInst(1654652928, var130);
                                    e1Cd.fastCheck.set(1654652928, cdInst);
                                    e1Cd.cdList.push(cdInst);
                                }
                            }
                        }
                        var34 = false;
                    }
                    var146 = !var34;
                } else {
                    var146 = false;
                }
                if (var146) {
                    inf = super.getOldSkillInfos("laserVise");
                    a = tool.atk.AttackUtils.createFromMob(this, inf.power, null);
                    tool.atk.AttackUtils.hit(a, e1);
                }
            }
        }
    }

    public override function postUpdate(): Void {
        var var11: Bool;
        var var83: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var cd3: tool.Cooldown;
        var var123: Float;
        var var19: Bool;
        var var129: Float;
        var get3: tool.Cooldown.CdInst;
        var cdInst2: tool.Cooldown.CdInst;
        var sayTime: Float;
        var openRate: Float;
        var cd4: tool.Cooldown;
        var var210: Float;
        var get4: tool.Cooldown.CdInst;
        var cdInst3: tool.Cooldown.CdInst;
        var var241: Float;
        var var2243: Float;
        var cd5: tool.Cooldown;
        var var554: Float;
        var get5: tool.Cooldown.CdInst;
        var cdInst4: tool.Cooldown.CdInst;
        var spr5: HSprite;
        var pivot2: SpritePivot;
        var lib3: SpriteLib;
        var groupName2: String;
        var var44: LibGroup;
        var lib2: SpriteLib;
        var groupName3: String;
        var var617: LibGroup;
        var var49: FrameData;
        var jaws3: HSprite;
        var pivot3: SpritePivot;
        var lib4: SpriteLib;
        var groupName4: String;
        var var685: LibGroup;
        var lib5: SpriteLib;
        var groupName5: String;
        var var690: LibGroup;
        var var693: FrameData;
        var spr6: HSprite;
        var pivot4: SpritePivot;
        var lib6: SpriteLib;
        var groupName6: String;
        var var769: LibGroup;
        var lib7: SpriteLib;
        var groupName7: String;
        var var774: LibGroup;
        var var777: FrameData;
        var jaws4: HSprite;
        var pivot5: SpritePivot;
        var lib8: SpriteLib;
        var groupName8: String;
        var var853: LibGroup;
        var lib9: SpriteLib;
        var groupName9: String;
        var var858: LibGroup;
        var var861: FrameData;
        var spr7: HSprite;
        var pivot6: SpritePivot;
        var lib10: SpriteLib;
        var groupName10: String;
        var var944: LibGroup;
        var lib11: SpriteLib;
        var groupName11: String;
        var var949: LibGroup;
        var var952: FrameData;
        var spr8: HSprite;
        var pivot7: SpritePivot;
        var lib12: SpriteLib;
        var groupName12: String;
        var var1033: LibGroup;
        var lib13: SpriteLib;
        var groupName13: String;
        var var1038: LibGroup;
        var var1041: FrameData;
        var jaws5: HSprite;
        var pivot8: SpritePivot;
        var lib14: SpriteLib;
        var groupName14: String;
        var var1117: LibGroup;
        var lib15: SpriteLib;
        var groupName15: String;
        var var1122: LibGroup;
        var var1125: FrameData;
        var spr9: HSprite;
        var pivot9: SpritePivot;
        var lib16: SpriteLib;
        var groupName16: String;
        var var1207: LibGroup;
        var lib17: SpriteLib;
        var groupName17: String;
        var var1212: LibGroup;
        var var1215: FrameData;
        var jaws6: HSprite;
        var pivot10: SpritePivot;
        var lib18: SpriteLib;
        var groupName18: String;
        var var1291: LibGroup;
        var lib19: SpriteLib;
        var groupName19: String;
        var var1296: LibGroup;
        var var1299: FrameData;
        var spr10: HSprite;
        var pivot11: SpritePivot;
        var lib20: SpriteLib;
        var groupName20: String;
        var var1375: LibGroup;
        var lib21: SpriteLib;
        var groupName21: String;
        var var1380: LibGroup;
        var var1383: FrameData;
        var jaws7: HSprite;
        var pivot12: SpritePivot;
        var lib22: SpriteLib;
        var groupName22: String;
        var var1459: LibGroup;
        var lib23: SpriteLib;
        var groupName23: String;
        var var1464: LibGroup;
        var var1467: FrameData;
        var pivot13: SpritePivot;
        var lib24: SpriteLib;
        var groupName24: String;
        var var1543: LibGroup;
        var lib25: SpriteLib;
        var groupName25: String;
        var var1548: LibGroup;
        var var1551: FrameData;
        var ruby2: HSprite;
        var pivot14: SpritePivot;
        var lib26: SpriteLib;
        var groupName26: String;
        var var1634: LibGroup;
        var lib27: SpriteLib;
        var groupName27: String;
        var var1639: LibGroup;
        var var1642: FrameData;
        var rubyGlow2: HSprite;
        var pivot15: SpritePivot;
        var lib28: SpriteLib;
        var groupName28: String;
        var var1719: LibGroup;
        var lib29: SpriteLib;
        var groupName29: String;
        var var1724: LibGroup;
        var var1727: FrameData;
        var ruby3: HSprite;
        var pivot16: SpritePivot;
        var lib30: SpriteLib;
        var groupName30: String;
        var var1807: LibGroup;
        var lib31: SpriteLib;
        var groupName31: String;
        var var1812: LibGroup;
        var var1815: FrameData;
        var rubyGlow3: HSprite;
        var pivot17: SpritePivot;
        var lib32: SpriteLib;
        var groupName32: String;
        var var1892: LibGroup;
        var lib33: SpriteLib;
        var groupName33: String;
        var var1897: LibGroup;
        var var1900: FrameData;
        var ruby4: HSprite;
        var pivot18: SpritePivot;
        var lib34: SpriteLib;
        var groupName34: String;
        var var1977: LibGroup;
        var lib35: SpriteLib;
        var groupName35: String;
        var var1982: LibGroup;
        var var1985: FrameData;
        var rubyGlow4: HSprite;
        var pivot19: SpritePivot;
        var lib36: SpriteLib;
        var groupName36: String;
        var var2062: LibGroup;
        var lib37: SpriteLib;
        var groupName37: String;
        var var2067: LibGroup;
        var var2070: FrameData;
        var r: Float;
        var var2174: Float;
        var var2188: Bool;
        var var2193: Float;
        var get6: tool.Cooldown.CdInst;
        var cdInst5: tool.Cooldown.CdInst;
        super.postUpdate();
        this.time += super.get_tmod();
        if (this.lastGroundedHand != null) {
            this.weakenedTime += super.get_tmod() / 60.0;
        }
        if (this.cd.fastCheck.exists(1602224128)) {
            var cd2: tool.Cooldown = this.cd;
            var var76: Float = 0.05 * this.cd.baseFps;
            if (cd2.fastCheck.exists(-1625292800)) {
                var11 = true;
            } else {
                var83 = Math.ffloor(var76 * 1000.0) / 1000.0;
                get2 = cd2.fastCheck.get(-1625292800);
                if (get2 == null || var83 >= get2.frames || !false) {
                    if (var83 <= 0.0 && get2 != null) {
                        if (get2 != null) {
                            cd2.cdList.remove(get2);
                            get2.frames = 0.0;
                            cd2.fastCheck.remove(get2.k);
                        }
                    } else {
                        if (get2 != null) {
                            get2.frames = var83;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(-1625292800, var83);
                            cd2.fastCheck.set(-1625292800, cdInst);
                            cd2.cdList.push(cdInst);
                        }
                    }
                }
                var11 = false;
            }
            if (!var11) {
                this.jawsOffsetX = (2.0 + Math.random() * 2.0) * (Std.random(2) * 2 - 1);
            }
            var rate: Float = this.cd._getRatio(1602224128);
            if (rate < 0.25) {
                this.jawsOffsetY = rate / 0.25 * (cast 24);
            } else {
                if (rate < 0.75) {
                    this.jawsOffsetY = cast 24;
                    cd3 = this.cd;
                    var123 = 0.1 * this.cd.baseFps;
                    if (cd3.fastCheck.exists(-1623195648)) {
                        var19 = true;
                    } else {
                        var129 = Math.ffloor(var123 * 1000.0) / 1000.0;
                        get3 = cd3.fastCheck.get(-1623195648);
                        if (get3 == null || var129 >= get3.frames || !false) {
                            if (var129 <= 0.0 && get3 != null) {
                                if (get3 != null) {
                                    cd3.cdList.remove(get3);
                                    get3.frames = 0.0;
                                    cd3.fastCheck.remove(get3.k);
                                }
                            } else {
                                if (get3 != null) {
                                    get3.frames = var129;
                                } else {
                                    cdInst2 = new tool.Cooldown.CdInst(-1623195648, var129);
                                    cd3.fastCheck.set(-1623195648, cdInst2);
                                    cd3.cdList.push(cdInst2);
                                }
                            }
                        }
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
                sayTime = this.lastSay.ftime / 60.0;
                openRate = sayTime / 0.1;
                if (openRate > 1.0) {
                    openRate = 1.0;
                }
                this.jawsOffsetX = 0.0;
                this.jawsOffsetY = openRate * 8.0 + 2.0 * Math.sin(sayTime * 8.0 * Math.PI) * openRate;
                cd4 = this.cd;
                var210 = Math.ffloor(0.2 * this.cd.baseFps * 1000.0) / 1000.0;
                get4 = cd4.fastCheck.get(-1621098496);
                if (get4 == null || var210 >= get4.frames || !false) {
                    if (var210 <= 0.0 && get4 != null) {
                        if (get4 != null) {
                            cd4.cdList.remove(get4);
                            get4.frames = 0.0;
                            cd4.fastCheck.remove(get4.k);
                        }
                    } else {
                        if (get4 != null) {
                            get4.frames = var210;
                        } else {
                            cdInst3 = new tool.Cooldown.CdInst(-1621098496, var210);
                            cd4.fastCheck.set(-1621098496, cdInst3);
                            cd4.cdList.push(cdInst3);
                        }
                    }
                }
            } else {
                if (this.cd.fastCheck.exists(-1621098496)) {
                    this.jawsOffsetX = 0.0;
                    this.jawsOffsetY = 8.0 * this.cd._getRatio(-1621098496);
                } else {
                    if (this.lastGroundedHand != null) {
                        var241 = this.weakenedTime / 0.2;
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
                cd5 = this.cd;
                var554 = Math.ffloor(this.cd.baseFps * 1000.0) / 1000.0;
                get5 = cd5.fastCheck.get(-1619001344);
                if (get5 == null || var554 >= get5.frames || !false) {
                    if (var554 <= 0.0 && get5 != null) {
                        if (get5 != null) {
                            cd5.cdList.remove(get5);
                            get5.frames = 0.0;
                            cd5.fastCheck.remove(get5.k);
                        }
                    } else {
                        if (get5 != null) {
                            get5.frames = var554;
                        } else {
                            cdInst4 = new tool.Cooldown.CdInst(-1619001344, var554);
                            cd5.fastCheck.set(-1619001344, cdInst4);
                            cd5.cdList.push(cdInst4);
                        }
                    }
                }
            }
            if (this.cd.fastCheck.exists(-1619001344) && this.lastGroundedHand != null) {
                this.jaws.set_visible(true);
                if ((this.lastGroundedHand.cx + this.lastGroundedHand.xr) * 24.0 < this.weakenedX) {
                    spr5 = this.spr;
                    if (null != null) {
                        if (null.pages == null || null.pages.length == 0) {
                            throw "sprite sheet has no backing texture, please generate one";
                        }
                        if (spr5.allocated && spr5.lib != null) {
                            spr5.lib.removeChild(spr5);
                        }
                        spr5.lib = null;
                        if (spr5.allocated) {
                            spr5.lib.addChild(spr5);
                        }
                        if (spr5.pivot.isUndefined) {
                            pivot2 = spr5.pivot;
                            pivot2.centerFactorX = spr5.lib.defaultCenterX;
                            pivot2.centerFactorY = spr5.lib.defaultCenterY;
                            pivot2.usingFactor = true;
                            pivot2.isUndefined = false;
                        }
                    }
                    if (spr5.groupName != "leftHeadSide") {
                        spr5.groupName = "leftHeadSide";
                    }
                    if (!spr5.destroyed && spr5.lib != null && spr5.groupName != null) {
                        lib3 = spr5.lib;
                        groupName2 = spr5.groupName;
                        if (groupName2 == null) {
                            var44 = lib3.currentGroup;
                        } else {
                            var44 = lib3.groups.get(groupName2);
                        }
                        spr5.group = var44;
                        lib2 = spr5.lib;
                        groupName3 = spr5.groupName;
                        if (groupName3 == null) {
                            var617 = lib2.currentGroup;
                        } else {
                            var617 = lib2.groups.get(groupName3);
                        }
                        if (var617 == null) {
                            var49 = null;
                        } else {
                            var49 = var617.frames[var9100];
                        }
                        spr5.frameData = var49;
                        if (spr5.frameData == null) {
                            throw 'Unknown frame: ${spr5.groupName}($var9100)';
                        }
                        if (spr5.rawTile == null) {
                            spr5.rawTile = spr5.lib.pages[spr5.frameData.page].clone();
                        } else {
                            spr5.rawTile.setTexture(spr5.lib.pages[spr5.frameData.page].innerTex);
                        }
                        if (spr5.lastPage != spr5.frameData.page && spr5.onPageChange != null) {
                            spr5.onPageChange();
                        }
                        spr5.lastPage = spr5.frameData.page;
                        spr5.setFrame(var9100);
                    } else {
                        spr5.setEmptyTexture();
                    }
                    jaws3 = this.jaws;
                    if (null != null) {
                        if (null.pages == null || null.pages.length == 0) {
                            throw "sprite sheet has no backing texture, please generate one";
                        }
                        if (jaws3.allocated && jaws3.lib != null) {
                            jaws3.lib.removeChild(jaws3);
                        }
                        jaws3.lib = null;
                        if (jaws3.allocated) {
                            jaws3.lib.addChild(jaws3);
                        }
                        if (jaws3.pivot.isUndefined) {
                            pivot3 = jaws3.pivot;
                            pivot3.centerFactorX = jaws3.lib.defaultCenterX;
                            pivot3.centerFactorY = jaws3.lib.defaultCenterY;
                            pivot3.usingFactor = true;
                            pivot3.isUndefined = false;
                        }
                    }
                    if (jaws3.groupName != "leftMouthSide") {
                        jaws3.groupName = "leftMouthSide";
                    }
                    if (!jaws3.destroyed && jaws3.lib != null && jaws3.groupName != null) {
                        lib4 = jaws3.lib;
                        groupName4 = jaws3.groupName;
                        if (groupName4 == null) {
                            var685 = lib4.currentGroup;
                        } else {
                            var685 = lib4.groups.get(groupName4);
                        }
                        jaws3.group = var685;
                        lib5 = jaws3.lib;
                        groupName5 = jaws3.groupName;
                        if (groupName5 == null) {
                            var690 = lib5.currentGroup;
                        } else {
                            var690 = lib5.groups.get(groupName5);
                        }
                        if (var690 == null) {
                            var693 = null;
                        } else {
                            var693 = var690.frames[var9100];
                        }
                        jaws3.frameData = var693;
                        if (jaws3.frameData == null) {
                            throw 'Unknown frame: ${jaws3.groupName}($var9100)';
                        }
                        if (jaws3.rawTile == null) {
                            jaws3.rawTile = jaws3.lib.pages[jaws3.frameData.page].clone();
                        } else {
                            jaws3.rawTile.setTexture(jaws3.lib.pages[jaws3.frameData.page].innerTex);
                        }
                        if (jaws3.lastPage != jaws3.frameData.page && jaws3.onPageChange != null) {
                            jaws3.onPageChange();
                        }
                        jaws3.lastPage = jaws3.frameData.page;
                        jaws3.setFrame(var9100);
                    } else {
                        jaws3.setEmptyTexture();
                    }
                } else {
                    spr6 = this.spr;
                    if (null != null) {
                        if (null.pages == null || null.pages.length == 0) {
                            throw "sprite sheet has no backing texture, please generate one";
                        }
                        if (spr6.allocated && spr6.lib != null) {
                            spr6.lib.removeChild(spr6);
                        }
                        spr6.lib = null;
                        if (spr6.allocated) {
                            spr6.lib.addChild(spr6);
                        }
                        if (spr6.pivot.isUndefined) {
                            pivot4 = spr6.pivot;
                            pivot4.centerFactorX = spr6.lib.defaultCenterX;
                            pivot4.centerFactorY = spr6.lib.defaultCenterY;
                            pivot4.usingFactor = true;
                            pivot4.isUndefined = false;
                        }
                    }
                    if (spr6.groupName != "rightHeadSide") {
                        spr6.groupName = "rightHeadSide";
                    }
                    if (!spr6.destroyed && spr6.lib != null && spr6.groupName != null) {
                        lib6 = spr6.lib;
                        groupName6 = spr6.groupName;
                        if (groupName6 == null) {
                            var769 = lib6.currentGroup;
                        } else {
                            var769 = lib6.groups.get(groupName6);
                        }
                        spr6.group = var769;
                        lib7 = spr6.lib;
                        groupName7 = spr6.groupName;
                        if (groupName7 == null) {
                            var774 = lib7.currentGroup;
                        } else {
                            var774 = lib7.groups.get(groupName7);
                        }
                        if (var774 == null) {
                            var777 = null;
                        } else {
                            var777 = var774.frames[var9100];
                        }
                        spr6.frameData = var777;
                        if (spr6.frameData == null) {
                            throw 'Unknown frame: ${spr6.groupName}($var9100)';
                        }
                        if (spr6.rawTile == null) {
                            spr6.rawTile = spr6.lib.pages[spr6.frameData.page].clone();
                        } else {
                            spr6.rawTile.setTexture(spr6.lib.pages[spr6.frameData.page].innerTex);
                        }
                        if (spr6.lastPage != spr6.frameData.page && spr6.onPageChange != null) {
                            spr6.onPageChange();
                        }
                        spr6.lastPage = spr6.frameData.page;
                        spr6.setFrame(var9100);
                    } else {
                        spr6.setEmptyTexture();
                    }
                    jaws4 = this.jaws;
                    if (null != null) {
                        if (null.pages == null || null.pages.length == 0) {
                            throw "sprite sheet has no backing texture, please generate one";
                        }
                        if (jaws4.allocated && jaws4.lib != null) {
                            jaws4.lib.removeChild(jaws4);
                        }
                        jaws4.lib = null;
                        if (jaws4.allocated) {
                            jaws4.lib.addChild(jaws4);
                        }
                        if (jaws4.pivot.isUndefined) {
                            pivot5 = jaws4.pivot;
                            pivot5.centerFactorX = jaws4.lib.defaultCenterX;
                            pivot5.centerFactorY = jaws4.lib.defaultCenterY;
                            pivot5.usingFactor = true;
                            pivot5.isUndefined = false;
                        }
                    }
                    if (jaws4.groupName != "rightMouthSide") {
                        jaws4.groupName = "rightMouthSide";
                    }
                    if (!jaws4.destroyed && jaws4.lib != null && jaws4.groupName != null) {
                        lib8 = jaws4.lib;
                        groupName8 = jaws4.groupName;
                        if (groupName8 == null) {
                            var853 = lib8.currentGroup;
                        } else {
                            var853 = lib8.groups.get(groupName8);
                        }
                        jaws4.group = var853;
                        lib9 = jaws4.lib;
                        groupName9 = jaws4.groupName;
                        if (groupName9 == null) {
                            var858 = lib9.currentGroup;
                        } else {
                            var858 = lib9.groups.get(groupName9);
                        }
                        if (var858 == null) {
                            var861 = null;
                        } else {
                            var861 = var858.frames[var9100];
                        }
                        jaws4.frameData = var861;
                        if (jaws4.frameData == null) {
                            throw 'Unknown frame: ${jaws4.groupName}($var9100)';
                        }
                        if (jaws4.rawTile == null) {
                            jaws4.rawTile = jaws4.lib.pages[jaws4.frameData.page].clone();
                        } else {
                            jaws4.rawTile.setTexture(jaws4.lib.pages[jaws4.frameData.page].innerTex);
                        }
                        if (jaws4.lastPage != jaws4.frameData.page && jaws4.onPageChange != null) {
                            jaws4.onPageChange();
                        }
                        jaws4.lastPage = jaws4.frameData.page;
                        jaws4.setFrame(var9100);
                    } else {
                        jaws4.setEmptyTexture();
                    }
                }
            } else {
                if (this.cd.fastCheck.exists(1077936128)) {
                    this.jaws.set_visible(false);
                    spr7 = this.spr;
                    if (null != null) {
                        if (null.pages == null || null.pages.length == 0) {
                            throw "sprite sheet has no backing texture, please generate one";
                        }
                        if (spr7.allocated && spr7.lib != null) {
                            spr7.lib.removeChild(spr7);
                        }
                        spr7.lib = null;
                        if (spr7.allocated) {
                            spr7.lib.addChild(spr7);
                        }
                        if (spr7.pivot.isUndefined) {
                            pivot6 = spr7.pivot;
                            pivot6.centerFactorX = spr7.lib.defaultCenterX;
                            pivot6.centerFactorY = spr7.lib.defaultCenterY;
                            pivot6.usingFactor = true;
                            pivot6.isUndefined = false;
                        }
                    }
                    if (spr7.groupName != "headMiddle") {
                        spr7.groupName = "headMiddle";
                    }
                    if (!spr7.destroyed && spr7.lib != null && spr7.groupName != null) {
                        lib10 = spr7.lib;
                        groupName10 = spr7.groupName;
                        if (groupName10 == null) {
                            var944 = lib10.currentGroup;
                        } else {
                            var944 = lib10.groups.get(groupName10);
                        }
                        spr7.group = var944;
                        lib11 = spr7.lib;
                        groupName11 = spr7.groupName;
                        if (groupName11 == null) {
                            var949 = lib11.currentGroup;
                        } else {
                            var949 = lib11.groups.get(groupName11);
                        }
                        if (var949 == null) {
                            var952 = null;
                        } else {
                            var952 = var949.frames[var9100];
                        }
                        spr7.frameData = var952;
                        if (spr7.frameData == null) {
                            throw 'Unknown frame: ${spr7.groupName}($var9100)';
                        }
                        if (spr7.rawTile == null) {
                            spr7.rawTile = spr7.lib.pages[spr7.frameData.page].clone();
                        } else {
                            spr7.rawTile.setTexture(spr7.lib.pages[spr7.frameData.page].innerTex);
                        }
                        if (spr7.lastPage != spr7.frameData.page && spr7.onPageChange != null) {
                            spr7.onPageChange();
                        }
                        spr7.lastPage = spr7.frameData.page;
                        spr7.setFrame(var9100);
                    } else {
                        spr7.setEmptyTexture();
                    }
                } else {
                    if (this.stableHeroTime > 0.2) {
                        if (this.stableHeroTime < 0.3 && this.stableHeroSide != heroSide) {
                            spr8 = this.spr;
                            if (null != null) {
                                if (null.pages == null || null.pages.length == 0) {
                                    throw "sprite sheet has no backing texture, please generate one";
                                }
                                if (spr8.allocated && spr8.lib != null) {
                                    spr8.lib.removeChild(spr8);
                                }
                                spr8.lib = null;
                                if (spr8.allocated) {
                                    spr8.lib.addChild(spr8);
                                }
                                if (spr8.pivot.isUndefined) {
                                    pivot7 = spr8.pivot;
                                    pivot7.centerFactorX = spr8.lib.defaultCenterX;
                                    pivot7.centerFactorY = spr8.lib.defaultCenterY;
                                    pivot7.usingFactor = true;
                                    pivot7.isUndefined = false;
                                }
                            }
                            if (spr8.groupName != "headMiddle") {
                                spr8.groupName = "headMiddle";
                            }
                            if (!spr8.destroyed && spr8.lib != null && spr8.groupName != null) {
                                lib12 = spr8.lib;
                                groupName12 = spr8.groupName;
                                if (groupName12 == null) {
                                    var1033 = lib12.currentGroup;
                                } else {
                                    var1033 = lib12.groups.get(groupName12);
                                }
                                spr8.group = var1033;
                                lib13 = spr8.lib;
                                groupName13 = spr8.groupName;
                                if (groupName13 == null) {
                                    var1038 = lib13.currentGroup;
                                } else {
                                    var1038 = lib13.groups.get(groupName13);
                                }
                                if (var1038 == null) {
                                    var1041 = null;
                                } else {
                                    var1041 = var1038.frames[var9100];
                                }
                                spr8.frameData = var1041;
                                if (spr8.frameData == null) {
                                    throw 'Unknown frame: ${spr8.groupName}($var9100)';
                                }
                                if (spr8.rawTile == null) {
                                    spr8.rawTile = spr8.lib.pages[spr8.frameData.page].clone();
                                } else {
                                    spr8.rawTile.setTexture(spr8.lib.pages[spr8.frameData.page].innerTex);
                                }
                                if (spr8.lastPage != spr8.frameData.page && spr8.onPageChange != null) {
                                    spr8.onPageChange();
                                }
                                spr8.lastPage = spr8.frameData.page;
                                spr8.setFrame(var9100);
                            } else {
                                spr8.setEmptyTexture();
                            }
                            jaws5 = this.jaws;
                            if (null != null) {
                                if (null.pages == null || null.pages.length == 0) {
                                    throw "sprite sheet has no backing texture, please generate one";
                                }
                                if (jaws5.allocated && jaws5.lib != null) {
                                    jaws5.lib.removeChild(jaws5);
                                }
                                jaws5.lib = null;
                                if (jaws5.allocated) {
                                    jaws5.lib.addChild(jaws5);
                                }
                                if (jaws5.pivot.isUndefined) {
                                    pivot8 = jaws5.pivot;
                                    pivot8.centerFactorX = jaws5.lib.defaultCenterX;
                                    pivot8.centerFactorY = jaws5.lib.defaultCenterY;
                                    pivot8.usingFactor = true;
                                    pivot8.isUndefined = false;
                                }
                            }
                            if (jaws5.groupName != "rightMouthSide") {
                                jaws5.groupName = "rightMouthSide";
                            }
                            if (!jaws5.destroyed && jaws5.lib != null && jaws5.groupName != null) {
                                lib14 = jaws5.lib;
                                groupName14 = jaws5.groupName;
                                if (groupName14 == null) {
                                    var1117 = lib14.currentGroup;
                                } else {
                                    var1117 = lib14.groups.get(groupName14);
                                }
                                jaws5.group = var1117;
                                lib15 = jaws5.lib;
                                groupName15 = jaws5.groupName;
                                if (groupName15 == null) {
                                    var1122 = lib15.currentGroup;
                                } else {
                                    var1122 = lib15.groups.get(groupName15);
                                }
                                if (var1122 == null) {
                                    var1125 = null;
                                } else {
                                    var1125 = var1122.frames[var9100];
                                }
                                jaws5.frameData = var1125;
                                if (jaws5.frameData == null) {
                                    throw 'Unknown frame: ${jaws5.groupName}($var9100)';
                                }
                                if (jaws5.rawTile == null) {
                                    jaws5.rawTile = jaws5.lib.pages[jaws5.frameData.page].clone();
                                } else {
                                    jaws5.rawTile.setTexture(jaws5.lib.pages[jaws5.frameData.page].innerTex);
                                }
                                if (jaws5.lastPage != jaws5.frameData.page && jaws5.onPageChange != null) {
                                    jaws5.onPageChange();
                                }
                                jaws5.lastPage = jaws5.frameData.page;
                                jaws5.setFrame(var9100);
                            } else {
                                jaws5.setEmptyTexture();
                            }
                            this.jaws.set_visible(false);
                        } else {
                            this.jaws.set_visible(true);
                            if (heroSide) {
                                spr9 = this.spr;
                                if (null != null) {
                                    if (null.pages == null || null.pages.length == 0) {
                                        throw "sprite sheet has no backing texture, please generate one";
                                    }
                                    if (spr9.allocated && spr9.lib != null) {
                                        spr9.lib.removeChild(spr9);
                                    }
                                    spr9.lib = null;
                                    if (spr9.allocated) {
                                        spr9.lib.addChild(spr9);
                                    }
                                    if (spr9.pivot.isUndefined) {
                                        pivot9 = spr9.pivot;
                                        pivot9.centerFactorX = spr9.lib.defaultCenterX;
                                        pivot9.centerFactorY = spr9.lib.defaultCenterY;
                                        pivot9.usingFactor = true;
                                        pivot9.isUndefined = false;
                                    }
                                }
                                if (spr9.groupName != "rightHeadSide") {
                                    spr9.groupName = "rightHeadSide";
                                }
                                if (!spr9.destroyed && spr9.lib != null && spr9.groupName != null) {
                                    lib16 = spr9.lib;
                                    groupName16 = spr9.groupName;
                                    if (groupName16 == null) {
                                        var1207 = lib16.currentGroup;
                                    } else {
                                        var1207 = lib16.groups.get(groupName16);
                                    }
                                    spr9.group = var1207;
                                    lib17 = spr9.lib;
                                    groupName17 = spr9.groupName;
                                    if (groupName17 == null) {
                                        var1212 = lib17.currentGroup;
                                    } else {
                                        var1212 = lib17.groups.get(groupName17);
                                    }
                                    if (var1212 == null) {
                                        var1215 = null;
                                    } else {
                                        var1215 = var1212.frames[var9100];
                                    }
                                    spr9.frameData = var1215;
                                    if (spr9.frameData == null) {
                                        throw 'Unknown frame: ${spr9.groupName}($var9100)';
                                    }
                                    if (spr9.rawTile == null) {
                                        spr9.rawTile = spr9.lib.pages[spr9.frameData.page].clone();
                                    } else {
                                        spr9.rawTile.setTexture(spr9.lib.pages[spr9.frameData.page].innerTex);
                                    }
                                    if (spr9.lastPage != spr9.frameData.page && spr9.onPageChange != null) {
                                        spr9.onPageChange();
                                    }
                                    spr9.lastPage = spr9.frameData.page;
                                    spr9.setFrame(var9100);
                                } else {
                                    spr9.setEmptyTexture();
                                }
                                jaws6 = this.jaws;
                                if (null != null) {
                                    if (null.pages == null || null.pages.length == 0) {
                                        throw "sprite sheet has no backing texture, please generate one";
                                    }
                                    if (jaws6.allocated && jaws6.lib != null) {
                                        jaws6.lib.removeChild(jaws6);
                                    }
                                    jaws6.lib = null;
                                    if (jaws6.allocated) {
                                        jaws6.lib.addChild(jaws6);
                                    }
                                    if (jaws6.pivot.isUndefined) {
                                        pivot10 = jaws6.pivot;
                                        pivot10.centerFactorX = jaws6.lib.defaultCenterX;
                                        pivot10.centerFactorY = jaws6.lib.defaultCenterY;
                                        pivot10.usingFactor = true;
                                        pivot10.isUndefined = false;
                                    }
                                }
                                if (jaws6.groupName != "rightMouthSide") {
                                    jaws6.groupName = "rightMouthSide";
                                }
                                if (!jaws6.destroyed && jaws6.lib != null && jaws6.groupName != null) {
                                    lib18 = jaws6.lib;
                                    groupName18 = jaws6.groupName;
                                    if (groupName18 == null) {
                                        var1291 = lib18.currentGroup;
                                    } else {
                                        var1291 = lib18.groups.get(groupName18);
                                    }
                                    jaws6.group = var1291;
                                    lib19 = jaws6.lib;
                                    groupName19 = jaws6.groupName;
                                    if (groupName19 == null) {
                                        var1296 = lib19.currentGroup;
                                    } else {
                                        var1296 = lib19.groups.get(groupName19);
                                    }
                                    if (var1296 == null) {
                                        var1299 = null;
                                    } else {
                                        var1299 = var1296.frames[var9100];
                                    }
                                    jaws6.frameData = var1299;
                                    if (jaws6.frameData == null) {
                                        throw 'Unknown frame: ${jaws6.groupName}($var9100)';
                                    }
                                    if (jaws6.rawTile == null) {
                                        jaws6.rawTile = jaws6.lib.pages[jaws6.frameData.page].clone();
                                    } else {
                                        jaws6.rawTile.setTexture(jaws6.lib.pages[jaws6.frameData.page].innerTex);
                                    }
                                    if (jaws6.lastPage != jaws6.frameData.page && jaws6.onPageChange != null) {
                                        jaws6.onPageChange();
                                    }
                                    jaws6.lastPage = jaws6.frameData.page;
                                    jaws6.setFrame(var9100);
                                } else {
                                    jaws6.setEmptyTexture();
                                }
                            } else {
                                spr10 = this.spr;
                                if (null != null) {
                                    if (null.pages == null || null.pages.length == 0) {
                                        throw "sprite sheet has no backing texture, please generate one";
                                    }
                                    if (spr10.allocated && spr10.lib != null) {
                                        spr10.lib.removeChild(spr10);
                                    }
                                    spr10.lib = null;
                                    if (spr10.allocated) {
                                        spr10.lib.addChild(spr10);
                                    }
                                    if (spr10.pivot.isUndefined) {
                                        pivot11 = spr10.pivot;
                                        pivot11.centerFactorX = spr10.lib.defaultCenterX;
                                        pivot11.centerFactorY = spr10.lib.defaultCenterY;
                                        pivot11.usingFactor = true;
                                        pivot11.isUndefined = false;
                                    }
                                }
                                if (spr10.groupName != "leftHeadSide") {
                                    spr10.groupName = "leftHeadSide";
                                }
                                if (!spr10.destroyed && spr10.lib != null && spr10.groupName != null) {
                                    lib20 = spr10.lib;
                                    groupName20 = spr10.groupName;
                                    if (groupName20 == null) {
                                        var1375 = lib20.currentGroup;
                                    } else {
                                        var1375 = lib20.groups.get(groupName20);
                                    }
                                    spr10.group = var1375;
                                    lib21 = spr10.lib;
                                    groupName21 = spr10.groupName;
                                    if (groupName21 == null) {
                                        var1380 = lib21.currentGroup;
                                    } else {
                                        var1380 = lib21.groups.get(groupName21);
                                    }
                                    if (var1380 == null) {
                                        var1383 = null;
                                    } else {
                                        var1383 = var1380.frames[var9100];
                                    }
                                    spr10.frameData = var1383;
                                    if (spr10.frameData == null) {
                                        throw 'Unknown frame: ${spr10.groupName}($var9100)';
                                    }
                                    if (spr10.rawTile == null) {
                                        spr10.rawTile = spr10.lib.pages[spr10.frameData.page].clone();
                                    } else {
                                        spr10.rawTile.setTexture(spr10.lib.pages[spr10.frameData.page].innerTex);
                                    }
                                    if (spr10.lastPage != spr10.frameData.page && spr10.onPageChange != null) {
                                        spr10.onPageChange();
                                    }
                                    spr10.lastPage = spr10.frameData.page;
                                    spr10.setFrame(var9100);
                                } else {
                                    spr10.setEmptyTexture();
                                }
                                jaws7 = this.jaws;
                                if (null != null) {
                                    if (null.pages == null || null.pages.length == 0) {
                                        throw "sprite sheet has no backing texture, please generate one";
                                    }
                                    if (jaws7.allocated && jaws7.lib != null) {
                                        jaws7.lib.removeChild(jaws7);
                                    }
                                    jaws7.lib = null;
                                    if (jaws7.allocated) {
                                        jaws7.lib.addChild(jaws7);
                                    }
                                    if (jaws7.pivot.isUndefined) {
                                        pivot12 = jaws7.pivot;
                                        pivot12.centerFactorX = jaws7.lib.defaultCenterX;
                                        pivot12.centerFactorY = jaws7.lib.defaultCenterY;
                                        pivot12.usingFactor = true;
                                        pivot12.isUndefined = false;
                                    }
                                }
                                if (jaws7.groupName != "leftMouthSide") {
                                    jaws7.groupName = "leftMouthSide";
                                }
                                if (!jaws7.destroyed && jaws7.lib != null && jaws7.groupName != null) {
                                    lib22 = jaws7.lib;
                                    groupName22 = jaws7.groupName;
                                    if (groupName22 == null) {
                                        var1459 = lib22.currentGroup;
                                    } else {
                                        var1459 = lib22.groups.get(groupName22);
                                    }
                                    jaws7.group = var1459;
                                    lib23 = jaws7.lib;
                                    groupName23 = jaws7.groupName;
                                    if (groupName23 == null) {
                                        var1464 = lib23.currentGroup;
                                    } else {
                                        var1464 = lib23.groups.get(groupName23);
                                    }
                                    if (var1464 == null) {
                                        var1467 = null;
                                    } else {
                                        var1467 = var1464.frames[var9100];
                                    }
                                    jaws7.frameData = var1467;
                                    if (jaws7.frameData == null) {
                                        throw 'Unknown frame: ${jaws7.groupName}($var9100)';
                                    }
                                    if (jaws7.rawTile == null) {
                                        jaws7.rawTile = jaws7.lib.pages[jaws7.frameData.page].clone();
                                    } else {
                                        jaws7.rawTile.setTexture(jaws7.lib.pages[jaws7.frameData.page].innerTex);
                                    }
                                    if (jaws7.lastPage != jaws7.frameData.page && jaws7.onPageChange != null) {
                                        jaws7.onPageChange();
                                    }
                                    jaws7.lastPage = jaws7.frameData.page;
                                    jaws7.setFrame(var9100);
                                } else {
                                    jaws7.setEmptyTexture();
                                }
                            }
                            this.stableHeroSide = heroSide;
                        }
                    }
                }
            }
            this.lastHeroSide = heroSide;
        } else {
            var jaws8: HSprite = this.jaws;
            if (null != null) {
                if (null.pages == null || null.pages.length == 0) {
                    throw "sprite sheet has no backing texture, please generate one";
                }
                if (jaws8.allocated && jaws8.lib != null) {
                    jaws8.lib.removeChild(jaws8);
                }
                jaws8.lib = null;
                if (jaws8.allocated) {
                    jaws8.lib.addChild(jaws8);
                }
                if (jaws8.pivot.isUndefined) {
                    pivot13 = jaws8.pivot;
                    pivot13.centerFactorX = jaws8.lib.defaultCenterX;
                    pivot13.centerFactorY = jaws8.lib.defaultCenterY;
                    pivot13.usingFactor = true;
                    pivot13.isUndefined = false;
                }
            }
            if (jaws8.groupName != "leftMouthSide") {
                jaws8.groupName = "leftMouthSide";
            }
            if (!jaws8.destroyed && jaws8.lib != null && jaws8.groupName != null) {
                lib24 = jaws8.lib;
                groupName24 = jaws8.groupName;
                if (groupName24 == null) {
                    var1543 = lib24.currentGroup;
                } else {
                    var1543 = lib24.groups.get(groupName24);
                }
                jaws8.group = var1543;
                lib25 = jaws8.lib;
                groupName25 = jaws8.groupName;
                if (groupName25 == null) {
                    var1548 = lib25.currentGroup;
                } else {
                    var1548 = lib25.groups.get(groupName25);
                }
                if (var1548 == null) {
                    var1551 = null;
                } else {
                    var1551 = var1548.frames[var9100];
                }
                jaws8.frameData = var1551;
                if (jaws8.frameData == null) {
                    throw 'Unknown frame: ${jaws8.groupName}($var9100)';
                }
                if (jaws8.rawTile == null) {
                    jaws8.rawTile = jaws8.lib.pages[jaws8.frameData.page].clone();
                } else {
                    jaws8.rawTile.setTexture(jaws8.lib.pages[jaws8.frameData.page].innerTex);
                }
                if (jaws8.lastPage != jaws8.frameData.page && jaws8.onPageChange != null) {
                    jaws8.onPageChange();
                }
                jaws8.lastPage = jaws8.frameData.page;
                jaws8.setFrame(var9100);
            } else {
                jaws8.setEmptyTexture();
            }
            this.jaws.set_visible(true);
        }
        if (this.ruby != null) {
            if (this.spr.groupName == "rightHeadSide") {
                ruby2 = this.ruby;
                if (null != null) {
                    if (null.pages == null || null.pages.length == 0) {
                        throw "sprite sheet has no backing texture, please generate one";
                    }
                    if (ruby2.allocated && ruby2.lib != null) {
                        ruby2.lib.removeChild(ruby2);
                    }
                    ruby2.lib = null;
                    if (ruby2.allocated) {
                        ruby2.lib.addChild(ruby2);
                    }
                    if (ruby2.pivot.isUndefined) {
                        pivot14 = ruby2.pivot;
                        pivot14.centerFactorX = ruby2.lib.defaultCenterX;
                        pivot14.centerFactorY = ruby2.lib.defaultCenterY;
                        pivot14.usingFactor = true;
                        pivot14.isUndefined = false;
                    }
                }
                if (ruby2.groupName != "rubyRight") {
                    ruby2.groupName = "rubyRight";
                }
                if (!ruby2.destroyed && ruby2.lib != null && ruby2.groupName != null) {
                    lib26 = ruby2.lib;
                    groupName26 = ruby2.groupName;
                    if (groupName26 == null) {
                        var1634 = lib26.currentGroup;
                    } else {
                        var1634 = lib26.groups.get(groupName26);
                    }
                    ruby2.group = var1634;
                    lib27 = ruby2.lib;
                    groupName27 = ruby2.groupName;
                    if (groupName27 == null) {
                        var1639 = lib27.currentGroup;
                    } else {
                        var1639 = lib27.groups.get(groupName27);
                    }
                    if (var1639 == null) {
                        var1642 = null;
                    } else {
                        var1642 = var1639.frames[0];
                    }
                    ruby2.frameData = var1642;
                    if (ruby2.frameData == null) {
                        throw 'Unknown frame: ${ruby2.groupName}(${0})';
                    }
                    if (ruby2.rawTile == null) {
                        ruby2.rawTile = ruby2.lib.pages[ruby2.frameData.page].clone();
                    } else {
                        ruby2.rawTile.setTexture(ruby2.lib.pages[ruby2.frameData.page].innerTex);
                    }
                    if (ruby2.lastPage != ruby2.frameData.page && ruby2.onPageChange != null) {
                        ruby2.onPageChange();
                    }
                    ruby2.lastPage = ruby2.frameData.page;
                    ruby2.setFrame(0);
                } else {
                    ruby2.setEmptyTexture();
                }
                rubyGlow2 = this.rubyGlow;
                if (null != null) {
                    if (null.pages == null || null.pages.length == 0) {
                        throw "sprite sheet has no backing texture, please generate one";
                    }
                    if (rubyGlow2.allocated && rubyGlow2.lib != null) {
                        rubyGlow2.lib.removeChild(rubyGlow2);
                    }
                    rubyGlow2.lib = null;
                    if (rubyGlow2.allocated) {
                        rubyGlow2.lib.addChild(rubyGlow2);
                    }
                    if (rubyGlow2.pivot.isUndefined) {
                        pivot15 = rubyGlow2.pivot;
                        pivot15.centerFactorX = rubyGlow2.lib.defaultCenterX;
                        pivot15.centerFactorY = rubyGlow2.lib.defaultCenterY;
                        pivot15.usingFactor = true;
                        pivot15.isUndefined = false;
                    }
                }
                if (rubyGlow2.groupName != "rubyRightAdd") {
                    rubyGlow2.groupName = "rubyRightAdd";
                }
                if (!rubyGlow2.destroyed && rubyGlow2.lib != null && rubyGlow2.groupName != null) {
                    lib28 = rubyGlow2.lib;
                    groupName28 = rubyGlow2.groupName;
                    if (groupName28 == null) {
                        var1719 = lib28.currentGroup;
                    } else {
                        var1719 = lib28.groups.get(groupName28);
                    }
                    rubyGlow2.group = var1719;
                    lib29 = rubyGlow2.lib;
                    groupName29 = rubyGlow2.groupName;
                    if (groupName29 == null) {
                        var1724 = lib29.currentGroup;
                    } else {
                        var1724 = lib29.groups.get(groupName29);
                    }
                    if (var1724 == null) {
                        var1727 = null;
                    } else {
                        var1727 = var1724.frames[0];
                    }
                    rubyGlow2.frameData = var1727;
                    if (rubyGlow2.frameData == null) {
                        throw 'Unknown frame: ${rubyGlow2.groupName}(${0})';
                    }
                    if (rubyGlow2.rawTile == null) {
                        rubyGlow2.rawTile = rubyGlow2.lib.pages[rubyGlow2.frameData.page].clone();
                    } else {
                        rubyGlow2.rawTile.setTexture(rubyGlow2.lib.pages[rubyGlow2.frameData.page].innerTex);
                    }
                    if (rubyGlow2.lastPage != rubyGlow2.frameData.page && rubyGlow2.onPageChange != null) {
                        rubyGlow2.onPageChange();
                    }
                    rubyGlow2.lastPage = rubyGlow2.frameData.page;
                    rubyGlow2.setFrame(0);
                } else {
                    rubyGlow2.setEmptyTexture();
                }
            } else {
                if (this.spr.groupName == "headMiddle") {
                    ruby3 = this.ruby;
                    if (null != null) {
                        if (null.pages == null || null.pages.length == 0) {
                            throw "sprite sheet has no backing texture, please generate one";
                        }
                        if (ruby3.allocated && ruby3.lib != null) {
                            ruby3.lib.removeChild(ruby3);
                        }
                        ruby3.lib = null;
                        if (ruby3.allocated) {
                            ruby3.lib.addChild(ruby3);
                        }
                        if (ruby3.pivot.isUndefined) {
                            pivot16 = ruby3.pivot;
                            pivot16.centerFactorX = ruby3.lib.defaultCenterX;
                            pivot16.centerFactorY = ruby3.lib.defaultCenterY;
                            pivot16.usingFactor = true;
                            pivot16.isUndefined = false;
                        }
                    }
                    if (ruby3.groupName != "rubyMiddle") {
                        ruby3.groupName = "rubyMiddle";
                    }
                    if (!ruby3.destroyed && ruby3.lib != null && ruby3.groupName != null) {
                        lib30 = ruby3.lib;
                        groupName30 = ruby3.groupName;
                        if (groupName30 == null) {
                            var1807 = lib30.currentGroup;
                        } else {
                            var1807 = lib30.groups.get(groupName30);
                        }
                        ruby3.group = var1807;
                        lib31 = ruby3.lib;
                        groupName31 = ruby3.groupName;
                        if (groupName31 == null) {
                            var1812 = lib31.currentGroup;
                        } else {
                            var1812 = lib31.groups.get(groupName31);
                        }
                        if (var1812 == null) {
                            var1815 = null;
                        } else {
                            var1815 = var1812.frames[0];
                        }
                        ruby3.frameData = var1815;
                        if (ruby3.frameData == null) {
                            throw 'Unknown frame: ${ruby3.groupName}(${0})';
                        }
                        if (ruby3.rawTile == null) {
                            ruby3.rawTile = ruby3.lib.pages[ruby3.frameData.page].clone();
                        } else {
                            ruby3.rawTile.setTexture(ruby3.lib.pages[ruby3.frameData.page].innerTex);
                        }
                        if (ruby3.lastPage != ruby3.frameData.page && ruby3.onPageChange != null) {
                            ruby3.onPageChange();
                        }
                        ruby3.lastPage = ruby3.frameData.page;
                        ruby3.setFrame(0);
                    } else {
                        ruby3.setEmptyTexture();
                    }
                    rubyGlow3 = this.rubyGlow;
                    if (null != null) {
                        if (null.pages == null || null.pages.length == 0) {
                            throw "sprite sheet has no backing texture, please generate one";
                        }
                        if (rubyGlow3.allocated && rubyGlow3.lib != null) {
                            rubyGlow3.lib.removeChild(rubyGlow3);
                        }
                        rubyGlow3.lib = null;
                        if (rubyGlow3.allocated) {
                            rubyGlow3.lib.addChild(rubyGlow3);
                        }
                        if (rubyGlow3.pivot.isUndefined) {
                            pivot17 = rubyGlow3.pivot;
                            pivot17.centerFactorX = rubyGlow3.lib.defaultCenterX;
                            pivot17.centerFactorY = rubyGlow3.lib.defaultCenterY;
                            pivot17.usingFactor = true;
                            pivot17.isUndefined = false;
                        }
                    }
                    if (rubyGlow3.groupName != "rubyMiddleAdd") {
                        rubyGlow3.groupName = "rubyMiddleAdd";
                    }
                    if (!rubyGlow3.destroyed && rubyGlow3.lib != null && rubyGlow3.groupName != null) {
                        lib32 = rubyGlow3.lib;
                        groupName32 = rubyGlow3.groupName;
                        if (groupName32 == null) {
                            var1892 = lib32.currentGroup;
                        } else {
                            var1892 = lib32.groups.get(groupName32);
                        }
                        rubyGlow3.group = var1892;
                        lib33 = rubyGlow3.lib;
                        groupName33 = rubyGlow3.groupName;
                        if (groupName33 == null) {
                            var1897 = lib33.currentGroup;
                        } else {
                            var1897 = lib33.groups.get(groupName33);
                        }
                        if (var1897 == null) {
                            var1900 = null;
                        } else {
                            var1900 = var1897.frames[0];
                        }
                        rubyGlow3.frameData = var1900;
                        if (rubyGlow3.frameData == null) {
                            throw 'Unknown frame: ${rubyGlow3.groupName}(${0})';
                        }
                        if (rubyGlow3.rawTile == null) {
                            rubyGlow3.rawTile = rubyGlow3.lib.pages[rubyGlow3.frameData.page].clone();
                        } else {
                            rubyGlow3.rawTile.setTexture(rubyGlow3.lib.pages[rubyGlow3.frameData.page].innerTex);
                        }
                        if (rubyGlow3.lastPage != rubyGlow3.frameData.page && rubyGlow3.onPageChange != null) {
                            rubyGlow3.onPageChange();
                        }
                        rubyGlow3.lastPage = rubyGlow3.frameData.page;
                        rubyGlow3.setFrame(0);
                    } else {
                        rubyGlow3.setEmptyTexture();
                    }
                } else {
                    ruby4 = this.ruby;
                    if (null != null) {
                        if (null.pages == null || null.pages.length == 0) {
                            throw "sprite sheet has no backing texture, please generate one";
                        }
                        if (ruby4.allocated && ruby4.lib != null) {
                            ruby4.lib.removeChild(ruby4);
                        }
                        ruby4.lib = null;
                        if (ruby4.allocated) {
                            ruby4.lib.addChild(ruby4);
                        }
                        if (ruby4.pivot.isUndefined) {
                            pivot18 = ruby4.pivot;
                            pivot18.centerFactorX = ruby4.lib.defaultCenterX;
                            pivot18.centerFactorY = ruby4.lib.defaultCenterY;
                            pivot18.usingFactor = true;
                            pivot18.isUndefined = false;
                        }
                    }
                    if (ruby4.groupName != "rubyLeft") {
                        ruby4.groupName = "rubyLeft";
                    }
                    if (!ruby4.destroyed && ruby4.lib != null && ruby4.groupName != null) {
                        lib34 = ruby4.lib;
                        groupName34 = ruby4.groupName;
                        if (groupName34 == null) {
                            var1977 = lib34.currentGroup;
                        } else {
                            var1977 = lib34.groups.get(groupName34);
                        }
                        ruby4.group = var1977;
                        lib35 = ruby4.lib;
                        groupName35 = ruby4.groupName;
                        if (groupName35 == null) {
                            var1982 = lib35.currentGroup;
                        } else {
                            var1982 = lib35.groups.get(groupName35);
                        }
                        if (var1982 == null) {
                            var1985 = null;
                        } else {
                            var1985 = var1982.frames[0];
                        }
                        ruby4.frameData = var1985;
                        if (ruby4.frameData == null) {
                            throw 'Unknown frame: ${ruby4.groupName}(${0})';
                        }
                        if (ruby4.rawTile == null) {
                            ruby4.rawTile = ruby4.lib.pages[ruby4.frameData.page].clone();
                        } else {
                            ruby4.rawTile.setTexture(ruby4.lib.pages[ruby4.frameData.page].innerTex);
                        }
                        if (ruby4.lastPage != ruby4.frameData.page && ruby4.onPageChange != null) {
                            ruby4.onPageChange();
                        }
                        ruby4.lastPage = ruby4.frameData.page;
                        ruby4.setFrame(0);
                    } else {
                        ruby4.setEmptyTexture();
                    }
                    rubyGlow4 = this.rubyGlow;
                    if (null != null) {
                        if (null.pages == null || null.pages.length == 0) {
                            throw "sprite sheet has no backing texture, please generate one";
                        }
                        if (rubyGlow4.allocated && rubyGlow4.lib != null) {
                            rubyGlow4.lib.removeChild(rubyGlow4);
                        }
                        rubyGlow4.lib = null;
                        if (rubyGlow4.allocated) {
                            rubyGlow4.lib.addChild(rubyGlow4);
                        }
                        if (rubyGlow4.pivot.isUndefined) {
                            pivot19 = rubyGlow4.pivot;
                            pivot19.centerFactorX = rubyGlow4.lib.defaultCenterX;
                            pivot19.centerFactorY = rubyGlow4.lib.defaultCenterY;
                            pivot19.usingFactor = true;
                            pivot19.isUndefined = false;
                        }
                    }
                    if (rubyGlow4.groupName != "rubyLeftAdd") {
                        rubyGlow4.groupName = "rubyLeftAdd";
                    }
                    if (!rubyGlow4.destroyed && rubyGlow4.lib != null && rubyGlow4.groupName != null) {
                        lib36 = rubyGlow4.lib;
                        groupName36 = rubyGlow4.groupName;
                        if (groupName36 == null) {
                            var2062 = lib36.currentGroup;
                        } else {
                            var2062 = lib36.groups.get(groupName36);
                        }
                        rubyGlow4.group = var2062;
                        lib37 = rubyGlow4.lib;
                        groupName37 = rubyGlow4.groupName;
                        if (groupName37 == null) {
                            var2067 = lib37.currentGroup;
                        } else {
                            var2067 = lib37.groups.get(groupName37);
                        }
                        if (var2067 == null) {
                            var2070 = null;
                        } else {
                            var2070 = var2067.frames[0];
                        }
                        rubyGlow4.frameData = var2070;
                        if (rubyGlow4.frameData == null) {
                            throw 'Unknown frame: ${rubyGlow4.groupName}(${0})';
                        }
                        if (rubyGlow4.rawTile == null) {
                            rubyGlow4.rawTile = rubyGlow4.lib.pages[rubyGlow4.frameData.page].clone();
                        } else {
                            rubyGlow4.rawTile.setTexture(rubyGlow4.lib.pages[rubyGlow4.frameData.page].innerTex);
                        }
                        if (rubyGlow4.lastPage != rubyGlow4.frameData.page && rubyGlow4.onPageChange != null) {
                            rubyGlow4.onPageChange();
                        }
                        rubyGlow4.lastPage = rubyGlow4.frameData.page;
                        rubyGlow4.setFrame(0);
                    } else {
                        rubyGlow4.setEmptyTexture();
                    }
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
            if (chargingOldSkill.chargeF <= 0.01) {
                r = 1.0;
            } else {
                var2174 = 1.0 - chargingOldSkill.chargeF / (chargingOldSkill.chargeMaxF * chargingOldSkill.chargeMul);
                r = (var2174 < 0.0 ? 0.0 : (var2174 > 1.0 ? 1.0 : var2174));
            }
            var toY: Int = this.combatZoneCYMax * 24;
            var cd6: tool.Cooldown = this.cd;
            var var2184: Float = 0.03 * this.cd.baseFps;
            if (cd6.fastCheck.exists(1656750080)) {
                var2188 = true;
            } else {
                var2193 = Math.ffloor(var2184 * 1000.0) / 1000.0;
                get6 = cd6.fastCheck.get(1656750080);
                if (get6 == null || var2193 >= get6.frames || !false) {
                    if (var2193 <= 0.0 && get6 != null) {
                        if (get6 != null) {
                            cd6.cdList.remove(get6);
                            get6.frames = 0.0;
                            cd6.fastCheck.remove(get6.k);
                        }
                    } else {
                        if (get6 != null) {
                            get6.frames = var2193;
                        } else {
                            cdInst5 = new tool.Cooldown.CdInst(1656750080, var2193);
                            cd6.fastCheck.set(1656750080, cdInst5);
                            cd6.cdList.push(cdInst5);
                        }
                    }
                }
                var2188 = false;
            }
            if (!var2188) {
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
            this._level.lAudio.playEventOn((cast hxd.Res.get_loader().loadCache("sfx/enm/enm_giant_stalactite.wav", hxd.res.Sound) : hxd.res.Sound), this, null, null, null);
            bu.initOrigin(x, y);
            return;
        }
    }

    public function createStalactiteWave(): Void {
        var v: Float;
        var var19: (Void -> Void);
        var var127: (Void -> Void);
        var cdInst: tool.Cooldown.CdInst;
        var NOISE_FREQS: Array<Float> = [1.0, 2.0, 4.0, 8.0, 16.0, 32.0];
        var NOISE_WEIGHTS: Array<Float> = [0.2, 0.5, 1.0, 0.7, 0.5, 0.4];
        var wid: Int = this.combatZoneCXMax - this.combatZoneCXMin >> 1;
        var rmap: RandMap = new RandMap(wid, NOISE_FREQS, NOISE_WEIGHTS, null);
        for (i in 0...wid) {
            v = rmap.data[i];
            var19 = (__anon_29555).bind(__ClosureCtx_12071.Ctx(this.createStalactite, this.combatZoneCXMin * 24 + i * 2 * 24, this.combatZoneCYMin * 24));
            this.delayer.addS(null, var19, v * 2.0);
        }
        rmap.shuffle();
        for (i in 0...wid) {
            v = rmap.data[i];
            var127 = (__anon_29556).bind(__ClosureCtx_12071.Ctx(this.createStalactite, this.combatZoneCXMin * 24 + i * 2 * 24, this.combatZoneCYMin * 24));
            this.delayer.addS(null, var127, 3.0 + v * 2.0);
        }
        var cd2: tool.Cooldown = this.cd;
        var var140: Float = Math.ffloor(3.0 * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(-1633681408);
        if (get2 == null || var140 >= get2.frames || !false) {
            if (var140 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var140;
                } else {
                    cdInst = new tool.Cooldown.CdInst(-1633681408, var140);
                    cd2.fastCheck.set(-1633681408, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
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
        var cdInst: tool.Cooldown.CdInst;
        var var29: (Void -> Float);
        var var31: ((Float) -> Void);
        var cdInst2: tool.Cooldown.CdInst;
        super.onScream();
        this._level.viewport.shakeS(3.0, 3.0, 3.0);
        var cd2: tool.Cooldown = this.cd;
        var var43: Float = Math.ffloor(2.0 * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(1602224128);
        if (get2 == null || var43 >= get2.frames || !false) {
            if (var43 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var43;
                } else {
                    cdInst = new tool.Cooldown.CdInst(1602224128, var43);
                    cd2.fastCheck.set(1602224128, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
        this._level.lAudio.playEvent((cast hxd.Res.get_loader().loadCache("sfx/cine/rtc_giant_shout.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null);
        if (!this._level.game.hasCinematic()) {
            var viewport2: Viewport = this._level.viewport;
            var tw2: Tweenie = viewport2.tw;
            var var28: (Void -> Dynamic) = () -> viewport2.zoom;
            if (var28 == null) {
                var29 = null;
            } else {
                var29 = () -> cast(var28(), Float);
            }
            var var30: ((Dynamic) -> Void) = (var1) -> viewport2.set_zoom(cast(var1, Float));
            var31 = var30;
            tw2.create_(var29, var31, null, 1.1, null, 1500.0).update(viewport2.updateSizes);
            var cd3: tool.Cooldown = this.cd;
            var var75: Float = Math.ffloor(0.5 * this.cd.baseFps * 1000.0) / 1000.0;
            var get3: tool.Cooldown.CdInst = cd3.fastCheck.get(1837105152);
            if (get3 == null || var75 >= get3.frames || !false) {
                if (var75 <= 0.0 && get3 != null) {
                    if (get3 != null) {
                        cd3.cdList.remove(get3);
                        get3.frames = 0.0;
                        cd3.fastCheck.remove(get3.k);
                    }
                } else {
                    if (get3 != null) {
                        get3.frames = var75;
                    } else {
                        cdInst2 = new tool.Cooldown.CdInst(1837105152, var75);
                        cd3.fastCheck.set(1837105152, cdInst2);
                        cd3.cdList.push(cdInst2);
                    }
                }
            }
        }
    }

    public override function onCooldownEnd(k: String, idx: Int): Void {
        var h: en.Hero;
        var viewport2: Viewport;
        var tw2: Tweenie;
        var var23: (Void -> Dynamic);
        var var24: (Void -> Float);
        var var25: ((Dynamic) -> Void);
        var var26: ((Float) -> Void);
        super.onCooldownEnd(k, idx);
        switch (k) {
            case "screamBump":
                var var42: Int = 0;
                var var11: Array<en.Hero> = pr.Level.inlineL41(this._level.entitiesByClass, 60929);
                while (true) {
                    if (var42 >= var11.length) {
                        break;
                    }
                    h = var11[var42];
                    var42++;
                    h.cancelVelocities();
                    h.setAffectS(8, 1.0, 0.0, null);
                }
            case "screaming":
                if (!this._level.game.hasCinematic()) {
                    viewport2 = this._level.viewport;
                    tw2 = viewport2.tw;
                    var23 = () -> viewport2.zoom;
                    if (var23 == null) {
                        var24 = null;
                    } else {
                        var24 = () -> cast(var23(), Float);
                    }
                    var25 = (var1) -> viewport2.set_zoom(cast(var1, Float));
                    var26 = var25;
                    tw2.create_(var24, var26, null, 1.0, null, 500.0).update(viewport2.updateSizes);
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
        var i: Int;
        var a: Float;
        var d: Float;
        var assetsFxTile: tool.FxTileCache;
        var var25: Array<Dynamic>;
        var p: HParticle;
        var var111: Float;
        var var118: Float;
        var var125: Float;
        var var130: Float;
        var var131: Float;
        var var145: Float;
        var var152: Float;
        var var164: Float;
        var var168: Float;
        var var169: Float;
        var var182: Float;
        var var189: Float;
        var var195: Float;
        var s: Float = radius / 24.0;
        this.portalAng += super.get_tmod() * 0.2;
        var n: Int = 20 + Std.random(5);
        for (i in 0...n) {
            a = this.portalAng + 6.28 * i / n + Math.random() * 0.1 * (Std.random(2) * 2 - 1);
            d = radius * (0.7 + Math.random() * 0.30000000000000004);
            assetsFxTile = Assets.fxTile;
            var25 = assetsFxTile._fxDirt;
            p = this.particlePool.alloc(this.sbFxAdd, assetsFxTile._fxDirt[Std.random(assetsFxTile._fxDirt.length)], x + Math.cos(a) * d * 0.5 + Math.random() * 3.0 * (Std.random(2) * 2 - 1), y + Math.sin(a) * d + Math.random() * 3.0 * (Std.random(2) * 2 - 1), false, null, null);
            var111 = 0.25 + Math.random() * 0.55;
            var118 = Std.random(2) * 2 - 1;
            p.scaleX = p.scaleY = var111 * var118 * s;
            var125 = 16777215 >>> 16;
            var130 = ((c >>> 16) - var125) * 1.0;
            var131 = var125 + var130;
            p.r = Std.int((var125 + var130 > 0.0 ? var131 + 0.5 : (var131 < 0.0 ? var131 - 0.5 : 0.0))) / 255.0;
            var145 = 16777215 >>> 8 & 255;
            var152 = var145 + ((c >>> 8 & 255) - var145) * 1.0;
            p.g = Std.int((var152 > 0.0 ? var152 + 0.5 : (var152 < 0.0 ? var152 - 0.5 : 0.0))) / 255.0;
            var164 = 16777215 & 255;
            var168 = ((c & 255) - var164) * 1.0;
            var169 = var164 + var168;
            p.b = Std.int((var164 + var168 > 0.0 ? var169 + 0.5 : (var169 < 0.0 ? var169 - 0.5 : 0.0))) / 255.0;
            var182 = 0.85 + Math.random() * 0.15000000000000002;
            if (var182 < p.a) {
                p.a = var182;
            }
            p.maxAlpha = var182;
            var189 = a + 1.57 + 0.7 * dir;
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
            var var255: Float = c >>> 16;
            var var262: Float = var255 + ((0 >>> 16) - var255) * var252;
            var var267: Float = c >>> 8 & 255;
            var var276: Float = var267 + ((0 >>> 8 & 255) - var267) * var252;
            var var279: Float = c & 255;
            var var286: Float = var279 + ((0 & 255) - var279) * var252;
            var var309: Int = Std.int((var262 > 0.0 ? var262 + 0.5 : (var262 < 0.0 ? var262 - 0.5 : 0.0))) << 16 | Std.int((var276 > 0.0 ? var276 + 0.5 : (var276 < 0.0 ? var276 - 0.5 : 0.0))) << 8 | Std.int((var286 > 0.0 ? var286 + 0.5 : (var286 < 0.0 ? var286 - 0.5 : 0.0)));
            var var314: Float = 16777215 >>> 16;
            var var317: Float = var309 >>> 16;
            var var320: Float = var314 + (var317 - var314) * 1.0;
            p.r = Std.int((var314 + (var317 - var314) * 1.0 > 0.0 ? var320 + 0.5 : (var320 < 0.0 ? var320 - 0.5 : 0.0))) / 255.0;
            var var334: Float = 16777215 >>> 8 & 255;
            var var43: Float = var309 >>> 8 & 255;
            var var341: Float = var334 + (var43 - var334) * 1.0;
            p.g = Std.int((var334 + (var43 - var334) * 1.0 > 0.0 ? var341 + 0.5 : (var341 < 0.0 ? var341 - 0.5 : 0.0))) / 255.0;
            var var353: Float = 16777215 & 255;
            var var45: Float = var309 & 255;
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
            var var457: Float = c >>> 16;
            var var464: Float = var457 + ((0 >>> 16) - var457) * var454;
            var var469: Float = c >>> 8 & 255;
            var var478: Float = var469 + ((0 >>> 8 & 255) - var469) * var454;
            var var481: Float = c & 255;
            var var488: Float = var481 + ((0 & 255) - var481) * var454;
            var var511: Int = Std.int((var464 > 0.0 ? var464 + 0.5 : (var464 < 0.0 ? var464 - 0.5 : 0.0))) << 16 | Std.int((var478 > 0.0 ? var478 + 0.5 : (var478 < 0.0 ? var478 - 0.5 : 0.0))) << 8 | Std.int((var488 > 0.0 ? var488 + 0.5 : (var488 < 0.0 ? var488 - 0.5 : 0.0)));
            var var516: Float = 16777215 >>> 16;
            var var519: Float = var511 >>> 16;
            var var522: Float = var516 + (var519 - var516) * 1.0;
            p.r = Std.int((var516 + (var519 - var516) * 1.0 > 0.0 ? var522 + 0.5 : (var522 < 0.0 ? var522 - 0.5 : 0.0))) / 255.0;
            var var537: Float = 16777215 >>> 8 & 255;
            var var542: Float = var511 >>> 8 & 255;
            var var545: Float = var537 + (var542 - var537) * 1.0;
            p.g = Std.int((var537 + (var542 - var537) * 1.0 > 0.0 ? var545 + 0.5 : (var545 < 0.0 ? var545 - 0.5 : 0.0))) / 255.0;
            var var558: Float = 16777215 & 255;
            var var561: Float = var511 & 255;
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
        var p: HParticle;
        var i: Int = 0;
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
        var var18: (Void -> Float);
        var var20: ((Float) -> Void);
        if (this.destroyed || s == null) {
            return;
        }
        if (s.get_colorMatrix() == null) {
            s.set_colorMatrix(h3d.Matrix.I());
        }
        var blinkPow: Array<Null<Float>> = [pow_];
        var tw2: Tweenie = this.tw;
        var var17: (Void -> Dynamic) = () -> blinkPow[0];
        if (var17 == null) {
            var18 = null;
        } else {
            var18 = () -> cast(var17(), Float);
        }
        var var19: ((Dynamic) -> Void) = (_setV) -> blinkPow[0] = _setV;
        var20 = var19;
        var _tween: Tween = Tweenie.inlineL357(tw2, var18, var20, null, 0.0, cast(t, Float) * 1000.0);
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
        var var17: Bool;
        var cdInst: tool.Cooldown.CdInst;
        var cd2: tool.Cooldown = this.cd;
        var var47: Int = -1631584256 | (uid & 2097151);
        var var48: Float = 0.02 * this.cd.baseFps;
        if (cd2.fastCheck.exists(var47)) {
            var17 = true;
        } else {
            var var51: Float = Math.ffloor(var48 * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(var47);
            if (get2 == null || var51 >= get2.frames || !false) {
                if (var51 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        cd2.cdList.remove(get2);
                        get2.frames = 0.0;
                        cd2.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var51;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(var47, var51);
                        cd2.fastCheck.set(var47, cdInst);
                        cd2.cdList.push(cdInst);
                    }
                }
            }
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
            var var96: Float = ((c >>> 16) - var92) * 1.0;
            var var97: Float = var92 + var96;
            p.r = Std.int((var92 + var96 > 0.0 ? var97 + 0.5 : (var97 < 0.0 ? var97 - 0.5 : 0.0))) / 255.0;
            var var111: Float = 16777215 >>> 8 & 255;
            var var118: Float = var111 + ((c >>> 8 & 255) - var111) * 1.0;
            p.g = Std.int((var118 > 0.0 ? var118 + 0.5 : (var118 < 0.0 ? var118 - 0.5 : 0.0))) / 255.0;
            var var130: Float = 16777215 & 255;
            var var134: Float = ((c & 255) - var130) * 1.0;
            var var135: Float = var130 + var134;
            p.b = Std.int((var130 + var134 > 0.0 ? var135 + 0.5 : (var135 < 0.0 ? var135 - 0.5 : 0.0))) / 255.0;
            p.scaleX = 1.75 + Math.random() * 0.5;
            p.rotation = a;
            p.set_lifeS(0.05 + Math.random() * 0.05);
        }
    }

    public function updateSlotsGfx(right: Bool, level_: Int): Void {
        var rightShoulderSlots2: HSprite;
        var assetsGameElements: SpriteLib;
        var pivot2: SpritePivot;
        var lib3: SpriteLib;
        var groupName2: String;
        var var19: LibGroup;
        var lib2: SpriteLib;
        var groupName3: String;
        var var57: LibGroup;
        var var24: FrameData;
        var rightShoulderFx2: HSprite;
        var assetsGameElements2: SpriteLib;
        var pivot3: SpritePivot;
        var lib4: SpriteLib;
        var groupName4: String;
        var var127: LibGroup;
        var lib5: SpriteLib;
        var groupName5: String;
        var var132: LibGroup;
        var var135: FrameData;
        var rightShoulderSlots3: HSprite;
        var get2: SpriteLib;
        var var189: String;
        var pivot4: SpritePivot;
        var lib6: SpriteLib;
        var groupName6: String;
        var var221: LibGroup;
        var lib7: SpriteLib;
        var groupName7: String;
        var var226: LibGroup;
        var var229: FrameData;
        var rightShoulderFx3: HSprite;
        var get3: SpriteLib;
        var var285: String;
        var pivot5: SpritePivot;
        var lib8: SpriteLib;
        var groupName8: String;
        var var317: LibGroup;
        var lib9: SpriteLib;
        var groupName9: String;
        var var322: LibGroup;
        var var325: FrameData;
        var leftShoulderSlots2: HSprite;
        var assetsGameElements3: SpriteLib;
        var pivot6: SpritePivot;
        var lib10: SpriteLib;
        var groupName10: String;
        var var405: LibGroup;
        var lib11: SpriteLib;
        var groupName11: String;
        var var410: LibGroup;
        var var413: FrameData;
        var leftShoulderFx2: HSprite;
        var assetsGameElements4: SpriteLib;
        var pivot7: SpritePivot;
        var lib12: SpriteLib;
        var groupName12: String;
        var var491: LibGroup;
        var lib13: SpriteLib;
        var groupName13: String;
        var var496: LibGroup;
        var var499: FrameData;
        var leftShoulderSlots3: HSprite;
        var get4: SpriteLib;
        var var554: String;
        var pivot8: SpritePivot;
        var lib14: SpriteLib;
        var groupName14: String;
        var var586: LibGroup;
        var lib15: SpriteLib;
        var groupName15: String;
        var var591: LibGroup;
        var var594: FrameData;
        var leftShoulderFx3: HSprite;
        var get5: SpriteLib;
        var var651: String;
        var pivot9: SpritePivot;
        var lib16: SpriteLib;
        var groupName16: String;
        var var683: LibGroup;
        var lib17: SpriteLib;
        var groupName17: String;
        var var688: LibGroup;
        var var691: FrameData;
        if (right) {
            if (this.rightSuperCharges == 0) {
                rightShoulderSlots2 = this.rightShoulderSlots;
                assetsGameElements = Assets.gameElements;
                if (assetsGameElements != null) {
                    if (assetsGameElements.pages == null || assetsGameElements.pages.length == 0) {
                        throw "sprite sheet has no backing texture, please generate one";
                    }
                    if (rightShoulderSlots2.allocated && rightShoulderSlots2.lib != null) {
                        rightShoulderSlots2.lib.removeChild(rightShoulderSlots2);
                    }
                    rightShoulderSlots2.lib = assetsGameElements;
                    if (rightShoulderSlots2.allocated) {
                        rightShoulderSlots2.lib.addChild(rightShoulderSlots2);
                    }
                    if (rightShoulderSlots2.pivot.isUndefined) {
                        pivot2 = rightShoulderSlots2.pivot;
                        pivot2.centerFactorX = rightShoulderSlots2.lib.defaultCenterX;
                        pivot2.centerFactorY = rightShoulderSlots2.lib.defaultCenterY;
                        pivot2.usingFactor = true;
                        pivot2.isUndefined = false;
                    }
                }
                if (rightShoulderSlots2.groupName != "empty") {
                    rightShoulderSlots2.groupName = "empty";
                }
                if (!rightShoulderSlots2.destroyed && rightShoulderSlots2.lib != null && rightShoulderSlots2.groupName != null) {
                    lib3 = rightShoulderSlots2.lib;
                    groupName2 = rightShoulderSlots2.groupName;
                    if (groupName2 == null) {
                        var19 = lib3.currentGroup;
                    } else {
                        var19 = lib3.groups.get(groupName2);
                    }
                    rightShoulderSlots2.group = var19;
                    lib2 = rightShoulderSlots2.lib;
                    groupName3 = rightShoulderSlots2.groupName;
                    if (groupName3 == null) {
                        var57 = lib2.currentGroup;
                    } else {
                        var57 = lib2.groups.get(groupName3);
                    }
                    if (var57 == null) {
                        var24 = null;
                    } else {
                        var24 = var57.frames[0];
                    }
                    rightShoulderSlots2.frameData = var24;
                    if (rightShoulderSlots2.frameData == null) {
                        throw 'Unknown frame: ${rightShoulderSlots2.groupName}(${0})';
                    }
                    if (rightShoulderSlots2.rawTile == null) {
                        rightShoulderSlots2.rawTile = rightShoulderSlots2.lib.pages[rightShoulderSlots2.frameData.page].clone();
                    } else {
                        rightShoulderSlots2.rawTile.setTexture(rightShoulderSlots2.lib.pages[rightShoulderSlots2.frameData.page].innerTex);
                    }
                    if (rightShoulderSlots2.lastPage != rightShoulderSlots2.frameData.page && rightShoulderSlots2.onPageChange != null) {
                        rightShoulderSlots2.onPageChange();
                    }
                    rightShoulderSlots2.lastPage = rightShoulderSlots2.frameData.page;
                    rightShoulderSlots2.setFrame(0);
                } else {
                    rightShoulderSlots2.setEmptyTexture();
                }
                rightShoulderFx2 = this.rightShoulderFx;
                assetsGameElements2 = Assets.gameElements;
                if (assetsGameElements2 != null) {
                    if (assetsGameElements2.pages == null || assetsGameElements2.pages.length == 0) {
                        throw "sprite sheet has no backing texture, please generate one";
                    }
                    if (rightShoulderFx2.allocated && rightShoulderFx2.lib != null) {
                        rightShoulderFx2.lib.removeChild(rightShoulderFx2);
                    }
                    rightShoulderFx2.lib = assetsGameElements2;
                    if (rightShoulderFx2.allocated) {
                        rightShoulderFx2.lib.addChild(rightShoulderFx2);
                    }
                    if (rightShoulderFx2.pivot.isUndefined) {
                        pivot3 = rightShoulderFx2.pivot;
                        pivot3.centerFactorX = rightShoulderFx2.lib.defaultCenterX;
                        pivot3.centerFactorY = rightShoulderFx2.lib.defaultCenterY;
                        pivot3.usingFactor = true;
                        pivot3.isUndefined = false;
                    }
                }
                if (rightShoulderFx2.groupName != "empty") {
                    rightShoulderFx2.groupName = "empty";
                }
                if (!rightShoulderFx2.destroyed && rightShoulderFx2.lib != null && rightShoulderFx2.groupName != null) {
                    lib4 = rightShoulderFx2.lib;
                    groupName4 = rightShoulderFx2.groupName;
                    if (groupName4 == null) {
                        var127 = lib4.currentGroup;
                    } else {
                        var127 = lib4.groups.get(groupName4);
                    }
                    rightShoulderFx2.group = var127;
                    lib5 = rightShoulderFx2.lib;
                    groupName5 = rightShoulderFx2.groupName;
                    if (groupName5 == null) {
                        var132 = lib5.currentGroup;
                    } else {
                        var132 = lib5.groups.get(groupName5);
                    }
                    if (var132 == null) {
                        var135 = null;
                    } else {
                        var135 = var132.frames[0];
                    }
                    rightShoulderFx2.frameData = var135;
                    if (rightShoulderFx2.frameData == null) {
                        throw 'Unknown frame: ${rightShoulderFx2.groupName}(${0})';
                    }
                    if (rightShoulderFx2.rawTile == null) {
                        rightShoulderFx2.rawTile = rightShoulderFx2.lib.pages[rightShoulderFx2.frameData.page].clone();
                    } else {
                        rightShoulderFx2.rawTile.setTexture(rightShoulderFx2.lib.pages[rightShoulderFx2.frameData.page].innerTex);
                    }
                    if (rightShoulderFx2.lastPage != rightShoulderFx2.frameData.page && rightShoulderFx2.onPageChange != null) {
                        rightShoulderFx2.onPageChange();
                    }
                    rightShoulderFx2.lastPage = rightShoulderFx2.frameData.page;
                    rightShoulderFx2.setFrame(0);
                } else {
                    rightShoulderFx2.setEmptyTexture();
                }
            } else {
                rightShoulderSlots3 = this.rightShoulderSlots;
                get2 = Assets.lib.get("atlas/giant.atlas");
                var189 = "rightShoulderCharge" + this.rightSuperCharges;
                if (get2 != null) {
                    if (get2.pages == null || get2.pages.length == 0) {
                        throw "sprite sheet has no backing texture, please generate one";
                    }
                    if (var189 == null) {
                        rightShoulderSlots3.groupName = null;
                        rightShoulderSlots3.group = null;
                        rightShoulderSlots3.frameData = null;
                    }
                    if (rightShoulderSlots3.allocated && rightShoulderSlots3.lib != null) {
                        rightShoulderSlots3.lib.removeChild(rightShoulderSlots3);
                    }
                    rightShoulderSlots3.lib = get2;
                    if (rightShoulderSlots3.allocated) {
                        rightShoulderSlots3.lib.addChild(rightShoulderSlots3);
                    }
                    if (rightShoulderSlots3.pivot.isUndefined) {
                        pivot4 = rightShoulderSlots3.pivot;
                        pivot4.centerFactorX = rightShoulderSlots3.lib.defaultCenterX;
                        pivot4.centerFactorY = rightShoulderSlots3.lib.defaultCenterY;
                        pivot4.usingFactor = true;
                        pivot4.isUndefined = false;
                    }
                }
                if (var189 != null && var189 != rightShoulderSlots3.groupName) {
                    rightShoulderSlots3.groupName = var189;
                }
                if (!rightShoulderSlots3.destroyed && rightShoulderSlots3.lib != null && rightShoulderSlots3.groupName != null) {
                    lib6 = rightShoulderSlots3.lib;
                    groupName6 = rightShoulderSlots3.groupName;
                    if (groupName6 == null) {
                        var221 = lib6.currentGroup;
                    } else {
                        var221 = lib6.groups.get(groupName6);
                    }
                    rightShoulderSlots3.group = var221;
                    lib7 = rightShoulderSlots3.lib;
                    groupName7 = rightShoulderSlots3.groupName;
                    if (groupName7 == null) {
                        var226 = lib7.currentGroup;
                    } else {
                        var226 = lib7.groups.get(groupName7);
                    }
                    if (var226 == null) {
                        var229 = null;
                    } else {
                        var229 = var226.frames[0];
                    }
                    rightShoulderSlots3.frameData = var229;
                    if (rightShoulderSlots3.frameData == null) {
                        throw 'Unknown frame: ${rightShoulderSlots3.groupName}(${0})';
                    }
                    if (rightShoulderSlots3.rawTile == null) {
                        rightShoulderSlots3.rawTile = rightShoulderSlots3.lib.pages[rightShoulderSlots3.frameData.page].clone();
                    } else {
                        rightShoulderSlots3.rawTile.setTexture(rightShoulderSlots3.lib.pages[rightShoulderSlots3.frameData.page].innerTex);
                    }
                    if (rightShoulderSlots3.lastPage != rightShoulderSlots3.frameData.page && rightShoulderSlots3.onPageChange != null) {
                        rightShoulderSlots3.onPageChange();
                    }
                    rightShoulderSlots3.lastPage = rightShoulderSlots3.frameData.page;
                    rightShoulderSlots3.setFrame(0);
                } else {
                    rightShoulderSlots3.setEmptyTexture();
                }
                rightShoulderFx3 = this.rightShoulderFx;
                get3 = Assets.lib.get("atlas/giant.atlas");
                var285 = "rightShoulderCharge" + this.rightSuperCharges + "Glow";
                if (get3 != null) {
                    if (get3.pages == null || get3.pages.length == 0) {
                        throw "sprite sheet has no backing texture, please generate one";
                    }
                    if (var285 == null) {
                        rightShoulderFx3.groupName = null;
                        rightShoulderFx3.group = null;
                        rightShoulderFx3.frameData = null;
                    }
                    if (rightShoulderFx3.allocated && rightShoulderFx3.lib != null) {
                        rightShoulderFx3.lib.removeChild(rightShoulderFx3);
                    }
                    rightShoulderFx3.lib = get3;
                    if (rightShoulderFx3.allocated) {
                        rightShoulderFx3.lib.addChild(rightShoulderFx3);
                    }
                    if (rightShoulderFx3.pivot.isUndefined) {
                        pivot5 = rightShoulderFx3.pivot;
                        pivot5.centerFactorX = rightShoulderFx3.lib.defaultCenterX;
                        pivot5.centerFactorY = rightShoulderFx3.lib.defaultCenterY;
                        pivot5.usingFactor = true;
                        pivot5.isUndefined = false;
                    }
                }
                if (var285 != null && var285 != rightShoulderFx3.groupName) {
                    rightShoulderFx3.groupName = var285;
                }
                if (!rightShoulderFx3.destroyed && rightShoulderFx3.lib != null && rightShoulderFx3.groupName != null) {
                    lib8 = rightShoulderFx3.lib;
                    groupName8 = rightShoulderFx3.groupName;
                    if (groupName8 == null) {
                        var317 = lib8.currentGroup;
                    } else {
                        var317 = lib8.groups.get(groupName8);
                    }
                    rightShoulderFx3.group = var317;
                    lib9 = rightShoulderFx3.lib;
                    groupName9 = rightShoulderFx3.groupName;
                    if (groupName9 == null) {
                        var322 = lib9.currentGroup;
                    } else {
                        var322 = lib9.groups.get(groupName9);
                    }
                    if (var322 == null) {
                        var325 = null;
                    } else {
                        var325 = var322.frames[0];
                    }
                    rightShoulderFx3.frameData = var325;
                    if (rightShoulderFx3.frameData == null) {
                        throw 'Unknown frame: ${rightShoulderFx3.groupName}(${0})';
                    }
                    if (rightShoulderFx3.rawTile == null) {
                        rightShoulderFx3.rawTile = rightShoulderFx3.lib.pages[rightShoulderFx3.frameData.page].clone();
                    } else {
                        rightShoulderFx3.rawTile.setTexture(rightShoulderFx3.lib.pages[rightShoulderFx3.frameData.page].innerTex);
                    }
                    if (rightShoulderFx3.lastPage != rightShoulderFx3.frameData.page && rightShoulderFx3.onPageChange != null) {
                        rightShoulderFx3.onPageChange();
                    }
                    rightShoulderFx3.lastPage = rightShoulderFx3.frameData.page;
                    rightShoulderFx3.setFrame(0);
                } else {
                    rightShoulderFx3.setEmptyTexture();
                }
            }
        } else {
            if (this.leftSuperCharges == 0) {
                leftShoulderSlots2 = this.leftShoulderSlots;
                assetsGameElements3 = Assets.gameElements;
                if (assetsGameElements3 != null) {
                    if (assetsGameElements3.pages == null || assetsGameElements3.pages.length == 0) {
                        throw "sprite sheet has no backing texture, please generate one";
                    }
                    if (leftShoulderSlots2.allocated && leftShoulderSlots2.lib != null) {
                        leftShoulderSlots2.lib.removeChild(leftShoulderSlots2);
                    }
                    leftShoulderSlots2.lib = assetsGameElements3;
                    if (leftShoulderSlots2.allocated) {
                        leftShoulderSlots2.lib.addChild(leftShoulderSlots2);
                    }
                    if (leftShoulderSlots2.pivot.isUndefined) {
                        pivot6 = leftShoulderSlots2.pivot;
                        pivot6.centerFactorX = leftShoulderSlots2.lib.defaultCenterX;
                        pivot6.centerFactorY = leftShoulderSlots2.lib.defaultCenterY;
                        pivot6.usingFactor = true;
                        pivot6.isUndefined = false;
                    }
                }
                if (leftShoulderSlots2.groupName != "empty") {
                    leftShoulderSlots2.groupName = "empty";
                }
                if (!leftShoulderSlots2.destroyed && leftShoulderSlots2.lib != null && leftShoulderSlots2.groupName != null) {
                    lib10 = leftShoulderSlots2.lib;
                    groupName10 = leftShoulderSlots2.groupName;
                    if (groupName10 == null) {
                        var405 = lib10.currentGroup;
                    } else {
                        var405 = lib10.groups.get(groupName10);
                    }
                    leftShoulderSlots2.group = var405;
                    lib11 = leftShoulderSlots2.lib;
                    groupName11 = leftShoulderSlots2.groupName;
                    if (groupName11 == null) {
                        var410 = lib11.currentGroup;
                    } else {
                        var410 = lib11.groups.get(groupName11);
                    }
                    if (var410 == null) {
                        var413 = null;
                    } else {
                        var413 = var410.frames[0];
                    }
                    leftShoulderSlots2.frameData = var413;
                    if (leftShoulderSlots2.frameData == null) {
                        throw 'Unknown frame: ${leftShoulderSlots2.groupName}(${0})';
                    }
                    if (leftShoulderSlots2.rawTile == null) {
                        leftShoulderSlots2.rawTile = leftShoulderSlots2.lib.pages[leftShoulderSlots2.frameData.page].clone();
                    } else {
                        leftShoulderSlots2.rawTile.setTexture(leftShoulderSlots2.lib.pages[leftShoulderSlots2.frameData.page].innerTex);
                    }
                    if (leftShoulderSlots2.lastPage != leftShoulderSlots2.frameData.page && leftShoulderSlots2.onPageChange != null) {
                        leftShoulderSlots2.onPageChange();
                    }
                    leftShoulderSlots2.lastPage = leftShoulderSlots2.frameData.page;
                    leftShoulderSlots2.setFrame(0);
                } else {
                    leftShoulderSlots2.setEmptyTexture();
                }
                leftShoulderFx2 = this.leftShoulderFx;
                assetsGameElements4 = Assets.gameElements;
                if (assetsGameElements4 != null) {
                    if (assetsGameElements4.pages == null || assetsGameElements4.pages.length == 0) {
                        throw "sprite sheet has no backing texture, please generate one";
                    }
                    if (leftShoulderFx2.allocated && leftShoulderFx2.lib != null) {
                        leftShoulderFx2.lib.removeChild(leftShoulderFx2);
                    }
                    leftShoulderFx2.lib = assetsGameElements4;
                    if (leftShoulderFx2.allocated) {
                        leftShoulderFx2.lib.addChild(leftShoulderFx2);
                    }
                    if (leftShoulderFx2.pivot.isUndefined) {
                        pivot7 = leftShoulderFx2.pivot;
                        pivot7.centerFactorX = leftShoulderFx2.lib.defaultCenterX;
                        pivot7.centerFactorY = leftShoulderFx2.lib.defaultCenterY;
                        pivot7.usingFactor = true;
                        pivot7.isUndefined = false;
                    }
                }
                if (leftShoulderFx2.groupName != "empty") {
                    leftShoulderFx2.groupName = "empty";
                }
                if (!leftShoulderFx2.destroyed && leftShoulderFx2.lib != null && leftShoulderFx2.groupName != null) {
                    lib12 = leftShoulderFx2.lib;
                    groupName12 = leftShoulderFx2.groupName;
                    if (groupName12 == null) {
                        var491 = lib12.currentGroup;
                    } else {
                        var491 = lib12.groups.get(groupName12);
                    }
                    leftShoulderFx2.group = var491;
                    lib13 = leftShoulderFx2.lib;
                    groupName13 = leftShoulderFx2.groupName;
                    if (groupName13 == null) {
                        var496 = lib13.currentGroup;
                    } else {
                        var496 = lib13.groups.get(groupName13);
                    }
                    if (var496 == null) {
                        var499 = null;
                    } else {
                        var499 = var496.frames[0];
                    }
                    leftShoulderFx2.frameData = var499;
                    if (leftShoulderFx2.frameData == null) {
                        throw 'Unknown frame: ${leftShoulderFx2.groupName}(${0})';
                    }
                    if (leftShoulderFx2.rawTile == null) {
                        leftShoulderFx2.rawTile = leftShoulderFx2.lib.pages[leftShoulderFx2.frameData.page].clone();
                    } else {
                        leftShoulderFx2.rawTile.setTexture(leftShoulderFx2.lib.pages[leftShoulderFx2.frameData.page].innerTex);
                    }
                    if (leftShoulderFx2.lastPage != leftShoulderFx2.frameData.page && leftShoulderFx2.onPageChange != null) {
                        leftShoulderFx2.onPageChange();
                    }
                    leftShoulderFx2.lastPage = leftShoulderFx2.frameData.page;
                    leftShoulderFx2.setFrame(0);
                } else {
                    leftShoulderFx2.setEmptyTexture();
                }
            } else {
                leftShoulderSlots3 = this.leftShoulderSlots;
                get4 = Assets.lib.get("atlas/giant.atlas");
                var554 = "leftShoulderCharge" + this.leftSuperCharges;
                if (get4 != null) {
                    if (get4.pages == null || get4.pages.length == 0) {
                        throw "sprite sheet has no backing texture, please generate one";
                    }
                    if (var554 == null) {
                        leftShoulderSlots3.groupName = null;
                        leftShoulderSlots3.group = null;
                        leftShoulderSlots3.frameData = null;
                    }
                    if (leftShoulderSlots3.allocated && leftShoulderSlots3.lib != null) {
                        leftShoulderSlots3.lib.removeChild(leftShoulderSlots3);
                    }
                    leftShoulderSlots3.lib = get4;
                    if (leftShoulderSlots3.allocated) {
                        leftShoulderSlots3.lib.addChild(leftShoulderSlots3);
                    }
                    if (leftShoulderSlots3.pivot.isUndefined) {
                        pivot8 = leftShoulderSlots3.pivot;
                        pivot8.centerFactorX = leftShoulderSlots3.lib.defaultCenterX;
                        pivot8.centerFactorY = leftShoulderSlots3.lib.defaultCenterY;
                        pivot8.usingFactor = true;
                        pivot8.isUndefined = false;
                    }
                }
                if (var554 != null && var554 != leftShoulderSlots3.groupName) {
                    leftShoulderSlots3.groupName = var554;
                }
                if (!leftShoulderSlots3.destroyed && leftShoulderSlots3.lib != null && leftShoulderSlots3.groupName != null) {
                    lib14 = leftShoulderSlots3.lib;
                    groupName14 = leftShoulderSlots3.groupName;
                    if (groupName14 == null) {
                        var586 = lib14.currentGroup;
                    } else {
                        var586 = lib14.groups.get(groupName14);
                    }
                    leftShoulderSlots3.group = var586;
                    lib15 = leftShoulderSlots3.lib;
                    groupName15 = leftShoulderSlots3.groupName;
                    if (groupName15 == null) {
                        var591 = lib15.currentGroup;
                    } else {
                        var591 = lib15.groups.get(groupName15);
                    }
                    if (var591 == null) {
                        var594 = null;
                    } else {
                        var594 = var591.frames[0];
                    }
                    leftShoulderSlots3.frameData = var594;
                    if (leftShoulderSlots3.frameData == null) {
                        throw 'Unknown frame: ${leftShoulderSlots3.groupName}(${0})';
                    }
                    if (leftShoulderSlots3.rawTile == null) {
                        leftShoulderSlots3.rawTile = leftShoulderSlots3.lib.pages[leftShoulderSlots3.frameData.page].clone();
                    } else {
                        leftShoulderSlots3.rawTile.setTexture(leftShoulderSlots3.lib.pages[leftShoulderSlots3.frameData.page].innerTex);
                    }
                    if (leftShoulderSlots3.lastPage != leftShoulderSlots3.frameData.page && leftShoulderSlots3.onPageChange != null) {
                        leftShoulderSlots3.onPageChange();
                    }
                    leftShoulderSlots3.lastPage = leftShoulderSlots3.frameData.page;
                    leftShoulderSlots3.setFrame(0);
                } else {
                    leftShoulderSlots3.setEmptyTexture();
                }
                leftShoulderFx3 = this.leftShoulderFx;
                get5 = Assets.lib.get("atlas/giant.atlas");
                var651 = "leftShoulderCharge" + this.leftSuperCharges + "Glow";
                if (get5 != null) {
                    if (get5.pages == null || get5.pages.length == 0) {
                        throw "sprite sheet has no backing texture, please generate one";
                    }
                    if (var651 == null) {
                        leftShoulderFx3.groupName = null;
                        leftShoulderFx3.group = null;
                        leftShoulderFx3.frameData = null;
                    }
                    if (leftShoulderFx3.allocated && leftShoulderFx3.lib != null) {
                        leftShoulderFx3.lib.removeChild(leftShoulderFx3);
                    }
                    leftShoulderFx3.lib = get5;
                    if (leftShoulderFx3.allocated) {
                        leftShoulderFx3.lib.addChild(leftShoulderFx3);
                    }
                    if (leftShoulderFx3.pivot.isUndefined) {
                        pivot9 = leftShoulderFx3.pivot;
                        pivot9.centerFactorX = leftShoulderFx3.lib.defaultCenterX;
                        pivot9.centerFactorY = leftShoulderFx3.lib.defaultCenterY;
                        pivot9.usingFactor = true;
                        pivot9.isUndefined = false;
                    }
                }
                if (var651 != null && var651 != leftShoulderFx3.groupName) {
                    leftShoulderFx3.groupName = var651;
                }
                if (!leftShoulderFx3.destroyed && leftShoulderFx3.lib != null && leftShoulderFx3.groupName != null) {
                    lib16 = leftShoulderFx3.lib;
                    groupName16 = leftShoulderFx3.groupName;
                    if (groupName16 == null) {
                        var683 = lib16.currentGroup;
                    } else {
                        var683 = lib16.groups.get(groupName16);
                    }
                    leftShoulderFx3.group = var683;
                    lib17 = leftShoulderFx3.lib;
                    groupName17 = leftShoulderFx3.groupName;
                    if (groupName17 == null) {
                        var688 = lib17.currentGroup;
                    } else {
                        var688 = lib17.groups.get(groupName17);
                    }
                    if (var688 == null) {
                        var691 = null;
                    } else {
                        var691 = var688.frames[0];
                    }
                    leftShoulderFx3.frameData = var691;
                    if (leftShoulderFx3.frameData == null) {
                        throw 'Unknown frame: ${leftShoulderFx3.groupName}(${0})';
                    }
                    if (leftShoulderFx3.rawTile == null) {
                        leftShoulderFx3.rawTile = leftShoulderFx3.lib.pages[leftShoulderFx3.frameData.page].clone();
                    } else {
                        leftShoulderFx3.rawTile.setTexture(leftShoulderFx3.lib.pages[leftShoulderFx3.frameData.page].innerTex);
                    }
                    if (leftShoulderFx3.lastPage != leftShoulderFx3.frameData.page && leftShoulderFx3.onPageChange != null) {
                        leftShoulderFx3.onPageChange();
                    }
                    leftShoulderFx3.lastPage = leftShoulderFx3.frameData.page;
                    leftShoulderFx3.setFrame(0);
                } else {
                    leftShoulderFx3.setEmptyTexture();
                }
            }
        }
    }

    public function fxSlot(pt: h2d.col.Point, spr: HSprite, nparts: Int, glowAlpha: Float): Void {
        var var18: Float;
        var var19: Float;
        var var21: h2d.col.IPoint;
        var var144: h2d.col.IPoint;
        var a: Float;
        var p: HParticle;
        var tmpPoint: h2d.col.Point = new h2d.col.Point();
        tmpPoint.x = pt.x;
        tmpPoint.y = pt.y;
        var tmpPointX: Float = tmpPoint.x;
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
            var var319: Array<tool.FxTileCache.FxTile> = cast assetsFxTile2._fxLineWhite;
            var var320: Array<tool.FxTileCache.FxTile> = cast assetsFxTile2._fxLineWhite;
            var random3: Int = Std.random(assetsFxTile2._fxLineWhite.length);
            p = particlePool3.alloc(sbFxAdd3, var319[random3], pt.x, pt.y, false, null, null);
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
        var oldCharges: Int;
        var hand: en.mob.boss.giant.Hand;
        var shoulder: HSprite;
        var points: Array<h2d.col.Point>;
        var diff: Int;
        var pt: h2d.col.Point;
        if (right) {
            oldCharges = this.rightSuperCharges;
        } else {
            oldCharges = this.leftSuperCharges;
        }
        if (right) {
            this.rightSuperCharges = newCharges;
        } else {
            this.leftSuperCharges = newCharges;
        }
        if (!withFx) {
            this.updateSlotsGfx(right, newCharges);
            return;
        }
        if (right) {
            hand = this.rightHand;
        } else {
            hand = this.leftHand;
        }
        if (right) {
            shoulder = this.rightShoulder;
        } else {
            shoulder = this.leftShoulder;
        }
        var color: Int = 16753408;
        var fadeOutTime: Float = 0.3;
        if (right) {
            points = cast this.rightShoulderSlotPoints;
        } else {
            points = cast this.leftShoulderSlotPoints;
        }
        if (oldCharges < newCharges) {
            this.delayer.addS("handCharge", (__anon_29565).bind(__ClosureCtx_14905.Ctx(hand, color, fadeOutTime, this)), 0.05);
            this.delayer.addS("braceCharge", (__anon_29566).bind(__ClosureCtx_14905.Ctx(hand, color, fadeOutTime, this)), 0.1);
            this.delayer.addS("lowerCharge", (__anon_29567).bind(__ClosureCtx_14905.Ctx(hand, color, fadeOutTime, this)), 0.15);
            this.delayer.addS("upperCharge", (__anon_29568).bind(__ClosureCtx_14905.Ctx(hand, color, fadeOutTime, this)), 0.2);
            this.delayer.addS("shoulderCharge", (__anon_29569).bind(__ClosureCtx_14907.Ctx(shoulder, color, fadeOutTime, this)), 0.25);
            this.delayer.addS("shoulderSlot", (__anon_29570).bind(__ClosureCtx_14909.Ctx(right, newCharges, shoulder, points, this)), 0.3);
        } else {
            if (newCharges < oldCharges) {
                diff = oldCharges - newCharges;
                for (i in newCharges...oldCharges) {
                    pt = points[i];
                    this.fxSlot(pt, shoulder, Std.int(30 / diff), 1.0 / diff);
                }
                this.updateSlotsGfx(right, newCharges);
            }
        }
    }

    public override function onDie(): Void {
        var var32: User;
        if (this._level.game.isBossRush()) {
            this._level.game.bossRush.onBossDeath(this);
        }
        super.onDie();
        Audio.ME.playUIEvent((cast hxd.Res.get_loader().loadCache("sfx/gpfeedback/jingle_boss_win.wav", hxd.res.Sound) : hxd.res.Sound), null);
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
            if (this._level == null) {
                var32 = null;
            } else {
                var32 = this._level.game.user;
            }
            var32.story.counters.set("giantKilled", 1);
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
            if (this.combatZoneCXMid < e.cx) {
                if (walkable) {
                    e.close();
                } else {
                    e.open();
                }
            }
        }
    }

    public function applyBossRushModifier(bossRushProps: { @:optional var buff: Null<Float>; @:optional var cd: Null<Float>; @:optional var charge: Null<Float>; @:optional var delay: Null<Float>; @:optional var extraAtk: Null<Bool>; @:optional var extraMob0: Null<Bool>; @:optional var extraMob1: Null<Bool>; @:optional var heal: Null<Float>; @:optional var invincibility: Null<Bool>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var mul: Null<Float>; @:optional var speed: Null<Float>; @:optional var teleportExit: Null<Bool>; }): Void {
        var var58: Float;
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
            var58 = h.getIdleMinTime() * 0.9;
            h.idleTime = Math.random() * var58;
        }
    }

    public override function getCLID(): Int {
        return en.mob.boss.Giant.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        var out3: haxe.io.BytesBuffer;
        var b3: hl.Bytes;
        var pos3: Int;
        var out4: haxe.io.BytesBuffer;
        var b4: hl.Bytes;
        var pos4: Int;
        var out5: haxe.io.BytesBuffer;
        var out27: haxe.io.BytesBuffer;
        var b15: hl.Bytes;
        var pos15: Int;
        var out28: haxe.io.BytesBuffer;
        var b16: hl.Bytes;
        var pos16: Int;
        var out29: haxe.io.BytesBuffer;
        var out31: haxe.io.BytesBuffer;
        var b18: hl.Bytes;
        var pos18: Int;
        var out32: haxe.io.BytesBuffer;
        var b19: hl.Bytes;
        var pos19: Int;
        var out33: haxe.io.BytesBuffer;
        var bytesAlignBuffer9: hl.Bytes;
        var bytesAlignBuffer10: hl.Bytes;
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
                out3 = __ctx.out;
                if ((@:privateAccess out3.pos) == (@:privateAccess out3.size)) {
                    (@:privateAccess out3.__expand(0));
                }
                b3 = (@:privateAccess out3.b);
                pos3 = (@:privateAccess out3.pos);
                @:privateAccess out3.pos = pos3 + 1;
                b3[pos3] = var35;
            } else {
                out4 = __ctx.out;
                if ((@:privateAccess out4.pos) == (@:privateAccess out4.size)) {
                    (@:privateAccess out4.__expand(0));
                }
                b4 = (@:privateAccess out4.b);
                pos4 = (@:privateAccess out4.pos);
                @:privateAccess out4.pos = pos4 + 1;
                b4[pos4] = 128;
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
                out27 = __ctx.out;
                if ((@:privateAccess out27.pos) == (@:privateAccess out27.size)) {
                    (@:privateAccess out27.__expand(0));
                }
                b15 = (@:privateAccess out27.b);
                pos15 = (@:privateAccess out27.pos);
                @:privateAccess out27.pos = pos15 + 1;
                b15[pos15] = var417;
            } else {
                out28 = __ctx.out;
                if ((@:privateAccess out28.pos) == (@:privateAccess out28.size)) {
                    (@:privateAccess out28.__expand(0));
                }
                b16 = (@:privateAccess out28.b);
                pos16 = (@:privateAccess out28.pos);
                @:privateAccess out28.pos = pos16 + 1;
                b16[pos16] = 128;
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
                out31 = __ctx.out;
                if ((@:privateAccess out31.pos) == (@:privateAccess out31.size)) {
                    (@:privateAccess out31.__expand(0));
                }
                b18 = (@:privateAccess out31.b);
                pos18 = (@:privateAccess out31.pos);
                @:privateAccess out31.pos = pos18 + 1;
                b18[pos18] = var462;
            } else {
                out32 = __ctx.out;
                if ((@:privateAccess out32.pos) == (@:privateAccess out32.size)) {
                    (@:privateAccess out32.__expand(0));
                }
                b19 = (@:privateAccess out32.b);
                pos19 = (@:privateAccess out32.pos);
                @:privateAccess out32.pos = pos19 + 1;
                b19[pos19] = 128;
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
        var schemaFieldsTypes: Array<hxbit.PropTypeDesc> = cast schema.fieldsTypes;
        var var7: hl.NativeArray<{ var name: String; var opt: Bool; var type: hxbit.PropTypeDesc; }> = new hl.NativeArray<{ var name: String; var opt: Bool; var type: hxbit.PropTypeDesc; }>(3);
        var7[0] = cast { name: "enabled", opt: false, type: hxbit.PropTypeDesc.PBool };
        var7[1] = cast { name: "idleTimeMultiplier", opt: false, type: hxbit.PropTypeDesc.PFloat };
        var7[2] = cast { name: "onLevelUpLockTimeMultiplier", opt: false, type: hxbit.PropTypeDesc.PFloat };
        schemaFieldsTypes.push(hxbit.PropTypeDesc.PObj(cast hl.types.ArrayObj.alloc(var7)));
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
        var var12: Array<en.mob.boss.giant.HandBase>;
        var e0: en.mob.boss.giant.HandBase;
        var var34: String;
        super.unserialize(__ctx);
        this.leftHand = (cast __ctx.getRef(en.mob.boss.giant.Hand, en.mob.boss.giant.Hand.__clid) : en.mob.boss.giant.Hand);
        this.rightHand = (cast __ctx.getRef(en.mob.boss.giant.Hand, en.mob.boss.giant.Hand.__clid) : en.mob.boss.giant.Hand);
        var input2: haxe.io.Bytes = __ctx.input;
        var inPos2: Int = __ctx.inPos;
        var var9: Int = inPos2;
        __ctx.inPos = inPos2 + 1;
        var var48: Int = input2.get(inPos2);
        if (var48 == 128) {
            var48 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        if (var48 == 0) {
            var12 = null;
        } else {
            var12 = ([] : Array<en.mob.boss.giant.HandBase>);
            var var59: Int = var48 - 1;
            for (var15 in 0...var59) {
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
        var input3: haxe.io.Bytes = __ctx.input;
        var inPos3: Int = __ctx.inPos;
        var var81: Int = inPos3;
        __ctx.inPos = inPos3 + 1;
        var var83: Int = input3.get(inPos3);
        if (var83 == 128) {
            var83 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.leftSuperCharges = var83;
        var input4: haxe.io.Bytes = __ctx.input;
        var inPos4: Int = __ctx.inPos;
        var var93: Int = inPos4;
        __ctx.inPos = inPos4 + 1;
        var var95: Int = input4.get(inPos4);
        if (var95 == 128) {
            var95 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.rightSuperCharges = var95;
        var input5: haxe.io.Bytes = __ctx.input;
        var inPos5: Int = __ctx.inPos;
        var var105: Int = inPos5;
        __ctx.inPos = inPos5 + 1;
        var var107: Int = input5.get(inPos5);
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
        var input6: haxe.io.Bytes = __ctx.input;
        var inPos6: Int = __ctx.inPos;
        __ctx.inPos = inPos6 + 1;
        this.lastHeroSide = input6.get(inPos6) != 0;
        var float5: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.stableHeroTime = float5;
        var input7: haxe.io.Bytes = __ctx.input;
        var inPos7: Int = __ctx.inPos;
        __ctx.inPos = inPos7 + 1;
        this.stableHeroSide = input7.get(inPos7) != 0;
        var float6: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.moveTargetX = float6;
        var float7: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.moveTargetY = float7;
        var float8: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.moveTargetTime = float8;
        var input8: haxe.io.Bytes = __ctx.input;
        var inPos8: Int = __ctx.inPos;
        __ctx.inPos = inPos8 + 1;
        this.moveTargetReached = input8.get(inPos8) != 0;
        var input9: haxe.io.Bytes = __ctx.input;
        var inPos9: Int = __ctx.inPos;
        var var167: Int = inPos9;
        __ctx.inPos = inPos9 + 1;
        var var169: Int = input9.get(inPos9);
        if (var169 == 128) {
            var169 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        if (var169 == 0) {
            var34 = null;
        } else {
            var34 = __ctx.input.getString(__ctx.inPos, var169 - 1, null);
            __ctx.inPos += var169 - 1;
        }
        this.moveTargetReachedSignal = var34;
        var __e: en.mob.boss.giant.GHAction = hxbit.enumSer.Macros.En_mob_boss_giant_GHAction.doUnserialize(__ctx);
        this.forcedNextAttack = __e;
        var input10: haxe.io.Bytes = __ctx.input;
        var inPos10: Int = __ctx.inPos;
        var var186: Int = inPos10;
        __ctx.inPos = inPos10 + 1;
        var var188: Int = input10.get(inPos10);
        if (var188 == 128) {
            var188 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        var fbits: Int = var188;
        if (var188 == 0) {
            this.bossRushModifiers = null;
        } else {
            fbits--;
            var input11: haxe.io.Bytes = __ctx.input;
            var inPos11: Int = __ctx.inPos;
            __ctx.inPos = inPos11 + 1;
            var enabled: Bool = input11.get(inPos11) != 0;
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
        var cdInst: tool.Cooldown.CdInst;
        var cd2: tool.Cooldown = (switch (inf) { case __ClosureCtx_14883.Ctx(_, _, __param): __param; }).cd;
        var var5: Float = cast((switch (inf) { case __ClosureCtx_14883.Ctx(__param, _, _): __param; }).props.duration, Float);
        var5 *= (switch (inf) { case __ClosureCtx_14883.Ctx(_, _, __param): __param; }).cd.baseFps;
        var var37: Float = Math.ffloor(var5 * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(1077936128);
        if (get2 == null || var37 >= get2.frames || !false) {
            if (var37 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var37;
                } else {
                    cdInst = new tool.Cooldown.CdInst(1077936128, var37);
                    cd2.fastCheck.set(1077936128, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
        (switch (inf) { case __ClosureCtx_14883.Ctx(_, __param, _): __param; }).playReleaseSfx(null, null, false, 0.0, null);
        var e: Event = (switch (inf) { case __ClosureCtx_14883.Ctx(_, _, __param): __param; })._level.lAudio.playEvent((cast hxd.Res.get_loader().loadCache("sfx/enm/enm_giant_laser_loop.wav", hxd.res.Sound) : hxd.res.Sound), 0.5, null, null);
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
