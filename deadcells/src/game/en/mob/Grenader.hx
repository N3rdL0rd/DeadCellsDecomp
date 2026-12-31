// This file has been completely decompiled.
package en.mob;

import tool.skill.OldSkill;
import level.LevelMap;
import level.Platform;
import level.Room;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.AnimManager.AnimInstance;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;

class Grenader extends en.Mob {
    public static var __eclids: Array<Int> = [3218, 32068, 38538];

    public function new(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int) {
        super(lvl, x, y, "Grenader", dmgTier, lifeTier);
    }

    @:generated public static function create(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int): en.mob.Grenader {
        var e: en.mob.Grenader = new en.mob.Grenader(lvl, x, y, dmgTier, lifeTier);
        e.init();
        return e;
    }

    public override function initGfx(): Void {
        super.initGfx();
        var get2: SpriteLib = Assets.lib.get("atlas/grenadier.atlas");
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        super.initSprite(get2, null, 0.5, 0.5, null, true, null, ImageExtender.toNormalMap((cast loader.loadCache("atlas/grenadier_n.png", hxd.res.Image) : hxd.res.Image)));
        var spr: HSprite = this.spr;
        var scaleX: Float = 0.9 + Math.random() * 0.09999999999999998;
        spr.scaleX = scaleX;
        spr.scaleY = scaleX;
        this.spr.get_anim().registerStateAnim("stun", 10, null, () -> this.affects[8].length > 0 && this.getHighestAffectDurationS(8) > 0.15);
        this.spr.get_anim().registerStateAnim("land", 9, null, function(): Bool {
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
        if (flag) {
            return this.cd.fastCheck.exists(65011712);
        }
        return false;
    });
        this.spr.get_anim().registerStateAnim("walk", 1, cast 2, function(): Bool {
        var get2: LevelMap;
        var levelMap: LevelMap;
        var arg0Yr: Float;
        var levelMap2: LevelMap;
        var groundYr: Float;
        var flag: Bool;
        var levelMap3: LevelMap;
        var flag2: Bool;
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
        if (flag) {
            var arg0Dx: Float = this.dx;
            flag2 = (arg0Dx < 0.0 ? -arg0Dx : arg0Dx) >= 0.03;
        } else {
            flag2 = false;
        }
        if (flag2 && !this.isUnconscious() && !this.moveBlocked()) {
            return !this.aiLocked();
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
        var inf: Rows.MobSkillRow = super.getOldSkillInfos("grenade");
        var atk: tool.skill.OldMobSkill = super.createOldMobSkill(inf);
        atk.addFrontRect(maxRange, 3.0, null, null, null);
        atk.addAboveRect(12.0, 8.0, cast 2, true);
        atk.canUse = function(): Bool {
        var levelMap: LevelMap;
        var levelMap2: LevelMap;
        var arg0Cx: Int;
        var rtCellY2: Int;
        var arg0Yr: Float;
        var levelMap3: LevelMap;
        var levelMap4: LevelMap;
        var arg0Cx2: Int;
        var arg0Cy: Int;
        var collision: Int;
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
                rtCellY2 = this.cy + 1;
                if (!levelMap2.hasColl(arg0Cx, rtCellY2) || !(this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr)) || this.dy != 0.0) {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                    if (this._level == null) {
                        levelMap4 = null;
                    } else {
                        levelMap4 = this._level.map;
                    }
                arg0Cx2 = this.cx;
                arg0Cy = this.cy;
                if (arg0Cx2 >= 0 && arg0Cx2 < levelMap4.wid && arg0Cy >= 0 && arg0Cy < levelMap4.hei) {
                    collision = levelMap4.collisions[arg0Cx2 + arg0Cy * levelMap4.wid];
                        return collision & 512 != 0;
                        }
                        return false;
                    }
                    return false;
                }
                return true;
            }
        }
        return false;
    };
        var rtCellX = list2;
        var rtCellY = list;
        atk.dynOnChargeStart = () -> {
        this.spr.get_anim().play("atkLoad", null, null).loop(null);
        tLocked = false;
        var aTargetCy: Int = this.aTarget.cy;
        var rtCellX2: Array<Int> = rtCellX;
        rtCellX2[0] = this.aTarget.cx;
        var rtCellY3: Array<Int> = rtCellY;
        rtCellY3[0] = aTargetCy;
        atk.playChargeSfx(null, null);
        return;
    };
        atk.dynOnCharging = function(value: Float) {
            var tLocked2: Bool = tLocked;
            if (!tLocked2 && atk.getTouchingAreaFor(this.aTarget) != null) {
                var aTargetCy: Int = this.aTarget.cy;
                var rtCellX3: Array<Int> = rtCellX;
                rtCellX3[0] = this.aTarget.cx;
                var rtCellY2: Array<Int> = rtCellY;
                rtCellY2[0] = aTargetCy;
            }
        };
        atk.dynOnAnnounce = () -> {
        tLocked = true;
        var dir: Int = (((rtCellX[0] + 0.5) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1) >= 0 ? 1 : -1);
        if (this.onDirChange != null && this.dir != dir) {
            this.onDirChange(dir);
        }
        @:bypassAccessor this.dir = dir;
        return;
    };
        atk.dynOnAttackAnim = function(): Void {
            this.spr.get_anim().play("atk", null, null);
            atk.playReleaseSfx(null, null);
        };
        atk.dynOnExecute = (this_) -> {
        var cdInst: tool.Cooldown.ToolCdInst;
        var g: en.gr.EnemyGrenade = new en.gr.EnemyGrenade(this);
        g.init();
        var gCd: tool.Cooldown = g.cd;
        gCd._setF(369098752, cast(inf.props.triggerDelay, Float) * (this.elite ? 0.7 : 1.0) * g.cd.baseFps, false);
        g.throwUsingFakePhysics(rtCellX[0], rtCellY[0]);
        g.onTrigger = () -> this.explosion(inf, g, 1.0);
        return;
    };
        atk.dynNeedFacing = function(): Bool {
        var rtCellX4: Float;
        var list: Float = this.aTarget.cy - this.cy;
        if ((list < 0.0 ? -list : list) >= 2.0) {
            var rtCellX2: Float = this.cx - this.aTarget.cx;
            rtCellX4 = (rtCellX2 < 0.0 ? -rtCellX2 : rtCellX2);
            return rtCellX4 >= 2.0;
        }
        return false;
    };
        var inf1: Rows.MobSkillRow = super.getOldSkillInfos("jump");
        var s: OldSkill = super.createOldSkill(inf1.id, null);
        s.setTimers(inf1.charge, inf1.coolDown, null);
        s.useSoundsFromMob(inf1);
        s.dynOnChargeStart = () -> {
        var play: AnimManager = this.spr.get_anim().play("backDash", null, null);
        if (!play.destroyed && play.stack.length > 0) {
            var rtCellX3: AnimInstance = play.stack[play.stack.length - 1];
            rtCellX3.speed = cast(inf1.props.speed, Float);
        }
        return;
    };
        s.dynOnExecute = (inf) -> {
        var n: Int;
        var cdInst: tool.Cooldown.ToolCdInst;
        s.playReleaseSfx(null, null);
        var mvWalk: tool.mv.MobWalk = this.get_mvWalk();
        var aTarget: Entity = this.aTarget;
        mvWalk.hJump(-(aTarget == null ? this.dir : ((this.cx + this.xr) * 24.0 > (aTarget.cx + aTarget.xr) * 24.0 ? -1 : 1)) * cast(inf1.props.distance, Float), 0.5, 0.75, false);
        this.cd._setF(562036736, 2.0 * this.cd.baseFps, false);
        this._level.fx.landSmoke((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, null);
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
            var oldSkill: OldSkill = super.getOldSkill("grenade");
            if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
                throw "Not a OldMobSkill: " + "grenade";
            }
            if (Std.downcast(oldSkill, tool.skill.OldMobSkill).getTouchingAreaFor(e) != null) {
                if ((e._level == null ? null : (e._level == null ? null : e._level.map).getRoomAt(e.cx, e.cy)) != null) {
                    if ((e._level == null ? null : (e._level == null ? null : e._level.map).getRoomAt(e.cx, e.cy)) != (this._level == null ? null : (this._level == null ? null : this._level.map).getRoomAt(this.cx, this.cy))) {
                        return (e._level == null ? null : (e._level == null ? null : e._level.map).getRoomAt(e.cx, e.cy)).isConnected(this._level == null ? null : (this._level == null ? null : this._level.map).getRoomAt(this.cx, this.cy));
                    } else {
                        return true;
                    }
                } else {
                    return false;
                }
            } else {
                return false;
            }
        } else {
            return true;
        }
    }

    public override function onLand(floors: Float): Void {
        super.onLand(floors);
        if (this.cd.fastCheck.exists(562036736)) {
            this._level.fx.landSmoke((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, null);
        }
    }

    public function explosion(inf: Rows.MobSkillRow, g: en.Grenade, feedBack: Float): Void {
        var r: Float = inf.radius * 24.0;
        g._level.fx.deflagration((g.cx + g.xr) * 24.0, (g.cy + g.yr) * 24.0 - g.hei * 0.5, r, 16711680, 6041984);
        g._level.viewport.shakeS(feedBack, feedBack, 0.5 * feedBack);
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
            if (e1.canBeHitBy(g)) {
                var value: Float;
                if (e1 == null) {
                    value = 99999.0;
                } else {
                    var value2: Float;
                    value2 = (g.cx + g.xr) * 24.0;
                    var value3: Float;
                    value3 = (g.cy + g.yr) * 24.0 - g.hei * 0.5;
                    var value4: Float;
                    value4 = (e1.cx + e1.xr) * 24.0;
                    var value5: Float;
                    value5 = (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5;
                    value = (value2 - value4) * (value2 - value4) + (value3 - value5) * (value3 - value5);
                }
                flag = value <= r * r;
            } else {
                flag = false;
            }
            if (flag) {
                var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(this, inf.power, null);
                a.addTag(9);
                a.carrier = g;
                tool.atk.AttackUtils.hit(a, e1);
                if (a.isSuccess()) {
                    var dir: Int;
                    if (e1 == null) {
                        dir = g.dir;
                    } else {
                        dir = ((g.cx + g.xr) * 24.0 > (e1.cx + e1.xr) * 24.0 ? -1 : 1);
                    }
                    e1.bump(dir * 0.3, -0.2);
                }
            }
        }
        var infRadius: Float = inf.radius;
        var infPower: Dynamic = inf.power;
        var rand: libs.Rand = null;
        var flag2: Bool = false;
        var infPower2: Float;
        if (infPower == null) {
            infPower2 = 0.0;
        } else {
            var typeof: Type.ValueType = Type.typeof(infPower);
            switch (typeof) {
                case TInt, TFloat:
                    infPower2 = cast(infPower, Float);
                case TBool:
                    infPower2 = (cast(infPower, Bool) == true ? 1.0 : 0.0);
                case TClass(Array):
                    var infPower3: Array<Float>;
                    infPower3 = infPower;
                    if (infPower3.length == 1) {
                        if (flag2 || Cdb.NO_RANDOM) {
                            infPower2 = infPower3[0];
                        } else {
                            var infPower4: Float = infPower3[0];
                            var value6: Float;
                            if (rand == null) {
                                value6 = 0.9 + Math.random() * 0.20000000000000007;
                            } else {
                                var seed: Float = (rand.seed * 16807.0) % 2147483647.0;
                                rand.seed = seed;
                                value6 = 0.9 + ((Std.int(seed) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                            }
                            var value7: Float = infPower4 * value6;
                            infPower2 = (Type.typeof(infPower3[0]) == Type.ValueType.TInt ? Std.int((value7 > 0.0 ? value7 + 0.5 : (value7 < 0.0 ? value7 - 0.5 : 0.0))) : value7);
                        }
                    } else {
                        if (flag2) {
                            infPower2 = (infPower3[0] + infPower3[1]) * 0.5;
                        } else {
                            if (rand == null) {
                                var infPower5: Float = infPower3[0];
                                var infPower6: Float = infPower3[1];
                                infPower2 = infPower5 + Math.random() * (infPower6 - infPower5);
                            } else {
                                var infPower7: Float = infPower3[0];
                                var seed2: Float = (rand.seed * 16807.0) % 2147483647.0;
                                rand.seed = seed2;
                                infPower2 = infPower7 + ((Std.int(seed2) & 1073741823) : Int) % 10007 / 10007.0 * (infPower3[1] - infPower7);
                            }
                        }
                    }
                case TClass(String):
                    infPower2 = cast(Std.parseInt("0x" + (infPower == null ? null : Std.string(infPower)).substr(1, 999)), Int);
                default:
                    infPower2 = 0.0;
            }
        }
        if (!(0.0 >= infPower2) && g._level != null) {
            for (listCurrentQuadElement in g._level.listCurrentQuadElements) {
                var value8: Float;
                if (listCurrentQuadElement == null) {
                    value8 = 99999.0;
                } else {
                    var value9: Float;
                    if (listCurrentQuadElement == null) {
                        value9 = 99999.0;
                    } else {
                        var value10: Float;
                        value10 = 0.020833333333333332;
                        var value11: Float;
                        value11 = g.cx + g.xr - (listCurrentQuadElement.cx + listCurrentQuadElement.xr);
                        var value12: Float;
                        value12 = g.cy + g.yr - value10 * g.hei - (listCurrentQuadElement.cy + listCurrentQuadElement.yr - value10 * listCurrentQuadElement.hei);
                        value9 = value11 * value11 + value12 * value12;
                    }
                    value8 = Math.sqrt(value9);
                }
                if (value8 < infRadius) {
                    var value13: Float;
                    value13 = infPower2 * g.getIntensityFromDist(listCurrentQuadElement, infRadius);
                    if (value13 <= 0.0) {
                        continue;
                    }
                    var is2: Bool;
                    is2 = true;
                    if (g.parent != null) {
                        is2 = Std.is(g.parent, en.Hero);
                    }
                    if (is2) {
                        tool.atk.AttackUtils.createFromHeroAndHit(g.parent, value13, null, listCurrentQuadElement);
                    } else {
                        tool.atk.AttackUtils.createFromMobAndHit(g.parent, value13, null, listCurrentQuadElement);
                    }
                }
            }
        }
    }

    public override function behaviourAi(): Void {
        var value: Float;
        var value2: Float;
        var oldSkill: OldSkill;
        var aTarget4: Entity;
        var value3: Float;
        var value4: Float;
        var aTarget5: Entity;
        var value5: Float;
        var left: Int;
        var pf2: Platform;
        var aTarget6: Entity;
        var value6: Float;
        var value7: Float;
        var aTarget2: Entity;
        var value8: Float;
        var left2: Int;
        var pf3: Platform;
        var move: tool.AutoMove;
        var pf4: Platform;
        var aTarget7: Entity;
        var n: Int;
        var n2: Int;
        var pf: Platform;
        var pf5: Platform;
        var aTargetCx2: Int;
        var aTarget: Entity;
        var value9: Float;
        var left3: Int;
        var pf6: Platform;
        var move3: tool.AutoMove;
        var pf7: Platform;
        var aTarget8: Entity;
        var n3: Int;
        var n4: Int;
        if (super.get_pf() == null) {
            return;
        }
        if (this.aTarget == null) {
            super.behaviour_platformPatrol();
        } else {
            var safeDist: Float = (cast 11) * 0.6;
            var aTarget3: Entity = this.aTarget;
            if (aTarget3 == null) {
                value = 99999.0;
            } else {
                if (aTarget3 == null) {
                    value2 = 99999.0;
                } else {
                    var roundtripScale:Float = 0.020833333333333332;
                    var value10: Float = this.cx + this.xr - (aTarget3.cx + aTarget3.xr);
                    var value11: Float = this.cy + this.yr - roundtripScale * this.hei - (aTarget3.cy + aTarget3.yr - roundtripScale * aTarget3.hei);
                    value2 = value10 * value10 + value11 * value11;
                }
                value = Math.sqrt(value2);
            }
            var flag: Bool;
            if (value >= safeDist) {
                oldSkill = super.getOldSkill("grenade");
                if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
                    throw "Not a OldMobSkill: " + "grenade";
                }
                flag = Std.downcast(oldSkill, tool.skill.OldMobSkill).getTouchingAreaFor(this.aTarget) != null;
            } else {
                flag = false;
            }
            if (flag) {
                this.move.stop();
            } else {
                var value12: Float = this.cy - this.aTarget.cy;
                if ((value12 < 0.0 ? -value12 : value12) <= 3.0) {
                    aTarget4 = this.aTarget;
                    if (aTarget4 == null) {
                        value3 = 99999.0;
                    } else {
                        if (aTarget4 == null) {
                            value4 = 99999.0;
                        } else {
                            var roundtripScale:Float = 0.020833333333333332;
                            var value13: Float = this.cx + this.xr - (aTarget4.cx + aTarget4.xr);
                            var value14: Float = this.cy + this.yr - roundtripScale * this.hei - (aTarget4.cy + aTarget4.yr - roundtripScale * aTarget4.hei);
                            value4 = value13 * value13 + value14 * value14;
                        }
                        value3 = Math.sqrt(value4);
                    }
                    if (value3 < safeDist) {
                        if (super.lookAtDelayed(this.aTarget)) {
                            aTarget5 = this.aTarget;
                            var dir: Int = (aTarget5 == null ? this.dir : ((this.cx + this.xr) * 24.0 > (aTarget5.cx + aTarget5.xr) * 24.0 ? -1 : 1));
                            if (super.get_pf() == null) {
                                value5 = 0.0;
                            } else {
                                var value15: Float = this.cx + this.xr;
                                if (-dir == -1) {
                                    left = super.get_pf().left;
                                } else {
                                    pf2 = super.get_pf();
                                    left = pf2.left + pf2.wid - 1 + 1;
                                }
                                var value16: Float = value15 - left;
                                value5 = (value16 < 0.0 ? -value16 : value16);
                            }
                            if (value5 >= 2.0 && super.getOldSkill("jump").isReady()) {
                                super.getOldSkill("jump").prepare(null);
                            } else {
                                this.move.stop();
                            }
                        }
                    } else {
                        aTarget6 = this.aTarget;
                        if (aTarget6 == null) {
                            value6 = 99999.0;
                        } else {
                            if (aTarget6 == null) {
                                value7 = 99999.0;
                            } else {
                                var roundtripScale:Float = 0.020833333333333332;
                                var value17: Float = this.cx + this.xr - (aTarget6.cx + aTarget6.xr);
                                var value18: Float = this.cy + this.yr - roundtripScale * this.hei - (aTarget6.cy + aTarget6.yr - roundtripScale * aTarget6.hei);
                                value7 = value17 * value17 + value18 * value18;
                            }
                            value6 = Math.sqrt(value7);
                        }
                        if ((cast 11) < value6) {
                            aTarget2 = this.aTarget;
                            var dir2: Int = (aTarget2 == null ? this.dir : ((this.cx + this.xr) * 24.0 > (aTarget2.cx + aTarget2.xr) * 24.0 ? -1 : 1));
                            if (super.get_pf() == null) {
                                value8 = 0.0;
                            } else {
                                var value19: Float = this.cx + this.xr;
                                if (dir2 == -1) {
                                    left2 = super.get_pf().left;
                                } else {
                                    pf3 = super.get_pf();
                                    left2 = pf3.left + pf3.wid - 1 + 1;
                                }
                                var value20: Float = value19 - left2;
                                value8 = (value20 < 0.0 ? -value20 : value20);
                            }
                            if (value8 <= 1.0) {
                                super.lookAtDelayed(this.aTarget);
                                super.reduceThreat(this.aTarget, (cast 3) * 2.0 / 30.0);
                            } else {
                                move = this.move;
                                pf4 = super.get_pf();
                                aTarget7 = this.aTarget;
                                move.goto(((aTarget7 == null ? this.dir : ((this.cx + this.xr) * 24.0 > (aTarget7.cx + aTarget7.xr) * 24.0 ? -1 : 1)) == -1 ? pf4.left : pf4.left + pf4.wid - 1), super.get_pf().walkY);
                            }
                        }
                    }
                } else {
                    var flag2: Bool;
                    if (this.aTarget.cx > this.cx + 3) {
                        var aTargetCx: Int = this.aTarget.cx;
                        pf5 = super.get_pf();
                        flag2 = aTargetCx < pf5.left + pf5.wid - 1 + 3;
                    } else {
                        flag2 = false;
                    }
                    if (flag2) {
                        this.move.goto(this.aTarget.cx - 1, this.cy);
                    } else {
                        if (this.aTarget.cx < this.cx - 3 && this.aTarget.cx > super.get_pf().left - 3) {
                            this.move.goto(this.aTarget.cx + 1, this.cy);
                        } else {
                            aTarget = this.aTarget;
                            var dir3: Int = (aTarget == null ? this.dir : ((this.cx + this.xr) * 24.0 > (aTarget.cx + aTarget.xr) * 24.0 ? -1 : 1));
                            if (super.get_pf() == null) {
                                value9 = 0.0;
                            } else {
                                var value21: Float = this.cx + this.xr;
                                if (dir3 == -1) {
                                    left3 = super.get_pf().left;
                                } else {
                                    pf6 = super.get_pf();
                                    left3 = pf6.left + pf6.wid - 1 + 1;
                                }
                                var value22: Float = value21 - left3;
                                value9 = (value22 < 0.0 ? -value22 : value22);
                            }
                            if (value9 > 1.0) {
                                move3 = this.move;
                                pf7 = super.get_pf();
                                aTarget8 = this.aTarget;
                                move3.goto(((aTarget8 == null ? this.dir : ((this.cx + this.xr) * 24.0 > (aTarget8.cx + aTarget8.xr) * 24.0 ? -1 : 1)) == -1 ? pf7.left : pf7.left + pf7.wid - 1), this.cy);
                            } else {
                                super.reduceThreat(this.aTarget, (cast 3) * 2.0 / 30.0);
                            }
                        }
                    }
                }
            }
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.Grenader.__eclids;
    }
}
