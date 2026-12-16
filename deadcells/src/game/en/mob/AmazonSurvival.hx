// This file has been completely decompiled.
package en.mob;

import tool.skill.OldSkill;
import level.LevelMap;
import level.LevelTypes.Marker;
import level.LevelTypes.SpotFlags;
import level.Platform;
import level.Room;
import libs.Delayer;
import libs.heaps.HParticle;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.AnimManager.AnimInstance;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSpriteBatch;
import libs.misc.Bresenham;
import libs.misc.Tweenie;

enum __ClosureCtx_12067 {
    Ctx(arg0: en.mob.AmazonSurvival, arg1: (({ var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; }, tool.skill.OldMobSkill, Bool, Entity) -> Void));
}

enum __ClosureCtx_12071 {
    Ctx(arg0: ((Float, Float) -> Void), arg1: Float, arg2: Float);
}

enum __ClosureCtx_12073 {
    Ctx(arg0: en.mob.AmazonSurvival, arg1: ((Float, Float) -> Void));
}

enum __ClosureCtx_12091 {
    Ctx(arg0: GameCinematic, arg1: en.mob.AmazonSurvival);
}

class AmazonSurvival extends en.mob.AmazonBase {
    public static var __clid: Int = hxbit.Serializer.registerClass(en.mob.AmazonSurvival);
    public static var __eclids: Array<Int> = [17814, 31269, 32068, 38538];

    public var jumpData: tool.skill.mobSkill.TeleJump.TeleJumpData;
    public var isRunning: Bool;
    public var teleportPhase: Bool;
    public var atkType: en.mob.BallAtkType;
    public var ballAttackNoPullCount: Int;
    public var tryToPreventDeathBool: Bool;
    public var wreckingBallChain: Bool;
    public var needResetFromPos: Bool;
    public var firstBossFightPotionTaken: Bool;
    public var secondBossFightPotionTaken: Bool;
    public var chainHookRight: tool.HookChainSurvival;
    public var chainHookLeft: tool.HookChainSurvival;
    public var walking: Bool;
    public var ccMissedToCc2: Int;
    public var ccNextIsCc2: Bool;
    public var ccMissedCounter: Int;
    public var ccTouched: Bool;
    public var survivalBossRushModifiers: { var ccChargeMultiplier: Float; };
    public var sbFx: HSpriteBatch;
    public var chainLeft: en.mob.AmazonSurvival.AmazonSurvivalChain;
    public var chainRight: en.mob.AmazonSurvival.AmazonSurvivalChain;
    public var animTracks: haxe.ds.StringMap<haxe.ds.StringMap<Dynamic>>;

    public function new(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int, reveal: Bool) {
        this.ccTouched = false;
        this.ccMissedCounter = 0;
        this.ccNextIsCc2 = false;
        this.ccMissedToCc2 = 0;
        this.walking = false;
        this.secondBossFightPotionTaken = false;
        this.firstBossFightPotionTaken = false;
        this.needResetFromPos = false;
        this.wreckingBallChain = false;
        this.tryToPreventDeathBool = false;
        this.ballAttackNoPullCount = 0;
        this.atkType = en.mob.BallAtkType.Front;
        this.teleportPhase = false;
        super(lvl, x, y, "AmazonSurvival", dmgTier, lifeTier, reveal);
        this.animTracks = Assets.getAnimationTracks(hxd.Res.get_loader().loadCache("atlas/Servante_tracks.json", hxd.res.Resource));
        super.setAffectS(27, 99999.0);
        super.setAffectS(25, 99999.0);
        super.setAffectS(5, 99999.0);
        if (this._infos == null) {
            this._infos = Data.mob.byId.get(this.type);
        }
        this.waitTimeDesync = cast(this._infos.props.delay, Float);
        this.isAlwaysUpdated = true;
        this.hei = 72.0;
        this.radius = 16.32;
        this.isRunning = false;
        this.survivalBossRushModifiers = { ccChargeMultiplier: 1.0 };
    }

    public static function create(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int, reveal: Bool): en.mob.AmazonSurvival {
        var e: en.mob.AmazonSurvival = new en.mob.AmazonSurvival(lvl, x, y, dmgTier, lifeTier, reveal);
        e.init();
        return e;
    }

    public override function get_shootX(): Float {
        return this.get_handRightX();
    }

    public override function get_shootY(): Float {
        return this.get_handRightY();
    }

    public function get_ballLeftTipTracks(): Array<Int> {
        if (this.animTracks != null) {
            return (this.animTracks.get(this.spr.groupName) : haxe.ds.StringMap<Dynamic>).get("Bip001 Prop1");
        }
        return null;
    }

    public function get_ballRightTipTracks(): Array<Int> {
        if (this.animTracks != null) {
            return (this.animTracks.get(this.spr.groupName) : haxe.ds.StringMap<Dynamic>).get("Bip001 Prop2");
        }
        return null;
    }

    public function get_handLeftTipTracks(): Array<Int> {
        if (this.animTracks != null) {
            return (this.animTracks.get(this.spr.groupName) : haxe.ds.StringMap<Dynamic>).get("Bip001 R Hand");
        }
        return null;
    }

    public function get_handRightTipTracks(): Array<Int> {
        if (this.animTracks != null) {
            return (this.animTracks.get(this.spr.groupName) : haxe.ds.StringMap<Dynamic>).get("Bip001 L Hand");
        }
        return null;
    }

    public function get_ballLeftX(): Float {
        if (this.spr.frameData == null) {
            return this.spr.x;
        }
        var pivotXToGlobal: Float = this.spr.x - this.spr.frameData.realWid * this.spr.pivot.centerFactorX * this.dir;
        return pivotXToGlobal + (this.get_ballLeftTipTracks() : tool.AnimationTrack.AnimationTrack).x(this.spr.frame) * this.dir;
    }

    public function get_ballLeftY(): Float {
        if (this.spr.frameData == null) {
            return this.spr.y;
        }
        var pivotYToGlobal: Float = this.spr.y - this.spr.frameData.realHei * this.spr.pivot.centerFactorY;
        return pivotYToGlobal + (this.get_ballLeftTipTracks() : tool.AnimationTrack.AnimationTrack).y(this.spr.frame);
    }

    public function get_ballRightX(): Float {
        if (this.spr.frameData == null) {
            return this.spr.x;
        }
        var pivotXToGlobal: Float = this.spr.x - this.spr.frameData.realWid * this.spr.pivot.centerFactorX * this.dir;
        return pivotXToGlobal + (this.get_ballRightTipTracks() : tool.AnimationTrack.AnimationTrack).x(this.spr.frame) * this.dir;
    }

    public function get_ballRightY(): Float {
        if (this.spr.frameData == null) {
            return this.spr.y;
        }
        var pivotYToGlobal: Float = this.spr.y - this.spr.frameData.realHei * this.spr.pivot.centerFactorY;
        return pivotYToGlobal + (this.get_ballRightTipTracks() : tool.AnimationTrack.AnimationTrack).y(this.spr.frame);
    }

    public function get_handLeftX(): Float {
        if (this.spr.frameData == null) {
            return this.spr.x;
        }
        var pivotXToGlobal: Float = this.spr.x - this.spr.frameData.realWid * this.spr.pivot.centerFactorX * this.dir;
        return pivotXToGlobal + (this.get_handLeftTipTracks() : tool.AnimationTrack.AnimationTrack).x(this.spr.frame) * this.dir;
    }

    public function get_handLeftY(): Float {
        if (this.spr.frameData == null) {
            return this.spr.y;
        }
        var pivotYToGlobal: Float = this.spr.y - this.spr.frameData.realHei * this.spr.pivot.centerFactorY;
        return pivotYToGlobal + (this.get_handLeftTipTracks() : tool.AnimationTrack.AnimationTrack).y(this.spr.frame);
    }

    public function get_handRightX(): Float {
        if (this.spr.frameData == null) {
            return this.spr.x;
        }
        var pivotXToGlobal: Float = this.spr.x - this.spr.frameData.realWid * this.spr.pivot.centerFactorX * this.dir;
        return pivotXToGlobal + (this.get_handRightTipTracks() : tool.AnimationTrack.AnimationTrack).x(this.spr.frame) * this.dir;
    }

    public function get_handRightY(): Float {
        if (this.spr.frameData == null) {
            return this.spr.y;
        }
        var pivotYToGlobal: Float = this.spr.y - this.spr.frameData.realHei * this.spr.pivot.centerFactorY;
        return pivotYToGlobal + (this.get_handRightTipTracks() : tool.AnimationTrack.AnimationTrack).y(this.spr.frame);
    }

    public override function init(): Void {
        this.chainLeft = new en.mob.AmazonSurvival.AmazonSurvivalChain();
        var chainLeft2: en.mob.AmazonSurvival.AmazonSurvivalChain = this.chainLeft;
        var var3: pr.Level = this._level;
        if (this._infos == null) {
            this._infos = Data.mob.byId.get(this.type);
        }
        chainLeft2.init(var3, this._infos.props.chainSegmentCount, this, null);
        this.chainLeft.getEndX = () -> this.get_ballLeftX();
        this.chainLeft.getEndY = () -> this.get_ballLeftY();
        this.chainLeft.getStartX = () -> this.get_handLeftX();
        this.chainLeft.getStartY = () -> this.get_handLeftY();
        this.chainRight = new en.mob.AmazonSurvival.AmazonSurvivalChain();
        var chainRight2: en.mob.AmazonSurvival.AmazonSurvivalChain = this.chainRight;
        var var11: pr.Level = this._level;
        if (this._infos == null) {
            this._infos = Data.mob.byId.get(this.type);
        }
        chainRight2.init(var11, this._infos.props.chainSegmentCount, this, null);
        this.chainRight.getEndX = () -> this.get_ballRightX();
        this.chainRight.getEndY = () -> this.get_ballRightY();
        this.chainRight.getStartX = () -> this.get_handRightX();
        this.chainRight.getStartY = () -> this.get_handRightY();
        this.chainHookRight = new tool.HookChainSurvival(this, "servanteChain", "ServanteBall", 312.0, () -> pr.Level.inlineL41(this._level.entitiesByClass, 60929), "right");
        this.chainHookLeft = new tool.HookChainSurvival(this, "servanteChain", "ServanteBall", 312.0, () -> pr.Level.inlineL41(this._level.entitiesByClass, 60929), "left");
        super.init();
    }

    public override function registerToManager(): Void {
        this.manager.amazonSurvival = this;
    }

    public override function initGfx(): Void {
        super.initGfx();
        var fxServante: SpriteLib = Assets.tryGetAtlas(DynamicLoadAtlas.FxServante);
        if (fxServante != null) {
            if (fxServante.pages.length > 1) {
                throw "Cannot access tile when there is multiple pages";
            }
            this.sbFx = new HSpriteBatch(fxServante.pages[0], null);
            this.sbFx.blendMode = h2d.BlendMode.Add;
            this.sbFx.hasRotationScale = true;
            this._level.scroller.addChildAt(this.sbFx, Const.DP_FOREGROUND_FX);
        }
        var get2: SpriteLib = Assets.lib.get("atlas/Servante.atlas");
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        super.initSprite(get2, null, 0.5, 0.5, null, true, null, ImageExtender.toNormalMap((cast loader.loadCache("atlas/Servante0_n.png", hxd.res.Image) : hxd.res.Image)));
        super.setColorMap("Servante", "default", null);
        this.spr.get_anim().registerStateAnim("idle", 0, null, function(): Bool {
        if (!this.hasSkillCharging()) {
            return !this.cd.fastCheck.exists(-1698693120);
        }
        return false;
    });
        this.spr.get_anim().registerTransition("land", "walk", "rise", null, null, null);
    }

