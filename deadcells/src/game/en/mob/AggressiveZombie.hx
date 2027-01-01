// This file has been completely decompiled.
package en.mob;

import tool.skill.OldSkill;
import level.LevelMap;
import level.LevelTypes.SpotFlags;
import level.Platform;
import libs.heaps.HParticle;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.SpriteLib;

class AggressiveZombie extends en.Mob {
    public static var METAL_LEG_HIT_FRAME: Int = 24;

    public static function create(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int): en.mob.AggressiveZombie {
        var e: en.mob.AggressiveZombie = new en.mob.AggressiveZombie(lvl, x, y, dmgTier, lifeTier);
        tool.EntityHelper.EntityInit.spawn(e);
    }

    public static var __eclids: Array<Int> = [12368, 32068, 38538];

    public var jumpHit: tool.Area;
    public var swapSkill: OldSkill;
    @:s public var oldDir: Int;
    public var lastFrame: Int = -1;

    public function new(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int) {
        super(lvl, x, y, "AggressiveZombie", dmgTier, lifeTier);
        this.hei = 96.0;
        this.radius = 28.799999999999997;
        super.setAffectResist(8, 0.5);
        this.pfEndMinDist = 1;
    }

    public override function initGfx(): Void {
        super.initGfx();
        var lib: SpriteLib = Assets.lib.get("atlas/AgressiveZombi.atlas");
        super.initSprite(lib, null, 0.5, 0.5, null, true, null, ImageExtender.toNormalMap(hxd.Res.atlas.AgressiveZombi0_n));
        this.spr.get_anim().registerStateAnim("fall", 11, null, function(): Bool {
        var cx: Int;
        var cy: Int;
        var flag: Bool = this._level != null && this.getLevelMap() != null && (this.getLevelMap().hasColl(this.cx, this.cy + 1) && this.yr >= this.getLevelMap().getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && { var value = this.getLevelMap(); var cx = this.cx; var cy = this.cy; cx >= 0 && cx < value.wid && cy >= 0 && cy < value.hei && value.collisions[cx + cy * value.wid] & 512 != 0; });
        if (flag) {
            return false;
        }
        return !(this.collisionMode == CollisionMode.Ladder || this.collisionMode == CollisionMode.WallGrab);
    });
        this.spr.get_anim().registerStateAnim("stun", 10, null, () -> this.affects[8].length > 0 && this.getHighestAffectDurationS(8) > 0.15);
        this.spr.get_anim().registerStateAnim("land", 9, null, function(): Bool {
        var cx: Int;
        var cy: Int;
        var flag: Bool = this._level != null && this.getLevelMap() != null && (this.getLevelMap().hasColl(this.cx, this.cy + 1) && this.yr >= this.getLevelMap().getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && { var value = this.getLevelMap(); var cx = this.cx; var cy = this.cy; cx >= 0 && cx < value.wid && cy >= 0 && cy < value.hei && value.collisions[cx + cy * value.wid] & 512 != 0; });
        if (flag) {
            return this.cd.has("land");
        }
        return false;
    });
        this.spr.get_anim().registerStateAnim("walk", 1, null, this.isWalking);
        this.spr.get_anim().registerStateAnim("idle", 0, null, null);
        this.spr.get_anim().registerTransition("*", "atkLoadA", "idleAtkLoadA", null, null, null);
        this.spr.get_anim().registerTransition("*", "atkLoadB", "idleAtkLoadB", null, null, null);
        this.spr.get_anim().registerTransition("*", "atkLoadC", "idleAtkLoadC", null, null, null);
        this.spr.get_anim().registerTransition("atkA", "*", "atkIdleA", null, null, null);
        this.spr.get_anim().registerTransition("atkB", "*", "atkIdleB", null, null, null);
        this.spr.get_anim().registerTransition("atkC", "*", "atkIdleC", null, null, null);
        this.spr.get_anim().registerTransition("land", "idle", "rise", null, null, null);
        this.spr.get_anim().registerTransition("stun", "idle", "stunIdle", null, null, null);
    }

    public override function setElite(disableEliteSkill: Bool): Void {
        super.setElite(disableEliteSkill);
        this.spr.get_anim().setStateAnimSpeed("walk", 2.0);
    }

