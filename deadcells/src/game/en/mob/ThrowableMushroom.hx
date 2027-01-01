// This file has been completely decompiled.
package en.mob;

import level.LevelMap;
import level.LevelTypes.SpotFlags;
import level.Platform;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.SpriteLib;
import ui.LifeBar;

class NunchuckThrowableMushroom extends en.mob.ThrowableMushroom {
    @:generated public static function create(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int): en.mob.ThrowableMushroom.NunchuckThrowableMushroom {
        var e: en.mob.ThrowableMushroom.NunchuckThrowableMushroom = new en.mob.ThrowableMushroom.NunchuckThrowableMushroom(lvl, x, y, dmgTier, lifeTier);
        e.init();
        return e;
    }

    public function new(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int) {
        super(lvl, x, y, dmgTier, lifeTier);
        super.lockAiS(99999.0);
        super.setAffectS(5, 99999.0);
        this.dir = -1;
    }

    @:generated public static var __eclids: Array<Int> = [59492, 55332, 32068, 38538];

    public function onCineEnd(): Void {
        super.unlockAi();
        super.removeAllAffects(5);
    }

    public override function dropLoot(): Void {
        super.dropLoot();
        var user: User = this.getUser();
        var hasRevealedItem: Bool = user.itemMeta.hasRevealedItem("Bobby");
        if (!hasRevealedItem) {
            var user2: User = this.getUser();
            user2.itemMeta.unlockItem("Bobby");
            var user3: User = this.getUser();
            user3.itemMeta.unlockItem("BobbyFlame");
            var r: String = Cdb.getBlueprintRarity("Bobby");
            this._level.game.log.blueprint("Bobby", r, true, false);
            this.delayer.addS(null, () -> this._level.game.log.head("BobbyFlame"), 2.0);
            this._level.viewport.shakeS(0.4, 0.4, 0.6);
            Boot.ME.slowMo(1.5, 0.4, true, null);
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.ThrowableMushroom.NunchuckThrowableMushroom.__eclids;
    }
}

class ThrowableMushroom extends en.Mob {
    public static function create(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int): en.mob.ThrowableMushroom {
        var e: en.mob.ThrowableMushroom = new en.mob.ThrowableMushroom(lvl, x, y, dmgTier, lifeTier);
        tool.EntityHelper.EntityInit.spawn(e);
    }

    public static var __eclids: Array<Int> = [55332, 32068, 38538];

    public var hidingSkill: tool.skill.OldMobSkill;
    public var hidingSkillInf: Data.Mob_skill;
    public var chargingSkill: tool.skill.OldMobSkill;
    public var chargingSkillInf: Data.Mob_skill;
    public var gotoLaurelSkill: tool.skill.OldMobSkill;
    public var gotoLaurelSkillInf: Data.Mob_skill;
    public var landExplosionSkill: tool.skill.OldMobSkill;
    public var chargingDir: Int;
    public var chargingCX: Int;
    public var chargingCY: Int;
    public var gardener: en.mob.boss.GardenerBoss;
    public var laurelCalling: en.mob.Pitcher;
    public var inHand: Bool;
    public var launching: Bool;
    public var fromBoss: Bool;
    public var oneChargeYet: Bool = false;

    public function new(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int) {
        super(lvl, x, y, "ThrowableMushroom", dmgTier, lifeTier);
        this.hei = 24.0;
        this.radius = 16.32;
    }

