// This file has been completely decompiled.
package en.mob;

import tool.skill.OldSkill;
import level.LevelMap;
import level.LevelTypes.SpotFlags;
import level.Platform;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.SpriteLib;

class Stomper extends en.Mob {
    public static var __eclids: Array<Int> = [36422, 32068, 38538];

    @:s public var stomp: tool.CPoint;
    @:s public var stompTcx: Int;
    public var jumpInf: Data.Mob_skill;
    public var teleJump: tool.skill.mobSkill.TeleJump;
    @:s public var jumpData: tool.skill.mobSkill.TeleJump.TeleJumpData;
    @:s public var useIdleA: Bool = true;

    public function new(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int) {
        super(lvl, x, y, "Stomper", dmgTier, lifeTier);
        this.hei = 72.0;
        this.radius = this.hei * 0.5;
        super.setAffectResist(8, 1.0);
    }

    @:generated public static function create(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int): en.mob.Stomper {
        var e: en.mob.Stomper = new en.mob.Stomper(lvl, x, y, dmgTier, lifeTier);
        tool.EntityHelper.EntityInit.spawn(e);
    }

    public override function initGfx(): Void {
    super.initGfx();
    var lib: SpriteLib = Assets.lib.get("atlas/stomper.atlas");
    super.initSprite(lib, null, 0.5, 0.5, null, true, null, ImageExtender.toNormalMap(hxd.Res.atlas.stomper0_n));
    this.spr.get_anim().registerStateAnim("jumpLoop", 20, null, function(): Bool {
        var frames: Float;
        var flag: Bool;
        if (this.cd.has("jumping")) {
            frames = this.cd.getF("jumping");
            flag = frames / this.cd.baseFps > 0.1;
        } else {
            flag = false;
        }
        if (!flag) {
            var frames2: Float;
            if (this.cd.has("teleJumping")) {
                frames2 = this.cd.getF("teleJumping");
            } else {
                return false;
            }
            return frames2 / this.cd.baseFps >= 0.1;
        }
        return true;
    });
    this.spr.get_anim().registerStateAnim("land", 12, null, function(): Bool {
        var levelMap: LevelMap;
        var flag2: Bool;
        if (this._level != null) {
            if (this.getLevelMap() != null) {
                if (this.getLevelMap().hasColl(this.cx, this.cy + 1)) {
                    if (this.yr >= this.getLevelMap().getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0) {
                        flag2 = true;
                    } else if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        levelMap = this.getLevelMap();
                        flag2 = this.cx >= 0 && this.cx < levelMap.wid && this.cy >= 0 && this.cy < levelMap.hei && levelMap.collisions[this.cx + this.cy * levelMap.wid] & 512 != 0;
                    } else {
                        flag2 = false;
                    }
                } else if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                    levelMap = this.getLevelMap();
                    flag2 = this.cx >= 0 && this.cx < levelMap.wid && this.cy >= 0 && this.cy < levelMap.hei && levelMap.collisions[this.cx + this.cy * levelMap.wid] & 512 != 0;
                } else {
                    flag2 = false;
                }
            } else {
                flag2 = false;
            }
        } else {
            flag2 = false;
        }
        if (flag2) {
            return this.cd.has("delayedRocks");
        }
        return false;
    });
    this.spr.get_anim().registerStateAnim("jumpLoop", 11, null, function(): Bool {
        var levelMap: LevelMap;
        var flag2: Bool;
        if (this._level != null) {
            if (this.getLevelMap() != null) {
                if (this.getLevelMap().hasColl(this.cx, this.cy + 1)) {
                    if (this.yr >= this.getLevelMap().getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0) {
                        flag2 = true;
                    } else if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        levelMap = this.getLevelMap();
                        flag2 = this.cx >= 0 && this.cx < levelMap.wid && this.cy >= 0 && this.cy < levelMap.hei && levelMap.collisions[this.cx + this.cy * levelMap.wid] & 512 != 0;
                    } else {
                        flag2 = false;
                    }
                } else if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                    levelMap = this.getLevelMap();
                    flag2 = this.cx >= 0 && this.cx < levelMap.wid && this.cy >= 0 && this.cy < levelMap.hei && levelMap.collisions[this.cx + this.cy * levelMap.wid] & 512 != 0;
                } else {
                    flag2 = false;
                }
            } else {
                flag2 = false;
            }
        } else {
            flag2 = false;
        }
        if (!flag2) {
            return !(this.collisionMode == CollisionMode.Ladder || this.collisionMode == CollisionMode.WallGrab);
        }
        return false;
    });
    this.spr.get_anim().registerStateAnim("stun", 10, null, () -> this.affects[8].length > 0 && this.getHighestAffectDurationS(8) > 0.15);
    this.spr.get_anim().registerStateAnim("land", 9, null, function(): Bool {
        var levelMap: LevelMap;
        var flag2: Bool;
        if (this._level != null) {
            if (this.getLevelMap() != null) {
                if (this.getLevelMap().hasColl(this.cx, this.cy + 1)) {
                    if (this.yr >= this.getLevelMap().getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0) {
                        flag2 = true;
                    } else if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        levelMap = this.getLevelMap();
                        flag2 = this.cx >= 0 && this.cx < levelMap.wid && this.cy >= 0 && this.cy < levelMap.hei && levelMap.collisions[this.cx + this.cy * levelMap.wid] & 512 != 0;
                    } else {
                        flag2 = false;
                    }
                } else if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                    levelMap = this.getLevelMap();
                    flag2 = this.cx >= 0 && this.cx < levelMap.wid && this.cy >= 0 && this.cy < levelMap.hei && levelMap.collisions[this.cx + this.cy * levelMap.wid] & 512 != 0;
                } else {
                    flag2 = false;
                }
            } else {
                flag2 = false;
            }
        } else {
            flag2 = false;
        }
        if (flag2) {
            return this.cd.has("land");
        }
        return false;
    });
    this.spr.get_anim().registerStateAnim("walk", 3, null, this.isWalking);
    this.spr.get_anim().registerStateAnim("idleB", 2, 1.5, function(): Bool {
        if (this.cd.has("idling")) {
            return !this.useIdleA;
        }
        return false;
    });
    this.spr.get_anim().registerStateAnim("idleA", 1, 1.5, function(): Bool {
        if (this.cd.has("idling")) {
            return this.useIdleA;
        }
        return false;
    });
    this.spr.get_anim().registerStateAnim("idle", 0, null, null);
    this.spr.get_anim().registerTransition("atk", "*", "atkIdle", null, null, null);
    this.spr.get_anim().registerTransition("land", "idle", "rise", null, null, null);
    this.spr.get_anim().registerTransition("idle", "atkLoad", "idleAtkLoad", cast 2, null, null);
    this.spr.get_anim().registerTransition("idle", "jumpLoad", "idleJumpLoad", cast 1, null, null);
    this.spr.get_anim().registerTransition("jumpLoop", "idle", "jumpLoopIdle", cast 2, null, null);
    this.spr.get_anim().registerTransition("walk", "atkLoad", "idleAtkLoad", cast 2, null, null);
    this.spr.get_anim().registerTransition("stun", "idle", "stunIlde", null, null, null);
    this.sprScaleX = this.sprScaleY = 0.75;
    this.stomp = new tool.CPoint(0, 0);
    this.stompTcx = -1;
}

    public override function canBeHitBy(by: Entity): Bool {
        if (super.canBeHitBy(by)) {
            return !this.cd.has("teleJumping");
        }
        return false;
    }

    public override function applyAttackResult(a: tool.atk.AttackData): Void {
        super.applyAttackResult(a);
        if (a.hitResult == HitResult.Block) {
            var cd2: tool.Cooldown = this.cd;
            cd2.setF("recentShieldHit", 0.1 * this.cd.baseFps, false);
        }
    }

    public override function initSkills(): Void {
        super.initSkills();
        var count: Int = 0;
        var inf: Data.Mob_skill = super.getOldSkillInfos("cc");
        var atk: tool.skill.OldMobSkill = super.createOldMobSkill(inf);
        atk.canUse = function(): Bool {
        var flag: Bool = this._level != null && this.getLevelMap() != null && (this.getLevelMap().hasColl(this.cx, this.cy + 1) && this.yr >= this.getLevelMap().getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && ({ var slopeMap: LevelMap = this.getLevelMap(); var slopeX: Int = this.cx; var slopeY: Int = this.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
        if (flag) {
            return !this.cd.has("jumping");
        }
        return false;
    };
        atk.addFrontRect(inf.radius, 4.0, null, null, null);
        atk.dynOnChargeStart = function(): Void {
            if (atk.data == null) {
                count = cast(inf.props.count, Int);
            } else {
                var this2: en.mob.Stomper = this;
                this2.dir = this2.dir * -1;
            }
            this.spr.get_anim().play(inf.chargeAnim, null, null).loop(null).setSpeed(cast(inf.chargeAnimSpd, Float));
            atk.playChargeSfx(null, null);
            var tcx: Int = this.getStompTcx(cast(inf.props.distance, Float));
            var levelMap5: LevelMap = this.getLevelMap();
            var y: Int = levelMap5.getGroundY(this.cx, this.cy);
            var d: Float = inf.charge;
            var propsMove: Float = cast(inf.props.move, Float);
            var n4: Int = this.cx + this.dir * Std.int(propsMove) - tcx;
            var dist: Int = (n4 < 0 ? -n4 : n4);
            for (dx in 0...dist) {
                var inf2: Data.Mob_skill = inf;
                var props: Data.Mob_skill_props;
                props = inf2.props;
                var propsMove2: Float = cast(props.move, Float);
                var this3: en.mob.Stomper = this;
                var level2: pr.Level = this3._level;
                var fx2: Fx = this3._level.fx;
                var n5: Int = this.cx + this.dir * Std.int(propsMove2);
                var this4: en.mob.Stomper = this;
                var dir: Int;
                dir = this4.dir;
                fx2.groundAreaAnnounce((n5 + dx * dir + 0.5) * 24.0, (y + 1) * 24, 8445153, dx / (dist - 1), inf.charge);
            }
        };
        atk.dynOnAttackAnim = () -> {
        var absDiff: Float;
        var cellX: Float;
        var left: Int;
        var pf: Platform;
        this.spr.get_anim().play(inf.execAnim, null, null).setSpeed(cast(inf.execAnimSpd, Float));
        atk.playReleaseSfx(null, null);
        var bump: Float = cast(inf.props.bump, Float) * this.dir;
        var life: Int = this.life;
        if (life > 0 && !this.destroyed) {
            var signBump: Int = (bump > 0.0 ? 1 : -1);
            var value5: Float = 0.5 + (this.dx + this.bdx + (bump < 0.0 ? -bump : bump)) * 5.0;
            if (this.get_pf() == null) {
                absDiff = 0.0;
            } else {
                cellX = this.cx + this.xr;
                if (signBump == -1) {
                    left = this.get_pf().left;
                } else {
                    pf = this.get_pf();
                    left = pf.left + pf.wid - 1 + 1;
                }
                var diff: Float = cellX - left;
                absDiff = (diff < 0.0 ? -diff : diff);
            }
            if (value5 < absDiff) {
                this.bump(bump, 0.0, true);
            }
        }
        return;
    };
        atk.dynOnExecute = function(value7: Float): Void {
            this._level.viewport.shakeS(0.2, 0.5, 1.0);
            var stomp: tool.CPoint = this.stomp;
            var propsMove: Float = cast(inf.props.move, Float);
            var cx: Int = this.cx + this.dir * Std.int(propsMove);
            var levelMap6: LevelMap = this.getLevelMap();
            var groundY: Int = levelMap6.getGroundY(this.cx, this.cy);
            stomp.cx = cx;
            stomp.cy = groundY;
            this.stompTcx = this.getStompTcx(cast(inf.props.distance, Float));
            if (--count > 0) {
                atk.resetCoolDown();
                var oldSkill: OldSkill = this.getOldSkill("cc");
                if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
                    throw "Not a OldMobSkill: " + "cc";
                }
                var downcast: tool.skill.OldMobSkill = Std.downcast(oldSkill, tool.skill.OldMobSkill);
                this.queueAttack(downcast, false, 1);
            }
        };
        var inf2: Data.Mob_skill = super.getOldSkillInfos("jump");
        this.jumpInf = inf2;
        var s: OldSkill = super.createOldSkill(inf2.id, null);
        s.setTimers(inf2.charge, inf2.coolDown, null);
        s.useSoundsFromMob(inf2);
        s.dynOnChargeStart = () -> {
        this.spr.get_anim().play(inf2.chargeAnim, null, null).loop(null).setSpeed(cast(inf2.chargeAnimSpd, Float));
        s.playChargeSfx(null, null);
        return;
    };
        s.dynOnAttackAnim = () -> {};
        s.dynOnExecute = (inf) -> {
        var value: Float;
        var d: Float;
        var propsDistance: Float = cast(inf2.props.distance, Float);
        if (this.aTarget == null) {
            value = 999.0;
        } else {
            var dx: Int = this.cx - this.aTarget.cx;
            value = (dx < 0 ? -dx : dx) - 2;
        }
        if (propsDistance < value) {
            d = propsDistance;
        } else {
            d = value;
        }
        this.get_mvWalk().hJump(this.dir * d, cast(inf2.props.height, Float), cast(inf2.props.speed, Float), false);
        var cd2: tool.Cooldown = this.cd;
        cd2.setF("jumping", 99999.0 * this.cd.baseFps, false);
        this.spr.get_anim().stopWithStateAnims();
        s.playReleaseSfx(null, null);
        return;
    };
        this.jumpData = new tool.skill.mobSkill.TeleJump.TeleJumpData();
        this.teleJump = super.addAttack_tool_skill_mobSkill_TeleJump(tool.skill.mobSkill.TeleJump, "teleportJump");
        this.teleJump.setTeleJumpData(this.jumpData);
        this.teleJump.listAlikes = function(): Array<Entity> {
        var result: Array<Entity> = ([] : Array<Entity>);
        for (levelMap3 in this._level.getEntities(en.mob.Stomper)) {
            result.push(levelMap3);
        }
        return result;
    };
    }

    public override function onLand(floors: Float): Void {
        super.onLand(floors);
        if (this.cd.has("jumping")) {
            this._level.viewport.bumpAng(1.57, cast 2);
            this._level.viewport.shakeS(0.0, 0.3, 1.0);
            var cd2: tool.Cooldown = this.cd;
            cd2.unset("jumping");
            super.getOldSkill("jump").playHitSfx(null, null);
            var t: Float = this.jumpInf.lockAiAfter;
            var cd3: tool.Cooldown = this.cd;
            cd3.setF("landed", t * this.cd.baseFps, false);
            super.lockAiS(t);
        }
    }

    public function getStompTcx(maxDist: Float): Int {
        var cx2: Int = this.cx;
        var dir: Int = this.dir;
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
        var value4: Float = (absDiff < maxDist ? absDiff : maxDist);
        return cx2 + Std.int(value4 * this.dir);
    }

    public override function onTouch(e: Entity): Void {
        super.onTouch(e);
        if (e.canBeHitBy(this) && super.isOpponent(e) && this.cd.has("jumping") && !e.cd.has("heavyJumpHit")) {
            if (e.affects[3].length <= 0 && !Std.is(e, en.Interactive)) {
                var eCd: tool.Cooldown = e.cd;
                eCd.setF("heavyJumpHit", cast(this.jumpInf.props.effectCD, Float) * e.cd.baseFps, false);
                e.setAffectS(8, cast(this.jumpInf.props.stunTime, Float));
                e.bump(this.dir * cast(this.jumpInf.props.bump, Float), -0.1, null);
            }
        }
    }

    public override function behaviourAi(): Void {
        if (this.cd.has("teleJumping")) {
            return;
        }
        if (this.aTarget == null || !this.aTarget.canBeDetected()) {
            this.behaviour_platformPatrol();
        } else {
            var flag: Bool;
            if (!super.hasSkillCharging()) {
                if (this._level != null && this.getLevelMap() != null) {
                    var groundMap3: LevelMap = this.getLevelMap();
                    var groundX: Int = this.cx;
                    var groundY: Int = this.cy + 1;
                    if (!(groundMap3.hasColl(groundX, groundY) && this.yr >= this.getLevelMap().getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0)) {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            var slopeMap: LevelMap = this.getLevelMap();
                            var slopeX: Int = this.cx;
                            var slopeY: Int = this.cy;
                            flag = slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0;
                        } else {
                            flag = false;
                        }
                    } else {
                        flag = true;
                    }
                } else {
                    flag = false;
                }
            } else {
                flag = false;
            }
            var flag2: Bool;
            if (flag && this.queuedOldSkill == null && this.aTarget.get_pf() == super.get_pf()) {
                var aTarget2: Entity = this.aTarget;
                flag2 = this.sightCheck(aTarget2);
            } else {
                flag2 = false;
            }
            var tooFar2: Bool;
            if (flag2) {
                var aTarget3: Entity = this.aTarget;
                var dir: Int = (aTarget3 == null ? this.dir : ((this.cx + this.xr) * 24.0 > (aTarget3.cx + aTarget3.xr) * 24.0 ? -1 : 1));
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
                tooFar2 = absDiff > 1.0;
            } else {
                tooFar2 = false;
            }
            var tooFar: Bool;
            if (tooFar2 && super.lookAtDelayed(this.aTarget)) {
                var dx: Float = this.cx + this.xr - (this.aTarget.cx + this.aTarget.xr);
                tooFar = (dx < 0.0 ? -dx : dx) >= cast(this.jumpInf.props.triggerDistance, Float);
            } else {
                tooFar = false;
            }
            if (tooFar && super.getOldSkill("jump").isReady()) {
                super.getOldSkill("jump").prepare(null);
            } else {
                var flag18: Bool;
                if (this._level != null && this.getLevelMap() != null) {
                    var groundMap2: LevelMap = this.getLevelMap();
                    var groundX: Int = this.cx;
                    var groundY: Int = this.cy + 1;
                    if (!(groundMap2.hasColl(groundX, groundY) && this.yr >= this.getLevelMap().getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0)) {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            var slopeMap: LevelMap = this.getLevelMap();
                            var slopeX: Int = this.cx;
                            var slopeY: Int = this.cy;
                            flag18 = slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0;
                        } else {
                            flag18 = false;
                        }
                    } else {
                        flag18 = true;
                    }
                } else {
                    flag18 = false;
                }
                if (flag18) {
                    this.move.stop();
                    var flag19: Bool;
                    if (!super.moveBlocked() && !this.cd.has("tJumpLock") && this.teleJump.isReady()) {
                        var aTarget4: Entity = this.aTarget;
                        if (aTarget4._level != null && aTarget4.getLevelMap() != null) {
                            var groundMap: LevelMap = aTarget4.getLevelMap();
                            var groundX: Int = aTarget4.cx;
                            var groundY: Int = aTarget4.cy + 1;
                            if (!(groundMap.hasColl(groundX, groundY) && aTarget4.yr >= aTarget4.getLevelMap().getGroundYr(aTarget4.cx, aTarget4.cy, aTarget4.xr, aTarget4.yr) && aTarget4.dy == 0.0)) {
                                if (!aTarget4.ignoreSlopes && Math.abs(aTarget4.dy) < 0.1) {
                                    var slopeMap: LevelMap = aTarget4.getLevelMap();
                                    var slopeX: Int = aTarget4.cx;
                                    var slopeY: Int = aTarget4.cy;
                                    flag19 = slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0;
                                } else {
                                    flag19 = false;
                                }
                            } else {
                                flag19 = true;
                            }
                        } else {
                            flag19 = false;
                        }
                    } else {
                        flag19 = false;
                    }
                    if (flag19 && this.aTarget.get_pf() != super.get_pf()) {
                        this.teleJump.prepare(null);
                    }
                }
            }
        }
    }

    public override function behaviour_platformPatrol(): Void {
        if (!this.cd.has("idling")) {
            super.behaviour_platformPatrol();
        }
    }

    public override function preUpdate(): Void {
        super.preUpdate();
        if (this.aTarget != null && Std.is(this.aTarget, en.Hero) && this.nemesisTarget != this.aTarget) {
            super.setNemesisTarget(this.aTarget);
        }
        if (this.aTarget != null && !this.aTarget.canBeDetected()) {
            super.setNemesisTarget(null);
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        this.teleJump.updateJump();
    }

    public override function fixedUpdate(): Void {
        if (this.cd.has("jumping") && (super.isUnconscious() || super.moveBlocked())) {
            var cd2: tool.Cooldown = this.cd;
            cd2.unset("jumping");
        }
        super.fixedUpdate();
        var flag: Bool;
        if (this.aTarget == null) {
            if (this._level != null && this.getLevelMap() != null) {
                var groundMap: LevelMap = this.getLevelMap();
                var groundX: Int = this.cx;
                var groundY: Int = this.cy + 1;
                if (!(groundMap.hasColl(groundX, groundY) && this.yr >= this.getLevelMap().getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0)) {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        var slopeMap: LevelMap = this.getLevelMap();
                        var slopeX: Int = this.cx;
                        var slopeY: Int = this.cy;
                        flag = slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0;
                    } else {
                        flag = false;
                    }
                } else {
                    flag = true;
                }
            } else {
                flag = false;
            }
        } else {
            flag = false;
        }
        if (flag && this.life > 0 && !this.destroyed && !this.cd.has("randIdleLock")) {
            {
                var stompCd: tool.Cooldown = this.cd;
                var stompTimer = this.cd;
                stompCd.setF("idling", (2.0 + Math.random()) * stompTimer.baseFps, false);
            }
            var cd4: tool.Cooldown = this.cd;
            var cd5: tool.Cooldown = this.cd;
            var frames: Float = this.cd.getF("idling");
            cd4.setF("randIdleLock", (frames / this.cd.baseFps + (4.0 + Math.random() * 4.0)) * cd5.baseFps, false);
            this.move.stop();
            this.useIdleA = Std.random(2) == 0;
        }
        if (this.stompTcx != -1) {
            var inf: Data.Mob_skill = super.getOldSkillInfos("cc");
            var oldSkill: OldSkill = super.getOldSkill("cc");
            var a: tool.atk.AttackData;
            if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
                throw "Not a OldMobSkill: " + "cc";
            }
            var atk: tool.skill.OldMobSkill = Std.downcast(oldSkill, tool.skill.OldMobSkill);
            var i: Int = 0;
            var propsMove: Int = Std.int(cast(inf.props.move, Float));
            while (i < propsMove) {
                i++;
                this._level.fx.heavyIceStomp((this.stomp.cx + 0.5) * 24.0, (this.stomp.cy + 1) * 24, 8445153, 11133661);
                var e: tool.Team.TeamIterator;
                if (this._team == null) {
                    e = null;
                } else {
                    var team: tool.Team = this._team;
                    e = team.opponentsIterator.reset(team);
                }
                while (e.hasNext()) {
                    var e2: Entity = e.next();
                    var flag2: Bool;
                    if (e2.life > 0 && !e2.destroyed && e2.canBeHitBy(this)) {
                        var value: Float = (this.stomp.cx + 0.5) * 24.0 - (e2.cx + e2.xr) * 24.0;
                        flag2 = (value < 0.0 ? -value : value) <= 36.0;
                    } else {
                        flag2 = false;
                    }
                    if (flag2 && e2.cy == this.stomp.cy && !e2.cd.has("heavyStompHit")) {
                        a = tool.atk.AttackUtils.createFromMob(this, inf.power, null);
                        a.addTag(7);
                        tool.atk.AttackUtils.hit(a, e2);
                        var e1Cd: tool.Cooldown = e2.cd;
                        var effectCooldown: tool.Cooldown = e2.cd;
                        e1Cd.setF("heavyStompHit", cast(inf.props.effectCD, Float) * (1.0 / atk.getCastSpeed()) * effectCooldown.baseFps, false);
                    }
                }
                var stomp: tool.CPoint;
                stomp = this.stomp;
                var cx3: Int = stomp.cx;
                var n: Int = (this.stomp.cx > this.stompTcx ? -1 : 1);
                stomp.cx = cx3 + n;
                if (this.stomp.cx == this.stompTcx) {
                    this.stompTcx = -1;
                    break;
                }
            }
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.Stomper.__eclids;
    }
}
