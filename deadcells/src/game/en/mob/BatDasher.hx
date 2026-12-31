// This file has been completely decompiled.
package en.mob;

import tool.skill.OldSkill;
import level.LevelMap;

class BatDasher extends en.mob.Bat {
    @:generated public static function create(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int): en.mob.BatDasher {
        var e: en.mob.BatDasher = new en.mob.BatDasher(lvl, x, y, dmgTier, lifeTier);
        e.init();
        return e;
    }

    @:s public var chargeAng: Float;
    @:s public var chargeSpeed: Float;
    @:s public var remainingDist: Float = 0.0;
    @:s public var charging: Bool = false;
    @:s public var side: Int;
    @:s public var fast: Float = 0.75;
    @:s public var slow: Float = 0.35;

    public function new(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int) {
        super(lvl, x, y, this.getKind(), dmgTier, lifeTier);
        var cd2: tool.Cooldown = this.cd;
        cd2._setF(136314880, (2.0 + Math.random()) * cd2.baseFps, false);
    }

    @:generated public static var __eclids: Array<Int> = [34212, 7586, 32068, 38538];

    public function getAnimName(): String {
        return "brigitte";
    }

    public function getKind(): String {
        return "BatDasher";
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.initSprite(Assets.gameElements, this.getAnimName(), 0.5, 0.5, Const.DP_FOREGROUND, true, null, null);
        super.setGlowColor(16744448, 16711680, null, null);
        this.spr.get_anim().registerStateAnim(this.getAnimName() + "Sleep", 1, null, () -> !this.awake);
        this.spr.get_anim().registerStateAnim(this.getAnimName(), 0, 0.5, null);
        super.set_easeSpritePos(true);
    }

