// This file has been completely decompiled.
package en.mob;

import tool.skill.OldSkill;
import level.LevelMap;
import level.LevelTypes.SpotFlags;
import level.Platform;
import level.Room;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.SpriteLib;

class JavelinSnake extends en.Mob {
    public static function create(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int): en.mob.JavelinSnake {
        var e: en.mob.JavelinSnake = new en.mob.JavelinSnake(lvl, x, y, dmgTier, lifeTier);
        tool.EntityHelper.EntityInit.spawn(e);
    }

    public static var __eclids: Array<Int> = [6131, 32068, 38538];

    public var stuckInGroundJavelin: en.bu.JavelinAmmo;
    public var currentJavelinBullet: en.bu.Javelin;
    public var angMax: Float = 3.14;
    public var javelinThrowDistMax: Float = 705600.0;
    public var javelinThrowDistMin: Float = 14400.0;
    public var runningMoveSpeedMul: Float;
    public var baseMoveSpeedMulCache: Float;
    public var isRunning: Bool;
    public var lastAttackUsed: Bool = true;
    public var tailHasBeenQueued: Bool = false;
    public var javelinAndTeleportPhase: Bool = false;
    public var hasJavelinTarget: Bool = false;
    public var javelinTargetCX: Int = 0;
    public var javelinTargetCY: Int = 0;

    public function new(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int) {
        super(lvl, x, y, "JavelinSnake", dmgTier, lifeTier);
        this.hei = 84.0;
        this.radius = 19.200000000000003;
        this.pfEndMinDist = 2;
        this.stuckInGroundJavelin = null;
        this.isRunning = false;
    }

    public override function init(): Void {
        super.init();
        this.runningMoveSpeedMul = this.baseMoveSpeedMul * 5.0;
        this.baseMoveSpeedMulCache = this.baseMoveSpeedMul;
    }

    public override function get_shootX(): Float {
        return (this.cx + this.xr) * 24.0 + this.dir * -24;
    }

    public override function get_shootY(): Float {
        return (this.cy + this.yr) * 24.0 - 80.0;
    }

    public override function initGfx(): Void {
        super.initGfx();
        var lib: SpriteLib = Assets.lib.get("atlas/Serpent.atlas");
        super.initSprite(lib, null, 0.5, 0.5, null, true, null, ImageExtender.toNormalMap(hxd.Res.atlas.Serpent0_n));
        this.spr.get_anim().registerStateAnim("fall", 11, 0.5, function(): Bool {
        var cx: Int;
        var cy: Int;
        var flag: Bool = this._level != null && this.getLevelMap() != null && (this.getLevelMap().hasColl(this.cx, this.cy + 1) && this.yr >= this.getLevelMap().getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && { var value = this.getLevelMap(); var cx = this.cx; var cy = this.cy; cx >= 0 && cx < value.wid && cy >= 0 && cy < value.hei && value.collisions[cx + cy * value.wid] & 512 != 0; });
        if (flag) {
            return false;
        }
        return !(this.collisionMode == CollisionMode.Ladder || this.collisionMode == CollisionMode.WallGrab);
    });
        this.spr.get_anim().registerStateAnim("stun", 10, 0.5, () -> this.affects[8].length > 0 && this.getHighestAffectDurationS(8) > 0.15);
        this.spr.get_anim().registerStateAnim("land", 9, 0.5, function(): Bool {
        var cx: Int;
        var cy: Int;
        var flag: Bool = this._level != null && this.getLevelMap() != null && (this.getLevelMap().hasColl(this.cx, this.cy + 1) && this.yr >= this.getLevelMap().getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && { var value = this.getLevelMap(); var cx = this.cx; var cy = this.cy; cx >= 0 && cx < value.wid && cy >= 0 && cy < value.hei && value.collisions[cx + cy * value.wid] & 512 != 0; });
        if (flag) {
            return this.cd.has("land");
        }
        return false;
    });
        this.spr.get_anim().registerStateAnim("run", 2, 0.5, () -> this.isRunning);
        this.spr.get_anim().registerStateAnim("walk", 1, 0.5, function(): Bool {
        if (this.isWalking()) {
            return !this.isRunning;
        }
        return false;
    });
        this.spr.get_anim().registerStateAnim("idle", 0, 0.5, null);
        this.spr.get_anim().registerTransition("stun", "idle", "stunIdle", 0.5, null, null);
    }

