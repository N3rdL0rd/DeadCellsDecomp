// This file has been completely decompiled.
package en.mob;

import level.LevelAudio.Event;
import tool.skill.OldSkill;
import level.LevelMap;
import level.LevelTypes.SpotFlags;
import level.Platform;
import level.Room;
import libs.heaps.HParticle;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.misc.Bresenham;

class Bomber extends en.Mob {
    public static var __eclids: Array<Int> = [33982, 32068, 38538];

    public var diveSkill: tool.skill.OldMobSkill;
    public var diveSkillInfos: Rows.MobSkillRow;
    public var diveSkillArea: tool.Area;
    public var flySkill: OldSkill;
    public var flyInfos: Rows.MobSkillRow;
    public var onFront: Bool;
    public var flightTime: Float = 0.0;
    @:s public var isFlying: Bool;
    @:s public var flyTo: tool.CPoint;
    @:s public var diveHei: Float;
    @:s public var targetUndercoverS: Float;

    public function new(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int) {
        super(lvl, x, y, "Bomber", dmgTier, lifeTier);
        this.targetUndercoverS = 0.0;
        this.hei = 72.0;
        this.radius = 19.200000000000003;
        this.isFlying = false;
        this.flyTo = new tool.CPoint(this.cx, this.cy);
    }

    @:generated public static function create(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int): en.mob.Bomber {
        var e: en.mob.Bomber = new en.mob.Bomber(lvl, x, y, dmgTier, lifeTier);
        e.init();
        return e;
    }