    public override function initSkills(): Void {
        super.initSkills();
        this.chargeSpeed = (this.diffLayer >= 1 ? 1.5 : 0.9);
        var inf: Rows.MobSkillRow = super.getOldSkillInfos("charge");
        var atk: tool.skill.OldMobSkill = super.createOldMobSkill(inf);
        atk.addFrontRect(inf.radius, 1.0, cast 1, null, null);
        atk.canUseOn = function(e: Entity): Bool {
        var levelMap: LevelMap;
        if (!this.charging && !this.cd.fastCheck.exists(1711276032)) {
            if (this._level == null) {
                levelMap = null;
            } else {
                levelMap = this._level.map;
            }
        } else {
            return false;
        }
        return !(levelMap.hasColl(this.cx, this.cy));
    };
        atk.dynOnChargeStart = () -> {
        this.cancelVelocities();
        this.move.stop();
        atk.playChargeSfx(null, null);
        return;
    };
        atk.dynOnCharging = (this_) -> {
        var aTarget: Entity;
        var dir: Int;
        this._level.fx.chargeCaster(this, this_, 16711680);
        if (this.shouldDecideAttackAngle(atk)) {
            this.decideChargeAng();
        } else {
            if (((atk.chargeF : Float) > 0.0 ? atk.framesToSec(atk.chargeF) : 0.0) > 0.35) {
                aTarget = this.aTarget;
                dir = ((aTarget == null ? this.dir : ((this.cx + this.xr : Float) * 24.0 > (aTarget.cx + aTarget.xr) * 24.0 ? -1 : 1)) >= 0 ? 1 : -1);
                if (this.onDirChange != null && this.dir != dir) {
                    this.onDirChange(dir);
                }
                @:bypassAccessor this.dir = dir;
            }
        }
        return;
    };
        atk.dynOnChargeComplete = () -> {
        this.charging = true;
        this.remainingDist = 24.0 * cast(inf.props.distance, Float);
        var cd2: tool.Cooldown = this.cd;
        var cd3: tool.Cooldown = this.cd;
        cd2._setF(136314880, (2.0 + Math.random()) * cd3.baseFps, false);
        var aTarget: Entity = this.aTarget;
        this.side = (aTarget == null ? this.dir : ((this.cx + this.xr : Float) * 24.0 > (aTarget.cx + aTarget.xr) * 24.0 ? -1 : 1));
        this.move.stop();
        this.cancelVelocities();
        atk.playReleaseSfx(null, null);
        if (this.diffLayer >= 1) {
            this.cd._setF(2128609280, 1.5 * this.cd.baseFps, false);
        }
        return;
    };
        if (this.diffLayer >= 1) {
            atk.active = false;
        }
        var inf1: Rows.MobSkillRow = super.getOldSkillInfos("multiCharge1");
        var atk1: tool.skill.OldMobSkill = super.createOldMobSkill(inf1);
        atk1.addFrontRect(inf1.radius, 1.0, cast 1, null, null);
        atk1.canUseOn = function(e: Entity): Bool {
        if ((!this.charging && !this.cd.fastCheck.exists(1711276032) ? !((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy)) : false) && !this.cd.fastCheck.exists(2128609280)) {
            return !this.cd.fastCheck.exists(2130706432);
        }
        return false;
    };
        atk1.dynOnChargeStart = () -> {
        this.cancelVelocities();
        this.move.stop();
        atk1.playChargeSfx(null, null);
        return;
    };
        atk1.dynOnCharging = (atk) -> {
        this._level.fx.chargeCaster(this, atk, 16711680);
        if (this.shouldDecideAttackAngle(atk1)) {
            this.decideChargeAng();
        }
        return;
    };
        atk1.dynOnChargeComplete = () -> {
        this.charging = true;
        this.remainingDist = 24.0 * cast(inf1.props.distance, Float);
        var cd2: tool.Cooldown = this.cd;
        var cd3: tool.Cooldown = this.cd;
        cd2._setF(136314880, (2.0 + Math.random()) * cd3.baseFps, false);
        var aTarget: Entity = this.aTarget;
        this.side = (aTarget == null ? this.dir : ((this.cx + this.xr : Float) * 24.0 > (aTarget.cx + aTarget.xr) * 24.0 ? -1 : 1));
        this.move.stop();
        this.cancelVelocities();
        atk1.playReleaseSfx(null, null);
        this.cd._setF(2128609280, 1.5 * this.cd.baseFps, false);
        return;
    };
        if (this.diffLayer == 0) {
            atk1.active = false;
        }
        var inf2: Rows.MobSkillRow = super.getOldSkillInfos("multiCharge2");
        var s: OldSkill = super.createOldSkill(inf2.id, null);
        s.setTimers(inf2.charge, inf2.coolDown, null);
        s.useSoundsFromMob(inf2);
        s.dynOnChargeStart = () -> {
        this.lookAt(this.aTarget);
        this.cancelVelocities();
        this.move.stop();
        s.playChargeSfx(null, null);
        this.decideChargeAng();
        return;
    };
        s.dynOnChargeComplete = () -> {
        this.charging = true;
        this.remainingDist = 24.0 * cast(inf2.props.distance, Float);
        var aTarget: Entity = this.aTarget;
        this.side = (aTarget == null ? this.dir : ((this.cx + this.xr : Float) * 24.0 > (aTarget.cx + aTarget.xr) * 24.0 ? -1 : 1));
        s.playReleaseSfx(null, null);
        this.cd._setF(2130706432, 1.5 * this.cd.baseFps, false);
        return;
    };
        var inf3: Rows.MobSkillRow = super.getOldSkillInfos("multiCharge3");
        var s1: OldSkill = super.createOldSkill(inf3.id, null);
        s1.setTimers(inf3.charge, inf3.coolDown, null);
        s1.useSoundsFromMob(inf3);
        s1.dynOnChargeStart = () -> {
        this.lookAt(this.aTarget);
        this.cancelVelocities();
        this.move.stop();
        s1.playChargeSfx(null, null);
        this.decideChargeAng();
        return;
    };
        s1.dynOnChargeComplete = () -> {
        this.charging = true;
        this.remainingDist = 24.0 * cast(inf3.props.distance, Float);
        var aTarget: Entity = this.aTarget;
        this.side = (aTarget == null ? this.dir : ((this.cx + this.xr : Float) * 24.0 > (aTarget.cx + aTarget.xr) * 24.0 ? -1 : 1));
        s1.playReleaseSfx(null, null);
        return;
    };
    }