    public override function setElite(disableEliteSkill: Bool): Void {
        super.setElite(disableEliteSkill);
        this.spr.get_anim().setStateAnimSpeed("walk", 2.0);
    }

    public override function dispose(): Void {
        super.dispose();
        if (this.stuckInGroundJavelin != null) {
            this.stuckInGroundJavelin.destroy();
            this.stuckInGroundJavelin = null;
        }
    }

    public override function inDetectArea(e: Entity): Bool {
        var roomAt: Room;
        if (this._level == null) {
            roomAt = null;
        } else {
            var levelMap: LevelMap = this.getLevelMap();
            roomAt = levelMap.getRoomAt(this.cx, this.cy);
        }
        var flag: Bool;
        if (roomAt != null) {
            var roomAt2: Room;
            if (e._level == null) {
                roomAt2 = null;
            } else {
                var levelMap2: LevelMap = e.getLevelMap();
                roomAt2 = levelMap2.getRoomAt(e.cx, e.cy);
            }
            if (roomAt2 != null) {
                var cellToRoom2: Int;
                if (this._level == null) {
                    cellToRoom2 = -1;
                } else {
                    var levelMap3: LevelMap = this.getLevelMap();
                    var cx2: Int = this.cx;
                    var cy2: Int = this.cy;
                    var cellToRoom: Int = (cx2 >= 0 && cx2 < levelMap3.wid && cy2 >= 0 && cy2 < levelMap3.hei ? levelMap3.cellToRoom[cx2 + cy2 * levelMap3.wid] : -1);
                    cellToRoom2 = cellToRoom;
                }
                var cellToRoom: Int;
                if (e._level == null) {
                    cellToRoom = -1;
                } else {
                    var levelMap4: LevelMap = e.getLevelMap();
                    var eCx: Int = e.cx;
                    var eCy: Int = e.cy;
                    var cellToRoom2: Int = (eCx >= 0 && eCx < levelMap4.wid && eCy >= 0 && eCy < levelMap4.hei ? levelMap4.cellToRoom[eCx + eCy * levelMap4.wid] : -1);
                    cellToRoom = cellToRoom2;
                }
                flag = cellToRoom2 == cellToRoom || this.getRoom().isConnected(e.getRoom());
            } else {
                flag = false;
            }
        } else {
            flag = false;
        }
        var flag2: Bool;
        if (flag) {
            var dist: Float;
            if (e == null) {
                dist = 99999.0;
            } else {
                var distSq: Float;
                if (e == null) {
                    distSq = 99999.0;
                } else {
                    var dx: Float = this.cx + this.xr - (e.cx + e.xr);
                    var centerY: Float = this.cy + this.yr - 0.020833333333333332 * this.hei - (e.cy + e.yr - 0.020833333333333332 * e.hei);
                    distSq = dx * dx + centerY * centerY;
                }
                dist = Math.sqrt(distSq);
            }
            var distanceMax: Float = cast Const.value0("DetectRange");
            flag2 = dist <= distanceMax * ((this.affects[33].length > 0 ? 1 : 2) : Int);
        } else {
            flag2 = false;
        }
        var noColl: Bool = flag2 && !(this.getLevelMap().hasColl(e.cx, e.cy));
        if (noColl) {
            var flag4: Bool = false;
            var n3: Null<Int> = null;
            var entity: Entity = this;
            return this.sightCheck(e, flag4);
            }
        return false;
}

