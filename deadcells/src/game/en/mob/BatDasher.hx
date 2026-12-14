// This file has been completely decompiled.
package en.mob;

import tool.skill.OldSkill;
import level.LevelMap;
class BatDasher extends en.mob.Bat {
    public static var __clid: Int = hxbit.Serializer.registerClass(en.mob.BatDasher);
    public static var __eclids: Array<Int> = [34212, 7586, 32068, 38538];

    public var chargeAng: Float;
    public var chargeSpeed: Float;
    public var remainingDist: Float;
    public var charging: Bool;
    public var side: Int;
    public var fast: Float;
    public var slow: Float;

    public function new(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int) {
        var cdInst: tool.Cooldown.CdInst;
        this.slow = 0.35;
        this.fast = 0.75;
        this.charging = false;
        this.remainingDist = 0.0;
        super(lvl, x, y, this.getKind(), dmgTier, lifeTier);
        var cd2: tool.Cooldown = this.cd;
        var var29: Float = Math.ffloor((2.0 + Math.random()) * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(136314880);
        if (get2 == null || var29 >= get2.frames || !false) {
            if (var29 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var29;
                } else {
                    cdInst = new tool.Cooldown.CdInst(136314880, var29);
                    cd2.fastCheck.set(136314880, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
    }

    public static function create(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int): en.mob.BatDasher {
        var e: en.mob.BatDasher = new en.mob.BatDasher(lvl, x, y, dmgTier, lifeTier);
        e.init();
        return e;
    }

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
        this.spr.get_anim().registerStateAnim(this.getAnimName() + "Sleep", 1, null, () -> !this.awake, true, null);
        this.spr.get_anim().registerStateAnim(this.getAnimName(), 0, 0.5, null, true, null);
        super.set_easeSpritePos(true);
    }

    public override function initSkills(): Void {
        super.initSkills();
        this.chargeSpeed = (this.diffLayer >= 1 ? 1.5 : 0.9);
        var inf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("charge");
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
        var arg0Cx: Int = this.cx;
        var arg0Cy: Int = this.cy;
        return !(arg0Cx < 0 || arg0Cx >= var6.wid || arg0Cy < 0 || arg0Cy >= var6.hei || var6.collisions[arg0Cx + arg0Cy * var6.wid] & 1 != 0);
    };
        atk.dynOnChargeStart = () -> {
        this.cancelVelocities();
        this.move.stop();
        atk.playChargeSfx(null, null, false, 0.0, null);
        return;
    };
        atk.dynOnCharging = (this_) -> {
        var var23: Float;
        var aTarget2: Entity;
        var var27: Int;
        var var33: Float;
        var var41: Int;
        this._level.fx.chargeCaster(this, this_, 16711680);
        if (this.shouldDecideAttackAngle(atk)) {
            this.decideChargeAng();
        } else {
            var chargeF2: Float = atk.chargeF;
            if (chargeF2 > 0.0) {
                var23 = atk.framesToSec(atk.chargeF);
            } else {
                var23 = 0.0;
            }
            if (var23 > 0.35) {
                aTarget2 = this.aTarget;
                if (aTarget2 == null) {
                    var27 = this.dir;
                } else {
                    var33 = this.cx + this.xr;
                    var27 = ((aTarget2.cx + aTarget2.xr) * 24.0 < var33 * 24.0 ? -1 : 1);
                }
                var41 = (var27 >= 0 ? 1 : -1);
                if (this.onDirChange != null && this.dir != var41) {
                    this.onDirChange(var41);
                }
                this.dir = var41;
            }
        }
        return;
    };
        atk.dynOnChargeComplete = () -> {
        var cdInst: tool.Cooldown.CdInst;
        var var55: Int;
        var cdInst2: tool.Cooldown.CdInst;
        this.charging = true;
        this.remainingDist = 24.0 * cast(inf.props.distance, Float);
        var cd2: tool.Cooldown = this.cd;
        var cd3: tool.Cooldown = this.cd;
        var var39: Float = Math.ffloor((2.0 + Math.random()) * cd3.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(136314880);
        if (get2 == null || var39 >= get2.frames || !false) {
            if (var39 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var39;
                } else {
                    cdInst = new tool.Cooldown.CdInst(136314880, var39);
                    cd2.fastCheck.set(136314880, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
        var aTarget2: Entity = this.aTarget;
        var var54: en.mob.BatDasher = this;
        if (aTarget2 == null) {
            var55 = this.dir;
        } else {
            var var61: Float = this.cx + this.xr;
            var55 = ((aTarget2.cx + aTarget2.xr) * 24.0 < var61 * 24.0 ? -1 : 1);
        }
        var54.side = var55;
        this.move.stop();
        this.cancelVelocities();
        atk.playReleaseSfx(null, null, false, 0.0, null);
        var diffLayer2: Int = this.diffLayer;
        if (diffLayer2 >= 1) {
            var cd4: tool.Cooldown = this.cd;
            var var86: Float = Math.ffloor(1.5 * this.cd.baseFps * 1000.0) / 1000.0;
            var get3: tool.Cooldown.CdInst = cd4.fastCheck.get(2128609280);
            if (get3 == null || var86 >= get3.frames || !false) {
                if (var86 <= 0.0 && get3 != null) {
                    if (get3 != null) {
                        cd4.cdList.remove(get3);
                        get3.frames = 0.0;
                        cd4.fastCheck.remove(get3.k);
                    }
                } else {
                    if (get3 != null) {
                        get3.frames = var86;
                    } else {
                        cdInst2 = new tool.Cooldown.CdInst(2128609280, var86);
                        cd4.fastCheck.set(2128609280, cdInst2);
                        cd4.cdList.push(cdInst2);
                    }
                }
            }
        }
        return;
    };
        if (this.diffLayer >= 1) {
            atk.active = false;
        }
        var inf1: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("multiCharge1");
        var atk1: tool.skill.OldMobSkill = super.createOldMobSkill(inf1);
        atk1.addFrontRect(inf1.radius, 1.0, cast 1, null, null);
        atk1.canUseOn = function(e: Entity): Bool {
        var var6: LevelMap;
        var var29: Bool;
        if (!this.charging && !this.cd.fastCheck.exists(1711276032)) {
            if (this._level == null) {
                var6 = null;
            } else {
                var6 = this._level.map;
            }
            var arg0Cx: Int = this.cx;
            var arg0Cy: Int = this.cy;
            var29 = !(arg0Cx < 0 || arg0Cx >= var6.wid || arg0Cy < 0 || arg0Cy >= var6.hei || var6.collisions[arg0Cx + arg0Cy * var6.wid] & 1 != 0);
        } else {
            var29 = false;
        }
        if (var29 && !this.cd.fastCheck.exists(2128609280)) {
            return !this.cd.fastCheck.exists(2130706432);
        }
        return false;
    };
        atk1.dynOnChargeStart = () -> {
        this.cancelVelocities();
        this.move.stop();
        atk1.playChargeSfx(null, null, false, 0.0, null);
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
        var cdInst: tool.Cooldown.CdInst;
        var var54: Int;
        var cdInst2: tool.Cooldown.CdInst;
        this.charging = true;
        this.remainingDist = 24.0 * cast(inf1.props.distance, Float);
        var cd2: tool.Cooldown = this.cd;
        var cd3: tool.Cooldown = this.cd;
        var var38: Float = Math.ffloor((2.0 + Math.random()) * cd3.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(136314880);
        if (get2 == null || var38 >= get2.frames || !false) {
            if (var38 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var38;
                } else {
                    cdInst = new tool.Cooldown.CdInst(136314880, var38);
                    cd2.fastCheck.set(136314880, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
        var aTarget2: Entity = this.aTarget;
        var var53: en.mob.BatDasher = this;
        if (aTarget2 == null) {
            var54 = this.dir;
        } else {
            var var60: Float = this.cx + this.xr;
            var54 = ((aTarget2.cx + aTarget2.xr) * 24.0 < var60 * 24.0 ? -1 : 1);
        }
        var53.side = var54;
        this.move.stop();
        this.cancelVelocities();
        atk1.playReleaseSfx(null, null, false, 0.0, null);
        var cd4: tool.Cooldown = this.cd;
        var var83: Float = Math.ffloor(1.5 * this.cd.baseFps * 1000.0) / 1000.0;
        var get3: tool.Cooldown.CdInst = cd4.fastCheck.get(2128609280);
        if (get3 == null || var83 >= get3.frames || !false) {
            if (var83 <= 0.0 && get3 != null) {
                if (get3 != null) {
                    cd4.cdList.remove(get3);
                    get3.frames = 0.0;
                    cd4.fastCheck.remove(get3.k);
                }
            } else {
                if (get3 != null) {
                    get3.frames = var83;
                } else {
                    cdInst2 = new tool.Cooldown.CdInst(2128609280, var83);
                    cd4.fastCheck.set(2128609280, cdInst2);
                    cd4.cdList.push(cdInst2);
                }
            }
        }
        return;
    };
        if (this.diffLayer == 0) {
            atk1.active = false;
        }
        var inf2: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("multiCharge2");
        var s: OldSkill = super.createOldSkill(inf2.id, null);
        s.setTimers(inf2.charge, inf2.coolDown, null);
        s.useSoundsFromMob(inf2);
        s.dynOnChargeStart = () -> {
        this.lookAt(this.aTarget);
        this.cancelVelocities();
        this.move.stop();
        s.playChargeSfx(null, null, false, 0.0, null);
        this.decideChargeAng();
        return;
    };
        s.dynOnChargeComplete = () -> {
        var var10: Int;
        var cdInst: tool.Cooldown.CdInst;
        this.charging = true;
        this.remainingDist = 24.0 * cast(inf2.props.distance, Float);
        var aTarget2: Entity = this.aTarget;
        var var28: en.mob.BatDasher = this;
        if (aTarget2 == null) {
            var10 = this.dir;
        } else {
            var var34: Float = this.cx + this.xr;
            var10 = ((aTarget2.cx + aTarget2.xr) * 24.0 < var34 * 24.0 ? -1 : 1);
        }
        var28.side = var10;
        s.playReleaseSfx(null, null, false, 0.0, null);
        var cd2: tool.Cooldown = this.cd;
        var var52: Float = Math.ffloor(1.5 * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(2130706432);
        if (get2 == null || var52 >= get2.frames || !false) {
            if (var52 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var52;
                } else {
                    cdInst = new tool.Cooldown.CdInst(2130706432, var52);
                    cd2.fastCheck.set(2130706432, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
        return;
    };
        var inf3: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("multiCharge3");
        var s1: OldSkill = super.createOldSkill(inf3.id, null);
        s1.setTimers(inf3.charge, inf3.coolDown, null);
        s1.useSoundsFromMob(inf3);
        s1.dynOnChargeStart = () -> {
        this.lookAt(this.aTarget);
        this.cancelVelocities();
        this.move.stop();
        s1.playChargeSfx(null, null, false, 0.0, null);
        this.decideChargeAng();
        return;
    };
        s1.dynOnChargeComplete = () -> {
        var var10: Int;
        this.charging = true;
        this.remainingDist = 24.0 * cast(inf3.props.distance, Float);
        var aTarget2: Entity = this.aTarget;
        var var21: en.mob.BatDasher = this;
        if (aTarget2 == null) {
            var10 = this.dir;
        } else {
            var var27: Float = this.cx + this.xr;
            var10 = ((aTarget2.cx + aTarget2.xr) * 24.0 < var27 * 24.0 ? -1 : 1);
        }
        var21.side = var10;
        s1.playReleaseSfx(null, null, false, 0.0, null);
        return;
    };
    }

    public function decideChargeAng(): Void {
        var var25: Bool;
        var var29: Int;
        var var40: Float;
        var var97: Float;
        var var99: Float;
        var var17: Float;
        var var165: Int;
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
        if (aTarget4 == null) {
            var29 = this.dir;
        } else {
            var29 = ((aTarget4.cx + aTarget4.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
        }
        if (var29 == 1) {
            var aTarget2: Entity = this.aTarget;
            if (aTarget2 == null) {
                var40 = 0.0;
            } else {
                var40 = Math.atan2((aTarget2.cy + aTarget2.yr) * 24.0 - aTarget2.hei * 0.5 - ((this.cy + this.yr) * 24.0 - this.hei * 0.5), (aTarget2.cx + aTarget2.xr) * 24.0 - (this.cx + this.xr) * 24.0);
            }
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
            if (aTarget5 == null) {
                var99 = 0.0;
            } else {
                var99 = Math.atan2((aTarget5.cy + aTarget5.yr) * 24.0 - aTarget5.hei * 0.5 - ((this.cy + this.yr) * 24.0 - this.hei * 0.5), (aTarget5.cx + aTarget5.xr) * 24.0 - (this.cx + this.xr) * 24.0);
            }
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
        if (aTarget6 == null) {
            var165 = this.dir;
        } else {
            var165 = ((aTarget6.cx + aTarget6.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
        }
        var var179: Int = (var165 >= 0 ? 1 : -1);
        if (this.onDirChange != null && this.dir != var179) {
            this.onDirChange(var179);
        }
        this.dir = var179;
        this._level.fx.linePreview((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, this.chargeAng, 240.0, 0.3, 12877850, null);
    }

    public override function onDamage(a: tool.atk.AttackData): Void {
        super.onDamage(a);
        super.setAffectS(8, 0.3, 0.0, null);
    }

    public override function wakeUp(): Void {
        var cdInst: tool.Cooldown.CdInst;
        var var37: Int;
        super.wakeUp();
        var cd2: tool.Cooldown = this.cd;
        var var24: Float = Math.ffloor(1.6 * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(1730150400);
        if (get2 == null || var24 >= get2.frames || !false) {
            if (var24 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var24;
                } else {
                    cdInst = new tool.Cooldown.CdInst(1730150400, var24);
                    cd2.fastCheck.set(1730150400, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
        var aTarget2: Entity = this.aTarget;
        if (aTarget2 == null) {
            var37 = this.dir;
        } else {
            var37 = ((aTarget2.cx + aTarget2.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
        }
        this.side = -var37;
        for (e in (cast pr.Level.inlineL41(this._level.entitiesByClass, 34212) : Array<en.mob.BatDasher>)) {
            if (e != this && !e.awake) {
                e.lockAiS(2.0 + Math.random());
            }
        }
    }

    public override function behaviourAi(): Void {
        var var5: Float;
        var var32: Float;
        var var38: Float;
        var var51: Float;
        var cd2: tool.Cooldown;
        var var62: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var var81: Float;
        var aTarget2: Entity;
        var side2: Int;
        var var22: Int;
        var aTarget3: Entity;
        var var114: Float;
        var var25: Bool;
        var cd3: tool.Cooldown;
        var get3: tool.Cooldown.CdInst;
        var aTarget6: Entity;
        var var138: Int;
        var aTarget7: Entity;
        var tx: Float;
        var aTarget4: Entity;
        var ty: Float;
        var var193: Float;
        var var202: Float;
        var slow2: Float;
        var moveSpeedMul2: Float;
        var cd4: tool.Cooldown;
        var var233: Float;
        var get4: tool.Cooldown.CdInst;
        var cdInst2: tool.Cooldown.CdInst;
        var cd5: tool.Cooldown;
        var var262: Float;
        var get5: tool.Cooldown.CdInst;
        var cdInst3: tool.Cooldown.CdInst;
        var cd6: tool.Cooldown;
        var var291: Float;
        var get6: tool.Cooldown.CdInst;
        var cdInst4: tool.Cooldown.CdInst;
        if (this.aTarget != null) {
            super.lookAtDelayed(this.aTarget);
            var aTarget5: Entity = this.aTarget;
            if (aTarget5 == null) {
                var5 = 99999.0;
            } else {
                if (aTarget5 == null) {
                    var32 = 99999.0;
                } else {
                    var38 = this.cx + this.xr - (aTarget5.cx + aTarget5.xr);
                    var51 = this.cy + this.yr - 0.020833333333333332 * this.hei - (aTarget5.cy + aTarget5.yr - 0.020833333333333332 * aTarget5.hei);
                    var32 = var38 * var38 + var51 * var51;
                }
                var5 = Math.sqrt(var32);
            }
            if (var5 >= 12.0) {
                cd2 = this.cd;
                var62 = Math.ffloor(this.cd.baseFps * 1000.0) / 1000.0;
                get2 = cd2.fastCheck.get(1730150400);
                if (get2 == null || var62 >= get2.frames || !false) {
                    if (var62 <= 0.0 && get2 != null) {
                        if (get2 != null) {
                            cd2.cdList.remove(get2);
                            get2.frames = 0.0;
                            cd2.fastCheck.remove(get2.k);
                        }
                    } else {
                        if (get2 != null) {
                            get2.frames = var62;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(1730150400, var62);
                            cd2.fastCheck.set(1730150400, cdInst);
                            cd2.cdList.push(cdInst);
                        }
                    }
                }
            }
            if (this.cd.fastCheck.exists(1730150400)) {
                var81 = this.fast;
            } else {
                var81 = this.slow;
            }
            var moveSpeedMul: Float = super.getMoveSpeedMul();
            super.get_mvFly().speed = var81 * moveSpeedMul;
            if (this.cd.fastCheck.exists(2132803584)) {
                aTarget2 = this.aTarget;
                side2 = this.side;
                if (aTarget2 == null) {
                    var22 = this.dir;
                } else {
                    var22 = ((aTarget2.cx + aTarget2.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
                }
                if (side2 != -var22) {
                    aTarget3 = this.aTarget;
                    var114 = (this.cx + this.xr) * 24.0 - (aTarget3.cx + aTarget3.xr) * 24.0;
                    var25 = (var114 < 0.0 ? -var114 : var114) > 24.0;
                } else {
                    var25 = false;
                }
                if (var25) {
                    this.move.gotoPixel(this.aTarget.get_headX(), this.aTarget.get_headY() - 60.0);
                } else {
                    cd3 = this.cd;
                    get3 = cd3.fastCheck.get(2132803584);
                    if (get3 != null) {
                        cd3.cdList.remove(get3);
                        get3.frames = 0.0;
                        cd3.fastCheck.remove(get3.k);
                    }
                }
            } else {
                if (!this.charging) {
                    aTarget6 = this.aTarget;
                    if (aTarget6 == null) {
                        var138 = this.dir;
                    } else {
                        var138 = ((aTarget6.cx + aTarget6.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
                    }
                    this.side = -var138;
                    aTarget7 = this.aTarget;
                    tx = (aTarget7.cx + aTarget7.xr) * 24.0 + this.side * 24 * 7 + Math.random() * 20.0 * (Std.random(2) * 2 - 1);
                    aTarget4 = this.aTarget;
                    ty = (aTarget4.cy + aTarget4.yr) * 24.0 - 24.0 - Math.random() * 15.0;
                    var193 = (this.cx + this.xr) * 24.0;
                    var202 = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
                    if (Math.sqrt((var193 - tx) * (var193 - tx) + (var202 - ty) * (var202 - ty)) <= 2.0) {
                        slow2 = this.slow;
                        moveSpeedMul2 = super.getMoveSpeedMul();
                        super.get_mvFly().speed = slow2 * moveSpeedMul2;
                    }
                    this.move.gotoPixel(tx, ty);
                    if (!this.cd.fastCheck.exists(136314880)) {
                        cd4 = this.cd;
                        var233 = Math.ffloor((2.0 + Math.random()) * this.cd.baseFps * 1000.0) / 1000.0;
                        get4 = cd4.fastCheck.get(136314880);
                        if (get4 == null || var233 >= get4.frames || !false) {
                            if (var233 <= 0.0 && get4 != null) {
                                if (get4 != null) {
                                    cd4.cdList.remove(get4);
                                    get4.frames = 0.0;
                                    cd4.fastCheck.remove(get4.k);
                                }
                            } else {
                                if (get4 != null) {
                                    get4.frames = var233;
                                } else {
                                    cdInst2 = new tool.Cooldown.CdInst(136314880, var233);
                                    cd4.fastCheck.set(136314880, cdInst2);
                                    cd4.cdList.push(cdInst2);
                                }
                            }
                        }
                        cd5 = this.cd;
                        var262 = Math.ffloor(10.0 * this.cd.baseFps * 1000.0) / 1000.0;
                        get5 = cd5.fastCheck.get(2132803584);
                        if (get5 == null || var262 >= get5.frames || !false) {
                            if (var262 <= 0.0 && get5 != null) {
                                if (get5 != null) {
                                    cd5.cdList.remove(get5);
                                    get5.frames = 0.0;
                                    cd5.fastCheck.remove(get5.k);
                                }
                            } else {
                                if (get5 != null) {
                                    get5.frames = var262;
                                } else {
                                    cdInst3 = new tool.Cooldown.CdInst(2132803584, var262);
                                    cd5.fastCheck.set(2132803584, cdInst3);
                                    cd5.cdList.push(cdInst3);
                                }
                            }
                        }
                        cd6 = this.cd;
                        var291 = Math.ffloor(3.0 * this.cd.baseFps * 1000.0) / 1000.0;
                        get6 = cd6.fastCheck.get(1730150400);
                        if (get6 == null || var291 >= get6.frames || !false) {
                            if (var291 <= 0.0 && get6 != null) {
                                if (get6 != null) {
                                    cd6.cdList.remove(get6);
                                    get6.frames = 0.0;
                                    cd6.fastCheck.remove(get6.k);
                                }
                            } else {
                                if (get6 != null) {
                                    get6.frames = var291;
                                } else {
                                    cdInst4 = new tool.Cooldown.CdInst(1730150400, var291);
                                    cd6.fastCheck.set(1730150400, cdInst4);
                                    cd6.cdList.push(cdInst4);
                                }
                            }
                        }
                        this.side *= -1;
                    }
                }
            }
        }
    }

    public function stopCharge(): Void {
        var cdInst: tool.Cooldown.CdInst;
        if (!this.charging) {
            return;
        }
        this.charging = false;
        var cd2: tool.Cooldown = this.cd;
        var var19: Float = Math.ffloor(0.3 * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(1719664640);
        if (get2 == null || var19 >= get2.frames || !false) {
            if (var19 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var19;
                } else {
                    cdInst = new tool.Cooldown.CdInst(1719664640, var19);
                    cd2.fastCheck.set(1719664640, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
        var cd3: tool.Cooldown = this.cd;
        var get3: tool.Cooldown.CdInst = cd3.fastCheck.get(1730150400);
        if (get3 != null) {
            cd3.cdList.remove(get3);
            get3.frames = 0.0;
            cd3.fastCheck.remove(get3.k);
        }
        this.dx *= 0.7;
        this.dy *= 0.7;
    }

    public override function onStep(): Void {
        var e: tool.Team.TeamIterator;
        var e1: Entity;
        var var8: Bool;
        var var9: Float;
        var var41: Float;
        var var49: Float;
        var var55: Float;
        var var63: Float;
        var var23: Bool;
        var var88: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var var101: Bool;
        super.onStep();
        if (!this.charging) {
            return;
        }
        if (this._team == null) {
            e = null;
        } else {
            var var34: tool.Team = this._team;
            e = var34.opponentsIterator.reset(var34);
        }
        while (e.hasNext()) {
            e1 = e.next();
            if (e1 == null) {
                var8 = false;
            } else {
                if (e1 == null) {
                    var9 = 99999.0;
                } else {
                    var41 = (this.cx + this.xr) * 24.0;
                    var49 = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
                    var55 = (e1.cx + e1.xr) * 24.0;
                    var63 = (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5;
                    var9 = (var41 - var55) * (var41 - var55) + (var49 - var63) * (var49 - var63);
                }
                var8 = var9 <= (this.radius + e1.radius) * (this.radius + e1.radius);
            }
            if (var8) {
                var cd2: tool.Cooldown = this.cd;
                var var79: Int = 1721761792 | (e1.__uid & 2097151);
                var var82: Float = 0.35 * this.cd.baseFps;
                if (cd2.fastCheck.exists(var79)) {
                    var23 = true;
                } else {
                    var88 = Math.ffloor(var82 * 1000.0) / 1000.0;
                    get2 = cd2.fastCheck.get(var79);
                    if (get2 == null || var88 >= get2.frames || !false) {
                        if (var88 <= 0.0 && get2 != null) {
                            if (get2 != null) {
                                cd2.cdList.remove(get2);
                                get2.frames = 0.0;
                                cd2.fastCheck.remove(get2.k);
                            }
                        } else {
                            if (get2 != null) {
                                get2.frames = var88;
                            } else {
                                cdInst = new tool.Cooldown.CdInst(var79, var88);
                                cd2.fastCheck.set(var79, cdInst);
                                cd2.cdList.push(cdInst);
                            }
                        }
                    }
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
        var cd2: tool.Cooldown;
        var get2: tool.Cooldown.CdInst;
        var cd3: tool.Cooldown;
        var get3: tool.Cooldown.CdInst;
        var s: Float;
        var oldX: Float = (this.cx + this.xr) * 24.0;
        var oldY: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
        super.fixedUpdate();
        if (!this.cd.fastCheck.exists(1719664640)) {
            if (!this.charging && !super.isUnconscious()) {
                if (this.affects[23].length <= 0 && this.cd.fastCheck.exists(2128609280) && super.getOldSkill("multiCharge2").isReady()) {
                    cd2 = this.cd;
                    get2 = cd2.fastCheck.get(2128609280);
                    if (get2 != null) {
                        cd2.cdList.remove(get2);
                        get2.frames = 0.0;
                        cd2.fastCheck.remove(get2.k);
                    }
                    this.stopCharge();
                    super.getOldSkill("multiCharge2").prepare(null);
                }
            }
            if (!this.charging && !super.isUnconscious()) {
                if (this.affects[23].length <= 0 && this.cd.fastCheck.exists(2130706432) && super.getOldSkill("multiCharge3").isReady()) {
                    cd3 = this.cd;
                    get3 = cd3.fastCheck.get(2130706432);
                    if (get3 != null) {
                        cd3.cdList.remove(get3);
                        get3.frames = 0.0;
                        cd3.fastCheck.remove(get3.k);
                    }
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

    public override function getCLID(): Int {
        return en.mob.BatDasher.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        var chargeAng2: Float = this.chargeAng;
        var out2: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out2.size) < (@:privateAccess out2.pos) + 4) {
            (@:privateAccess out2.__expand(0));
        }
        if ((@:privateAccess out2.pos) & 3 == 0) {
            (@:privateAccess out2.b).setF32((@:privateAccess out2.pos), chargeAng2);
        } else {
            var bytesAlignBuffer: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer.setF32(0, chargeAng2);
            ((@:privateAccess out2.b)).blit((@:privateAccess out2.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out2.pos += 4;
        var chargeSpeed2: Float = this.chargeSpeed;
        var out3: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out3.size) < (@:privateAccess out3.pos) + 4) {
            (@:privateAccess out3.__expand(0));
        }
        if ((@:privateAccess out3.pos) & 3 == 0) {
            (@:privateAccess out3.b).setF32((@:privateAccess out3.pos), chargeSpeed2);
        } else {
            var bytesAlignBuffer2: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer2.setF32(0, chargeSpeed2);
            ((@:privateAccess out3.b)).blit((@:privateAccess out3.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out3.pos += 4;
        var remainingDist2: Float = this.remainingDist;
        var out4: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out4.size) < (@:privateAccess out4.pos) + 4) {
            (@:privateAccess out4.__expand(0));
        }
        if ((@:privateAccess out4.pos) & 3 == 0) {
            (@:privateAccess out4.b).setF32((@:privateAccess out4.pos), remainingDist2);
        } else {
            var bytesAlignBuffer3: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer3.setF32(0, remainingDist2);
            ((@:privateAccess out4.b)).blit((@:privateAccess out4.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out4.pos += 4;
        var var86: Int = (this.charging ? 1 : 0);
        var out5: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out5.pos) == (@:privateAccess out5.size)) {
            (@:privateAccess out5.__expand(0));
        }
        var b2: hl.Bytes = (@:privateAccess out5.b);
        var pos2: Int = (@:privateAccess out5.pos);
        @:privateAccess out5.pos = pos2 + 1;
        b2[pos2] = var86;
        var side2: Int = this.side;
        if (side2 >= 0 && side2 < 128) {
            var out6: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out6.pos) == (@:privateAccess out6.size)) {
                (@:privateAccess out6.__expand(0));
            }
            var b3: hl.Bytes = (@:privateAccess out6.b);
            var pos3: Int = (@:privateAccess out6.pos);
            @:privateAccess out6.pos = pos3 + 1;
            b3[pos3] = side2;
        } else {
            var out7: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out7.pos) == (@:privateAccess out7.size)) {
                (@:privateAccess out7.__expand(0));
            }
            var b4: hl.Bytes = (@:privateAccess out7.b);
            var pos4: Int = (@:privateAccess out7.pos);
            @:privateAccess out7.pos = pos4 + 1;
            b4[pos4] = 128;
            var out8: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out8.size) < (@:privateAccess out8.pos) + 4) {
                (@:privateAccess out8.__expand(0));
            }
            (@:privateAccess out8.b).setI32((@:privateAccess out8.pos), side2);
            @:privateAccess out8.pos += 4;
        }
        var fast2: Float = this.fast;
        var out9: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out9.size) < (@:privateAccess out9.pos) + 4) {
            (@:privateAccess out9.__expand(0));
        }
        if ((@:privateAccess out9.pos) & 3 == 0) {
            (@:privateAccess out9.b).setF32((@:privateAccess out9.pos), fast2);
        } else {
            var bytesAlignBuffer4: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer4.setF32(0, fast2);
            ((@:privateAccess out9.b)).blit((@:privateAccess out9.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out9.pos += 4;
        var slow2: Float = this.slow;
        var out10: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out10.size) < (@:privateAccess out10.pos) + 4) {
            (@:privateAccess out10.__expand(0));
        }
        if ((@:privateAccess out10.pos) & 3 == 0) {
            (@:privateAccess out10.b).setF32((@:privateAccess out10.pos), slow2);
        } else {
            var bytesAlignBuffer5: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer5.setF32(0, slow2);
            ((@:privateAccess out10.b)).blit((@:privateAccess out10.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out10.pos += 4;
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("chargeAng");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("chargeSpeed");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("remainingDist");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("charging");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("side");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("fast");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("slow");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.isFinal = hxbit.Serializer.isClassFinal(en.mob.BatDasher.__clid);
        return schema;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.remainingDist = 0.0;
        this.charging = false;
        this.fast = 0.75;
        this.slow = 0.35;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        var float: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.chargeAng = float;
        var float2: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.chargeSpeed = float2;
        var float3: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.remainingDist = float3;
        var input2: haxe.io.Bytes = __ctx.input;
        var inPos2: Int = __ctx.inPos;
        __ctx.inPos = inPos2 + 1;
        this.charging = input2.get(inPos2) != 0;
        var input3: haxe.io.Bytes = __ctx.input;
        var inPos3: Int = __ctx.inPos;
        var var33: Int = inPos3;
        __ctx.inPos = inPos3 + 1;
        var var35: Int = input3.get(inPos3);
        if (var35 == 128) {
            var35 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.side = var35;
        var float4: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.fast = float4;
        var float5: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.slow = float5;
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.BatDasher.__eclids;
    }
}