    public override function onCooldownEnd(k: String, idx: Int): Void {
        var var11: LevelMap;
        var var67: LevelMap;
        var cx2: Int;
        var var71: Int;
        var yr2: Float;
        var var14: LevelMap;
        var groundYr: Float;
        var var23: Bool;
        var var96: LevelMap;
        var var98: Int;
        var var99: Int;
        var oldSkill2: OldSkill;
        super.onCooldownEnd(k, idx);
        switch (k) {
            case "checkMissedCc":
                if (!this.ccTouched) {
                    this.ccMissedCounter++;
                    if (this.ccMissedCounter >= this.ccMissedToCc2) {
                        this.ccNextIsCc2 = true;
                    }
                }
            case "pullbackEnd":
                if (this._level != null) {
                    if (this._level == null) {
                        var11 = null;
                    } else {
                        var11 = this._level.map;
                    }
                    if (var11 != null) {
                        if (this._level == null) {
                            var67 = null;
                        } else {
                            var67 = this._level.map;
                        }
                        cx2 = this.cx;
                        var71 = this.cy + 1;
                        if (cx2 < 0 || cx2 >= var67.wid || var71 < 0 || var71 >= var67.hei || var67.collisions[cx2 + var71 * var67.wid] & 1 != 0) {
                            yr2 = this.yr;
                            if (this._level == null) {
                                var14 = null;
                            } else {
                                var14 = this._level.map;
                            }
                            groundYr = var14.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                            if (yr2 >= groundYr && this.dy == 0.0) {
                                var23 = true;
                            } else {
                                if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                                    if (this._level == null) {
                                        var96 = null;
                                    } else {
                                        var96 = this._level.map;
                                    }
                                    var98 = this.cx;
                                    var99 = this.cy;
                                    var23 = var98 >= 0 && var98 < var96.wid && var99 >= 0 && var99 < var96.hei && var96.collisions[var98 + var99 * var96.wid] & 512 != 0;
                                } else {
                                    var23 = false;
                                }
                            }
                        } else {
                            if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                                if (this._level == null) {
                                    var96 = null;
                                } else {
                                    var96 = this._level.map;
                                }
                                var98 = this.cx;
                                var99 = this.cy;
                                var23 = var98 >= 0 && var98 < var96.wid && var99 >= 0 && var99 < var96.hei && var96.collisions[var98 + var99 * var96.wid] & 512 != 0;
                            } else {
                                var23 = false;
                            }
                        }
                    } else {
                        var23 = false;
                    }
                } else {
                    var23 = false;
                }
                if (!var23) {
                    this.spr.get_anim().play("jumpDown", null, null).loop(null);
                }
                this.dx *= 0.05;
                this.frict = 0.3;
                this.hasGravity = true;
                this.collisionMode = CollisionMode.Normal;
                this.baseWeight = 1.0;
            case "tpAway":
                super.removeAllAffects(8);
                this.teleJump.interrupt();
                if (!this.manager.openedDoors) {
                    this.tpAwayFromHeroBool = true;
                }
                var oldSkill: OldSkill = super.getOldSkill("teleport");
                if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
                    throw "Not a OldMobSkill: " + "teleport";
                }
                Std.downcast(oldSkill, tool.skill.OldMobSkill).prepareOnOwnerTarget(null, null);
            case "tpInsideBossRoom":
                if (!this.cd.fastCheck.exists(1048576000) && !super.insideRoom()) {
                    this.teleJump.interrupt();
                    this.unlockAi();
                    oldSkill2 = super.getOldSkill("teleport");
                    if (!Std.is(oldSkill2, tool.skill.OldMobSkill)) {
                        throw "Not a OldMobSkill: " + "teleport";
                    }
                    Std.downcast(oldSkill2, tool.skill.OldMobSkill).prepareOnOwnerTarget(null, null);
                }
        }
    }

    public override function initSkills(): Void {
        var var59: (Void -> Void);
        var var97: Float;
        super.initSkills();
        super.setAffectS(64, 99999.0);
        var inf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("teleport");
        var atk: tool.skill.OldMobSkill = super.createOldMobSkill(inf);
        atk.canUse = this.teleportIf;
        atk.ignoreUnconsciousness = true;
        atk.ignoreInterrupt = true;
        atk.addSurroundingCircle(inf.radius);
        atk.dynOnChargeStart = () -> {
        var cdInst: tool.Cooldown.CdInst;
        var teleportTo2: tool.CPoint;
        var chaseFleeSpotX: Int;
        var chaseFleeSpotY: Int;
        var d: Float;
        this.tpResistance(true);
        this.killWreckingBallAtq();
        var cd2: tool.Cooldown = this.cd;
        var var50: Float = Math.ffloor(this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(1061158912);
        if (get2 == null || !(var50 < get2.frames) || !false) {
            if (var50 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var50;
                } else {
                    cdInst = new tool.Cooldown.CdInst(1061158912, var50);
                    cd2.fastCheck.set(1061158912, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
        this.hasGravity = true;
        this.baseWeight = 1.0;
        this.frict = 0.3;
        this.collisionMode = CollisionMode.Normal;
        this.spr.get_anim().play(inf.chargeAnim, null, null);
        atk.playChargeSfx(null, null, false, 0.0, null);
        var var3: Bool = this.cd.fastCheck.exists(-1746927616);
        if (!var3) {
            if (this.teleportTo == null) {
                this.teleportTo = new tool.CPoint(0, 0);
            }
            var3 = this.fledChase;
            if (var3) {
                teleportTo2 = this.teleportTo;
                chaseFleeSpotX = this.manager.getChaseFleeSpotX(0);
                chaseFleeSpotY = this.manager.getChaseFleeSpotY(0);
                teleportTo2.cx = chaseFleeSpotX;
                teleportTo2.cy = chaseFleeSpotY;
            } else {
                var3 = this.tpAwayFromHeroBool;
                if (var3) {
                    this.pickASpotToTP(this.endBossFightBool);
                    this.endBossFightBool = false;
                } else {
                    if (this.inBossRoom()) {
                        if (!this.findTPSpotBehindHero()) {
                            this.teleportCloseToHero();
                        } else {
                            this.teleportCloseToHero(true);
                        }
                    } else {
                        this.teleportCloseToHero(true);
                    }
                }
            }
        } else {
            var cd3: tool.Cooldown = this.cd;
            var get3: tool.Cooldown.CdInst = cd3.fastCheck.get(1044381696);
            if (get3 != null) {
                cd3.cdList.remove(get3);
                get3.frames = 0.0;
                cd3.fastCheck.remove(get3.k);
            }
        }
        if (this.inBossRoom()) {
            this.addAfterImage((this.teleportTo.cx + 4 * this.dir * -1) * 24, (this.teleportTo.cy - 4) * 24, this.dir);
        }
        var chargeF2: Float = atk.chargeF;
        if (chargeF2 > 0.0) {
            d = atk.framesToSec(atk.chargeF);
        } else {
            d = 0.0;
        }
        this._level.fx.teleportArrival((this.teleportTo.cx + 0.5) * 24.0, (this.teleportTo.cy + 0.5) * 24.0, d, 15286550);
        this._level.fx.aggressiveTeleport((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, (this.teleportTo.cx + 0.5) * 24.0, (this.teleportTo.cy + 0.5) * 24.0, 15286550, d * 0.7, d * 0.3);
        return;
    };
        atk.dynOnInterrupt = function(_arg): Void { this.tpResistance(false); };
        atk.dynOnCharging = (this_) -> {
        var var17: Bool;
        var var42: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var var58: Bool;
        if (this_ > 0.3) {
            this.spr.get_anim().play(inf.execAnim, null, null);
        }
        if (this_ >= 0.4) {
            var cd2: tool.Cooldown = this.cd;
            var cdBaseFps: Float = this.cd.baseFps;
            if (cd2.fastCheck.exists(-1740636160)) {
                var17 = true;
            } else {
                var42 = Math.ffloor(cdBaseFps * 1000.0) / 1000.0;
                get2 = cd2.fastCheck.get(-1740636160);
                if (get2 == null || !(var42 < get2.frames) || !false) {
                    if (var42 <= 0.0 && get2 != null) {
                        if (get2 != null) {
                            cd2.cdList.remove(get2);
                            get2.frames = 0.0;
                            cd2.fastCheck.remove(get2.k);
                        }
                    } else {
                        if (get2 != null) {
                            get2.frames = var42;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(-1740636160, var42);
                            cd2.fastCheck.set(-1740636160, cdInst);
                            cd2.cdList.push(cdInst);
                        }
                    }
                }
                var17 = false;
            }
            var58 = !var17;
        } else {
            var58 = false;
        }
        if (var58) {
            var var59: en.mob.AmazonSurvival = this;
            var var61: Null<Int> = 16776960;
            var var4: Float = inf.charge * 0.8;
            var o: tool.OnionSkin = tool.OnionSkin.fromEntity(var59, null, var61, cast 1, var4, false);
            var var71: Float = (this.teleportTo.cx + 0.5) * 24.0;
            var var77: Int = (this.teleportTo.cy + 1) * 24;
            o.posChanged = true;
            o.x = var71;
            o.posChanged = true;
            o.y = var77;
            this._level.fx.dust_effect((this.teleportTo.cx + 0.5) * 24.0, (this.teleportTo.cy + 1) * 24 - 15.0, 1.0, 12299659);
        }
        this._level.fx.chargeCaster(this, this_, 15286550);
        return;
    };
        var var16: (Void -> Int) = () -> {
        var var210: Int;
        this.teleJump.interrupt();
        var teleJump2: tool.skill.mobSkill.TeleJump = this.teleJump;
        if (teleJump2.jumpData != null) {
            this.teleJump.jumpData.jumpFrom = new tool.FPoint(this.teleportTo.cx * 24, this.teleportTo.cy * 24);
            this.teleJump.jumpData.jumpTo = new tool.FPoint(this.teleportTo.cx * 24, this.teleportTo.cy * 24);
        }
        if (!this.tpAwayFromHeroBool) {
            if (this.fledChase) {
                atk.playReleaseSfx(null, null, false, 0.0, null);
                this._level.fx.entityTeleport((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, (this.teleportTo.cx + 0.5) * 24.0 * 24.0, ((this.teleportTo.cy + 0.5) * 24.0 + 1.0) * 24.0 - this.hei * 0.5, 16612096);
                this.setPosCase(this.teleportTo.cx, this.teleportTo.cy, null, null);
            } else {
                this._level.fx.entityTeleport((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, (this.teleportTo.cx + 0.5) * 24.0 * 24.0, ((this.teleportTo.cy + 0.5) * 24.0 + 1.0) * 24.0 - this.hei * 0.5, 16612096);
                this.setPosCase(this.teleportTo.cx, this.teleportTo.cy, null, null);
                atk.playReleaseSfx(null, null, false, 0.0, null);
            }
        } else {
            atk.playReleaseSfx(null, null, false, 0.0, null);
            this._level.fx.entityTeleport((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, (this.teleportTo.cx + 0.5) * 24.0 * 24.0, ((this.teleportTo.cy + 0.5) * 24.0 + 1.0) * 24.0 - this.hei * 0.5, 16612096);
            this.setPosCase(this.teleportTo.cx, this.teleportTo.cy, null, null);
        }
        if (this.cd.fastCheck.exists(1056964608)) {
            var cd2: tool.Cooldown = this.cd;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(1056964608);
            if (get2 != null) {
                cd2.cdList.remove(get2);
                get2.frames = 0.0;
                cd2.fastCheck.remove(get2.k);
            }
        }
        var aTarget2: Entity = this.aTarget;
        if (aTarget2 == null) {
            var210 = this.dir;
        } else {
            var var216: Float = this.cx + this.xr;
            var210 = ((aTarget2.cx + aTarget2.xr) * 24.0 < var216 * 24.0 ? -1 : 1);
        }
        var var226: Int = (var210 >= 0 ? 1 : -1);
        if (this.onDirChange != null && this.dir != var226) {
            this.onDirChange(var226);
        }
        this.dir = var226;
        if (this.cd.fastCheck.exists(-1746927616)) {
            this.spr.get_anim().play("weak", null, null).loop(null);
        } else {
            this.spr.get_anim().play(inf.execAnim, null, null);
        }
        this.tpResistance(false);
        this.ccNextIsCc2 = false;
        this.ccMissedCounter = 0;
        return 0;
    };
        var59 = var16;
        atk.dynOnChargeComplete = var59;
        this.jumpData = new tool.skill.mobSkill.TeleJump.TeleJumpData();
        this.teleJump = super.addAttack_tool_skill_mobSkill_TeleJump(tool.skill.mobSkill.TeleJump, "teleportJump");
        this.teleJump.setTeleJumpData(this.jumpData);
        this.teleJump.chooseDestination = this.chooseDestination;
        this.teleJump.onJumpEndCallback = function() {
        this.bdx /= 2.5;
        this.bdy /= 2.5;
    };
        this.teleJump.listAlikes = function(): Array<Dynamic> {
        var var1: Array<Entity> = ([] : Array<Entity>);
        for (var8 in (cast pr.Level.inlineL41(this._level.entitiesByClass, 17814) : Array<en.mob.AmazonSurvival>)) {
            var1.push(var8);
        }
        return var1;
    };
        var onTouchEntityCC: (({ var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; }, tool.skill.OldMobSkill, Bool, Entity) -> Void) = function(inf, atk: tool.skill.OldMobSkill, cc2: Bool, e: Entity) {
        if (this.ccTouched && Std.is(e, en.Hero)) {
            return;
        }
        var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMobAndHit(this, inf.power, null, e);
        if (a.hitResult == HitResult.Block) {
            atk.delayer.cancelEverything();
        } else {
            if (a.inflictedDmg > 0 && Std.is(e, en.Hero)) {
                this.ccTouched = true;
            }
        }
    };
        var onBeforePrepareCC: (({ var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; }, tool.skill.OldMobSkill, Bool) -> Void) = function(inf, atk: tool.skill.OldMobSkill, cc2: Bool) {
        var var7: Int;
        if (atk.isReady()) {
            var arg0ATarget: Entity = this.aTarget;
            if (arg0ATarget == null) {
                var7 = this.dir;
            } else {
                var7 = ((arg0ATarget.cx + arg0ATarget.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
            }
            var var22: Int = (var7 >= 0 ? 1 : -1);
            if (this.onDirChange != null && this.dir != var22) {
                this.onDirChange(var22);
            }
            this.dir = var22;
        }
    };
        var onChargeStartCC: (({ var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; }, tool.skill.OldMobSkill, Bool) -> Void) = function(inf, atk: tool.skill.OldMobSkill, cc2: Bool) {
        var var37: Float;
        this.spr.get_anim().play(inf.chargeAnim, null, null);
        var anim: AnimManager = this.spr.get_anim();
        if (!anim.destroyed && anim.stack.length > 0) {
            anim.stack[anim.stack.length - 1].speed = cast(inf.chargeAnimSpd, Float);
        }
        atk.playChargeSfx(null, null, false, 0.0, null);
        if (this.bossRushModifiers.modifiersEnabled) {
            var37 = this.survivalBossRushModifiers.ccChargeMultiplier;
        } else {
            var37 = 1.0;
        }
        atk.setChargeMul(var37);
        this.ccTouched = false;
        this.move.stop();
    };
        var onChargingCC: (({ var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; }, tool.skill.OldMobSkill, Bool, Float) -> Void) = (__lam0: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; }, __lam1: tool.skill.OldMobSkill, __lam2: Bool, __lam3: Float) -> __anon_27106(__ClosureCtx_12067.Ctx(this, onTouchEntityCC), __lam0, __lam1, __lam2, __lam3);
        var onAttackAnimCC: (({ var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; }, tool.skill.OldMobSkill, Bool) -> Void) = function(inf, atk: tool.skill.OldMobSkill, cc2: Bool) {
        var var33: Float;
        this.spr.get_anim().play(inf.execAnim, null, null);
        var anim: AnimManager = this.spr.get_anim();
        if (!anim.destroyed && anim.stack.length > 0) {
            var var15: AnimInstance = anim.stack[anim.stack.length - 1];
            var infExecAnimSpd: Float = cast(inf.execAnimSpd, Float);
            if (this.bossRushModifiers.modifiersEnabled) {
                var33 = 1.0 / this.survivalBossRushModifiers.ccChargeMultiplier;
            } else {
                var33 = 1.0;
            }
            var15.speed = infExecAnimSpd * var33;
        }
    };
        var onFxFrameCC: (({ var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; }, tool.skill.OldMobSkill, Bool) -> Void) = function(inf, atk: tool.skill.OldMobSkill, cc2: Bool) {
        var var21: Null<Float>;
        if (inf.fxId == null || inf.fxId.length <= 0) {
            return;
        }
        var fx2: Fx = this._level.fx;
        var arg0SbFx: HSpriteBatch = this.sbFx;
        var var12: DynamicLoadAtlas = DynamicLoadAtlas.FxServante;
        var infFxId: String = inf.fxId;
        var var33: Float = (this.cx + this.xr) * 24.0;
        var var37: Float = (this.cy + this.yr) * 24.0;
        var arg0Dir: Int = this.dir;
        var var7: Int = 90;
        var var15: Float = 1.0;
        var castSpeed: Float = atk.getCastSpeed();
        if (this.bossRushModifiers.modifiersEnabled) {
            var21 = 1.0 / this.survivalBossRushModifiers.ccChargeMultiplier;
        } else {
            var21 = inf.execAnimSpd;
        }
        var p: HParticle = fx2.playDynamicAtlasAnim(arg0SbFx, var12, infFxId, var33, var37, arg0Dir, false, var7, var15, castSpeed * cast(var21, Float));
    };
        var shockWaveHit: ((Float, Float) -> Void) = function(x: Float, y: Float) {
        var e: tool.Team.TeamIterator;
        var var39: Float;
        var var47: Float;
        var var24: Bool;
        var var65: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var var78: Bool;
        this._level.fx.behemothAttack(x, y);
        if (this._team == null) {
            e = null;
        } else {
            var var34: tool.Team = this._team;
            e = var34.opponentsIterator.reset(var34);
        }
        while (e.hasNext()) {
            var e1: Entity = e.next();
            var39 = (e1.cx + e1.xr) * 24.0;
            var47 = (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5;
            if ((var39 - x) * (var39 - x) + (var47 - y) * (var47 - y) <= 2304.0) {
                var e1Cd: tool.Cooldown = e1.cd;
                var var57: Int = 1835008000 | (this.__uid & 2097151);
                var var60: Float = 0.5 * e1.cd.baseFps;
                if (e1Cd.fastCheck.exists(var57)) {
                    var24 = true;
                } else {
                    var65 = Math.ffloor(var60 * 1000.0) / 1000.0;
                    get2 = e1Cd.fastCheck.get(var57);
                    if (get2 == null || !(var65 < get2.frames) || !false) {
                        if (var65 <= 0.0 && get2 != null) {
                            if (get2 != null) {
                                e1Cd.cdList.remove(get2);
                                get2.frames = 0.0;
                                e1Cd.fastCheck.remove(get2.k);
                            }
                        } else {
                            if (get2 != null) {
                                get2.frames = var65;
                            } else {
                                cdInst = new tool.Cooldown.CdInst(var57, var65);
                                e1Cd.fastCheck.set(var57, cdInst);
                                e1Cd.cdList.push(cdInst);
                            }
                        }
                    }
                    var24 = false;
                }
                var78 = !var24;
            } else {
                var78 = false;
            }
            if (var78) {
                var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(this, this.getOldSkillInfos("cc").power, null);
                a.addTag(7);
                a.addTag(9);
                a.addTag(14);
                tool.atk.AttackUtils.hit(a, e1);
            }
        }
    };
        var onExecuteCC: (({ var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; }, tool.skill.OldMobSkill, Bool, Float) -> Void) = (__lam0: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; }, __lam1: tool.skill.OldMobSkill, __lam2: Bool, __lam3: Float) -> __anon_27110(__ClosureCtx_12073.Ctx(this, shockWaveHit), __lam0, __lam1, __lam2, __lam3);
        var inf1: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("cc");
        var atk1: tool.skill.OldMobSkill = super.createOldMobSkill(inf1);
        atk1.addFrontCircle(inf1.radius, false, cast 1);
        atk1.lockControlsAfterUseS *= (this.bossRushModifiers.modifiersEnabled ? 0.1 : 1.0);
        if (this.bossRushModifiers.modifiersEnabled) {
            atk1.coolDownMaxF *= this.survivalBossRushModifiers.ccChargeMultiplier;
        }
        atk1.dynOnBeforePrepare = function(): Void { onBeforePrepareCC(inf1, atk1, false); };
        atk1.dynOnChargeStart = function(): Void { onChargeStartCC(inf1, atk1, false); };
        atk1.dynOnCharging = function(inf): Void { onChargingCC(inf1, atk1, false, inf); };
        atk1.dynOnAttackAnim = function(): Void { onAttackAnimCC(inf1, atk1, false); };
        atk1.fxStartFrame = 18;
        atk1.dynOnFxFrame = function(): Void { onFxFrameCC(inf1, atk1, false); };
        atk1.dynOnExecute = function(inf): Void { onExecuteCC(inf1, atk1, false, inf); };
        atk1.dynOnTouchEntity = function(inf): Void { onTouchEntityCC(inf1, atk1, false, inf); };
        var inf2: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("cc2");
        var atk2: tool.skill.OldMobSkill = super.createOldMobSkill(inf2);
        var atk2LockControlsAfterUseS: Float = atk2.lockControlsAfterUseS;
        if (this.bossRushModifiers.modifiersEnabled) {
            var97 = this.survivalBossRushModifiers.ccChargeMultiplier;
        } else {
            var97 = 1.0;
        }
        atk2.lockControlsAfterUseS = atk2LockControlsAfterUseS * var97;
        if (this.bossRushModifiers.modifiersEnabled) {
            atk2.coolDownMaxF *= this.survivalBossRushModifiers.ccChargeMultiplier;
        }
        var w: Float = cast(inf2.props.width, Float) * 24.0;
        var h: Float = cast(inf2.props.height, Float) * 24.0;
        var area: tool.Area = new tool.Area(w, h);
        area.setRelativePos(this, 0.0, -h * 0.5 + ((this.cy + this.yr) * 24.0 - ((this.cy + this.yr) * 24.0 - this.hei * 0.5)));
        atk2.areas.push(area);
        atk2.dynOnBeforePrepare = function(): Void { onBeforePrepareCC(inf2, atk2, true); };
        atk2.dynOnChargeStart = function(): Void { onChargeStartCC(inf2, atk2, true); };
        atk2.dynOnCharging = function(inf): Void { onChargingCC(inf2, atk2, true, inf); };
        atk2.dynOnAttackAnim = function(): Void { onAttackAnimCC(inf2, atk2, true); };
        atk2.fxStartFrame = 20;
        atk2.dynOnFxFrame = function(): Void { onFxFrameCC(inf2, atk2, true); };
        atk2.dynOnExecute = function(inf): Void { onExecuteCC(inf2, atk2, true, inf); };
        atk2.dynOnTouchEntity = function(inf): Void { onTouchEntityCC(inf2, atk2, true, inf); };
        this.ccMissedToCc2 = cast(inf2.props.count, Int);
        var inf3: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("wreckingBallThrow");
        var a: tool.skill.OldMobSkill = super.createOldMobSkill(inf3);
        a.addFrontRect(inf3.radius, cast(inf3.props.height, Float), inf3.props.triggerDistance, null, null);
        a.dynOnChargeStart = () -> {
        var var4: Int;
        var var81: en.Hero;
        var var91: Float;
        var aTarget2: Entity = this.aTarget;
        if (aTarget2 == null) {
            var4 = this.dir;
        } else {
            var var33: Float = this.cx + this.xr;
            var4 = ((aTarget2.cx + aTarget2.xr) * 24.0 < var33 * 24.0 ? -1 : 1);
        }
        var var41: Int = (var4 >= 0 ? 1 : -1);
        if (this.onDirChange != null && this.dir != var41) {
            this.onDirChange(var41);
        }
        this.dir = var41;
        a.playChargeSfx(null, null, false, 0.0, null);
        this.atkType = en.mob.BallAtkType.Front;
        var gameHero: en.Hero = this._level.game.hero;
        var var60: Float = this.cx + this.xr - (gameHero.cx + gameHero.xr);
        if ((var60 < 0.0 ? -var60 : var60) > 2.5) {
            if (this.cy - this._level.game.hero.cy > 2) {
                this.spr.get_anim().play("atkDLoad", null, null).stopOnLastFrame();
                this.atkType = en.mob.BallAtkType.Diagonal;
            } else {
                var81 = this._level.game.hero;
                var91 = this.cx + this.xr - (var81.cx + var81.xr);
                if ((var91 < 0.0 ? -var91 : var91) < 2.5) {
                    if (this.cy - this._level.game.hero.cy >= 3) {
                        this.spr.get_anim().play("atkCLoad", null, null).stopOnLastFrame();
                        this.atkType = en.mob.BallAtkType.Top;
                    } else {
                        this.spr.get_anim().play("atkBLoad", null, null).stopOnLastFrame();
                    }
                } else {
                    this.spr.get_anim().play("atkBLoad", null, null).stopOnLastFrame();
                }
            }
        } else {
            var81 = this._level.game.hero;
            var91 = this.cx + this.xr - (var81.cx + var81.xr);
            if ((var91 < 0.0 ? -var91 : var91) < 2.5) {
                if (this.cy - this._level.game.hero.cy >= 3) {
                    this.spr.get_anim().play("atkCLoad", null, null).stopOnLastFrame();
                    this.atkType = en.mob.BallAtkType.Top;
                } else {
                    this.spr.get_anim().play("atkBLoad", null, null).stopOnLastFrame();
                }
            } else {
                this.spr.get_anim().play("atkBLoad", null, null).stopOnLastFrame();
            }
        }
        this.move.stop();
        return;
    };
        a.dynOnExecute = (inf) -> {
        var a: tool.atk.AttackData;
        this.wreckingBallChain = true;
        var atkType2: en.mob.BallAtkType = this.atkType;
        if (atkType2 == en.mob.BallAtkType.Diagonal) {
            this.lockAiS(cast(inf3.props.duration2, Float));
            a = tool.atk.AttackUtils.createFromMob(this, inf3.power, null);
            this.chainHookRight.launch(a, cast 0, this.atkType);
            this.chainHookLeft.launch(a, -Math.PI / 4.0, this.atkType);
        } else {
            var atkType3: en.mob.BallAtkType = this.atkType;
            if (atkType3 == en.mob.BallAtkType.Top) {
                this.lockAiS(cast(inf3.props.duration2, Float));
                a = tool.atk.AttackUtils.createFromMob(this, inf3.power, null);
                this.chainHookLeft.launch(a, -Math.PI / 2.0, this.atkType);
            } else {
                this.lockAiS(cast(inf3.props.duration2, Float));
                a = tool.atk.AttackUtils.createFromMob(this, inf3.power, null);
                this.chainHookLeft.launch(a, cast 0, this.atkType);
            }
        }
        return;
    };
        a.dynOnAttackAnim = () -> {
        var cdInst: tool.Cooldown.CdInst;
        var var2: Int = Type.enumIndex(this.atkType);
        switch (var2) {
            case 0:
                this.spr.get_anim().play("atkB", null, null).play("atkBEnd", 99999, true);
            case 1:
                this.spr.get_anim().play("atkC", null, null).play("atkCEnd", 99999, true);
            case 2:
                this.spr.get_anim().play("atkD", null, null).play("atkDEnd", 99999, true);
        }
        var cd2: tool.Cooldown = this.cd;
        var var66: Float = Math.ffloor(1.5 * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(-1698693120);
        if (get2 == null || !(var66 < get2.frames) || !false) {
            if (var66 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var66;
                } else {
                    cdInst = new tool.Cooldown.CdInst(-1698693120, var66);
                    cd2.fastCheck.set(-1698693120, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
        a.playReleaseSfx(null, null, false, 0.0, null);
        return;
    };
        this.chainHookRight.onRetractStart = function() {
        if (this.tryToPreventDeathBool == false) {
            this.unlockAi();
            this.lockAiS(0.5);
        }
    };
        this.chainHookRight.onRetractComplete = function() {
        if (this.tryToPreventDeathBool == false) {
            this.unlockAi();
        }
    };
        this.chainHookLeft.onRetractStart = function() {
        if (this.tryToPreventDeathBool == false) {
            this.unlockAi();
            this.lockAiS(0.5);
        }
    };
        this.chainHookLeft.onRetractComplete = function() {
        var cdInst: tool.Cooldown.CdInst;
        if (this.tryToPreventDeathBool == false) {
            var var4: Int = Type.enumIndex(this.atkType);
            switch (var4) {
                case 0:
                    this.spr.get_anim().play("atkBtoIdle", null, null).stopOnLastFrame();
                case 1:
                    this.spr.get_anim().play("atkCtoIdle", null, null).stopOnLastFrame();
                case 2:
                    this.spr.get_anim().play("atkDtoIdle", null, null).stopOnLastFrame();
            }
            this.unlockAi();
            var arg0Cd: tool.Cooldown = this.cd;
            var var44: Float = Math.ffloor(1.2 * this.cd.baseFps * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = arg0Cd.fastCheck.get(-1696595968);
            if (get2 == null || !(var44 < get2.frames) || !false) {
                if (var44 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        arg0Cd.cdList.remove(get2);
                        get2.frames = 0.0;
                        arg0Cd.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var44;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(-1696595968, var44);
                        arg0Cd.fastCheck.set(-1696595968, cdInst);
                        arg0Cd.cdList.push(cdInst);
                    }
                }
            }
        }
    };
    }

    public function chooseDestination(): { var x: Int; var y: Int; } {
        var item2: h2d.col.IPoint;
        var var16: LevelMap;
        var x2: Int;
        var var55: Int;
        var var20: LevelMap;
        var x3: Int;
        var y2: Int;
        var var87: Bool;
        var var89: LevelMap;
        var x4: Int;
        var var94: Int;
        var var27: Bool;
        var var111: Bool;
        var item3: h2d.col.IPoint;
        var aTarget2: Entity;
        var var136: Float;
        var var142: Float;
        var var146: Float;
        var var149: Float;
        var var152: tool.DecisionHelper.DecisionElement;
        var item4: h2d.col.IPoint;
        var var180: LevelMap;
        var var184: Int;
        var var187: Int;
        var var206: LevelMap;
        var var210: Int;
        var var213: Int;
        var var231: Bool;
        var var234: tool.DecisionHelper.DecisionElement;
        var item5: h2d.col.IPoint;
        var aTarget3: Entity;
        var var260: Float;
        var var268: Float;
        var var272: Float;
        var var276: Float;
        var var279: tool.DecisionHelper.DecisionElement;
        var item6: h2d.col.IPoint;
        var var311: LevelMap;
        var var315: tool.DecisionHelper.DecisionElement;
        var item7: h2d.col.IPoint;
        var var349: LevelMap;
        var var353: tool.DecisionHelper.DecisionElement;
        var var384: tool.DecisionHelper.DecisionElement;
        var score2: Float;
        var item8: h2d.col.IPoint;
        var var395: LevelMap;
        var var412: LevelMap;
        var var421: Int;
        var var424: Bool;
        var var41: SpotFlags;
        var var430: Int;
        var var455: tool.DecisionHelper.DecisionElement;
        var dh: tool.DecisionHelper = new tool.DecisionHelper((cast Bresenham.getDisc(this.cx, this.cy, 20) : Array<Dynamic>));
        for (var45 in 0...(dh.elementsCount)) {
            if (!dh.all[var45].out) {
                item2 = dh.all[var45].item;
                if (this._level == null) {
                    var16 = null;
                } else {
                    var16 = this._level.map;
                }
                x2 = item2.x;
                var55 = item2.y - 1;
                if (!(x2 < 0 || x2 >= var16.wid || var55 < 0 || var55 >= var16.hei || var16.collisions[x2 + var55 * var16.wid] & 1 != 0)) {
                    if (this._level == null) {
                        var20 = null;
                    } else {
                        var20 = this._level.map;
                    }
                    x3 = item2.x;
                    y2 = item2.y;
                    var87 = !(x3 < 0 || x3 >= var20.wid || y2 < 0 || y2 >= var20.hei || var20.collisions[x3 + y2 * var20.wid] & 1 != 0);
                } else {
                    var87 = false;
                }
                if (var87) {
                    if (this._level == null) {
                        var89 = null;
                    } else {
                        var89 = this._level.map;
                    }
                    x4 = item2.x;
                    var94 = item2.y + 1;
                    var27 = x4 < 0 || x4 >= var89.wid || var94 < 0 || var94 >= var89.hei || var89.collisions[x4 + var94 * var89.wid] & 1 != 0;
                } else {
                    var27 = false;
                }
                var111 = !var27;
            } else {
                var111 = false;
            }
            if (var111) {
                dh.all[var45].out = true;
            }
        }
        for (var121 in 0...(dh.elementsCount)) {
            if (!dh.all[var121].out) {
                item3 = dh.all[var121].item;
                aTarget2 = this.aTarget;
                var136 = aTarget2.cx + aTarget2.xr;
                var142 = aTarget2.cy + aTarget2.yr - 0.020833333333333332 * aTarget2.hei;
                var146 = item3.x + 0.5;
                var149 = item3.y + 0.5;
                var152 = dh.all[var121];
                var152.score += -Math.sqrt((var136 - var146) * (var136 - var146) + (var142 - var149) * (var142 - var149));
            }
        }
        for (var165 in 0...(dh.elementsCount)) {
            if (!dh.all[var165].out) {
                item4 = dh.all[var165].item;
                if (this._level == null) {
                    var180 = null;
                } else {
                    var180 = this._level.map;
                }
                var184 = item4.x - 1;
                var187 = item4.y + 1;
                if (var184 < 0 || var184 >= var180.wid || var187 < 0 || var187 >= var180.hei || var180.collisions[var184 + var187 * var180.wid] & 1 != 0) {
                    if (this._level == null) {
                        var206 = null;
                    } else {
                        var206 = this._level.map;
                    }
                    var210 = item4.x + 1;
                    var213 = item4.y + 1;
                    var231 = !(var210 < 0 || var210 >= var206.wid || var213 < 0 || var213 >= var206.hei || var206.collisions[var210 + var213 * var206.wid] & 1 != 0);
                } else {
                    var231 = true;
                }
                var234 = dh.all[var165];
                var234.score += (var231 ? -5.0 : 0.0);
            }
        }
        for (var242 in 0...(dh.elementsCount)) {
            if (!dh.all[var242].out) {
                item5 = dh.all[var242].item;
                aTarget3 = this.aTarget;
                var260 = aTarget3.cx + aTarget3.xr;
                var268 = aTarget3.cy + aTarget3.yr - 0.020833333333333332 * aTarget3.hei;
                var272 = item5.x + 0.5;
                var276 = item5.y + 0.5;
                var279 = dh.all[var242];
                var279.score += (Math.sqrt((var260 - var272) * (var260 - var272) + (var268 - var276) * (var268 - var276)) > 4.0 ? 5.0 : 0.0);
            }
        }
        for (var296 in 0...(dh.elementsCount)) {
            if (!dh.all[var296].out) {
                item6 = dh.all[var296].item;
                if (this._level == null) {
                    var311 = null;
                } else {
                    var311 = this._level.map;
                }
                var315 = dh.all[var296];
                var315.score += (var311.platformGrid[item6.x + (item6.y + 1) * var311.wid] != super.get_pf() ? 3.0 : 0.0);
            }
        }
        for (var334 in 0...(dh.elementsCount)) {
            if (!dh.all[var334].out) {
                item7 = dh.all[var334].item;
                if (this._level == null) {
                    var349 = null;
                } else {
                    var349 = this._level.map;
                }
                var353 = dh.all[var334];
                var353.score += (var349.platformGrid[item7.x + (item7.y + 1) * var349.wid] == this.aTarget.get_pf() ? 15.0 : 0.0);
            }
        }
        for (var375 in 0...(dh.elementsCount)) {
            if (!dh.all[var375].out) {
                var384 = dh.all[var375];
                score2 = var384.score;
                item8 = dh.all[var375].item;
                if (this._level == null) {
                    var395 = null;
                } else {
                    var395 = this._level.map;
                }
                if (var395.platformGrid[item8.x + (item8.y + 1) * var395.wid] == this.aTarget.get_pf()) {
                    if (this._level == null) {
                        var412 = null;
                    } else {
                        var412 = this._level.map;
                    }
                    var421 = item8.x + (item8.y + 1) * var412.wid;
                    if (var421 >= var412.fastSpots.length) {
                        var424 = false;
                    } else {
                        var41 = var412.fastSpots[var421];
                        if (var41 != null) {
                            if (31 < 23) {
                                var430 = var41.high;
                            } else {
                                var430 = var41.low;
                            }
                            var424 = var430 & 1 << 23 != 0;
                        } else {
                            var424 = false;
                        }
                    }
                } else {
                    var424 = false;
                }
                var384.score = score2 + (var424 ? -20.0 : 0.0);
            }
        }
        for (var439 in 0...(dh.elementsCount)) {
            if (!dh.all[var439].out) {
                dh.all[var439].item;
                var455 = dh.all[var439];
                var455.score += Math.random();
            }
        }
        return cast dh.getBest();
    }

    public override function unlockAi(): Void {
        if (this.tryToPreventDeathBool == false) {
            super.unlockAi();
        }
    }

    public override function bump(_dx: Float, _dy: Float, ignoreResist: Null<Bool> = false): Void {
        var var12: LevelMap;
        var var44: LevelMap;
        var var46: Int;
        var var48: Int;
        var var19: Float;
        var var15: LevelMap;
        var var20: Float;
        var var25: Bool;
        var var72: LevelMap;
        var var74: Int;
        var var75: Int;
        if (super.hasSkillCharging()) {
            return;
        }
        if (this.affects[15].length <= 0) {
            if (this.affects[23].length > 0) {
                if (this._level != null) {
                    if (this._level == null) {
                        var12 = null;
                    } else {
                        var12 = this._level.map;
                    }
                    if (var12 != null) {
                        if (this._level == null) {
                            var44 = null;
                        } else {
                            var44 = this._level.map;
                        }
                        var46 = this.cx;
                        var48 = this.cy + 1;
                        if (var46 < 0 || var46 >= var44.wid || var48 < 0 || var48 >= var44.hei || var44.collisions[var46 + var48 * var44.wid] & 1 != 0) {
                            var19 = this.yr;
                            if (this._level == null) {
                                var15 = null;
                            } else {
                                var15 = this._level.map;
                            }
                            var20 = var15.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                            if (var19 >= var20 && this.dy == 0.0) {
                                var25 = true;
                            } else {
                                if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                                    if (this._level == null) {
                                        var72 = null;
                                    } else {
                                        var72 = this._level.map;
                                    }
                                    var74 = this.cx;
                                    var75 = this.cy;
                                    var25 = var74 >= 0 && var74 < var72.wid && var75 >= 0 && var75 < var72.hei && var72.collisions[var74 + var75 * var72.wid] & 512 != 0;
                                } else {
                                    var25 = false;
                                }
                            }
                        } else {
                            if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                                if (this._level == null) {
                                    var72 = null;
                                } else {
                                    var72 = this._level.map;
                                }
                                var74 = this.cx;
                                var75 = this.cy;
                                var25 = var74 >= 0 && var74 < var72.wid && var75 >= 0 && var75 < var72.hei && var72.collisions[var74 + var75 * var72.wid] & 512 != 0;
                            } else {
                                var25 = false;
                            }
                        }
                    } else {
                        var25 = false;
                    }
                } else {
                    var25 = false;
                }
            } else {
                var25 = false;
            }
        } else {
            if (this._level != null) {
                if (this._level == null) {
                    var12 = null;
                } else {
                    var12 = this._level.map;
                }
                if (var12 != null) {
                    if (this._level == null) {
                        var44 = null;
                    } else {
                        var44 = this._level.map;
                    }
                    var46 = this.cx;
                    var48 = this.cy + 1;
                    if (var46 < 0 || var46 >= var44.wid || var48 < 0 || var48 >= var44.hei || var44.collisions[var46 + var48 * var44.wid] & 1 != 0) {
                        var19 = this.yr;
                        if (this._level == null) {
                            var15 = null;
                        } else {
                            var15 = this._level.map;
                        }
                        var20 = var15.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                        if (var19 >= var20 && this.dy == 0.0) {
                            var25 = true;
                        } else {
                            if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                                if (this._level == null) {
                                    var72 = null;
                                } else {
                                    var72 = this._level.map;
                                }
                                var74 = this.cx;
                                var75 = this.cy;
                                var25 = var74 >= 0 && var74 < var72.wid && var75 >= 0 && var75 < var72.hei && var72.collisions[var74 + var75 * var72.wid] & 512 != 0;
                            } else {
                                var25 = false;
                            }
                        }
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            if (this._level == null) {
                                var72 = null;
                            } else {
                                var72 = this._level.map;
                            }
                            var74 = this.cx;
                            var75 = this.cy;
                            var25 = var74 >= 0 && var74 < var72.wid && var75 >= 0 && var75 < var72.hei && var72.collisions[var74 + var75 * var72.wid] & 512 != 0;
                        } else {
                            var25 = false;
                        }
                    }
                } else {
                    var25 = false;
                }
            } else {
                var25 = false;
            }
        }
        if (var25 && ignoreResist == false) {
            super.bump(_dx, 0.0, ignoreResist);
        } else {
            super.bump(_dx, _dy, ignoreResist);
        }
    }

    public function scream(): Void {
        var audioTmp1 = this._level.lAudio;
        var loaderTmp1 = hxd.Res.get_loader();
        audioTmp1.playEvent((cast loaderTmp1.loadCache("sfx/enm/enm_amazon_s_yell.wav", hxd.res.Sound) : hxd.res.Sound), cast 1, null, null);
    }

    public function teleportIf(): Bool {
        var var3: Float;
        var var14: Float;
        var var20: Float;
        var var33: Float;
        if (this.nemesisTarget != null && super.get_pf() != null) {
            var aTarget2: Entity = this.aTarget;
            if (aTarget2 == null) {
                var3 = 99999.0;
            } else {
                if (aTarget2 == null) {
                    var14 = 99999.0;
                } else {
                    var20 = this.cx + this.xr - (aTarget2.cx + aTarget2.xr);
                    var33 = this.cy + this.yr - 0.020833333333333332 * this.hei - (aTarget2.cy + aTarget2.yr - 0.020833333333333332 * aTarget2.hei);
                    var14 = var20 * var20 + var33 * var33;
                }
                var3 = Math.sqrt(var14);
            }
            if (var3 > 14.0) {
                return true;
            }
        }
        return false;
    }

    public function pullBack(_atkType: en.mob.BallAtkType): Void {
        var var11: Float;
        var var12: Bool;
        var gameHero: en.Hero;
        var var52: Float;
        var var65: Float;
        var var19: hl.Bytes;
        var var77: Int;
        var forcePullProba: Array<Float>;
        var cd2: tool.Cooldown;
        var var133: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var cd3: tool.Cooldown;
        var var177: Float;
        var get3: tool.Cooldown.CdInst;
        var cdInst2: tool.Cooldown.CdInst;
        this.atkType = _atkType;
        var shouldBePulledBack: Bool = false;
        switch (_atkType) {
            case Front:
                if (super.inBossRoom()) {
                    var11 = this._level.game.hero.cx - this.cx;
                    var12 = (var11 > 0.0 ? 1 : (var11 < 0.0 ? -1 : 0)) == this.dir;
                } else {
                    var12 = false;
                }
                if (var12) {
                    gameHero = this._level.game.hero;
                    var52 = gameHero.cx + gameHero.xr - (this.cx + this.xr);
                    var65 = gameHero.cy + gameHero.yr - 0.020833333333333332 * gameHero.hei - (this.cy + this.yr - 0.020833333333333332 * this.hei);
                    if (Math.sqrt(var52 * var52 + var65 * var65) > 7.0) {
                        shouldBePulledBack = true;
                    } else {
                        var19 = new hl.Bytes(24);
                        var19.setF64(0 << 3, 0.25);
                        var77 = 0 + 1;
                        var19.setF64(var77 << 3, 0.75);
                        var19.setF64(var77 + 1 << 3, 1.0);
                        forcePullProba = cast hl.types.ArrayBase.allocF64(var19, 3);
                        if (this.ballAttackNoPullCount > 2) {
                            this.ballAttackNoPullCount = 2;
                        }
                        shouldBePulledBack = Math.random() <= forcePullProba[this.ballAttackNoPullCount];
                        if (!shouldBePulledBack) {
                            this.ballAttackNoPullCount++;
                        }
                    }
                }
            case Top:
                shouldBePulledBack = this._level.game.hero.cy < this.cy && super.inBossRoom();
            case Diagonal:
                shouldBePulledBack = false;
        }
        if (shouldBePulledBack && !this.cd.fastCheck.exists(-1692401664)) {
            this.frict = 1.0;
            this.hasGravity = false;
            this.baseWeight = 0.0;
            var var113: Int = Type.enumIndex(this.atkType);
            switch (var113) {
                case 0:
                    this.spr.get_anim().play("atkBPull", null, null).stopOnLastFrame();
                    this.bump(this.dir * cast(super.getOldSkillInfos("wreckingBallThrow").props.speed, Float) * 5.0, 0.0, null);
                    cd2 = this.cd;
                    var133 = Math.ffloor(0.4 * this.cd.baseFps * 1000.0) / 1000.0;
                    get2 = cd2.fastCheck.get(-1692401664);
                    if (get2 == null || !(var133 < get2.frames) || !false) {
                        if (var133 <= 0.0 && get2 != null) {
                            if (get2 != null) {
                                cd2.cdList.remove(get2);
                                get2.frames = 0.0;
                                cd2.fastCheck.remove(get2.k);
                            }
                        } else {
                            if (get2 != null) {
                                get2.frames = var133;
                            } else {
                                cdInst = new tool.Cooldown.CdInst(-1692401664, var133);
                                cd2.fastCheck.set(-1692401664, cdInst);
                                cd2.cdList.push(cdInst);
                            }
                        }
                    }
                case 1:
                    this.spr.get_anim().play("atkCPull", null, null).stopOnLastFrame();
                    this.bump(0.0, cast(super.getOldSkillInfos("wreckingBallThrow").props.speed, Float) * 2.5 * -1.0, null);
                    cd3 = this.cd;
                    var177 = Math.ffloor(0.4 * this.cd.baseFps * 1000.0) / 1000.0;
                    get3 = cd3.fastCheck.get(-1692401664);
                    if (get3 == null || !(var177 < get3.frames) || !false) {
                        if (var177 <= 0.0 && get3 != null) {
                            if (get3 != null) {
                                cd3.cdList.remove(get3);
                                get3.frames = 0.0;
                                cd3.fastCheck.remove(get3.k);
                            }
                        } else {
                            if (get3 != null) {
                                get3.frames = var177;
                            } else {
                                cdInst2 = new tool.Cooldown.CdInst(-1692401664, var177);
                                cd3.fastCheck.set(-1692401664, cdInst2);
                                cd3.cdList.push(cdInst2);
                            }
                        }
                    }
                case 2:
                    this.spr.get_anim().play("atkDPull", null, null).stopOnLastFrame();
            }
            this.ballAttackNoPullCount = 0;
            this.collisionMode = CollisionMode.Normal;
        }
    }

    public override function behaviourAi(): Void {
        var var18: LevelMap;
        var var103: LevelMap;
        var cx3: Int;
        var var107: Int;
        var yr2: Float;
        var var21: LevelMap;
        var groundYr: Float;
        var var28: Bool;
        var var132: LevelMap;
        var var134: Int;
        var var135: Int;
        var var157: String;
        var aTargetCx: Float;
        var var27: Float;
        var cx2: Float;
        var var40: Float;
        var var41: Bool;
        var var253: String;
        var aTarget4: Entity;
        var var290: Float;
        var var312: Float;
        var move2: tool.AutoMove;
        var pf: Platform;
        var aTarget2: Entity;
        var var321: Int;
        var var330: Int;
        var pf2: Platform;
        var aTarget5: Entity;
        var var348: Float;
        var move3: tool.AutoMove;
        var aTargetCx2: Int;
        var var357: LevelMap;
        var groundY: Int;
        var anim3: AnimManager;
        var var379: String;
        var var392: Room;
        var var394: LevelMap;
        var aTarget6: Entity;
        var var401: Float;
        var var424: Float;
        var aTarget7: Entity;
        var var437: Bool;
        var aTarget8: Entity;
        var var439: Float;
        var var462: Float;
        var var473: Bool;
        var aTarget9: Entity;
        var var480: Float;
        var var488: Bool;
        var oldSkill: OldSkill;
        var aTarget10: Entity;
        var var512: Float;
        var var535: Float;
        var var63: Bool;
        var oldSkill2: OldSkill;
        var var573: LevelMap;
        var var576: LevelMap;
        var cx4: Int;
        var var581: Int;
        var yr3: Float;
        var var601: LevelMap;
        var var64: Bool;
        var var613: LevelMap;
        var var615: Int;
        var var616: Int;
        var aTarget11: Entity;
        var var653: LevelMap;
        var var656: LevelMap;
        var cx5: Int;
        var var661: Int;
        var yr4: Float;
        var var681: LevelMap;
        var var66: Bool;
        var var695: LevelMap;
        var var697: Int;
        var var698: Int;
        var aTarget12: Entity;
        var var717: Float;
        var var719: Float;
        var var727: Float;
        var var740: Float;
        var var71: Bool;
        var aTarget13: Entity;
        var var776: Float;
        var var778: Float;
        var var788: Float;
        var var803: Float;
        var avoidedByBump: Bool;
        var forwardMaxBumpSpeed: Float;
        var bdx2: Float;
        var aTarget14: Entity;
        var var826: Float;
        var targetDir: Int;
        var bdx3: Float;
        var var72: Bool;
        var aTarget3: Entity;
        var var834: Float;
        var var836: Float;
        var var843: Float;
        var var856: Float;
        var var866: Int;
        var cd5: tool.Cooldown;
        var var878: Float;
        var get5: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var pickedAttack: String;
        var oldSkill3: OldSkill;
        if (this.cd.fastCheck.exists(618659840)) {
            return;
        }
        if (this.manager.currentHeroRoom != null && this.manager.currentHeroRoom.rType == "Boss" && !super.insideRoom() && !this.cd.fastCheck.exists(1056964608) && !this.cd.fastCheck.exists(-1744830464) && !this.cd.fastCheck.exists(1061158912) && this.manager.activeAmazon.length == 1) {
            super.tpInsideBossRoom(0.1);
            return;
        }
        if (Math.abs(this.dx) >= 0.01) {
            if (this._level != null) {
                if (this._level == null) {
                    var18 = null;
                } else {
                    var18 = this._level.map;
                }
                if (var18 != null) {
                    if (this._level == null) {
                        var103 = null;
                    } else {
                        var103 = this._level.map;
                    }
                    cx3 = this.cx;
                    var107 = this.cy + 1;
                    if (cx3 < 0 || cx3 >= var103.wid || var107 < 0 || var107 >= var103.hei || var103.collisions[cx3 + var107 * var103.wid] & 1 != 0) {
                        yr2 = this.yr;
                        if (this._level == null) {
                            var21 = null;
                        } else {
                            var21 = this._level.map;
                        }
                        groundYr = var21.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                        if (yr2 >= groundYr && this.dy == 0.0) {
                            var28 = true;
                        } else {
                            if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                                if (this._level == null) {
                                    var132 = null;
                                } else {
                                    var132 = this._level.map;
                                }
                                var134 = this.cx;
                                var135 = this.cy;
                                var28 = var134 >= 0 && var134 < var132.wid && var135 >= 0 && var135 < var132.hei && var132.collisions[var134 + var135 * var132.wid] & 512 != 0;
                            } else {
                                var28 = false;
                            }
                        }
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            if (this._level == null) {
                                var132 = null;
                            } else {
                                var132 = this._level.map;
                            }
                            var134 = this.cx;
                            var135 = this.cy;
                            var28 = var134 >= 0 && var134 < var132.wid && var135 >= 0 && var135 < var132.hei && var132.collisions[var134 + var135 * var132.wid] & 512 != 0;
                        } else {
                            var28 = false;
                        }
                    }
                } else {
                    var28 = false;
                }
            } else {
                var28 = false;
            }
        } else {
            var28 = false;
        }
        if (var28) {
            var anim: AnimManager = this.spr.get_anim();
            if (!anim.destroyed && anim.stack.length > 0) {
                var157 = anim.stack[0].group;
            } else {
                var157 = null;
            }
            if (var157 != "walk") {
                this.spr.get_anim().play("walk", null, null).loop(null);
            }
        }
        if (this.aTarget != null && !super.inBossRoom()) {
            if (this.cy < this.aTarget.cy) {
                aTargetCx = this.aTarget.cx;
                var27 = this.aTarget.cy;
                cx2 = this.cx;
                var40 = this.cy;
                var41 = Math.sqrt((aTargetCx - cx2) * (aTargetCx - cx2) + (var27 - var40) * (var27 - var40)) < 8.0;
            } else {
                var41 = true;
            }
        } else {
            var41 = false;
        }
        if (var41 && !this.cd.fastCheck.exists(-1732247552) && (this.cd.fastCheck.exists(-1744830464) || this.cd.fastCheck.exists(-1746927616) || this.cd.fastCheck.exists(1048576000)) && !this.cd.fastCheck.exists(1061158912)) {
            var cd2: tool.Cooldown = this.cd;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(-1744830464);
            if (get2 != null) {
                cd2.cdList.remove(get2);
                get2.frames = 0.0;
                cd2.fastCheck.remove(get2.k);
            }
            var cd3: tool.Cooldown = this.cd;
            var get3: tool.Cooldown.CdInst = cd3.fastCheck.get(-1746927616);
            if (get3 != null) {
                cd3.cdList.remove(get3);
                get3.frames = 0.0;
                cd3.fastCheck.remove(get3.k);
            }
            var cd4: tool.Cooldown = this.cd;
            var get4: tool.Cooldown.CdInst = cd4.fastCheck.get(1048576000);
            if (get4 != null) {
                cd4.cdList.remove(get4);
                get4.frames = 0.0;
                cd4.fastCheck.remove(get4.k);
            }
        }
        if (this.cd.fastCheck.exists(-1746927616) && !this.cd.fastCheck.exists(-1734344704)) {
            var anim2: AnimManager = this.spr.get_anim();
            if (!anim2.destroyed && anim2.stack.length > 0) {
                var253 = anim2.stack[0].group;
            } else {
                var253 = null;
            }
            if (var253 != "land") {
                this.spr.get_anim().play("land", null, null).stopOnLastFrame();
            }
        }
        if (this.didIntroduce != false && !this._level.game.hasCinematic() && !this.cd.fastCheck.exists(-1746927616) && !this.cd.fastCheck.exists(-1744830464) && !this.cd.fastCheck.exists(1048576000)) {
            if (this.cd.fastCheck.exists(73400320)) {
                return;
            }
            if (this.cd.fastCheck.exists(1042284544)) {
                return;
            }
            if (this.aTarget != null && this.aTarget.get_pf() != null && this.aTarget.get_pf() == super.get_pf()) {
                aTarget4 = this.aTarget;
                if (aTarget4 == null) {
                    var290 = 99999.0;
                } else {
                    if (aTarget4 == null) {
                        var27 = 99999.0;
                    } else {
                        var40 = this.cx + this.xr - (aTarget4.cx + aTarget4.xr);
                        var312 = this.cy + this.yr - 0.020833333333333332 * this.hei - (aTarget4.cy + aTarget4.yr - 0.020833333333333332 * aTarget4.hei);
                        var27 = var40 * var40 + var312 * var312;
                    }
                    var290 = Math.sqrt(var27);
                }
                if (var290 > 6.0 && !super.hasSkillCharging()) {
                    this.walking = true;
                    move2 = this.move;
                    pf = super.get_pf();
                    aTarget2 = this.aTarget;
                    if (aTarget2 == null) {
                        var321 = this.dir;
                    } else {
                        var27 = (this.cx + this.xr) * 24.0;
                        var321 = ((aTarget2.cx + aTarget2.xr) * 24.0 < var27 ? -1 : 1);
                    }
                    if (var321 == -1) {
                        var330 = pf.left;
                    } else {
                        var330 = pf.left + pf.wid - 1;
                    }
                    pf2 = super.get_pf();
                    move2.goto(var330, pf2.walkY);
                }
            }
            if (this.aTarget != null && this.aTarget.get_pf() == null && super.inBossRoom()) {
                aTarget5 = this.aTarget;
                var348 = aTarget5.cx + aTarget5.xr - (this.cx + this.xr);
                var27 = (var348 < 0.0 ? -var348 : var348);
                if (var27 > 0.5 && !super.hasSkillCharging()) {
                    this.walking = true;
                    move3 = this.move;
                    aTargetCx2 = this.aTarget.cx;
                    if (this._level == null) {
                        var357 = null;
                    } else {
                        var357 = this._level.map;
                    }
                    groundY = var357.getGroundY(this.aTarget.cx, this.aTarget.cy);
                    move3.goto(aTargetCx2, groundY);
                } else {
                    if (!super.hasSkillCharging()) {
                        this.walking = false;
                        anim3 = this.spr.get_anim();
                        if (!anim3.destroyed && anim3.stack.length > 0) {
                            var379 = anim3.stack[0].group;
                        } else {
                            var379 = null;
                        }
                        if (var379 != "idle") {
                            this.spr.get_anim().play("idle", null, null).loop(null);
                        }
                    }
                }
            }
            var gameHero: en.Hero = this._level.game.hero;
            if (gameHero._level == null) {
                var392 = null;
            } else {
                if (gameHero._level == null) {
                    var394 = null;
                } else {
                    var394 = gameHero._level.map;
                }
                var392 = var394.getRoomAt(gameHero.cx, gameHero.cy);
            }
            if (var392 != null && this.aTarget != null && this.touchHeroWreckingBall()) {
                aTarget6 = this.aTarget;
                if (aTarget6 == null) {
                    var401 = 99999.0;
                } else {
                    if (aTarget6 == null) {
                        var27 = 99999.0;
                    } else {
                        var40 = this.cx + this.xr - (aTarget6.cx + aTarget6.xr);
                        var424 = this.cy + this.yr - 0.020833333333333332 * this.hei - (aTarget6.cy + aTarget6.yr - 0.020833333333333332 * aTarget6.hei);
                        var27 = var40 * var40 + var424 * var424;
                    }
                    var401 = Math.sqrt(var27);
                }
                if (!(var401 >= 5.0)) {
                    aTarget7 = this.aTarget;
                    var27 = aTarget7.cy + aTarget7.yr - (this.cy + this.yr);
                    var437 = (var27 < 0.0 ? -var27 : var27) >= 3.0;
                } else {
                    var437 = true;
                }
            } else {
                var437 = false;
            }
            if (var437) {
                aTarget8 = this.aTarget;
                if (aTarget8 == null) {
                    var439 = 99999.0;
                } else {
                    if (aTarget8 == null) {
                        var27 = 99999.0;
                    } else {
                        var40 = this.cx + this.xr - (aTarget8.cx + aTarget8.xr);
                        var462 = this.cy + this.yr - 0.020833333333333332 * this.hei - (aTarget8.cy + aTarget8.yr - 0.020833333333333332 * aTarget8.hei);
                        var27 = var40 * var40 + var462 * var462;
                    }
                    var439 = Math.sqrt(var27);
                }
                var473 = var439 <= (!this.manager.noChase && this.manager.activeAmazon.length != 1 ? 12.0 : 8.0);
            } else {
                var473 = false;
            }
            if (var473) {
                aTarget9 = this.aTarget;
                var480 = aTarget9.cx + aTarget9.xr - (this.cx + this.xr);
                var27 = (var480 < 0.0 ? -var480 : var480);
                var488 = var27 < (!this.manager.noChase && this.manager.activeAmazon.length != 1 ? 12.0 : 8.0);
            } else {
                var488 = false;
            }
            if (var488 && !super.hasSkillCharging() && !super.aiLocked() && !this.cd.fastCheck.exists(-1696595968)) {
                oldSkill = super.getOldSkill("wreckingBallThrow");
                if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
                    throw "Not a OldMobSkill: " + "wreckingBallThrow";
                }
                Std.downcast(oldSkill, tool.skill.OldMobSkill).prepareOnOwnerTarget(null, null);
                this.walking = false;
                return;
            }
            if (!this.tpAwayFromHeroBool && this.aTarget != null && super.get_pf() != null && this.aTarget.get_pf() != null) {
                aTarget10 = this.aTarget;
                if (aTarget10 == null) {
                    var512 = 99999.0;
                } else {
                    if (aTarget10 == null) {
                        var27 = 99999.0;
                    } else {
                        var40 = this.cx + this.xr - (aTarget10.cx + aTarget10.xr);
                        var535 = this.cy + this.yr - 0.020833333333333332 * this.hei - (aTarget10.cy + aTarget10.yr - 0.020833333333333332 * aTarget10.hei);
                        var27 = var40 * var40 + var535 * var535;
                    }
                    var512 = Math.sqrt(var27);
                }
                var63 = var512 > 14.0;
            } else {
                var63 = false;
            }
            if (var63 && super.get_pf() != this.aTarget.get_pf() && this.aTarget.get_pf().wid > 3 && !super.hasSkillCharging() && !this.manager.noChase && !super.inBossRoom() && !this.cd.fastCheck.exists(1042284544)) {
                oldSkill2 = super.getOldSkill("teleport");
                if (!Std.is(oldSkill2, tool.skill.OldMobSkill)) {
                    throw "Not a OldMobSkill: " + "teleport";
                }
                Std.downcast(oldSkill2, tool.skill.OldMobSkill).prepareOnOwnerTarget(null, null);
                this.walking = false;
                return;
            }
            if (!this.tpAwayFromHeroBool) {
                if (this._level != null) {
                    if (this._level == null) {
                        var573 = null;
                    } else {
                        var573 = this._level.map;
                    }
                    if (var573 != null) {
                        if (this._level == null) {
                            var576 = null;
                        } else {
                            var576 = this._level.map;
                        }
                        cx4 = this.cx;
                        var581 = this.cy + 1;
                        if (cx4 < 0 || cx4 >= var576.wid || var581 < 0 || var581 >= var576.hei || var576.collisions[cx4 + var581 * var576.wid] & 1 != 0) {
                            yr3 = this.yr;
                            if (this._level == null) {
                                var601 = null;
                            } else {
                                var601 = this._level.map;
                            }
                            var27 = var601.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                            if (yr3 >= var27 && this.dy == 0.0) {
                                var64 = true;
                            } else {
                                if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                                    if (this._level == null) {
                                        var613 = null;
                                    } else {
                                        var613 = this._level.map;
                                    }
                                    var615 = this.cx;
                                    var616 = this.cy;
                                    var64 = var615 >= 0 && var615 < var613.wid && var616 >= 0 && var616 < var613.hei && var613.collisions[var615 + var616 * var613.wid] & 512 != 0;
                                } else {
                                    var64 = false;
                                }
                            }
                        } else {
                            if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                                if (this._level == null) {
                                    var613 = null;
                                } else {
                                    var613 = this._level.map;
                                }
                                var615 = this.cx;
                                var616 = this.cy;
                                var64 = var615 >= 0 && var615 < var613.wid && var616 >= 0 && var616 < var613.hei && var613.collisions[var615 + var616 * var613.wid] & 512 != 0;
                            } else {
                                var64 = false;
                            }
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
            if (var64 && this.aTarget != null && this.aTarget.get_pf() != null && this.aTarget.get_pf() != super.get_pf() && this.aTarget.canBeDetected() && !this.manager.noChase && !super.moveBlocked() && !super.aiLocked() && !this.cd.fastCheck.exists(492830720) && this.teleJump.isReady()) {
                aTarget11 = this.aTarget;
                if (aTarget11._level != null) {
                    if (aTarget11._level == null) {
                        var653 = null;
                    } else {
                        var653 = aTarget11._level.map;
                    }
                    if (var653 != null) {
                        if (aTarget11._level == null) {
                            var656 = null;
                        } else {
                            var656 = aTarget11._level.map;
                        }
                        cx5 = aTarget11.cx;
                        var661 = aTarget11.cy + 1;
                        if (cx5 < 0 || cx5 >= var656.wid || var661 < 0 || var661 >= var656.hei || var656.collisions[cx5 + var661 * var656.wid] & 1 != 0) {
                            yr4 = aTarget11.yr;
                            if (aTarget11._level == null) {
                                var681 = null;
                            } else {
                                var681 = aTarget11._level.map;
                            }
                            var40 = var681.getGroundYr(aTarget11.cx, aTarget11.cy, aTarget11.xr, aTarget11.yr);
                            if (yr4 >= var40 && aTarget11.dy == 0.0) {
                                var66 = true;
                            } else {
                                if (!aTarget11.ignoreSlopes && Math.abs(aTarget11.dy) < 0.1) {
                                    if (aTarget11._level == null) {
                                        var695 = null;
                                    } else {
                                        var695 = aTarget11._level.map;
                                    }
                                    var697 = aTarget11.cx;
                                    var698 = aTarget11.cy;
                                    var66 = var697 >= 0 && var697 < var695.wid && var698 >= 0 && var698 < var695.hei && var695.collisions[var697 + var698 * var695.wid] & 512 != 0;
                                } else {
                                    var66 = false;
                                }
                            }
                        } else {
                            if (!aTarget11.ignoreSlopes && Math.abs(aTarget11.dy) < 0.1) {
                                if (aTarget11._level == null) {
                                    var695 = null;
                                } else {
                                    var695 = aTarget11._level.map;
                                }
                                var697 = aTarget11.cx;
                                var698 = aTarget11.cy;
                                var66 = var697 >= 0 && var697 < var695.wid && var698 >= 0 && var698 < var695.hei && var695.collisions[var697 + var698 * var695.wid] & 512 != 0;
                            } else {
                                var66 = false;
                            }
                        }
                    } else {
                        var66 = false;
                    }
                } else {
                    var66 = false;
                }
            } else {
                var66 = false;
            }
            if (var66) {
                aTarget12 = this.aTarget;
                if (aTarget12 == null) {
                    var717 = 99999.0;
                } else {
                    if (aTarget12 == null) {
                        var719 = 99999.0;
                    } else {
                        var727 = this.cx + this.xr - (aTarget12.cx + aTarget12.xr);
                        var740 = this.cy + this.yr - 0.020833333333333332 * this.hei - (aTarget12.cy + aTarget12.yr - 0.020833333333333332 * aTarget12.hei);
                        var719 = var727 * var727 + var740 * var740;
                    }
                    var717 = Math.sqrt(var719);
                }
                var71 = var717 > 5.0 || Math.abs(this.aTarget.cy - this.cy) > 1.0 && Math.abs(this.aTarget.cy - this.cy) < 10.0;
            } else {
                var71 = false;
            }
            if (var71 && !super.hasSkillCharging()) {
                this.teleJump.prepare(null);
                this.walking = false;
                return;
            }
            if (this.nemesisTarget != null && super.get_pf() != null && !super.aiLocked()) {
                super.setAttackTarget(this.nemesisTarget);
                if (this.aTarget.get_pf() != null && this.aTarget.get_pf() == super.get_pf()) {
                    aTarget13 = this.aTarget;
                    if (aTarget13 == null) {
                        var776 = 99999.0;
                    } else {
                        if (aTarget13 == null) {
                            var778 = 99999.0;
                        } else {
                            var788 = this.cx + this.xr - (aTarget13.cx + aTarget13.xr);
                            var803 = this.cy + this.yr - 0.020833333333333332 * this.hei - (aTarget13.cy + aTarget13.yr - 0.020833333333333332 * aTarget13.hei);
                            var778 = var788 * var788 + var803 * var803;
                        }
                        var776 = Math.sqrt(var778);
                    }
                    if (var776 < 5.0 && !super.hasSkillCharging()) {
                        avoidedByBump = false;
                        forwardMaxBumpSpeed = 0.2;
                        bdx2 = this.bdx;
                        if (forwardMaxBumpSpeed < (bdx2 < 0.0 ? -bdx2 : bdx2)) {
                            aTarget14 = this.aTarget;
                            var826 = (aTarget14.cx + aTarget14.xr) * 24.0 - (this.cx + this.xr) * 24.0;
                            targetDir = (var826 > 0.0 ? 1 : (var826 < 0.0 ? -1 : 0));
                            bdx3 = this.bdx;
                            if (targetDir == (bdx3 > 0.0 ? 1 : (bdx3 < 0.0 ? -1 : 0))) {
                                var72 = true;
                                avoidedByBump = true;
                            } else {
                                aTarget3 = this.aTarget;
                                if (aTarget3 == null) {
                                    var834 = 99999.0;
                                } else {
                                    if (aTarget3 == null) {
                                        var836 = 99999.0;
                                    } else {
                                        var843 = this.cx + this.xr - (aTarget3.cx + aTarget3.xr);
                                        var856 = this.cy + this.yr - 0.020833333333333332 * this.hei - (aTarget3.cy + aTarget3.yr - 0.020833333333333332 * aTarget3.hei);
                                        var836 = var843 * var843 + var856 * var856;
                                    }
                                    var834 = Math.sqrt(var836);
                                }
                                var72 = var834 < 1.0;
                                avoidedByBump = var72;
                            }
                            if (!var72) {
                                this.bdx *= 0.2;
                                var866 = (targetDir >= 0 ? 1 : -1);
                                if (this.onDirChange != null && this.dir != var866) {
                                    this.onDirChange(var866);
                                }
                                this.dir = var866;
                                cd5 = this.cd;
                                var878 = Math.ffloor(cast(super.getOldSkillInfos("wreckingBallThrow").props.triggerDelay, Float) * this.cd.baseFps * 1000.0) / 1000.0;
                                get5 = cd5.fastCheck.get(618659840);
                                if (get5 == null || !(var878 < get5.frames) || !false) {
                                    if (var878 <= 0.0 && get5 != null) {
                                        if (get5 != null) {
                                            cd5.cdList.remove(get5);
                                            get5.frames = 0.0;
                                            cd5.fastCheck.remove(get5.k);
                                        }
                                    } else {
                                        if (get5 != null) {
                                            get5.frames = var878;
                                        } else {
                                            cdInst = new tool.Cooldown.CdInst(618659840, var878);
                                            cd5.fastCheck.set(618659840, cdInst);
                                            cd5.cdList.push(cdInst);
                                        }
                                    }
                                }
                                return;
                            }
                        }
                        if (!avoidedByBump) {
                            pickedAttack = "cc";
                            if (this.ccNextIsCc2) {
                                pickedAttack = "cc2";
                                this.ccNextIsCc2 = false;
                                this.ccMissedCounter = 0;
                            }
                            oldSkill3 = super.getOldSkill(pickedAttack);
                            if (!Std.is(oldSkill3, tool.skill.OldMobSkill)) {
                                throw "Not a OldMobSkill: " + pickedAttack;
                            }
                            Std.downcast(oldSkill3, tool.skill.OldMobSkill).prepareOnOwnerTarget(null, null);
                            return;
                        }
                    }
                }
                return;
            }
            return;
        } else {
            return;
        }
    }

    public function touchHeroWreckingBall(): Bool {
        var var46: Float;
        var gameHero: en.Hero = this._level.game.hero;
        var var32: Float = this.cx + this.xr - (gameHero.cx + gameHero.xr);
        if ((var32 < 0.0 ? -var32 : var32) > 2.5 && this.cy - this._level.game.hero.cy > 2) {
            var handLeftX: Float = this.get_handLeftX();
            var handLeftY: Float = this.get_handLeftY();
            if (this.dir >= 0) {
                var46 = -Math.PI / 4.0;
            } else {
                var46 = Math.PI / 4.0;
            }
            var gameHero3: en.Hero = this._level.game.hero;
            var var57: Float = (gameHero3.cx + gameHero3.xr) * 24.0;
            var gameHero2: en.Hero = this._level.game.hero;
            var var67: Float = (gameHero2.cy + gameHero2.yr) * 24.0 - gameHero2.hei * 0.5;
            var var18: Float = handLeftX + Math.cos(var46);
            var var68: Float = handLeftY + Math.sin(var46);
            var var73: Float = (var57 - handLeftX) * (var18 - handLeftX) + (var67 - handLeftY) * (var68 - handLeftY);
            var var75: Float = handLeftX + ((var57 - handLeftX) * (var18 - handLeftX) + (var67 - handLeftY) * (var68 - handLeftY)) * (var18 - handLeftX);
            return Math.sqrt((var57 - var75) * (var57 - var75) + (var67 - (handLeftY + var73 * (var68 - handLeftY))) * (var67 - (handLeftY + var73 * (var68 - handLeftY)))) <= this._level.game.hero.radius + 28.0;
        }
        var gameHero4: en.Hero = this._level.game.hero;
        var var101: Float = this.cx + this.xr - (gameHero4.cx + gameHero4.xr);
        if ((var101 < 0.0 ? -var101 : var101) < 2.5 && this.cy - this._level.game.hero.cy >= 3) {
            return true;
        }
        if (Math.abs(this.cy - this.aTarget.cy) < 1.0) {
            return true;
        }
        return false;
    }

    public override function onFatalFallStart(delay: Float = 1.0): Void {
    }

    public override function onLeaveMap(): Void {
    }

    public override function destroy(): Void {
        super.destroy();
        this.chainHookLeft.destroyed = true;
        this.chainHookRight.destroyed = true;
        if (this.chainLeft != null) {
            this.chainLeft.dispose();
        }
        if (this.chainRight != null) {
            this.chainRight.dispose();
        }
        this.chainLeft = null;
        this.chainRight = null;
    }

    public function killWreckingBallAtq(): Void {
        this.wreckingBallChain = false;
    }

    public override function fixedUpdate(): Void {
        var var8: LevelMap;
        var var67: LevelMap;
        var cx2: Int;
        var var69: Int;
        var yr2: Float;
        var var13: LevelMap;
        var groundYr: Float;
        var var23: Bool;
        var var93: LevelMap;
        var var95: Int;
        var var96: Int;
        var anim: AnimManager;
        var var31: String;
        var var124: Bool;
        var anim2: AnimManager;
        var var144: String;
        var var146: Bool;
        var anim3: AnimManager;
        var var165: String;
        var var177: LevelMap;
        var cx3: Int;
        var var182: Int;
        var var201: LevelMap;
        var cx4: Int;
        var var206: Int;
        var var223: Bool;
        var var225: LevelMap;
        var cx5: Int;
        var var230: Int;
        var var247: Bool;
        var anim4: AnimManager;
        var var262: String;
        super.fixedUpdate();
        if (this.chainHookRight.isBack) {
            this.wreckingBallChain = false;
            this.chainRight.chainSpriteBatch.set_visible(true);
            this.chainLeft.chainSpriteBatch.set_visible(true);
            this.chainRight.getEndX = () -> this.get_ballRightX();
            this.chainRight.getEndY = () -> this.get_ballRightY();
            this.chainLeft.getEndX = () -> this.get_ballLeftX();
            this.chainLeft.getEndY = () -> this.get_ballLeftY();
        } else {
            this.chainRight.chainSpriteBatch.set_visible(false);
            this.chainLeft.chainSpriteBatch.set_visible(false);
        }
        if (this._level != null) {
            if (this._level == null) {
                var8 = null;
            } else {
                var8 = this._level.map;
            }
            if (var8 != null) {
                if (this._level == null) {
                    var67 = null;
                } else {
                    var67 = this._level.map;
                }
                cx2 = this.cx;
                var69 = this.cy + 1;
                if (cx2 < 0 || cx2 >= var67.wid || var69 < 0 || var69 >= var67.hei || var67.collisions[cx2 + var69 * var67.wid] & 1 != 0) {
                    yr2 = this.yr;
                    if (this._level == null) {
                        var13 = null;
                    } else {
                        var13 = this._level.map;
                    }
                    groundYr = var13.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                    if (yr2 >= groundYr && this.dy == 0.0) {
                        var23 = true;
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            if (this._level == null) {
                                var93 = null;
                            } else {
                                var93 = this._level.map;
                            }
                            var95 = this.cx;
                            var96 = this.cy;
                            var23 = var95 >= 0 && var95 < var93.wid && var96 >= 0 && var96 < var93.hei && var93.collisions[var95 + var96 * var93.wid] & 512 != 0;
                        } else {
                            var23 = false;
                        }
                    }
                } else {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        if (this._level == null) {
                            var93 = null;
                        } else {
                            var93 = this._level.map;
                        }
                        var95 = this.cx;
                        var96 = this.cy;
                        var23 = var95 >= 0 && var95 < var93.wid && var96 >= 0 && var96 < var93.hei && var93.collisions[var95 + var96 * var93.wid] & 512 != 0;
                    } else {
                        var23 = false;
                    }
                }
            } else {
                var23 = false;
            }
        } else {
            var23 = false;
        }
        if (!var23 && !this.playingDeathAnim && !this.playingPotionAnim) {
            this.spr.get_anim().stopWithStateAnims();
            if (!this.cd.fastCheck.exists(-1698693120)) {
                if (this.dy <= -1.0) {
                    anim = this.spr.get_anim();
                    if (!anim.destroyed && anim.stack.length > 0) {
                        var31 = anim.stack[0].group;
                    } else {
                        var31 = null;
                    }
                    var124 = var31 != "jumpUp";
                } else {
                    var124 = false;
                }
                if (var124) {
                    this.spr.get_anim().play("jumpUp", null, null).loop(null);
                } else {
                    if (this.dy <= 0.0) {
                        anim2 = this.spr.get_anim();
                        if (!anim2.destroyed && anim2.stack.length > 0) {
                            var144 = anim2.stack[0].group;
                        } else {
                            var144 = null;
                        }
                        var146 = var144 != "jumpTransition";
                    } else {
                        var146 = false;
                    }
                    if (var146) {
                        this.spr.get_anim().play("jumpTransition", null, null);
                    } else {
                        anim3 = this.spr.get_anim();
                        if (!anim3.destroyed && anim3.stack.length > 0) {
                            var165 = anim3.stack[0].group;
                        } else {
                            var165 = null;
                        }
                        if (var165 != "jumpDown") {
                            this.spr.get_anim().play("jumpDown", null, null).loop(null);
                        }
                    }
                }
                if (this.dy >= 0.0) {
                    if (this._level == null) {
                        var177 = null;
                    } else {
                        var177 = this._level.map;
                    }
                    cx3 = this.cx;
                    var182 = this.cy + 1;
                    if (!(cx3 < 0 || cx3 >= var177.wid || var182 < 0 || var182 >= var177.hei || var177.collisions[cx3 + var182 * var177.wid] & 1 != 0)) {
                        if (this._level == null) {
                            var201 = null;
                        } else {
                            var201 = this._level.map;
                        }
                        cx4 = this.cx;
                        var206 = this.cy + 2;
                        var223 = cx4 < 0 || cx4 >= var201.wid || var206 < 0 || var206 >= var201.hei || var201.collisions[cx4 + var206 * var201.wid] & 1 != 0;
                    } else {
                        var223 = true;
                    }
                    if (!var223) {
                        if (this._level == null) {
                            var225 = null;
                        } else {
                            var225 = this._level.map;
                        }
                        cx5 = this.cx;
                        var230 = this.cy + 3;
                        var247 = cx5 < 0 || cx5 >= var225.wid || var230 < 0 || var230 >= var225.hei || var225.collisions[cx5 + var230 * var225.wid] & 1 != 0;
                    } else {
                        var247 = true;
                    }
                } else {
                    var247 = false;
                }
                if (var247) {
                    anim4 = this.spr.get_anim();
                    if (!anim4.destroyed && anim4.stack.length > 0) {
                        var262 = anim4.stack[0].group;
                    } else {
                        var262 = null;
                    }
                    if (var262 != "jumpTransition") {
                        this.spr.get_anim().play("jumpTransition", null, null).reverse();
                    }
                }
            }
        }
    }

    public override function preUpdate(): Void {
        super.preUpdate();
        if (this.aTarget != null && Std.is(this.aTarget, en.Hero) && this.nemesisTarget != this.aTarget) {
            super.setNemesisTarget(this.aTarget);
        }
    }

    public override function postUpdate(): Void {
        var cd2: tool.Cooldown;
        var get2: tool.Cooldown.CdInst;
        super.postUpdate();
        if (this.cd.fastCheck.exists(511705088) && !this.playingDeathAnim && !this.playingPotionAnim) {
            this.teleJump.updateJump();
        }
        if (!this.cd.fastCheck.exists(1061158912) && !this.cd.fastCheck.exists(-1744830464) && !this.cd.fastCheck.exists(-1746927616) && !this.playingDeathAnim && !this.playingPotionAnim) {
            if (this.needResetFromPos) {
                this.teleJump.jumpData.jumpFrom.x = (this.cx + this.xr) * 24.0;
                this.teleJump.jumpData.jumpFrom.y = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
                this.needResetFromPos = false;
            }
            this.teleJump.updateJump();
        } else {
            this.needResetFromPos = true;
            if (super.inBossRoom()) {
                cd2 = this.cd;
                get2 = cd2.fastCheck.get(73400320);
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            }
        }
        if (this.chainLeft != null) {
            var startX: Float = this.chainLeft.getStartX();
            var startY: Float = this.chainLeft.getStartY();
            var chainLeftEndX: Float = this.chainLeft.getEndX();
            var endY: Float = this.chainLeft.getEndY();
            var distHandToBallLeft: Float = Math.sqrt((startX - chainLeftEndX) * (startX - chainLeftEndX) + (startY - endY) * (startY - endY));
            var chainRightStartX: Float = this.chainRight.getStartX();
            var chainRightStartY: Float = this.chainRight.getStartY();
            var endX: Float = this.chainRight.getEndX();
            var chainRightEndY: Float = this.chainRight.getEndY();
            var distHandToBallRight: Float = Math.sqrt((chainRightStartX - endX) * (chainRightStartX - endX) + (chainRightStartY - chainRightEndY) * (chainRightStartY - chainRightEndY));
            if (this.chainHookRight.isBack) {
                this.chainLeft.updateNbSegments(Std.int(Math.max(5.0, Std.int(distHandToBallLeft / this.chainLeft.segmentLength) + 1)));
                this.chainRight.updateNbSegments(Std.int(Math.max(5.0, Std.int(distHandToBallRight / this.chainRight.segmentLength) + 1)));
                this.chainLeft.gravity = 0.065;
                this.chainRight.gravity = 0.065;
            }
            this.chainLeft.update();
            this.chainRight.update();
        }
    }

    public override function onOutOfGameChange(): Void {
        super.onOutOfGameChange();
        this.chainHookLeft.set_visible(!this.isOutOfGame && this.visible);
        this.chainHookRight.set_visible(!this.isOutOfGame && this.visible);
        this.chainLeft.setVisible(!this.isOutOfGame && this.visible);
        this.chainRight.setVisible(!this.isOutOfGame && this.visible);
    }

    public override function tryToPreventDeath(a: tool.atk.AttackData, prevLife: Float): Bool {
        var var33: Room;
        var var35: LevelMap;
        var managerAmazonTactic: en.mob.AmazonTactic;
        var var117: Bool;
        var var124: Bool;
        var gameHero2: en.Hero;
        var var132: Room;
        var var134: LevelMap;
        var markerBehindDoor: Marker;
        var markerBehindDoorCx: Int;
        var var145: Room;
        var var147: LevelMap;
        var markerBehindDoorCy: Int;
        var var46: Room;
        var var156: LevelMap;
        var cd4: tool.Cooldown;
        var var169: Float;
        var get5: tool.Cooldown.CdInst;
        var cdInst2: tool.Cooldown.CdInst;
        var cd5: tool.Cooldown;
        var var197: Float;
        var get6: tool.Cooldown.CdInst;
        var cdInst3: tool.Cooldown.CdInst;
        var cd6: tool.Cooldown;
        var var226: Float;
        var get7: tool.Cooldown.CdInst;
        var cdInst4: tool.Cooldown.CdInst;
        var amazonTacticCd2: tool.Cooldown;
        var get8: tool.Cooldown.CdInst;
        var oldSkill2: OldSkill;
        var oldSkill3: OldSkill;
        var amazonTacticCx: Float;
        var amazonTacticCy: Float;
        var cx2: Float;
        var cy2: Float;
        var basePrevent: Bool = super.tryToPreventDeath(a, prevLife);
        if (basePrevent) {
            return true;
        }
        this.tryToPreventDeathBool = true;
        this.life = 1;
        this._level.viewport.track(this, null);
        super.lockAiS(99999.0);
        var oldSkill: OldSkill = super.getOldSkill("teleport");
        if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
            throw "Not a OldMobSkill: " + "teleport";
        }
        var teleportSkill: tool.skill.OldMobSkill = Std.downcast(oldSkill, tool.skill.OldMobSkill);
        teleportSkill.ignoreInterrupt = false;
        super.interruptSkills();
        teleportSkill.ignoreInterrupt = true;
        this.teleJump.interrupt();
        super.cancelVelocities();
        super.setAffectS(5, 99999.0);
        super.setAffectS(27, 99999.0);
        super.setAffectS(80, 99999.0);
        super.setAffectS(76, 99999.0);
        var cd2: tool.Cooldown = this.cd;
        var get3: tool.Cooldown.CdInst = cd2.fastCheck.get(1044381696);
        if (get3 != null) {
            cd2.cdList.remove(get3);
            get3.frames = 0.0;
            cd2.fastCheck.remove(get3.k);
        }
        var cd3: tool.Cooldown = this.cd;
        var get4: tool.Cooldown.CdInst = cd3.fastCheck.get(1046478848);
        if (get4 != null) {
            cd3.cdList.remove(get4);
            get4.frames = 0.0;
            cd3.fastCheck.remove(get4.k);
        }
        Boot.ME.slowMo(1.5, 0.3, true, false);
        if (this.inSecondBossFight) {
            var gameHero: en.Hero = this._level.game.hero;
            if (gameHero._level == null) {
                var33 = null;
            } else {
                if (gameHero._level == null) {
                    var35 = null;
                } else {
                    var35 = gameHero._level.map;
                }
                var33 = var35.getRoomAt(gameHero.cx, gameHero.cy);
            }
            if (var33 != null) {
                if (this.manager.amazonTactic != null) {
                    managerAmazonTactic = this.manager.amazonTactic;
                    var117 = managerAmazonTactic.life > 0 && !managerAmazonTactic.destroyed;
                } else {
                    var117 = false;
                }
                var124 = var117 && !this.manager.amazonTactic.cd.fastCheck.exists(-1746927616);
            } else {
                var124 = false;
            }
            if (var124 && this.manager.amazonTactic.didIntroduce) {
                gameHero2 = this._level.game.hero;
                if (gameHero2._level == null) {
                    var132 = null;
                } else {
                    if (gameHero2._level == null) {
                        var134 = null;
                    } else {
                        var134 = gameHero2._level.map;
                    }
                    var132 = var134.getRoomAt(gameHero2.cx, gameHero2.cy);
                }
                markerBehindDoor = var132.getMarker("CustomSpot", "behindDoor");
                if (this.teleportTo == null) {
                    this.teleportTo = new tool.CPoint(0, 0);
                }
                markerBehindDoorCx = markerBehindDoor.cx;
                if (this._level == null) {
                    var145 = null;
                } else {
                    if (this._level == null) {
                        var147 = null;
                    } else {
                        var147 = this._level.map;
                    }
                    var145 = var147.getRoomAt(this.cx, this.cy);
                }
                this.teleportTo.cx = markerBehindDoorCx + var145.x;
                markerBehindDoorCy = markerBehindDoor.cy;
                if (this._level == null) {
                    var46 = null;
                } else {
                    if (this._level == null) {
                        var156 = null;
                    } else {
                        var156 = this._level.map;
                    }
                    var46 = var156.getRoomAt(this.cx, this.cy);
                }
                this.teleportTo.cy = markerBehindDoorCy + var46.y;
                cd4 = this.cd;
                var169 = Math.ffloor(3.0 * this.cd.baseFps * 1000.0) / 1000.0;
                get5 = cd4.fastCheck.get(-1732247552);
                if (get5 == null || !(var169 < get5.frames) || !false) {
                    if (var169 <= 0.0 && get5 != null) {
                        if (get5 != null) {
                            cd4.cdList.remove(get5);
                            get5.frames = 0.0;
                            cd4.fastCheck.remove(get5.k);
                        }
                    } else {
                        if (get5 != null) {
                            get5.frames = var169;
                        } else {
                            cdInst2 = new tool.Cooldown.CdInst(-1732247552, var169);
                            cd4.fastCheck.set(-1732247552, cdInst2);
                            cd4.cdList.push(cdInst2);
                        }
                    }
                }
                cd5 = this.cd;
                var197 = Math.ffloor(99999.0 * this.cd.baseFps * 1000.0) / 1000.0;
                get6 = cd5.fastCheck.get(-1746927616);
                if (get6 == null || !(var197 < get6.frames) || !false) {
                    if (var197 <= 0.0 && get6 != null) {
                        if (get6 != null) {
                            cd5.cdList.remove(get6);
                            get6.frames = 0.0;
                            cd5.fastCheck.remove(get6.k);
                        }
                    } else {
                        if (get6 != null) {
                            get6.frames = var197;
                        } else {
                            cdInst3 = new tool.Cooldown.CdInst(-1746927616, var197);
                            cd5.fastCheck.set(-1746927616, cdInst3);
                            cd5.cdList.push(cdInst3);
                        }
                    }
                }
                cd6 = this.cd;
                var226 = Math.ffloor(99999.0 * this.cd.baseFps * 1000.0) / 1000.0;
                get7 = cd6.fastCheck.get(-1744830464);
                if (get7 == null || !(var226 < get7.frames) || !false) {
                    if (var226 <= 0.0 && get7 != null) {
                        if (get7 != null) {
                            cd6.cdList.remove(get7);
                            get7.frames = 0.0;
                            cd6.fastCheck.remove(get7.k);
                        }
                    } else {
                        if (get7 != null) {
                            get7.frames = var226;
                        } else {
                            cdInst4 = new tool.Cooldown.CdInst(-1744830464, var226);
                            cd6.fastCheck.set(-1744830464, cdInst4);
                            cd6.cdList.push(cdInst4);
                        }
                    }
                }
                amazonTacticCd2 = this.manager.amazonTactic.cd;
                get8 = amazonTacticCd2.fastCheck.get(1042284544);
                if (get8 != null) {
                    amazonTacticCd2.cdList.remove(get8);
                    get8.frames = 0.0;
                    amazonTacticCd2.fastCheck.remove(get8.k);
                }
                super.interruptSkills();
                this.unlockAi();
                oldSkill2 = super.getOldSkill("teleport");
                if (!Std.is(oldSkill2, tool.skill.OldMobSkill)) {
                    throw "Not a OldMobSkill: " + "teleport";
                }
                Std.downcast(oldSkill2, tool.skill.OldMobSkill).resetCoolDown();
                oldSkill3 = super.getOldSkill("teleport");
                if (!Std.is(oldSkill3, tool.skill.OldMobSkill)) {
                    throw "Not a OldMobSkill: " + "teleport";
                }
                Std.downcast(oldSkill3, tool.skill.OldMobSkill).prepareOnOwnerTarget(null, null);
                this._level.viewport.track(this._level.game.hero, null);
                this.inSecondBossFight = false;
                this.tryToPreventDeathBool = false;
                return false;
            }
        }
        var gc: GameCinematic = new GameCinematic();
        gc.cm.__beginNewQueue();
        gc.cm.__add(() -> this._level.lAudio.playEvent((cast hxd.Res.get_loader().loadCache("sfx/enm/enm_amazon_defeat.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null), 0, null);
        if (!this.inFirstBossFight && !this.inSecondBossFight) {
            gc.cm.__add(() -> this.startDeathAnim(), 0, null);
            if (this.manager.activeAmazon.length == 1) {
                gc.cm.__add(() -> __anon_27178(__ClosureCtx_12091.Ctx(gc, this)), 0, null);
                gc.cm.__add(__anon_27180, 0, "deathAnim");
                gc.cm.__add(() -> __anon_27181(__ClosureCtx_12091.Ctx(gc, this)), 0, null);
                gc.cm.__add(() -> __anon_27183(__ClosureCtx_12091.Ctx(gc, this)), 0, null);
            } else {
                gc.cm.__add(() -> this.checkForBossRushEnrage(), 0, null);
                gc.cm.__add(() -> this.spr.get_anim().play("death", null, null).stopOnLastFrame(), 0, null);
                gc.cm.__add(__anon_27187, 1300, null);
                gc.cm.__add(() -> __anon_27188(__ClosureCtx_12091.Ctx(gc, this)), 0, null);
                gc.cm.__add(() -> __anon_27190(__ClosureCtx_12091.Ctx(gc, this)), 0, null);
            }
            gc.cm.__add(__anon_27192, 350, null);
            gc.cm.__add(() -> this._level.lAudio.playEvent((cast hxd.Res.get_loader().loadCache("sfx/enm/enm_amazon_die.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null), 0, null);
            gc.cm.__add(() -> this.kill(), 0, null);
            gc.cm.__add(() -> this._level.viewport.track(this._level.game.hero, null), 0, null);
            gc.cm.__add(() -> this.tryToPreventDeathBool = false, 0, null);
            gc.cm.__add(() -> gc.destroyed = true, 0, null);
        } else {
            gc.cm.__add(function() {
        var cdInst: tool.Cooldown.CdInst;
        var arg0Cd: tool.Cooldown = this.cd;
        var var18: Float = Math.ffloor(99999.0 * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = arg0Cd.fastCheck.get(-1744830464);
        if (get2 == null || !(var18 < get2.frames) || !false) {
            if (var18 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    arg0Cd.cdList.remove(get2);
                    get2.frames = 0.0;
                    arg0Cd.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var18;
                } else {
                    cdInst = new tool.Cooldown.CdInst(-1744830464, var18);
                    arg0Cd.fastCheck.set(-1744830464, cdInst);
                    arg0Cd.cdList.push(cdInst);
                }
            }
        }
    }, 0, null);
            gc.cm.__add(() -> this.tpAwayFromHeroBool = false, 0, null);
            if (this.manager.activeAmazon.length == 1) {
                if (Std.is(this.manager.activeAmazon[0].amazon, en.mob.AmazonSurvival)) {
                    gc.cm.__add(() -> this.spr.get_anim().play("death", null, null), 0, null);
                    gc.cm.__add(() -> this.startPotionAnim(), 0, null);
                    gc.cm.__add(__anon_27143, 800, null);
                }
            }
            gc.cm.__add(() -> this.drinkPotion(), 0, null);
            gc.cm.__add(__anon_27145, 400, null);
            if (this.inSecondBossFight) {
                gc.cm.__add(() -> this.inSecondBossFight = false, 0, null);
                gc.cm.__add(() -> this.secondBossFightPotionTaken = true, 0, null);
            }
            if (this.manager.amazonTactic != null && this.manager.amazonTactic.cd != null) {
                if (this.manager.amazonTactic.cd.fastCheck.exists(-1746927616)) {
                    gc.cm.__add(() -> this.manager.amazonTactic.drinkPotion(), 0, null);
                    if (this.inSecondBossFight) {
                        gc.cm.__add(() -> this.manager.amazonTactic.secondBossFightPotionTaken = true, 0, null);
                        gc.cm.__add(() -> this.manager.amazonTactic.inSecondBossFight = false, 0, null);
                        gc.cm.__add(() -> this.manager.amazonTactic.tpAwayFromHeroBool = false, 0, null);
                    }
                }
                amazonTacticCx = this.manager.amazonTactic.cx;
                amazonTacticCy = this.manager.amazonTactic.cy;
                cx2 = this.cx;
                cy2 = this.cy;
                if (Math.sqrt((amazonTacticCx - cx2) * (amazonTacticCx - cx2) + (amazonTacticCy - cy2) * (amazonTacticCy - cy2)) > 16.0) {
                    gc.cm.__add(() -> this._level.viewport.goTo((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null), 0, null);
                } else {
                    gc.cm.__add(function() {
        var managerAmazonSurvival: en.mob.AmazonSurvival = this.manager.amazonSurvival;
        var managerAmazonSurvival2: en.mob.AmazonSurvival = this.manager.amazonSurvival;
        this._level.viewport.goTo(((managerAmazonSurvival.cx + managerAmazonSurvival.xr) * 24.0 + (this.cx + this.xr) * 24.0) / 2.0, ((managerAmazonSurvival2.cy + managerAmazonSurvival2.yr) * 24.0 - managerAmazonSurvival2.hei * 0.5 + ((this.cy + this.yr) * 24.0 - this.hei * 0.5)) / 2.0, null);
    }, 0, null);
                }
            }
            if (this.inSecondBossFight) {
                gc.cm.__add(__anon_27154, 500, null);
            }
            gc.cm.__add(__anon_27155, 1000, null);
            if (this.inFirstBossFight || this.inSecondBossFight) {
                gc.cm.__add(() -> this.endBossFight(0.1), 0, null);
                if (this.manager.amazonTactic != null && this.manager.amazonTactic.cd != null && this.manager.amazonTactic.cd.fastCheck.exists(-1746927616)) {
                    gc.cm.__add(() -> this.manager.amazonTactic.interruptSkills(), 0, null);
                    gc.cm.__add(() -> this.manager.amazonTactic.unlockAi(), 0, null);
                    gc.cm.__add(function() {
        var amazonTacticCd: tool.Cooldown = this.manager.amazonTactic.cd;
        var get2: tool.Cooldown.CdInst = amazonTacticCd.fastCheck.get(-1746927616);
        if (get2 != null) {
            amazonTacticCd.cdList.remove(get2);
            get2.frames = 0.0;
            amazonTacticCd.fastCheck.remove(get2.k);
        }
    }, 0, null);
                    gc.cm.__add(() -> this.manager.amazonTactic.endBossFight(0.1), 0, null);
                }
            }
            gc.cm.__add(() -> this.manager.fireScroll = false, 0, null);
            gc.cm.__add(function() {
        var cdInst: tool.Cooldown.CdInst;
        var managerCd: tool.Cooldown = this.manager.cd;
        var var20: Float = Math.ffloor(3.0 * this.manager.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = managerCd.fastCheck.get(-1723858944);
        if (get2 == null || !(var20 < get2.frames) || !false) {
            if (var20 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    managerCd.cdList.remove(get2);
                    get2.frames = 0.0;
                    managerCd.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var20;
                } else {
                    cdInst = new tool.Cooldown.CdInst(-1723858944, var20);
                    managerCd.fastCheck.set(-1723858944, cdInst);
                    managerCd.cdList.push(cdInst);
                }
            }
        }
    }, 0, null);
            if (this.inSecondBossFight) {
                gc.cm.__add(() -> this.secondBossFightPotionTaken = true, 0, null);
            } else {
                if (this.inFirstBossFight) {
                    gc.cm.__add(() -> this.firstBossFightPotionTaken = true, 0, null);
                }
            }
            gc.cm.__add(__anon_27165, 500, null);
            gc.cm.__add(() -> this.cleanDOT(), 0, null);
            if (this.inFirstBossFight) {
                gc.cm.__add(() -> this.inFirstBossFight = false, 0, null);
            }
            if (this.inSecondBossFight) {
                gc.cm.__add(() -> this.inSecondBossFight = false, 0, null);
            }
            gc.cm.__add(() -> this._level.viewport.track(this._level.game.hero, null), 0, null);
            gc.cm.__add(function() {
        var var7: (Void -> Float);
        var var9: ((Float) -> Void);
        var viewport2: Viewport = this._level.viewport;
        var tw2: Tweenie = viewport2.tw;
        var var6: (Void -> Dynamic) = () -> viewport2.zoom;
        if (var6 == null) {
            var7 = null;
        } else {
            var7 = () -> cast(var6(), Float);
        }
        var var8: ((Dynamic) -> Void) = (__anon_27172).bind(viewport2, _);
        var9 = var8;
        tw2.create_(var7, var9, null, 1.0, null, 500.0).update(viewport2.updateSizes);
    }, 0, null);
            gc.cm.__add(() -> this.tryToPreventDeathBool = false, 0, null);
            gc.cm.__add(() -> this.unlockAi(), 0, null);
            gc.cm.__add(() -> gc.destroyed = true, 0, null);
            gc.cm.__add(() -> this.endPotionAnim(), 0, null);
        }
        return true;
    }

    public override function onDie(): Void {
        var cdInst: tool.Cooldown.CdInst;
        super.onDie();
        this._level.fx.heavyMobDeath(this, 6785688);
        en.BodyPart.fromEntity(this, [5669022], 2.0, null, null, null, null, null, null);
        en.BodyPart.fromEntity(this, [5669022], 2.0, null, null, null, null, null, null);
        Boot.ME.slowMo(1.5, 0.35, true, false);
        if (this._level.game.hero != null) {
            var heroCd: tool.Cooldown = this._level.game.hero.cd;
            var var67: Float = Math.ffloor(this._level.game.hero.cd.baseFps * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = heroCd.fastCheck.get(1809842176);
            if (get2 == null || !(var67 < get2.frames) || !false) {
                if (var67 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        heroCd.cdList.remove(get2);
                        get2.frames = 0.0;
                        heroCd.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var67;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(1809842176, var67);
                        heroCd.fastCheck.set(1809842176, cdInst);
                        heroCd.cdList.push(cdInst);
                    }
                }
            }
        }
    }

    public override function applyBossRushModifier(bossRushProps: { @:optional var buff: Null<Float>; @:optional var cd: Null<Float>; @:optional var charge: Null<Float>; @:optional var delay: Null<Float>; @:optional var extraAtk: Null<Bool>; @:optional var extraMob0: Null<Bool>; @:optional var extraMob1: Null<Bool>; @:optional var heal: Null<Float>; @:optional var invincibility: Null<Bool>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var mul: Null<Float>; @:optional var speed: Null<Float>; @:optional var teleportExit: Null<Bool>; }): Void {
        super.applyBossRushModifier(bossRushProps);
        super.setColorMap("Servante", "bossRushHard", null);
        if (bossRushProps.buff != null) {
            this.survivalBossRushModifiers.ccChargeMultiplier = cast(bossRushProps.buff, Float);
        }
    }

    public override function disposeGfx(): Void {
        super.disposeGfx();
        if (this.sbFx != null) {
            var sbFx2: HSpriteBatch = this.sbFx;
            if (sbFx2 != null && sbFx2.parent != null) {
                sbFx2.parent.removeChild(sbFx2);
            }
            this.sbFx = null;
        }
    }

    public override function getCLID(): Int {
        return en.mob.AmazonSurvival.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        var out3: haxe.io.BytesBuffer;
        var b3: hl.Bytes;
        var pos3: Int;
        var out4: haxe.io.BytesBuffer;
        var b4: hl.Bytes;
        var pos4: Int;
        var out5: haxe.io.BytesBuffer;
        var bytesAlignBuffer: hl.Bytes;
        var out8: haxe.io.BytesBuffer;
        var b6: hl.Bytes;
        var pos6: Int;
        var out9: haxe.io.BytesBuffer;
        var b7: hl.Bytes;
        var pos7: Int;
        var out10: haxe.io.BytesBuffer;
        var out11: haxe.io.BytesBuffer;
        var b8: hl.Bytes;
        var pos8: Int;
        var ofString2: haxe.io.Bytes;
        var var152: Int;
        var out12: haxe.io.BytesBuffer;
        var b9: hl.Bytes;
        var pos9: Int;
        var out13: haxe.io.BytesBuffer;
        var b10: hl.Bytes;
        var pos10: Int;
        var out14: haxe.io.BytesBuffer;
        var get2: haxe.ds.StringMap<Dynamic>;
        var out15: haxe.io.BytesBuffer;
        var b11: hl.Bytes;
        var pos11: Int;
        var var27: Array<String>;
        var keys3: { function hasNext(): Bool; function next(): String; };
        var var205: Int;
        var out16: haxe.io.BytesBuffer;
        var b12: hl.Bytes;
        var pos12: Int;
        var out17: haxe.io.BytesBuffer;
        var b13: hl.Bytes;
        var pos13: Int;
        var out18: haxe.io.BytesBuffer;
        var out19: haxe.io.BytesBuffer;
        var b14: hl.Bytes;
        var pos14: Int;
        var ofString3: haxe.io.Bytes;
        var var255: Int;
        var out20: haxe.io.BytesBuffer;
        var b15: hl.Bytes;
        var pos15: Int;
        var out21: haxe.io.BytesBuffer;
        var b16: hl.Bytes;
        var pos16: Int;
        var out22: haxe.io.BytesBuffer;
        var get3: Array<Int>;
        var out23: haxe.io.BytesBuffer;
        var b17: hl.Bytes;
        var pos17: Int;
        var var301: Int;
        var out24: haxe.io.BytesBuffer;
        var b18: hl.Bytes;
        var pos18: Int;
        var out25: haxe.io.BytesBuffer;
        var b19: hl.Bytes;
        var pos19: Int;
        var out26: haxe.io.BytesBuffer;
        var out27: haxe.io.BytesBuffer;
        var b20: hl.Bytes;
        var pos20: Int;
        var out28: haxe.io.BytesBuffer;
        var b21: hl.Bytes;
        var pos21: Int;
        var out29: haxe.io.BytesBuffer;
        super.serialize(__ctx);
        __ctx.addKnownRef(this.jumpData);
        var v: { var ccChargeMultiplier: Float; } = this.survivalBossRushModifiers;
        if (v == null) {
            var out2: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
                (@:privateAccess out2.__expand(0));
            }
            var b2: hl.Bytes = (@:privateAccess out2.b);
            var pos2: Int = (@:privateAccess out2.pos);
            @:privateAccess out2.pos = pos2 + 1;
            b2[pos2] = 0;
        } else {
            var fbits: Int = 0;
            var var40: Int = fbits + 1;
            if (fbits + 1 >= 0 && fbits + 1 < 128) {
                out3 = __ctx.out;
                if ((@:privateAccess out3.pos) == (@:privateAccess out3.size)) {
                    (@:privateAccess out3.__expand(0));
                }
                b3 = (@:privateAccess out3.b);
                pos3 = (@:privateAccess out3.pos);
                @:privateAccess out3.pos = pos3 + 1;
                b3[pos3] = var40;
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
                (@:privateAccess out5.b).setI32((@:privateAccess out5.pos), var40);
                @:privateAccess out5.pos += 4;
            }
            var vCcChargeMultiplier: Float = v.ccChargeMultiplier;
            var out6: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out6.size) < (@:privateAccess out6.pos) + 4) {
                (@:privateAccess out6.__expand(0));
            }
            if ((@:privateAccess out6.pos) & 3 == 0) {
                (@:privateAccess out6.b).setF32((@:privateAccess out6.pos), vCcChargeMultiplier);
            } else {
                bytesAlignBuffer = (@:privateAccess haxe.io.Bytes.alignBuffer);
                bytesAlignBuffer.setF32(0, vCcChargeMultiplier);
                ((@:privateAccess out6.b)).blit((@:privateAccess out6.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
            }
            @:privateAccess out6.pos += 4;
        }
        var animTracks2: haxe.ds.StringMap<haxe.ds.StringMap<Dynamic>> = this.animTracks;
        if (animTracks2 == null) {
            var out7: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out7.pos) == (@:privateAccess out7.size)) {
                (@:privateAccess out7.__expand(0));
            }
            var b5: hl.Bytes = (@:privateAccess out7.b);
            var pos5: Int = (@:privateAccess out7.pos);
            @:privateAccess out7.pos = pos5 + 1;
            b5[pos5] = 0;
        } else {
            var var19: Array<String> = ([] : Array<String>);
            var keys2: { function hasNext(): Bool; function next(): String; } = animTracks2.keys();
            while (keys2.hasNext()) {
                var19.push(keys2.next());
            }
            var var105: Int = var19.length + 1;
            if (var105 >= 0 && var105 < 128) {
                out8 = __ctx.out;
                if ((@:privateAccess out8.pos) == (@:privateAccess out8.size)) {
                    (@:privateAccess out8.__expand(0));
                }
                b6 = (@:privateAccess out8.b);
                pos6 = (@:privateAccess out8.pos);
                @:privateAccess out8.pos = pos6 + 1;
                b6[pos6] = var105;
            } else {
                out9 = __ctx.out;
                if ((@:privateAccess out9.pos) == (@:privateAccess out9.size)) {
                    (@:privateAccess out9.__expand(0));
                }
                b7 = (@:privateAccess out9.b);
                pos7 = (@:privateAccess out9.pos);
                @:privateAccess out9.pos = pos7 + 1;
                b7[pos7] = 128;
                out10 = __ctx.out;
                if ((@:privateAccess out10.size) < (@:privateAccess out10.pos) + 4) {
                    (@:privateAccess out10.__expand(0));
                }
                (@:privateAccess out10.b).setI32((@:privateAccess out10.pos), var105);
                @:privateAccess out10.pos += 4;
            }
            for (var139 in var19) {
                if (var139 == null) {
                    out11 = __ctx.out;
                    if ((@:privateAccess out11.pos) == (@:privateAccess out11.size)) {
                        (@:privateAccess out11.__expand(0));
                    }
                    b8 = (@:privateAccess out11.b);
                    pos8 = (@:privateAccess out11.pos);
                    @:privateAccess out11.pos = pos8 + 1;
                    b8[pos8] = 0;
                } else {
                    ofString2 = haxe.io.Bytes.ofString(var139, null);
                    var152 = ofString2.length + 1;
                    if (var152 >= 0 && var152 < 128) {
                        out12 = __ctx.out;
                        if ((@:privateAccess out12.pos) == (@:privateAccess out12.size)) {
                            (@:privateAccess out12.__expand(0));
                        }
                        b9 = (@:privateAccess out12.b);
                        pos9 = (@:privateAccess out12.pos);
                        @:privateAccess out12.pos = pos9 + 1;
                        b9[pos9] = var152;
                    } else {
                        out13 = __ctx.out;
                        if ((@:privateAccess out13.pos) == (@:privateAccess out13.size)) {
                            (@:privateAccess out13.__expand(0));
                        }
                        b10 = (@:privateAccess out13.b);
                        pos10 = (@:privateAccess out13.pos);
                        @:privateAccess out13.pos = pos10 + 1;
                        b10[pos10] = 128;
                        out14 = __ctx.out;
                        if ((@:privateAccess out14.size) < (@:privateAccess out14.pos) + 4) {
                            (@:privateAccess out14.__expand(0));
                        }
                        (@:privateAccess out14.b).setI32((@:privateAccess out14.pos), var152);
                        @:privateAccess out14.pos += 4;
                    }
                    (@:privateAccess __ctx.out.__add((@:privateAccess ofString2.b), 0, ofString2.length));
                }
                get2 = animTracks2.get(var139);
                if (get2 == null) {
                    out15 = __ctx.out;
                    if ((@:privateAccess out15.pos) == (@:privateAccess out15.size)) {
                        (@:privateAccess out15.__expand(0));
                    }
                    b11 = (@:privateAccess out15.b);
                    pos11 = (@:privateAccess out15.pos);
                    @:privateAccess out15.pos = pos11 + 1;
                    b11[pos11] = 0;
                } else {
                    var27 = ([] : Array<String>);
                    keys3 = get2.keys();
                    while (keys3.hasNext()) {
                        var27.push(keys3.next());
                    }
                    var205 = var27.length + 1;
                    if (var205 >= 0 && var205 < 128) {
                        out16 = __ctx.out;
                        if ((@:privateAccess out16.pos) == (@:privateAccess out16.size)) {
                            (@:privateAccess out16.__expand(0));
                        }
                        b12 = (@:privateAccess out16.b);
                        pos12 = (@:privateAccess out16.pos);
                        @:privateAccess out16.pos = pos12 + 1;
                        b12[pos12] = var205;
                    } else {
                        out17 = __ctx.out;
                        if ((@:privateAccess out17.pos) == (@:privateAccess out17.size)) {
                            (@:privateAccess out17.__expand(0));
                        }
                        b13 = (@:privateAccess out17.b);
                        pos13 = (@:privateAccess out17.pos);
                        @:privateAccess out17.pos = pos13 + 1;
                        b13[pos13] = 128;
                        out18 = __ctx.out;
                        if ((@:privateAccess out18.size) < (@:privateAccess out18.pos) + 4) {
                            (@:privateAccess out18.__expand(0));
                        }
                        (@:privateAccess out18.b).setI32((@:privateAccess out18.pos), var205);
                        @:privateAccess out18.pos += 4;
                    }
                    for (var239 in var27) {
                        if (var239 == null) {
                            out19 = __ctx.out;
                            if ((@:privateAccess out19.pos) == (@:privateAccess out19.size)) {
                                (@:privateAccess out19.__expand(0));
                            }
                            b14 = (@:privateAccess out19.b);
                            pos14 = (@:privateAccess out19.pos);
                            @:privateAccess out19.pos = pos14 + 1;
                            b14[pos14] = 0;
                        } else {
                            ofString3 = haxe.io.Bytes.ofString(var239, null);
                            var255 = ofString3.length + 1;
                            if (var255 >= 0 && var255 < 128) {
                                out20 = __ctx.out;
                                if ((@:privateAccess out20.pos) == (@:privateAccess out20.size)) {
                                    (@:privateAccess out20.__expand(0));
                                }
                                b15 = (@:privateAccess out20.b);
                                pos15 = (@:privateAccess out20.pos);
                                @:privateAccess out20.pos = pos15 + 1;
                                b15[pos15] = var255;
                            } else {
                                out21 = __ctx.out;
                                if ((@:privateAccess out21.pos) == (@:privateAccess out21.size)) {
                                    (@:privateAccess out21.__expand(0));
                                }
                                b16 = (@:privateAccess out21.b);
                                pos16 = (@:privateAccess out21.pos);
                                @:privateAccess out21.pos = pos16 + 1;
                                b16[pos16] = 128;
                                out22 = __ctx.out;
                                if ((@:privateAccess out22.size) < (@:privateAccess out22.pos) + 4) {
                                    (@:privateAccess out22.__expand(0));
                                }
                                (@:privateAccess out22.b).setI32((@:privateAccess out22.pos), var255);
                                @:privateAccess out22.pos += 4;
                            }
                            (@:privateAccess __ctx.out.__add((@:privateAccess ofString3.b), 0, ofString3.length));
                        }
                        get3 = get2.get(var239);
                        if (get3 == null) {
                            out23 = __ctx.out;
                            if ((@:privateAccess out23.pos) == (@:privateAccess out23.size)) {
                                (@:privateAccess out23.__expand(0));
                            }
                            b17 = (@:privateAccess out23.b);
                            pos17 = (@:privateAccess out23.pos);
                            @:privateAccess out23.pos = pos17 + 1;
                            b17[pos17] = 0;
                        } else {
                            var301 = get3.length + 1;
                            if (var301 >= 0 && var301 < 128) {
                                out24 = __ctx.out;
                                if ((@:privateAccess out24.pos) == (@:privateAccess out24.size)) {
                                    (@:privateAccess out24.__expand(0));
                                }
                                b18 = (@:privateAccess out24.b);
                                pos18 = (@:privateAccess out24.pos);
                                @:privateAccess out24.pos = pos18 + 1;
                                b18[pos18] = var301;
                            } else {
                                out25 = __ctx.out;
                                if ((@:privateAccess out25.pos) == (@:privateAccess out25.size)) {
                                    (@:privateAccess out25.__expand(0));
                                }
                                b19 = (@:privateAccess out25.b);
                                pos19 = (@:privateAccess out25.pos);
                                @:privateAccess out25.pos = pos19 + 1;
                                b19[pos19] = 128;
                                out26 = __ctx.out;
                                if ((@:privateAccess out26.size) < (@:privateAccess out26.pos) + 4) {
                                    (@:privateAccess out26.__expand(0));
                                }
                                (@:privateAccess out26.b).setI32((@:privateAccess out26.pos), var301);
                                @:privateAccess out26.pos += 4;
                            }
                            for (var335 in get3) {
                                if (var335 >= 0 && var335 < 128) {
                                    out27 = __ctx.out;
                                    if ((@:privateAccess out27.pos) == (@:privateAccess out27.size)) {
                                        (@:privateAccess out27.__expand(0));
                                    }
                                    b20 = (@:privateAccess out27.b);
                                    pos20 = (@:privateAccess out27.pos);
                                    @:privateAccess out27.pos = pos20 + 1;
                                    b20[pos20] = var335;
                                } else {
                                    out28 = __ctx.out;
                                    if ((@:privateAccess out28.pos) == (@:privateAccess out28.size)) {
                                        (@:privateAccess out28.__expand(0));
                                    }
                                    b21 = (@:privateAccess out28.b);
                                    pos21 = (@:privateAccess out28.pos);
                                    @:privateAccess out28.pos = pos21 + 1;
                                    b21[pos21] = 128;
                                    out29 = __ctx.out;
                                    if ((@:privateAccess out29.size) < (@:privateAccess out29.pos) + 4) {
                                        (@:privateAccess out29.__expand(0));
                                    }
                                    (@:privateAccess out29.b).setI32((@:privateAccess out29.pos), var335);
                                    @:privateAccess out29.pos += 4;
                                }
                            }
                        }
                    }
                }
            }
        }
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("jumpData");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PSerializable("tool.skill.mobSkill.TeleJumpData"));
        schema.fieldsNames.push("survivalBossRushModifiers");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PObj([{ name: "ccChargeMultiplier", opt: false, type: hxbit.PropTypeDesc.PFloat }]));
        schema.fieldsNames.push("animTracks");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PMap((hxbit.PropTypeDesc.PString : Dynamic), (hxbit.PropTypeDesc.PMap((hxbit.PropTypeDesc.PString : Dynamic), (hxbit.PropTypeDesc.PArray((hxbit.PropTypeDesc.PInt : Dynamic)) : Dynamic)) : Dynamic)));
        schema.isFinal = hxbit.Serializer.isClassFinal(en.mob.AmazonSurvival.__clid);
        return schema;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.teleportPhase = false;
        this.atkType = en.mob.BallAtkType.Front;
        this.ballAttackNoPullCount = 0;
        this.tryToPreventDeathBool = false;
        this.wreckingBallChain = false;
        this.needResetFromPos = false;
        this.firstBossFightPotionTaken = false;
        this.secondBossFightPotionTaken = false;
        this.walking = false;
        this.ccMissedToCc2 = 0;
        this.ccNextIsCc2 = false;
        this.ccMissedCounter = 0;
        this.ccTouched = false;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        var var14: haxe.ds.StringMap<haxe.ds.StringMap<Dynamic>>;
        var input4: haxe.io.Bytes;
        var inPos5: Int;
        var var68: Int;
        var var70: Int;
        var k0: String;
        var input5: haxe.io.Bytes;
        var inPos6: Int;
        var var85: Int;
        var var87: Int;
        var var94: Int;
        var v0: haxe.ds.StringMap<Array<Int>>;
        var input6: haxe.io.Bytes;
        var inPos7: Int;
        var var98: Int;
        var var100: Int;
        var var25: String;
        var input7: haxe.io.Bytes;
        var inPos8: Int;
        var var116: Int;
        var var118: Int;
        var var29: Array<Int>;
        var var126: Int;
        var input8: haxe.io.Bytes;
        var inPos2: Int;
        var var33: Int;
        var var134: Int;
        super.unserialize(__ctx);
        this.jumpData = (cast __ctx.getRef(tool.skill.mobSkill.TeleJump.TeleJumpData, tool.skill.mobSkill.TeleJump.TeleJumpData.__clid) : tool.skill.mobSkill.TeleJump.TeleJumpData);
        var var38: Int = __ctx.input.get(__ctx.inPos++);
        if (var38 == 128) {
            var38 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        var fbits: Int = var38;
        if (var38 == 0) {
            this.survivalBossRushModifiers = null;
        } else {
            fbits--;
            var ccChargeMultiplier: Float = __ctx.input.getFloat(__ctx.inPos);
            __ctx.inPos += 4;
            this.survivalBossRushModifiers = { ccChargeMultiplier: ccChargeMultiplier };
        }
        var var55: Int = __ctx.input.get(__ctx.inPos++);
        if (var55 == 128) {
            var55 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        var var63: Int = var55;
        if (var55 == 0) {
            var14 = null;
        } else {
            var14 = new haxe.ds.StringMap<haxe.ds.StringMap<Dynamic>>();
            while (true) {
                var63--;
                if (var63 <= 0) {
                    break;
                }
                var70 = __ctx.input.get(__ctx.inPos++);
                if (var70 == 128) {
                    var70 = __ctx.input.getInt32(__ctx.inPos);
                    __ctx.inPos += 4;
                }
                if (var70 == 0) {
                    k0 = null;
                } else {
                    k0 = __ctx.input.getString(__ctx.inPos, var70 - 1, null);
                    __ctx.inPos += var70 - 1;
                }
                var87 = __ctx.input.get(__ctx.inPos++);
                if (var87 == 128) {
                    var87 = __ctx.input.getInt32(__ctx.inPos);
                    __ctx.inPos += 4;
                }
                var94 = var87;
                if (var87 == 0) {
                    v0 = null;
                } else {
                    v0 = new haxe.ds.StringMap<Array<Int>>();
                    while (true) {
                        var94--;
                        if (var94 <= 0) {
                            break;
                        }
                        var100 = __ctx.input.get(__ctx.inPos++);
                        if (var100 == 128) {
                            var100 = __ctx.input.getInt32(__ctx.inPos);
                            __ctx.inPos += 4;
                        }
                        if (var100 == 0) {
                            var25 = null;
                        } else {
                            var25 = __ctx.input.getString(__ctx.inPos, var100 - 1, null);
                            __ctx.inPos += var100 - 1;
                        }
                        var118 = __ctx.input.get(__ctx.inPos++);
                        if (var118 == 128) {
                            var118 = __ctx.input.getInt32(__ctx.inPos);
                            __ctx.inPos += 4;
                        }
                        if (var118 == 0) {
                            var29 = null;
                        } else {
                            var126 = var118 - 1;
                            var29 = ([] : Array<Int>);
                            for (var31 in 0...var126) {
                                var134 = __ctx.input.get(__ctx.inPos++);
                                if (var134 == 128) {
                                    var134 = __ctx.input.getInt32(__ctx.inPos);
                                    __ctx.inPos += 4;
                                }
                                var29[var31] = var134;
                            }
                        }
                        v0.set(var25, var29);
                    }
                }
                var14.set(k0, v0);
            }
        }
        this.animTracks = var14;
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.AmazonSurvival.__eclids;
    }

    public static function __anon_27106(arg0: __ClosureCtx_12067, onTouchEntityCC: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; }, inf: tool.skill.OldMobSkill, atk: Bool, cc2: Float): Void {
        var currentFrame: Int;
        var var76: en.mob.AmazonSurvival;
        var var28: pr.Level;
        var targetHero: en.Hero;
        var targetX: Float;
        var targetY: Float;
        var var91: Float;
        var var99: Float;
        var var106: Float;
        var anim: AnimManager = (switch (arg0) { case __ClosureCtx_12067.Ctx(__param, _): __param; }).spr.get_anim();
        if (!anim.destroyed && anim.stack.length > 0 || anim.spr.frame != anim.spr.totalFrames() - 1) {
            if (!anim.destroyed && anim.stack.length > 0) {
                currentFrame = anim.stack[0].animCursor;
            } else {
                currentFrame = 0;
            }
        } else {
            currentFrame = anim.spr.totalFrames() - 1;
        }
        if (currentFrame >= Std.int(cast(onTouchEntityCC.props.delay, Float)) && !(switch (arg0) { case __ClosureCtx_12067.Ctx(__param, _): __param; }).ccTouched) {
            var targets: Array<{ var x: Float; var y: Float; }> = ([] : Array<{ var x: Float; var y: Float; }>);
            targets.push({ x: (switch (arg0) { case __ClosureCtx_12067.Ctx(__param, _): __param; }).get_ballLeftX(), y: (switch (arg0) { case __ClosureCtx_12067.Ctx(__param, _): __param; }).get_ballLeftY() });
            if (atk) {
                targets.push({ x: (switch (arg0) { case __ClosureCtx_12067.Ctx(__param, _): __param; }).get_ballRightX(), y: (switch (arg0) { case __ClosureCtx_12067.Ctx(__param, _): __param; }).get_ballRightY() });
            }
            for (target in targets) {
                if ((switch (arg0) { case __ClosureCtx_12067.Ctx(__param, _): __param; }).ccTouched) {
                    break;
                }
                var76 = (switch (arg0) { case __ClosureCtx_12067.Ctx(__param, _): __param; });
                var28 = var76._level;
                targetHero = var76._level.game.hero;
                if (!targetHero.canBeHitBy((switch (arg0) { case __ClosureCtx_12067.Ctx(__param, _): __param; }))) {
                    break;
                }
                if (targetHero._team != (switch (arg0) { case __ClosureCtx_12067.Ctx(__param, _): __param; })._team) {
                    if (targetHero.affects[3].length > 0) {
                        break;
                    }
                    targetX = target.x;
                    targetY = target.y;
                    var91 = (targetHero.cx + targetHero.xr) * 24.0;
                    var99 = (targetHero.cy + targetHero.yr) * 24.0 - targetHero.hei * 0.5;
                    var106 = Math.sqrt((var91 - targetX) * (var91 - targetX) + (var99 - targetY) * (var99 - targetY));
                    if ((cast(onTouchEntityCC.props.range, Int) : Int) * 24 + targetHero.radius >= var106) {
                        (switch (arg0) { case __ClosureCtx_12067.Ctx(_, __param): __param; })(onTouchEntityCC, inf, atk, targetHero);
                    }
                } else {
                    break;
                }
            }
        }
        if (cc2 < 0.5 && atk) {
            (switch (arg0) { case __ClosureCtx_12067.Ctx(__param, _): __param; })._level.fx.chargeCaster((switch (arg0) { case __ClosureCtx_12067.Ctx(__param, _): __param; }), cc2 * 2.0, 16612096, cast 3);
        }
    }

    public static function __anon_27110(arg0: __ClosureCtx_12073, shockWaveHit: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; }, inf: tool.skill.OldMobSkill, atk: Bool, cc2: Float): Void {
        var cdInst: tool.Cooldown.CdInst;
        var bossRushModifiers3: { var enabled: Bool; var modifiersEnabled: Bool; };
        var cdInst2: tool.Cooldown.CdInst;
        var var170: en.mob.AmazonSurvival;
        var cx2: Int;
        var cx: Int;
        var var39: LevelMap;
        var var175: en.mob.AmazonSurvival;
        var cy2: Int;
        var var177: Int;
        var var41: LevelMap;
        var cy3: Int;
        var var45: Bool;
        var delay: Float;
        var infDelayer: Delayer;
        var var49: ((Float, Float) -> Void);
        var var216: Float;
        var var221: en.mob.AmazonSurvival;
        var var222: pr.Level;
        var map2: LevelMap;
        var var224: en.mob.AmazonSurvival;
        var cy4: Int;
        var var238: en.mob.AmazonSurvival;
        var cx3: Int;
        var var243: LevelMap;
        var var246: en.mob.AmazonSurvival;
        var cy5: Int;
        var var249: Int;
        var var269: LevelMap;
        var cy6: Int;
        var var289: Bool;
        var infDelayer2: Delayer;
        var var295: ((Float, Float) -> Void);
        var var296: Float;
        var var301: en.mob.AmazonSurvival;
        var var302: pr.Level;
        var map3: LevelMap;
        var var304: en.mob.AmazonSurvival;
        var cy7: Int;
        inf.playReleaseSfx(null, null, false, 0.0, null);
        (switch (arg0) { case __ClosureCtx_12073.Ctx(__param, _): __param; })._level.viewport.shakeS(1.0, 1.0, 1.0);
        (switch (arg0) { case __ClosureCtx_12073.Ctx(__param, _): __param; })._level.fx.radiusExplosion(((switch (arg0) { case __ClosureCtx_12073.Ctx(__param, _): __param; }).cx + (switch (arg0) { case __ClosureCtx_12073.Ctx(__param, _): __param; }).xr) * 24.0 + 60.0 * (switch (arg0) { case __ClosureCtx_12073.Ctx(__param, _): __param; }).dir, ((switch (arg0) { case __ClosureCtx_12073.Ctx(__param, _): __param; }).cy + (switch (arg0) { case __ClosureCtx_12073.Ctx(__param, _): __param; }).yr) * 24.0, 3.5, 16776960, 0.7);
        var shockDir: Int = (switch (arg0) { case __ClosureCtx_12073.Ctx(__param, _): __param; }).dir;
        (switch (arg0) { case __ClosureCtx_12073.Ctx(__param, _): __param; })._level.fx.dispLine(((switch (arg0) { case __ClosureCtx_12073.Ctx(__param, _): __param; }).cx + (switch (arg0) { case __ClosureCtx_12073.Ctx(__param, _): __param; }).xr) * 24.0, ((switch (arg0) { case __ClosureCtx_12073.Ctx(__param, _): __param; }).cy + (switch (arg0) { case __ClosureCtx_12073.Ctx(__param, _): __param; }).yr) * 24.0 - (switch (arg0) { case __ClosureCtx_12073.Ctx(__param, _): __param; }).hei * 0.5, (shockDir == 1 ? 0.85 : 2.29), 96.0);
        var cd2: tool.Cooldown = (switch (arg0) { case __ClosureCtx_12073.Ctx(__param, _): __param; }).cd;
        var var115: Float = Math.ffloor(0.8 * (switch (arg0) { case __ClosureCtx_12073.Ctx(__param, _): __param; }).cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(-1696595968);
        if (get2 == null || !(var115 < get2.frames) || !false) {
            if (var115 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var115;
                } else {
                    cdInst = new tool.Cooldown.CdInst(-1696595968, var115);
                    cd2.fastCheck.set(-1696595968, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
        if (!atk) {
            var bossRushModifiers2: { var enabled: Bool; var modifiersEnabled: Bool; } = (switch (arg0) { case __ClosureCtx_12073.Ctx(__param, _): __param; }).bossRushModifiers;
            if (bossRushModifiers2.enabled) {
                bossRushModifiers3 = (switch (arg0) { case __ClosureCtx_12073.Ctx(__param, _): __param; }).bossRushModifiers;
                if (!bossRushModifiers3.modifiersEnabled) {
                    return;
                }
            }
            var cd3: tool.Cooldown = (switch (arg0) { case __ClosureCtx_12073.Ctx(__param, _): __param; }).cd;
            var var145: Float = Math.ffloor(0.1 * (switch (arg0) { case __ClosureCtx_12073.Ctx(__param, _): __param; }).cd.baseFps * 1000.0) / 1000.0;
            var get3: tool.Cooldown.CdInst = cd3.fastCheck.get(-1694498816);
            if (get3 == null || !(var145 < get3.frames) || !false) {
                if (var145 <= 0.0 && get3 != null) {
                    if (get3 != null) {
                        cd3.cdList.remove(get3);
                        get3.frames = 0.0;
                        cd3.fastCheck.remove(get3.k);
                    }
                } else {
                    if (get3 != null) {
                        get3.frames = var145;
                    } else {
                        cdInst2 = new tool.Cooldown.CdInst(-1694498816, var145);
                        cd3.fastCheck.set(-1694498816, cdInst2);
                        cd3.cdList.push(cdInst2);
                    }
                }
            }
            return;
        }
        var frontDist: Int = Std.int(cast(shockWaveHit.props.distance, Float));
        var frameOneShockWavesDist: Int = Std.int(cast(shockWaveHit.props.triggerDelay, Float));
        var var34: Int = frontDist + 1;
        for (d in 2...var34) {
            var170 = (switch (arg0) { case __ClosureCtx_12073.Ctx(__param, _): __param; });
            cx2 = var170.cx;
            cx = var170.cx + d * shockDir;
            if ((switch (arg0) { case __ClosureCtx_12073.Ctx(__param, _): __param; })._level == null) {
                var39 = null;
            } else {
                var39 = (switch (arg0) { case __ClosureCtx_12073.Ctx(__param, _): __param; })._level.map;
            }
            var175 = (switch (arg0) { case __ClosureCtx_12073.Ctx(__param, _): __param; });
            cy2 = var175.cy;
            var177 = var175.cy + 1;
            if (cx < 0 || cx >= var39.wid || var177 < 0 || var177 >= var39.hei || var39.collisions[cx + var177 * var39.wid] & 1 != 0) {
                if ((switch (arg0) { case __ClosureCtx_12073.Ctx(__param, _): __param; })._level == null) {
                    var41 = null;
                } else {
                    var41 = (switch (arg0) { case __ClosureCtx_12073.Ctx(__param, _): __param; })._level.map;
                }
                cy3 = (switch (arg0) { case __ClosureCtx_12073.Ctx(__param, _): __param; }).cy;
                var45 = cx < 0 || cx >= var41.wid || cy3 < 0 || cy3 >= var41.hei || var41.collisions[cx + cy3 * var41.wid] & 1 != 0;
            } else {
                var45 = true;
            }
            if (var45) {
                break;
            }
            delay = (d - frameOneShockWavesDist) * 0.05;
            if (delay < 0.0) {
                delay = 0.0;
            }
            infDelayer = inf.delayer;
            var49 = (switch (arg0) { case __ClosureCtx_12073.Ctx(_, __param): __param; });
            var216 = cx;
            var221 = (switch (arg0) { case __ClosureCtx_12073.Ctx(__param, _): __param; });
            var222 = var221._level;
            map2 = var221._level.map;
            var224 = (switch (arg0) { case __ClosureCtx_12073.Ctx(__param, _): __param; });
            cy4 = var224.cy;
            infDelayer.addS(null, () -> __anon_27111(__ClosureCtx_12071.Ctx(var49, (var216 + 0.5) * 24.0, (map2.getGroundY(cx, var224.cy) + 1) * 24)), delay);
        }
        var backDist: Int = Std.int(cast(shockWaveHit.props.distance, Float));
        var var237: Int = backDist + 1;
        for (d in 2...var237) {
            var238 = (switch (arg0) { case __ClosureCtx_12073.Ctx(__param, _): __param; });
            cx3 = var238.cx;
            cx = var238.cx - d * shockDir;
            if ((switch (arg0) { case __ClosureCtx_12073.Ctx(__param, _): __param; })._level == null) {
                var243 = null;
            } else {
                var243 = (switch (arg0) { case __ClosureCtx_12073.Ctx(__param, _): __param; })._level.map;
            }
            var246 = (switch (arg0) { case __ClosureCtx_12073.Ctx(__param, _): __param; });
            cy5 = var246.cy;
            var249 = var246.cy + 1;
            if (cx < 0 || cx >= var243.wid || var249 < 0 || var249 >= var243.hei || var243.collisions[cx + var249 * var243.wid] & 1 != 0) {
                if ((switch (arg0) { case __ClosureCtx_12073.Ctx(__param, _): __param; })._level == null) {
                    var269 = null;
                } else {
                    var269 = (switch (arg0) { case __ClosureCtx_12073.Ctx(__param, _): __param; })._level.map;
                }
                cy6 = (switch (arg0) { case __ClosureCtx_12073.Ctx(__param, _): __param; }).cy;
                var289 = cx < 0 || cx >= var269.wid || cy6 < 0 || cy6 >= var269.hei || var269.collisions[cx + cy6 * var269.wid] & 1 != 0;
            } else {
                var289 = true;
            }
            if (var289) {
                break;
            }
            delay = (d - frameOneShockWavesDist) * 0.05;
            if (delay < 0.0) {
                delay = 0.0;
            }
            infDelayer2 = inf.delayer;
            var295 = (switch (arg0) { case __ClosureCtx_12073.Ctx(_, __param): __param; });
            var296 = cx;
            var301 = (switch (arg0) { case __ClosureCtx_12073.Ctx(__param, _): __param; });
            var302 = var301._level;
            map3 = var301._level.map;
            var304 = (switch (arg0) { case __ClosureCtx_12073.Ctx(__param, _): __param; });
            cy7 = var304.cy;
            infDelayer2.addS(null, () -> __anon_27112(__ClosureCtx_12071.Ctx(var295, (var296 + 0.5) * 24.0, (map3.getGroundY(cx, var304.cy) + 1) * 24)), delay);
        }
    }

    public static function __anon_27111(f: __ClosureCtx_12071): Void {
        (switch (f) { case __ClosureCtx_12071.Ctx(__param, _, _): __param; })((switch (f) { case __ClosureCtx_12071.Ctx(_, __param, _): __param; }), (switch (f) { case __ClosureCtx_12071.Ctx(_, _, __param): __param; }));
    }

    public static function __anon_27112(f: __ClosureCtx_12071): Void {
        (switch (f) { case __ClosureCtx_12071.Ctx(__param, _, _): __param; })((switch (f) { case __ClosureCtx_12071.Ctx(_, __param, _): __param; }), (switch (f) { case __ClosureCtx_12071.Ctx(_, _, __param): __param; }));
    }

    public static function __anon_27143(): Void {
    }

    public static function __anon_27145(): Void {
    }

    public static function __anon_27154(): Void {
    }

    public static function __anon_27155(): Void {
    }

    public static function __anon_27165(): Void {
    }

    public static function __anon_27172(arg0: Viewport, var1: Dynamic): Void {
        arg0.set_zoom(cast(var1, Float));
    }

    public static function __anon_27178(gc: __ClosureCtx_12091): Void {
        (switch (gc) { case __ClosureCtx_12091.Ctx(_, __param): __param; }).spr.get_anim().play("death", null, null).onEnd(() -> (switch (gc) { case __ClosureCtx_12091.Ctx(__param, _): __param; }).cm.signal("deathAnim")).stopOnLastFrame();
    }

    public static function __anon_27180(): Void {
    }

    public static function __anon_27181(gc: __ClosureCtx_12091): Void {
        (switch (gc) { case __ClosureCtx_12091.Ctx(__param, _): __param; }).cm.__addParallel(() -> (switch (gc) { case __ClosureCtx_12091.Ctx(_, __param): __param; })._level.viewport.shakeS(0.1, 1.1, 3.0), 1600, null);
    }

    public static function __anon_27183(gc: __ClosureCtx_12091): Void {
        (switch (gc) { case __ClosureCtx_12091.Ctx(__param, _): __param; }).cm.__addParallel(() -> (switch (gc) { case __ClosureCtx_12091.Ctx(_, __param): __param; })._level.lAudio.playEventAt((cast hxd.Res.get_loader().loadCache("sfx/enm/stomp_floorbreak.wav", hxd.res.Sound) : hxd.res.Sound), ((switch (gc) { case __ClosureCtx_12091.Ctx(_, __param): __param; }).cx + (switch (gc) { case __ClosureCtx_12091.Ctx(_, __param): __param; }).xr) * 24.0, ((switch (gc) { case __ClosureCtx_12091.Ctx(_, __param): __param; }).cy + (switch (gc) { case __ClosureCtx_12091.Ctx(_, __param): __param; }).yr) * 24.0 - (switch (gc) { case __ClosureCtx_12091.Ctx(_, __param): __param; }).hei * 0.5, null, null, null), 1600, null);
    }

    public static function __anon_27187(): Void {
    }

    public static function __anon_27188(gc: __ClosureCtx_12091): Void {
        (switch (gc) { case __ClosureCtx_12091.Ctx(__param, _): __param; }).cm.__addParallel(() -> (switch (gc) { case __ClosureCtx_12091.Ctx(_, __param): __param; })._level.viewport.shakeS(0.1, 1.1, 3.0), 1600, null);
    }

    public static function __anon_27190(gc: __ClosureCtx_12091): Void {
        (switch (gc) { case __ClosureCtx_12091.Ctx(__param, _): __param; }).cm.__addParallel(() -> (switch (gc) { case __ClosureCtx_12091.Ctx(_, __param): __param; })._level.lAudio.playEventAt((cast hxd.Res.get_loader().loadCache("sfx/enm/stomp_floorbreak.wav", hxd.res.Sound) : hxd.res.Sound), ((switch (gc) { case __ClosureCtx_12091.Ctx(_, __param): __param; }).cx + (switch (gc) { case __ClosureCtx_12091.Ctx(_, __param): __param; }).xr) * 24.0, ((switch (gc) { case __ClosureCtx_12091.Ctx(_, __param): __param; }).cy + (switch (gc) { case __ClosureCtx_12091.Ctx(_, __param): __param; }).yr) * 24.0 - (switch (gc) { case __ClosureCtx_12091.Ctx(_, __param): __param; }).hei * 0.5, null, null, null), 1600, null);
    }

    public static function __anon_27192(): Void {
    }
}

class AmazonSurvivalChain extends tool.Chain {
    public function new() {
        super(Assets.gameElements, null, false, null);
    }

    public override function createSegment(_lastsegmentLenght: Null<Int>): tool.Chain.ChainSegment {
        return new tool.Chain.ChainSegment(this, this.segmentLength, this.lib, "servanteChain");
    }
}