    public override function behaviourAi(): Void {
        if (this.javelinAndTeleportPhase) {
            return;
        }
        if (this.nemesisTarget != null && super.get_pf() != null) {
            super.setAttackTarget(this.nemesisTarget);
            if (this.aTarget.get_pf() == super.get_pf()) {
                var flag: Bool;
                if (!this.isRunning) {
                    var aTarget3: Entity = this.aTarget;
                    var dist: Float;
                    if (aTarget3 == null) {
                        dist = 99999.0;
                    } else {
                        var distSq: Float;
                        if (aTarget3 == null) {
                            distSq = 99999.0;
                        } else {
                            var ctlHalf = 0.020833333333333332;
                            var dx = this.cx + this.xr - (aTarget3.cx + aTarget3.xr);
                            var centerY: Float = this.cy + this.yr - ctlHalf * this.hei - (aTarget3.cy + aTarget3.yr - ctlHalf * aTarget3.hei);
                            distSq = dx * dx + centerY * centerY;
                        }
                        dist = Math.sqrt(distSq);
                    }
                    flag = dist >= 5.0;
                } else {
                    flag = false;
                }
                var flag2: Bool;
                if (flag) {
                    var aTarget4: Entity = this.aTarget;
                    var dir: Int = this.dir;
                    var dir3: Int = aTarget4 == null ? this.dir : ((this.cx + this.xr) * 24.0 > (aTarget4.cx + aTarget4.xr) * 24.0 ? -1 : 1);
                    flag2 = dir == dir3;
                } else {
                    flag2 = false;
                }
                if (flag2) {
                    this.isRunning = true;
                } else {
                    var flag3: Bool;
                    if (this.isRunning) {
                        var aTarget5: Entity = this.aTarget;
                        var dist: Float;
                        if (aTarget5 == null) {
                            dist = 99999.0;
                        } else {
                            var distSq: Float;
                            if (aTarget5 == null) {
                                distSq = 99999.0;
                            } else {
                                var ctlHalf = 0.020833333333333332;
                                var dx = this.cx + this.xr - (aTarget5.cx + aTarget5.xr);
                                var centerY: Float = this.cy + this.yr - ctlHalf * this.hei - (aTarget5.cy + aTarget5.yr - ctlHalf * aTarget5.hei);
                                distSq = dx * dx + centerY * centerY;
                            }
                            dist = Math.sqrt(distSq);
                        }
                        flag3 = dist < 4.0;
                    } else {
                        flag3 = false;
                    }
                    if (flag3) {
                        this.isRunning = false;
                    }
                }
                this.move.goto(this.nemesisTarget.cx, this.cy);
            } else {
                if (this.aTarget.get_pf() != null) {
                    var walkY2: Int = this.aTarget.get_pf().walkY;
                    if (walkY2 >= super.get_pf().walkY) {
                        var left: Int = super.get_pf().left;
                        var flag4: Bool;
                        if (left < this.aTarget.cx) {
                            var aTargetCx: Int = this.aTarget.cx;
                            var pf: Platform = super.get_pf();
                            flag4 = aTargetCx < pf.left + pf.wid - 1;
                        } else {
                            flag4 = false;
                        }
                        if (flag4) {
                            this.isRunning = false;
                            super.clearNemesisTarget();
                            return;
                        }
                        var aTarget6: Entity = this.aTarget;
                        var dir4: Int = (aTarget6 == null ? this.dir : ((this.cx + this.xr) * 24.0 > (aTarget6.cx + aTarget6.xr) * 24.0 ? -1 : 1));
                        var absDiff: Float;
                        if (super.get_pf() == null) {
                            absDiff = 0.0;
                        } else {
                            var cellX = this.cx + this.xr;
                            var left3: Int;
                            if (dir4 == -1) {
                                left3 = super.get_pf().left;
                            } else {
                                var pf2: Platform = super.get_pf();
                                left3 = pf2.left + pf2.wid - 1 + 1;
                            }
                            var diff: Float = cellX - left3;
                            absDiff = diff < 0.0 ? -diff : diff;
                        }
                        if (absDiff >= 2.0) {
                            this.isRunning = true;
                            var move2: tool.AutoMove = this.move;
                            var pf3: Platform = super.get_pf();
                            var aTarget2: Entity = this.aTarget;
                            move2.goto(((aTarget2 == null ? this.dir : ((this.cx + this.xr) * 24.0 > (aTarget2.cx + aTarget2.xr) * 24.0 ? -1 : 1)) == -1 ? pf3.left : pf3.left + pf3.wid - 1), super.get_pf().walkY);
                        } else {
                            this.isRunning = false;
                            var tr0_var361_2: Bool;
                            if (this.aTarget != null) {
                                var aTarget7: Entity = this.aTarget;
                                tr0_var361_2 = this.sightCheck(aTarget7);
                            } else {
                                tr0_var361_2 = false;
                            }
                            if (tr0_var361_2) {
                                var aTarget8: Entity = this.aTarget;
                                var dir5: Int = (aTarget8 == null ? this.dir : ((this.cx + this.xr) * 24.0 > (aTarget8.cx + aTarget8.xr) * 24.0 ? -1 : 1));
                                if (dir5 != this.dir) {
                                    this.dir = -this.dir;
                                }
                                return;
                            }
                            super.clearNemesisTarget();
                        }
                    } else {
                        var walkY3: Int = this.aTarget.get_pf().walkY;
                        if (walkY3 < super.get_pf().walkY) {
                            var aTarget9: Entity = this.aTarget;
                            var dir7: Int = (aTarget9 == null ? this.dir : ((this.cx + this.xr) * 24.0 > (aTarget9.cx + aTarget9.xr) * 24.0 ? -1 : 1));
                            var absDiff: Float;
                            if (super.get_pf() == null) {
                                absDiff = 0.0;
                            } else {
                                var cellX = this.cx + this.xr;
                                var left4: Int;
                                if (-dir7 == -1) {
                                    left4 = super.get_pf().left;
                                } else {
                                    var pf5: Platform = super.get_pf();
                                    left4 = pf5.left + pf5.wid - 1 + 1;
                                }
                                var diff: Float = cellX - left4;
                                absDiff = diff < 0.0 ? -diff : diff;
                            }
                            if (absDiff >= 2.0) {
                                var tr1_var361_2: Bool;
                                if (this.aTarget != null) {
                                    var aTarget10: Entity = this.aTarget;
                                    tr1_var361_2 = this.sightCheck(aTarget10);
                                } else {
                                    tr1_var361_2 = false;
                                }
                                if (tr1_var361_2) {
                                    this.isRunning = false;
                                    var aTarget11: Entity = this.aTarget;
                                    var dir8: Int = (aTarget11 == null ? this.dir : ((this.cx + this.xr) * 24.0 > (aTarget11.cx + aTarget11.xr) * 24.0 ? -1 : 1));
                                    if (dir8 != this.dir) {
                                        this.dir = -this.dir;
                                    }
                                    return;
                                }
                                this.isRunning = true;
                                var move3: tool.AutoMove = this.move;
                                var pf6: Platform = super.get_pf();
                                var aTarget12: Entity = this.aTarget;
                                move3.goto((-(aTarget12 == null ? this.dir : ((this.cx + this.xr) * 24.0 > (aTarget12.cx + aTarget12.xr) * 24.0 ? -1 : 1)) == -1 ? pf6.left : pf6.left + pf6.wid - 1), super.get_pf().walkY);
                            } else {
                                this.isRunning = false;
                                super.clearNemesisTarget();
                            }
                        }
                    }
                }
            }
            return;
        }
        if (this.aTarget != null && this.aTarget.canBeDetected()) {
            var flag7: Bool = this._level != null && this.getLevelMap() != null && (this.getLevelMap().hasColl(this.cx, this.cy + 1) && this.yr >= this.getLevelMap().getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && ({ var slopeMap: LevelMap = this.getLevelMap(); var slopeX: Int = this.cx; var slopeY: Int = this.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
            var flag8: Bool;
            if (flag7 || this.collisionMode == CollisionMode.Ladder || this.collisionMode == CollisionMode.WallGrab) {
                var aTarget13: Entity = this.aTarget;
                flag8 = aTarget13._level != null && aTarget13.getLevelMap() != null && (aTarget13.getLevelMap().hasColl(aTarget13.cx, aTarget13.cy + 1) && aTarget13.yr >= aTarget13.getLevelMap().getGroundYr(aTarget13.cx, aTarget13.cy, aTarget13.xr, aTarget13.yr) && aTarget13.dy == 0.0 || !aTarget13.ignoreSlopes && Math.abs(aTarget13.dy) < 0.1 && ({ var slopeMap: LevelMap = aTarget13.getLevelMap(); var slopeX: Int = aTarget13.cx; var slopeY: Int = aTarget13.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
            } else {
                flag8 = false;
            }
            if (flag8 && (!this.move.hasTarget() || super.canUpdateMove()) && !this.move.goto(this.aTarget.cx, this.aTarget.cy)) {
                super.behaviour_platformPatrol();
            }
        } else {
            super.behaviour_platformPatrol();
        }
    }

    public override function initSkills(): Void {
        super.initSkills();
        var e: Data.Mob_skill = super.getOldSkillInfos("teleport");
        var atk: tool.skill.OldMobSkill = super.createOldMobSkill(e);
        atk.addSurroundingCircle(e.radius);
        atk.canUse = () -> this.stuckInGroundJavelin != null;
        atk.dynOnChargeStart = () -> {
        this.setAffectS(5, e.charge + e.lockAiAfter);
        this.spr.get_anim().play(e.chargeAnim, null, null);
        atk.playChargeSfx(null, null);
        this._level.fx.attackAnnounce(this.stuckInGroundJavelin);
        return;
    };
        atk.dynOnCharging = function(r: Float) {
        var arg0StuckInGroundJavelin: en.bu.JavelinAmmo = this.stuckInGroundJavelin;
        var arg0StuckInGroundJavelin2: en.bu.JavelinAmmo = this.stuckInGroundJavelin;
        this._level.fx.chargeExplosion((arg0StuckInGroundJavelin.cx + arg0StuckInGroundJavelin.xr) * 24.0, (arg0StuckInGroundJavelin2.cy + arg0StuckInGroundJavelin2.yr) * 24.0 - arg0StuckInGroundJavelin2.hei * 0.5, r, 9317337);
        this._level.fx.chargeJavelinSnakeTP(this.stuckInGroundJavelin, r, 9317337);
    };
        atk.dynOnChargeComplete = () -> {
        var dir: Int;
        var stuckInGroundJavelinCx: Int = this.stuckInGroundJavelin.cx;
        var stuckInGroundJavelinCy: Int = this.stuckInGroundJavelin.cy;
        this.stuckInGroundJavelin.destroy();
        this.stuckInGroundJavelin = null;
        this._level.fx.entityTeleport((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, stuckInGroundJavelinCx * 24, (stuckInGroundJavelinCy + 1) * 24 - this.hei * 0.5, 9317337, false, true, true);
        this.setPosCase(stuckInGroundJavelinCx, stuckInGroundJavelinCy, null, null);
        var aTarget: Entity = this.aTarget;
        if (aTarget == null) {
            dir = this.dir;
        } else {
            var cellX: Float = this.cx + this.xr;
            dir = ((aTarget.cx + aTarget.xr) * 24.0 < cellX * 24.0 ? -1 : 1);
        }
        this.dir = dir;
        this.javelinAndTeleportPhase = false;
        this.spr.get_anim().play(e.execAnim, null, null);
        atk.playReleaseSfx(null, null);
        return;
    };
        atk.dynOnTouchEntity = (e2) -> {
        var x: Float = (this.cx + this.xr) * 24.0;
        var y: Float = (this.cy + this.yr) * 24.0;
        var attackWid: Int = 96;
        var attackHeight: Int = 72;
        if (ui.Console.ME.flags.exists("area")) {
            this._level.fx.debugShockWaveHit(x, y, attackWid, attackHeight, 16711680);
        }
        var dx: Float = (e2.cx + e2.xr) * 24.0 - x;
        var atkSucceed: Bool = (attackWid : Float) >= (dx < 0.0 ? -dx : dx) && y >= (e2.cy + e2.yr) * 24.0 - e2.hei * 0.5 - 24.0 && attackHeight >= y - ((e2.cy + e2.yr) * 24.0 - e2.hei * 0.5 - 24.0) && !e2.cd.has("snakeTeleportAttack");
        if (atkSucceed) {
            var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromMobAndHit(this, e.power, null, e2);
            if (atk.isSuccess() && e2.life > 0 && !e2.destroyed) {
                var bump: Float = this.dir * e.props.bump;
                e2.bump(bump, 0.0, null);
                e2.cd.setS("snakeTeleportAttack", 1., false);
            }
        }
        return;
    };
        var inf: Data.Mob_skill = super.getOldSkillInfos("javelinThrow");
        var javelinThrow: tool.skill.OldMobSkill = super.createOldMobSkill(inf);
        javelinThrow.addFrontRect(inf.radius, cast(inf.props.height, Float), inf.props.triggerDistance, null, null);
        javelinThrow.canUse = function(): Bool {
        var levelMap2: LevelMap;
        var levelMap3: LevelMap;
        var flag: Bool;
        if (this._level != null) {
            levelMap2 = this.getLevelMap();
            if (levelMap2 != null) {
                levelMap3 = this.getLevelMap();
                var arg0Cx: Int = this.cx;
                var belowCy: Int = this.cy + 1;
                flag = levelMap3.hasColl(arg0Cx, belowCy) && this.yr >= this.getLevelMap().getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && ({
                    var slopeMap: LevelMap = this.getLevelMap();
                    var slopeX: Int = this.cx;
                    var slopeY: Int = this.cy;
                    slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0;
                });
            } else {
                flag = false;
            }
        } else {
            flag = false;
        }
        return flag && this.aTarget != null && this.stuckInGroundJavelin == null && this.get_pf() != null && this.aTarget.get_pf() != null && this.aTarget.get_pf() != this.get_pf();
    };
        javelinThrow.dynOnChargeStart = () -> {
        this.spr.get_anim().play(inf.chargeAnim, null, null).setSpeed(cast(inf.chargeAnimSpd, Float)).stopOnLastFrame();
        javelinThrow.playChargeSfx(null, null);
        return;
    };
        javelinThrow.dynOnCharging = (e) -> {
        var propsDelay: Float = cast(inf.props.delay, Float);
        if (propsDelay < e && !this.hasJavelinTarget) {
            this.javelinTargetCX = this.aTarget.cx;
            this.javelinTargetCY = this.aTarget.cy;
            this.hasJavelinTarget = true;
        }
        return;
    };
        javelinThrow.dynOnAnnounce = function() {
        var ang: Float = (this.dir == 1 ? 0.0 : 3.14);
    };
        javelinThrow.dynOnAttackAnim = () -> {
        this.spr.get_anim().play(inf.execAnim, null, null).setSpeed(cast(inf.execAnimSpd, Float));
        javelinThrow.playReleaseSfx(null, null);
        return;
    };
        var fn: (Void -> Bool) = () -> {
        var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(this, inf.power, null);
        if (this.currentJavelinBullet != null) {
            this.currentJavelinBullet.destroy();
            this.currentJavelinBullet = null;
        }
        var propsSpeed: Float = cast(inf.props.speed, Float);
        var javelinTargetCX2: Int = this.javelinTargetCX;
        var javelinTargetCY2: Int = this.javelinTargetCY;
        if (this._infos == null) {
            var mobData = Data.mob.byId.get(this.type);
            this._infos = mobData;
        }
        var glowInnerColor: Int = cast(this._infos.glowInnerColor, Int);
        if (this._infos == null) {
            var mobData = Data.mob.byId.get(this.type);
            this._infos = mobData;
        }
        var javelin: en.bu.Javelin = new en.bu.Javelin(this, a, propsSpeed, javelinTargetCX2, javelinTargetCY2, glowInnerColor, cast(this._infos.glowOuterColor, Int), inf.sfxHit);
        javelin.init();
        this.currentJavelinBullet = javelin;
        this.javelinAndTeleportPhase = true;
        var currentJavelinBullet: en.bu.Javelin = this.currentJavelinBullet;
        var value4: Null<Float> = 2.0;
        if (value4 == null) {
            value4 = 1.0;
        }
        currentJavelinBullet.removeAllLights(true);
        currentJavelinBullet.createLight(16758801, 1.2 * cast(value4, Float), 5.0 * (0.9 + Math.random() * 0.20000000000000007), 0.35);
        this.currentJavelinBullet.maxDist = cast(inf.props.distance, Float) * 24.0;
        if (this._infos == null) {
            var mobData = Data.mob.byId.get(this.type);
            this._infos = mobData;
        }
        this.currentJavelinBullet.trailColor1 = cast(this._infos.flesh1, Int);
        if (this._infos == null) {
            var mobData = Data.mob.byId.get(this.type);
            this._infos = mobData;
        }
        this.currentJavelinBullet.trailColor2 = cast(this._infos.flesh2, Int);
        this.currentJavelinBullet.tail = en.BulletTail.Line(16758801, 0.4, null);
        this.javelinTargetCX = 0;
        this.javelinTargetCY = 0;
        this.hasJavelinTarget = false;
        return false;
    };
        var fn2: (Void -> Void) = fn;
        javelinThrow.dynOnChargeComplete = fn2;
        var inf2: Data.Mob_skill = super.getOldSkillInfos("claw1");
        var atk4: tool.skill.OldMobSkill = super.createOldMobSkill(inf2);
        atk4.addFrontRect(inf2.radius, cast(inf2.props.height, Float), inf2.props.distance, null, null);
        atk4.canUse = () -> !this.lastAttackUsed;
        atk4.dynOnChargeStart = () -> {
        this.lastAttackUsed = true;
        this.spr.get_anim().play(inf2.chargeAnim, null, null).setSpeed(cast(inf2.chargeAnimSpd, Float));
        atk4.playChargeSfx(null, null);
        return;
    };
        atk4.dynOnAttackAnim = () -> {
        this.spr.get_anim().play(inf2.execAnim, null, null).setSpeed(cast(inf2.execAnimSpd, Float));
        atk4.playReleaseSfx(null, null);
        return;
    };
        atk4.dynOnChargeComplete = function(): Void {
            this._level.fx.playEnmAnim("FxSerpentAtkA/FxSerpentAtkA", (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, this.dir, cast 1, atk4.getCastSpeed(), false);
        };
        atk4.dynOnExecute = (e) -> {
        var absDiff: Float;
        var left: Int;
        var dx: Float = this.dir * cast(inf2.props.bump, Float) * 2.0;
        var life: Int = this.life;
        if (life > 0 && !this.destroyed) {
            var signDx: Int = (dx > 0.0 ? 1 : -1);
            var value7: Float = 0.5 + (this.dx + this.bdx + (dx < 0.0 ? -dx : dx)) * 5.0;
            if (this.get_pf() == null) {
                absDiff = 0.0;
            } else {
                var cellX: Float = this.cx + this.xr;
                if (signDx == -1) {
                    left = this.get_pf().left;
                } else {
                    var pf: Platform = this.get_pf();
                    left = pf.left + pf.wid - 1 + 1;
                }
                var diff: Float = cellX - left;
                absDiff = (diff < 0.0 ? -diff : diff);
            }
            if (value7 < absDiff) {
                this.bump(dx, 0.0, true);
            }
        }
        return;
    };
        atk4.dynOnTouchEntity = (e) -> {
        var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromMobAndHit(this, inf2.power, null, e);
        if (atk.isSuccess() && e.life > 0 && !e.destroyed) {
            e.setAffectS(90, cast(inf2.props.duration, Float), inf2.props.dps, null);
            var bump: Float = this.dir * cast(inf2.props.bump, Float);
            e.bump(bump, 0.0, null);
        }
        var oldSkill: OldSkill = this.getOldSkill("claw2");
        if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
            throw "Not a OldMobSkill: " + "claw2";
        }
        var downcast: tool.skill.OldMobSkill = Std.downcast(oldSkill, tool.skill.OldMobSkill);
        this.queueAttack(downcast, false, null);
        return;
    };
        var inf3: Data.Mob_skill = super.getOldSkillInfos("claw2");
        var atk2: tool.skill.OldMobSkill = super.createOldMobSkill(inf3);
        atk2.addFrontRect(inf3.radius, cast(inf3.props.height, Float), inf3.props.distance, null, null);
        atk2.dynOnChargeStart = () -> {
        if (this.aTarget != null) {
            this.lookAt(this.aTarget);
        }
        this.spr.get_anim().play(inf3.chargeAnim, null, null).setSpeed(cast(inf3.chargeAnimSpd, Float));
        atk2.playChargeSfx(null, null);
        return;
    };
        atk2.dynOnAttackAnim = () -> {
        this.spr.get_anim().play(inf3.execAnim, null, null).setSpeed(cast(inf3.execAnimSpd, Float));
        atk2.playReleaseSfx(null, null);
        return;
    };
        atk2.dynOnExecute = (e) -> {
        var absDiff: Float;
        var left: Int;
        var dx: Float = this.dir * cast(inf3.props.bump, Float) * 2.0;
        var life: Int = this.life;
        if (life > 0 && !this.destroyed) {
            var signDx: Int = (dx > 0.0 ? 1 : -1);
            var value7: Float = 0.5 + (this.dx + this.bdx + (dx < 0.0 ? -dx : dx)) * 5.0;
            if (this.get_pf() == null) {
                absDiff = 0.0;
            } else {
                var cellX: Float = this.cx + this.xr;
                if (signDx == -1) {
                    left = this.get_pf().left;
                } else {
                    var pf: Platform = this.get_pf();
                    left = pf.left + pf.wid - 1 + 1;
                }
                var diff: Float = cellX - left;
                absDiff = (diff < 0.0 ? -diff : diff);
            }
            if (value7 < absDiff) {
                this.bump(dx, 0.0, true);
            }
        }
        return;
    };
        atk2.dynOnChargeComplete = function(): Void {
            this._level.fx.playEnmAnim("FxSerpentAtkB/FxSerpentAtkB", (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, this.dir, cast 1, atk2.getCastSpeed(), false);
        };
        atk2.dynOnTouchEntity = (e) -> {
        var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromMobAndHit(this, inf3.power, null, e);
        if (atk.isSuccess() && e.life > 0 && !e.destroyed) {
            e.setAffectS(90, cast(inf3.props.duration, Float), inf3.props.dps, null);
            var bump: Float = this.dir * cast(inf3.props.bump, Float);
            e.bump(bump, 0.0, null);
            var oldSkill: OldSkill = this.getOldSkill("tail");
            if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
                throw "Not a OldMobSkill: " + "tail";
            }
            var downcast: tool.skill.OldMobSkill = Std.downcast(oldSkill, tool.skill.OldMobSkill);
            this.queueAttack(downcast, true, null);
            this.tailHasBeenQueued = true;
        }
        return;
    };
        atk2.canUse = () -> !this.cd.has("land");
        var inf4: Data.Mob_skill = super.getOldSkillInfos("tail");
        var atk3: tool.skill.OldMobSkill = super.createOldMobSkill(inf4);
        atk3.addFrontRect(inf4.radius, cast(inf4.props.height, Float), cast 0, inf4.props.distance, null);
        atk3.canUse = () -> this.lastAttackUsed;
        atk3.dynOnChargeStart = () -> {
        if (this.tailHasBeenQueued) {
            this.tailHasBeenQueued = false;
        } else {
            this.lastAttackUsed = false;
        }
        this.spr.get_anim().play(inf4.chargeAnim, null, null).setSpeed(cast(inf4.chargeAnimSpd, Float));
        atk3.playChargeSfx(null, null);
        return;
    };
        atk3.dynOnAttackAnim = () -> {
        this.spr.get_anim().play(inf4.execAnim, null, null).setSpeed(cast(inf4.execAnimSpd, Float));
        return;
    };
        atk3.dynOnExecute = function(_arg): Void { atk3.playReleaseSfx(null, null); };
        atk3.dynOnChargeComplete = function(): Void {
            this._level.fx.playEnmAnim("FxSerpentAtkC/FxSerpentAtkC", (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, this.dir, cast 1, atk3.getCastSpeed(), false);
        };
        atk3.dynOnTouchEntity = (e) -> {
        var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(this, inf4.power, null);
        tool.atk.AttackUtils.hit(a, e);
        if (a.isSuccess()) {
            e.bump(this.dir * cast(inf4.props.bump, Float), -0.1, null);
            e.setAffectS(8, cast(inf4.props.duration, Float));
        }
        return;
    };
    }

    public override function preUpdate(): Void {
        super.preUpdate();
        if (this.aTarget != null && Std.is(this.aTarget, en.Hero) && this.nemesisTarget != this.aTarget) {
            super.setNemesisTarget(this.aTarget);
        }
        if (this.aTarget != null && !this.aTarget.canBeDetected()) {
            super.clearNemesisTarget();
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        if (this.isRunning && this.baseMoveSpeedMul != this.runningMoveSpeedMul) {
            this.baseMoveSpeedMul = this.runningMoveSpeedMul;
            this.spr.get_anim().stopWithStateAnims();
        } else {
            if (!this.isRunning && this.baseMoveSpeedMul != this.baseMoveSpeedMulCache) {
                this.baseMoveSpeedMul = this.baseMoveSpeedMulCache;
            }
        }
        if (this.javelinAndTeleportPhase && (this.currentJavelinBullet == null || this.currentJavelinBullet.destroyed) && this.stuckInGroundJavelin == null) {
            this.javelinAndTeleportPhase = false;
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.JavelinSnake.__eclids;
    }
}