    public override function initSkills(): Void {
        super.initSkills();
        var inf: Data.Mob_skill = super.getOldSkillInfos("cc0");
        var atk: tool.skill.OldMobSkill = super.createOldMobSkill(inf);
        atk.canUse = () -> !(this.cd.has("jumping") || this.cd.has("swapping"));
        atk.addFrontRect(inf.radius, 2.0, inf.props.x, null, null);
        atk.dynOnChargeStart = () -> {
        this.spr.get_anim().play(inf.chargeAnim, null, null).loop(null).setSpeed(cast(inf.chargeAnimSpd, Float));
        atk.playChargeSfx(null, null);
        return;
    };
        atk.dynOnAttackAnim = () -> {
        this.spr.get_anim().play(inf.execAnim, null, null).setSpeed(cast(inf.execAnimSpd, Float));
        atk.playReleaseSfx(null, null);
        return;
    };
        atk.dynOnChargeComplete = function(): Void {
            this._level.fx.playEnmAnim("fxAgressiveZombieAtkA/fxAgressiveZombieAtkA", (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, this.dir, cast 1, atk.getCastSpeed(), null);
        };
        atk.dynOnExecute = (this_) -> {
        var absDiff: Float;
        var left: Int;
        var pf: Platform;
        var bump: Float = this.dir * cast(inf.props.bump, Float);
        if (this.life > 0 && !this.destroyed) {
            var signBump: Int = (bump > 0.0 ? 1 : -1);
            var value3: Float = 0.5 + (this.dx + this.bdx + (bump < 0.0 ? -bump : bump)) * 5.0;
            if (this.get_pf() == null) {
                absDiff = 0.0;
            } else {
                var cellX: Float = this.cx + this.xr;
                if (signBump == -1) {
                    left = this.get_pf().left;
                } else {
                    pf = this.get_pf();
                    left = pf.left + pf.wid - 1 + 1;
                }
                absDiff = hxd.Math.abs((cellX - left : Float));
            }
            if (value3 < absDiff) {
                this.bump(bump, 0.0, true);
            }
        }
        var oldSkill: OldSkill = this.getOldSkill("cc1");
        if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
            throw "Not a OldMobSkill: " + "cc1";
        }
        this.queueAttack(Std.downcast(oldSkill, tool.skill.OldMobSkill), false, null);
        this._level.viewport.shakeS(0.0, 0.4, 0.2);
        return;
    };
        atk.dynOnTouchEntity = (this_) -> {
        var fn: ((Int, Int) -> Bool);
        var this2: Entity = this;
        var tr0_var361_2: Bool;
        tr0_var361_2 = this.sightCheck(this_);
        if (tr0_var361_2) {
            tool.atk.AttackUtils.createFromMobAndHit(this, inf.power, null, this_);
        }
        return;
    };
        var inf1: Data.Mob_skill = super.getOldSkillInfos("cc1");
        var atk1: tool.skill.OldMobSkill = super.createOldMobSkill(inf1);
        atk1.addFrontRect(inf1.radius, 2.0, inf1.props.x, null, null);
        atk1.dynOnChargeStart = () -> {
        this.spr.get_anim().play(inf1.chargeAnim, null, null).loop(null).setSpeed(cast(inf1.chargeAnimSpd, Float));
        atk1.playChargeSfx(null, null);
        return;
    };
        atk1.dynOnAttackAnim = () -> {
        this.spr.get_anim().play(inf1.execAnim, null, null).setSpeed(cast(inf1.execAnimSpd, Float));
        atk1.playReleaseSfx(null, null);
        return;
    };
        atk1.dynOnChargeComplete = function(): Void {
            this._level.fx.playEnmAnim("fxAgressiveZombieAtkB/fxAgressiveZombieAtkB", (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, this.dir, cast 1, atk1.getCastSpeed(), null);
        };
        atk1.dynOnExecute = (inf) -> {
        var absDiff: Float;
        var left: Int;
        var pf: Platform;
        var bump: Float = this.dir * cast(inf1.props.bump, Float);
        if (this.life > 0 && !this.destroyed) {
            var signBump: Int = (bump > 0.0 ? 1 : -1);
            var value3: Float = 0.5 + (this.dx + this.bdx + (bump < 0.0 ? -bump : bump)) * 5.0;
            if (this.get_pf() == null) {
                absDiff = 0.0;
            } else {
                var cellX: Float = this.cx + this.xr;
                if (signBump == -1) {
                    left = this.get_pf().left;
                } else {
                    pf = this.get_pf();
                    left = pf.left + pf.wid - 1 + 1;
                }
                absDiff = hxd.Math.abs((cellX - left : Float));
            }
            if (value3 < absDiff) {
                this.bump(bump, 0.0, true);
            }
        }
        var oldSkill: OldSkill = this.getOldSkill("cc2");
        if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
            throw "Not a OldMobSkill: " + "cc2";
        }
        this.queueAttack(Std.downcast(oldSkill, tool.skill.OldMobSkill), false, null);
        this._level.viewport.shakeS(0.0, 0.3, 0.2);
        return;
    };
        atk1.dynOnTouchEntity = (inf) -> {
        var fn: ((Int, Int) -> Bool);
        var this2: Entity = this;
        var tr0_var361_2: Bool;
        tr0_var361_2 = this.sightCheck(inf);
        if (tr0_var361_2) {
            tool.atk.AttackUtils.createFromMobAndHit(this, inf1.power, null, inf);
        }
        return;
    };
        var inf2: Data.Mob_skill = super.getOldSkillInfos("cc2");
        var atk2: tool.skill.OldMobSkill = super.createOldMobSkill(inf2);
        atk2.addFrontRect(inf2.radius, 2.0, inf2.props.x, null, null);
        atk2.dynOnChargeStart = () -> {
        this.spr.get_anim().play(inf2.chargeAnim, null, null).loop(null).setSpeed(cast(inf2.chargeAnimSpd, Float));
        atk2.playChargeSfx(null, null);
        return;
    };
        atk2.dynOnAttackAnim = () -> {
        this.spr.get_anim().play(inf2.execAnim, null, null).setSpeed(cast(inf2.execAnimSpd, Float));
        atk2.playReleaseSfx(null, null);
        return;
    };
        atk2.dynOnChargeComplete = function(): Void {
            this._level.fx.playEnmAnim("fxAgressiveZombieAtkA/fxAgressiveZombieAtkA", (this.cx + this.xr) * 24.0 + this.dir * 20, (this.cy + this.yr) * 24.0, this.dir, cast 1, atk2.getCastSpeed(), null);
        };
        atk2.dynOnExecute = (inf) -> {
        var absDiff: Float;
        var left: Int;
        var pf: Platform;
        var bump: Float = this.dir * cast(inf2.props.bump, Float);
        if (this.life > 0 && !this.destroyed) {
            var signBump: Int = (bump > 0.0 ? 1 : -1);
            var value3: Float = 0.5 + (this.dx + this.bdx + (bump < 0.0 ? -bump : bump)) * 5.0;
            if (this.get_pf() == null) {
                absDiff = 0.0;
            } else {
                var cellX: Float = this.cx + this.xr;
                if (signBump == -1) {
                    left = this.get_pf().left;
                } else {
                    pf = this.get_pf();
                    left = pf.left + pf.wid - 1 + 1;
                }
                absDiff = hxd.Math.abs((cellX - left : Float));
            }
            if (value3 < absDiff) {
                this.bump(bump, 0.0, true);
            }
        }
        var oldSkill: OldSkill = this.getOldSkill("cc3");
        if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
            throw "Not a OldMobSkill: " + "cc3";
        }
        this.queueAttack(Std.downcast(oldSkill, tool.skill.OldMobSkill), false, null);
        this._level.viewport.shakeS(0.0, 0.3, 0.2);
        return;
    };
        atk2.dynOnTouchEntity = (inf) -> {
        var fn: ((Int, Int) -> Bool);
        var this2: Entity = this;
        var tr0_var361_2: Bool;
        tr0_var361_2 = this.sightCheck(inf);
        if (tr0_var361_2) {
            tool.atk.AttackUtils.createFromMobAndHit(this, inf2.power, null, inf);
        }
        return;
    };
        var inf3: Data.Mob_skill = super.getOldSkillInfos("cc3");
        var atk3: tool.skill.OldMobSkill = super.createOldMobSkill(inf3);
        atk3.addFrontRect(inf3.radius, 2.0, inf3.props.x, null, null);
        atk3.dynOnChargeStart = () -> {
        if (!this.moveBlocked()) {
            this.lookAt(this.aTarget);
        }
        this.spr.get_anim().play(inf3.chargeAnim, null, null).loop(null).setSpeed(cast(inf3.chargeAnimSpd, Float));
        atk3.playChargeSfx(null, null);
        return;
    };
        atk3.dynOnAttackAnim = () -> {
        this.spr.get_anim().play(inf3.execAnim, null, null).setSpeed(cast(inf3.execAnimSpd, Float)).stopOnLastFrame();
        atk3.playReleaseSfx(null, null);
        return;
    };
        atk3.dynOnChargeComplete = function(): Void {
            this._level.fx.playEnmAnim("fxAgressiveZombieAtkC/fxAgressiveZombieAtkC", (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, this.dir, cast 1, atk3.getCastSpeed(), null);
        };
        atk3.dynOnExecute = (inf) -> {
        var left: Float;
        var left2: Int;
        var pf: Platform;
        var bump: Float = this.dir * cast(inf3.props.bump, Float);
        if (this.life > 0 && !this.destroyed) {
            var signBump: Int = (bump > 0.0 ? 1 : -1);
            var value4: Float = 0.5 + (this.dx + this.bdx + (bump < 0.0 ? -bump : bump)) * 5.0;
            if (this.get_pf() == null) {
                left = 0.0;
            } else {
                var cellX: Float = this.cx + this.xr;
                if (signBump == -1) {
                    left2 = this.get_pf().left;
                } else {
                    pf = this.get_pf();
                    left2 = pf.left + pf.wid - 1 + 1;
                }
                left = hxd.Math.abs((cellX - left2 : Float));
            }
            if (value4 < left) {
                this.bump(bump, 0.0, true);
            }
        }
        this._level.viewport.shakeS(0.0, 0.6, 0.5);
        this._level.fx.landHeavy((this.cx + this.xr) * 24.0 + this.dir * 85, (this.cy + this.yr) * 24.0, null, null);
        atk3.playHitSfx(null, null);
        this.cd.setF("swapLock", inf3.lockAiAfter * this.cd.baseFps, false);
        return;
    };
        atk3.dynOnTouchEntity = (inf) -> {
        var fn: ((Int, Int) -> Bool);
        var this2: Entity = this;
        var tr0_var361_2: Bool;
        tr0_var361_2 = this.sightCheck(inf);
        if (tr0_var361_2) {
            tool.atk.AttackUtils.createFromMobAndHit(this, inf3.power, null, inf);
        }
        return;
    };
        var inf4: Data.Mob_skill = super.getOldSkillInfos("jump");
        var atk4: tool.skill.OldMobSkill = super.createOldMobSkill(inf4);
        atk4.addFrontRect(cast(inf4.props.distance, Float), 3.0, cast 3, null, null);
        atk4.canUseOn = (e) -> this.get_pf() != null && e.get_pf() == this.get_pf();
        atk4.dynOnExecute = (inf) -> {
        this.resetQueuedOldSkill();
        this.spr.get_anim().play(inf4.execAnim, null, null).setSpeed(cast(inf4.execAnimSpd, Float));
        this._level.fx.jumpFrom((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, this.dir, 16711680);
        var fx: HParticle = this._level.fx.playAnimOld("fxAirDash", (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, 1, 0.5, cast 1, false);
        fx.a = 0.4;
        var fxT: h2d.Tile = fx.t;
        fxT.dx = -Std.int(0.5 * fxT.width);
        fxT.dy = -Std.int(0.7 * fxT.height);
        fx.animXr = 0.5;
        fx.animYr = 0.7;
        if (!this.moveBlocked()) {
            this.get_mvWalk().hJump(this.dir * (cast(inf4.props.distance, Float) + 3.0), 1.2, cast(inf4.props.speed, Float), false);
        }
        this.cd.setF("jumping", this.cd.baseFps, false);
        atk4.playReleaseSfx(null, null);
        return;
    };
        atk4.dynOnChargeStart = () -> {
        atk4.playChargeSfx(null, null);
        this.spr.get_anim().play(inf4.chargeAnim, null, null).loop(null).setSpeed(cast(inf4.chargeAnimSpd, Float));
        return;
    };
        this.jumpHit = new tool.Area(38.400000000000006, cast 72);
        this.jumpHit.setRelativePos(this, this.jumpHit.widPx / 24.0 * 24.0 * 0.5, 0.0);
        var inf5: Data.Mob_skill = super.getOldSkillInfos("swap");
        var s: OldSkill = super.createOldSkill(inf5.id, null);
        var atk5: tool.skill.OldMobSkill = super.createOldMobSkill(inf5);
        this.swapSkill = s;
        s.setTimers(inf5.charge, inf5.coolDown, inf5.lockAiAfter);
        s.dynOnExecute = (inf) -> {
        this._level.fx.chargeStarFree((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 0.5, 2654423);
        if (!this.moveBlocked()) {
            this._level.fx.entityHorizontalTeleport(this, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, (cast(s.data, Int) + 0.5) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 2654423);
            this.cancelVelocities();
            this.get_mvWalk().hJump((cast(s.data, Int) : Int) - this.cx, 0.33, cast(inf5.props.speed, Float), false);
            this.disableRepellingForS(cast(inf5.props.duration, Float), true);
            this.setAffectS(5, cast(inf5.props.duration, Float));
            var aTarget: Entity = this.aTarget;
            this.dir = -(aTarget == null ? this.dir : ((this.cx + this.xr : Float) * 24.0 > (aTarget.cx + aTarget.xr) * 24.0 ? -1 : 1));
            this.cd.setF("swapping", cast(inf5.props.duration, Float) * this.cd.baseFps, false);
            this.aTarget.cd.setF("suspendAutoAim", 1.5 * this.aTarget.cd.baseFps, false);
            atk5.playReleaseSfx(null, null);
            this.resetQueuedOldSkill();
        }
        return;
    };
    }

    public override function canBeHitBy(by: Entity): Bool {
        if (super.canBeHitBy(by)) {
            return !this.cd.has("swapping");
        }
        return false;
    }

    public override function onLand(floors: Float): Void {
        super.onLand(floors);
        if (this.cd.has("jumping")) {
            this.stopJumping();
        }
    }

    public override function getMoveSpeedMul(): Float {
        var moveSpeedMul: Float = super.getMoveSpeedMul();
        var inRange: Bool;
        if (this.spr.groupName == "walk") {
            var diff: Int = this.spr.frame - en.mob.AggressiveZombie.METAL_LEG_HIT_FRAME;
            inRange = (diff < 0 ? -diff : diff) <= 2;
        } else {
            inRange = false;
        }
        return moveSpeedMul * (inRange ? 0.34 : 1.0);
    }

    public override function isMovingAtWalkSpeed(): Bool {
        var dx2: Float = this.dx;
        return (dx2 < 0.0 ? -dx2 : dx2) >= 0.01;
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        if (this.cd.has("swapping") && !this.cd.hasSetS("swapFx", 0.03, false)) {
            tool.OnionSkin.fromEntity(this, null, 2654423, 0.2);
        }
        var flag: Bool;
        if (this.cd.has("jumping")) {
            var cd3: tool.Cooldown = this.cd;
            var frames: Float = 0.03 * this.cd.baseFps;
            var flag2: Bool;
            if (cd3.has("jumpFx")) {
                flag2 = true;
            } else {
                cd3.setF("jumpFx", frames, false);
                flag2 = false;
            }
            flag = !flag2;
        } else {
            flag = false;
        }
        if (flag) {
            tool.OnionSkin.fromEntity(this, null, 16711680, 0.2);
            this._level.fx.tailLine(this, 16711680, 0.7, 3.0, null);
        }
        if (this.spr.groupName == "walk" && this.spr.frame != this.lastFrame && this.spr.frame == en.mob.AggressiveZombie.METAL_LEG_HIT_FRAME) {
            this._level.fx.metalOnGround((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, 1711940, 11376235);
            this._level.lAudio.playEventAt(hxd.Res.sfx.env.hit_broadsword, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, 0.6, null, null);
            var hero2: en.Hero = pr.Game.ME.hero;
            var flag3: Bool;
            if (hero2._level != null) {
                var levelMap: LevelMap = hero2.getLevelMap();
                if (levelMap != null) {
                    var levelMap2: LevelMap = hero2.getLevelMap();
                    var belowHeroCy: Int = hero2.cy + 1;
                    if (levelMap2.hasColl(hero2.cx, belowHeroCy) && hero2.yr >= hero2.getLevelMap().getGroundYr(hero2.cx, hero2.cy, hero2.xr, hero2.yr) && hero2.dy == 0.0) {
                        flag3 = true;
                    } else if (!hero2.ignoreSlopes && Math.abs(hero2.dy) < 0.1) {
                        var levelMap3: LevelMap = hero2.getLevelMap();
                        flag3 = hero2.cx >= 0 && hero2.cx < levelMap3.wid && hero2.cy >= 0 && hero2.cy < levelMap3.hei && levelMap3.collisions[hero2.cx + hero2.cy * levelMap3.wid] & 512 != 0;
                    } else {
                        flag3 = false;
                    }
                } else {
                    flag3 = false;
                }
            } else {
                flag3 = false;
            }
            var inRange: Bool;
            if (flag3) {
                var hero3: en.Hero = pr.Game.ME.hero;
                var absDy: Float;
                if (hero3 == null) {
                    absDy = 99999.0;
                } else {
                    var dy: Float = this.cy + this.yr - (hero3.cy + hero3.yr);
                    absDy = (dy < 0.0 ? -dy : dy);
                }
                inRange = absDy < 3.0;
            } else {
                inRange = false;
            }
            if (inRange) {
                var hero4: en.Hero = pr.Game.ME.hero;
                var absDx: Float;
                if (hero4 == null) {
                    absDx = 99999.0;
                } else {
                    var dx: Float = this.cx + this.xr - (hero4.cx + hero4.xr);
                    absDx = (dx < 0.0 ? -dx : dx);
                }
                var diff: Float = absDx - cast(this.infos.props.near, Float);
                var propsFar: Float = cast(this.infos.props.far, Float);
                if (this._infos == null) {
                    this._infos = Data.mob.byId.get(this.type);
                }
                var propsFar2: Float;
                if (diff < 0.0) {
                    propsFar2 = 0.0;
                } else {
                    if (propsFar < diff) {
                        propsFar2 = propsFar;
                    } else {
                        propsFar2 = diff;
                    }
                }
                var t: Float = propsFar2 / cast(this._infos.props.far, Float);
                var bumpForce: Float = -1.0 * t + 1.0;
                this._level.viewport.bumpAng(-1.57, bumpForce);
            }
        }
        this.lastFrame = this.spr.frame;
        if (this.spr.groupName == "atkC" && !this.aiLocked()) {
            this.spr.get_anim().stopWithStateAnims();
        }
    }

    public override function aiLocked(): Bool {
        if (!super.aiLocked()) {
            if (!this.cd.has("jumping")) {
                return this.cd.has("swapping");
            }
            return true;
        }
        return true;
    }

    public function stopEverything(): Void {
        ui.Console.ME.flags.exists("aggTel");
        for (s in this.oldSkills) {
            if (s.chargeF > 0.0) {
                s.interrupt();
                s.resetCoolDown();
            }
        }
        this.move.stop();
        if (this.delayedVolte != null) {
            super.onDelayedVolteCancel();
            this.delayedVolte = null;
        }
        super.resetQueuedOldSkill();
        this.spr.get_anim().stopWithStateAnims();
        this.spr.get_anim().clearOverlapAnim();
    }

    public function stopJumping(): Void {
        if (!this.cd.has("jumping")) {
            return;
        }
        this.cd.unset("jumping");
        var cd3: tool.Cooldown = this.cd;
        cd3.setS("land", (super.getOldSkillInfos("jump").lockAiAfter - 0.15), false);
        super.lockAiS(super.getOldSkillInfos("jump").lockAiAfter);
        this._level.viewport.shakeS(0.0, 0.4, 0.6);
        if (super.distToGroundCase() <= 1.5) {
            super.getOldSkill("jump").playHitSfx(null, null);
            this._level.fx.landHeavy((this.cx + this.xr) * 24.0, (this.getLevelMap().getGroundY(this.cx, this.cy) + 1) * 24, null, null);
        }
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        for (trap in this._level.getEntities(en.LevelTrap)) {
            if ((Std.is(trap, en.ltrap.Spikes) || Std.is(trap, en.ltrap.AutoRetractableSpikes) || Std.is(trap, en.ltrap.RetractableSpikes) || Std.is(trap, en.ltrap.TriggeredSpikes) || Std.is(trap, en.ltrap.RetractableSpikesChallenge)) && trap.cx == this.cx && trap.cy == this.cy) {
                trap.onTouch(this);
            }
        }
        if (this.cd.has("jumping")) {
            var lastStablePt: tool.CPoint = this.lastStablePt;
            var cx2: Int = this.cx;
            var levelMap: LevelMap = this.getLevelMap();
            var groundY: Int = levelMap.getGroundY(this.cx, this.cy);
            lastStablePt.cx = cx2;
            lastStablePt.cy = groundY;
            if (super.isUnconscious() || super.moveBlocked()) {
                var cd3: tool.Cooldown = this.cd;
                cd3.unset("jumping");
            }
            var e: tool.Team.TeamIterator;
            if (this._team == null) {
                e = null;
            } else {
                var team: tool.Team = this._team;
                e = team.opponentsIterator.reset(team);
            }
            while (e.hasNext()) {
                var e: Entity = e.next();
                var value: Float;
                var flag: Bool;
                if (e.life > 0 && !e.destroyed) {
                    var jumpHit: tool.Area = this.jumpHit;
                    if (e.life > 0 && !e.destroyed) {
                        if (e.useRectHitbox) {
                            if (jumpHit.isCircle) {
                                var rpHit0Var17: Float;
                                if (jumpHit.relativeTo == null) {
                                    rpHit0Var17 = jumpHit.x;
                                } else {
                                    var rpHit0Relativeto2: Entity = jumpHit.relativeTo;
                                    rpHit0Var17 = (rpHit0Relativeto2.cx + rpHit0Relativeto2.xr) * 24.0 + jumpHit.x * jumpHit.relativeTo.dir;
                                }
                                var rpHit0Var22: Bool;
                                if (rpHit0Var17 >= (e.cx + e.xr) * 24.0 - e.radius - jumpHit.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                    var rpHit0Var64: Float;
                                    if (jumpHit.relativeTo == null) {
                                        rpHit0Var64 = jumpHit.x;
                                    } else {
                                        var rpHit0Relativeto3: Entity = jumpHit.relativeTo;
                                        rpHit0Var64 = (rpHit0Relativeto3.cx + rpHit0Relativeto3.xr) * 24.0 + jumpHit.x * jumpHit.relativeTo.dir;
                                    }
                                    rpHit0Var22 = rpHit0Var64 < (e.cx + e.xr) * 24.0 + e.radius + jumpHit.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    rpHit0Var22 = false;
                                }
                                var rpHit0Var26: Bool;
                                if (rpHit0Var22) {
                                    var rpHit0Var95: Float;
                                    if (jumpHit.relativeTo == null) {
                                        rpHit0Var95 = jumpHit.y;
                                    } else {
                                        if (jumpHit.relativeTo.affects[0].length > 0) {
                                            var rpHit0Relativeto4: Entity = jumpHit.relativeTo;
                                            rpHit0Var95 = (rpHit0Relativeto4.cy + rpHit0Relativeto4.yr) * 24.0 - jumpHit.relativeTo.hei * 0.5 + jumpHit.y;
                                        } else {
                                            var rpHit0Relativeto5: Entity = jumpHit.relativeTo;
                                            rpHit0Var95 = (rpHit0Relativeto5.cy + rpHit0Relativeto5.yr) * 24.0 - rpHit0Relativeto5.hei * 0.5 + jumpHit.y;
                                        }
                                    }
                                    rpHit0Var26 = rpHit0Var95 >= (e.cy + e.yr) * 24.0 - e.hei * 0.5 - e.hei * 0.5 - jumpHit.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    rpHit0Var26 = false;
                                }
                                if (rpHit0Var26) {
                                    var rpHit0Var153: Float;
                                    if (jumpHit.relativeTo == null) {
                                        rpHit0Var153 = jumpHit.y;
                                    } else {
                                        if (jumpHit.relativeTo.affects[0].length > 0) {
                                            var rpHit0Relativeto6: Entity = jumpHit.relativeTo;
                                            rpHit0Var153 = (rpHit0Relativeto6.cy + rpHit0Relativeto6.yr) * 24.0 - jumpHit.relativeTo.hei * 0.5 + jumpHit.y;
                                        } else {
                                            var rpHit0Relativeto7: Entity = jumpHit.relativeTo;
                                            rpHit0Var153 = (rpHit0Relativeto7.cy + rpHit0Relativeto7.yr) * 24.0 - rpHit0Relativeto7.hei * 0.5 + jumpHit.y;
                                        }
                                    }
                                    flag = rpHit0Var153 < (e.cy + e.yr) * 24.0 - e.hei * 0.5 + e.hei * 0.5 + jumpHit.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    flag = false;
                                }
                            } else {
                                var rpHit0Var215: Float;
                                if (jumpHit.relativeTo == null) {
                                    rpHit0Var215 = jumpHit.x;
                                } else {
                                    var rpHit0Relativeto8: Entity = jumpHit.relativeTo;
                                    rpHit0Var215 = (rpHit0Relativeto8.cx + rpHit0Relativeto8.xr) * 24.0 + jumpHit.x * jumpHit.relativeTo.dir;
                                }
                                var rpHit0Var266: Bool;
                                if (rpHit0Var215 >= (e.cx + e.xr) * 24.0 - e.radius - jumpHit.widPx * 0.5) {
                                    var rpHit0Var241: Float;
                                    if (jumpHit.relativeTo == null) {
                                        rpHit0Var241 = jumpHit.x;
                                    } else {
                                        var rpHit0Relativeto9: Entity = jumpHit.relativeTo;
                                        rpHit0Var241 = (rpHit0Relativeto9.cx + rpHit0Relativeto9.xr) * 24.0 + jumpHit.x * jumpHit.relativeTo.dir;
                                    }
                                    rpHit0Var266 = rpHit0Var241 < (e.cx + e.xr) * 24.0 + e.radius + jumpHit.widPx * 0.5;
                                } else {
                                    rpHit0Var266 = false;
                                }
                                var rpHit0Var321: Bool;
                                if (rpHit0Var266) {
                                    var rpHit0Var268: Float;
                                    if (jumpHit.relativeTo == null) {
                                        rpHit0Var268 = jumpHit.y;
                                    } else {
                                        if (jumpHit.relativeTo.affects[0].length > 0) {
                                            var rpHit0Relativeto10: Entity = jumpHit.relativeTo;
                                            rpHit0Var268 = (rpHit0Relativeto10.cy + rpHit0Relativeto10.yr) * 24.0 - jumpHit.relativeTo.hei * 0.5 + jumpHit.y;
                                        } else {
                                            var rpHit0Relativeto11: Entity = jumpHit.relativeTo;
                                            rpHit0Var268 = (rpHit0Relativeto11.cy + rpHit0Relativeto11.yr) * 24.0 - rpHit0Relativeto11.hei * 0.5 + jumpHit.y;
                                        }
                                    }
                                    rpHit0Var321 = rpHit0Var268 >= (e.cy + e.yr) * 24.0 - e.hei * 0.5 - e.hei * 0.5 - jumpHit.heiPx * 0.5;
                                } else {
                                    rpHit0Var321 = false;
                                }
                                if (rpHit0Var321) {
                                    var rpHit0Var323: Float;
                                    if (jumpHit.relativeTo == null) {
                                        rpHit0Var323 = jumpHit.y;
                                    } else {
                                        if (jumpHit.relativeTo.affects[0].length > 0) {
                                            var rpHit0Relativeto12: Entity = jumpHit.relativeTo;
                                            rpHit0Var323 = (rpHit0Relativeto12.cy + rpHit0Relativeto12.yr) * 24.0 - jumpHit.relativeTo.hei * 0.5 + jumpHit.y;
                                        } else {
                                            var rpHit0Relativeto13: Entity = jumpHit.relativeTo;
                                            rpHit0Var323 = (rpHit0Relativeto13.cy + rpHit0Relativeto13.yr) * 24.0 - rpHit0Relativeto13.hei * 0.5 + jumpHit.y;
                                        }
                                    }
                                    flag = rpHit0Var323 < (e.cy + e.yr) * 24.0 - e.hei * 0.5 + e.hei * 0.5 + jumpHit.heiPx * 0.5;
                                } else {
                                    flag = false;
                                }
                            }
                        } else {
                            if (jumpHit.isCircle) {
                                var rpHit0Var16: Float;
                                if (jumpHit.relativeTo == null) {
                                    rpHit0Var16 = jumpHit.x;
                                } else {
                                    var rpHit0Relativeto14: Entity = jumpHit.relativeTo;
                                    rpHit0Var16 = (rpHit0Relativeto14.cx + rpHit0Relativeto14.xr) * 24.0 + jumpHit.x * jumpHit.relativeTo.dir;
                                }
                                var rpHit0Var396: Float;
                                if (jumpHit.relativeTo == null) {
                                    rpHit0Var396 = jumpHit.y;
                                } else {
                                    if (jumpHit.relativeTo.affects[0].length > 0) {
                                        var rpHit0Relativeto15: Entity = jumpHit.relativeTo;
                                        rpHit0Var396 = (rpHit0Relativeto15.cy + rpHit0Relativeto15.yr) * 24.0 - jumpHit.relativeTo.hei * 0.5 + jumpHit.y;
                                    } else {
                                        var rpHit0Relativeto16: Entity = jumpHit.relativeTo;
                                        rpHit0Var396 = (rpHit0Relativeto16.cy + rpHit0Relativeto16.yr) * 24.0 - rpHit0Relativeto16.hei * 0.5 + jumpHit.y;
                                    }
                                }
                                var rpHit0Var438: Float = (e.cx + e.xr) * 24.0;
                                var rpHit0Var448: Float = (e.cy + e.yr) * 24.0 - e.hei * 0.5;
                                flag = (rpHit0Var16 - rpHit0Var438) * (rpHit0Var16 - rpHit0Var438) + (rpHit0Var396 - rpHit0Var448) * (rpHit0Var396 - rpHit0Var448) <= (jumpHit.widPx / 24.0 * 24.0 * 0.5 + e.radius) * (jumpHit.widPx / 24.0 * 24.0 * 0.5 + e.radius);
                            } else {
                                var rpHit0Var476: Float;
                                if (jumpHit.relativeTo == null) {
                                    rpHit0Var476 = jumpHit.x;
                                } else {
                                    var rpHit0Relativeto17: Entity = jumpHit.relativeTo;
                                    rpHit0Var476 = (rpHit0Relativeto17.cx + rpHit0Relativeto17.xr) * 24.0 + jumpHit.x * jumpHit.relativeTo.dir;
                                }
                                var rpHit0Var534: Bool;
                                if ((e.cx + e.xr) * 24.0 >= rpHit0Var476 - jumpHit.widPx * 0.5 - e.radius * 0.75) {
                                    var rpHit0Var506: Float;
                                    if (jumpHit.relativeTo == null) {
                                        rpHit0Var506 = jumpHit.x;
                                    } else {
                                        var rpHit0Relativeto18: Entity = jumpHit.relativeTo;
                                        rpHit0Var506 = (rpHit0Relativeto18.cx + rpHit0Relativeto18.xr) * 24.0 + jumpHit.x * jumpHit.relativeTo.dir;
                                    }
                                    rpHit0Var534 = (e.cx + e.xr) * 24.0 < rpHit0Var506 + jumpHit.widPx * 0.5 + e.radius * 0.75;
                                } else {
                                    rpHit0Var534 = false;
                                }
                                var rpHit0Var592: Bool;
                                if (rpHit0Var534) {
                                    var rpHit0Var537: Float;
                                    if (jumpHit.relativeTo == null) {
                                        rpHit0Var537 = jumpHit.y;
                                    } else {
                                        if (jumpHit.relativeTo.affects[0].length > 0) {
                                            var rpHit0Relativeto19: Entity = jumpHit.relativeTo;
                                            rpHit0Var537 = (rpHit0Relativeto19.cy + rpHit0Relativeto19.yr) * 24.0 - jumpHit.relativeTo.hei * 0.5 + jumpHit.y;
                                        } else {
                                            var rpHit0Relativeto20: Entity = jumpHit.relativeTo;
                                            rpHit0Var537 = (rpHit0Relativeto20.cy + rpHit0Relativeto20.yr) * 24.0 - rpHit0Relativeto20.hei * 0.5 + jumpHit.y;
                                        }
                                    }
                                    rpHit0Var592 = (e.cy + e.yr) * 24.0 - e.hei * 0.5 >= rpHit0Var537 - jumpHit.heiPx * 0.5 - e.radius * 0.75;
                                } else {
                                    rpHit0Var592 = false;
                                }
                                if (rpHit0Var592) {
                                    var rpHit0Var595: Float;
                                    if (jumpHit.relativeTo == null) {
                                        rpHit0Var595 = jumpHit.y;
                                    } else {
                                        if (jumpHit.relativeTo.affects[0].length > 0) {
                                            var rpHit0Relativeto21: Entity = jumpHit.relativeTo;
                                            rpHit0Var595 = (rpHit0Relativeto21.cy + rpHit0Relativeto21.yr) * 24.0 - jumpHit.relativeTo.hei * 0.5 + jumpHit.y;
                                        } else {
                                            var rpHit0Relativeto22: Entity = jumpHit.relativeTo;
                                            rpHit0Var595 = (rpHit0Relativeto22.cy + rpHit0Relativeto22.yr) * 24.0 - rpHit0Relativeto22.hei * 0.5 + jumpHit.y;
                                        }
                                    }
                                    flag = (e.cy + e.yr) * 24.0 - e.hei * 0.5 < rpHit0Var595 + jumpHit.heiPx * 0.5 + e.radius * 0.75;
                                } else {
                                    flag = false;
                                }
                            }
                        }
                    } else {
                        flag = false;
                    }
                } else {
                    flag = false;
                }
                var noSetF: Bool = flag && !this.cd.hasSetF("jumpAtk" + e.__uid, 2.0 * this.cd.baseFps, false);
                if (noSetF && !super.moveBlocked()) {
                    var oldSkillInfos: Data.Mob_skill = super.getOldSkillInfos("jump");
                    var power: Dynamic = oldSkillInfos.power;
                    var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMobAndHit(this, power, null, e);
                    if (a.isSuccess()) {
                        var dir2: Int = this.dir;
                        var dir3: Float = dir2;
                        value = 0.6;
                        e.bump(dir3 * value, -0.04, null);
                    } else {
                        if (a.hitResult == HitResult.Block) {
                            this.stopJumping();
                            super.get_mvWalk().cancelJump();
                            var dir4: Int = this.dir;
                            var dir5: Float = dir4;
                            value = 0.03;
                            e.bump(dir5 * value, 0.0, null);
                        }
                    }
                }
            }
        }
        var flag3: Bool = this._level != null && this.getLevelMap() != null && (this.getLevelMap().hasColl(this.cx, this.cy + 1) && this.yr >= this.getLevelMap().getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && ({ var slopeMap: LevelMap = this.getLevelMap(); var slopeX: Int = this.cx; var slopeY: Int = this.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
        var aTargetAlive: Bool;
        if (flag3 && !super.isUnconscious() && this.affects[23].length <= 0 && this.aTarget != null) {
                var aTarget2: Entity = this.aTarget;
                aTargetAlive = aTarget2.life > 0 && !aTarget2.destroyed;
        } else {
            aTargetAlive = false;
        }
        var flag5: Bool;
        if (aTargetAlive && Std.is(this.aTarget, en.Hero) && (cast this.aTarget : en.Hero).isChargingSkill()) {
            var aTarget3: Entity = this.aTarget;
            var dir6: Int = this.dir;
            var dir: Int;
            if (aTarget3 == null) { dir = this.dir; } else if ((this.cx + this.xr) * 24.0 > (aTarget3.cx + aTarget3.xr) * 24.0) { dir = -1; } else { dir = 1; }
            flag5 = dir6 == dir;
        } else {
            flag5 = false;
        }
        var inRange2: Bool;
        if (flag5 && this.swapSkill.isReady() && !this.cd.has("jumping") && !this.cd.has("swapping") && !this.cd.has("swapLock")) {
            var aTarget4: Entity = this.aTarget;
            var dist: Float;
            if (aTarget4 == null) {
                dist = 99999.0;
            } else {
                var distSq: Float;
                if (aTarget4 == null) {
                    distSq = 99999.0;
                } else {
                    var rpHalf = 0.020833333333333332;
                    var dx: Float = this.cx + this.xr - (aTarget4.cx + aTarget4.xr);
                    var centerY: Float = this.cy + this.yr - rpHalf * this.hei - (aTarget4.cy + aTarget4.yr - rpHalf * aTarget4.hei);
                    distSq = dx * dx + centerY * centerY;
                }
                dist = Math.sqrt(distSq);
            }
            inRange2 = dist <= cast(super.getOldSkillInfos("swap").props.triggerDistance, Float);
        } else {
            inRange2 = false;
        }
        var inRange: Bool;
        if (inRange2) {
            var dy: Float = this.cy - this.aTarget.cy;
            inRange = (dy < 0.0 ? -dy : dy) <= 2.0;
        } else {
            inRange = false;
        }
        if (inRange) {
            var inf: Data.Mob_skill = super.getOldSkillInfos("swap");
            var aTarget5: Entity = this.aTarget;
            var aTarget6: Entity = this.aTarget;
            var dir7: Int;
            if (aTarget6 == null) { dir7 = this.dir; } else if ((this.cx + this.xr) * 24.0 > (aTarget6.cx + aTarget6.xr) * 24.0) { dir7 = -1; } else { dir7 = 1; }
            var absDiff: Float;
            if (aTarget5.get_pf() == null) {
                absDiff = 0.0;
            } else {
                var aTargetCellX: Float = aTarget5.cx + aTarget5.xr;
                var left: Int;
                if (dir7 == -1) {
                    left = aTarget5.get_pf().left;
                } else {
                    var pf: Platform = aTarget5.get_pf();
                    left = pf.left + pf.wid - 1 + 1;
                }
                var diff: Float = aTargetCellX - left;
                absDiff = (diff < 0.0 ? -diff : diff);
            }
            if (absDiff >= 2.0) {
                this.stopEverything();
                var aTarget7: Entity = this.aTarget;
                var aTargetCx: Float = this.aTarget.cx;
                var dir8: Int;
                if (aTarget7 == null) { dir8 = this.dir; } else if ((this.cx + this.xr) * 24.0 > (aTarget7.cx + aTarget7.xr) * 24.0) { dir8 = -1; } else { dir8 = 1; }
                this.swapSkill.prepare(Std.int(aTargetCx + dir8 * cast(inf.props.distance, Float)));
                var cd5: tool.Cooldown = this.cd;
                cd5.setF("swapLock", 1.2 * this.cd.baseFps, false);
            }
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.AggressiveZombie.__eclids;
    }
}