    public function decideChargeAng(): Void {
        var flag: Bool;
        if (this.aTarget != null) {
            var aTarget3: Entity = this.aTarget;
            flag = !(aTarget3.life > 0 && !aTarget3.destroyed);
        } else {
            flag = true;
        }
        if (flag) {
            super.interruptSkills();
            return;
        }
        var angRange: Float = (this.diffLayer == 0 ? 0.4 : 1.2);
        var aTarget4: Entity = this.aTarget;
        var dir: Int = (aTarget4 == null ? this.dir : ((aTarget4.cx + aTarget4.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1));
        if (dir == 1) {
            var aTarget2: Entity = this.aTarget;
            var value: Float = (aTarget2 == null ? 0.0 : Math.atan2((aTarget2.cy + aTarget2.yr) * 24.0 - aTarget2.hei * 0.5 - ((this.cy + this.yr) * 24.0 - this.hei * 0.5), (aTarget2.cx + aTarget2.xr) * 24.0 - (this.cx + this.xr) * 24.0));
            var value2: Float = value;
            while (value2 < -3.141592653589793) {
                value2 += 6.283185307179586;
            }
            while (value2 > 3.141592653589793) {
                value2 -= 6.283185307179586;
            }
            var value3: Float = 0.0;
            while (value3 < -3.141592653589793) {
                value3 += 6.283185307179586;
            }
            while (value3 > 3.141592653589793) {
                value3 -= 6.283185307179586;
            }
            var value4: Float = value2 - value3;
            while (value4 < -3.141592653589793) {
                value4 += 6.283185307179586;
            }
            while (value4 > 3.141592653589793) {
                value4 -= 6.283185307179586;
            }
            var value5: Float = -angRange * 0.5;
            var value6: Float = angRange * 0.5;
            var value7: Float;
            if (value4 < value5) {
                value7 = value5;
            } else {
                if (value6 < value4) {
                    value7 = value6;
                } else {
                    value7 = value4;
                }
            }
            this.chargeAng = value7;
        } else {
            var aTarget5: Entity = this.aTarget;
            var value8: Float = (aTarget5 == null ? 0.0 : Math.atan2((aTarget5.cy + aTarget5.yr) * 24.0 - aTarget5.hei * 0.5 - ((this.cy + this.yr) * 24.0 - this.hei * 0.5), (aTarget5.cx + aTarget5.xr) * 24.0 - (this.cx + this.xr) * 24.0));
            var value9: Float = value8;
            while (value9 < -3.141592653589793) {
                value9 += 6.283185307179586;
            }
            while (value9 > 3.141592653589793) {
                value9 -= 6.283185307179586;
            }
            var value10: Float = 3.14;
            while (value10 < -3.141592653589793) {
                value10 += 6.283185307179586;
            }
            while (value10 > 3.141592653589793) {
                value10 -= 6.283185307179586;
            }
            var value11: Float = value9 - value10;
            while (value11 < -3.141592653589793) {
                value11 += 6.283185307179586;
            }
            while (value11 > 3.141592653589793) {
                value11 -= 6.283185307179586;
            }
            var value12: Float = -angRange * 0.5;
            var value13: Float = angRange * 0.5;
            var value14: Float;
            if (value11 < value12) {
                value14 = value12;
            } else {
                if (value13 < value11) {
                    value14 = value13;
                } else {
                    value14 = value11;
                }
            }
            this.chargeAng = 3.14 + value14;
        }
        var aTarget6: Entity = this.aTarget;
        var dir2: Int = (aTarget6 == null ? this.dir : ((aTarget6.cx + aTarget6.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1));
        var dir3: Int = (dir2 >= 0 ? 1 : -1);
        if (this.onDirChange != null && this.dir != dir3) {
            this.onDirChange(dir3);
        }
        @:bypassAccessor this.dir = dir3;
        this._level.fx.linePreview((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, this.chargeAng, 240.0, 0.3, 12877850, null);
    }

    public override function onDamage(a: tool.atk.AttackData): Void {
        super.onDamage(a);
        super.setAffectS(8, 0.3);
    }

    public override function wakeUp(): Void {
        super.wakeUp();
        var cd2: tool.Cooldown = this.cd;
        cd2._setF(1730150400, 1.6 * this.cd.baseFps, false);
        var aTarget: Entity = this.aTarget;
        var dir: Int = (aTarget == null ? this.dir : ((aTarget.cx + aTarget.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1));
        this.side = -dir;
        for (e in (cast pr.Level.inlineL41(this._level.entitiesByClass, 34212) : Array<en.mob.BatDasher>)) {
            if (e != this && !e.awake) {
                e.lockAiS(2.0 + Math.random());
            }
        }
    }

    public override function behaviourAi(): Void {
        if (this.aTarget != null) {
            super.lookAtDelayed(this.aTarget);
            var aTarget5: Entity = this.aTarget;
            var value: Float;
            if (aTarget5 == null) {
                value = 99999.0;
            } else {
                var value2: Float;
                if (aTarget5 == null) {
                    value2 = 99999.0;
                } else {
                    var value3: Float;
                    value3 = this.cx + this.xr - (aTarget5.cx + aTarget5.xr);
                    var value4: Float;
                    value4 = this.cy + this.yr - 0.020833333333333332 * this.hei - (aTarget5.cy + aTarget5.yr - 0.020833333333333332 * aTarget5.hei);
                    value2 = value3 * value3 + value4 * value4;
                }
                value = Math.sqrt(value2);
            }
            if (value >= 12.0) {
                var cd2: tool.Cooldown;
                cd2 = this.cd;
                cd2._setF(1730150400, this.cd.baseFps, false);
            }
            var fast: Float = (this.cd.fastCheck.exists(1730150400) ? this.fast : this.slow);
            var moveSpeedMul: Float = super.getMoveSpeedMul();
            super.get_mvFly().speed = fast * moveSpeedMul;
            if (this.cd.fastCheck.exists(2132803584)) {
                var aTarget2: Entity;
                aTarget2 = this.aTarget;
                var side: Int;
                side = this.side;
                var dir: Int = (aTarget2 == null ? this.dir : ((aTarget2.cx + aTarget2.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1));
                var flag: Bool;
                if (side != -dir) {
                    var aTarget3: Entity;
                    aTarget3 = this.aTarget;
                    var value5: Float;
                    value5 = (this.cx + this.xr) * 24.0 - (aTarget3.cx + aTarget3.xr) * 24.0;
                    flag = (value5 < 0.0 ? -value5 : value5) > 24.0;
                } else {
                    flag = false;
                }
                if (flag) {
                    this.move.gotoPixel(this.aTarget.get_headX(), this.aTarget.get_headY() - 60.0);
                } else {
                    var cd3: tool.Cooldown;
                    cd3 = this.cd;
                    cd3._unsetK(2132803584);
                }
            } else {
                if (!this.charging) {
                    var aTarget6: Entity;
                    aTarget6 = this.aTarget;
                    var dir2: Int = (aTarget6 == null ? this.dir : ((aTarget6.cx + aTarget6.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1));
                    this.side = -dir2;
                    var aTarget7: Entity;
                    aTarget7 = this.aTarget;
                    var tx: Float;
                    tx = (aTarget7.cx + aTarget7.xr) * 24.0 + this.side * 24 * 7 + Math.random() * 20.0 * (Std.random(2) * 2 - 1);
                    var aTarget4: Entity;
                    aTarget4 = this.aTarget;
                    var ty: Float;
                    ty = (aTarget4.cy + aTarget4.yr) * 24.0 - 24.0 - Math.random() * 15.0;
                    var value6: Float;
                    value6 = (this.cx + this.xr) * 24.0;
                    var value7: Float;
                    value7 = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
                    if (Math.sqrt((value6 - tx) * (value6 - tx) + (value7 - ty) * (value7 - ty)) <= 2.0) {
                        var slow: Float;
                        slow = this.slow;
                        var moveSpeedMul2: Float;
                        moveSpeedMul2 = super.getMoveSpeedMul();
                        super.get_mvFly().speed = slow * moveSpeedMul2;
                    }
                    this.move.gotoPixel(tx, ty);
                    if (!this.cd.fastCheck.exists(136314880)) {
                        var cd4: tool.Cooldown;
                        cd4 = this.cd;
                        var checkedCooldown = this.cd;
                        cd4._setF(136314880, (2.0 + Math.random()) * checkedCooldown.baseFps, false);
                        var cd5: tool.Cooldown;
                        cd5 = this.cd;
                        cd5._setF(2132803584, 10.0 * this.cd.baseFps, false);
                        var cd6: tool.Cooldown;
                        cd6 = this.cd;
                        cd6._setF(1730150400, 3.0 * this.cd.baseFps, false);
                        this.side *= -1;
                    }
                }
            }
        }
    }

    public function stopCharge(): Void {
        if (!this.charging) {
            return;
        }
        this.charging = false;
        var cd2: tool.Cooldown = this.cd;
        cd2._setF(1719664640, 0.3 * this.cd.baseFps, false);
        var cd3: tool.Cooldown = this.cd;
        cd3._unsetK(1730150400);
        this.dx *= 0.7;
        this.dy *= 0.7;
    }

    public override function onStep(): Void {
        super.onStep();
        if (!this.charging) {
            return;
        }
        var e: tool.Team.TeamIterator;
        if (this._team == null) {
            e = null;
        } else {
            var team: tool.Team = this._team;
            e = team.opponentsIterator.reset(team);
        }
        while (e.hasNext()) {
            var e1: Entity;
            e1 = e.next();
            var flag: Bool;
            if (e1 == null) {
                flag = false;
            } else {
                var value: Float;
                if (e1 == null) {
                    value = 99999.0;
                } else {
                    var value2: Float;
                    value2 = (this.cx + this.xr) * 24.0;
                    var value3: Float;
                    value3 = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
                    var value4: Float;
                    value4 = (e1.cx + e1.xr) * 24.0;
                    var value5: Float;
                    value5 = (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5;
                    value = (value2 - value4) * (value2 - value4) + (value3 - value5) * (value3 - value5);
                }
                flag = value <= (this.radius + e1.radius) * (this.radius + e1.radius);
            }
            var flag2: Bool;
            if (flag) {
                var cd2: tool.Cooldown = this.cd;
                var n: Int = 1721761792 | (e1.__uid & 2097151);
                var value6: Float = 0.35 * this.cd.baseFps;
                var flag3: Bool;
                if (cd2.fastCheck.exists(n)) {
                    flag3 = true;
                } else {
                    cd2._setF(n, value6, false);
                    flag3 = false;
                }
                flag2 = !flag3;
            } else {
                flag2 = false;
            }
            if (flag2 && tool.atk.AttackUtils.createFromMobAndHit(this, super.getOldSkillInfos("charge").power, null, e1).hitResult == HitResult.Block) {
                this.stopCharge();
                this.dx *= -0.5;
                this.dy *= -0.5;
            }
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        if (this.charging) {
            this._level.fx.tailLine(this, 16711680, 1.0, 1.0, null);
        } else {
            this._level.fx.tailLine(this, 6895305, 0.3, 1.0, null);
        }
    }

    public override function fixedUpdate(): Void {
        var oldX: Float = (this.cx + this.xr) * 24.0;
        var oldY: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
        super.fixedUpdate();
        if (!this.cd.fastCheck.exists(1719664640)) {
            if (!this.charging && !super.isUnconscious()) {
                if (this.affects[23].length <= 0 && this.cd.fastCheck.exists(2128609280) && super.getOldSkill("multiCharge2").isReady()) {
                    var cd2: tool.Cooldown;
                    cd2 = this.cd;
                    cd2._unsetK(2128609280);
                    this.stopCharge();
                    super.getOldSkill("multiCharge2").prepare(null);
                }
            }
            if (!this.charging && !super.isUnconscious()) {
                if (this.affects[23].length <= 0 && this.cd.fastCheck.exists(2130706432) && super.getOldSkill("multiCharge3").isReady()) {
                    var cd3: tool.Cooldown;
                    cd3 = this.cd;
                    cd3._unsetK(2130706432);
                    this.stopCharge();
                    super.getOldSkill("multiCharge3").prepare(null);
                }
            }
        }
        if (this.charging && (super.isUnconscious() || super.moveBlocked())) {
            this.stopCharge();
        }
        if (this.charging) {
            var value: Float = (this.cx + this.xr) * 24.0;
            var value2: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
            this.remainingDist -= Math.sqrt((value - oldX) * (value - oldX) + (value2 - oldY) * (value2 - oldY));
            if (this.remainingDist <= 0.0) {
                this.stopCharge();
            } else {
                var s: Float;
                s = this.chargeSpeed;
                if (this.affects[24].length > 0) {
                    s *= 0.05;
                }
                if (this.affects[133].length > 0) {
                    s *= super.get_slowFactor();
                }
                this.dx = Math.cos(this.chargeAng) * s;
                this.dy = Math.sin(this.chargeAng) * s;
            }
        }
        if (this.cd.fastCheck.exists(1719664640)) {
            this.dx *= 0.7;
            this.dy *= 0.7;
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.BatDasher.__eclids;
    }
}
