// This file has been completely decompiled.
package en.mob;

import tool.skill.OldSkill;
import level.LevelMap;
import level.Platform;
import level.Room;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import tool.Cooldown.__ClosureCtx_12511;

class BoneThrower extends en.Mob {
    public static var __eclids: Array<Int> = [20121, 32068, 38538];

    public var fleeDir: Int = 1;

    public function new(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int) {
        super(lvl, x, y, "BoneThrower", dmgTier, lifeTier);
        this.disableDeathSplatter = true;
        this.hei = 67.19999999999999;
        this.radius = 24.0;
    }

    @:generated public static function create(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int): en.mob.BoneThrower {
        var e: en.mob.BoneThrower = new en.mob.BoneThrower(lvl, x, y, dmgTier, lifeTier);
        e.init();
        return e;
    }

    public override function seeThroughOneWays(e: Entity): Bool {
        return true;
    }

    public override function initGfx(): Void {
        super.initGfx();
        var get2: SpriteLib = Assets.lib.get("atlas/BoneThrower.atlas");
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        super.initSprite(get2, null, 0.5, 0.5, null, true, null, ImageExtender.toNormalMap((cast loader.loadCache("atlas/BoneThrower0_n.png", hxd.res.Image) : hxd.res.Image)));
        var spr: HSprite = this.spr;
        var scaleX: Float = 0.9 + Math.random() * 0.09999999999999998;
        spr.scaleX = scaleX;
        spr.scaleY = scaleX;
        this.spr.get_anim().registerStateAnim("stun", 10, null, () -> this.affects[8].length > 0 && this.getHighestAffectDurationS(8) > 0.15);
        this.spr.get_anim().registerStateAnim("fall", 10, null, function(): Bool {
        var get2: LevelMap;
        var levelMap: LevelMap;
        var arg0Yr: Float;
        var levelMap2: LevelMap;
        var groundYr: Float;
        var flag: Bool;
        var levelMap3: LevelMap;
        if (this._level != null) {
            if (this._level == null) {
                get2 = null;
            } else {
                get2 = this._level.map;
            }
            if (get2 != null) {
                if (this._level == null) {
                    levelMap = null;
                } else {
                    levelMap = this._level.map;
                }
                if (levelMap.hasColl(this.cx, this.cy + 1)) {
                    arg0Yr = this.yr;
                    if (this._level == null) {
                        levelMap2 = null;
                    } else {
                        levelMap2 = this._level.map;
                    }
                    groundYr = levelMap2.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                    if (arg0Yr >= groundYr && this.dy == 0.0) {
                        flag = true;
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            if (this._level == null) {
                                levelMap3 = null;
                            } else {
                                levelMap3 = this._level.map;
                            }
                            flag = this.cx >= 0 && this.cx < levelMap3.wid && this.cy >= 0 && this.cy < levelMap3.hei && levelMap3.collisions[this.cx + this.cy * levelMap3.wid] & 512 != 0;
                        } else {
                            flag = false;
                        }
                    }
                } else {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        if (this._level == null) {
                            levelMap3 = null;
                        } else {
                            levelMap3 = this._level.map;
                        }
                        flag = this.cx >= 0 && this.cx < levelMap3.wid && this.cy >= 0 && this.cy < levelMap3.hei && levelMap3.collisions[this.cx + this.cy * levelMap3.wid] & 512 != 0;
                    } else {
                        flag = false;
                    }
                }
            } else {
                flag = false;
            }
        } else {
            flag = false;
        }
        return !flag;
    });
        this.spr.get_anim().registerStateAnim("land", 9, null, function(): Bool {
        var get2: LevelMap;
        var levelMap4: LevelMap;
        var arg0Yr: Float;
        var levelMap2: LevelMap;
        var groundYr: Float;
        var flag: Bool;
        var levelMap5: LevelMap;
        if (this._level != null) {
            if (this._level == null) {
                get2 = null;
            } else {
                get2 = this._level.map;
            }
            if (get2 != null) {
                if (this._level == null) {
                    levelMap4 = null;
                } else {
                    levelMap4 = this._level.map;
                }
                if (levelMap4.hasColl(this.cx, this.cy + 1)) {
                    arg0Yr = this.yr;
                    if (this._level == null) {
                        levelMap2 = null;
                    } else {
                        levelMap2 = this._level.map;
                    }
                    groundYr = levelMap2.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                    if (arg0Yr >= groundYr && this.dy == 0.0) {
                        flag = true;
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            if (this._level == null) {
                                levelMap5 = null;
                            } else {
                                levelMap5 = this._level.map;
                            }
                            flag = this.cx >= 0 && this.cx < levelMap5.wid && this.cy >= 0 && this.cy < levelMap5.hei && levelMap5.collisions[this.cx + this.cy * levelMap5.wid] & 512 != 0;
                        } else {
                            flag = false;
                        }
                    }
                } else {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        if (this._level == null) {
                            levelMap5 = null;
                        } else {
                            levelMap5 = this._level.map;
                        }
                        flag = this.cx >= 0 && this.cx < levelMap5.wid && this.cy >= 0 && this.cy < levelMap5.hei && levelMap5.collisions[this.cx + this.cy * levelMap5.wid] & 512 != 0;
                    } else {
                        flag = false;
                    }
                }
            } else {
                flag = false;
            }
        } else {
            flag = false;
        }
        if (flag) {
            return this.cd.fastCheck.exists(65011712);
        }
        return false;
    });
        this.spr.get_anim().registerStateAnim("walkBack", 1, cast 3, function(): Bool {
        var get2: LevelMap;
        var levelMap6: LevelMap;
        var arg0Yr: Float;
        var levelMap2: LevelMap;
        var groundYr: Float;
        var flag: Bool;
        var levelMap7: LevelMap;
        var flag2: Bool;
        if (this._level != null) {
            if (this._level == null) {
                get2 = null;
            } else {
                get2 = this._level.map;
            }
            if (get2 != null) {
                if (this._level == null) {
                    levelMap6 = null;
                } else {
                    levelMap6 = this._level.map;
                }
                if (levelMap6.hasColl(this.cx, this.cy + 1)) {
                    arg0Yr = this.yr;
                    if (this._level == null) {
                        levelMap2 = null;
                    } else {
                        levelMap2 = this._level.map;
                    }
                    groundYr = levelMap2.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                    if (arg0Yr >= groundYr && this.dy == 0.0) {
                        flag = true;
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            if (this._level == null) {
                                levelMap7 = null;
                            } else {
                                levelMap7 = this._level.map;
                            }
                            flag = this.cx >= 0 && this.cx < levelMap7.wid && this.cy >= 0 && this.cy < levelMap7.hei && levelMap7.collisions[this.cx + this.cy * levelMap7.wid] & 512 != 0;
                        } else {
                            flag = false;
                        }
                    }
                } else {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        if (this._level == null) {
                            levelMap7 = null;
                        } else {
                            levelMap7 = this._level.map;
                        }
                        flag = this.cx >= 0 && this.cx < levelMap7.wid && this.cy >= 0 && this.cy < levelMap7.hei && levelMap7.collisions[this.cx + this.cy * levelMap7.wid] & 512 != 0;
                    } else {
                        flag = false;
                    }
                }
            } else {
                flag = false;
            }
        } else {
            flag = false;
        }
        if (flag) {
            var arg0Dx: Float = this.dx;
            flag2 = (arg0Dx < 0.0 ? -arg0Dx : arg0Dx) >= 0.03;
        } else {
            flag2 = false;
        }
        if (flag2 && !this.isUnconscious() && !this.moveBlocked() && !this.aiLocked()) {
            return this.cd.fastCheck.exists(1723858944);
        }
        return false;
    });
        this.spr.get_anim().registerStateAnim("walk", 1, cast 2, function(): Bool {
        var get2: LevelMap;
        var levelMap6: LevelMap;
        var arg0Yr: Float;
        var levelMap2: LevelMap;
        var groundYr: Float;
        var flag: Bool;
        var levelMap7: LevelMap;
        var flag2: Bool;
        if (this._level != null) {
            if (this._level == null) {
                get2 = null;
            } else {
                get2 = this._level.map;
            }
            if (get2 != null) {
                if (this._level == null) {
                    levelMap6 = null;
                } else {
                    levelMap6 = this._level.map;
                }
                if (levelMap6.hasColl(this.cx, this.cy + 1)) {
                    arg0Yr = this.yr;
                    if (this._level == null) {
                        levelMap2 = null;
                    } else {
                        levelMap2 = this._level.map;
                    }
                    groundYr = levelMap2.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                    if (arg0Yr >= groundYr && this.dy == 0.0) {
                        flag = true;
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            if (this._level == null) {
                                levelMap7 = null;
                            } else {
                                levelMap7 = this._level.map;
                            }
                            flag = this.cx >= 0 && this.cx < levelMap7.wid && this.cy >= 0 && this.cy < levelMap7.hei && levelMap7.collisions[this.cx + this.cy * levelMap7.wid] & 512 != 0;
                        } else {
                            flag = false;
                        }
                    }
                } else {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        if (this._level == null) {
                            levelMap7 = null;
                        } else {
                            levelMap7 = this._level.map;
                        }
                        flag = this.cx >= 0 && this.cx < levelMap7.wid && this.cy >= 0 && this.cy < levelMap7.hei && levelMap7.collisions[this.cx + this.cy * levelMap7.wid] & 512 != 0;
                    } else {
                        flag = false;
                    }
                }
            } else {
                flag = false;
            }
        } else {
            flag = false;
        }
        if (flag) {
            var arg0Dx: Float = this.dx;
            flag2 = (arg0Dx < 0.0 ? -arg0Dx : arg0Dx) >= 0.03;
        } else {
            flag2 = false;
        }
        if (flag2 && !this.isUnconscious() && !this.moveBlocked() && !this.aiLocked()) {
            return !this.cd.fastCheck.exists(1723858944);
        }
        return false;
    });
        this.spr.get_anim().registerStateAnim("idle", 0, null, null);
        this.spr.get_anim().registerTransition("land", "idle", "rise", null, null, null);
        this.spr.get_anim().registerTransition("stun", "idle", "stunIdle", null, null, null);
    }

    public override function initSkills(): Void {
        super.initSkills();
        var maxRange: Int = Std.int(cast 11);
        var list: Array<Int> = ([] : Array<Int>);
        var list2: Array<Int> = ([] : Array<Int>);
        var rtID:Int = (hxbit.Serializer.SEQ << 24) | ++hxbit.Serializer.UID;
        list2[0] = -1;
        list[0] = -1;
        var tLocked:Bool = false;
        var inf: Rows.MobSkillRow = super.getOldSkillInfos("ThrowBone");
        var atk: tool.skill.OldMobSkill = super.createOldMobSkill(inf);
        atk.addFrontRect(maxRange, 3.0, null, null, null);
        atk.addAboveRect(12.0, 8.0, cast 2, true);
        atk.canUse = function(): Bool {
        var levelMap: LevelMap;
        var levelMap2: LevelMap;
        var arg0Cx: Int;
        var n: Int;
        var arg0Yr: Float;
        var levelMap3: LevelMap;
        var groundYr: Float;
        var flag: Bool;
        var levelMap4: LevelMap;
        var cx: Int;
        var cy: Int;
        if (this._level != null) {
            if (this._level == null) {
                levelMap = null;
            } else {
                levelMap = this._level.map;
            }
            if (levelMap != null) {
                if (this._level == null) {
                    levelMap2 = null;
                } else {
                    levelMap2 = this._level.map;
                }
                arg0Cx = this.cx;
                n = this.cy + 1;
                if (!((levelMap2.hasColl(arg0Cx, n)) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0)) {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        if (this._level == null) {
                            levelMap4 = null;
                        } else {
                            levelMap4 = this._level.map;
                        }
                        cx = this.cx;
                        cy = this.cy;
                        flag = cx >= 0 && cx < levelMap4.wid && cy >= 0 && cy < levelMap4.hei && levelMap4.collisions[cx + cy * levelMap4.wid] & 512 != 0;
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
        return flag && this.aTarget != null;
    };
        var rtCellX = list2;
        var rtCellY = list;
        atk.dynOnChargeStart = () -> {
        this._level.fx.attackAnnounce(this);
        var loop: AnimManager = this.spr.get_anim().play(inf.chargeAnim, null, null).loop(null);
        if (!loop.destroyed && loop.stack.length > 0) {
            loop.stack[loop.stack.length - 1].speed = cast(inf.chargeAnimSpd, Float);
        }
        tLocked = false;
        var cx: Int = Std.int(this.aTarget.get_headX() / 24.0);
        var n2: Int = Std.int(this.aTarget.get_headY() / 24.0) + 1;
        var rtCellX2: Array<Int> = rtCellX;
        rtCellX2[0] = cx;
        var rtCellY2: Array<Int> = rtCellY;
        rtCellY2[0] = n2;
        atk.playChargeSfx(null, null);
        return;
    };
        atk.dynOnCharging = function(value: Float) {
            var tLocked2: Bool = tLocked;
            if (!tLocked2 && atk.getTouchingAreaFor(this.aTarget) != null) {
                var n3: Int = Std.int(this.aTarget.get_headX() / 24.0);
                var n4: Int = Std.int(this.aTarget.get_headY() / 24.0) + 1;
                var rtCellX3: Array<Int> = rtCellX;
                rtCellX3[0] = n3;
                var rtCellY3: Array<Int> = rtCellY;
                rtCellY3[0] = n4;
            }
        };
        atk.dynOnAnnounce = function(): Void { tLocked = true; };
        atk.dynOnAttackAnim = () -> {
        var play: AnimManager = this.spr.get_anim().play(inf.execAnim, null, null);
        if (!play.destroyed && play.stack.length > 0) {
            play.stack[play.stack.length - 1].speed = cast(inf.execAnimSpd, Float);
        }
        atk.playReleaseSfx(null, null);
        return;
    };
        atk.dynOnExecute = (this_) -> {
        var dir3: Int;
        var dir4: Int;
        var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(this, inf.power, null);
        var ang: Float = 0.0;
        var spd: Float = 1.3;
        var distXToHero: Float = Math.abs(this.aTarget.cx - this.cx);
        if (distXToHero <= 6.5) {
            var dir2: Int = this.dir;
            if (dir2 == 1) {
                ang = 1.555 * Math.PI;
            } else {
                ang = 1.444 * Math.PI;
            }
        } else {
            if (distXToHero <= 9.3) {
                dir3 = this.dir;
                if (dir3 == 1) {
                    ang = 1.583 * Math.PI;
                } else {
                    ang = 1.416 * Math.PI;
                }
            } else {
                spd = 1.3;
                dir4 = this.dir;
                if (dir4 == 1) {
                    ang = 1.611 * Math.PI;
                } else {
                    ang = 1.389 * Math.PI;
                }
            }
        }
        var b: en.bu.BoneThrowerBullet = new en.bu.BoneThrowerBullet(this, a, ang, spd);
        b.init();
        b.maxDist = cast(inf.props.distance, Float) * 24.0;
        return;
    };
        var inf1: Rows.MobSkillRow = super.getOldSkillInfos("jump");
        var s: OldSkill = super.createOldSkill(inf1.id, null);
        s.setTimers(inf1.charge, inf1.coolDown, null);
        s.useSoundsFromMob(inf1);
        s.dynOnExecute = (inf) -> {
        var n5: Int;
        var dir: Int;
        s.playReleaseSfx(null, null);
        var mvWalk: tool.mv.MobWalk = this.get_mvWalk();
        var aTarget2: Entity = this.aTarget;
        mvWalk.hJump(-(aTarget2 == null ? this.dir : ((this.cx + this.xr) * 24.0 > (aTarget2.cx + aTarget2.xr) * 24.0 ? -1 : 1)) * cast(inf1.props.distance, Float), 0.5, 0.75, false);
        var cd2: tool.Cooldown = this.cd;
        cd2._setF(562036736, 2.0 * this.cd.baseFps, false);
        this._level.fx.landSmoke((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, null);
        var aTarget3: Entity = this.aTarget;
        if (aTarget3 == null) {
            dir = this.dir;
        } else {
            dir = ((this.cx + this.xr) * 24.0 > (aTarget3.cx + aTarget3.xr) * 24.0 ? -1 : 1);
        }
        var dir5: Int = (dir >= 0 ? 1 : -1);
        if (this.onDirChange != null && this.dir != dir5) {
            this.onDirChange(dir5);
        }
        @:bypassAccessor this.dir = dir5;
        var cd3: tool.Cooldown = this.cd;
        cd3._unsetK(1723858944);
        return;
    };
    }

    public override function get_shootX(): Float {
        return (this.cx + this.xr) * 24.0 + this.dir * 24;
    }

    public override function get_shootY(): Float {
        return (this.cy + this.yr) * 24.0 - this.hei * 0.5 - 22.0;
    }

    public override function getSkillSpeedMul(): Float {
        return super.getSkillSpeedMul() * (this.elite ? 1.5 : 1.0);
    }

    public override function inDetectArea(e: Entity): Bool {
        if (!super.inDetectArea(e)) {
            var oldSkill: OldSkill = super.getOldSkill("ThrowBone");
            if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
                throw "Not a OldMobSkill: " + "ThrowBone";
            }
            return Std.downcast(oldSkill, tool.skill.OldMobSkill).getTouchingAreaFor(e) != null
                && (e._level == null ? null : (e._level == null ? null : e._level.map).getRoomAt(e.cx, e.cy)) != null
                && ((e._level == null ? null : (e._level == null ? null : e._level.map).getRoomAt(e.cx, e.cy)) == (this._level == null ? null : (this._level == null ? null : this._level.map).getRoomAt(this.cx, this.cy))
                    || (e._level == null ? null : (e._level == null ? null : e._level.map).getRoomAt(e.cx, e.cy)).isConnected(this._level == null ? null : (this._level == null ? null : this._level.map).getRoomAt(this.cx, this.cy)));
        }
        return true;
    }

    public override function behaviourAi(): Void {
        if (super.get_pf() == null) {
            return;
        }
        var exists: Bool = this.cd.fastCheck.exists(1723858944);
        (cast this.move : tool.mv.MobWalk).reverseWalk = exists;
        if (this.aTarget == null) {
            super.behaviour_platformPatrol();
        } else {
            var safeDist: Float = (cast 11) * 0.65;
            var jumpDist: Float = (cast 11) * 0.27;
            var aTarget5: Entity = this.aTarget;
            var value: Float;
            if (aTarget5 == null) {
                value = 99999.0;
            } else {
                var value2: Float;
                if (aTarget5 == null) {
                    value2 = 99999.0;
                } else {
                    var ym: Float = 0.020833333333333332;
                    var dx: Float = this.cx + this.xr - (aTarget5.cx + aTarget5.xr);
                    var dy: Float = this.cy + this.yr - ym * this.hei - (aTarget5.cy + aTarget5.yr - ym * aTarget5.hei);
                    value2 = dx * dx + dy * dy;
                }
                value = Math.sqrt(value2);
            }
            var flag: Bool;
            if (value >= safeDist) {
                var oldSkill: OldSkill;
                oldSkill = super.getOldSkill("ThrowBone");
                if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
                    throw "Not a OldMobSkill: " + "ThrowBone";
                }
                flag = Std.downcast(oldSkill, tool.skill.OldMobSkill).getTouchingAreaFor(this.aTarget) != null;
            } else {
                flag = false;
            }
            if (flag && !this.cd.fastCheck.exists(1723858944)) {
                this.move.stop();
            } else {
                var value3: Float = this.cy - this.aTarget.cy;
                var abs: Float = (value3 < 0.0 ? -value3 : value3);
                if (safeDist >= abs) {
                    var aTarget6: Entity = this.aTarget;
                    var value4: Float;
                    if (aTarget6 == null) {
                        value4 = 99999.0;
                    } else {
                        var value5: Float;
                        if (aTarget6 == null) {
                            value5 = 99999.0;
                        } else {
                            var ym2: Float = 0.020833333333333332;
                            var dx2: Float = this.cx + this.xr - (aTarget6.cx + aTarget6.xr);
                            var dy2: Float = this.cy + this.yr - ym2 * this.hei - (aTarget6.cy + aTarget6.yr - ym2 * aTarget6.hei);
                            value5 = dx2 * dx2 + dy2 * dy2;
                        }
                        value4 = Math.sqrt(value5);
                    }
                    var flag2: Bool;
                    if (value4 < safeDist) {
                        var aTarget2: Entity = this.aTarget;
                        var value6: Float;
                        if (aTarget2 == null) {
                            value6 = 99999.0;
                        } else {
                            var value7: Float;
                            if (aTarget2 == null) {
                                value7 = 99999.0;
                            } else {
                                var ym3: Float = 0.020833333333333332;
                                var dx3: Float = this.cx + this.xr - (aTarget2.cx + aTarget2.xr);
                                var dy3: Float = this.cy + this.yr - ym3 * this.hei - (aTarget2.cy + aTarget2.yr - ym3 * aTarget2.hei);
                                value7 = dx3 * dx3 + dy3 * dy3;
                            }
                            value6 = Math.sqrt(value7);
                        }
                        flag2 = value6 > jumpDist;
                    } else {
                        flag2 = false;
                    }
                    if (flag2) {
                        this.runAwayFromTarget();
                    } else {
                        var aTarget7: Entity = this.aTarget;
                        var value8: Float;
                        if (aTarget7 == null) {
                            value8 = 99999.0;
                        } else {
                            var value9: Float;
                            if (aTarget7 == null) {
                                value9 = 99999.0;
                            } else {
                                var ym4: Float = 0.020833333333333332;
                                var dx4: Float = this.cx + this.xr - (aTarget7.cx + aTarget7.xr);
                                var dy4: Float = this.cy + this.yr - ym4 * this.hei - (aTarget7.cy + aTarget7.yr - ym4 * aTarget7.hei);
                                value9 = dx4 * dx4 + dy4 * dy4;
                            }
                            value8 = Math.sqrt(value9);
                        }
                        if (value8 < jumpDist) {
                            var aTarget3: Entity = this.aTarget;
                            var dir: Int = (aTarget3 == null ? this.dir : (((this.cx + this.xr) * 24.0 > (aTarget3.cx + aTarget3.xr) * 24.0) ? -1 : 1));
                            var value10: Float;
                            if (super.get_pf() == null) {
                                value10 = 0.0;
                            } else {
                                var value11: Float = this.cx + this.xr;
                                var left: Int;
                                if (-dir == -1) {
                                    left = super.get_pf().left;
                                } else {
                                    var pf2: Platform = super.get_pf();
                                    left = pf2.left + pf2.wid - 1 + 1;
                                }
                                var value12: Float = value11 - left;
                                value10 = (value12 < 0.0 ? -value12 : value12);
                            }
                            if (value10 >= 2.0 && super.getOldSkill("jump").isReady()) {
                                super.getOldSkill("jump").prepare(null);
                            }
                        } else {
                            var aTarget8: Entity = this.aTarget;
                            var value13: Float;
                            if (aTarget8 == null) {
                                value13 = 99999.0;
                            } else {
                                var value14: Float;
                                if (aTarget8 == null) {
                                    value14 = 99999.0;
                                } else {
                                    var ym5: Float = 0.020833333333333332;
                                    var dx5: Float = this.cx + this.xr - (aTarget8.cx + aTarget8.xr);
                                    var dy5: Float = this.cy + this.yr - ym5 * this.hei - (aTarget8.cy + aTarget8.yr - ym5 * aTarget8.hei);
                                    value14 = dx5 * dx5 + dy5 * dy5;
                                }
                                value13 = Math.sqrt(value14);
                            }
                            if ((cast 11) < value13) {
                                var aTarget4: Entity = this.aTarget;
                                var dir2: Int = (aTarget4 == null ? this.dir : (((this.cx + this.xr) * 24.0 > (aTarget4.cx + aTarget4.xr) * 24.0) ? -1 : 1));
                                var value15: Float;
                                if (super.get_pf() == null) {
                                    value15 = 0.0;
                                } else {
                                    var value16: Float = this.cx + this.xr;
                                    var left2: Int;
                                    if (dir2 == -1) {
                                        left2 = super.get_pf().left;
                                    } else {
                                        var pf3: Platform = super.get_pf();
                                        left2 = pf3.left + pf3.wid - 1 + 1;
                                    }
                                    var value17: Float = value16 - left2;
                                    value15 = (value17 < 0.0 ? -value17 : value17);
                                }
                                if (value15 <= 1.0) {
                                    super.lookAtDelayed(this.aTarget);
                                    super.reduceThreat(this.aTarget, (cast 3) * 2.0 / 30.0);
                                } else {
                                    var move2: tool.AutoMove = this.move;
                                    var pf4: Platform = super.get_pf();
                                    var aTarget9: Entity = this.aTarget;
                                    move2.goto((((aTarget9 == null ? this.dir : (((this.cx + this.xr) * 24.0 > (aTarget9.cx + aTarget9.xr) * 24.0) ? -1 : 1)) == -1) ? pf4.left : pf4.left + pf4.wid - 1), super.get_pf().walkY);
                                }
                            }
                        }
                    }
                } else {
                    var flag3: Bool;
                    if (this.aTarget.cx > this.cx + 3) {
                        var aTargetCx: Int = this.aTarget.cx;
                        var pf5: Platform = super.get_pf();
                        flag3 = aTargetCx < pf5.left + pf5.wid - 1 + 3;
                    } else {
                        flag3 = false;
                    }
                    if (flag3) {
                        this.move.goto(this.aTarget.cx - 1, this.cy);
                    } else {
                        if (this.aTarget.cx < this.cx - 3 && this.aTarget.cx > super.get_pf().left - 3) {
                            this.move.goto(this.aTarget.cx + 1, this.cy);
                        } else {
                            var aTarget10: Entity = this.aTarget;
                            var dir3: Int = (aTarget10 == null ? this.dir : (((this.cx + this.xr) * 24.0 > (aTarget10.cx + aTarget10.xr) * 24.0) ? -1 : 1));
                            var value18: Float;
                            if (super.get_pf() == null) {
                                value18 = 0.0;
                            } else {
                                var value19: Float = this.cx + this.xr;
                                var left3: Int;
                                if (dir3 == -1) {
                                    left3 = super.get_pf().left;
                                } else {
                                    var pf6: Platform = super.get_pf();
                                    left3 = pf6.left + pf6.wid - 1 + 1;
                                }
                                var value20: Float = value19 - left3;
                                value18 = (value20 < 0.0 ? -value20 : value20);
                            }
                            if (value18 > 1.0) {
                                var move3: tool.AutoMove = this.move;
                                var pf7: Platform = super.get_pf();
                                var aTarget11: Entity = this.aTarget;
                                move3.goto((((aTarget11 == null ? this.dir : (((this.cx + this.xr) * 24.0 > (aTarget11.cx + aTarget11.xr) * 24.0) ? -1 : 1)) == -1) ? pf7.left : pf7.left + pf7.wid - 1), this.cy);
                            } else {
                                super.reduceThreat(this.aTarget, (cast 3) * 2.0 / 30.0);
                            }
                        }
                    }
                }
            }
        }
    }

    public override function createBodyPart(): Array<en.BodyPart> {
        var bodyPartArray: Array<en.BodyPart> = ([] : Array<en.BodyPart>);
        if (this._infos == null) {
            this._infos = Data.mob.byId.get(this.type);
        }
        var flesh: Null<Int> = this._infos.flesh1;
        if (this._infos == null) {
            this._infos = Data.mob.byId.get(this.type);
        }
        var bytes: hl.Bytes = new hl.Bytes(8);
        bytes.setI32(0 << 2, cast(flesh, Int));
        bytes.setI32(0 + 1 << 2, cast(this._infos.flesh2, Int));
        bodyPartArray = en.BodyPart.fromEntity(this, cast hl.types.ArrayBase.allocI32(bytes, 2), (this.sprScaleX + this.sprScaleY) * 0.5 / 1.7, 1.7, false, 25, false, "bodyPartBone", null);
        return bodyPartArray;
    }

    public override function setDirDelayed(d: Int): Bool {
        if (this.cd.fastCheck.exists(1723858944) && this.aTarget != null) {
            var aTarget: Entity = this.aTarget;
            var dir: Int = (aTarget == null ? this.dir : ((aTarget.cx + aTarget.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1));
            d = dir;
        }
        return super.setDirDelayed(d);
    }

    public function runAwayFromTarget(): Void {
        if (super.get_pf() == null || this.aTarget == null || this.cd.fastCheck.exists(1723858944)) {
            return;
        }
        var cd2: tool.Cooldown = this.cd;
        cd2._setF(1723858944, 0.3 * this.cd.baseFps, false);
        this.delayedVolte = null;
        if (this.delayedVolte == null) {
            var aTarget: Entity = this.aTarget;
            var dir: Int = (aTarget == null ? this.dir : ((aTarget.cx + aTarget.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1));
            this.setDirDelayed(dir);
            if (this.dir == 1) {
                this.move.goto(super.get_pf().left + this.pfEndMinDist, super.get_pf().walkY);
            } else {
                var move: tool.AutoMove;
                move = this.move;
                var pf: Platform;
                pf = super.get_pf();
                move.goto(pf.left + pf.wid - 1 - this.pfEndMinDist, super.get_pf().walkY);
            }
        }
        if (super.isNearSpikes()) {
            this.move.stop();
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.BoneThrower.__eclids;
    }
}
