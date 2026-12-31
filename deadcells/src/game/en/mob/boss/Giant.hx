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

class Giant extends en.mob.Boss implements en.interfaces.BossRushEntity {
    public static var BREATHE_SPEED: Float = 0.04;
    @:generated public static var __eclids: Array<Int> = [3736, 44161, 32068, 38538];

    @:s public var leftHand: en.mob.boss.giant.Hand;
    @:s public var rightHand: en.mob.boss.giant.Hand;
    @:s public var hands: Array<en.mob.boss.giant.HandBase>;
    @:s public var eye: en.mob.boss.giant.Eye;
    @:s public var lastGroundedHand: en.mob.boss.giant.Hand;
    @:s public var leftEyeTargetX: Float;
    @:s public var rightEyeTargetX: Float;
    @:s public var leftSuperCharges: Int;
    @:s public var rightSuperCharges: Int;
    @:s public var impulseDir: Int;
    @:s public var weakenedX: Float;
    @:s public var weakenedTime: Float;
    @:s public var lastHeroSide: Bool;
    @:s public var stableHeroTime: Float;
    @:s public var stableHeroSide: Bool;
    @:s public var moveTargetX: Float;
    @:s public var moveTargetY: Float;
    @:s public var moveTargetTime: Float;
    @:s public var moveTargetReached: Bool;
    @:s public var moveTargetReachedSignal: String;
    @:s public var forcedNextAttack: en.mob.boss.giant.GHAction;
    @:s public var bossRushModifiers: { var enabled: Bool; var idleTimeMultiplier: Float; var onLevelUpLockTimeMultiplier: Float; };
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
    public var vx: tool.SmoothDamp.Ref = new tool.SmoothDamp.Ref(0.0);
    public var vy: tool.SmoothDamp.Ref = new tool.SmoothDamp.Ref(0.0);
    public var vr: tool.SmoothDamp.Ref = new tool.SmoothDamp.Ref(0.0);
    public var lvx: tool.SmoothDamp.Ref = new tool.SmoothDamp.Ref(0.0);
    public var rvx: tool.SmoothDamp.Ref = new tool.SmoothDamp.Ref(0.0);
    public var portalAng: Float = 0.0;