    public override function initGfx(): Void {
        super.initGfx();
        var get2: SpriteLib = Assets.lib.get("atlas/Bomber.atlas");
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        super.initSprite(get2, null, 0.5, 0.5, null, true, null, ImageExtender.toNormalMap((cast loader.loadCache("atlas/Bomber0_n.png", hxd.res.Image) : hxd.res.Image)));
        this.spr.get_anim().registerStateAnim("fly", 12, null, () -> this.isFlying);
        this.spr.get_anim().registerStateAnim("fall", 11, null, function(): Bool {
        var onSlope: Bool;
        if (this._level != null) {
            if ((this._level == null ? null : this._level.map) != null) {
                if ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1)) {
                    if (this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0) {
                        onSlope = true;
                    } else if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        var m1: LevelMap = (this._level == null ? null : this._level.map);
                        onSlope = this.cx >= 0 && this.cx < m1.wid && this.cy >= 0 && this.cy < m1.hei && m1.collisions[this.cx + this.cy * m1.wid] & 512 != 0;
                    } else {
                        onSlope = false;
                    }
                } else if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                    var m2: LevelMap = (this._level == null ? null : this._level.map);
                    onSlope = this.cx >= 0 && this.cx < m2.wid && this.cy >= 0 && this.cy < m2.hei && m2.collisions[this.cx + this.cy * m2.wid] & 512 != 0;
                } else {
                    onSlope = false;
                }
            } else {
                onSlope = false;
            }
        } else {
            onSlope = false;
        }
        if (!onSlope && this.collisionMode != CollisionMode.Ladder && this.collisionMode != CollisionMode.WallGrab) {
            return !this.isFlying;
        }
        return false;
    });
        this.spr.get_anim().registerStateAnim("stun", 10, null, () -> this.affects[8].length > 0 && this.getHighestAffectDurationS(8) > 0.15);
        this.spr.get_anim().registerStateAnim("land", 9, null, function(): Bool {
        var onSlope: Bool;
        if (this._level != null) {
            if ((this._level == null ? null : this._level.map) != null) {
                if ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1)) {
                    if (this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0) {
                        onSlope = true;
                    } else if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        var m1: LevelMap = (this._level == null ? null : this._level.map);
                        onSlope = this.cx >= 0 && this.cx < m1.wid && this.cy >= 0 && this.cy < m1.hei && m1.collisions[this.cx + this.cy * m1.wid] & 512 != 0;
                    } else {
                        onSlope = false;
                    }
                } else if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                    var m2: LevelMap = (this._level == null ? null : this._level.map);
                    onSlope = this.cx >= 0 && this.cx < m2.wid && this.cy >= 0 && this.cy < m2.hei && m2.collisions[this.cx + this.cy * m2.wid] & 512 != 0;
                } else {
                    onSlope = false;
                }
            } else {
                onSlope = false;
            }
        } else {
            onSlope = false;
        }
        if (onSlope) {
            return this.cd.fastCheck.exists(65011712);
        }
        return false;
    });
        var anim: AnimManager = this.spr.get_anim();
        if (this._infos == null) {
            this._infos = Data.mob.byId.get(this.type);
        }
        anim.registerStateAnim("walk", 1, this._infos.props.walkAnimSpeed, this.isWalking);
        this.spr.get_anim().registerStateAnim("idle", 0, null, null);
        this.spr.get_anim().registerTransition("*", "atkALoad", "idleAtkALoad", null, null, null);
        this.spr.get_anim().registerTransition("atkA", "*", "atkAIdle", null, null, null);
        this.spr.get_anim().registerTransition("*", "atkBLoad", "idleAtkBLoad", 1.8, null, null);
        this.spr.get_anim().registerTransition("atkB", "*", "atkBIdle", null, null, null);
        this.spr.get_anim().registerTransition("*", "atkCLoad", "idleAtkCLoad", 1.8, null, null);
        this.spr.get_anim().registerTransition("atkC", "*", "atkCIdle", null, null, null);
        this.spr.get_anim().registerTransition("land", "idle", "rise", null, null, null);
        this.spr.get_anim().registerTransition("stun", "idle", "stunIdle", 1.75, null, null);
        this.onFront = false;
    }

    public override function setElite(disableEliteSkill: Bool): Void {
        super.setElite(disableEliteSkill);
        this.spr.get_anim().setStateAnimSpeed("walk", 2.0);
    }

    public override function get_shootX(): Float {
        return super.get_shootX() + this.dir * 15;
    }

    public override function initSkills(): Void {
        super.initSkills();
        var inf: Rows.MobSkillRow = super.getOldSkillInfos("cc");
        var atk: tool.skill.OldMobSkill = super.createOldMobSkill(inf);
        atk.canUse = function(): Bool {
            var n: Int;
            var n6: Int;
            var n7: Int;
            var levelMap3: LevelMap;
            var spotFlags: SpotFlags;
            var n2: Int;
            var flag2: Bool;
            var n3: Int;
            var n8: Int;
            var n9: Int;
            var n10: Int;
            var value20: Int;
            var this5: Int;
            var wid2: Int;
            var flag3: Bool;
            var wid3: Int;
            var wid4: Int;
            var n4: Int;
            var levelMap4: LevelMap;
            var wid5: Int;
            var wid6: Int;
            var wid7: Int;
            var n5: Int;
            var n11: Int;
            var n12: Int;
            var fn: ((Int, Int) -> Bool);
            var n13: Int;
            var n14: Int;
            var flag4: Bool;
            var n15: Int;
            var n16: Int;
            var flag5: Bool;
            var n17: Int;
            var n18: Int;
            var tr0_var361_2: Bool;
            if (!this.isFlying && this.aTarget != null) {
                var arg0ATarget: Entity = this.aTarget;
                var flag: Bool;
                var tr0_var9: level.LevelMap;
                var tr0_var129: level.LevelMap;
                var tr0_var16: level.LevelMap;
                var tr0_var215: level.LevelMap;
                var tr0_var41: level.LevelTypes.SpotFlags;
                var tr0_var231: level.LevelMap;
                var tr0_var35: level.LevelMap;
                var tr0_var322: level.LevelMap;
                var tr0_var332: level.LevelTypes.SpotFlags;
                var tr0_var354: Int;
                var tr0_var364: level.LevelMap;
                var tr0_var397: level.LevelMap;
                var tr0_var451: level.LevelMap;
                var tr0_var461: level.LevelTypes.SpotFlags;
                var tr0_var480: level.LevelMap;
                var tr0_var516: level.LevelMap;
                var tr0_var573: level.LevelMap;
                var tr0_var584: level.LevelTypes.SpotFlags;
                var tr0_var615: Int;
                var tr0_rtFlag0:Bool = false;
                var tr0_rtLimit0:Null<Int> = null;
                var tr0_rtOwner0:Entity = this;
                var tr0_var13: Bool;
                if (Std.is(arg0ATarget, en.inter.Door) || Std.is(arg0ATarget, en.active.EtheralDoorSocle)) {
                    if (this._level == null) {
                        tr0_var9 = null;
                    } else {
                        tr0_var9 = this._level.map;
                    }
                    var tr0_eCx: Int = arg0ATarget.cx;
                    var tr0_eCy: Int = arg0ATarget.cy;
                    tr0_var13 = tr0_var9.hasColl(tr0_eCx, tr0_eCy);
                } else {
                    tr0_var13 = false;
                }
                if (tr0_var13) {
                    tr0_var361_2 = this.sightCheckCase(arg0ATarget.cx - 1, arg0ATarget.cy, (null : Null<Int>)) || this.sightCheckCase(arg0ATarget.cx + 1, arg0ATarget.cy, (null : Null<Int>));
                } else {
                    var tr0_var95: Int = Std.int((this.cx + this.xr) * 24.0 / 24.0);
                    var tr0_var106: Int = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
                    var tr0_var115: Int = Std.int((arg0ATarget.cx + arg0ATarget.xr) * 24.0 / 24.0);
                    var tr0_var126: Int = Std.int(((arg0ATarget.cy + arg0ATarget.yr) * 24.0 - arg0ATarget.hei * 0.5) / 24.0);
                    if (tr0_rtLimit0 != null) {
                        var tr0_var127: Int = tr0_var95;
                        var tr0_var29: Int = tr0_var106;
                        var tr0_var30: Int = tr0_var115;
                        var tr0_var31: Int = tr0_var126;
                        if (tr0_rtOwner0._level == null) {
                            tr0_var129 = null;
                        } else {
                            tr0_var129 = tr0_rtOwner0._level.map;
                        }
                        var tr0_var37: Bool;
                        if (!(tr0_var95 >= 0 && tr0_var95 < tr0_var129.wid && tr0_var106 >= 0 && tr0_var106 < tr0_var129.hei) || tr0_var129.hasColl(tr0_var95, tr0_var106) && tr0_var129.collisions[tr0_var95 + tr0_var106 * tr0_var129.wid] & 4 == 0) {
                            if (tr0_rtFlag0) {
                                if (tr0_rtOwner0._level == null) {
                                    tr0_var16 = null;
                                } else {
                                    tr0_var16 = tr0_rtOwner0._level.map;
                                }
                                if (tr0_var95 >= 0 && tr0_var95 < tr0_var16.wid && tr0_var106 >= 0 && tr0_var106 < tr0_var16.hei) {
                                    if (tr0_var16.collisions[tr0_var95 + tr0_var106 * tr0_var16.wid] & 8 != 0) {
                                        if (tr0_var16.hasColl(tr0_var95, tr0_var106 + 1)) {
                                            var tr0_rtIndex = tr0_var106 - 1;
                                            tr0_var37 = tr0_var95 >= 0 && tr0_var95 < tr0_var16.wid && tr0_rtIndex >= 0 && tr0_rtIndex < tr0_var16.hei && tr0_var16.collisions[tr0_var95 + (tr0_rtIndex) * tr0_var16.wid] & 512 != 0;
                                        } else {
                                            tr0_var37 = true;
                                        }
                                    } else {
                                        tr0_var37 = false;
                                    }
                                } else {
                                    tr0_var37 = false;
                                }
                            } else {
                                tr0_var37 = false;
                            }
                        } else {
                            tr0_var37 = true;
                        }
                        var tr0_var40: Bool;
                        if (!tr0_var37) {
                            if (tr0_rtOwner0._level == null) {
                                tr0_var215 = null;
                            } else {
                                tr0_var215 = tr0_rtOwner0._level.map;
                            }
                            var tr0_var217: Int = cast(tr0_rtLimit0, Int);
                            var tr0_var220: Int = tr0_var95 + tr0_var106 * tr0_var215.wid;
                            if (tr0_var220 >= tr0_var215.fastSpots.length) {
                                tr0_var40 = false;
                            } else {
                                tr0_var41 = tr0_var215.fastSpots[tr0_var220];
                                if (tr0_var41 != null && (tr0_var217 > 31 ? tr0_var41.high : tr0_var41.low) & 1 << tr0_var217 != 0) { tr0_var40 = true; } else { tr0_var40 = false; }
                            }
                        } else {
                            tr0_var40 = true;
                        }
                        var tr0_var341: Bool;
                        if (tr0_var40) {
                            if (tr0_rtOwner0._level == null) {
                                tr0_var231 = null;
                            } else {
                                tr0_var231 = tr0_rtOwner0._level.map;
                            }
                            var tr0_var44: Bool;
                            if (!(tr0_var115 >= 0 && tr0_var115 < tr0_var231.wid && tr0_var126 >= 0 && tr0_var126 < tr0_var231.hei) || tr0_var231.hasColl(tr0_var115, tr0_var126) && tr0_var231.collisions[tr0_var115 + tr0_var126 * tr0_var231.wid] & 4 == 0) {
                                if (tr0_rtFlag0) {
                                    if (tr0_rtOwner0._level == null) {
                                        tr0_var35 = null;
                                    } else {
                                        tr0_var35 = tr0_rtOwner0._level.map;
                                    }
                                    if (tr0_var115 >= 0 && tr0_var115 < tr0_var35.wid && tr0_var126 >= 0 && tr0_var126 < tr0_var35.hei) {
                                        if (tr0_var35.collisions[tr0_var115 + tr0_var126 * tr0_var35.wid] & 8 != 0) {
                                            if (tr0_var35.hasColl(tr0_var115, tr0_var126 + 1)) {
                                                var tr0_rtIndex = tr0_var126 - 1;
                                                tr0_var44 = tr0_var115 >= 0 && tr0_var115 < tr0_var35.wid && tr0_rtIndex >= 0 && tr0_rtIndex < tr0_var35.hei && tr0_var35.collisions[tr0_var115 + (tr0_rtIndex) * tr0_var35.wid] & 512 != 0;
                                            } else {
                                                tr0_var44 = true;
                                            }
                                        } else {
                                            tr0_var44 = false;
                                        }
                                    } else {
                                        tr0_var44 = false;
                                    }
                                } else {
                                    tr0_var44 = false;
                                }
                            } else {
                                tr0_var44 = true;
                            }
                            var tr0_var45: Bool;
                            if (!tr0_var44) {
                                if (tr0_rtOwner0._level == null) {
                                    tr0_var322 = null;
                                } else {
                                    tr0_var322 = tr0_rtOwner0._level.map;
                                }
                                var tr0_var324: Int = cast(tr0_rtLimit0, Int);
                                var tr0_var327: Int = tr0_var115 + tr0_var126 * tr0_var322.wid;
                                if (tr0_var327 >= tr0_var322.fastSpots.length) {
                                    tr0_var45 = false;
                                } else {
                                    tr0_var332 = tr0_var322.fastSpots[tr0_var327];
                                    if (tr0_var332 != null && (tr0_var324 > 31 ? tr0_var332.high : tr0_var332.low) & 1 << tr0_var324 != 0) { tr0_var45 = true; } else { tr0_var45 = false; }
                                }
                            } else {
                                tr0_var45 = true;
                            }
                            tr0_var341 = !tr0_var45;
                        } else {
                            tr0_var341 = true;
                        }
                        if (tr0_var341) {
                            tr0_var361_2 = false;
                        } else {
                            var tr0_var344: Int = tr0_var126 - tr0_var106;
                            var tr0_var345: Int = tr0_var115 - tr0_var95;
                            var tr0_var347: Int = (tr0_var344 < 0 ? -tr0_var344 : tr0_var344);
                            var tr0_var349: Int = (tr0_var345 < 0 ? -tr0_var345 : tr0_var345);
                            var tr0_var350: Bool = tr0_var347 > tr0_var349;
                            if (tr0_var350) {
                                tr0_var127 = tr0_var106;
                                tr0_var29 = tr0_var95;
                                tr0_var30 = tr0_var126;
                                tr0_var31 = tr0_var115;
                            }
                            if (tr0_var30 < tr0_var127) {
                                var tr0_var351: Int = tr0_var127;
                                tr0_var127 = tr0_var30;
                                tr0_var30 = tr0_var351;
                                var tr0_var352: Int = tr0_var29;
                                tr0_var29 = tr0_var31;
                                tr0_var31 = tr0_var352;
                            }
                            var tr0_var353: Int = tr0_var30 - tr0_var127;
                            var tr0_var354: Int = tr0_var31 - tr0_var29;
                            var tr0_var356T: Int = (tr0_var354 < 0 ? -tr0_var354 : tr0_var354);
                            var tr0_var356: Int = Math.floor(tr0_var356T);
                            var tr0_var360: Int = Math.floor(tr0_var353 / 2.0);
                            var tr0_var49: Int = tr0_var29;
                            var tr0_var50: Int = (tr0_var29 < tr0_var31 ? 1 : -1);
                            var tr0_var361: Bool = true;
                            if (tr0_var350) {
                                for (tr0_var362 in tr0_var127...(tr0_var30 + 1)) {
                                    if (tr0_rtOwner0._level == null) {
                                        tr0_var364 = null;
                                    } else {
                                        tr0_var364 = tr0_rtOwner0._level.map;
                                    }
                                    var tr0_var58: Bool;
                                    if (!(tr0_var49 >= 0 && tr0_var49 < tr0_var364.wid && tr0_var362 >= 0 && tr0_var362 < tr0_var364.hei) || (tr0_var49 >= 0 && tr0_var49 < tr0_var364.wid && tr0_var362 >= 0 && tr0_var362 < tr0_var364.hei ? tr0_var364.collisions[tr0_var49 + tr0_var362 * tr0_var364.wid] & 1 != 0 : true) && tr0_var364.collisions[tr0_var49 + tr0_var362 * tr0_var364.wid] & 4 == 0) {
                                        if (tr0_rtFlag0) {
                                            if (tr0_rtOwner0._level == null) {
                                                tr0_var397 = null;
                                            } else {
                                                tr0_var397 = tr0_rtOwner0._level.map;
                                            }
                                            if (tr0_var49 >= 0 && tr0_var49 < tr0_var397.wid && tr0_var362 >= 0 && tr0_var362 < tr0_var397.hei) {
                                                if (tr0_var397.collisions[tr0_var49 + tr0_var362 * tr0_var397.wid] & 8 != 0) {
                                                    if (tr0_var397.hasColl(tr0_var49, tr0_var362 + 1)) {
                                                        var tr0_rtIndex = tr0_var362 - 1;
                                                        tr0_var58 = tr0_var49 >= 0 && tr0_var49 < tr0_var397.wid && tr0_rtIndex >= 0 && tr0_rtIndex < tr0_var397.hei && tr0_var397.collisions[tr0_var49 + (tr0_rtIndex) * tr0_var397.wid] & 512 != 0;
                                                    } else {
                                                        tr0_var58 = true;
                                                    }
                                                } else {
                                                    tr0_var58 = false;
                                                }
                                            } else {
                                                tr0_var58 = false;
                                            }
                                        } else {
                                            tr0_var58 = false;
                                        }
                                    } else {
                                        tr0_var58 = true;
                                    }
                                    var tr0_var60: Bool;
                                    if (!tr0_var58) {
                                        if (tr0_rtOwner0._level == null) {
                                            tr0_var451 = null;
                                        } else {
                                            tr0_var451 = tr0_rtOwner0._level.map;
                                        }
                                        var tr0_var453: Int = cast(tr0_rtLimit0, Int);
                                        var tr0_var456: Int = tr0_var49 + tr0_var362 * tr0_var451.wid;
                                        if (tr0_var456 >= tr0_var451.fastSpots.length) {
                                            tr0_var60 = false;
                                        } else {
                                            tr0_var461 = tr0_var451.fastSpots[tr0_var456];
                                            if (tr0_var461 != null && (tr0_var453 > 31 ? tr0_var461.high : tr0_var461.low) & 1 << tr0_var453 != 0) { tr0_var60 = true; } else { tr0_var60 = false; }
                                        }
                                    } else {
                                        tr0_var60 = true;
                                    }
                                    if (!tr0_var60) {
                                        tr0_var361 = false;
                                        break;
                                    }
                                    var tr0_var471: Int = tr0_var360 - tr0_var356;
                                    tr0_var360 = tr0_var471;
                                    if (tr0_var471 < 0) {
                                        tr0_var49 += tr0_var50;
                                        tr0_var360 += tr0_var353;
                                    }
                                }
                            } else {
                                for (tr0_var478 in tr0_var127...(tr0_var30 + 1)) {
                                    if (tr0_rtOwner0._level == null) {
                                        tr0_var480 = null;
                                    } else {
                                        tr0_var480 = tr0_rtOwner0._level.map;
                                    }
                                    var tr0_var571: Bool;
                                    if (!(tr0_var478 >= 0 && tr0_var478 < tr0_var480.wid && tr0_var49 >= 0 && tr0_var49 < tr0_var480.hei) || (tr0_var478 >= 0 && tr0_var478 < tr0_var480.wid && tr0_var49 >= 0 && tr0_var49 < tr0_var480.hei ? tr0_var480.collisions[tr0_var478 + tr0_var49 * tr0_var480.wid] & 1 != 0 : true) && tr0_var480.collisions[tr0_var478 + tr0_var49 * tr0_var480.wid] & 4 == 0) {
                                        if (tr0_rtFlag0) {
                                            if (tr0_rtOwner0._level == null) {
                                                tr0_var516 = null;
                                            } else {
                                                tr0_var516 = tr0_rtOwner0._level.map;
                                            }
                                            if (tr0_var478 >= 0 && tr0_var478 < tr0_var516.wid && tr0_var49 >= 0 && tr0_var49 < tr0_var516.hei) {
                                                if (tr0_var516.collisions[tr0_var478 + tr0_var49 * tr0_var516.wid] & 8 != 0) {
                                                    if (tr0_var516.hasColl(tr0_var478, tr0_var49 + 1)) {
                                                        var tr0_rtIndex = tr0_var49 - 1;
                                                        tr0_var571 = tr0_var478 >= 0 && tr0_var478 < tr0_var516.wid && tr0_rtIndex >= 0 && tr0_rtIndex < tr0_var516.hei && tr0_var516.collisions[tr0_var478 + (tr0_rtIndex) * tr0_var516.wid] & 512 != 0;
                                                    } else {
                                                        tr0_var571 = true;
                                                    }
                                                } else {
                                                    tr0_var571 = false;
                                                }
                                            } else {
                                                tr0_var571 = false;
                                            }
                                        } else {
                                            tr0_var571 = false;
                                        }
                                    } else {
                                        tr0_var571 = true;
                                    }
                                    var tr0_var581: Bool;
                                    if (!tr0_var571) {
                                        if (tr0_rtOwner0._level == null) {
                                            tr0_var573 = null;
                                        } else {
                                            tr0_var573 = tr0_rtOwner0._level.map;
                                        }
                                        var tr0_var575: Int = cast(tr0_rtLimit0, Int);
                                        var tr0_var578: Int = tr0_var478 + tr0_var49 * tr0_var573.wid;
                                        if (tr0_var578 >= tr0_var573.fastSpots.length) {
                                            tr0_var581 = false;
                                        } else {
                                            tr0_var584 = tr0_var573.fastSpots[tr0_var578];
                                            if (tr0_var584 != null && (tr0_var575 > 31 ? tr0_var584.high : tr0_var584.low) & 1 << tr0_var575 != 0) { tr0_var581 = true; } else { tr0_var581 = false; }
                                        }
                                    } else {
                                        tr0_var581 = true;
                                    }
                                    if (!tr0_var581) {
                                        tr0_var361 = false;
                                        break;
                                    }
                                    var tr0_var594: Int = tr0_var360 - tr0_var356;
                                    tr0_var360 = tr0_var594;
                                    if (tr0_var594 < 0) {
                                        tr0_var49 += tr0_var50;
                                        tr0_var360 += tr0_var353;
                                    }
                                }
                            }
                            tr0_var361_2 = tr0_var361;
                        }
                    } else {
                        var tr0_var598: Int = tr0_var95;
                        var tr0_var599: Int = tr0_var106;
                        var tr0_var600: Int = tr0_var115;
                        var tr0_var601: Int = tr0_var126;
                        var tr0_var61: ((Int, Int) -> Bool) = (tr0_rtFlag0 ? this.isPositionEmptyWithoutOneWay : this.isPositionEmpty);
                        if (!(tr0_var61(tr0_var95, tr0_var106) && tr0_var61(tr0_var115, tr0_var126))) {
                            tr0_var361_2 = false;
                        } else {
                            var tr0_var605: Int = tr0_var126 - tr0_var106;
                            var tr0_var606: Int = tr0_var115 - tr0_var95;
                            var tr0_var608: Int = (tr0_var605 < 0 ? -tr0_var605 : tr0_var605);
                            var tr0_var610: Int = (tr0_var606 < 0 ? -tr0_var606 : tr0_var606);
                            var tr0_var611: Bool = tr0_var608 > tr0_var610;
                            if (tr0_var611) {
                                tr0_var598 = tr0_var106;
                                tr0_var599 = tr0_var95;
                                tr0_var600 = tr0_var126;
                                tr0_var601 = tr0_var115;
                            }
                            if (tr0_var600 < tr0_var598) {
                                var tr0_var612: Int = tr0_var598;
                                tr0_var598 = tr0_var600;
                                tr0_var600 = tr0_var612;
                                var tr0_var613: Int = tr0_var599;
                                tr0_var599 = tr0_var601;
                                tr0_var601 = tr0_var613;
                            }
                            var tr0_var614: Int = tr0_var600 - tr0_var598;
                            var tr0_var615: Int = tr0_var601 - tr0_var599;
                            var tr0_var619T: Int = (tr0_var615 < 0 ? -tr0_var615 : tr0_var615);
                            var tr0_var619: Int = Math.floor(tr0_var619T);
                            var tr0_var623: Int = Math.floor(tr0_var614 / 2.0);
                            var tr0_var624: Int = tr0_var599;
                            var tr0_var625: Int = (tr0_var599 < tr0_var601 ? 1 : -1);
                            var tr0_var626: Bool = true;
                            if (tr0_var611) {
                                for (tr0_var630 in tr0_var598...(tr0_var600 + 1)) {
                                    if (!tr0_var61(tr0_var624, tr0_var630)) {
                                        tr0_var626 = false;
                                        break;
                                    }
                                    var tr0_var633: Int = tr0_var623 - tr0_var619;
                                    tr0_var623 = tr0_var633;
                                    if (tr0_var633 < 0) {
                                        tr0_var624 += tr0_var625;
                                        tr0_var623 += tr0_var614;
                                    }
                                }
                            } else {
                                for (tr0_var640 in tr0_var598...(tr0_var600 + 1)) {
                                    if (!tr0_var61(tr0_var640, tr0_var624)) {
                                        tr0_var626 = false;
                                        break;
                                    }
                                    var tr0_var643: Int = tr0_var623 - tr0_var619;
                                    tr0_var623 = tr0_var643;
                                    if (tr0_var643 < 0) {
                                        tr0_var624 += tr0_var625;
                                        tr0_var623 += tr0_var614;
                                    }
                                }
                            }
                            tr0_var361_2 = tr0_var626;
                        }
                    }
                }
            } else {
                tr0_var361_2 = false;
            }
            var levelMap: LevelMap;
            if (tr0_var361_2) {
                if (this._level == null) {
                    levelMap = null;
                } else {
                    levelMap = this._level.map;
                }
                var aTargetCx: Int = this.aTarget.cx;
                var aTargetCy: Int = this.aTarget.cy;
                return !(levelMap.hasColl(aTargetCx, aTargetCy));}
            return false;
        };
        atk.addFrontRect(inf.radius, 1.5, 0.75, null, null);
        atk.dynOnChargeStart = () -> {
            var loop: AnimManager = this.spr.get_anim().play(inf.chargeAnim, null, null).loop(null);
            if (!loop.destroyed && loop.stack.length > 0) {
                loop.stack[loop.stack.length - 1].speed = cast(inf.chargeAnimSpd, Float);
            }
            atk.playChargeSfx(null, null);
            return;
        };
        atk.dynOnAttackAnim = () -> {
            var play: AnimManager = this.spr.get_anim().play(inf.execAnim, null, null);
            if (!play.destroyed && play.stack.length > 0) {
                play.stack[play.stack.length - 1].speed = cast(inf.execAnimSpd, Float);
            }
            atk.playReleaseSfx(null, null);
            return;
        };
        atk.dynOnExecute = function(value: Float): Void {
            this.bump(this.dir * cast(inf.props.bump, Float), 0.0, null);
        };
        atk.dynOnTouchEntity = function(this_): Void {
            tool.atk.AttackUtils.createFromMobAndHit(this, inf.power, null, this_);
        };
        var inf1: Rows.MobSkillRow = super.getOldSkillInfos("bomb");
        var atk1: tool.skill.OldMobSkill = super.createOldMobSkill(inf1);
        atk1.canUse = () -> !this.isFlying;
        atk1.addFrontRect((cast(inf1.props.range, Int) : Int) * 2, 3.0, inf1.props.distance, null, null);
        var list:Array<Int>;var list2:Array<Int>=[];list=[];
        var id = (hxbit.Serializer.SEQ << 24) | ++hxbit.Serializer.UID;
        list[0] = 0;
        list2[0] = 0;
        atk1.dynOnChargeStart=function():Void {    var loop: AnimManager = this.spr.get_anim().play(inf1.chargeAnim, null, null).loop(null);
            if (!loop.destroyed && loop.stack.length > 0) {
                loop.stack[loop.stack.length - 1].speed = cast(inf1.chargeAnimSpd, Float);
            }
            atk1.playChargeSfx(null, null);var y=this.aTarget.cy; list[0]=this.aTarget.cx;list2[0]=y;};
        atk1.dynOnAttackAnim = function(): Void {
            var play: AnimManager = this.spr.get_anim().play(inf1.execAnim, null, null);
            if (!play.destroyed && play.stack.length > 0) {
                play.stack[play.stack.length - 1].speed = cast(inf1.execAnimSpd, Float);
            }
            atk1.playReleaseSfx(null, null);
        };
        atk1.dynOnExecute = function(inf: Float): Void {
            var g: en.gr.EnemyGrenade = new en.gr.EnemyGrenade(this);
            g.init();
            var gCd: tool.Cooldown = g.cd;
            gCd._setF(369098752, cast(inf1.props.triggerDelay, Float) * g.cd.baseFps, false);
            g.cancelVelocities();
            g.throwUsingFakePhysics(list[0], list2[0]);
            g.onTrigger = () -> {
                var e: tool.Team.TeamIterator;
                var value2: Float;
                var n: Bool;
                var str: String;
                var this6: Array<Float>;
                var value3: Float;
                var value4: Float;
                var value5: Float;
                var value6: Float;
                var value7: Float;
                var value8: Float;
                var value9: Float;
                var value10: Float;
                var r: Float = inf1.radius * 24.0;
                g._level.fx.deflagration((g.cx + g.xr) * 24.0, (g.cy + g.yr) * 24.0 - g.hei * 0.5, r, 16711680, 6041984);
                g._level.viewport.shakeS(0.5, 0.5, 0.3);
                if (this._team == null) {
                    e = null;
                } else {
                    var team: tool.Team = this._team;
                    e = team.opponentsIterator.reset(team);
                }
                while (e.hasNext()) {
                    var e1: Entity = e.next();
                    if (e1.canBeHitBy(g)) {
                        var value11: Float;
                        if (e1 == null) {
                            value11 = 99999.0;
                        } else {
                            var value12: Float = (g.cx + g.xr) * 24.0;
                            var value13: Float = (g.cy + g.yr) * 24.0 - g.hei * 0.5;
                            var value14: Float = (e1.cx + e1.xr) * 24.0;
                            var value2 = (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5;
                            value11 = (value12 - value14) * (value12 - value14) + (value13 - value2) * (value13 - value2);
                        }
                        n = value11 <= r * r;
                    } else {
                        n = false;
                    }
                    if (n) {
                        var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(this, inf1.power, null);
                        a.addTag(9);
                        a.carrier = g;
                        tool.atk.AttackUtils.hit(a, e1);
                        if (a.isSuccess()) {
                            var dir = e1 == null ? g.dir : ((g.cx + g.xr) * 24.0 > (e1.cx + e1.xr) * 24.0 ? -1 : 1);
                            e1.bump(dir * 0.3, -0.2, null);
                        }
                    }
                }
                var radius: Float = inf1.radius;
                var power: Dynamic = inf1.power;
                var trR0_var2: libs.Rand = null;
                var trR0_var3: Bool = false;
                var power3: Float;
                if (power == null) {
                    power3 = 0.0;
                } else {
                    var trR0_typeof2: Type.ValueType = Type.typeof(power);
                    switch (trR0_typeof2) {
                        case TInt, TFloat:
                            power3 = cast(power, Float);
                        case TBool:
                            power3 = (cast(power, Bool) == true ? 1.0 : 0.0);
                        case TClass(Array):
                            var trR0_var15: Array<Float> = power;
                            if (trR0_var15.length == 1) {
                                if (trR0_var3 || Cdb.NO_RANDOM) {
                                    power3 = trR0_var15[0];
                                } else {
                                    var trR0_var41: Float = trR0_var15[0];
                                    var trR0_var19: Float;
                                    if (trR0_var2 == null) {
                                        trR0_var19 = 0.9 + Math.random() * 0.20000000000000007;
                                    } else {
                                        var trR0_var51: Float = (trR0_var2.seed * 16807.0) % 2147483647.0;
                                        trR0_var2.seed = trR0_var51;
                                        trR0_var19 = 0.9 + ((Std.int(trR0_var51) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                    }
                                    var trR0_var63: Float = trR0_var41 * trR0_var19;
                                    power3 = (Type.typeof(trR0_var15[0]) == Type.ValueType.TInt ? Std.int((trR0_var63 > 0.0 ? trR0_var63 + 0.5 : (trR0_var63 < 0.0 ? trR0_var63 - 0.5 : 0.0))) : trR0_var63);
                                }
                            } else {
                                if (trR0_var3) {
                                    power3 = (trR0_var15[0] + trR0_var15[1]) * 0.5;
                                } else {
                                    if (trR0_var2 == null) {
                                        var trR0_var94: Float = trR0_var15[0];
                                        var trR0_var100: Float = trR0_var15[1];
                                        power3 = trR0_var94 + Math.random() * (trR0_var100 - trR0_var94);
                                    } else {
                                        var trR0_var110: Float = trR0_var15[0];
                                        var trR0_var118: Float = (trR0_var2.seed * 16807.0) % 2147483647.0;
                                        trR0_var2.seed = trR0_var118;
                                        power3 = trR0_var110 + ((Std.int(trR0_var118) & 1073741823) : Int) % 10007 / 10007.0 * (trR0_var15[1] - trR0_var110);
                                    }
                                }
                            }
                        case TClass(String):
                            power3 = cast(Std.parseInt("0x" + (power == null ? null : Std.string(power)).substr(1, 999)), Int);
                        default:
                            power3 = 0.0;
                    }
                }
                if (!(0.0 >= power3) && g._level != null) {
                    for (listCurrentQuadElement in g._level.listCurrentQuadElements) {
                        var value15: Float;
                        if (listCurrentQuadElement == null) {
                            value15 = 99999.0;
                        } else {
                            var value16: Float;
                            if (listCurrentQuadElement == null) {
                                value16 = 99999.0;
                            } else {
                                var rpHalf = 0.020833333333333332;
                                var value17: Float = g.cx + g.xr - (listCurrentQuadElement.cx + listCurrentQuadElement.xr);
                                var value18: Float = g.cy + g.yr - rpHalf * g.hei - (listCurrentQuadElement.cy + listCurrentQuadElement.yr - rpHalf * listCurrentQuadElement.hei);
                                value16 = value17 * value17 + value18 * value18;
                            }
                            value15 = Math.sqrt(value16);
                        }
                        if (value15 < radius) {
                            var value19: Float = power3 * g.getIntensityFromDist(listCurrentQuadElement, radius);
                            if (value19 <= 0.0) {
                                continue;
                            }
                            var is2: Bool = true;
                            if (g.parent != null) {
                                is2 = Std.is(g.parent, en.Hero);
                            }
                            if (is2) {
                                tool.atk.AttackUtils.createFromHeroAndHit(g.parent, value19, null, listCurrentQuadElement);
                            } else {
                                tool.atk.AttackUtils.createFromMobAndHit(g.parent, value19, null, listCurrentQuadElement);
                            }
                        }
                    }
                }
                return;
            };
        };
        var inf2: Rows.MobSkillRow = super.getOldSkillInfos("skyDive");
        this.diveHei = cast(inf2.props.distance, Float);
        var atk2: tool.skill.OldMobSkill = super.createOldMobSkill(inf2);
        this.diveSkill = atk2;
        this.diveSkillInfos = inf2;
        atk2.canUseOn = (inf) -> {
            var n6: Int;
            var n7: Int;
            var frames: Bool;
            var spotFlags: Bool;
            var this6: SpotFlags;
            var n19: Int;
            var flag2: Bool;
            var n8: LevelMap;
            var n9: Int;
            var n10: Int;
            var this7: Bool;
            var n20: Int;
            var flag3: Int;
            var this5: Int;
            var wid2: Int;
            var wid3: Int;
            var levelMap5: LevelMap;
            var levelMap4: Int;
            var wid4: Int;
            var fn: Bool;
            var n21: Int;
            var wid5: Int;
            var wid6: Int;
            var n11: Bool;
            var n12: LevelMap;
            var wid7: Int;
            var n13: Int;
            var n14: Bool;
            var flag4: SpotFlags;
            var n15: Int;
            var n16: Int;
            var flag5: Int;
            var fn2: ((Int, Int) -> Bool);
            var n17: Int;
            var flag8: Bool;
            var n18: Int;
            var tr1_var361_2: Bool;
            if (this.isFlying && (this.cy + this.yr) * 24.0 < (inf.cy + inf.yr) * 24.0) {
                var flag6: Bool;
                var tr1_var9: level.LevelMap;
                var tr1_var129: level.LevelMap;
                var tr1_var16: level.LevelMap;
                var tr1_var215: level.LevelMap;
                var tr1_var41: level.LevelTypes.SpotFlags;
                var tr1_var231: level.LevelMap;
                var tr1_var35: level.LevelMap;
                var tr1_var322: level.LevelMap;
                var tr1_var332: level.LevelTypes.SpotFlags;
                var tr1_var354: Int;
                var tr1_var364: level.LevelMap;
                var tr1_var397: level.LevelMap;
                var tr1_var451: level.LevelMap;
                var tr1_var461: level.LevelTypes.SpotFlags;
                var tr1_var480: level.LevelMap;
                var tr1_var516: level.LevelMap;
                var tr1_var573: level.LevelMap;
                var tr1_var584: level.LevelTypes.SpotFlags;
                var tr1_var615: Int;
                var tr1_rtFlag0:Bool = false;
                var tr1_rtLimit0:Null<Int> = null;
                var tr1_rtOwner0:Entity = this;
                var tr1_var13: Bool;
                if (Std.is(inf, en.inter.Door) || Std.is(inf, en.active.EtheralDoorSocle)) {
                    if (this._level == null) {
                        tr1_var9 = null;
                    } else {
                        tr1_var9 = this._level.map;
                    }
                    var tr1_eCx: Int = inf.cx;
                    var tr1_eCy: Int = inf.cy;
                    tr1_var13 = tr1_var9.hasColl(tr1_eCx, tr1_eCy);
                } else {
                    tr1_var13 = false;
                }
                if (tr1_var13) {
                    tr1_var361_2 = this.sightCheckCase(inf.cx - 1, inf.cy, (null : Null<Int>)) || this.sightCheckCase(inf.cx + 1, inf.cy, (null : Null<Int>));
                } else {
                    var tr1_var95: Int = Std.int((this.cx + this.xr) * 24.0 / 24.0);
                    var tr1_var106: Int = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
                    var tr1_var115: Int = Std.int((inf.cx + inf.xr) * 24.0 / 24.0);
                    var tr1_var126: Int = Std.int(((inf.cy + inf.yr) * 24.0 - inf.hei * 0.5) / 24.0);
                    if (tr1_rtLimit0 != null) {
                        var tr1_var127: Int = tr1_var95;
                        var tr1_var29: Int = tr1_var106;
                        var tr1_var30: Int = tr1_var115;
                        var tr1_var31: Int = tr1_var126;
                        if (tr1_rtOwner0._level == null) {
                            tr1_var129 = null;
                        } else {
                            tr1_var129 = tr1_rtOwner0._level.map;
                        }
                        var tr1_var37: Bool;
                        if (!(tr1_var95 >= 0 && tr1_var95 < tr1_var129.wid && tr1_var106 >= 0 && tr1_var106 < tr1_var129.hei) || tr1_var129.hasColl(tr1_var95, tr1_var106) && tr1_var129.collisions[tr1_var95 + tr1_var106 * tr1_var129.wid] & 4 == 0) {
                            if (tr1_rtFlag0) {
                                if (tr1_rtOwner0._level == null) {
                                    tr1_var16 = null;
                                } else {
                                    tr1_var16 = tr1_rtOwner0._level.map;
                                }
                                if (tr1_var95 >= 0 && tr1_var95 < tr1_var16.wid && tr1_var106 >= 0 && tr1_var106 < tr1_var16.hei) {
                                    if (tr1_var16.collisions[tr1_var95 + tr1_var106 * tr1_var16.wid] & 8 != 0) {
                                        if (tr1_var16.hasColl(tr1_var95, tr1_var106 + 1)) {
                                            var tr1_rtIndex = tr1_var106 - 1;
                                            tr1_var37 = tr1_var95 >= 0 && tr1_var95 < tr1_var16.wid && tr1_rtIndex >= 0 && tr1_rtIndex < tr1_var16.hei && tr1_var16.collisions[tr1_var95 + (tr1_rtIndex) * tr1_var16.wid] & 512 != 0;
                                        } else {
                                            tr1_var37 = true;
                                        }
                                    } else {
                                        tr1_var37 = false;
                                    }
                                } else {
                                    tr1_var37 = false;
                                }
                            } else {
                                tr1_var37 = false;
                            }
                        } else {
                            tr1_var37 = true;
                        }
                        var tr1_var40: Bool;
                        if (!tr1_var37) {
                            if (tr1_rtOwner0._level == null) {
                                tr1_var215 = null;
                            } else {
                                tr1_var215 = tr1_rtOwner0._level.map;
                            }
                            var tr1_var217: Int = cast(tr1_rtLimit0, Int);
                            var tr1_var220: Int = tr1_var95 + tr1_var106 * tr1_var215.wid;
                            if (tr1_var220 >= tr1_var215.fastSpots.length) {
                                tr1_var40 = false;
                            } else {
                                tr1_var41 = tr1_var215.fastSpots[tr1_var220];
                                if (tr1_var41 != null && (tr1_var217 > 31 ? tr1_var41.high : tr1_var41.low) & 1 << tr1_var217 != 0) { tr1_var40 = true; } else { tr1_var40 = false; }
                            }
                        } else {
                            tr1_var40 = true;
                        }
                        var tr1_var341: Bool;
                        if (tr1_var40) {
                            if (tr1_rtOwner0._level == null) {
                                tr1_var231 = null;
                            } else {
                                tr1_var231 = tr1_rtOwner0._level.map;
                            }
                            var tr1_var44: Bool;
                            if (!(tr1_var115 >= 0 && tr1_var115 < tr1_var231.wid && tr1_var126 >= 0 && tr1_var126 < tr1_var231.hei) || tr1_var231.hasColl(tr1_var115, tr1_var126) && tr1_var231.collisions[tr1_var115 + tr1_var126 * tr1_var231.wid] & 4 == 0) {
                                if (tr1_rtFlag0) {
                                    if (tr1_rtOwner0._level == null) {
                                        tr1_var35 = null;
                                    } else {
                                        tr1_var35 = tr1_rtOwner0._level.map;
                                    }
                                    if (tr1_var115 >= 0 && tr1_var115 < tr1_var35.wid && tr1_var126 >= 0 && tr1_var126 < tr1_var35.hei) {
                                        if (tr1_var35.collisions[tr1_var115 + tr1_var126 * tr1_var35.wid] & 8 != 0) {
                                            if (tr1_var35.hasColl(tr1_var115, tr1_var126 + 1)) {
                                                var tr1_rtIndex = tr1_var126 - 1;
                                                tr1_var44 = tr1_var115 >= 0 && tr1_var115 < tr1_var35.wid && tr1_rtIndex >= 0 && tr1_rtIndex < tr1_var35.hei && tr1_var35.collisions[tr1_var115 + (tr1_rtIndex) * tr1_var35.wid] & 512 != 0;
                                            } else {
                                                tr1_var44 = true;
                                            }
                                        } else {
                                            tr1_var44 = false;
                                        }
                                    } else {
                                        tr1_var44 = false;
                                    }
                                } else {
                                    tr1_var44 = false;
                                }
                            } else {
                                tr1_var44 = true;
                            }
                            var tr1_var45: Bool;
                            if (!tr1_var44) {
                                if (tr1_rtOwner0._level == null) {
                                    tr1_var322 = null;
                                } else {
                                    tr1_var322 = tr1_rtOwner0._level.map;
                                }
                                var tr1_var324: Int = cast(tr1_rtLimit0, Int);
                                var tr1_var327: Int = tr1_var115 + tr1_var126 * tr1_var322.wid;
                                if (tr1_var327 >= tr1_var322.fastSpots.length) {
                                    tr1_var45 = false;
                                } else {
                                    tr1_var332 = tr1_var322.fastSpots[tr1_var327];
                                    if (tr1_var332 != null && (tr1_var324 > 31 ? tr1_var332.high : tr1_var332.low) & 1 << tr1_var324 != 0) { tr1_var45 = true; } else { tr1_var45 = false; }
                                }
                            } else {
                                tr1_var45 = true;
                            }
                            tr1_var341 = !tr1_var45;
                        } else {
                            tr1_var341 = true;
                        }
                        if (tr1_var341) {
                            tr1_var361_2 = false;
                        } else {
                            var tr1_var344: Int = tr1_var126 - tr1_var106;
                            var tr1_var345: Int = tr1_var115 - tr1_var95;
                            var tr1_var347: Int = (tr1_var344 < 0 ? -tr1_var344 : tr1_var344);
                            var tr1_var349: Int = (tr1_var345 < 0 ? -tr1_var345 : tr1_var345);
                            var tr1_var350: Bool = tr1_var347 > tr1_var349;
                            if (tr1_var350) {
                                tr1_var127 = tr1_var106;
                                tr1_var29 = tr1_var95;
                                tr1_var30 = tr1_var126;
                                tr1_var31 = tr1_var115;
                            }
                            if (tr1_var30 < tr1_var127) {
                                var tr1_var351: Int = tr1_var127;
                                tr1_var127 = tr1_var30;
                                tr1_var30 = tr1_var351;
                                var tr1_var352: Int = tr1_var29;
                                tr1_var29 = tr1_var31;
                                tr1_var31 = tr1_var352;
                            }
                            var tr1_var353: Int = tr1_var30 - tr1_var127;
                            var tr1_var354: Int = tr1_var31 - tr1_var29;
                            var tr1_var356T: Int = (tr1_var354 < 0 ? -tr1_var354 : tr1_var354);
                            var tr1_var356: Int = Math.floor(tr1_var356T);
                            var tr1_var360: Int = Math.floor(tr1_var353 / 2.0);
                            var tr1_var49: Int = tr1_var29;
                            var tr1_var50: Int = (tr1_var29 < tr1_var31 ? 1 : -1);
                            var tr1_var361: Bool = true;
                            if (tr1_var350) {
                                for (tr1_var362 in tr1_var127...(tr1_var30 + 1)) {
                                    if (tr1_rtOwner0._level == null) {
                                        tr1_var364 = null;
                                    } else {
                                        tr1_var364 = tr1_rtOwner0._level.map;
                                    }
                                    var tr1_var58: Bool;
                                    if (!(tr1_var49 >= 0 && tr1_var49 < tr1_var364.wid && tr1_var362 >= 0 && tr1_var362 < tr1_var364.hei) || (tr1_var49 >= 0 && tr1_var49 < tr1_var364.wid && tr1_var362 >= 0 && tr1_var362 < tr1_var364.hei ? tr1_var364.collisions[tr1_var49 + tr1_var362 * tr1_var364.wid] & 1 != 0 : true) && tr1_var364.collisions[tr1_var49 + tr1_var362 * tr1_var364.wid] & 4 == 0) {
                                        if (tr1_rtFlag0) {
                                            if (tr1_rtOwner0._level == null) {
                                                tr1_var397 = null;
                                            } else {
                                                tr1_var397 = tr1_rtOwner0._level.map;
                                            }
                                            if (tr1_var49 >= 0 && tr1_var49 < tr1_var397.wid && tr1_var362 >= 0 && tr1_var362 < tr1_var397.hei) {
                                                if (tr1_var397.collisions[tr1_var49 + tr1_var362 * tr1_var397.wid] & 8 != 0) {
                                                    if (tr1_var397.hasColl(tr1_var49, tr1_var362 + 1)) {
                                                        var tr1_rtIndex = tr1_var362 - 1;
                                                        tr1_var58 = tr1_var49 >= 0 && tr1_var49 < tr1_var397.wid && tr1_rtIndex >= 0 && tr1_rtIndex < tr1_var397.hei && tr1_var397.collisions[tr1_var49 + (tr1_rtIndex) * tr1_var397.wid] & 512 != 0;
                                                    } else {
                                                        tr1_var58 = true;
                                                    }
                                                } else {
                                                    tr1_var58 = false;
                                                }
                                            } else {
                                                tr1_var58 = false;
                                            }
                                        } else {
                                            tr1_var58 = false;
                                        }
                                    } else {
                                        tr1_var58 = true;
                                    }
                                    var tr1_var60: Bool;
                                    if (!tr1_var58) {
                                        if (tr1_rtOwner0._level == null) {
                                            tr1_var451 = null;
                                        } else {
                                            tr1_var451 = tr1_rtOwner0._level.map;
                                        }
                                        var tr1_var453: Int = cast(tr1_rtLimit0, Int);
                                        var tr1_var456: Int = tr1_var49 + tr1_var362 * tr1_var451.wid;
                                        if (tr1_var456 >= tr1_var451.fastSpots.length) {
                                            tr1_var60 = false;
                                        } else {
                                            tr1_var461 = tr1_var451.fastSpots[tr1_var456];
                                            if (tr1_var461 != null && (tr1_var453 > 31 ? tr1_var461.high : tr1_var461.low) & 1 << tr1_var453 != 0) { tr1_var60 = true; } else { tr1_var60 = false; }
                                        }
                                    } else {
                                        tr1_var60 = true;
                                    }
                                    if (!tr1_var60) {
                                        tr1_var361 = false;
                                        break;
                                    }
                                    var tr1_var471: Int = tr1_var360 - tr1_var356;
                                    tr1_var360 = tr1_var471;
                                    if (tr1_var471 < 0) {
                                        tr1_var49 += tr1_var50;
                                        tr1_var360 += tr1_var353;
                                    }
                                }
                            } else {
                                for (tr1_var478 in tr1_var127...(tr1_var30 + 1)) {
                                    if (tr1_rtOwner0._level == null) {
                                        tr1_var480 = null;
                                    } else {
                                        tr1_var480 = tr1_rtOwner0._level.map;
                                    }
                                    var tr1_var571: Bool;
                                    if (!(tr1_var478 >= 0 && tr1_var478 < tr1_var480.wid && tr1_var49 >= 0 && tr1_var49 < tr1_var480.hei) || (tr1_var478 >= 0 && tr1_var478 < tr1_var480.wid && tr1_var49 >= 0 && tr1_var49 < tr1_var480.hei ? tr1_var480.collisions[tr1_var478 + tr1_var49 * tr1_var480.wid] & 1 != 0 : true) && tr1_var480.collisions[tr1_var478 + tr1_var49 * tr1_var480.wid] & 4 == 0) {
                                        if (tr1_rtFlag0) {
                                            if (tr1_rtOwner0._level == null) {
                                                tr1_var516 = null;
                                            } else {
                                                tr1_var516 = tr1_rtOwner0._level.map;
                                            }
                                            if (tr1_var478 >= 0 && tr1_var478 < tr1_var516.wid && tr1_var49 >= 0 && tr1_var49 < tr1_var516.hei) {
                                                if (tr1_var516.collisions[tr1_var478 + tr1_var49 * tr1_var516.wid] & 8 != 0) {
                                                    if (tr1_var516.hasColl(tr1_var478, tr1_var49 + 1)) {
                                                        var tr1_rtIndex = tr1_var49 - 1;
                                                        tr1_var571 = tr1_var478 >= 0 && tr1_var478 < tr1_var516.wid && tr1_rtIndex >= 0 && tr1_rtIndex < tr1_var516.hei && tr1_var516.collisions[tr1_var478 + (tr1_rtIndex) * tr1_var516.wid] & 512 != 0;
                                                    } else {
                                                        tr1_var571 = true;
                                                    }
                                                } else {
                                                    tr1_var571 = false;
                                                }
                                            } else {
                                                tr1_var571 = false;
                                            }
                                        } else {
                                            tr1_var571 = false;
                                        }
                                    } else {
                                        tr1_var571 = true;
                                    }
                                    var tr1_var581: Bool;
                                    if (!tr1_var571) {
                                        if (tr1_rtOwner0._level == null) {
                                            tr1_var573 = null;
                                        } else {
                                            tr1_var573 = tr1_rtOwner0._level.map;
                                        }
                                        var tr1_var575: Int = cast(tr1_rtLimit0, Int);
                                        var tr1_var578: Int = tr1_var478 + tr1_var49 * tr1_var573.wid;
                                        if (tr1_var578 >= tr1_var573.fastSpots.length) {
                                            tr1_var581 = false;
                                        } else {
                                            tr1_var584 = tr1_var573.fastSpots[tr1_var578];
                                            if (tr1_var584 != null && (tr1_var575 > 31 ? tr1_var584.high : tr1_var584.low) & 1 << tr1_var575 != 0) { tr1_var581 = true; } else { tr1_var581 = false; }
                                        }
                                    } else {
                                        tr1_var581 = true;
                                    }
                                    if (!tr1_var581) {
                                        tr1_var361 = false;
                                        break;
                                    }
                                    var tr1_var594: Int = tr1_var360 - tr1_var356;
                                    tr1_var360 = tr1_var594;
                                    if (tr1_var594 < 0) {
                                        tr1_var49 += tr1_var50;
                                        tr1_var360 += tr1_var353;
                                    }
                                }
                            }
                            tr1_var361_2 = tr1_var361;
                        }
                    } else {
                        var tr1_var598: Int = tr1_var95;
                        var tr1_var599: Int = tr1_var106;
                        var tr1_var600: Int = tr1_var115;
                        var tr1_var601: Int = tr1_var126;
                        var tr1_var61: ((Int, Int) -> Bool) = (tr1_rtFlag0 ? this.isPositionEmptyWithoutOneWay : this.isPositionEmpty);
                        if (!(tr1_var61(tr1_var95, tr1_var106) && tr1_var61(tr1_var115, tr1_var126))) {
                            tr1_var361_2 = false;
                        } else {
                            var tr1_var605: Int = tr1_var126 - tr1_var106;
                            var tr1_var606: Int = tr1_var115 - tr1_var95;
                            var tr1_var608: Int = (tr1_var605 < 0 ? -tr1_var605 : tr1_var605);
                            var tr1_var610: Int = (tr1_var606 < 0 ? -tr1_var606 : tr1_var606);
                            var tr1_var611: Bool = tr1_var608 > tr1_var610;
                            if (tr1_var611) {
                                tr1_var598 = tr1_var106;
                                tr1_var599 = tr1_var95;
                                tr1_var600 = tr1_var126;
                                tr1_var601 = tr1_var115;
                            }
                            if (tr1_var600 < tr1_var598) {
                                var tr1_var612: Int = tr1_var598;
                                tr1_var598 = tr1_var600;
                                tr1_var600 = tr1_var612;
                                var tr1_var613: Int = tr1_var599;
                                tr1_var599 = tr1_var601;
                                tr1_var601 = tr1_var613;
                            }
                            var tr1_var614: Int = tr1_var600 - tr1_var598;
                            var tr1_var615: Int = tr1_var601 - tr1_var599;
                            var tr1_var619T: Int = (tr1_var615 < 0 ? -tr1_var615 : tr1_var615);
                            var tr1_var619: Int = Math.floor(tr1_var619T);
                            var tr1_var623: Int = Math.floor(tr1_var614 / 2.0);
                            var tr1_var624: Int = tr1_var599;
                            var tr1_var625: Int = (tr1_var599 < tr1_var601 ? 1 : -1);
                            var tr1_var626: Bool = true;
                            if (tr1_var611) {
                                for (tr1_var630 in tr1_var598...(tr1_var600 + 1)) {
                                    if (!tr1_var61(tr1_var624, tr1_var630)) {
                                        tr1_var626 = false;
                                        break;
                                    }
                                    var tr1_var633: Int = tr1_var623 - tr1_var619;
                                    tr1_var623 = tr1_var633;
                                    if (tr1_var633 < 0) {
                                        tr1_var624 += tr1_var625;
                                        tr1_var623 += tr1_var614;
                                    }
                                }
                            } else {
                                for (tr1_var640 in tr1_var598...(tr1_var600 + 1)) {
                                    if (!tr1_var61(tr1_var640, tr1_var624)) {
                                        tr1_var626 = false;
                                        break;
                                    }
                                    var tr1_var643: Int = tr1_var623 - tr1_var619;
                                    tr1_var623 = tr1_var643;
                                    if (tr1_var643 < 0) {
                                        tr1_var624 += tr1_var625;
                                        tr1_var623 += tr1_var614;
                                    }
                                }
                            }
                            tr1_var361_2 = tr1_var626;
                        }
                    }
                }
            } else {
                tr1_var361_2 = false;
            }
            if (tr1_var361_2) {
                var distToGroundCase: Float = this.distToGroundCase();
                var propsTriggerDistance: Float = cast(inf2.props.triggerDistance, Float);
                if (distToGroundCase >= propsTriggerDistance) {
                    return this.distToGroundCase() <= cast(inf2.props.max, Int);
                }
            }
            return false;
        };
        var area: tool.Area = new tool.Area(24.0 * inf2.radius, 24.0 * this.diveHei * 2.0);
        area.setRelativePos(this, 0.0, area.heiPx * 0.5);
        atk2.areas.push(area);
        var daggers: Array<HParticle> = ([] : Array<HParticle>);
        this.diveSkillArea = new tool.Area((cast(this.diveSkillInfos.props.range, Int):Int)*2*24,cast(this.diveSkillInfos.props.height,Float)*24.0);
        this.diveSkillArea.setRelativePos(this, 0.0, 0.0);
        atk2.dynOnChargeStart = () -> {
            var value21: pr.Level;
            var loop: AnimManager = this.spr.get_anim().play(inf2.chargeAnim, null, null).loop(null);
            if (!loop.destroyed && loop.stack.length > 0) {
                loop.stack[loop.stack.length - 1].speed = cast(inf2.chargeAnimSpd, Float);
            }
            var this2: en.mob.Bomber = this;
            this2.bdx *= 0.2;
            var this6: en.mob.Bomber = this;
            this6.bdy *= 0.3;
            var this7: en.mob.Bomber = this;
            this7.dx *= 0.05;
            var this5: en.mob.Bomber = this;
            this5.dy *= 0.05;
            var levelMap2: LevelMap;
            if (this._level == null) {
                levelMap2 = null;
            } else {
                levelMap2 = this._level.map;
            }
            var groundY: Int = levelMap2.getGroundY(this.cx, this.cy);
            for (i in 1...Std.int(inf2.radius)) {
                var this3: en.mob.Bomber = this;
                var bomberFlyingDagger2: HParticle = this3._level.fx.bomberFlyingDagger(this, i * 24);
                daggers.push(bomberFlyingDagger2);
                var this4: en.mob.Bomber = this;
                var bomberFlyingDagger3: HParticle = this4._level.fx.bomberFlyingDagger(this, -i * 24);
                daggers.push(bomberFlyingDagger3);
            }
            return;
        };
        atk2.dynOnAttackAnim = () -> {
            atk2.playChargeSfx(null, null);
            var play: AnimManager = this.spr.get_anim().play(inf2.execAnim, null, null);
            if (!play.destroyed && play.stack.length > 0) {
                play.stack[play.stack.length - 1].speed = cast(inf2.execAnimSpd, Float);
            }
            play.stopOnLastFrame();
            return;
        };
        atk2.dynOnExecute = (inf) -> {
            var cdInst: tool.Cooldown.ToolCdInst;
            atk2.playReleaseSfx(null, null);
            this.stopFlight(true);
            this.cancelVelocities();
            this.bump(0.0, cast(inf2.props.bump, Float), true);
            var cd2: tool.Cooldown = this.cd;
            var frames: Float = Math.ffloor(4.0 * this.cd.baseFps * 1000.0) / 1000.0;
            var get2: tool.Cooldown.ToolCdInst = cd2.fastCheck.get(-1556086784);
            if (get2!=null && frames<get2.frames && false) {} else {
                if (frames <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        cd2.cdList.remove(get2);
                        get2.frames = 0.0;
                        cd2.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = frames;
                    } else {
                        cdInst = new tool.Cooldown.ToolCdInst(-1556086784, frames);
                        cd2.fastCheck.set(-1556086784, cdInst);
                        cd2.cdList.push(cdInst);
                    }
                }
            }
            this.disableRepellingForS(3.0, true);
            var cd3: tool.Cooldown = this.cd;
            cd3._unsetK(-2038431744);
            return;
        };
        atk2.dynOnInterrupt = function(_arg: Float) {
            for (d in daggers) {
                d.kill();
            }
        };
        var inf1=super.getOldSkillInfos("fly");
        var s: OldSkill = super.createOldSkill(inf1.id, null);
        this.flyInfos = inf1;
        this.flySkill = s;
        s.setTimers(inf1.charge, inf1.coolDown, null);
        s.useSoundsFromMob(inf1);
        s.dynOnChargeStart = () -> {
            var levelMap3: Float;
            var spotFlags: Float;
            var value20: Float;
            var value21: Float;
            var get2: tool.Cooldown.ToolCdInst;
            var cdInst: tool.Cooldown.ToolCdInst;
            for (e in (cast pr.Level.inlineL41(this._level.entitiesByClass, 33982) : Array<en.mob.Bomber>)) {
                var flag7: Bool;
                if (e != this && e.life > 0 && !e.destroyed) {
                    if (e == null) {
                        levelMap3 = 99999.0;
                    } else {
                        if (e == null) {
                            spotFlags = 99999.0;
                        } else {
                            var rpHalf2 = 0.020833333333333332;
                            var value20 = this.cx + this.xr - (e.cx + e.xr);
                            var value21 = this.cy + this.yr - rpHalf2 * this.hei - (e.cy + e.yr - rpHalf2 * e.hei);
                            spotFlags = value20 * value20 + value21 * value21;
                        }
                        levelMap3 = Math.sqrt(spotFlags);
                    }
                    flag7 = levelMap3 <= 12.0;
                } else {
                    flag7 = false;
                }
                if (flag7) {
                    var eCd: tool.Cooldown = e.cd;
                    var frames2: Float = Math.ffloor(cast(inf1.props.lock, Float) * e.cd.baseFps * 1000.0) / 1000.0;
                    get2 = eCd.fastCheck.get(-2036334592);
                    if (get2 != null && frames2 < get2.frames && false) {
                    }else {
                        if (frames2 <= 0.0 && get2 != null) {
                            if (get2 != null) {
                                eCd.cdList.remove(get2);
                                get2.frames = 0.0;
                                eCd.fastCheck.remove(get2.k);
                            }
                        } else {
                            if (get2 != null) {
                                get2.frames = frames2;
                            } else {
                                cdInst = new tool.Cooldown.ToolCdInst(-2036334592, frames2);
                                eCd.fastCheck.set(-2036334592, cdInst);
                                eCd.cdList.push(cdInst);
                            }
                        }
                    }}
            }
            s.playChargeSfx(null, null);
            return;
        };
        s.dynOnCharging = function(r): Void { this._level.fx.chargeCaster(this, r, 10795474); };
        s.dynOnExecute = function(inf: Float): Void {
            this.startFlight();
            this._level.fx.flightStartJump((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, 5674665);
            var aTarget: Entity = this.aTarget;
            this.bump((aTarget==null?this.dir:((this.cx+this.xr)*24.0 > (aTarget.cx+aTarget.xr)*24.0 ? -1:1)) * (cast(s.data, Int) : Int) / 100.0 * cast(inf1.props.bump, Float) * 0.4, -cast(inf1.props.bump, Float), null);
            this.lockAiS(inf1.lockAiAfter);
            s.playReleaseSfx(null, null);
            var e: Event = this._level.lAudio.playEventOn((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/enm/enm_bomber_fly.wav", hxd.res.Sound); }) : hxd.res.Sound), this, null, null, null);
            e.holdWhile(function(): Bool {
                if (this.isFlying) {
                    var life: Int = this.life;
                    if (life > 0) {
                        return !this.destroyed;
                    }
                    return false;
                }
                return false;
            }, true, (null:(hxd.snd.Channel -> Void)));
        };
    }

    public override function onDamage(a: tool.atk.AttackData): Void {
        super.onDamage(a);
        var flag: Bool;
        if (this.isFlying) {
            var levelMap: LevelMap = (this._level == null ? null : this._level.map);
            var cx2: Int = this.cx;
            var cy2: Int = this.cy;
            flag = !(levelMap.hasColl(cx2, cy2));
        } else {
            flag = false;
        }
        if (flag && a.dmgType == DamageType.Physical) {
            var r: Float = super.getDiminishingFactor(59, 2, 4, null);
            super.setAffectS(8, r);
            super.bump(-0.2 * a.dirSourceToTarget(), 0.0, null);
            if (r > 0.0) {
                this.stopFlight(false);
            }
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        if (this.cd.fastCheck.exists(-1553989632)) {
            var spr2: HSprite = this.spr;
            var scaled: Float = spr2.scaleY * (0.5 + 0.5 * (1.0 - this.cd._getRatio(-1553989632)));
            spr2.scaleY = scaled;
        }
        if (this.isFlying) {
            var spr3: HSprite = this.spr;
            var bobbed: Float = spr3.y + Math.sin(this.flightTime * 0.2) * 3.0;
            spr3.y = bobbed;
            this.flightTime += super.get_tmod();
        }
        if (this.cd.fastCheck.exists(-1556086784) && !this.cd._hasSetF(-1551892480, 0.03 * this.cd.baseFps, false)) {
            tool.OnionSkin.fromEntity(this, null, 16711680, false);
        }
        if (this.isFlying && !super.hasSkillCharging()) {
            this._level.fx.tailLine(this, 7812095, 0.6, 1.0, cast 1, cast 0, cast -8);
            if (!this.cd._hasSetF(-1549795328, 0.03 * this.cd.baseFps, false)) {
                this._level.fx.bomberJetpack(this, (((this.spr != null ? this.spr.x : (this.cx + this.xr) * 24.0)) - this.dir * 13), ((this.spr != null ? this.spr.y : (this.cy + this.yr) * 24.0)) - this.hei * 0.5 - 10.0, 1.57 + this.dir * 0.3 + this.dx * 1.1, 14522675, 7812095);
            }
            var flag: Bool;
            if (!this.cd._hasSetF(-1547698176, 0.03 * this.cd.baseFps, false)) {
                var value: Float;
                value = this.dx + this.bdx;
                if (!((value < 0.0 ? -value : value) >= 0.04)) {
                    var value2: Float;
                    value2 = this.dy + this.bdy;
                    flag = (value2 < 0.0 ? -value2 : value2) >= 0.04;
                } else {
                    flag = true;
                }
            } else {
                flag = false;
            }
            if (flag) {
                this._level.fx.bomberJetpackSmoke(this, (((this.spr != null ? this.spr.x : (this.cx + this.xr) * 24.0)) - this.dir * 13), ((this.spr != null ? this.spr.y : (this.cy + this.yr) * 24.0)) - this.hei * 0.5 - 10.0, 1.57 + this.dir * 0.3 + this.dx * 1.1);
            }
        }
    }

    public function startFlight(): Void {
        this.onFront = true;
        super.setDepth(Const.DP_FOREGROUND);
        this.dx *= 0.2;
        this.dy *= 0.2;
        this.flightTime = 0.0;
        this.isFlying = true;
        this.hasGravity = false;
        this.collisionMode = CollisionMode.None;
        this.frict = cast(this.flyInfos.props.frict, Float);
        this.flySkill.startCooldown(null);
    }

    public function stopFlight(safely: Bool): Void {
        var cd2: tool.Cooldown = this.cd;
        cd2._unsetK(-1556086784);
        this.isFlying = false;
        this.hasGravity = true;
        this.collisionMode = CollisionMode.Normal;
        this.frict = 0.3;
        this.fallStartY = (this.cy + this.yr) * 24.0;
        this.spr.get_anim().stopWithStateAnims();
        if (safely) {
            super.setAffectS(63, 3.0);
        }
    }

    public override function inDetectArea(e: Entity): Bool {
        var flag: Bool;
        if (!super.inDetectArea(e)) {
            var value: Float = this.cx - e.cx;
            if ((value < 0.0 ? -value : value) <= 2.0 && e.cy >= this.cy - 8 && this.cy + 8 >= e.cy) {
                var value2: Float;
                value2 = this.cy - e.cy;
                flag = (value2 < 0.0 ? -value2 : value2) >= 3.0;
            } else {
                flag = false;
            }
        } else {
            flag = true;
        }
        var roomAt: Room;
        if (!flag) {
            if (this._level == null) {
                roomAt = null;
            } else {
                var levelMap: LevelMap = (this._level == null ? null : this._level.map);
                roomAt = levelMap.getRoomAt(this.cx, this.cy);
            }
        } else {
            return true;
        }
        var roomAt2: Room;
        if (e._level == null) {
            roomAt2 = null;
        } else {
            var levelMap2: LevelMap = (e._level == null ? null : e._level.map);
            roomAt2 = levelMap2.getRoomAt(e.cx, e.cy);
        }
        var value3: Float;
        if (roomAt == roomAt2) {
            if (e == null) {
                value3 = 99999.0;
            } else {
                var value4: Float;
                if (e == null) {
                    value4 = 99999.0;
                } else {
                    var value5: Float;
                    value5 = this.cx + this.xr - (e.cx + e.xr);
                    var value6: Float;
                    value6 = this.cy + this.yr - 0.020833333333333332 * this.hei - (e.cy + e.yr - 0.020833333333333332 * e.hei);
                    value4 = value5 * value5 + value6 * value6;
                }
                value3 = Math.sqrt(value4);
            }
        } else {
            return false;
        }
        return value3 <= 9.0;
    }

    public override function onStep(): Void {
        super.onStep();
    }

    public override function onLand(floors: Float): Void {
        super.onLand(floors);
        if (this.onFront) {
            this.onFront = false;
            super.setDepth(Const.DP_ROOM_MAIN);
        }
        if (this.cd.fastCheck.exists(-1556086784)) {
            var inf: Rows.MobSkillRow = this.diveSkillInfos;
            super.enableRepelling();
            var cd2: tool.Cooldown = this.cd;
            cd2._unsetK(-1556086784);
            this._level.fx.landHeavy((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, 1119270, 11406091);
            super.lockAiS(inf.lockAiAfter);
            super.getOldSkill("skyDive").playHitSfx(null, null);
            this.spr.get_anim().stopWithStateAnims();
            this.spr.get_anim().play("atkCIdle", null, null);
            var cd3: tool.Cooldown = this.cd;
            cd3._setF(-1553989632, 0.22 * this.cd.baseFps, false);
            var n: Int = cast(inf.props.range, Int) + 1;
            for (ox in -cast(inf.props.range, Int)...n) {
                var levelMap: LevelMap;
                if (this._level == null) {
                    levelMap = null;
                } else {
                    levelMap = this._level.map;
                }
                var n2: Int;
                n2 = this.cx + ox;
                var cy2: Int;
                cy2 = this.cy;
                var hasColl: Bool;
                if (!(levelMap.hasColl(n2, cy2))) {
                    var levelMap2: LevelMap;
                    if (this._level == null) {
                        levelMap2 = null;
                    } else {
                        levelMap2 = this._level.map;
                    }
                    var n3: Int;
                    n3 = this.cx + ox;
                    var n4: Int;
                    n4 = this.cy + 1;
                    hasColl = levelMap2.hasColl(n3, n4);
                } else {
                    hasColl = false;
                }
                if (hasColl) {
                    this._level.fx.groundExplosion((this.cx + ox + 0.5) * 24.0, (this.cy + 1) * 24, 16711680, null);
                }
            }
        }
    }

    public override function behaviourAi(): Void {
        var owner = this;
        if (this.cd.fastCheck.exists(-1556086784)) {
            return;
        }
        var flag: Bool;
        if (this.aTarget != null) {
            var aTarget3: Entity = this.aTarget;
            flag = aTarget3.life > 0 && !aTarget3.destroyed;
        } else {
            flag = false;
        }
        if (flag && this.aTarget.cy - (this._level == null ? null : this._level.map).getCeilY(this.aTarget.cx, this.aTarget.cy, null, null) < this.diveHei) {
            this.cd._setF(-1545601024, 0.3 * this.cd.baseFps, false);
            this.targetUndercoverS += 0.03333333333333333;
        } else {
            if (!this.cd.fastCheck.exists(-1545601024)) {
                this.targetUndercoverS = 0.0;
            }
        }
        var flag2: Bool;
        if (this.aTarget != null) {
            var aTarget4: Entity = this.aTarget;
            flag2 = aTarget4.life > 0 && !aTarget4.destroyed;
        } else {
            flag2 = false;
        }
        var targetIsUndercover: Bool = flag2 && this.targetUndercoverS >= 0.6;
        if (this.isFlying) {
            var flag3: Bool;
            if (this.aTarget != null) {
                var aTarget5: Entity = this.aTarget;
                flag3 = !(aTarget5.life > 0 && !aTarget5.destroyed);
            } else {
                flag3 = true;
            }
            if (flag3 || !this.aTarget.canBeDetected()) {
                if (!this.cd._hasSetF(-2030043136, 5.0 * this.cd.baseFps, false)) {
                    var all: Array<h2d.col.IPoint> = Bresenham.getDisc(this.cx, this.cy, 12);
                    var dh: tool.DecisionHelper<h2d.col.IPoint> = new tool.DecisionHelper((cast all : Array<h2d.col.IPoint>));
                    for (i in 0...dh.elementsCount) {
                        var flag4: Bool;
                        if (!dh.all[i].out) {
                            var item2: h2d.col.IPoint = dh.all[i].item;
                            var levelMap: LevelMap = (owner._level == null ? null : owner._level.map);
                            var x2: Int = item2.x;
                            var y2: Int = item2.y;
                            if (!(levelMap.hasColl(x2, y2))) {
                                var levelMap2: LevelMap = (owner._level == null ? null : owner._level.map);
                                var x3: Int = item2.x;
                                var n: Int = item2.y + 1;
                                flag4 = !(levelMap2.hasColl(x3, n));
                            } else {
                                flag4 = true;
                            }
                        } else {
                            flag4 = false;
                        }
                        if (flag4) {
                            dh.all[i].out = true;
                        }
                    }
                    for (i2 in 0...dh.elementsCount) {
                        if (!dh.all[i2].out) {
                            var item3: h2d.col.IPoint = dh.all[i2].item;
                            var value = owner.cx + owner.xr;
                            var value2: Float = owner.cy + owner.yr - 0.020833333333333332 * owner.hei;
                            var value3 = item3.x + 0.5;
                            var value4 = item3.y + 0.5;
                            var all2: tool.DecisionHelper.DecisionElement<h2d.col.IPoint> = dh.all[i2];
                            all2.score += -Math.sqrt((value - value3) * (value - value3) + (value2 - value4) * (value2 - value4));
                        }
                    }
                    for (i3 in 0...dh.elementsCount) {
                        if (!dh.all[i3].out) {
                            var randomPoint:h2d.col.IPoint = dh.all[i3].item; randomPoint;
                            var all3: tool.DecisionHelper.DecisionElement<h2d.col.IPoint> = dh.all[i3];
                            all3.score += Math.random() * 4.0;
                        }
                    }
                    var t: h2d.col.IPoint = dh.getBest();
                    if (t != null) {
                        var flyTo2: tool.CPoint = this.flyTo;
                        flyTo2.cx = t.x;
                        flyTo2.cy = t.y;
                    }
                }
                var flag5: Bool;
                if (super.distToGroundCase() <= 2.0) {
                    var levelMap3: LevelMap = (this._level == null ? null : this._level.map);
                    var cx2: Int = this.cx;
                    var cy2: Int = this.cy;
                    flag5 = !(levelMap3.hasColl(cx2, cy2));
                } else {
                    flag5 = false;
                }
                if (flag5) {
                    this.stopFlight(true);
                }
            } else {
                if (!this.cd._hasSetF(-2038431744, cast(this.flyInfos.props.tick, Float) * this.cd.baseFps, false)) {
                    var tcy: Int = Std.int(this.aTarget.cy - this.diveHei);
                    var levelMap4: LevelMap = (this._level == null ? null : this._level.map);
                    var ceilY: Int = levelMap4.getCeilY(this.aTarget.cx, this.aTarget.cy, null, null);
                    tcy = (ceilY < tcy ? tcy : ceilY);
                    var flyTo3: tool.CPoint = this.flyTo;
                    flyTo3.cx = this.aTarget.cx;
                    flyTo3.cy = tcy;
                    this.cd._setF(-1543503872, (cast(this.flyInfos.props.tick, Float) + 0.2) * this.cd.baseFps, false);
                }
                var flag6: Bool;
                if ((targetIsUndercover || !this.diveSkill.isReady()) && super.distToGroundCase() <= 3.0) {
                    var levelMap5: LevelMap = (this._level == null ? null : this._level.map);
                    var cx3: Int = this.cx;
                    var cy3: Int = this.cy;
                    flag6 = !(levelMap5.hasColl(cx3, cy3));
                } else {
                    flag6 = false;
                }
                var flag7: Bool;
                if (flag6) {
                    var pf: Platform = this.aTarget.get_pf();
                    var levelMap6: LevelMap = (this._level == null ? null : this._level.map);
                    var cx4: Int = this.cx;
                    var levelMap7: LevelMap = (this._level == null ? null : this._level.map);
                    var groundY: Int = levelMap7.getGroundY(this.cx, this.cy);
                    flag7 = pf == levelMap6.platformGrid[cx4 + groundY * levelMap6.wid];
                } else {
                    flag7 = false;
                }
                if (flag7) {
                    this.stopFlight(true);
                }
            }
        } else {
            super.behaviourAi();
            if (this.flySkill.isReady() && !this.cd.fastCheck.exists(-2036334592) && !this.cd.fastCheck.exists(-1541406720)) {
                if (this.affects[15].length <= 0) {
                    var flag8: Bool = this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && ({ var slopeMap: LevelMap = (this._level == null ? null : this._level.map); var slopeX: Int = this.cx; var slopeY: Int = this.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
                    if (!flag8 && super.distToGroundCase() >= 4.0) {
                        this.dy *= 0.7;
                        this.flySkill.prepare(0);
                    }
                    var aTarget6: Entity = this.aTarget;
                    var value5: Float;
                    if (aTarget6 == null) {
                        value5 = 99999.0;
                    } else {
                        var value6: Float;
                        if (aTarget6 == null) {
                            value6 = 99999.0;
                        } else {
                            var rpHalf = 0.020833333333333332;
                            var value7: Float = this.cx + this.xr - (aTarget6.cx + aTarget6.xr);
                            var value8 = this.cy + this.yr - rpHalf * this.hei - (aTarget6.cy + aTarget6.yr - rpHalf * aTarget6.hei);
                            value6 = value7 * value7 + value8 * value8;
                        }
                        value5 = Math.sqrt(value6);
                    }
                    var value4 = cast(this.flyInfos.props.max, Int);
                    if (value4 >= value5 && this.aTarget.canBeDetected()) {
                        var flag9: Bool = this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && ({ var slopeMap: LevelMap = (this._level == null ? null : this._level.map); var slopeX: Int = this.cx; var slopeY: Int = this.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
                        var flag10: Bool;
                        if (flag9 && this.aTarget != null) {
                            var aTarget7: Entity = this.aTarget;
                            var flag11: Bool = aTarget7._level != null && (aTarget7._level == null ? null : aTarget7._level.map) != null && ((aTarget7._level == null ? null : aTarget7._level.map).hasColl(aTarget7.cx, aTarget7.cy + 1) && aTarget7.yr >= (aTarget7._level == null ? null : aTarget7._level.map).getGroundYr(aTarget7.cx, aTarget7.cy, aTarget7.xr, aTarget7.yr) && aTarget7.dy == 0.0 || !aTarget7.ignoreSlopes && Math.abs(aTarget7.dy) < 0.1 && ({ var slopeMap: LevelMap = (aTarget7._level == null ? null : aTarget7._level.map); var slopeX: Int = aTarget7.cx; var slopeY: Int = aTarget7.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
                            if (!flag11) {
                                var aTarget2: Entity = this.aTarget;
                                flag10 = aTarget2.collisionMode == CollisionMode.Ladder || aTarget2.collisionMode == CollisionMode.WallGrab;
                            } else {
                                flag10 = true;
                            }
                        } else {
                            flag10 = false;
                        }
                        if (flag10 && this.aTarget.get_pf() != super.get_pf()) {
                            this.flySkill.prepare(100);
                        }
                        var flag12: Bool;
                        if (!targetIsUndercover && this.aTarget != null) {
                            var aTarget8: Entity = this.aTarget;
                            flag12 = aTarget8.life > 0 && !aTarget8.destroyed;
                        } else {
                            flag12 = false;
                        }
                        if (flag12 && this.diveSkill.isReady()) {
                            if (!super.moveBlocked()) {
                                super.lookAt(this.aTarget);
                            }
                            this.flySkill.prepare(-100);
                        }
                    }
                }
            }
        }
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        if (this.isFlying && (super.isUnconscious() || super.moveBlocked())) {
            this.stopFlight(false);
        }
        if (super.isUnconscious()) {
            this.cd._setS(-1541406720, 0.5, false);
        }
        if (this.cd.fastCheck.exists(-1556086784)) {
            this.dy += cast(super.getOldSkillInfos("skyDive").props.speed, Float) * super.getMoveSpeedMul();
            var e: tool.Team.TeamIterator;
            if (this._team == null) {
                e = null;
            } else {
                var team: tool.Team;
                team = this._team;
                e = team.opponentsIterator.reset(team);
            }
            while (e.hasNext()) {
                var e1: Entity;
                e1 = e.next();
                var flag: Bool;
                if (e1.life > 0 && !e1.destroyed) {
                    var diveSkillArea: tool.Area;
                    diveSkillArea = this.diveSkillArea;
                    if (e1.life > 0 && !e1.destroyed) {
                        if (e1.useRectHitbox) {
                            if (diveSkillArea.isCircle) {
                                var value: Float;
                                if (diveSkillArea.relativeTo == null) {
                                    value = diveSkillArea.x;
                                } else {
                                    var relativeTo3: Entity;
                                    relativeTo3 = diveSkillArea.relativeTo;
                                    var cx2: Int;
                                    cx2 = relativeTo3.cx;
                                    var cx3: Float;
                                    cx3 = relativeTo3.cx;
                                    var xr2: Float;
                                    xr2 = relativeTo3.xr;
                                    var value2: Float;
                                    value2 = (cx3 + relativeTo3.xr) * 24.0;
                                    var relativeTo2: Entity;
                                    relativeTo2 = diveSkillArea.relativeTo;
                                    value = value2 + diveSkillArea.x * diveSkillArea.relativeTo.dir;
                                }
                                var e1Cx: Int;
                                e1Cx = e1.cx;
                                var e1Cx2: Float;
                                e1Cx2 = e1.cx;
                                var e1Xr: Float;
                                e1Xr = e1.xr;
                                var value3: Float;
                                value3 = (e1Cx2 + e1.xr) * 24.0;
                                var e1Radius: Float;
                                e1Radius = e1.radius;
                                var value4: Float;
                                value4 = value3 - e1.radius;
                                var widPx2: Float;
                                widPx2 = diveSkillArea.widPx;
                                var flag2: Bool;
                                if (value >= value4 - diveSkillArea.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                    var value5: Float;
                                    if (diveSkillArea.relativeTo == null) {
                                        value5 = diveSkillArea.x;
                                    } else {
                                        var relativeTo4: Entity;
                                        relativeTo4 = diveSkillArea.relativeTo;
                                        var cx4: Int;
                                        cx4 = relativeTo4.cx;
                                        var cx5: Float;
                                        cx5 = relativeTo4.cx;
                                        var xr3: Float;
                                        xr3 = relativeTo4.xr;
                                        var value6: Float;
                                        value6 = (cx5 + relativeTo4.xr) * 24.0;
                                        var relativeTo5: Entity;
                                        relativeTo5 = diveSkillArea.relativeTo;
                                        value5 = value6 + diveSkillArea.x * diveSkillArea.relativeTo.dir;
                                    }
                                    var e1Cx3: Int;
                                    e1Cx3 = e1.cx;
                                    var e1Cx4: Float;
                                    e1Cx4 = e1.cx;
                                    var e1Xr2: Float;
                                    e1Xr2 = e1.xr;
                                    var value7: Float;
                                    value7 = (e1Cx4 + e1.xr) * 24.0;
                                    var e1Radius2: Float;
                                    e1Radius2 = e1.radius;
                                    var value8: Float;
                                    value8 = value7 + e1.radius;
                                    var widPx3: Float;
                                    widPx3 = diveSkillArea.widPx;
                                    flag2 = value5 < value8 + diveSkillArea.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    flag2 = false;
                                }
                                var flag3: Bool;
                                if (flag2) {
                                    var value9: Float;
                                    if (diveSkillArea.relativeTo == null) {
                                        value9 = diveSkillArea.y;
                                    } else {
                                        var relativeTo6: Entity;
                                        relativeTo6 = diveSkillArea.relativeTo;
                                        if (diveSkillArea.relativeTo.affects[0].length > 0) {
                                            var relativeTo7: Entity;
                                            relativeTo7 = diveSkillArea.relativeTo;
                                            var cy2: Int;
                                            cy2 = relativeTo7.cy;
                                            var cy3: Float;
                                            cy3 = relativeTo7.cy;
                                            var yr2: Float;
                                            yr2 = relativeTo7.yr;
                                            var value10: Float;
                                            value10 = (cy3 + relativeTo7.yr) * 24.0;
                                            var relativeTo8: Entity;
                                            relativeTo8 = diveSkillArea.relativeTo;
                                            value9 = value10 - diveSkillArea.relativeTo.hei * 0.5 + diveSkillArea.y;
                                        } else {
                                            var relativeTo9: Entity;
                                            relativeTo9 = diveSkillArea.relativeTo;
                                            var cy4: Int;
                                            cy4 = relativeTo9.cy;
                                            var cy5: Float;
                                            cy5 = relativeTo9.cy;
                                            var yr3: Float;
                                            yr3 = relativeTo9.yr;
                                            var value11: Float;
                                            value11 = (cy5 + relativeTo9.yr) * 24.0;
                                            var hei2: Float;
                                            hei2 = relativeTo9.hei;
                                            value9 = value11 - relativeTo9.hei * 0.5 + diveSkillArea.y;
                                        }
                                    }
                                    var e1Cy: Int;
                                    e1Cy = e1.cy;
                                    var e1Cy2: Float;
                                    e1Cy2 = e1.cy;
                                    var e1Yr: Float;
                                    e1Yr = e1.yr;
                                    var value12: Float;
                                    value12 = (e1Cy2 + e1.yr) * 24.0;
                                    var e1Hei: Float;
                                    e1Hei = e1.hei;
                                    var value13: Float;
                                    value13 = value12 - e1.hei * 0.5;
                                    var e1Hei2: Float;
                                    e1Hei2 = e1.hei;
                                    var value14: Float;
                                    value14 = value13 - e1.hei * 0.5;
                                    var widPx4: Float;
                                    widPx4 = diveSkillArea.widPx;
                                    flag3 = value9 >= value14 - diveSkillArea.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    flag3 = false;
                                }
                                if (flag3) {
                                    var value15: Float;
                                    if (diveSkillArea.relativeTo == null) {
                                        value15 = diveSkillArea.y;
                                    } else {
                                        var relativeTo10: Entity;
                                        relativeTo10 = diveSkillArea.relativeTo;
                                        if (diveSkillArea.relativeTo.affects[0].length > 0) {
                                            var relativeTo11: Entity;
                                            relativeTo11 = diveSkillArea.relativeTo;
                                            var cy6: Int;
                                            cy6 = relativeTo11.cy;
                                            var cy7: Float;
                                            cy7 = relativeTo11.cy;
                                            var yr4: Float;
                                            yr4 = relativeTo11.yr;
                                            var value16: Float;
                                            value16 = (cy7 + relativeTo11.yr) * 24.0;
                                            var relativeTo12: Entity;
                                            relativeTo12 = diveSkillArea.relativeTo;
                                            value15 = value16 - diveSkillArea.relativeTo.hei * 0.5 + diveSkillArea.y;
                                        } else {
                                            var relativeTo13: Entity;
                                            relativeTo13 = diveSkillArea.relativeTo;
                                            var cy8: Int;
                                            cy8 = relativeTo13.cy;
                                            var cy9: Float;
                                            cy9 = relativeTo13.cy;
                                            var yr5: Float;
                                            yr5 = relativeTo13.yr;
                                            var value17: Float;
                                            value17 = (cy9 + relativeTo13.yr) * 24.0;
                                            var hei3: Float;
                                            hei3 = relativeTo13.hei;
                                            value15 = value17 - relativeTo13.hei * 0.5 + diveSkillArea.y;
                                        }
                                    }
                                    var e1Cy3: Int;
                                    e1Cy3 = e1.cy;
                                    var e1Cy4: Float;
                                    e1Cy4 = e1.cy;
                                    var e1Yr2: Float;
                                    e1Yr2 = e1.yr;
                                    var value18: Float;
                                    value18 = (e1Cy4 + e1.yr) * 24.0;
                                    var e1Hei3: Float;
                                    e1Hei3 = e1.hei;
                                    var value19: Float;
                                    value19 = value18 - e1.hei * 0.5;
                                    var e1Hei4: Float;
                                    e1Hei4 = e1.hei;
                                    var value20: Float;
                                    value20 = value19 + e1.hei * 0.5;
                                    var widPx5: Float;
                                    widPx5 = diveSkillArea.widPx;
                                    flag = value15 < value20 + diveSkillArea.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    flag = false;
                                }
                            } else {
                                var value21: Float;
                                if (diveSkillArea.relativeTo == null) {
                                    value21 = diveSkillArea.x;
                                } else {
                                    var relativeTo14: Entity;
                                    relativeTo14 = diveSkillArea.relativeTo;
                                    var cx6: Int;
                                    cx6 = relativeTo14.cx;
                                    var cx7: Float;
                                    cx7 = relativeTo14.cx;
                                    var xr4: Float;
                                    xr4 = relativeTo14.xr;
                                    var value22: Float;
                                    value22 = (cx7 + relativeTo14.xr) * 24.0;
                                    var relativeTo15: Entity;
                                    relativeTo15 = diveSkillArea.relativeTo;
                                    value21 = value22 + diveSkillArea.x * diveSkillArea.relativeTo.dir;
                                }
                                var e1Cx5: Int;
                                e1Cx5 = e1.cx;
                                var e1Cx6: Float;
                                e1Cx6 = e1.cx;
                                var e1Xr3: Float;
                                e1Xr3 = e1.xr;
                                var value23: Float;
                                value23 = (e1Cx6 + e1.xr) * 24.0;
                                var e1Radius3: Float;
                                e1Radius3 = e1.radius;
                                var value24: Float;
                                value24 = value23 - e1.radius;
                                var widPx6: Float;
                                widPx6 = diveSkillArea.widPx;
                                var flag4: Bool;
                                if (value21 >= value24 - diveSkillArea.widPx * 0.5) {
                                    var value25: Float;
                                    if (diveSkillArea.relativeTo == null) {
                                        value25 = diveSkillArea.x;
                                    } else {
                                        var relativeTo16: Entity;
                                        relativeTo16 = diveSkillArea.relativeTo;
                                        var cx8: Int;
                                        cx8 = relativeTo16.cx;
                                        var cx9: Float;
                                        cx9 = relativeTo16.cx;
                                        var xr5: Float;
                                        xr5 = relativeTo16.xr;
                                        var value26: Float;
                                        value26 = (cx9 + relativeTo16.xr) * 24.0;
                                        var relativeTo17: Entity;
                                        relativeTo17 = diveSkillArea.relativeTo;
                                        value25 = value26 + diveSkillArea.x * diveSkillArea.relativeTo.dir;
                                    }
                                    var e1Cx7: Int;
                                    e1Cx7 = e1.cx;
                                    var e1Cx8: Float;
                                    e1Cx8 = e1.cx;
                                    var e1Xr4: Float;
                                    e1Xr4 = e1.xr;
                                    var value27: Float;
                                    value27 = (e1Cx8 + e1.xr) * 24.0;
                                    var e1Radius4: Float;
                                    e1Radius4 = e1.radius;
                                    var value28: Float;
                                    value28 = value27 + e1.radius;
                                    var widPx7: Float;
                                    widPx7 = diveSkillArea.widPx;
                                    flag4 = value25 < value28 + diveSkillArea.widPx * 0.5;
                                } else {
                                    flag4 = false;
                                }
                                var flag5: Bool;
                                if (flag4) {
                                    var value29: Float;
                                    if (diveSkillArea.relativeTo == null) {
                                        value29 = diveSkillArea.y;
                                    } else {
                                        var relativeTo18: Entity;
                                        relativeTo18 = diveSkillArea.relativeTo;
                                        if (diveSkillArea.relativeTo.affects[0].length > 0) {
                                            var relativeTo19: Entity;
                                            relativeTo19 = diveSkillArea.relativeTo;
                                            var cy10: Int;
                                            cy10 = relativeTo19.cy;
                                            var cy11: Float;
                                            cy11 = relativeTo19.cy;
                                            var yr6: Float;
                                            yr6 = relativeTo19.yr;
                                            var value30: Float;
                                            value30 = (cy11 + relativeTo19.yr) * 24.0;
                                            var relativeTo20: Entity;
                                            relativeTo20 = diveSkillArea.relativeTo;
                                            value29 = value30 - diveSkillArea.relativeTo.hei * 0.5 + diveSkillArea.y;
                                        } else {
                                            var relativeTo21: Entity;
                                            relativeTo21 = diveSkillArea.relativeTo;
                                            var cy12: Int;
                                            cy12 = relativeTo21.cy;
                                            var cy13: Float;
                                            cy13 = relativeTo21.cy;
                                            var yr7: Float;
                                            yr7 = relativeTo21.yr;
                                            var value31: Float;
                                            value31 = (cy13 + relativeTo21.yr) * 24.0;
                                            var hei4: Float;
                                            hei4 = relativeTo21.hei;
                                            value29 = value31 - relativeTo21.hei * 0.5 + diveSkillArea.y;
                                        }
                                    }
                                    var e1Cy5: Int;
                                    e1Cy5 = e1.cy;
                                    var e1Cy6: Float;
                                    e1Cy6 = e1.cy;
                                    var e1Yr3: Float;
                                    e1Yr3 = e1.yr;
                                    var value32: Float;
                                    value32 = (e1Cy6 + e1.yr) * 24.0;
                                    var e1Hei5: Float;
                                    e1Hei5 = e1.hei;
                                    var value33: Float;
                                    value33 = value32 - e1.hei * 0.5;
                                    var e1Hei6: Float;
                                    e1Hei6 = e1.hei;
                                    var value34: Float;
                                    value34 = value33 - e1.hei * 0.5;
                                    var heiPx2: Float;
                                    heiPx2 = diveSkillArea.heiPx;
                                    flag5 = value29 >= value34 - diveSkillArea.heiPx * 0.5;
                                } else {
                                    flag5 = false;
                                }
                                if (flag5) {
                                    var value35: Float;
                                    if (diveSkillArea.relativeTo == null) {
                                        value35 = diveSkillArea.y;
                                    } else {
                                        var relativeTo22: Entity;
                                        relativeTo22 = diveSkillArea.relativeTo;
                                        if (diveSkillArea.relativeTo.affects[0].length > 0) {
                                            var relativeTo23: Entity;
                                            relativeTo23 = diveSkillArea.relativeTo;
                                            var cy14: Int;
                                            cy14 = relativeTo23.cy;
                                            var cy15: Float;
                                            cy15 = relativeTo23.cy;
                                            var yr8: Float;
                                            yr8 = relativeTo23.yr;
                                            var value36: Float;
                                            value36 = (cy15 + relativeTo23.yr) * 24.0;
                                            var relativeTo24: Entity;
                                            relativeTo24 = diveSkillArea.relativeTo;
                                            value35 = value36 - diveSkillArea.relativeTo.hei * 0.5 + diveSkillArea.y;
                                        } else {
                                            var relativeTo25: Entity;
                                            relativeTo25 = diveSkillArea.relativeTo;
                                            var cy16: Int;
                                            cy16 = relativeTo25.cy;
                                            var cy17: Float;
                                            cy17 = relativeTo25.cy;
                                            var yr9: Float;
                                            yr9 = relativeTo25.yr;
                                            var value37: Float;
                                            value37 = (cy17 + relativeTo25.yr) * 24.0;
                                            var hei5: Float;
                                            hei5 = relativeTo25.hei;
                                            value35 = value37 - relativeTo25.hei * 0.5 + diveSkillArea.y;
                                        }
                                    }
                                    var e1Cy7: Int;
                                    e1Cy7 = e1.cy;
                                    var e1Cy8: Float;
                                    e1Cy8 = e1.cy;
                                    var e1Yr4: Float;
                                    e1Yr4 = e1.yr;
                                    var value38: Float;
                                    value38 = (e1Cy8 + e1.yr) * 24.0;
                                    var e1Hei7: Float;
                                    e1Hei7 = e1.hei;
                                    var value39: Float;
                                    value39 = value38 - e1.hei * 0.5;
                                    var e1Hei8: Float;
                                    e1Hei8 = e1.hei;
                                    var value40: Float;
                                    value40 = value39 + e1.hei * 0.5;
                                    var heiPx3: Float;
                                    heiPx3 = diveSkillArea.heiPx;
                                    flag = value35 < value40 + diveSkillArea.heiPx * 0.5;
                                } else {
                                    flag = false;
                                }
                            }
                        } else {
                            if (diveSkillArea.isCircle) {
                                var value41: Float;
                                if (diveSkillArea.relativeTo == null) {
                                    value41 = diveSkillArea.x;
                                } else {
                                    var relativeTo26: Entity;
                                    relativeTo26 = diveSkillArea.relativeTo;
                                    var cx10: Int;
                                    cx10 = relativeTo26.cx;
                                    var cx11: Float;
                                    cx11 = relativeTo26.cx;
                                    var xr6: Float;
                                    xr6 = relativeTo26.xr;
                                    var value42: Float;
                                    value42 = cx11 + relativeTo26.xr;
                                    var relativeTo27: Entity;
                                    relativeTo27 = diveSkillArea.relativeTo;
                                    value41 = value42 * 24.0 + diveSkillArea.x * diveSkillArea.relativeTo.dir;
                                }
                                var value43: Float;
                                if (diveSkillArea.relativeTo == null) {
                                    value43 = diveSkillArea.y;
                                } else {
                                    var relativeTo28: Entity;
                                    relativeTo28 = diveSkillArea.relativeTo;
                                    if (diveSkillArea.relativeTo.affects[0].length > 0) {
                                        var relativeTo29: Entity;
                                        relativeTo29 = diveSkillArea.relativeTo;
                                        var cy18: Int;
                                        cy18 = relativeTo29.cy;
                                        var cy19: Float;
                                        cy19 = relativeTo29.cy;
                                        var yr10: Float;
                                        yr10 = relativeTo29.yr;
                                        var value44: Float;
                                        value44 = cy19 + relativeTo29.yr;
                                        var relativeTo30: Entity;
                                        relativeTo30 = diveSkillArea.relativeTo;
                                        value43 = value44 * 24.0 - diveSkillArea.relativeTo.hei * 0.5 + diveSkillArea.y;
                                    } else {
                                        var relativeTo31: Entity;
                                        relativeTo31 = diveSkillArea.relativeTo;
                                        var cy20: Int;
                                        cy20 = relativeTo31.cy;
                                        var cy21: Float;
                                        cy21 = relativeTo31.cy;
                                        var yr11: Float;
                                        yr11 = relativeTo31.yr;
                                        var value45: Float;
                                        value45 = cy21 + relativeTo31.yr;
                                        var hei6: Float;
                                        hei6 = relativeTo31.hei;
                                        value43 = value45 * 24.0 - relativeTo31.hei * 0.5 + diveSkillArea.y;
                                    }
                                }
                                var e1Cx9: Int;
                                e1Cx9 = e1.cx;
                                var e1Cx10: Float;
                                e1Cx10 = e1.cx;
                                var e1Xr5: Float;
                                e1Xr5 = e1.xr;
                                var value46: Float;
                                value46 = (e1Cx10 + e1.xr) * 24.0;
                                var e1Cy9: Int;
                                e1Cy9 = e1.cy;
                                var e1Cy10: Float;
                                e1Cy10 = e1.cy;
                                var e1Yr5: Float;
                                e1Yr5 = e1.yr;
                                var value47: Float;
                                value47 = (e1Cy10 + e1.yr) * 24.0;
                                var e1Hei9: Float;
                                e1Hei9 = e1.hei;
                                var value48: Float;
                                value48 = value47 - e1.hei * 0.5;
                                var widPx8: Float;
                                widPx8 = diveSkillArea.widPx;
                                var value49: Float;
                                value49 = diveSkillArea.widPx / 24.0 * 24.0 * 0.5;
                                var e1Radius5: Float;
                                e1Radius5 = e1.radius;
                                var value50: Float;
                                value50 = value49 + e1.radius;
                                var widPx9: Float;
                                widPx9 = diveSkillArea.widPx;
                                var value51: Float;
                                value51 = diveSkillArea.widPx / 24.0;
                                var e1Radius6: Float;
                                e1Radius6 = e1.radius;
                                flag = (value41 - value46) * (value41 - value46) + (value43 - value48) * (value43 - value48) <= value50 * (value51 * 24.0 * 0.5 + e1.radius);
                            } else {
                                var value52: Float;
                                if (diveSkillArea.relativeTo == null) {
                                    value52 = diveSkillArea.x;
                                } else {
                                    var relativeTo32: Entity;
                                    relativeTo32 = diveSkillArea.relativeTo;
                                    var cx12: Int;
                                    cx12 = relativeTo32.cx;
                                    var cx13: Float;
                                    cx13 = relativeTo32.cx;
                                    var xr7: Float;
                                    xr7 = relativeTo32.xr;
                                    var value53: Float;
                                    value53 = cx13 + relativeTo32.xr;
                                    var relativeTo33: Entity;
                                    relativeTo33 = diveSkillArea.relativeTo;
                                    value52 = value53 * 24.0 + diveSkillArea.x * diveSkillArea.relativeTo.dir;
                                }
                                var e1Cx11: Int;
                                e1Cx11 = e1.cx;
                                var e1Cx12: Float;
                                e1Cx12 = e1.cx;
                                var e1Xr6: Float;
                                e1Xr6 = e1.xr;
                                var value54: Float;
                                value54 = (e1Cx12 + e1.xr) * 24.0;
                                var widPx10: Float;
                                widPx10 = diveSkillArea.widPx;
                                var value55: Float;
                                value55 = value52 - diveSkillArea.widPx * 0.5;
                                var e1Radius7: Float;
                                e1Radius7 = e1.radius;
                                var flag6: Bool;
                                if (value54 >= value55 - e1.radius * 0.75) {
                                    var value56: Float;
                                    if (diveSkillArea.relativeTo == null) {
                                        value56 = diveSkillArea.x;
                                    } else {
                                        var relativeTo34: Entity;
                                        relativeTo34 = diveSkillArea.relativeTo;
                                        var cx14: Int;
                                        cx14 = relativeTo34.cx;
                                        var cx15: Float;
                                        cx15 = relativeTo34.cx;
                                        var xr8: Float;
                                        xr8 = relativeTo34.xr;
                                        var value57: Float;
                                        value57 = cx15 + relativeTo34.xr;
                                        var relativeTo35: Entity;
                                        relativeTo35 = diveSkillArea.relativeTo;
                                        value56 = value57 * 24.0 + diveSkillArea.x * diveSkillArea.relativeTo.dir;
                                    }
                                    var e1Cx13: Int;
                                    e1Cx13 = e1.cx;
                                    var e1Cx14: Float;
                                    e1Cx14 = e1.cx;
                                    var e1Xr7: Float;
                                    e1Xr7 = e1.xr;
                                    var value58: Float;
                                    value58 = e1Cx14 + e1.xr;
                                    var widPx11: Float;
                                    widPx11 = diveSkillArea.widPx;
                                    var value59: Float;
                                    value59 = value56 + diveSkillArea.widPx * 0.5;
                                    var e1Radius8: Float;
                                    e1Radius8 = e1.radius;
                                    flag6 = value58 * 24.0 < value59 + e1.radius * 0.75;
                                } else {
                                    flag6 = false;
                                }
                                var flag7: Bool;
                                if (flag6) {
                                    var value60: Float;
                                    if (diveSkillArea.relativeTo == null) {
                                        value60 = diveSkillArea.y;
                                    } else {
                                        var relativeTo36: Entity;
                                        relativeTo36 = diveSkillArea.relativeTo;
                                        if (diveSkillArea.relativeTo.affects[0].length > 0) {
                                            var relativeTo37: Entity;
                                            relativeTo37 = diveSkillArea.relativeTo;
                                            var cy22: Int;
                                            cy22 = relativeTo37.cy;
                                            var cy23: Float;
                                            cy23 = relativeTo37.cy;
                                            var yr12: Float;
                                            yr12 = relativeTo37.yr;
                                            var value61: Float;
                                            value61 = cy23 + relativeTo37.yr;
                                            var relativeTo38: Entity;
                                            relativeTo38 = diveSkillArea.relativeTo;
                                            value60 = value61 * 24.0 - diveSkillArea.relativeTo.hei * 0.5 + diveSkillArea.y;
                                        } else {
                                            var relativeTo39: Entity;
                                            relativeTo39 = diveSkillArea.relativeTo;
                                            var cy24: Int;
                                            cy24 = relativeTo39.cy;
                                            var cy25: Float;
                                            cy25 = relativeTo39.cy;
                                            var yr13: Float;
                                            yr13 = relativeTo39.yr;
                                            var value62: Float;
                                            value62 = cy25 + relativeTo39.yr;
                                            var hei7: Float;
                                            hei7 = relativeTo39.hei;
                                            value60 = value62 * 24.0 - relativeTo39.hei * 0.5 + diveSkillArea.y;
                                        }
                                    }
                                    var e1Cy11: Int;
                                    e1Cy11 = e1.cy;
                                    var e1Cy12: Float;
                                    e1Cy12 = e1.cy;
                                    var e1Yr6: Float;
                                    e1Yr6 = e1.yr;
                                    var value63: Float;
                                    value63 = (e1Cy12 + e1.yr) * 24.0;
                                    var e1Hei10: Float;
                                    e1Hei10 = e1.hei;
                                    var value64: Float;
                                    value64 = value63 - e1.hei * 0.5;
                                    var heiPx4: Float;
                                    heiPx4 = diveSkillArea.heiPx;
                                    var value65: Float;
                                    value65 = value60 - diveSkillArea.heiPx * 0.5;
                                    var e1Radius9: Float;
                                    e1Radius9 = e1.radius;
                                    flag7 = value64 >= value65 - e1.radius * 0.75;
                                } else {
                                    flag7 = false;
                                }
                                if (flag7) {
                                    var value66: Float;
                                    if (diveSkillArea.relativeTo == null) {
                                        value66 = diveSkillArea.y;
                                    } else {
                                        var relativeTo40: Entity;
                                        relativeTo40 = diveSkillArea.relativeTo;
                                        if (diveSkillArea.relativeTo.affects[0].length > 0) {
                                            var relativeTo41: Entity;
                                            relativeTo41 = diveSkillArea.relativeTo;
                                            var cy26: Int;
                                            cy26 = relativeTo41.cy;
                                            var cy27: Float;
                                            cy27 = relativeTo41.cy;
                                            var yr14: Float;
                                            yr14 = relativeTo41.yr;
                                            var value67: Float;
                                            value67 = cy27 + relativeTo41.yr;
                                            var relativeTo42: Entity;
                                            relativeTo42 = diveSkillArea.relativeTo;
                                            value66 = value67 * 24.0 - diveSkillArea.relativeTo.hei * 0.5 + diveSkillArea.y;
                                        } else {
                                            var relativeTo43: Entity;
                                            relativeTo43 = diveSkillArea.relativeTo;
                                            var cy28: Int;
                                            cy28 = relativeTo43.cy;
                                            var cy29: Float;
                                            cy29 = relativeTo43.cy;
                                            var yr15: Float;
                                            yr15 = relativeTo43.yr;
                                            var value68: Float;
                                            value68 = cy29 + relativeTo43.yr;
                                            var hei8: Float;
                                            hei8 = relativeTo43.hei;
                                            value66 = value68 * 24.0 - relativeTo43.hei * 0.5 + diveSkillArea.y;
                                        }
                                    }
                                    var e1Cy13: Int;
                                    e1Cy13 = e1.cy;
                                    var e1Cy14: Float;
                                    e1Cy14 = e1.cy;
                                    var e1Yr7: Float;
                                    e1Yr7 = e1.yr;
                                    var value69: Float;
                                    value69 = (e1Cy14 + e1.yr) * 24.0;
                                    var e1Hei11: Float;
                                    e1Hei11 = e1.hei;
                                    var value70: Float;
                                    value70 = value69 - e1.hei * 0.5;
                                    var heiPx5: Float;
                                    heiPx5 = diveSkillArea.heiPx;
                                    var value71: Float;
                                    value71 = value66 + diveSkillArea.heiPx * 0.5;
                                    var e1Radius10: Float;
                                    e1Radius10 = e1.radius;
                                    flag = value70 < value71 + e1.radius * 0.75;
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
                if (flag && !e1.cd.fastCheck.exists(-1539309568 | (this.__uid & 2097151))) {
                    var diveSkillInfos: Rows.MobSkillRow;
                    diveSkillInfos = this.diveSkillInfos;
                    var a: tool.atk.AttackData;
                    a = tool.atk.AttackUtils.createFromMob(this, this.diveSkillInfos.power, null);
                    a.addTag(7);
                    tool.atk.AttackUtils.hit(a, e1);
                    if (a.isSuccess()) {
                        var e1Cd: tool.Cooldown;
                        e1Cd = e1.cd;
                        var uid: Int;
                        uid = this.__uid;
                        var n: Int;
                        n = -1539309568 | (this.__uid & 2097151);
                        var e1Cd2: tool.Cooldown;
                        e1Cd2 = e1.cd;
                        var frames: Float;
                        frames = Math.ffloor(e1.cd.baseFps * 1000.0) / 1000.0;
                        var fastCheck2: haxe.ds.IntMap<tool.Cooldown.ToolCdInst>;
                        fastCheck2 = e1Cd.fastCheck;
                        var get3: tool.Cooldown.ToolCdInst;
                        get3 = e1Cd.fastCheck.get(n);
                        if (get3 != null && frames < get3.frames && false) {
                            continue;
                        }
                        if (frames <= 0.0 && get3 != null) {
                            if (get3 != null) {
                                var cdList: Array<tool.Cooldown.ToolCdInst>;
                                cdList = cast e1Cd.cdList;
                                e1Cd.cdList.remove(get3);
                                get3.frames = 0.0;
                                e1Cd.fastCheck.remove(get3.k);
                            }
                        } else {
                            if (get3 != null) {
                                get3.frames = frames;
                            } else {
                                var cdInst: tool.Cooldown.ToolCdInst;
                                cdInst = new tool.Cooldown.ToolCdInst(n, frames);
                                var fastCheck3: haxe.ds.IntMap<tool.Cooldown.ToolCdInst>;
                                fastCheck3 = e1Cd.fastCheck;
                                e1Cd.fastCheck.set(n, cdInst);
                                e1Cd.cdList.push(cdInst);
                            }
                        }
                    }
                }
            }
        }
        if (this.isFlying) {
            if (!super.aiLocked() && !super.moveBlocked() && !super.hasSkillCharging()) {
                super.disableRepellingForS(0.3, true);
                var value72: Float;
                value72 = this.cx + this.xr;
                var value73: Float;
                value73 = this.cy + this.yr - 0.020833333333333332 * this.hei;
                var value74: Float;
                value74 = this.flyTo.cx + 0.5;
                var value75: Float;
                value75 = this.flyTo.cy + 0.5;
                if (Math.sqrt((value72 - value74) * (value72 - value74) + (value73 - value75) * (value73 - value75)) > 0.3) {
                    var a1: Float;
                    a1 = Math.atan2((this.flyTo.cy + 0.5) * 24.0 - ((this.cy + this.yr) * 24.0 - this.hei * 0.5), (this.flyTo.cx + 0.5) * 24.0 - (this.cx + this.xr) * 24.0);
                    this.dx += Math.cos(a1) * cast(this.flyInfos.props.speed, Float) * super.getMoveSpeedMul();
                    this.dy += Math.sin(a1) * cast(this.flyInfos.props.speed, Float) * super.getMoveSpeedMul();
                    var value76: Float;
                    value76 = this.cx + this.xr;
                    var value77: Float;
                    value77 = this.cy + this.yr - 0.020833333333333332 * this.hei;
                    var value78: Float;
                    value78 = this.flyTo.cx + 0.5;
                    var value79: Float;
                    value79 = this.flyTo.cy + 0.5;
                    if (Math.sqrt((value76 - value78) * (value76 - value78) + (value77 - value79) * (value77 - value79)) < 0.7) {
                        this.dx *= 0.7;
                        this.dy *= 0.7;
                    }
                }
                if (!this.cd._hasSetS(-2023751680, 0.2, false)) {
                    var dir: Int;
                    if (this.aTarget == null) {
                        dir = ((this.cx + this.xr) * 24.0 < (this.flyTo.cx + 0.5) * 24.0 ? 1 : -1);
                    } else {
                        var aTarget2: Entity;
                        aTarget2 = this.aTarget;
                        if (aTarget2 == null) {
                            dir = this.dir;
                        } else {
                            dir = ((aTarget2.cx + aTarget2.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
                        }
                    }
                    super.setDirDelayed(dir);
                }
            }
            var flag8: Bool;
            if (this.aTarget != null) {
                var aTarget3: Entity;
                aTarget3 = this.aTarget;
                var value80: Float;
                if (aTarget3 == null) {
                    value80 = 99999.0;
                } else {
                    var value81: Float;
                    if (aTarget3 == null) {
                        value81 = 99999.0;
                    } else {
                        var value82: Float;
                        value82 = this.cx + this.xr - (aTarget3.cx + aTarget3.xr);
                        var value83: Float;
                        value83 = this.cy + this.yr - 0.020833333333333332 * this.hei - (aTarget3.cy + aTarget3.yr - 0.020833333333333332 * aTarget3.hei);
                        value81 = value82 * value82 + value83 * value83;
                    }
                    value80 = Math.sqrt(value81);
                }
                flag8 = value80 <= 22.0;
            } else {
                flag8 = false;
            }
            if (flag8) {
                super.addThreat(this.aTarget, 5.0);
            }
            if (this.affects[15].length > 0) {
                this.stopFlight(false);
            }
        }
        this.cd._setS(316669952, 10.0, false);
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.Bomber.__eclids;
    }
}
