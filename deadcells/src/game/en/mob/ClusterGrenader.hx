// This file has been completely decompiled.
package en.mob;

import tool.skill.OldSkill;
import level.LevelMap;
import level.Platform;
import level.Room;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
import tool.Cooldown.__ClosureCtx_12687;
import tool.Cooldown.__ClosureCtx_12692;

class ClusterGrenader extends en.Mob {
    public static var __eclids: Array<Int> = [24300, 32068, 38538];

    public function new(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int) {
        super(lvl, x, y, "ClusterGrenader", dmgTier, lifeTier);
        this.radius = 19.200000000000003;
    }

    @:generated public static function create(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int): en.mob.ClusterGrenader {
        var e: en.mob.ClusterGrenader = new en.mob.ClusterGrenader(lvl, x, y, dmgTier, lifeTier);
        e.init();
        return e;
    }

    public override function initGfx(): Void {
        super.initGfx();
        var get2: SpriteLib = Assets.lib.get("atlas/grenadierCluster.atlas");
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        super.initSprite(get2, null, 0.5, 0.5, null, true, null, ImageExtender.toNormalMap((cast loader.loadCache("atlas/grenadierCluster_n.png", hxd.res.Image) : hxd.res.Image)));
        var spr: HSprite = this.spr;
        var scaleX: Float = 0.9 + Math.random() * 0.09999999999999998;
        spr.scaleX = scaleX;
        spr.scaleY = scaleX;
        this.spr.get_anim().registerStateAnim("stun", 11, null, () -> this.affects[8].length > 0 && this.getHighestAffectDurationS(8) > 0.15);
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
        this.spr.get_anim().registerStateAnim("walk", 1, cast 2, function(): Bool {
        var get2: LevelMap;
        var levelMap4: LevelMap;
        var arg0Yr: Float;
        var levelMap2: LevelMap;
        var groundYr: Float;
        var flag: Bool;
        var levelMap5: LevelMap;
        var flag2: Bool;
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
        var inf: Rows.MobSkillRow = super.getOldSkillInfos("mainGrenade");
        var atk: tool.skill.OldMobSkill = super.createOldMobSkill(inf);
        atk.addFrontRect(maxRange, 3.0, null, null, null);
        atk.addAboveRect(12.0, 6.0, cast 7, true);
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
        var rtCellX6: Array<Int> = rtCellX;
        rtCellX6[0] = this.aTarget.cx;
        var rtCellY3: Array<Int> = rtCellY;
        rtCellY3[0] = aTargetCy;
        atk.playChargeSfx(null, null);
        return;
    };
        atk.dynOnCharging = function(value: Float) {
            var tLocked2: Bool = tLocked;
            if (!tLocked2 && atk.getTouchingAreaFor(this.aTarget) != null) {
                var aTargetCy: Int = this.aTarget.cy;
                var rtCellX2: Array<Int> = rtCellX;
                rtCellX2[0] = this.aTarget.cx;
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
            this.spr.get_anim().play("atk", null, null).stopOnLastFrame();
            atk.playReleaseSfx(null, null);
        };
        atk.dynOnExecute = (this_) -> {
        var value11: Float;
        var a: Float;
        var pivot: SpritePivot;
        var libGroup: LibGroup;
        var libGroup2: LibGroup;
        var frameData: FrameData;
        var rtOrigin:tool.CPoint = null;
        var cx4: Null<Float> = (this.cx : Float);
        var cy3: Null<Float> = (this.cy : Float);
        if (rtOrigin != null) {
            var rtCellX3: Float = rtCellX[0];
            var rtCellY4: Float = rtCellY[0];
            var cx5: Float = rtOrigin.cx;
            var cy4: Float = rtOrigin.cy;
            value11 = Math.sqrt((rtCellX3 - cx5) * (rtCellX3 - cx5) + (rtCellY4 - cy4) * (rtCellY4 - cy4));
        } else {
            var rtCellX4: Float = rtCellX[0];
            var rtCellY5: Float = rtCellY[0];
            var cx4_2: Float = cast(cx4, Float);
            var cy3_2: Float = cast(cy3, Float);
            value11 = Math.sqrt((rtCellX4 - cx4_2) * (rtCellX4 - cx4_2) + (rtCellY5 - cy3_2) * (rtCellY5 - cy3_2));
        }
        if (value11 <= 2.0) {
            a = Math.atan2(rtCellY[0] - this.cy, rtCellX[0] - this.cx);
            var value2: Float = this.cx + Math.cos(a) * 3.0;
            var n: Int = Std.int((value2 > 0.0 ? value2 + 0.5 : (value2 < 0.0 ? value2 - 0.5 : 0.0)));
            var value3: Float = this.cy + Math.sin(a) * 3.0;
            var n2: Int = Std.int((value3 > 0.0 ? value3 + 0.5 : (value3 < 0.0 ? value3 - 0.5 : 0.0)));
            var rtCellX5: Array<Int> = rtCellX;
            rtCellX5[0] = n;
            var rtCellY6: Array<Int> = rtCellY;
            rtCellY6[0] = n2;
        }
        var canonAng: Float = (this.dir == 1 ? -1.0 : -2.14);
        a = Math.atan2((rtCellY[0] + 0.5) * 24.0 - this.get_shootY(), (rtCellX[0] + 0.5) * 24.0 - this.get_shootX());
        var value5: Float = a;
        while (value5 < -3.141592653589793) {
            value5 += 6.283185307179586;
        }
        while (value5 > 3.141592653589793) {
            value5 -= 6.283185307179586;
        }
        var canonAng2: Float = canonAng;
        while (canonAng2 < -3.141592653589793) {
            canonAng2 += 6.283185307179586;
        }
        while (canonAng2 > 3.141592653589793) {
            canonAng2 -= 6.283185307179586;
        }
        var value6: Float = value5 - canonAng2;
        while (value6 < -3.141592653589793) {
            value6 += 6.283185307179586;
        }
        while (value6 > 3.141592653589793) {
            value6 -= 6.283185307179586;
        }
        a = (value6 > 0.2 ? canonAng + 0.2 : (value6 < -0.2 ? canonAng - 0.2 : a));
        this._level.fx.canon(this.get_shootX(), this.get_shootY(), a);
        FlashLight.create(this._level, this.get_shootX(), this.get_shootY(), 14751763, 96.0, cast 2, 0.1, null);
        var g: en.gr.EnemyGrenade = new en.gr.EnemyGrenade(this);
        g.init();
        var gSpr: HSprite = g.spr;
                gSpr.set(null, "cannonball");
        g.cd._setF(369098752, 99999.0 * g.cd.baseFps, false);
        g.throwUsingFakePhysics(rtCellX[0], rtCellY[0]);
        g.onFixedUpdate = () -> {
        var levelMap5: LevelMap;
        var levelMap6: LevelMap;
        var cx2: Int;
        var n3: Int;
        var yr2: Float;
        var levelMap7: LevelMap;
        var cx3: Int;
        var cy2: Int;
        var rtCellX6: Float;
        var dy2: Float;
        var value11: LevelMap;
        var cx: Int;
        var cy: Int;
        var flag: Bool;
        var cd2: tool.Cooldown;
        var value12: Float;
        var flag2: Bool;
        var value13: Float;
        var get2: tool.Cooldown.ToolCdInst;
        var cdInst: tool.Cooldown.ToolCdInst;
        var flag3: Bool;
        if (g._level != null) {
            if (g._level == null) {
                levelMap5 = null;
            } else {
                levelMap5 = g._level.map;
            }
            if (levelMap5 != null) {
                if (g._level == null) {
                    levelMap6 = null;
                } else {
                    levelMap6 = g._level.map;
                }
                cx2 = g.cx;
                n3 = g.cy + 1;
                if (!levelMap6.hasColl(cx2, n3) || !(g.yr >= (g._level == null ? null : g._level.map).getGroundYr(g.cx, g.cy, g.xr, g.yr)) || g.dy != 0.0) {
                    if (!g.ignoreSlopes && Math.abs(g.dy) < 0.1) {
                        if (g._level == null) {
                            value11 = null;
                        } else {
                            value11 = g._level.map;
                        }
                        cx = g.cx;
                        cy = g.cy;
                        flag = cx >= 0 && cx < value11.wid && cy >= 0 && cy < value11.hei && value11.collisions[cx + cy * value11.wid] & 512 != 0;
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
        if (flag) {
            var dy3: Float = g.dy;
            if (dy3 == 0.0) {
                cd2 = g.cd;
                value12 = (cast(inf.props.triggerDelay, Float) + 1.0) * g.cd.baseFps;
                if (cd2.fastCheck.exists(-2090860544)) {
                    flag2 = true;
                } else {
                    cd2._setF(-2090860544, value12, false);
                    flag2 = false;
                }
                flag3 = !flag2;
            } else {
                flag3 = false;
            }
        } else {
            flag3 = false;
        }
        if (flag3) {
            g.cd._setF(369098752, cast(inf.props.triggerDelay, Float) * (this.elite ? 0.8 : 1.0) * g.cd.baseFps, false);
        }
        return;
        };
        g.onTrigger = () -> {
        var propsTriggerDelay: Null<Float>;
        var rtCellY3: Float;
        var gCd: tool.Cooldown;
        var value7: Float;
        var gCd2: tool.Cooldown;
        var value8: Float;
        var fastCheck: haxe.ds.IntMap<tool.Cooldown.ToolCdInst>;
        var get2: tool.Cooldown.ToolCdInst;
        var cdInst: tool.Cooldown.ToolCdInst;
        var value9: Float;
        var value10: Float;
        this.explosion(inf, g, 0.75);
        var cInf: Rows.MobSkillRow = this.getOldSkillInfos("subGrenade");
        var rtIndex = 0;
        var propsCount: Null<Int> = cInf.props.count;
        while (rtIndex < cast(propsCount, Int)) {
            var i = rtIndex++;
            var g_ = new en.gr.EnemyGrenadeSub(g);
            g_.init();
            g_.parent = this;
            propsTriggerDelay = cInf.props.triggerDelay;
            rtCellY3 = 0.15 + Math.random() * 0.1;
            gCd = g_.cd;
            value7 = cast(propsTriggerDelay, Float) + i * rtCellY3;
            gCd._setF(369098752, value7 * g_.cd.baseFps, false);
            value9 = 0.1 + Math.random() * 0.04999999999999999;
            value10 = 0.3 + Math.random() * 0.10000000000000003;
            g_.throwFree((i % 2 == 0 ? -1 : 1) * (i + 1) * value9, -value10);
            g_.onTrigger = () -> this.explosion(cInf, g_, 0.33);
        }
        return;
        };
        return;
    };
        atk.dynNeedFacing = function(): Bool {
        var value4: Float;
        var list: Float = this.aTarget.cy - this.cy;
        if ((list < 0.0 ? -list : list) >= 2.0) {
            var rtCellX6: Float = this.cx - this.aTarget.cx;
            value4 = (rtCellX6 < 0.0 ? -rtCellX6 : rtCellX6);
            return value4 >= 2.0;
        }
        return false;
    };
        var inf1: Rows.MobSkillRow = super.getOldSkillInfos("dodge");
        var s: OldSkill = super.createOldSkill(inf1.id, null);
        s.setTimers(inf1.charge, inf1.coolDown, null);
        s.useSoundsFromMob(inf1);
        s.dynOnChargeStart = () -> {};
        s.dynOnExecute = (inf) -> {
        var value4: Int;
        var cdInst: tool.Cooldown.ToolCdInst;
        s.playReleaseSfx(null, null);
        var mvWalk: tool.mv.MobWalk = this.get_mvWalk();
        var aTarget: Entity = this.aTarget;
        mvWalk.hJump(cast(inf1.props.distance, Float) * -(aTarget == null ? this.dir : ((this.cx + this.xr) * 24.0 > (aTarget.cx + aTarget.xr) * 24.0 ? -1 : 1)), 0.75, 1.5, false);
        this.cd._setF(562036736, 2.0 * this.cd.baseFps, false);
        this._level.fx.landSmoke((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, null);
        return;
    };
    }

    public override function get_shootX(): Float {
        return (this.cx + this.xr) * 24.0 + this.dir * 20;
    }

    public override function get_shootY(): Float {
        return (this.cy + this.yr) * 24.0 - 56.0;
    }

    public override function getSkillSpeedMul(): Float {
        return super.getSkillSpeedMul() * (this.elite ? 1.5 : 1.0);
    }

    public override function inDetectArea(e: Entity): Bool {
        if (!super.inDetectArea(e)) {
            var oldSkill: OldSkill = super.getOldSkill("mainGrenade");
            if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
                throw "Not a OldMobSkill: " + "mainGrenade";
            }
            if (Std.downcast(oldSkill, tool.skill.OldMobSkill).getTouchingAreaFor(e) == null) return false;
            if ((this._level == null ? null : (this._level == null ? null : this._level.map).getRoomAt(this.cx, this.cy)) == null) return false;
            if ((e._level == null ? null : (e._level == null ? null : e._level.map).getRoomAt(e.cx, e.cy)) == null) return false;
            var id1: Int;
            if (this._level == null) {
                id1 = -1;
            } else {
                var m1: LevelMap = this._level == null ? null : this._level.map;
                var cx1: Int = this.cx;
                var cy1: Int = this.cy;
                id1 = (cx1 >= 0 && cx1 < m1.wid && cy1 >= 0 && cy1 < m1.hei) ? m1.cellToRoom[cx1 + cy1 * m1.wid] : -1;
            }
            var id2: Int;
            if (e._level == null) {
                id2 = -1;
            } else {
                var m2: LevelMap = e._level == null ? null : e._level.map;
                var cx2: Int = e.cx;
                var cy2: Int = e.cy;
                id2 = (cx2 >= 0 && cx2 < m2.wid && cy2 >= 0 && cy2 < m2.hei) ? m2.cellToRoom[cx2 + cy2 * m2.wid] : -1;
            }
            if (id1 == id2) return true;
            return (this._level == null ? null : (this._level == null ? null : this._level.map).getRoomAt(this.cx, this.cy)).isConnected(e._level == null ? null : (e._level == null ? null : e._level.map).getRoomAt(e.cx, e.cy));
        }
        return true;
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
                    value = Math.sqrt((value2 - value4) * (value2 - value4) + (value3 - value5) * (value3 - value5));
                }
                flag = value <= r;
            } else {
                flag = false;
            }
            if (flag) {
                var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(this, inf.power, null);
                a.addTag(9);
                a.carrier = g;
                tool.atk.AttackUtils.hit(a, e1);
                if (a.isSuccess()) {
                    var dir: Int = (e1 == null ? g.dir : ((e1.cx + e1.xr) * 24.0 < (g.cx + g.xr) * 24.0 ? -1 : 1));
                    e1.bump(dir * 0.3, -0.2, null);
                }
            }
        }
        var infRadius: Float = inf.radius;
        var infPower: Dynamic = inf.power;
        var infPower2: Float;
        var rangeRng: libs.Rand = null;
        var rangeDeterministic: Bool = false;
        if (infPower == null) {
            infPower2 = 0.0;
        } else {
            var typeof: Type.ValueType = Type.typeof(infPower);
            switch (typeof) {
                case TInt, TFloat:
                    infPower2 = cast(infPower, Float);
                case TBool:
                    infPower2 = (cast(infPower, Bool) == true ? 1.0 : 0.0);
                case TClass(var38):
                    if (var38 != hl.types.ArrayBase) {
                        if (var38 != String) {
                            infPower2 = 0.0;
                        } else {
                            var infPower3: String = (infPower == null ? null : Std.string(infPower));
                            infPower2 = cast(Std.parseInt("0x" + infPower3.substr(1, 999)), Int);
                        }
                    } else {
                        var infPower4: Array<Float>;
                        infPower4 = infPower;
                        if (infPower4.length == 1) {
                            if (!rangeDeterministic && !Cdb.NO_RANDOM) {
                                var infPower5: Float;
                                infPower5 = infPower4[0];
                                var value6: Float;
                                if (rangeRng == null) {
                                    value6 = 0.9 + Math.random() * 0.20000000000000007;
                                } else {
                                    var seed: Float;
                                    seed = (rangeRng.seed * 16807.0) % 2147483647.0;
                                    rangeRng.seed = seed;
                                    value6 = 0.9 + ((Std.int(seed) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                }
                                var value7: Float;
                                value7 = infPower5 * value6;
                                var value8: Float = (Type.typeof(infPower4[0]) == Type.ValueType.TInt ? Std.int((value7 > 0.0 ? value7 + 0.5 : (value7 < 0.0 ? value7 - 0.5 : 0.0))) : value7);
                                infPower2 = value8;
                            } else {
                                infPower2 = infPower4[0];
                            }
                        } else {
                            if (rangeDeterministic) {
                                infPower2 = (infPower4[0] + infPower4[1]) * 0.5;
                            } else {
                                if (rangeRng == null) {
                                    var infPower6: Float;
                                    infPower6 = infPower4[0];
                                    var rangeUpper: Float = infPower4[1];
                                    infPower2 = infPower6 + Math.random() * (rangeUpper - infPower6);
                                } else {
                                    var infPower7: Float;
                                    infPower7 = infPower4[0];
                                    var seed2: Float;
                                    seed2 = (rangeRng.seed * 16807.0) % 2147483647.0;
                                    rangeRng.seed = seed2;
                                    infPower2 = infPower7 + ((Std.int(seed2) & 1073741823) : Int) % 10007 / 10007.0 * (infPower4[1] - infPower7);
                                }
                            }
                        }
                    }
                default:
                    infPower2 = 0.0;
            }
        }
        if (!(0.0 >= infPower2) && g._level != null) {
            for (listCurrentQuadElement in g._level.listCurrentQuadElements) {
                var value9: Float;
                if (listCurrentQuadElement == null) {
                    value9 = 99999.0;
                } else {
                    var value10: Float;
                    if (listCurrentQuadElement == null) {
                        value10 = 99999.0;
                    } else {
                        var value11: Float;
                        value11 = g.cx + g.xr - (listCurrentQuadElement.cx + listCurrentQuadElement.xr);
                        var value12: Float;
                        value12 = g.cy + g.yr - 0.020833333333333332 * g.hei - (listCurrentQuadElement.cy + listCurrentQuadElement.yr - 0.020833333333333332 * listCurrentQuadElement.hei);
                        value10 = value11 * value11 + value12 * value12;
                    }
                    value9 = Math.sqrt(value10);
                }
                if (value9 < infRadius) {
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
        for (e2 in (cast pr.Level.inlineL41(this._level.entitiesByClass, 22099) : Array<en.inter.BreakableOneWay>)) {
            var value14: Float;
            if (e2 == null) {
                value14 = 99999.0;
            } else {
                var value15: Float;
                value15 = (g.cx + g.xr) * 24.0;
                var value16: Float;
                value16 = (g.cy + g.yr) * 24.0 - g.hei * 0.5;
                var value17: Float;
                value17 = (e2.cx + e2.xr) * 24.0;
                var value18: Float;
                value18 = (e2.cy + e2.yr) * 24.0 - e2.hei * 0.5;
                value14 = Math.sqrt((value15 - value17) * (value15 - value17) + (value16 - value18) * (value16 - value18));
            }
            if (r >= value14 && g.cy < e2.cy) {
                e2.kill();
                var audioTmp = this._level.lAudio;
                var loaderTmp = hxd.Res.get_loader();
                audioTmp.playEvent((cast loaderTmp.loadCache("sfx/enm/stomp_floorbreak.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null);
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
                oldSkill = super.getOldSkill("mainGrenade");
                if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
                    throw "Not a OldMobSkill: " + "mainGrenade";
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
                            if (value5 >= 2.0 && super.getOldSkill("dodge").isReady()) {
                                super.getOldSkill("dodge").prepare(null);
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

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        if (this.spr.groupName == "atk" && !super.aiLocked()) {
            this.spr.get_anim().stopWithStateAnims();
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.ClusterGrenader.__eclids;
    }
}