    public function new(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int) {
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
        var eye: en.mob.boss.giant.Eye = new en.mob.boss.giant.Eye(this, dmgTier, lifeTier);
        eye.init();
        this.eye = eye;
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

    @:generated public static function create(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int): en.mob.boss.Giant {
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
        var value: Float = (this.cx + this.xr) * 24.0;
        var value2: Float = (this.cy + this.yr) * 24.0;
        var moveTargetX2: Float = this.moveTargetX;
        if (Math.sqrt((value - moveTargetX2) * (value - moveTargetX2) + (value2 - this.moveTargetY) * (value2 - this.moveTargetY)) < 2.0) {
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
        var inf = super.getOldSkillInfos("laserVise");
        var atk = super.createOldMobSkill(inf);
        atk.dynOnChargeStart = () -> {
            this.leftEyeTargetX = this.combatZoneCXMin * 24;
            this.rightEyeTargetX = this.combatZoneCXMax * 24;
            atk.playChargeSfx(null, null);
        };
        atk.dynOnExecute = function(value: Float): Void {
            var cd2 = this.cd;
            var dur = cast(inf.props.duration, Float);
            dur *= this.cd.baseFps;
            cd2._setF(1077936128, dur, false);
            atk.playReleaseSfx(null, null);
            var e = this._level.lAudio.playEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/enm/enm_giant_laser_loop.wav", hxd.res.Sound); }) : hxd.res.Sound), 0.5, null, null);
            e.holdWhile(this.isLasering, true, 0.2, null);
        };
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
        var value: Null<Float> = 0.5;
        var value2: Null<Float> = 0.2;
        if (value2 == null) {
            value2 = 0.1;
        }
        if (value == null) {
            value = 0.35;
        }
        this._level.fx.customMask(16777215, cast(value, Float), 0.04, cast(value2, Float), cast(value2, Float) * 1.5, null);
        var onLevelUpLockTimeMultiplier: Float = (this.bossRushModifiers.enabled ? this.bossRushModifiers.onLevelUpLockTimeMultiplier : 1.0);
        var lockTime: Float = 2.0 * onLevelUpLockTimeMultiplier;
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
        var roomAt: Room;
        if (this._level == null) {
            roomAt = null;
        } else {
            var levelMap: LevelMap = (this._level == null ? null : this._level.map);
            roomAt = levelMap.getRoomAt(this.cx, this.cy);
        }
        for (m in roomAt.getMarkersOfType("CustomSpot")) {
            if (m.customId == id) {
                var roomAt2: Room;
                if (this._level == null) {
                    roomAt2 = null;
                } else {
                    var levelMap2: LevelMap = (this._level == null ? null : this._level.map);
                    roomAt2 = levelMap2.getRoomAt(this.cx, this.cy);
                }
                this.combatZoneCXMin = roomAt2.x + m.cx;
                var roomAt3: Room;
                if (this._level == null) {
                    roomAt3 = null;
                } else {
                    var levelMap3: LevelMap = (this._level == null ? null : this._level.map);
                    roomAt3 = levelMap3.getRoomAt(this.cx, this.cy);
                }
                this.combatZoneCYMin = roomAt3.y + m.cy;
                this.combatZoneCXMax = this.combatZoneCXMin + m.width;
                this.combatZoneCYMax = this.combatZoneCYMin + m.height;
                this.combatZoneCWid = this.combatZoneCXMax - this.combatZoneCXMin;
                this.combatZoneCXMid = this.combatZoneCXMin + (this.combatZoneCWid >> 1);
                break;
            }
        }
    }

    public override function initGfx(): Void {
        var user: User;
        var user2: User;
        var iPoint: h2d.col.IPoint;
        super.initGfx();
        super.set_easeSpritePos(true);
        this.time = 0.0;
        super.initSprite(Assets.lib.get("atlas/giant.atlas"), "headMiddle", 0.5, 0.75, null, null, null, null);
        this.spr.blendMode = h2d.BlendMode.Alpha;
        if (!this._level.game.get_isInSubMode()) {
            if (this._level == null) {
                user = null;
            } else {
                user = this._level.game.user;
            }
            var br_numActivated: Int = user.br_numActivated();
            if (br_numActivated == 4) {
                if (this._level == null) {
                    user2 = null;
                } else {
                    user2 = this._level.game.user;
                }
                if (!user2.itemMeta.hasPermanentItem("BossRune5")) {
                    var get11: SpriteLib = Assets.lib.get("atlas/giant.atlas");
                    var centerFactorX: Null<Float> = 0.5;
                    var centerFactorY: Null<Float> = 0.75;
                    var rtSpriteSmooth33: Null<Bool> = null;
                    var spr2: h2d.Object = this.spr;
                    if (centerFactorY == null) {
                        centerFactorY = 0.0;
                    }
                    if (centerFactorX == null) {
                        centerFactorX = 0.0;
                    }
                    var hSprite10: HSprite = new HSprite(get11, "rubyLeft", 0, null);
                    if (spr2 != null) {
                        spr2.addChild(hSprite10);
                    }
                    var pivot2: SpritePivot = hSprite10.pivot;
                    pivot2.centerFactorX = cast(centerFactorX, Float);
                    pivot2.centerFactorY = cast(centerFactorY, Float);
                    pivot2.usingFactor = true;
                    pivot2.isUndefined = false;
                    if (rtSpriteSmooth33 != null) {
                        hSprite10.smooth = rtSpriteSmooth33;
                    }
                    this.ruby = hSprite10;
                    var get2: SpriteLib = Assets.lib.get("atlas/giant.atlas");
                    var centerFactorX2: Null<Float> = 0.5;
                    var centerFactorY2: Null<Float> = 0.75;
                    var rtSpriteSmooth56: Null<Bool> = null;
                    var spr3: h2d.Object = this.spr;
                    if (centerFactorY2 == null) {
                        centerFactorY2 = 0.0;
                    }
                    if (centerFactorX2 == null) {
                        centerFactorX2 = 0.0;
                    }
                    var hSprite11: HSprite = new HSprite(get2, "rubyLeftAdd", 0, null);
                    if (spr3 != null) {
                        spr3.addChild(hSprite11);
                    }
                    var pivot3: SpritePivot = hSprite11.pivot;
                    pivot3.centerFactorX = cast(centerFactorX2, Float);
                    pivot3.centerFactorY = cast(centerFactorY2, Float);
                    pivot3.usingFactor = true;
                    pivot3.isUndefined = false;
                    if (rtSpriteSmooth56 != null) {
                        hSprite11.smooth = rtSpriteSmooth56;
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
        var n: Null<Int> = 0;
        var centerFactorX3: Null<Float> = 0.5;
        var centerFactorY3: Null<Float> = 0.75;
        var rtSpriteSmooth106: Null<Bool> = null;
        var rtSpriteParent106: h2d.Object = null;
        if (centerFactorY3 == null) {
            centerFactorY3 = 0.0;
        }
        if (centerFactorX3 == null) {
            centerFactorX3 = 0.0;
        }
        if (n == null) {
            n = 0;
        }
        var hSprite12: HSprite = new HSprite(get3, "leftMouthSide", n, null);
        if (rtSpriteParent106 != null) {
            rtSpriteParent106.addChild(hSprite12);
        }
        var pivot4: SpritePivot = hSprite12.pivot;
        pivot4.centerFactorX = cast(centerFactorX3, Float);
        pivot4.centerFactorY = cast(centerFactorY3, Float);
        pivot4.usingFactor = true;
        pivot4.isUndefined = false;
        if (rtSpriteSmooth106 != null) {
            hSprite12.smooth = rtSpriteSmooth106;
        }
        this.jaws = hSprite12;
        var get4: SpriteLib = Assets.lib.get("atlas/giant.atlas");
        var centerFactorX4: Null<Float> = 0.5;
        var centerFactorY4: Null<Float> = 0.25;
        var rtSpriteSmooth128: Null<Bool> = null;
        var rtSpriteParent128: h2d.Object = null;
        if (centerFactorY4 == null) {
            centerFactorY4 = 0.0;
        }
        if (centerFactorX4 == null) {
            centerFactorX4 = 0.0;
        }
        var hSprite13: HSprite = new HSprite(get4, "body", 0, null);
        if (rtSpriteParent128 != null) {
            rtSpriteParent128.addChild(hSprite13);
        }
        var pivot5: SpritePivot = hSprite13.pivot;
        pivot5.centerFactorX = cast(centerFactorX4, Float);
        pivot5.centerFactorY = cast(centerFactorY4, Float);
        pivot5.usingFactor = true;
        pivot5.isUndefined = false;
        if (rtSpriteSmooth128 != null) {
            hSprite13.smooth = rtSpriteSmooth128;
        }
        this.torso = hSprite13;
        var get5: SpriteLib = Assets.lib.get("atlas/giant.atlas");
        var centerFactorX5: Null<Float> = 0.66;
        var centerFactorY5: Null<Float> = 0.5;
        var rtSpriteSmooth150: Null<Bool> = null;
        var rtSpriteParent150: h2d.Object = null;
        if (centerFactorY5 == null) {
            centerFactorY5 = 0.0;
        }
        if (centerFactorX5 == null) {
            centerFactorX5 = 0.0;
        }
        var hSprite14: HSprite = new HSprite(get5, "leftShoulder", 0, null);
        if (rtSpriteParent150 != null) {
            rtSpriteParent150.addChild(hSprite14);
        }
        var pivot6: SpritePivot = hSprite14.pivot;
        pivot6.centerFactorX = cast(centerFactorX5, Float);
        pivot6.centerFactorY = cast(centerFactorY5, Float);
        pivot6.usingFactor = true;
        pivot6.isUndefined = false;
        if (rtSpriteSmooth150 != null) {
            hSprite14.smooth = rtSpriteSmooth150;
        }
        this.leftShoulder = hSprite14;
        var get6: SpriteLib = Assets.lib.get("atlas/giant.atlas");
        var centerFactorX6: Null<Float> = 0.66;
        var centerFactorY6: Null<Float> = 0.5;
        var rtSpriteSmooth172: Null<Bool> = null;
        var rtSpriteParent172: h2d.Object = null;
        if (centerFactorY6 == null) {
            centerFactorY6 = 0.0;
        }
        if (centerFactorX6 == null) {
            centerFactorX6 = 0.0;
        }
        var hSprite: HSprite = new HSprite(get6, "leftShoulderBack", 0, null);
        if (rtSpriteParent172 != null) {
            rtSpriteParent172.addChild(hSprite);
        }
        var pivot7: SpritePivot = hSprite.pivot;
        pivot7.centerFactorX = cast(centerFactorX6, Float);
        pivot7.centerFactorY = cast(centerFactorY6, Float);
        pivot7.usingFactor = true;
        pivot7.isUndefined = false;
        if (rtSpriteSmooth172 != null) {
            hSprite.smooth = rtSpriteSmooth172;
        }
        this.leftShoulderBack = hSprite;
        var get7: SpriteLib = Assets.lib.get("atlas/giant.atlas");
        var centerFactorX7: Null<Float> = 0.66;
        var centerFactorY7: Null<Float> = 0.5;
        var rtSpriteSmooth194: Null<Bool> = null;
        var rtSpriteParent194: h2d.Object = null;
        if (centerFactorY7 == null) {
            centerFactorY7 = 0.0;
        }
        if (centerFactorX7 == null) {
            centerFactorX7 = 0.0;
        }
        var hSprite2: HSprite = new HSprite(get7, "leftShoulderGlow", 0, null);
        if (rtSpriteParent194 != null) {
            rtSpriteParent194.addChild(hSprite2);
        }
        var pivot8: SpritePivot = hSprite2.pivot;
        pivot8.centerFactorX = cast(centerFactorX7, Float);
        pivot8.centerFactorY = cast(centerFactorY7, Float);
        pivot8.usingFactor = true;
        pivot8.isUndefined = false;
        if (rtSpriteSmooth194 != null) {
            hSprite2.smooth = rtSpriteSmooth194;
        }
        this.leftShoulderGlow = hSprite2;
        var get8: SpriteLib = Assets.lib.get("atlas/giant.atlas");
        var centerFactorX8: Null<Float> = 0.33;
        var centerFactorY8: Null<Float> = 0.5;
        var rtSpriteSmooth216: Null<Bool> = null;
        var rtSpriteParent216: h2d.Object = null;
        if (centerFactorY8 == null) {
            centerFactorY8 = 0.0;
        }
        if (centerFactorX8 == null) {
            centerFactorX8 = 0.0;
        }
        var hSprite3: HSprite = new HSprite(get8, "rightShoulder", 0, null);
        if (rtSpriteParent216 != null) {
            rtSpriteParent216.addChild(hSprite3);
        }
        var pivot9: SpritePivot = hSprite3.pivot;
        pivot9.centerFactorX = cast(centerFactorX8, Float);
        pivot9.centerFactorY = cast(centerFactorY8, Float);
        pivot9.usingFactor = true;
        pivot9.isUndefined = false;
        if (rtSpriteSmooth216 != null) {
            hSprite3.smooth = rtSpriteSmooth216;
        }
        this.rightShoulder = hSprite3;
        var get9: SpriteLib = Assets.lib.get("atlas/giant.atlas");
        var centerFactorX9: Null<Float> = 0.33;
        var centerFactorY9: Null<Float> = 0.5;
        var rtSpriteSmooth238: Null<Bool> = null;
        var rtSpriteParent238: h2d.Object = null;
        if (centerFactorY9 == null) {
            centerFactorY9 = 0.0;
        }
        if (centerFactorX9 == null) {
            centerFactorX9 = 0.0;
        }
        var hSprite4: HSprite = new HSprite(get9, "rightShoulderBack", 0, null);
        if (rtSpriteParent238 != null) {
            rtSpriteParent238.addChild(hSprite4);
        }
        var pivot10: SpritePivot = hSprite4.pivot;
        pivot10.centerFactorX = cast(centerFactorX9, Float);
        pivot10.centerFactorY = cast(centerFactorY9, Float);
        pivot10.usingFactor = true;
        pivot10.isUndefined = false;
        if (rtSpriteSmooth238 != null) {
            hSprite4.smooth = rtSpriteSmooth238;
        }
        this.rightShoulderBack = hSprite4;
        var get10: SpriteLib = Assets.lib.get("atlas/giant.atlas");
        var centerFactorX10: Null<Float> = 0.33;
        var centerFactorY10: Null<Float> = 0.5;
        var rtSpriteSmooth260: Null<Bool> = null;
        var rtSpriteParent260: h2d.Object = null;
        if (centerFactorY10 == null) {
            centerFactorY10 = 0.0;
        }
        if (centerFactorX10 == null) {
            centerFactorX10 = 0.0;
        }
        var hSprite5: HSprite = new HSprite(get10, "rightShoulderGlow", 0, null);
        if (rtSpriteParent260 != null) {
            rtSpriteParent260.addChild(hSprite5);
        }
        var pivot11: SpritePivot = hSprite5.pivot;
        pivot11.centerFactorX = cast(centerFactorX10, Float);
        pivot11.centerFactorY = cast(centerFactorY10, Float);
        pivot11.usingFactor = true;
        pivot11.isUndefined = false;
        if (rtSpriteSmooth260 != null) {
            hSprite5.smooth = rtSpriteSmooth260;
        }
        this.rightShoulderGlow = hSprite5;
        var centerFactorX11: Null<Float> = 0.66;
        var centerFactorY11: Null<Float> = 0.5;
        var rtSpriteSmooth281: Null<Bool> = null;
        var rtSpriteParent281: h2d.Object = null;
        if (centerFactorY11 == null) {
            centerFactorY11 = 0.0;
        }
        if (centerFactorX11 == null) {
            centerFactorX11 = 0.0;
        }
        var hSprite6: HSprite = new HSprite(Assets.gameElements, "empty", 0, null);
        if (rtSpriteParent281 != null) {
            rtSpriteParent281.addChild(hSprite6);
        }
        var pivot12: SpritePivot = hSprite6.pivot;
        pivot12.centerFactorX = cast(centerFactorX11, Float);
        pivot12.centerFactorY = cast(centerFactorY11, Float);
        pivot12.usingFactor = true;
        pivot12.isUndefined = false;
        if (rtSpriteSmooth281 != null) {
            hSprite6.smooth = rtSpriteSmooth281;
        }
        this.leftShoulderSlots = hSprite6;
        var centerFactorX12: Null<Float> = 0.33;
        var centerFactorY12: Null<Float> = 0.5;
        var rtSpriteSmooth302: Null<Bool> = null;
        var rtSpriteParent302: h2d.Object = null;
        if (centerFactorY12 == null) {
            centerFactorY12 = 0.0;
        }
        if (centerFactorX12 == null) {
            centerFactorX12 = 0.0;
        }
        var hSprite7: HSprite = new HSprite(Assets.gameElements, "empty", 0, null);
        if (rtSpriteParent302 != null) {
            rtSpriteParent302.addChild(hSprite7);
        }
        var pivot13: SpritePivot = hSprite7.pivot;
        pivot13.centerFactorX = cast(centerFactorX12, Float);
        pivot13.centerFactorY = cast(centerFactorY12, Float);
        pivot13.usingFactor = true;
        pivot13.isUndefined = false;
        if (rtSpriteSmooth302 != null) {
            hSprite7.smooth = rtSpriteSmooth302;
        }
        this.rightShoulderSlots = hSprite7;
        var centerFactorX13: Null<Float> = 0.66;
        var centerFactorY13: Null<Float> = 0.5;
        var rtSpriteSmooth323: Null<Bool> = null;
        var rtSpriteParent323: h2d.Object = null;
        if (centerFactorY13 == null) {
            centerFactorY13 = 0.0;
        }
        if (centerFactorX13 == null) {
            centerFactorX13 = 0.0;
        }
        var hSprite8: HSprite = new HSprite(Assets.gameElements, "empty", 0, null);
        if (rtSpriteParent323 != null) {
            rtSpriteParent323.addChild(hSprite8);
        }
        var pivot14: SpritePivot = hSprite8.pivot;
        pivot14.centerFactorX = cast(centerFactorX13, Float);
        pivot14.centerFactorY = cast(centerFactorY13, Float);
        pivot14.usingFactor = true;
        pivot14.isUndefined = false;
        if (rtSpriteSmooth323 != null) {
            hSprite8.smooth = rtSpriteSmooth323;
        }
        this.leftShoulderFx = hSprite8;
        var centerFactorX14: Null<Float> = 0.33;
        var centerFactorY14: Null<Float> = 0.5;
        var rtSpriteSmooth344: Null<Bool> = null;
        var rtSpriteParent344: h2d.Object = null;
        if (centerFactorY14 == null) {
            centerFactorY14 = 0.0;
        }
        if (centerFactorX14 == null) {
            centerFactorX14 = 0.0;
        }
        var hSprite9: HSprite = new HSprite(Assets.gameElements, "empty", 0, null);
        if (rtSpriteParent344 != null) {
            rtSpriteParent344.addChild(hSprite9);
        }
        var pivot15: SpritePivot = hSprite9.pivot;
        pivot15.centerFactorX = cast(centerFactorX14, Float);
        pivot15.centerFactorY = cast(centerFactorY14, Float);
        pivot15.usingFactor = true;
        pivot15.isUndefined = false;
        if (rtSpriteSmooth344 != null) {
            hSprite9.smooth = rtSpriteSmooth344;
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
        t.set_wrap(h3d.mat.Data.Wrap.Repeat);
        this.glowMaskShader = new h3d.shader.AlphaMap(t);
        var glowMaskShaderUvScale__: h3d.Vector = this.glowMaskShader.uvScale;
        var leftShoulder: HSprite = this.leftShoulder;
        if (!leftShoulder.destroyed && leftShoulder.lib != null && leftShoulder.groupName != null && leftShoulder.frameData != null) {
            var frameData: FrameData = leftShoulder.frameData;
            leftShoulder.rawTile.setPosition(frameData.x, frameData.y);
            leftShoulder.rawTile.setSize(frameData.wid, frameData.hei);
            var realX2: Float = frameData.realX;
            var realY2: Float = frameData.realY;
            var realWid: Float = frameData.realWid;
            var realHei: Float = frameData.realHei;
            iPoint = new h2d.col.IPoint();
            var owner = leftShoulder.pivot;
            if (!owner.isUndefined && !owner.usingFactor) {
                iPoint.x = -Std.int(leftShoulder.pivot.coordX + realX2);
                iPoint.y = -Std.int(leftShoulder.pivot.coordY + realY2);
            } else {
                var piv1: SpritePivot = leftShoulder.pivot;
                if (!piv1.isUndefined && piv1.usingFactor) {
                    iPoint.x = -Std.int(realWid * leftShoulder.pivot.centerFactorX + realX2);
                    iPoint.y = -Std.int(realHei * leftShoulder.pivot.centerFactorY + realY2);
                }
            }
        } else {
            var rawTileWidth: Float = leftShoulder.rawTile.width;
            var rawTileHeight: Float = leftShoulder.rawTile.height;
            iPoint = new h2d.col.IPoint();
            var piv2: SpritePivot = leftShoulder.pivot;
            if (!piv2.isUndefined && !piv2.usingFactor) {
                iPoint.x = -Std.int(leftShoulder.pivot.coordX);
                iPoint.y = -Std.int(leftShoulder.pivot.coordY);
            } else {
                var piv3: SpritePivot = leftShoulder.pivot;
                if (!piv3.isUndefined && piv3.usingFactor) {
                    iPoint.x = -Std.int(rawTileWidth * leftShoulder.pivot.centerFactorX);
                    iPoint.y = -Std.int(rawTileHeight * leftShoulder.pivot.centerFactorY);
                }
            }
        }
        leftShoulder.rawTile.dx = iPoint.x;
        leftShoulder.rawTile.dy = iPoint.y;
        glowMaskShaderUvScale__.x = 1.0;
        glowMaskShaderUvScale__.y = leftShoulder.rawTile.height / t.height * 2.0;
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
            var team: tool.Team = this._team;
            e = team.opponentsIterator.reset(team);
        }
        while (e.hasNext()) {
            var e1: Entity = e.next();
            var value: Float = (e1.cx + e1.xr) * 24.0;
            var value2: Float = (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5;
            var value3: Float = (fromX - toX) * (fromX - toX) + (fromY - toY) * (fromY - toY);
            var value4: Float;
            if (value3 == 0.0) {
                value4 = (value - fromX) * (value - fromX) + (value2 - fromY) * (value2 - fromY);
            } else {
                var value5: Float = ((value - fromX) * (toX - fromX) + (value2 - fromY) * (toY - fromY)) / value3;
                var value6: Float = (value5 < 0.0 ? 0.0 : (value5 > 1.0 ? 1.0 : value5));
                var value7: Float = fromX + value6 * (toX - fromX);
                var value8: Float = fromY + value6 * (toY - fromY);
                value4 = (value - value7) * (value - value7) + (value2 - value8) * (value2 - value8);
            }
            var d: Float;
            d = Math.sqrt(value4);
            if (d < 6.0) {
                e1.cancelVelocities();
                var gameHero: en.Hero = this._level.game.hero;
                var dist: Float = this.combatZoneCXMid * 24 - (gameHero.cx + gameHero.xr) * 24.0;
                dir = (dist > 0.0 ? 1 : -1);
                var strength: Float = Math.max(Math.abs(dist / 24.0), 2.0);
                e1.bump(dir * strength / 30.0 * 2.0, 0.0, null);
                if (e1.life > 0 && !e1.destroyed && e1.canBeHitBy(this) && !e1.cd._hasSetF(1654652928, e1.cd.baseFps, false)) {
                    var inf: Rows.MobSkillRow;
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
            var jawOpen: Int = 24;
            if (rate < 0.25) {
                this.jawsOffsetY = rate / 0.25 * jawOpen;
            } else {
                if (rate < 0.75) {
                    this.jawsOffsetY = jawOpen;
                    var hasSetF: Bool = this.cd._hasSetF(-1623195648, 0.1 * this.cd.baseFps, false);
                    if (!hasSetF && this.screamFx) {
                        this._level.fx.giantScream((this.cx + this.xr) * 24.0 + this.curHeadOffsetX, (this.cy + this.yr) * 24.0 - this.hei * 0.5 + this.curHeadOffsetY + 72.0);
                    }
                } else {
                    this.jawsOffsetY = (1.0 - (rate - 0.75) / 0.25) * jawOpen;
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
                this.cd._setF(-1621098496, 0.2 * this.cd.baseFps, false);
            } else {
                if (this.cd.fastCheck.exists(-1621098496)) {
                    this.jawsOffsetX = 0.0;
                    this.jawsOffsetY = 8.0 * this.cd._getRatio(-1621098496);
                } else {
                    if (this.lastGroundedHand != null) {
                        var openRate: Float = this.weakenedTime / 0.2;
                        if (openRate > 1.0) {
                            openRate = 1.0;
                        }
                        this.jawsOffsetX = 0.0;
                        this.jawsOffsetY = openRate * 24.0;
                    } else {
                        this.jawsOffsetX = 0.0;
                        this.jawsOffsetY = 0.0;
                    }
                }
            }
        }
        var spr2: HSprite = this.spr;
        spr2.x += this.curHeadOffsetX;
        var spr3: HSprite = this.spr;
        spr3.y += this.curHeadOffsetY;
        var spr4: HSprite = this.spr;
        var moved: Float = (spr4.y + Math.cos(pr.Game.ME.ftime * en.mob.boss.Giant.BREATHE_SPEED) * 2.0);
        spr4.y = moved;
        var shoulderOffsetY: Float = Math.cos(pr.Game.ME.ftime * en.mob.boss.Giant.BREATHE_SPEED + 0.2) * 2.0;
        shoulderOffsetY += Math.sin(this.laughRate) * 8.0;
        var jaws: HSprite = this.jaws;
        var jawsX: Float = (this.spr.x + this.jawsOffsetX);
        var jawsY: Float = (this.spr.y + Math.cos(pr.Game.ME.ftime * en.mob.boss.Giant.BREATHE_SPEED + 0.1) * 2.0 + this.jawsOffsetY);
        jaws.x = jawsX;
        jaws.y = jawsY;
        var torso: HSprite = this.torso;
        var torsoX: Float = (this.spr.x - this.curHeadOffsetX * 0.3);
        var torsoY: Float = (this.spr.y - this.curHeadOffsetY * 0.3 + shoulderOffsetY * 0.5 + Math.cos(pr.Game.ME.ftime * en.mob.boss.Giant.BREATHE_SPEED + 0.5) * 2.0);
        torso.x = torsoX;
        torso.y = torsoY;
        var torsoPoint: h2d.col.Point = this.torsoPoint;
        torsoPoint.x = this.torso.x;
        torsoPoint.y = this.torso.y;
        var leftShoulderPoint: h2d.col.Point = this.leftShoulderPoint;
        leftShoulderPoint.x = this.torso.x - 150.0;
        leftShoulderPoint.y = this.torso.y;
        var rightShoulderPoint: h2d.col.Point = this.rightShoulderPoint;
        rightShoulderPoint.x = this.torso.x + 150.0;
        rightShoulderPoint.y = this.torso.y;
        var leftShoulder2: HSprite = this.leftShoulder;
        leftShoulder2.x = this.leftShoulderPoint.x;
        leftShoulder2.y = this.leftShoulderPoint.y + shoulderOffsetY;
        var rightShoulder2: HSprite = this.rightShoulder;
        rightShoulder2.x = this.rightShoulderPoint.x;
        rightShoulder2.y = this.rightShoulderPoint.y + shoulderOffsetY;
        var leftShoulder3: HSprite = this.leftShoulder;
        var leftShoulder3Rot: Float = Math.max(this.leftHand.arm.upper.rotation - 0.25 * Math.PI, 0.0);
        leftShoulder3.rotation = leftShoulder3Rot;
        var rightShoulder3: HSprite = this.rightShoulder;
        var rightShoulder3Rot: Float = Math.min(this.rightHand.arm.upper.rotation + 0.28 * Math.PI, 0.0);
        rightShoulder3.rotation = rightShoulder3Rot;
        var leftShoulderBack2: HSprite = this.leftShoulderBack;
        leftShoulderBack2.x = this.leftShoulder.x;
        leftShoulderBack2.y = this.leftShoulder.y;
        var leftShoulderBack3: HSprite = this.leftShoulderBack;
        leftShoulderBack3.rotation = this.leftShoulder.rotation;
        var rightShoulderBack2: HSprite = this.rightShoulderBack;
        rightShoulderBack2.x = this.rightShoulder.x;
        rightShoulderBack2.y = this.rightShoulder.y;
        var rightShoulderBack3: HSprite = this.rightShoulderBack;
        rightShoulderBack3.rotation = this.rightShoulder.rotation;
        var leftShoulderSlots2: HSprite = this.leftShoulderSlots;
        leftShoulderSlots2.x = this.leftShoulder.x;
        leftShoulderSlots2.y = this.leftShoulder.y;
        var leftShoulderSlots3: HSprite = this.leftShoulderSlots;
        leftShoulderSlots3.rotation = this.leftShoulder.rotation;
        var rightShoulderSlots2: HSprite = this.rightShoulderSlots;
        rightShoulderSlots2.x = this.rightShoulder.x;
        rightShoulderSlots2.y = this.rightShoulder.y;
        var rightShoulderSlots3: HSprite = this.rightShoulderSlots;
        rightShoulderSlots3.rotation = this.rightShoulder.rotation;
        var leftShoulderFx2: HSprite = this.leftShoulderFx;
        leftShoulderFx2.x = this.leftShoulder.x;
        leftShoulderFx2.y = this.leftShoulder.y;
        var leftShoulderFx3: HSprite = this.leftShoulderFx;
        leftShoulderFx3.rotation = this.leftShoulder.rotation;
        var rightShoulderFx2: HSprite = this.rightShoulderFx;
        rightShoulderFx2.x = this.rightShoulder.x;
        rightShoulderFx2.y = this.rightShoulder.y;
        var rightShoulderFx3: HSprite = this.rightShoulderFx;
        rightShoulderFx3.rotation = this.rightShoulder.rotation;
        var leftShoulderGlow2: HSprite = this.leftShoulderGlow;
        leftShoulderGlow2.x = this.leftShoulder.x;
        leftShoulderGlow2.y = this.leftShoulder.y;
        var leftShoulderGlow3: HSprite = this.leftShoulderGlow;
        leftShoulderGlow3.rotation = this.leftShoulder.rotation;
        var rightShoulderGlow2: HSprite = this.rightShoulderGlow;
        rightShoulderGlow2.x = this.rightShoulder.x;
        rightShoulderGlow2.y = this.rightShoulder.y;
        var rightShoulderGlow3: HSprite = this.rightShoulderGlow;
        rightShoulderGlow3.rotation = this.rightShoulder.rotation;
        this.leftShoulderFx.alpha = 0.7 + (Math.cos(pr.Game.ME.ftime * en.mob.boss.Giant.BREATHE_SPEED + 0.3) + 1.0) * 0.5 * 0.3;
        this.rightShoulderFx.alpha = 0.7 + (Math.cos(pr.Game.ME.ftime * en.mob.boss.Giant.BREATHE_SPEED + 0.4) + 1.0) * 0.5 * 0.3;
        var n: Int = this.bossLevel - 1;
        if (n > 2) {
            n = 2;
        }
        if (!this._level.game.hasCinematic()) {
            var gameHero: en.Hero = this._level.game.hero;
            var heroSide: Bool = (gameHero.cx + gameHero.xr) * 24.0 > (this.cx + this.xr) * 24.0;
            if (heroSide == this.lastHeroSide) {
                this.stableHeroTime += super.get_tmod() / 60.0;
            } else {
                this.stableHeroTime = 0.0;
            }
            if (this.lastGroundedHand != null) {
                this.cd._setF(-1619001344, this.cd.baseFps, false);
            }
            if (this.cd.fastCheck.exists(-1619001344) && this.lastGroundedHand != null) {
                this.jaws.set_visible(true);
                if (({ var hand: en.mob.boss.giant.Hand = this.lastGroundedHand; (hand.cx + hand.xr) * 24.0; }) < this.weakenedX) {
                                        this.spr.set(null, "leftHeadSide", n);
                                        this.jaws.set(null, "leftMouthSide", n);
                } else {
                                        this.spr.set(null, "rightHeadSide", n);
                                        this.jaws.set(null, "rightMouthSide", n);
                }
            } else {
                if (this.cd.fastCheck.exists(1077936128)) {
                    this.jaws.set_visible(false);
                                        this.spr.set(null, "headMiddle", n);
                } else {
                    if (this.stableHeroTime > 0.2) {
                        if (this.stableHeroTime < 0.3 && this.stableHeroSide != heroSide) {
                                                        this.spr.set(null, "headMiddle", n);
                                                        this.jaws.set(null, "rightMouthSide", n);
                            this.jaws.set_visible(false);
                        } else {
                            this.jaws.set_visible(true);
                            if (heroSide) {
                                                                this.spr.set(null, "rightHeadSide", n);
                                                                this.jaws.set(null, "rightMouthSide", n);
                            } else {
                                                                this.spr.set(null, "leftHeadSide", n);
                                                                this.jaws.set(null, "leftMouthSide", n);
                            }
                            this.stableHeroSide = heroSide;
                        }
                    }
                }
            }
            this.lastHeroSide = heroSide;
        } else {
                        this.jaws.set(null, "leftMouthSide", n);
            this.jaws.set_visible(true);
        }
        if (this.ruby != null) {
            if (this.spr.groupName == "rightHeadSide") {
                                this.ruby.set(null, "rubyRight");
                                this.rubyGlow.set(null, "rubyRightAdd");
            } else {
                if (this.spr.groupName == "headMiddle") {
                                        this.ruby.set(null, "rubyMiddle");
                                        this.rubyGlow.set(null, "rubyMiddleAdd");
                } else {
                                        this.ruby.set(null, "rubyLeft");
                                        this.rubyGlow.set(null, "rubyLeftAdd");
                }
            }
        }
        var leftEyePoint: h2d.col.Point = this.leftEyePoint;
        leftEyePoint.x = this.spr.x - 24.0;
        leftEyePoint.y = this.spr.y - 24.0;
        var rightEyePoint: h2d.col.Point = this.rightEyePoint;
        rightEyePoint.x = this.spr.x + 24.0;
        rightEyePoint.y = this.spr.y - 24.0;
        if (((cast this._level.entitiesByClass.get(23388) : Array<Entity>).length) > 0 && this.cd.fastCheck.exists(-1633681408)) {
            this._level.fx.giantRumble(this._level.lDisp.biomeFxColor);
        }
        this.particlePool.update(super.get_tmod() * 0.5, null);
        var glowMaskShaderUvDelta__: h3d.Vector = this.glowMaskShader.uvDelta;
        glowMaskShaderUvDelta__.x = 0.0;
        glowMaskShaderUvDelta__.y = this.time * 0.015;
        glowMaskShaderUvDelta__.z = 0.0;
        glowMaskShaderUvDelta__.w = 1.0;
        var glowMaskShaderUvScale__: h3d.Vector = this.glowMaskShader.uvScale;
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
                var value: Float;
                value = 1.0 - chargingOldSkill.chargeF / (chargingOldSkill.chargeMaxF * chargingOldSkill.chargeMul);
                r = (value < 0.0 ? 0.0 : (value > 1.0 ? 1.0 : value));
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
            var audioTmp = this._level.lAudio;
            var loaderTmp = hxd.Res.get_loader();
            audioTmp.playEventOn((cast loaderTmp.loadCache("sfx/enm/enm_giant_stalactite.wav", hxd.res.Sound) : hxd.res.Sound), this, null, null, null);
            bu.initOrigin(x, y);
            return;
        }
    }

    public function createStalactiteWave(): Void {
        var NOISE_FREQS: Array<Float> = [1.0, 2.0, 4.0, 8.0, 16.0, 32.0];
        var NOISE_WEIGHTS: Array<Float> = [0.2, 0.5, 1.0, 0.7, 0.5, 0.4];
        var wid: Int = this.combatZoneCXMax - this.combatZoneCXMin >> 1;
        var rmap: RandMap = new RandMap(wid, NOISE_FREQS, NOISE_WEIGHTS, null);
        for (i in 0...wid) {
            var v = rmap.data[i];
            var cb: (Float, Float) -> Void = this.createStalactite;
            var x: Float = this.combatZoneCXMin * 24 + i * 2 * 24;
            var y: Float = this.combatZoneCYMin * 24;
            var sequenceCallback = () -> cb(x, y);
            this.delayer.addS(null, sequenceCallback, v * 2.0);
        }
        rmap.shuffle();
        for (i in 0...wid) {
            var v = rmap.data[i];
            var cb: (Float, Float) -> Void = this.createStalactite;
            var x: Float = this.combatZoneCXMin * 24 + i * 2 * 24;
            var y: Float = this.combatZoneCYMin * 24;
            var sequenceCallback = () -> cb(x, y);
            this.delayer.addS(null, sequenceCallback, 3.0 + v * 2.0);
        }
        var cd2: tool.Cooldown = this.cd;
        cd2._setF(-1633681408, 3.0 * this.cd.baseFps, false);
        var oldSkill: OldSkill = super.getOldSkill("laserVise");
        var secToFrames: Float = oldSkill.secToFrames(10.0);
        oldSkill.coolDownF = secToFrames;
        oldSkill.onSetCooldown(secToFrames);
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
        @:bypassAccessor this.dir = 1;
        this.curHeadOffsetX = this.curHeadOffsetX + (this.headOffsetTargetX - this.curHeadOffsetX) * 0.2;
        this.curHeadOffsetY = this.curHeadOffsetY + (this.headOffsetTargetY - this.curHeadOffsetY) * 0.2;
        super.fixedUpdate();
        if (this.cd.fastCheck.exists(1077936128)) {
            var inf: Rows.MobSkillRow = super.getOldSkillInfos("laserVise");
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
            var lastGroundedHand: en.mob.boss.giant.Hand = this.lastGroundedHand;
            this.eye.popOut((this.cx + this.xr) * 24.0 < (lastGroundedHand.cx + lastGroundedHand.xr) * 24.0);
        }
    }

    public override function onScream(): Void {
        super.onScream();
        this._level.viewport.shakeS(3.0, 3.0, 3.0);
        var cd2: tool.Cooldown = this.cd;
        cd2._setF(1602224128, 2.0 * this.cd.baseFps, false);
        var audioTmp = this._level.lAudio;
        var loaderTmp = hxd.Res.get_loader();
        audioTmp.playEvent((cast loaderTmp.loadCache("sfx/cine/rtc_giant_shout.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null);
        if (!this._level.game.hasCinematic()) {
            var viewport: Viewport = this._level.viewport;
            var tw2: Tweenie = viewport.tw;
            tw2.create_(function(): Dynamic {
                return viewport.zoom;
            }, function(obj: Dynamic): Void {
                viewport.set_zoom(cast(obj, Float));
            }, null, 1.1, null, 1500.0).update(viewport.updateSizes);
            var cd3: tool.Cooldown = this.cd;
            cd3._setF(1837105152, 0.5 * this.cd.baseFps, false);
        }
    }

    public override function onCooldownEnd(k: String, idx: Int): Void {
        super.onCooldownEnd(k, idx);
        switch (k) {
            case "screamBump":
                var n: Int = 0;
                var inlineL41: Array<en.Hero> = pr.Level.inlineL41(this._level.entitiesByClass, 60929);
                while (true) {
                    if (n >= inlineL41.length) {
                        break;
                    }
                    var h: en.Hero;
                    h = inlineL41[n];
                    n++;
                    h.cancelVelocities();
                    h.setAffectS(8, 1.0);
                }
            case "screaming":
                if (!this._level.game.hasCinematic()) {
                    var viewport: Viewport;
                    viewport = this._level.viewport;
                    var tw2: Tweenie;
                    tw2 = viewport.tw;

                    tw2.create_(function(): Dynamic { return viewport.zoom; }, function(obj: Dynamic): Void { viewport.set_zoom(cast(obj, Float)); }, null, 1.0, null, 500.0).update(viewport.updateSizes);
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
            p = this.particlePool.alloc(this.sbFxAdd, assetsFxTile._fxDirt[Std.random(assetsFxTile._fxDirt.length)], x + Math.cos(a) * d * 0.5 + Math.random() * 3.0 * (Std.random(2) * 2 - 1), y + Math.sin(a) * d + Math.random() * 3.0 * (Std.random(2) * 2 - 1), (null : { var __alloc: Int; }), null);
            p.scaleX = p.scaleY = (0.25 + Math.random() * 0.55) * (Std.random(2) * 2 - 1) * s;
            var value: Float;
            var rtChannelWeight22: Float = 1.0;
            value = (((16777215 : UInt) >>> 16) : UInt);
            var value2: Float;
            value2 = (((c >>> 16) : UInt) - value) * rtChannelWeight22;
            var value3: Float;
            value3 = value + value2;
            p.r = Std.int((value3 > 0.0 ? value3 + 0.5 : (value3 < 0.0 ? value3 - 0.5 : 0.0))) / 255.0;
            var value4: Float;
            value4 = (((16777215 : UInt) >>> 8 & 255) : UInt);
            var value5: Float;
            value5 = value4 + (((c >>> 8 & 255) : UInt) - value4) * rtChannelWeight22;
            p.g = Std.int((value5 > 0.0 ? value5 + 0.5 : (value5 < 0.0 ? value5 - 0.5 : 0.0))) / 255.0;
            var value6: Float;
            value6 = (((16777215 : UInt) & 255) : UInt);
            var value7: Float;
            value7 = (((c & 255) : UInt) - value6) * rtChannelWeight22;
            var value8: Float;
            value8 = value6 + value7;
            p.b = Std.int((value8 > 0.0 ? value8 + 0.5 : (value8 < 0.0 ? value8 - 0.5 : 0.0))) / 255.0;
            var a2: Float;
            a2 = 0.85 + Math.random() * 0.15000000000000002;
            if (a2 < p.a) {
                p.a = a2;
            }
            p.maxAlpha = a2;
            var value9: Float;
            value9 = a + 1.57 + 0.7 * dir;
            var value10: Float;
            value10 = (1.0 + Math.random()) * s * dir;
            p.moveAng(value9, value10);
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
            p = this.particlePool.alloc(this.sbFxNormal, assetsFxTile2._fxSmokeWhite[Std.random(assetsFxTile2._fxSmokeWhite.length)], x + radius * 0.5 * (Math.random() * 0.2) * 0.5, y + radius * (Math.random() * 0.2), (null : { var __alloc: Int; }), null);
            var value11: Float = 0.7 + Math.random() * 0.30000000000000004;
            var value12: Float = ((c >>> 16) : UInt);
            var value13: Float = value12 + ((((0 : UInt) >>> 16) : UInt) - value12) * value11;
            var value14: Float = ((c >>> 8 & 255) : UInt);
            var value15: Float = value14 + ((((0 : UInt) >>> 8 & 255) : UInt) - value14) * value11;
            var value16: Float = ((c & 255) : UInt);
            var value17: Float = value16 + ((((0 : UInt) & 255) : UInt) - value16) * value11;
            var n2: Int = Std.int((value13 > 0.0 ? value13 + 0.5 : (value13 < 0.0 ? value13 - 0.5 : 0.0))) << 16 | Std.int((value15 > 0.0 ? value15 + 0.5 : (value15 < 0.0 ? value15 - 0.5 : 0.0))) << 8 | Std.int((value17 > 0.0 ? value17 + 0.5 : (value17 < 0.0 ? value17 - 0.5 : 0.0)));
            var rtChannelWeight77: Float = 1.0;
            var value18: Float = (((16777215 : UInt) >>> 16) : UInt);
            var value19: Float = ((n2 >>> 16) : UInt);
            var value20: Float = value18 + (value19 - value18) * rtChannelWeight77;
            p.r = Std.int((value20 > 0.0 ? value20 + 0.5 : (value20 < 0.0 ? value20 - 0.5 : 0.0))) / 255.0;
            var value21: Float = (((16777215 : UInt) >>> 8 & 255) : UInt);
            var value22: Float = ((n2 >>> 8 & 255) : UInt);
            var value23: Float = value21 + (value22 - value21) * rtChannelWeight77;
            p.g = Std.int((value23 > 0.0 ? value23 + 0.5 : (value23 < 0.0 ? value23 - 0.5 : 0.0))) / 255.0;
            var value24: Float = (((16777215 : UInt) & 255) : UInt);
            var value25: Float = ((n2 & 255) : UInt);
            var value26: Float = value24 + (value25 - value24) * rtChannelWeight77;
            p.b = Std.int((value26 > 0.0 ? value26 + 0.5 : (value26 < 0.0 ? value26 - 0.5 : 0.0))) / 255.0;
            p.setFadeS(0.8 + Math.random() * 0.19999999999999996, 0.2, 0.2);
            p.alphaFlicker = 0.3;
            var value27: Float = (0.6 + Math.random() * 0.20000000000000007) * radius;
            p.scaleX = value27 / p.t.width;
            var value28: Float = (0.6 + Math.random() * 0.20000000000000007) * 2.0 * radius;
            p.scaleY = value28 / p.t.height;
            p.rotation = Math.random() * 0.5 * (Std.random(2) * 2 - 1);
            p.ds = Math.random() * 0.02 * (Std.random(2) * 2 - 1);
            p.set_lifeS(0.3);
        }
        n = 4;
        i = 0;
        while (i < n) {
            i++;
            var assetsFxTile3: tool.FxTileCache = Assets.fxTile;
            p = this.particlePool.alloc(this.sbFxNormal, assetsFxTile3._fxSmokeWhite[Std.random(assetsFxTile3._fxSmokeWhite.length)], x + radius * (Math.random() * 0.2) * 0.5, y + radius * (Math.random() * 0.2), (null : { var __alloc: Int; }), null);
            var value29: Float = 0.7 + Math.random() * 0.30000000000000004;
            var value30: Float = ((c >>> 16) : UInt);
            var value31: Float = value30 + ((((0 : UInt) >>> 16) : UInt) - value30) * value29;
            var value32: Float = ((c >>> 8 & 255) : UInt);
            var value33: Float = value32 + ((((0 : UInt) >>> 8 & 255) : UInt) - value32) * value29;
            var value34: Float = ((c & 255) : UInt);
            var value35: Float = value34 + ((((0 : UInt) & 255) : UInt) - value34) * value29;
            var n3: Int = Std.int((value31 > 0.0 ? value31 + 0.5 : (value31 < 0.0 ? value31 - 0.5 : 0.0))) << 16 | Std.int((value33 > 0.0 ? value33 + 0.5 : (value33 < 0.0 ? value33 - 0.5 : 0.0))) << 8 | Std.int((value35 > 0.0 ? value35 + 0.5 : (value35 < 0.0 ? value35 - 0.5 : 0.0)));
            var rtChannelWeight120: Float = 1.0;
            var value36: Float = (((16777215 : UInt) >>> 16) : UInt);
            var value37: Float = ((n3 >>> 16) : UInt);
            var value38: Float = value36 + (value37 - value36) * rtChannelWeight120;
            p.r = Std.int((value38 > 0.0 ? value38 + 0.5 : (value38 < 0.0 ? value38 - 0.5 : 0.0))) / 255.0;
            var value39: Float = (((16777215 : UInt) >>> 8 & 255) : UInt);
            var value40: Float = ((n3 >>> 8 & 255) : UInt);
            var value41: Float = value39 + (value40 - value39) * rtChannelWeight120;
            p.g = Std.int((value41 > 0.0 ? value41 + 0.5 : (value41 < 0.0 ? value41 - 0.5 : 0.0))) / 255.0;
            var value42: Float = (((16777215 : UInt) & 255) : UInt);
            var value43: Float = ((n3 & 255) : UInt);
            var value44: Float = value42 + (value43 - value42) * rtChannelWeight120;
            p.b = Std.int((value44 > 0.0 ? value44 + 0.5 : (value44 < 0.0 ? value44 - 0.5 : 0.0))) / 255.0;
            p.setFadeS(0.8 + Math.random() * 0.19999999999999996, 0.2, 0.5);
            p.alphaFlicker = 0.3;
            var value45: Float = (0.4 + Math.random() * 0.29999999999999993) * radius;
            p.scaleX = value45 / p.t.width;
            var value46: Float = (0.4 + Math.random() * 0.29999999999999993) * 2.0 * radius;
            p.scaleY = value46 / p.t.height;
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
            var tiles: tool.FxTileCache = Assets.fxTile;
            p = this.particlePool.alloc(this.sbFxNormal, tiles._fxBlurrySmoke[Std.random(tiles._fxBlurrySmoke.length)], x + Math.random() * 10.0 * (Std.random(2) * 2 - 1), y + Math.random() * 6.0 * (Std.random(2) * 2 - 1), (null : { var __alloc: Int; }), null);
            p.colorAnimS(c, 394771, 0.2 + Math.random() * 0.7);
            p.setFadeS(0.6 + Math.random() * 0.20000000000000007, 0.1, 0.25 + Math.random() * 0.5);
            p.scaleX = 0.4 + Math.random() * 0.19999999999999996;
            var pScaleX: Float = p.scaleX;
            var scaleY: Float = p.scaleX * (0.5 + Math.random() * 0.19999999999999996);
            p.scaleY = scaleY;
            p.scaleMul = 0.95 + Math.random() * 0.040000000000000036;
            p.dx = Math.random() * 2.0 * (Std.random(2) * 2 - 1);
            p.dy = Math.random() * 2.0 * (Std.random(2) * 2 - 1);
            p.gy = -(Math.random() * 0.4);
            p.frictX = p.frictY = 0.85 + Math.random() * 0.050000000000000044;
            p.rotation = Math.random() * 6.28;
            p.dr = Math.random() * 0.03 * (Std.random(2) * 2 - 1);
            p.set_lifeS(0.5);
        }
        i = 0;
        while (i < 10) {
            i++;
            var tiles2: tool.FxTileCache = Assets.fxTile;
            p = this.particlePool.alloc(this.sbFxNormal, tiles2._fxDotWhite[Std.random(tiles2._fxDotWhite.length)], x + Math.random() * 10.0 * (Std.random(2) * 2 - 1), y + Math.random() * 6.0 * (Std.random(2) * 2 - 1), (null : { var __alloc: Int; }), null);
            p.colorAnimS(c, 394771, 0.2 + Math.random() * 0.7);
            p.setFadeS(0.6 + Math.random() * 0.20000000000000007, 0.1, 0.25 + Math.random() * 0.5);
            p.dx = Math.random() * 4.0 * (Std.random(2) * 2 - 1);
            p.dy = Math.random() * 4.0 * (Std.random(2) * 2 - 1);
            p.frictX = p.frictY = 0.85 + Math.random() * 0.050000000000000044;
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
        var n: Int = -1631584256 | (uid & 2097151);
        var frames: Float = 0.02 * this.cd.baseFps;
        var flag: Bool;
        if (cd2.fastCheck.exists(n)) {
            flag = true;
        } else {
            cd2._setF(n, frames, false);
            flag = false;
        }
        if (flag) {
            return;
        }
        var i: Int = 0;
        while (i < 20) {
            i++;
            var a: Float = Math.random() * 3.14 * (Std.random(2) * 2 - 1);
            var d: Float = radius * (1.0 - ratio + Math.random() * 0.2);
            var assetsFxTile: tool.FxTileCache = Assets.fxTile;
            var p: HParticle = this.particlePool.alloc(this.sbFxAdd, ((cast assetsFxTile._fxLineWhite)[Std.random(assetsFxTile._fxLineWhite.length)]), x + Math.cos(a) * d, y + Math.sin(a) * d, (null : Null<Bool>), null, null);
            p.colorize(c);
            p.scaleX = 1.75 + Math.random() * 0.5;
            p.rotation = a;
            p.set_lifeS(0.05 + Math.random() * 0.05);
        }
    }

    public function updateSlotsGfx(right: Bool, level_: Int): Void { if (right) {
		if (this.rightSuperCharges == 0) {
			this.rightShoulderSlots.set(Assets.gameElements, "empty");
			this.rightShoulderFx.set(Assets.gameElements, "empty");
		} else {
			this.rightShoulderSlots.set(Assets.lib.get("atlas/giant.atlas"), "rightShoulderCharge" + this.rightSuperCharges);
			this.rightShoulderFx.set(Assets.lib.get("atlas/giant.atlas"), "rightShoulderCharge" + this.rightSuperCharges + "Glow");
		}
	} else {
		if (this.leftSuperCharges == 0) {
			this.leftShoulderSlots.set(Assets.gameElements, "empty");
			this.leftShoulderFx.set(Assets.gameElements, "empty");
		} else {
			this.leftShoulderSlots.set(Assets.lib.get("atlas/giant.atlas"), "leftShoulderCharge" + this.leftSuperCharges);
			this.leftShoulderFx.set(Assets.lib.get("atlas/giant.atlas"), "leftShoulderCharge" + this.leftSuperCharges + "Glow");
		}
	}
}

    public function fxSlot(pt: h2d.col.Point, spr: HSprite, nparts: Int, glowAlpha: Float): Void {
        var tmpPoint: h2d.col.Point = new h2d.col.Point();
        tmpPoint.x = pt.x;
        tmpPoint.y = pt.y;
        var tmpPointX: Float = tmpPoint.x;
        var pivotX: h2d.col.IPoint;
        if (!spr.destroyed && spr.lib != null && spr.groupName != null && spr.frameData != null) {
            var frameDataX: FrameData = spr.frameData;
            spr.rawTile.setPosition(frameDataX.x, frameDataX.y);
            spr.rawTile.setSize(frameDataX.wid, frameDataX.hei);
            var realX: Float = frameDataX.realX;
            var realY: Float = frameDataX.realY;
            var realWid: Float = frameDataX.realWid;
            var realHei: Float = frameDataX.realHei;
            pivotX = new h2d.col.IPoint();
            if (spr.pivot.isUsingCoord()) {
                pivotX.x = -Std.int(spr.pivot.coordX + realX);
                pivotX.y = -Std.int(spr.pivot.coordY + realY);
            } else if (spr.pivot.isUsingFactor()) {
                pivotX.x = -Std.int(realWid * spr.pivot.centerFactorX + realX);
                pivotX.y = -Std.int(realHei * spr.pivot.centerFactorY + realY);
            }
        } else {
            var tileWid: Float = spr.rawTile.width;
            var tileHei: Float = spr.rawTile.height;
            pivotX = new h2d.col.IPoint();
            if (spr.pivot.isUsingCoord()) {
                pivotX.x = -Std.int(spr.pivot.coordX);
                pivotX.y = -Std.int(spr.pivot.coordY);
            } else if (spr.pivot.isUsingFactor()) {
                pivotX.x = -Std.int(tileWid * spr.pivot.centerFactorX);
                pivotX.y = -Std.int(tileHei * spr.pivot.centerFactorY);
            }
        }
        spr.rawTile.dx = pivotX.x;
        spr.rawTile.dy = pivotX.y;
        tmpPoint.x = tmpPointX + spr.rawTile.dx;
        var tmpPointY: Float = tmpPoint.y;
        var pivotY: h2d.col.IPoint;
        if (!spr.destroyed && spr.lib != null && spr.groupName != null && spr.frameData != null) {
            var frameDataY: FrameData = spr.frameData;
            spr.rawTile.setPosition(frameDataY.x, frameDataY.y);
            spr.rawTile.setSize(frameDataY.wid, frameDataY.hei);
            var realX: Float = frameDataY.realX;
            var realY: Float = frameDataY.realY;
            var realWid: Float = frameDataY.realWid;
            var realHei: Float = frameDataY.realHei;
            pivotY = new h2d.col.IPoint();
            if (spr.pivot.isUsingCoord()) {
                pivotY.x = -Std.int(spr.pivot.coordX + realX);
                pivotY.y = -Std.int(spr.pivot.coordY + realY);
            } else if (spr.pivot.isUsingFactor()) {
                pivotY.x = -Std.int(realWid * spr.pivot.centerFactorX + realX);
                pivotY.y = -Std.int(realHei * spr.pivot.centerFactorY + realY);
            }
        } else {
            var tileWid: Float = spr.rawTile.width;
            var tileHei: Float = spr.rawTile.height;
            pivotY = new h2d.col.IPoint();
            if (spr.pivot.isUsingCoord()) {
                pivotY.x = -Std.int(spr.pivot.coordX);
                pivotY.y = -Std.int(spr.pivot.coordY);
            } else if (spr.pivot.isUsingFactor()) {
                pivotY.x = -Std.int(tileWid * spr.pivot.centerFactorX);
                pivotY.y = -Std.int(tileHei * spr.pivot.centerFactorY);
            }
        }
        spr.rawTile.dx = pivotY.x;
        spr.rawTile.dy = pivotY.y;
        tmpPoint.y = tmpPointY + spr.rawTile.dy;
        pt = spr.localToGlobal(tmpPoint);
        pt = this._level.scroller.globalToLocal(pt);
        var p: HParticle;
        for (i in 0...nparts) {
            var a: Float = Math.random() * 3.14 * (Std.random(2) * 2 - 1);
            var assetsFxTile: tool.FxTileCache = Assets.fxTile;
            p = this.particlePool.alloc(this.sbFxAdd, assetsFxTile._fxCircleWhite[Std.random(assetsFxTile._fxCircleWhite.length)], pt.x, pt.y, (null : { var __alloc: Int; }), null);
            p.colorize(16753408);
            var value1: Float = 5.0 + Math.random() * 7.0;
            p.dx = Math.cos(a) * value1;
            p.dy = Math.sin(a) * value1;
            p.setFadeS(0.5 + Math.random() * 0.30000000000000004, 0.0, 0.3);
            p.rotation = a;
            p.set_lifeS(0.2 + Math.random() * 0.6000000000000001);
            var value2: Float = 0.87 + Math.random() * 0.06000000000000005;
            p.frictY = value2;
            p.frictX = value2;
            var value3: Float = 0.2 + Math.random() * 0.2;
            p.setScale(value3);
            p.gx = 0.02 + Math.random() * 0.039999999999999994;
            var value4: Float = 0.08 + Math.random() * 0.06999999999999999;
            p.gy = value4;
        }
        for (i in 0...nparts) {
            var a: Float = Math.random() * 3.14 * (Std.random(2) * 2 - 1);
            var assetsFxTile2: tool.FxTileCache = Assets.fxTile;
            p = this.particlePool.alloc(this.sbFxAdd, assetsFxTile2._fxLineWhite[Std.random(assetsFxTile2._fxLineWhite.length)], pt.x, pt.y, (null : { var __alloc: Int; }), null);
            p.colorize(16753408);
            var value5: Float = 8.0 + Math.random() * 8.0;
            p.dx = Math.cos(a) * value5;
            p.dy = Math.sin(a) * value5;
            p.setFadeS(0.5 + Math.random() * 0.30000000000000004, 0.0, 0.2);
            p.scaleX = 1.0 + Math.random() * 0.5;
            p.rotation = a;
            p.set_lifeS(0.1 + Math.random() * 0.4);
            var value6: Float = 0.8 + Math.random() * 0.04999999999999993;
            p.frictY = value6;
            p.frictX = value6;
            var value7: Float = 1.0 + Math.random() * 0.8;
            p.scaleX = value7;
        }
        p = this.particlePool.alloc(this.sbFxAdd, this._level.fx.makeFxTile(Assets.fx.getTile("fxGlowYellow", 0.5, 0.5), null), pt.x, pt.y, (null : { var __alloc: Int; }), null);
        p.colorize(16753408);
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
            this.delayer.addS("handCharge", () -> subColorBlink(hand.spr, color, 1.0, fadeOutTime), 0.05);
            this.delayer.addS("braceCharge", () -> subColorBlink(hand.arm.bracelet, color, 1.0, fadeOutTime), 0.1);
            this.delayer.addS("lowerCharge", () -> subColorBlink(hand.arm.lower, color, 1.0, fadeOutTime), 0.15);
            this.delayer.addS("upperCharge", () -> subColorBlink(hand.arm.upper, color, 1.0, fadeOutTime), 0.2);
            this.delayer.addS("shoulderCharge", () -> subColorBlink(shoulder, color, 1.0, fadeOutTime), 0.25);
            this.delayer.addS("shoulderSlot", () -> {
                updateSlotsGfx(right, newCharges);
                var pt: h2d.col.Point = points[newCharges - 1];
                fxSlot(pt, shoulder, 30, 1.0);
            }, 0.3);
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
        var body: h2d.Layers = this.body;
        if (body != null && body.parent != null) {
            body.parent.removeChild(body);
        }
        this.setLeftFloorState(true);
        this.setRightFloorState(true);
        if (!this._level.game.isTraining()) {
            for (e in (cast pr.Level.inlineL41(this._level.entitiesByClass, 30847) : Array<en.inter.door.BossDoor>)) {
                e.openAndUnlock();
            }
            var user = this._level == null ? null : this._level.game.user;
            user.story.counters.set("giantKilled", 1);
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

    public function applyBossRushModifier(bossRushProps: Rows.BossRushBossesRowProps): Void {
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
            var value: Float;
            value = h.getIdleMinTime() * 0.9;
            h.idleTime = Math.random() * value;
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.boss.Giant.__eclids;
    }
}
