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
        var var6: LevelMap;
        if (!this.charging && !this.cd.fastCheck.exists(1711276032)) {
            if (this._level == null) {
                var6 = null;
            } else {
                var6 = this._level.map;
            }
        } else {
            return false;
        }
        return !(var6.hasColl(this.cx, this.cy));
    };
        atk.dynOnChargeStart = () -> {
        this.cancelVelocities();
        this.move.stop();
        atk.playChargeSfx(null, null);
        return;
    };
        atk.dynOnCharging = (this_) -> {
        var aTarget2: Entity;
        var var41: Int;
        this._level.fx.chargeCaster(this, this_, 16711680);
        if (this.shouldDecideAttackAngle(atk)) {
            this.decideChargeAng();
        } else {
            if (((atk.chargeF : Float) > 0.0 ? atk.framesToSec(atk.chargeF) : 0.0) > 0.35) {
                aTarget2 = this.aTarget;
                var41 = ((aTarget2 == null ? this.dir : ((this.cx + this.xr : Float) * 24.0 > (aTarget2.cx + aTarget2.xr) * 24.0 ? -1 : 1)) >= 0 ? 1 : -1);
                if (this.onDirChange != null && this.dir != var41) {
                    this.onDirChange(var41);
                }
                @:bypassAccessor this.dir = var41;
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
        var aTarget2: Entity = this.aTarget;
        this.side = (aTarget2 == null ? this.dir : ((this.cx + this.xr : Float) * 24.0 > (aTarget2.cx + aTarget2.xr) * 24.0 ? -1 : 1));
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
        var aTarget2: Entity = this.aTarget;
        this.side = (aTarget2 == null ? this.dir : ((this.cx + this.xr : Float) * 24.0 > (aTarget2.cx + aTarget2.xr) * 24.0 ? -1 : 1));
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
        var aTarget2: Entity = this.aTarget;
        this.side = (aTarget2 == null ? this.dir : ((this.cx + this.xr : Float) * 24.0 > (aTarget2.cx + aTarget2.xr) * 24.0 ? -1 : 1));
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
        var aTarget2: Entity = this.aTarget;
        this.side = (aTarget2 == null ? this.dir : ((this.cx + this.xr : Float) * 24.0 > (aTarget2.cx + aTarget2.xr) * 24.0 ? -1 : 1));
        s1.playReleaseSfx(null, null);
        return;
    };
    }

    public function decideChargeAng(): Void {
        var var25: Bool;
        if (this.aTarget != null) {
            var aTarget3: Entity = this.aTarget;
            var25 = !(aTarget3.life > 0 && !aTarget3.destroyed);
        } else {
            var25 = true;
        }
        if (var25) {
            super.interruptSkills();
            return;
        }
        var angRange: Float = (this.diffLayer == 0 ? 0.4 : 1.2);
        var aTarget4: Entity = this.aTarget;
        var var29: Int = (aTarget4 == null ? this.dir : ((aTarget4.cx + aTarget4.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1));
        if (var29 == 1) {
            var aTarget2: Entity = this.aTarget;
            var var40: Float = (aTarget2 == null ? 0.0 : Math.atan2((aTarget2.cy + aTarget2.yr) * 24.0 - aTarget2.hei * 0.5 - ((this.cy + this.yr) * 24.0 - this.hei * 0.5), (aTarget2.cx + aTarget2.xr) * 24.0 - (this.cx + this.xr) * 24.0));
            var var75: Float = var40;
            while (var75 < -3.141592653589793) {
                var75 += 6.283185307179586;
            }
            while (var75 > 3.141592653589793) {
                var75 -= 6.283185307179586;
            }
            var var82: Float = 0.0;
            while (var82 < -3.141592653589793) {
                var82 += 6.283185307179586;
            }
            while (var82 > 3.141592653589793) {
                var82 -= 6.283185307179586;
            }
            var var88: Float = var75 - var82;
            while (var88 < -3.141592653589793) {
                var88 += 6.283185307179586;
            }
            while (var88 > 3.141592653589793) {
                var88 -= 6.283185307179586;
            }
            var var95: Float = -angRange * 0.5;
            var var96: Float = angRange * 0.5;
            var var97: Float;
            if (var88 < var95) {
                var97 = var95;
            } else {
                if (var96 < var88) {
                    var97 = var96;
                } else {
                    var97 = var88;
                }
            }
            this.chargeAng = var97;
        } else {
            var aTarget5: Entity = this.aTarget;
            var var99: Float = (aTarget5 == null ? 0.0 : Math.atan2((aTarget5.cy + aTarget5.yr) * 24.0 - aTarget5.hei * 0.5 - ((this.cy + this.yr) * 24.0 - this.hei * 0.5), (aTarget5.cx + aTarget5.xr) * 24.0 - (this.cx + this.xr) * 24.0));
            var var135: Float = var99;
            while (var135 < -3.141592653589793) {
                var135 += 6.283185307179586;
            }
            while (var135 > 3.141592653589793) {
                var135 -= 6.283185307179586;
            }
            var var143: Float = 3.14;
            while (var143 < -3.141592653589793) {
                var143 += 6.283185307179586;
            }
            while (var143 > 3.141592653589793) {
                var143 -= 6.283185307179586;
            }
            var var150: Float = var135 - var143;
            while (var150 < -3.141592653589793) {
                var150 += 6.283185307179586;
            }
            while (var150 > 3.141592653589793) {
                var150 -= 6.283185307179586;
            }
            var var159: Float = -angRange * 0.5;
            var var161: Float = angRange * 0.5;
            var var17: Float;
            if (var150 < var159) {
                var17 = var159;
            } else {
                if (var161 < var150) {
                    var17 = var161;
                } else {
                    var17 = var150;
                }
            }
            this.chargeAng = 3.14 + var17;
        }
        var aTarget6: Entity = this.aTarget;
        var var165: Int = (aTarget6 == null ? this.dir : ((aTarget6.cx + aTarget6.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1));
        var var179: Int = (var165 >= 0 ? 1 : -1);
        if (this.onDirChange != null && this.dir != var179) {
            this.onDirChange(var179);
        }
        @:bypassAccessor this.dir = var179;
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
        var aTarget2: Entity = this.aTarget;
        var var37: Int = (aTarget2 == null ? this.dir : ((aTarget2.cx + aTarget2.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1));
        this.side = -var37;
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
            var var5: Float;
            if (aTarget5 == null) {
                var5 = 99999.0;
            } else {
                var var32: Float;
                if (aTarget5 == null) {
                    var32 = 99999.0;
                } else {
                    var var38: Float;
                    var38 = this.cx + this.xr - (aTarget5.cx + aTarget5.xr);
                    var var51: Float;
                    var51 = this.cy + this.yr - 0.020833333333333332 * this.hei - (aTarget5.cy + aTarget5.yr - 0.020833333333333332 * aTarget5.hei);
                    var32 = var38 * var38 + var51 * var51;
                }
                var5 = Math.sqrt(var32);
            }
            if (var5 >= 12.0) {
                var cd2: tool.Cooldown;
                cd2 = this.cd;
                cd2._setF(1730150400, this.cd.baseFps, false);
            }
            var var81: Float = (this.cd.fastCheck.exists(1730150400) ? this.fast : this.slow);
            var moveSpeedMul: Float = super.getMoveSpeedMul();
            super.get_mvFly().speed = var81 * moveSpeedMul;
            if (this.cd.fastCheck.exists(2132803584)) {
                var aTarget2: Entity;
                aTarget2 = this.aTarget;
                var side2: Int;
                side2 = this.side;
                var var22: Int = (aTarget2 == null ? this.dir : ((aTarget2.cx + aTarget2.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1));
                var var25: Bool;
                if (side2 != -var22) {
                    var aTarget3: Entity;
                    aTarget3 = this.aTarget;
                    var var114: Float;
                    var114 = (this.cx + this.xr) * 24.0 - (aTarget3.cx + aTarget3.xr) * 24.0;
                    var25 = (var114 < 0.0 ? -var114 : var114) > 24.0;
                } else {
                    var25 = false;
                }
                if (var25) {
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
                    var var138: Int = (aTarget6 == null ? this.dir : ((aTarget6.cx + aTarget6.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1));
                    this.side = -var138;
                    var aTarget7: Entity;
                    aTarget7 = this.aTarget;
                    var tx: Float;
                    tx = (aTarget7.cx + aTarget7.xr) * 24.0 + this.side * 24 * 7 + Math.random() * 20.0 * (Std.random(2) * 2 - 1);
                    var aTarget4: Entity;
                    aTarget4 = this.aTarget;
                    var ty: Float;
                    ty = (aTarget4.cy + aTarget4.yr) * 24.0 - 24.0 - Math.random() * 15.0;
                    var var193: Float;
                    var193 = (this.cx + this.xr) * 24.0;
                    var var202: Float;
                    var202 = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
                    if (Math.sqrt((var193 - tx) * (var193 - tx) + (var202 - ty) * (var202 - ty)) <= 2.0) {
                        var slow2: Float;
                        slow2 = this.slow;
                        var moveSpeedMul2: Float;
                        moveSpeedMul2 = super.getMoveSpeedMul();
                        super.get_mvFly().speed = slow2 * moveSpeedMul2;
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
            var var34: tool.Team = this._team;
            e = var34.opponentsIterator.reset(var34);
        }
        while (e.hasNext()) {
            var e1: Entity;
            e1 = e.next();
            var var8: Bool;
            if (e1 == null) {
                var8 = false;
            } else {
                var var9: Float;
                if (e1 == null) {
                    var9 = 99999.0;
                } else {
                    var var41: Float;
                    var41 = (this.cx + this.xr) * 24.0;
                    var var49: Float;
                    var49 = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
                    var var55: Float;
                    var55 = (e1.cx + e1.xr) * 24.0;
                    var var63: Float;
                    var63 = (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5;
                    var9 = (var41 - var55) * (var41 - var55) + (var49 - var63) * (var49 - var63);
                }
                var8 = var9 <= (this.radius + e1.radius) * (this.radius + e1.radius);
            }
            var var101: Bool;
            if (var8) {
                var cd2: tool.Cooldown = this.cd;
                var var79: Int = 1721761792 | (e1.__uid & 2097151);
                var var82: Float = 0.35 * this.cd.baseFps;
                var var23: Bool;
                if (cd2.fastCheck.exists(var79)) {
                    var23 = true;
                } else {
                    cd2._setF(var79, var82, false);
                    var23 = false;
                }
                var101 = !var23;
            } else {
                var101 = false;
            }
            if (var101 && tool.atk.AttackUtils.createFromMobAndHit(this, super.getOldSkillInfos("charge").power, null, e1).hitResult == HitResult.Block) {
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
            var var97: Float = (this.cx + this.xr) * 24.0;
            var var105: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
            this.remainingDist -= Math.sqrt((var97 - oldX) * (var97 - oldX) + (var105 - oldY) * (var105 - oldY));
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