    public override function initGfx(): Void {
        super.initGfx();
        var lib: SpriteLib = Assets.lib.get("atlas/Hardy.atlas");
        super.initSprite(lib, null, 0.5, 0.5, null, true, null, ImageExtender.toNormalMap(hxd.Res.atlas.Hardy0_n));
        this.spr.get_anim().registerStateAnim("fall", 11, null, function(): Bool {
        var flag: Bool = this._level != null && this.getLevelMap() != null && (this.getLevelMap().hasColl(this.cx, this.cy + 1) && this.yr >= this.getLevelMap().getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && ({ var slopeMap: LevelMap = this.getLevelMap(); var slopeX: Int = this.cx; var slopeY: Int = this.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
        if (!flag) {
            return !(this.collisionMode == CollisionMode.Ladder || this.collisionMode == CollisionMode.WallGrab);
        }
        return false;
    });
        this.spr.get_anim().registerStateAnim("stun", 10, null, function(): Bool {
        var frames: Float;
        var flag3: Bool;
        if (this.cd.has("drifting")) {
            frames = this.cd.getF("drifting");
            flag3 = frames / this.cd.baseFps > 0.15;
        } else {
            flag3 = false;
        }
        if (!flag3) {
            var affect = this.affects[8];
            return affect.length > 0 && this.getHighestAffectDurationS(8) > 0.15;
        }
        return true;
    });
        this.spr.get_anim().registerStateAnim("land", 9, null, function(): Bool {
        var flag: Bool = this._level != null && this.getLevelMap() != null && (this.getLevelMap().hasColl(this.cx, this.cy + 1) && this.yr >= this.getLevelMap().getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && ({ var slopeMap: LevelMap = this.getLevelMap(); var slopeX: Int = this.cx; var slopeY: Int = this.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
        if (flag) {
            return this.cd.has("land");
        }
        return false;
    });
        this.spr.get_anim().registerStateAnim("charge", 5, 1.5, () -> this.cd.has("charging"));
        if (!this.fromBoss) {
            this.spr.get_anim().registerStateAnim("shield2", 3, null, () -> this.cd.has("hiding"));
        }
        this.spr.get_anim().registerStateAnim("run", 2, 1.1, () -> this.isWalking() && this.laurelCalling != null);
        this.spr.get_anim().registerStateAnim("walk", 1, 1.1, function(): Bool {
        if (this.isWalking()) {
            return !this.cd.has("hiding");
        }
        return false;
    });
        this.spr.get_anim().registerStateAnim("idle", 0, null, null);
        this.spr.get_anim().registerTransition("land", "idle", "rise", null, null, null);
        this.spr.get_anim().registerTransition("stun", "idle", "stunIdle", null, null, null);
        this.spr.get_anim().registerTransition("idle", "jumpLoad", "idleJumpLoad", cast 1, null, null);
        if (!this.fromBoss) {
            this.spr.get_anim().registerTransition("shield2", "idle", "shield3", null, null, null);
        }
    }

    public override function initSkills(): Void {
        super.initSkills();
        this.hidingSkillInf = super.getOldSkillInfos("hide");
        this.hidingSkill = super.createOldMobSkill(this.hidingSkillInf);
        this.hidingSkill.addFrontRect(this.hidingSkillInf.radius, 4.0, null, null, null);
        this.hidingSkill.canUse = function(): Bool {
        if (!this.fromBoss && this.laurelCalling == null && !this.launching && !this.cd.has("charging") && !this.cd.has("hiding") && !this.cd.has("chargeAsap")) {
            return this.targetSeesMe();
        }
        return false;
    };
        this.hidingSkill.dynOnChargeStart = function() {
        this._level.fx.wakeUp(this, 12303359);
        this.spr.get_anim().play(this.hidingSkillInf.chargeAnim, null, null).setSpeed(cast(this.hidingSkillInf.chargeAnimSpd, Float)).stopOnLastFrame();
        this.hidingSkill.playChargeSfx(null, null);
    };
        this.hidingSkill.dynOnChargeComplete = function() {
        this.hidingSkill.playReleaseSfx(null, null);
        this.startHiding();
    };
        this.chargingSkillInf = super.getOldSkillInfos("charge");
        this.chargingSkill = super.createOldMobSkill(this.chargingSkillInf);
        this.chargingSkill.addFrontRect(this.chargingSkillInf.radius, 4.0, null, null, null);
        this.chargingSkill.lockControlsAfterUseS = 0.0;
        this.chargingSkill.canUse = function(): Bool {
        if (this.laurelCalling == null && !this.launching && !this.cd.has("charging") && !this.cd.has("hiding") && this.get_pf() != null) {
            return this.isOnSamePf(this.aTarget);
        }
        return false;
    };
        this.chargingSkill.dynOnChargeStart = function() {
        var dir: Int;
        var left: Int;
        var arg0Cd: tool.Cooldown = this.cd;
        arg0Cd.unset("chargeAsap");
        this.spr.get_anim().play(this.chargingSkillInf.chargeAnim, null, null).setSpeed(cast(this.chargingSkillInf.chargeAnimSpd, Float)).stopOnLastFrame();
        var arg0ATarget: Entity = this.aTarget;
        if (arg0ATarget == null) {
            dir = this.dir;
        } else {
            dir = ((arg0ATarget.cx + arg0ATarget.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
        }
        this.chargingDir = dir;
        this.dir = this.chargingDir;
        var pf: Platform = this.get_pf();
        if (this.dir == -1) {
            left = pf.left;
        } else {
            left = pf.left + pf.wid - 1;
        }
        this.chargingCX = left;
        this.chargingCY = this.get_pf().walkY;
        this.chargingSkill.playChargeSfx(null, null);
        this._level.fx.wakeUp(this);
    };
        this.chargingSkill.dynOnChargeComplete = function() {
        var arg0Cd: tool.Cooldown = this.cd;
        arg0Cd.setF("charging", 99999.0 * this.cd.baseFps, false);
        this._level.fx.landDirt((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0);
        this.spr.get_anim().stopWithStateAnims();
        this.chargingSkill.playReleaseSfx(1.0, () -> this.cd.has("charging"), true, 0.1, null);
        this.chargingSkill.startCooldown(null);
    };
        this.gotoLaurelSkillInf = super.getOldSkillInfos("gotoLaurel");
        this.gotoLaurelSkill = super.createOldMobSkill(this.gotoLaurelSkillInf);
        this.gotoLaurelSkill.dynOnCharging = function(_arg: Float) {
        var flag: Bool;
        if (this.laurelCalling != null) {
            var arg0LaurelCalling: en.mob.Pitcher = this.laurelCalling;
            flag = !(arg0LaurelCalling.life > 0 && !arg0LaurelCalling.destroyed);
        } else {
            flag = true;
        }
        if (flag || this.laurelCalling.get_pf() != this.get_pf()) {
            this.gotoLaurelSkill.interrupt();
        }
        this.lookAt(this.laurelCalling);
    };
        this.gotoLaurelSkill.dynOnChargeComplete = function() {
        var flag2: Bool;
        if (this.laurelCalling != null) {
            var arg0LaurelCalling: en.mob.Pitcher = this.laurelCalling;
            flag2 = !(arg0LaurelCalling.life > 0 && !arg0LaurelCalling.destroyed);
        } else {
            flag2 = true;
        }
        if (!flag2 && this.laurelCalling.get_pf() == this.get_pf()) {
            this.gotoLaurelSkill.playReleaseSfx(null, null);
            this.move.goto(this.laurelCalling.cx, this.laurelCalling.cy);
            return;
        }
        this.gotoLaurelSkill.interrupt();
    };
        var landExplosionSkillInf: Data.Mob_skill = super.getOldSkillInfos("landExplosion");
        this.landExplosionSkill = super.createOldMobSkill(landExplosionSkillInf);
    }

    public override function canUseAggressiveTeleport(): Bool {
        if (!this.cd.has("charging") && this.laurelCalling == null) {
            return super.canUseAggressiveTeleport();
        }
        return false;
    }

    public override function inDetectArea(e: Entity): Bool {
        var d: Float = cast Const.value0("DetectRange");
        var flag: Bool;
        if (e.cy >= this.cy - 2 && this.cy + 1 >= e.cy) {
            var dist: Float;
            if (e == null) {
                dist = 99999.0;
            } else {
                var distSq: Float;
                if (e == null) {
                    distSq = 99999.0;
                } else {
                    var roundtripScale:Float = 0.020833333333333332;
                    var dx: Float = this.cx + this.xr - (e.cx + e.xr);
                    var centerY: Float = this.cy + this.yr - roundtripScale * this.hei - (e.cy + e.yr - roundtripScale * e.hei);
                    distSq = dx * dx + centerY * centerY;
                }
                dist = Math.sqrt(distSq);
            }
            flag = dist <= d;
        } else {
            flag = false;
        }
        var flag2: Bool;
        if (flag) {
            flag2 = this.sightCheck(e, true);
        } else {
            flag2 = false;
        }
        var levelMap14: LevelMap;
        if (flag2) {
            levelMap14 = this.getLevelMap();
        } else {
            return false;
        }
        var eCx2: Int = e.cx;
        var eCy2: Int = e.cy;
        return !(levelMap14.hasColl(eCx2, eCy2));
    }

    public override function onTouch(e: Entity): Void {
        super.onTouch(e);
        if (this.cd.has("charging") && e._targetable && super.isOpponent(e)) {
            var dir: Int = (e == null ? this.dir : ((e.cx + e.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1));
            if (dir == this.dir) {
                this.chargingSkill.playHitSfx(null, null);
                var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMobAndHit(this, this.chargingSkillInf.power, null, e);
                this._level.fx.playEnmAnim("fxPetHardyCharge/fxPetHardyCharge", (this.cx + this.xr) * 24.0 + this.dir * 24 * 1.0, (this.cy + this.yr) * 24.0, this.dir, 1.0, null, null);
                if (a.isSuccess()) {
                    e.bump(cast(this.chargingSkillInf.props.x, Float) * this.dir, cast(this.chargingSkillInf.props.y, Float), null);
                }
                this.stopCharging();
            }
        }
    }

    public override function onDamage(a: tool.atk.AttackData): Void {
        super.onDamage(a);
    }

    public override function setAffectS(x: Int, sec: Float, v: Float = 0.0, ignoreResist: Null<Bool> = false): Void {
        super.setAffectS(x, sec, v, ignoreResist);
        if (sec > 0.0) {
            switch (x) {
                case 8, 15, 16, 23:
                default:
                    return;
            }
            this.stopCharging();
        }
    }

    public override function applyAttackResult(a: tool.atk.AttackData): Void {
        super.applyAttackResult(a);
        if (a.hitResult == HitResult.Block) {
            if (!this.cd.hasSetS("blockedFx", 0.2, false)) {
                var aSource: Entity = a.source;
                var fx2: Fx = this._level.fx;
                fx2.hitLines((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, (aSource == null ? this.dir : ((aSource.cx + aSource.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1)), 16777215, null);
            }
            if (this.fromBoss) {
                this.chargingSkill.interrupt();
                this.landExplosion();
            }
            if (!a.hasTag(18) && (a.source == null || !Std.is(a.source, en.Hero) || a.carrier != null || a.hasTag(14) || a.hasTag(29))) {
                if (!this.elite) {
                    super.lockAiS(0.5);
                }
            } else {
                var value: Null<Float> = 0.1;
                if (value == null) {
                    value = 0.35;
                }
                this._level.fx.customMask(2142719, cast(value, Float), 0.04, 0.1, 0.15000000000000002, null);
                a.source.bump(-a.source.dir * 0.1, -0.3, null);
                a.source.setAffectS(8, 0.25);
            }
        }
    }

    public function isOnSamePf(aTarget: Entity): Bool {
        if (aTarget == null) {
            return false;
        }
        if (aTarget.get_pf() == super.get_pf()) {
            return true;
        }
        var xmin: Int;
        if (aTarget.cy == this.cy) {
            var cx3: Int = this.cx;
            var aTargetCx2: Int = aTarget.cx;
            if (cx3 < aTargetCx2) {
                xmin = cx3;
            } else {
                xmin = aTargetCx2;
            }
        } else {
            return false;
        }
        var cx2: Int = this.cx;
        var aTargetCx: Int = aTarget.cx;
        var xmax: Int = (aTargetCx < cx2 ? cx2 : aTargetCx);
        for (x in xmin...xmax) {
            var levelMap: LevelMap = this._level.map;
            var cy2: Int = this.cy;
            var flag: Bool;
            if (!(levelMap.hasColl(x, cy2))) {
                var levelMap: LevelMap = this._level.map;
                var belowCy: Int = this.cy + 1;
                flag = !(levelMap.hasColl(x, belowCy));
            } else {
                flag = true;
            }
            if (flag) {
                return false;
            }
        }
        return true;
    }

    public function targetSeesMe(): Bool {
        var isPositionEmptyWithoutOneWay: ((Int, Int) -> Bool);
        var n49: Int;
        var aTarget4: Entity;
        var dist: Float;
        var distSq: Float;
        var dx: Float;
        var centerY: Float;
        var flag: Bool;
        flag = this.aTarget.sightCheck(this, true);
        if (flag) {
            var aTarget3: Entity = this.aTarget;
            n49 = ((this.cx + this.xr) * 24.0 < (aTarget3.cx + aTarget3.xr) * 24.0 ? -1 : 1);
        } else {
            return false;
        }
        if (n49 != this.aTarget.dir) {
            if (!this.cd.has("charging")) {
                aTarget4 = this.aTarget;
                if (aTarget4 == null) {
                    dist = 99999.0;
                } else {
                    if (aTarget4 == null) {
                        distSq = 99999.0;
                    } else {
                        dx = this.cx + this.xr - (aTarget4.cx + aTarget4.xr);
                        centerY = this.cy + this.yr - 0.020833333333333332 * this.hei - (aTarget4.cy + aTarget4.yr - 0.020833333333333332 * aTarget4.hei);
                        distSq = dx * dx + centerY * centerY;
                    }
                    dist = Math.sqrt(distSq);
                }
            } else {
                return false;
            }
            return dist <= cast(this.infos.props.near, Float);
        }
        return true;
    }

    public override function behaviourAi(): Void {
        if (this.launching) {
            return;
        }
        if (this.laurelCalling != null) {
            var laurelCalling: en.mob.Pitcher = this.laurelCalling;
            if (laurelCalling.life > 0 && !laurelCalling.destroyed && this.laurelCalling.tHardy == this && this.laurelCalling.get_pf() == super.get_pf() && this.move.goto(this.laurelCalling.cx, this.laurelCalling.cy)) {
                return;
            }
            this.laurelCalling = null;
            this.finishedLaunchAt(this.cx, this.cy, false, null);
        }
        var seeTarget: Bool = this.aTarget != null && this.inDetectArea(this.aTarget) && this.aTarget.canBeDetected();
        var flag: Bool;
        if (seeTarget) {
            flag = this.aTarget.sightCheck(this, true);
        } else {
            flag = false;
        }
        var targetSeeMe: Bool;
        if (flag) {
            var aTarget3: Entity = this.aTarget;
            if (((aTarget3.cx + aTarget3.xr) * 24.0 > (this.cx + this.xr) * 24.0 ? -1 : 1) != this.aTarget.dir) {
                if (!this.cd.has("charging")) {
                    var aTarget4: Entity = this.aTarget;
                    var dist: Float;
                    if (aTarget4 == null) {
                        dist = 99999.0;
                    } else {
                        var distSq: Float;
                        if (aTarget4 == null) {
                            distSq = 99999.0;
                        } else {
                            var roundtripScale:Float = 0.020833333333333332;
                            var dx: Float = this.cx + this.xr - (aTarget4.cx + aTarget4.xr);
                            var centerY: Float = this.cy + this.yr - roundtripScale * this.hei - (aTarget4.cy + aTarget4.yr - roundtripScale * aTarget4.hei);
                            distSq = dx * dx + centerY * centerY;
                        }
                        dist = Math.sqrt(distSq);
                    }
                    targetSeeMe = dist <= cast(this.infos.props.near, Float);
                } else {
                    targetSeeMe = false;
                }
            } else {
                targetSeeMe = true;
            }
        } else {
            targetSeeMe = false;
        }
        if (this.cd.has("charging")) {
            var flag15: Bool;
            if (seeTarget) {
                var aTarget5: Entity = this.aTarget;
                var dir: Int;
                dir = this.dir;
                var dir3: Int = (aTarget5 == null ? this.dir : ((this.cx + this.xr) * 24.0 > (aTarget5.cx + aTarget5.xr) * 24.0 ? -1 : 1));
                flag15 = dir == dir3;
            } else {
                flag15 = false;
            }
            if (flag15) {
                var cd2: tool.Cooldown = this.cd;
                cd2.setF("charging", cast(this.chargingSkillInf.props.duration, Float) * this.cd.baseFps, false);
            }
        } else {
            if (this.cd.has("hiding") || this.fromBoss) {
                if (seeTarget && targetSeeMe) {
                    if (this.cd.has("cancelHide")) {
                        var cd4: tool.Cooldown = this.cd;
                        cd4.unset("cancelHide");
                    }
                } else {
                    var cd3: tool.Cooldown = this.cd;
                    var frames: Float = cast(this.hidingSkillInf.props.duration, Float) * this.cd.baseFps;
                    if (!cd3.has("cancelHide")) {
                        cd3.setF("cancelHide", frames, false);
                    }
                }
                if (this.aTarget != null) {
                    super.lookAtDelayed(this.aTarget);
                }
            } else {
                super.behaviourAi();
            }
        }
    }

    public override function getMoveSpeedMul(): Float {
        var moveSpeedMul: Float = super.getMoveSpeedMul();
        var speed: Null<Float>;
        if (!this.cd.has("hiding") && (this.spr.groupName == null || this.spr.groupName.length < 7 || this.spr.groupName.substr(0, 6) != "shield")) {
            if (this.cd.has("charging")) {
                speed = this.chargingSkillInf.props.speed;
            } else {
                if (this.laurelCalling != null) {
                    speed = this.gotoLaurelSkillInf.props.speed;
                } else {
                    speed = cast 1;
                }
            }
        } else {
            speed = cast 0;
        }
        return moveSpeedMul * cast(speed, Float);
    }

    public override function canBeRevealedBy(h: en.Hero): Bool {
        return false;
    }

    public function startHiding(): Void {
        var cd2: tool.Cooldown = this.cd;
        cd2.setF("hiding", 99999.0 * this.cd.baseFps, false);
        this.spr.get_anim().stopWithStateAnims();
        this.setAffectS(96, 99999.0, Std.int((this.brutalityTier + this.survivalTier + this.tacticTier) / 3.0), null);
        this.setAffectS(97, 99999.0, Std.int((this.brutalityTier + this.survivalTier + this.tacticTier) / 3.0), null);
        this.bumpResistance = 99999.0;
    }

    public function stopHiding(): Void {
        if (this.life <= 0 || this.destroyed) {
            return;
        }
        this.hidingSkill.interrupt();
        if (this.cd.has("hiding")) {
            super.lockAiS(this.hidingSkillInf.lockAiAfter);
        }
        var cd2: tool.Cooldown = this.cd;
        cd2.unset("hiding");
        super.removeAllAffects(96);
        super.removeAllAffects(97);
        this.bumpResistance = cast(this.infos.props.bumpResistance, Float);
        this.hidingSkill.startCooldown(null);
    }

    public function stopCharging(fromWall: Bool = false): Void {
        if (this.life <= 0 || this.destroyed) {
            return;
        }
        if (this.cd.has("charging")) {
            this._level.fx.driftDirtAndSmoke((this.cx + this.xr) * 24.0 + this.dir * 0 * 5, (this.cy + this.yr) * 24.0, this.dir);
            this._level.fx.driftDirtAndSmoke((this.cx + this.xr) * 24.0 + this.dir * 5, (this.cy + this.yr) * 24.0, this.dir);
            this._level.fx.driftDirtAndSmoke((this.cx + this.xr) * 24.0 + this.dir * 2 * 5, (this.cy + this.yr) * 24.0, this.dir);
            this._level.fx.driftDirtAndSmoke((this.cx + this.xr) * 24.0 + this.dir * 3 * 5, (this.cy + this.yr) * 24.0, this.dir);
        }
        if (this.cd.has("charging")) {
            super.lockAiS(this.chargingSkillInf.lockAiAfter);
            var cd2: tool.Cooldown = this.cd;
            cd2.setF("drifting", this.chargingSkillInf.lockAiAfter * this.cd.baseFps, false);
        }
        if (this.fromBoss && fromWall) {
            this.bumpIntoTheAir();
        }
        var cd3: tool.Cooldown = this.cd;
        cd3.unset("charging");
        this.chargingSkill.interrupt();
        this.chargingSkill.startCooldown(null);
        this.hidingSkill.startCooldown(null);
    }

    public function bumpIntoTheAir(): Void {
        this.chargingSkill.interrupt();
        var cd2: tool.Cooldown = this.cd;
        cd2.setF("cantControlMob", 1.2 * this.cd.baseFps, false);
        super.bump(-0.9 * this.chargingDir, -0.9, null);
    }

    public override function onCooldownEnd(k: String, subIndex: Int): Void {
        super.onCooldownEnd(k, subIndex);
        if (k == "charging" && !(0.0 < this.chargingSkill.chargeF)) {
            this.stopCharging();
        } else {
            if (k == "cancelHide") {
                this.stopHiding();
            }
        }
    }

    public override function canApplyRepelling(): Bool {
        if (!this.cd.has("charging") && !this.launching) {
            return super.canApplyRepelling();
        }
        return false;
    }

    public function laurelCalled(l: en.mob.Pitcher): Void {
        var dir: Int = (l == null ? this.dir : ((l.cx + l.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1));
        this.dir = dir;
        this._level.fx.wakeUp(this);
        this.hidingSkill.interrupt();
        this.chargingSkill.interrupt();
        this.stopCharging();
        this.stopHiding();
        this.laurelCalling = l;
        super.queueAttack(this.gotoLaurelSkill, false, null);
    }

    public function prepareForLaunch(): Void {
        super.hide(0.0);
        this.inHand = true;
        var lifeBar: LifeBar = this.lifeBar;
        lifeBar.visible = false;
        lifeBar.outline.visible = lifeBar.lastMax.visible = lifeBar.bar.visible = lifeBar.bg.visible = lifeBar.visible;
        for (line in lifeBar.lines) {
            line.visible = lifeBar.visible;
        }
        var cd2: tool.Cooldown = this.cd;
        cd2.unset("hiding");
        super.removeAllAffects(23);
        super.removeAllAffects(96);
        super.removeAllAffects(97);
        this.setAffectS(5, 99999.0);
    }

    public function startLaunch(): Void {
        this.launching = true;
    }

    public function finishedLaunchAt(cx: Int, cy: Int, succesful: Bool, target: Entity): Void {
        if (this.life <= 0 || this.destroyed || !this.launching && !this.inHand) {
            return;
        }
        super.setPosCase(cx, cy, null, null);
        this.launching = false;
        this.inHand = false;
        this.laurelCalling = null;
        this.hidden = false;
        super.enableRepelling();
        this.visible = true;
        if (this.lifeBar != null) {
            var lifeBar: LifeBar = this.lifeBar;
            lifeBar.visible = false;
            lifeBar.outline.visible = lifeBar.lastMax.visible = lifeBar.bar.visible = lifeBar.bg.visible = lifeBar.visible;
            for (line in lifeBar.lines) {
                line.visible = lifeBar.visible;
            }
        }
        super.removeAllAffects(5);
        if (target != null) {
            var dir: Int = (target == null ? this.dir : ((target.cx + target.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1));
            this.dir = dir;
        }
        if (succesful) {
            this.landExplosion();
            var cd2: tool.Cooldown = this.cd;
            cd2.setF("22", 2.0 * this.cd.baseFps, false);
        }
    }

    public function landExplosion(): Void {
        var inf: Data.Mob_skill = super.getOldSkillInfos("landExplosion");
        var r: Float = inf.radius;
        this._level.fx.minorDeflagration((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, r * 24.0, 16711680, null);
        this._level.viewport.shakeS(0.15, 0.25, 0.25);
        this.landExplosionSkill.playChargeSfx(null, null);
        var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(this, inf.power, null);
        var e: tool.Team.TeamIterator;
        if (this._team == null) {
            e = null;
        } else {
            var team: tool.Team = this._team;
            e = team.opponentsIterator.reset(team);
        }
        while (e.hasNext()) {
            var e2: Entity = e.next();
            var dist: Float;
            if (e2 == null) {
                dist = 99999.0;
            } else {
                var distSq: Float;
                if (e2 == null) {
                    distSq = 99999.0;
                } else {
                    var dx: Float = this.cx + this.xr - (e2.cx + e2.xr);
                    var centerY: Float = this.cy + this.yr - 0.020833333333333332 * this.hei - (e2.cy + e2.yr - 0.020833333333333332 * e2.hei);
                    distSq = dx * dx + centerY * centerY;
                }
                dist = Math.sqrt(distSq);
            }
            if (r >= dist) {
                tool.atk.AttackUtils.hit(a, e2);
            }
        }
        for (entity in this._level.listCurrentQuadElements) {
            var dist: Float;
            if (entity == null) {
                dist = 99999.0;
            } else {
                var distSq: Float;
                if (entity == null) {
                    distSq = 99999.0;
                } else {
                    var dx: Float = this.cx + this.xr - (entity.cx + entity.xr);
                    var centerY: Float = this.cy + this.yr - 0.020833333333333332 * this.hei - (entity.cy + entity.yr - 0.020833333333333332 * entity.hei);
                    distSq = dx * dx + centerY * centerY;
                }
                dist = Math.sqrt(distSq);
            }
            if (dist < inf.radius) {
                tool.atk.AttackUtils.createFromMobAndHit(this, inf.power, null, entity);
            }
        }
        if (this.fromBoss) {
            super.kill();
        }
    }

    public override function fixedUpdate(): Void {
        if (this.cd.has("charging")) {
            this.dir = this.chargingDir;
            if (!this.cd.has("cantControlMob")) {
                this.dx += this.chargingDir * cast(this.chargingSkillInf.props.speed, Float);
            }
            var inRange: Bool;
            if (super.get_pf() != null) {
                var dir: Int;
                dir = this.dir;
                var absDiff: Float;
                if (super.get_pf() == null) {
                    absDiff = 0.0;
                } else {
                    var cellX: Float = this.cx + this.xr;
                    var left: Int;
                    if (dir == -1) {
                        left = super.get_pf().left;
                    } else {
                        var pf: Platform = super.get_pf();
                        left = pf.left + pf.wid - 1 + 1;
                    }
                    var diff: Float = cellX - left;
                    absDiff = (diff < 0.0 ? -diff : diff);
                }
                inRange = absDiff <= 1.5;
            } else {
                inRange = false;
            }
            var noColl: Bool;
            if (inRange) {
                var pf2: Platform = super.get_pf();
                if (this.dir == -1) {
                    var lMap2: LevelMap = pf2.lMap;
                    var prevLeft: Int = pf2.left - 1;
                    var walkY2: Int = pf2.walkY;
                    if (!(lMap2.hasColl(prevLeft, walkY2))) {
                        var lMap3: LevelMap = pf2.lMap;
                        var prevLeft: Int = pf2.left - 1;
                        var belowWalkY: Int = pf2.walkY + 1;
                        noColl = !(lMap3.hasColl(prevLeft, belowWalkY));
                    } else {
                        noColl = false;
                    }
                } else {
                    var lMap4: LevelMap = pf2.lMap;
                    var cx: Int = pf2.left + pf2.wid - 1 + 1;
                    var walkY3: Int = pf2.walkY;
                    if (!(lMap4.hasColl(cx, walkY3))) {
                        var lMap5: LevelMap = pf2.lMap;
                        var cx: Int = pf2.left + pf2.wid - 1 + 1;
                        var belowWalkY: Int = pf2.walkY + 1;
                        noColl = !(lMap5.hasColl(cx, belowWalkY));
                    } else {
                        noColl = false;
                    }
                }
            } else {
                noColl = false;
            }
            var hasColl: Bool;
            if (!noColl) {
                var levelMap: LevelMap = this._level.map;
                var cx: Int;
                cx = this.cx + this.dir * (this.fromBoss ? 2 : 1);
                var cy2: Int = this.cy;
                hasColl = levelMap.hasColl(cx, cy2);
            } else {
                hasColl = true;
            }
            if (hasColl) {
                this.stopCharging(this.fromBoss);
            }
        }
        super.fixedUpdate();
    }

    public override function postUpdate(): Void {
        if (this.launching) {
            return;
        }
        var anim: AnimManager = this.spr.get_anim();
        var group: String = (!anim.destroyed && anim.stack.length > 0 ? anim.stack[0].group : null);
        if (group == "charge" && !this.cd.hasSetF("chargeFx", 0.1 * this.cd.baseFps, false)) {
            this._level.fx.driftDirtAndSmoke((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, -this.dir);
        }
        super.postUpdate();
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.ThrowableMushroom.__eclids;
    }
}
