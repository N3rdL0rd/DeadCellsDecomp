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
import libs.heaps.slib.SpriteLib;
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
        var lib: SpriteLib = Assets.lib.get("atlas/Bomber.atlas");
        super.initSprite(lib, null, 0.5, 0.5, null, true, null, ImageExtender.toNormalMap(hxd.Res.atlas.Bomber0_n));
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
            return this.cd.has("land");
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
                var levelMap: level.LevelMap;
                var levelMap2: level.LevelMap;
                var levelMap3: level.LevelMap;
                var levelMap4: level.LevelMap;
                var fastSpot: level.LevelTypes.SpotFlags;
                var levelMap5: level.LevelMap;
                var levelMap6: level.LevelMap;
                var levelMap7: level.LevelMap;
                var fastSpot2: level.LevelTypes.SpotFlags;
                var tr0_var354: Int;
                var levelMap8: level.LevelMap;
                var levelMap9: level.LevelMap;
                var levelMap10: level.LevelMap;
                var fastSpot3: level.LevelTypes.SpotFlags;
                var levelMap11: level.LevelMap;
                var levelMap12: level.LevelMap;
                var levelMap13: level.LevelMap;
                var fastSpot4: level.LevelTypes.SpotFlags;
                var tr0_var615: Int;
                var tr0_rtFlag0:Bool = false;
                var tr0_rtLimit0:Null<Int> = null;
                var tr0_rtOwner0:Entity = this;
                var hasColl: Bool;
                if (Std.is(arg0ATarget, en.inter.Door) || Std.is(arg0ATarget, en.active.EtheralDoorSocle)) {
                    if (this._level == null) {
                        levelMap = null;
                    } else {
                        levelMap = this._level.map;
                    }
                    var tr0_eCx: Int = arg0ATarget.cx;
                    var tr0_eCy: Int = arg0ATarget.cy;
                    hasColl = levelMap.hasColl(tr0_eCx, tr0_eCy);
                } else {
                    hasColl = false;
                }
                if (hasColl) {
                    tr0_var361_2 = this.sightCheckCase(arg0ATarget.cx - 1, arg0ATarget.cy, (null : Null<Int>)) || this.sightCheckCase(arg0ATarget.cx + 1, arg0ATarget.cy, (null : Null<Int>));
                } else {
                    var cx: Int = Std.int((this.cx + this.xr) * 24.0 / 24.0);
                    var centerCy: Int = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
                    var arg0ATargetCx: Int = Std.int((arg0ATarget.cx + arg0ATarget.xr) * 24.0 / 24.0);
                    var arg0ATargetCenterCy: Int = Std.int(((arg0ATarget.cy + arg0ATarget.yr) * 24.0 - arg0ATarget.hei * 0.5) / 24.0);
                    if (tr0_rtLimit0 != null) {
                        var tr0_var127: Int = cx;
                        var tr0_var29: Int = centerCy;
                        var tr0_var30: Int = arg0ATargetCx;
                        var tr0_var31: Int = arg0ATargetCenterCy;
                        if (tr0_rtOwner0._level == null) {
                            levelMap2 = null;
                        } else {
                            levelMap2 = tr0_rtOwner0._level.map;
                        }
                        var tr0_var37: Bool;
                        if (!(cx >= 0 && cx < levelMap2.wid && centerCy >= 0 && centerCy < levelMap2.hei) || levelMap2.hasColl(cx, centerCy) && levelMap2.collisions[cx + centerCy * levelMap2.wid] & 4 == 0) {
                            if (tr0_rtFlag0) {
                                if (tr0_rtOwner0._level == null) {
                                    levelMap3 = null;
                                } else {
                                    levelMap3 = tr0_rtOwner0._level.map;
                                }
                                if (cx >= 0 && cx < levelMap3.wid && centerCy >= 0 && centerCy < levelMap3.hei) {
                                    if (levelMap3.collisions[cx + centerCy * levelMap3.wid] & 8 != 0) {
                                        if (levelMap3.hasColl(cx, centerCy + 1)) {
                                            var tr0_rtIndex = centerCy - 1;
                                            tr0_var37 = cx >= 0 && cx < levelMap3.wid && tr0_rtIndex >= 0 && tr0_rtIndex < levelMap3.hei && levelMap3.collisions[cx + (tr0_rtIndex) * levelMap3.wid] & 512 != 0;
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
                                levelMap4 = null;
                            } else {
                                levelMap4 = tr0_rtOwner0._level.map;
                            }
                            var tr0_var217: Int = cast(tr0_rtLimit0, Int);
                            var cellIdx: Int = cx + centerCy * levelMap4.wid;
                            if (cellIdx >= levelMap4.fastSpots.length) {
                                tr0_var40 = false;
                            } else {
                                fastSpot = levelMap4.fastSpots[cellIdx];
                                if (fastSpot != null && (tr0_var217 > 31 ? fastSpot.high : fastSpot.low) & 1 << tr0_var217 != 0) { tr0_var40 = true; } else { tr0_var40 = false; }
                            }
                        } else {
                            tr0_var40 = true;
                        }
                        var tr0_var341: Bool;
                        if (tr0_var40) {
                            if (tr0_rtOwner0._level == null) {
                                levelMap5 = null;
                            } else {
                                levelMap5 = tr0_rtOwner0._level.map;
                            }
                            var tr0_var44: Bool;
                            if (!(arg0ATargetCx >= 0 && arg0ATargetCx < levelMap5.wid && arg0ATargetCenterCy >= 0 && arg0ATargetCenterCy < levelMap5.hei) || levelMap5.hasColl(arg0ATargetCx, arg0ATargetCenterCy) && levelMap5.collisions[arg0ATargetCx + arg0ATargetCenterCy * levelMap5.wid] & 4 == 0) {
                                if (tr0_rtFlag0) {
                                    if (tr0_rtOwner0._level == null) {
                                        levelMap6 = null;
                                    } else {
                                        levelMap6 = tr0_rtOwner0._level.map;
                                    }
                                    if (arg0ATargetCx >= 0 && arg0ATargetCx < levelMap6.wid && arg0ATargetCenterCy >= 0 && arg0ATargetCenterCy < levelMap6.hei) {
                                        if (levelMap6.collisions[arg0ATargetCx + arg0ATargetCenterCy * levelMap6.wid] & 8 != 0) {
                                            if (levelMap6.hasColl(arg0ATargetCx, arg0ATargetCenterCy + 1)) {
                                                var tr0_rtIndex = arg0ATargetCenterCy - 1;
                                                tr0_var44 = arg0ATargetCx >= 0 && arg0ATargetCx < levelMap6.wid && tr0_rtIndex >= 0 && tr0_rtIndex < levelMap6.hei && levelMap6.collisions[arg0ATargetCx + (tr0_rtIndex) * levelMap6.wid] & 512 != 0;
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
                                    levelMap7 = null;
                                } else {
                                    levelMap7 = tr0_rtOwner0._level.map;
                                }
                                var tr0_var324: Int = cast(tr0_rtLimit0, Int);
                                var cellIdx: Int = arg0ATargetCx + arg0ATargetCenterCy * levelMap7.wid;
                                if (cellIdx >= levelMap7.fastSpots.length) {
                                    tr0_var45 = false;
                                } else {
                                    fastSpot2 = levelMap7.fastSpots[cellIdx];
                                    if (fastSpot2 != null && (tr0_var324 > 31 ? fastSpot2.high : fastSpot2.low) & 1 << tr0_var324 != 0) { tr0_var45 = true; } else { tr0_var45 = false; }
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
                            var diff: Int = arg0ATargetCenterCy - centerCy;
                            var diff2: Int = arg0ATargetCx - cx;
                            var absDiff: Int = (diff < 0 ? -diff : diff);
                            var absDiff2: Int = (diff2 < 0 ? -diff2 : diff2);
                            var tr0_var350: Bool = absDiff > absDiff2;
                            if (tr0_var350) {
                                tr0_var127 = centerCy;
                                tr0_var29 = cx;
                                tr0_var30 = arg0ATargetCenterCy;
                                tr0_var31 = arg0ATargetCx;
                            }
                            if (tr0_var30 < tr0_var127) {
                                var tr0_var351: Int = tr0_var127;
                                tr0_var127 = tr0_var30;
                                tr0_var30 = tr0_var351;
                                var tr0_var352: Int = tr0_var29;
                                tr0_var29 = tr0_var31;
                                tr0_var31 = tr0_var352;
                            }
                            var diff3: Int = tr0_var30 - tr0_var127;
                            var diff4: Int = tr0_var31 - tr0_var29;
                            var absDiff3: Int = (diff4 < 0 ? -diff4 : diff4);
                            var absDiff4: Int = Math.floor(absDiff3);
                            var tr0_var360: Int = Math.floor(diff3 / 2.0);
                            var tr0_var49: Int = tr0_var29;
                            var tr0_var50: Int = (tr0_var29 < tr0_var31 ? 1 : -1);
                            var tr0_var361: Bool = true;
                            if (tr0_var350) {
                                for (i in tr0_var127...(tr0_var30 + 1)) {
                                    if (tr0_rtOwner0._level == null) {
                                        levelMap8 = null;
                                    } else {
                                        levelMap8 = tr0_rtOwner0._level.map;
                                    }
                                    var tr0_var58: Bool;
                                    if (!(tr0_var49 >= 0 && tr0_var49 < levelMap8.wid && i >= 0 && i < levelMap8.hei) || (tr0_var49 >= 0 && tr0_var49 < levelMap8.wid && i >= 0 && i < levelMap8.hei ? levelMap8.collisions[tr0_var49 + i * levelMap8.wid] & 1 != 0 : true) && levelMap8.collisions[tr0_var49 + i * levelMap8.wid] & 4 == 0) {
                                        if (tr0_rtFlag0) {
                                            if (tr0_rtOwner0._level == null) {
                                                levelMap9 = null;
                                            } else {
                                                levelMap9 = tr0_rtOwner0._level.map;
                                            }
                                            if (tr0_var49 >= 0 && tr0_var49 < levelMap9.wid && i >= 0 && i < levelMap9.hei) {
                                                if (levelMap9.collisions[tr0_var49 + i * levelMap9.wid] & 8 != 0) {
                                                    if (levelMap9.hasColl(tr0_var49, i + 1)) {
                                                        var tr0_rtIndex = i - 1;
                                                        tr0_var58 = tr0_var49 >= 0 && tr0_var49 < levelMap9.wid && tr0_rtIndex >= 0 && tr0_rtIndex < levelMap9.hei && levelMap9.collisions[tr0_var49 + (tr0_rtIndex) * levelMap9.wid] & 512 != 0;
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
                                            levelMap10 = null;
                                        } else {
                                            levelMap10 = tr0_rtOwner0._level.map;
                                        }
                                        var tr0_var453: Int = cast(tr0_rtLimit0, Int);
                                        var cellIdx: Int = tr0_var49 + i * levelMap10.wid;
                                        if (cellIdx >= levelMap10.fastSpots.length) {
                                            tr0_var60 = false;
                                        } else {
                                            fastSpot3 = levelMap10.fastSpots[cellIdx];
                                            if (fastSpot3 != null && (tr0_var453 > 31 ? fastSpot3.high : fastSpot3.low) & 1 << tr0_var453 != 0) { tr0_var60 = true; } else { tr0_var60 = false; }
                                        }
                                    } else {
                                        tr0_var60 = true;
                                    }
                                    if (!tr0_var60) {
                                        tr0_var361 = false;
                                        break;
                                    }
                                    var diff: Int = tr0_var360 - absDiff4;
                                    tr0_var360 = diff;
                                    if (diff < 0) {
                                        tr0_var49 += tr0_var50;
                                        tr0_var360 += diff3;
                                    }
                                }
                            } else {
                                for (i in tr0_var127...(tr0_var30 + 1)) {
                                    if (tr0_rtOwner0._level == null) {
                                        levelMap11 = null;
                                    } else {
                                        levelMap11 = tr0_rtOwner0._level.map;
                                    }
                                    var tr0_var571: Bool;
                                    if (!(i >= 0 && i < levelMap11.wid && tr0_var49 >= 0 && tr0_var49 < levelMap11.hei) || (i >= 0 && i < levelMap11.wid && tr0_var49 >= 0 && tr0_var49 < levelMap11.hei ? levelMap11.collisions[i + tr0_var49 * levelMap11.wid] & 1 != 0 : true) && levelMap11.collisions[i + tr0_var49 * levelMap11.wid] & 4 == 0) {
                                        if (tr0_rtFlag0) {
                                            if (tr0_rtOwner0._level == null) {
                                                levelMap12 = null;
                                            } else {
                                                levelMap12 = tr0_rtOwner0._level.map;
                                            }
                                            if (i >= 0 && i < levelMap12.wid && tr0_var49 >= 0 && tr0_var49 < levelMap12.hei) {
                                                if (levelMap12.collisions[i + tr0_var49 * levelMap12.wid] & 8 != 0) {
                                                    if (levelMap12.hasColl(i, tr0_var49 + 1)) {
                                                        var tr0_rtIndex = tr0_var49 - 1;
                                                        tr0_var571 = i >= 0 && i < levelMap12.wid && tr0_rtIndex >= 0 && tr0_rtIndex < levelMap12.hei && levelMap12.collisions[i + (tr0_rtIndex) * levelMap12.wid] & 512 != 0;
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
                                            levelMap13 = null;
                                        } else {
                                            levelMap13 = tr0_rtOwner0._level.map;
                                        }
                                        var tr0_var575: Int = cast(tr0_rtLimit0, Int);
                                        var cellIdx: Int = i + tr0_var49 * levelMap13.wid;
                                        if (cellIdx >= levelMap13.fastSpots.length) {
                                            tr0_var581 = false;
                                        } else {
                                            fastSpot4 = levelMap13.fastSpots[cellIdx];
                                            if (fastSpot4 != null && (tr0_var575 > 31 ? fastSpot4.high : fastSpot4.low) & 1 << tr0_var575 != 0) { tr0_var581 = true; } else { tr0_var581 = false; }
                                        }
                                    } else {
                                        tr0_var581 = true;
                                    }
                                    if (!tr0_var581) {
                                        tr0_var361 = false;
                                        break;
                                    }
                                    var diff: Int = tr0_var360 - absDiff4;
                                    tr0_var360 = diff;
                                    if (diff < 0) {
                                        tr0_var49 += tr0_var50;
                                        tr0_var360 += diff3;
                                    }
                                }
                            }
                            tr0_var361_2 = tr0_var361;
                        }
                    } else {
                        var tr0_var598: Int = cx;
                        var tr0_var599: Int = centerCy;
                        var tr0_var600: Int = arg0ATargetCx;
                        var tr0_var601: Int = arg0ATargetCenterCy;
                        var tr0_var61: ((Int, Int) -> Bool) = (tr0_rtFlag0 ? this.isPositionEmptyWithoutOneWay : this.isPositionEmpty);
                        if (!(tr0_var61(cx, centerCy) && tr0_var61(arg0ATargetCx, arg0ATargetCenterCy))) {
                            tr0_var361_2 = false;
                        } else {
                            var diff: Int = arg0ATargetCenterCy - centerCy;
                            var diff2: Int = arg0ATargetCx - cx;
                            var absDiff: Int = (diff < 0 ? -diff : diff);
                            var absDiff2: Int = (diff2 < 0 ? -diff2 : diff2);
                            var tr0_var611: Bool = absDiff > absDiff2;
                            if (tr0_var611) {
                                tr0_var598 = centerCy;
                                tr0_var599 = cx;
                                tr0_var600 = arg0ATargetCenterCy;
                                tr0_var601 = arg0ATargetCx;
                            }
                            if (tr0_var600 < tr0_var598) {
                                var tr0_var612: Int = tr0_var598;
                                tr0_var598 = tr0_var600;
                                tr0_var600 = tr0_var612;
                                var tr0_var613: Int = tr0_var599;
                                tr0_var599 = tr0_var601;
                                tr0_var601 = tr0_var613;
                            }
                            var diff3: Int = tr0_var600 - tr0_var598;
                            var diff4: Int = tr0_var601 - tr0_var599;
                            var absDiff3: Int = (diff4 < 0 ? -diff4 : diff4);
                            var absDiff4: Int = Math.floor(absDiff3);
                            var tr0_var623: Int = Math.floor(diff3 / 2.0);
                            var tr0_var624: Int = tr0_var599;
                            var tr0_var625: Int = (tr0_var599 < tr0_var601 ? 1 : -1);
                            var tr0_var626: Bool = true;
                            if (tr0_var611) {
                                for (i in tr0_var598...(tr0_var600 + 1)) {
                                    if (!tr0_var61(tr0_var624, i)) {
                                        tr0_var626 = false;
                                        break;
                                    }
                                    var diff: Int = tr0_var623 - absDiff4;
                                    tr0_var623 = diff;
                                    if (diff < 0) {
                                        tr0_var624 += tr0_var625;
                                        tr0_var623 += diff3;
                                    }
                                }
                            } else {
                                for (i in tr0_var598...(tr0_var600 + 1)) {
                                    if (!tr0_var61(i, tr0_var624)) {
                                        tr0_var626 = false;
                                        break;
                                    }
                                    var diff: Int = tr0_var623 - absDiff4;
                                    tr0_var623 = diff;
                                    if (diff < 0) {
                                        tr0_var624 += tr0_var625;
                                        tr0_var623 += diff3;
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
        atk.dynOnTouchEntity = function(e): Void {
            tool.atk.AttackUtils.createFromMobAndHit(this, inf.power, null, e);
        };
        var inf3: Rows.MobSkillRow = super.getOldSkillInfos("bomb");
        var atk3: tool.skill.OldMobSkill = super.createOldMobSkill(inf3);
        atk3.canUse = () -> !this.isFlying;
        atk3.addFrontRect((cast(inf3.props.range, Int) : Int) * 2, 3.0, inf3.props.distance, null, null);
        var pt_cx:Array<Int>;var pt_cy:Array<Int>=[];pt_cx=[];
        var id = (hxbit.Serializer.SEQ << 24) | ++hxbit.Serializer.UID;
        pt_cx[0] = 0;
        pt_cy[0] = 0;
        atk3.dynOnChargeStart=function():Void {    var loop: AnimManager = this.spr.get_anim().play(inf3.chargeAnim, null, null).loop(null);
            if (!loop.destroyed && loop.stack.length > 0) {
                loop.stack[loop.stack.length - 1].speed = cast(inf3.chargeAnimSpd, Float);
            }
            atk3.playChargeSfx(null, null);var y=this.aTarget.cy; pt_cx[0]=this.aTarget.cx;pt_cy[0]=y;};
        atk3.dynOnAttackAnim = function(): Void {
            var play: AnimManager = this.spr.get_anim().play(inf3.execAnim, null, null);
            if (!play.destroyed && play.stack.length > 0) {
                play.stack[play.stack.length - 1].speed = cast(inf3.execAnimSpd, Float);
            }
            atk3.playReleaseSfx(null, null);
        };
        atk3.dynOnExecute = function(inf: Float): Void {
            var g: en.gr.EnemyGrenade = new en.gr.EnemyGrenade(this);
            g.init();
            var gCd: tool.Cooldown = g.cd;
            gCd.setF("gTimer", cast(inf3.props.triggerDelay, Float) * g.cd.baseFps, false);
            g.cancelVelocities();
            g.throwUsingFakePhysics(pt_cx[0], pt_cy[0]);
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
                var r: Float = inf3.radius * 24.0;
                g._level.fx.deflagration((g.cx + g.xr) * 24.0, (g.cy + g.yr) * 24.0 - g.hei * 0.5, r, 16711680, 6041984);
                g._level.viewport.shakeS(0.5, 0.5, 0.3);
                if (this._team == null) {
                    e = null;
                } else {
                    var team: tool.Team = this._team;
                    e = team.opponentsIterator.reset(team);
                }
                while (e.hasNext()) {
                    var e: Entity = e.next();
                    if (e.canBeHitBy(g)) {
                        var distSq: Float;
                        if (e == null) {
                            distSq = 99999.0;
                        } else {
                            var gX: Float = (g.cx + g.xr) * 24.0;
                            var gCenterY: Float = (g.cy + g.yr) * 24.0 - g.hei * 0.5;
                            var eX: Float = (e.cx + e.xr) * 24.0;
                            var eCenterY = (e.cy + e.yr) * 24.0 - e.hei * 0.5;
                            distSq = (gX - eX) * (gX - eX) + (gCenterY - eCenterY) * (gCenterY - eCenterY);
                        }
                        n = distSq <= r * r;
                    } else {
                        n = false;
                    }
                    if (n) {
                        var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(this, inf3.power, null);
                        a.addTag(9);
                        a.carrier = g;
                        tool.atk.AttackUtils.hit(a, e);
                        if (a.isSuccess()) {
                            var dir = e == null ? g.dir : ((g.cx + g.xr) * 24.0 > (e.cx + e.xr) * 24.0 ? -1 : 1);
                            e.bump(dir * 0.3, -0.2, null);
                        }
                    }
                }
                var radius: Float = inf3.radius;
                var power: Dynamic = inf3.power;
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
                        var dist: Float;
                        if (listCurrentQuadElement == null) {
                            dist = 99999.0;
                        } else {
                            var distSq: Float;
                            if (listCurrentQuadElement == null) {
                                distSq = 99999.0;
                            } else {
                                var rpHalf = 0.020833333333333332;
                                var dx: Float = g.cx + g.xr - (listCurrentQuadElement.cx + listCurrentQuadElement.xr);
                                var gCenterY: Float = g.cy + g.yr - rpHalf * g.hei - (listCurrentQuadElement.cy + listCurrentQuadElement.yr - rpHalf * listCurrentQuadElement.hei);
                                distSq = dx * dx + gCenterY * gCenterY;
                            }
                            dist = Math.sqrt(distSq);
                        }
                        if (dist < radius) {
                            var baseDmg: Float = power3 * g.getIntensityFromDist(listCurrentQuadElement, radius);
                            if (baseDmg <= 0.0) {
                                continue;
                            }
                            var is2: Bool = true;
                            if (g.parent != null) {
                                is2 = Std.is(g.parent, en.Hero);
                            }
                            if (is2) {
                                tool.atk.AttackUtils.createFromHeroAndHit(g.parent, baseDmg, null, listCurrentQuadElement);
                            } else {
                                tool.atk.AttackUtils.createFromMobAndHit(g.parent, baseDmg, null, listCurrentQuadElement);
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
            var levelMap: LevelMap;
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
            var levelMap2: LevelMap;
            var wid7: Int;
            var n13: Int;
            var n14: Bool;
            var spotFlags2: SpotFlags;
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
                var levelMap: level.LevelMap;
                var levelMap2: level.LevelMap;
                var levelMap3: level.LevelMap;
                var levelMap4: level.LevelMap;
                var fastSpot: level.LevelTypes.SpotFlags;
                var levelMap5: level.LevelMap;
                var levelMap6: level.LevelMap;
                var levelMap7: level.LevelMap;
                var fastSpot2: level.LevelTypes.SpotFlags;
                var tr1_var354: Int;
                var levelMap8: level.LevelMap;
                var levelMap9: level.LevelMap;
                var levelMap10: level.LevelMap;
                var fastSpot3: level.LevelTypes.SpotFlags;
                var levelMap11: level.LevelMap;
                var levelMap12: level.LevelMap;
                var levelMap13: level.LevelMap;
                var fastSpot4: level.LevelTypes.SpotFlags;
                var tr1_var615: Int;
                var tr1_rtFlag0:Bool = false;
                var tr1_rtLimit0:Null<Int> = null;
                var tr1_rtOwner0:Entity = this;
                var hasColl: Bool;
                if (Std.is(inf, en.inter.Door) || Std.is(inf, en.active.EtheralDoorSocle)) {
                    if (this._level == null) {
                        levelMap = null;
                    } else {
                        levelMap = this._level.map;
                    }
                    var tr1_eCx: Int = inf.cx;
                    var tr1_eCy: Int = inf.cy;
                    hasColl = levelMap.hasColl(tr1_eCx, tr1_eCy);
                } else {
                    hasColl = false;
                }
                if (hasColl) {
                    tr1_var361_2 = this.sightCheckCase(inf.cx - 1, inf.cy, (null : Null<Int>)) || this.sightCheckCase(inf.cx + 1, inf.cy, (null : Null<Int>));
                } else {
                    var cx: Int = Std.int((this.cx + this.xr) * 24.0 / 24.0);
                    var centerCy: Int = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
                    var infCx: Int = Std.int((inf.cx + inf.xr) * 24.0 / 24.0);
                    var infCenterCy: Int = Std.int(((inf.cy + inf.yr) * 24.0 - inf.hei * 0.5) / 24.0);
                    if (tr1_rtLimit0 != null) {
                        var tr1_var127: Int = cx;
                        var tr1_var29: Int = centerCy;
                        var tr1_var30: Int = infCx;
                        var tr1_var31: Int = infCenterCy;
                        if (tr1_rtOwner0._level == null) {
                            levelMap2 = null;
                        } else {
                            levelMap2 = tr1_rtOwner0._level.map;
                        }
                        var tr1_var37: Bool;
                        if (!(cx >= 0 && cx < levelMap2.wid && centerCy >= 0 && centerCy < levelMap2.hei) || levelMap2.hasColl(cx, centerCy) && levelMap2.collisions[cx + centerCy * levelMap2.wid] & 4 == 0) {
                            if (tr1_rtFlag0) {
                                if (tr1_rtOwner0._level == null) {
                                    levelMap3 = null;
                                } else {
                                    levelMap3 = tr1_rtOwner0._level.map;
                                }
                                if (cx >= 0 && cx < levelMap3.wid && centerCy >= 0 && centerCy < levelMap3.hei) {
                                    if (levelMap3.collisions[cx + centerCy * levelMap3.wid] & 8 != 0) {
                                        if (levelMap3.hasColl(cx, centerCy + 1)) {
                                            var tr1_rtIndex = centerCy - 1;
                                            tr1_var37 = cx >= 0 && cx < levelMap3.wid && tr1_rtIndex >= 0 && tr1_rtIndex < levelMap3.hei && levelMap3.collisions[cx + (tr1_rtIndex) * levelMap3.wid] & 512 != 0;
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
                                levelMap4 = null;
                            } else {
                                levelMap4 = tr1_rtOwner0._level.map;
                            }
                            var tr1_var217: Int = cast(tr1_rtLimit0, Int);
                            var cellIdx: Int = cx + centerCy * levelMap4.wid;
                            if (cellIdx >= levelMap4.fastSpots.length) {
                                tr1_var40 = false;
                            } else {
                                fastSpot = levelMap4.fastSpots[cellIdx];
                                if (fastSpot != null && (tr1_var217 > 31 ? fastSpot.high : fastSpot.low) & 1 << tr1_var217 != 0) { tr1_var40 = true; } else { tr1_var40 = false; }
                            }
                        } else {
                            tr1_var40 = true;
                        }
                        var tr1_var341: Bool;
                        if (tr1_var40) {
                            if (tr1_rtOwner0._level == null) {
                                levelMap5 = null;
                            } else {
                                levelMap5 = tr1_rtOwner0._level.map;
                            }
                            var tr1_var44: Bool;
                            if (!(infCx >= 0 && infCx < levelMap5.wid && infCenterCy >= 0 && infCenterCy < levelMap5.hei) || levelMap5.hasColl(infCx, infCenterCy) && levelMap5.collisions[infCx + infCenterCy * levelMap5.wid] & 4 == 0) {
                                if (tr1_rtFlag0) {
                                    if (tr1_rtOwner0._level == null) {
                                        levelMap6 = null;
                                    } else {
                                        levelMap6 = tr1_rtOwner0._level.map;
                                    }
                                    if (infCx >= 0 && infCx < levelMap6.wid && infCenterCy >= 0 && infCenterCy < levelMap6.hei) {
                                        if (levelMap6.collisions[infCx + infCenterCy * levelMap6.wid] & 8 != 0) {
                                            if (levelMap6.hasColl(infCx, infCenterCy + 1)) {
                                                var tr1_rtIndex = infCenterCy - 1;
                                                tr1_var44 = infCx >= 0 && infCx < levelMap6.wid && tr1_rtIndex >= 0 && tr1_rtIndex < levelMap6.hei && levelMap6.collisions[infCx + (tr1_rtIndex) * levelMap6.wid] & 512 != 0;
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
                                    levelMap7 = null;
                                } else {
                                    levelMap7 = tr1_rtOwner0._level.map;
                                }
                                var tr1_var324: Int = cast(tr1_rtLimit0, Int);
                                var cellIdx: Int = infCx + infCenterCy * levelMap7.wid;
                                if (cellIdx >= levelMap7.fastSpots.length) {
                                    tr1_var45 = false;
                                } else {
                                    fastSpot2 = levelMap7.fastSpots[cellIdx];
                                    if (fastSpot2 != null && (tr1_var324 > 31 ? fastSpot2.high : fastSpot2.low) & 1 << tr1_var324 != 0) { tr1_var45 = true; } else { tr1_var45 = false; }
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
                            var diff: Int = infCenterCy - centerCy;
                            var diff2: Int = infCx - cx;
                            var absDiff: Int = (diff < 0 ? -diff : diff);
                            var absDiff2: Int = (diff2 < 0 ? -diff2 : diff2);
                            var tr1_var350: Bool = absDiff > absDiff2;
                            if (tr1_var350) {
                                tr1_var127 = centerCy;
                                tr1_var29 = cx;
                                tr1_var30 = infCenterCy;
                                tr1_var31 = infCx;
                            }
                            if (tr1_var30 < tr1_var127) {
                                var tr1_var351: Int = tr1_var127;
                                tr1_var127 = tr1_var30;
                                tr1_var30 = tr1_var351;
                                var tr1_var352: Int = tr1_var29;
                                tr1_var29 = tr1_var31;
                                tr1_var31 = tr1_var352;
                            }
                            var diff3: Int = tr1_var30 - tr1_var127;
                            var diff4: Int = tr1_var31 - tr1_var29;
                            var absDiff3: Int = (diff4 < 0 ? -diff4 : diff4);
                            var absDiff4: Int = Math.floor(absDiff3);
                            var tr1_var360: Int = Math.floor(diff3 / 2.0);
                            var tr1_var49: Int = tr1_var29;
                            var tr1_var50: Int = (tr1_var29 < tr1_var31 ? 1 : -1);
                            var tr1_var361: Bool = true;
                            if (tr1_var350) {
                                for (i in tr1_var127...(tr1_var30 + 1)) {
                                    if (tr1_rtOwner0._level == null) {
                                        levelMap8 = null;
                                    } else {
                                        levelMap8 = tr1_rtOwner0._level.map;
                                    }
                                    var tr1_var58: Bool;
                                    if (!(tr1_var49 >= 0 && tr1_var49 < levelMap8.wid && i >= 0 && i < levelMap8.hei) || (tr1_var49 >= 0 && tr1_var49 < levelMap8.wid && i >= 0 && i < levelMap8.hei ? levelMap8.collisions[tr1_var49 + i * levelMap8.wid] & 1 != 0 : true) && levelMap8.collisions[tr1_var49 + i * levelMap8.wid] & 4 == 0) {
                                        if (tr1_rtFlag0) {
                                            if (tr1_rtOwner0._level == null) {
                                                levelMap9 = null;
                                            } else {
                                                levelMap9 = tr1_rtOwner0._level.map;
                                            }
                                            if (tr1_var49 >= 0 && tr1_var49 < levelMap9.wid && i >= 0 && i < levelMap9.hei) {
                                                if (levelMap9.collisions[tr1_var49 + i * levelMap9.wid] & 8 != 0) {
                                                    if (levelMap9.hasColl(tr1_var49, i + 1)) {
                                                        var tr1_rtIndex = i - 1;
                                                        tr1_var58 = tr1_var49 >= 0 && tr1_var49 < levelMap9.wid && tr1_rtIndex >= 0 && tr1_rtIndex < levelMap9.hei && levelMap9.collisions[tr1_var49 + (tr1_rtIndex) * levelMap9.wid] & 512 != 0;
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
                                            levelMap10 = null;
                                        } else {
                                            levelMap10 = tr1_rtOwner0._level.map;
                                        }
                                        var tr1_var453: Int = cast(tr1_rtLimit0, Int);
                                        var cellIdx: Int = tr1_var49 + i * levelMap10.wid;
                                        if (cellIdx >= levelMap10.fastSpots.length) {
                                            tr1_var60 = false;
                                        } else {
                                            fastSpot3 = levelMap10.fastSpots[cellIdx];
                                            if (fastSpot3 != null && (tr1_var453 > 31 ? fastSpot3.high : fastSpot3.low) & 1 << tr1_var453 != 0) { tr1_var60 = true; } else { tr1_var60 = false; }
                                        }
                                    } else {
                                        tr1_var60 = true;
                                    }
                                    if (!tr1_var60) {
                                        tr1_var361 = false;
                                        break;
                                    }
                                    var diff: Int = tr1_var360 - absDiff4;
                                    tr1_var360 = diff;
                                    if (diff < 0) {
                                        tr1_var49 += tr1_var50;
                                        tr1_var360 += diff3;
                                    }
                                }
                            } else {
                                for (i in tr1_var127...(tr1_var30 + 1)) {
                                    if (tr1_rtOwner0._level == null) {
                                        levelMap11 = null;
                                    } else {
                                        levelMap11 = tr1_rtOwner0._level.map;
                                    }
                                    var tr1_var571: Bool;
                                    if (!(i >= 0 && i < levelMap11.wid && tr1_var49 >= 0 && tr1_var49 < levelMap11.hei) || (i >= 0 && i < levelMap11.wid && tr1_var49 >= 0 && tr1_var49 < levelMap11.hei ? levelMap11.collisions[i + tr1_var49 * levelMap11.wid] & 1 != 0 : true) && levelMap11.collisions[i + tr1_var49 * levelMap11.wid] & 4 == 0) {
                                        if (tr1_rtFlag0) {
                                            if (tr1_rtOwner0._level == null) {
                                                levelMap12 = null;
                                            } else {
                                                levelMap12 = tr1_rtOwner0._level.map;
                                            }
                                            if (i >= 0 && i < levelMap12.wid && tr1_var49 >= 0 && tr1_var49 < levelMap12.hei) {
                                                if (levelMap12.collisions[i + tr1_var49 * levelMap12.wid] & 8 != 0) {
                                                    if (levelMap12.hasColl(i, tr1_var49 + 1)) {
                                                        var tr1_rtIndex = tr1_var49 - 1;
                                                        tr1_var571 = i >= 0 && i < levelMap12.wid && tr1_rtIndex >= 0 && tr1_rtIndex < levelMap12.hei && levelMap12.collisions[i + (tr1_rtIndex) * levelMap12.wid] & 512 != 0;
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
                                            levelMap13 = null;
                                        } else {
                                            levelMap13 = tr1_rtOwner0._level.map;
                                        }
                                        var tr1_var575: Int = cast(tr1_rtLimit0, Int);
                                        var cellIdx: Int = i + tr1_var49 * levelMap13.wid;
                                        if (cellIdx >= levelMap13.fastSpots.length) {
                                            tr1_var581 = false;
                                        } else {
                                            fastSpot4 = levelMap13.fastSpots[cellIdx];
                                            if (fastSpot4 != null && (tr1_var575 > 31 ? fastSpot4.high : fastSpot4.low) & 1 << tr1_var575 != 0) { tr1_var581 = true; } else { tr1_var581 = false; }
                                        }
                                    } else {
                                        tr1_var581 = true;
                                    }
                                    if (!tr1_var581) {
                                        tr1_var361 = false;
                                        break;
                                    }
                                    var diff: Int = tr1_var360 - absDiff4;
                                    tr1_var360 = diff;
                                    if (diff < 0) {
                                        tr1_var49 += tr1_var50;
                                        tr1_var360 += diff3;
                                    }
                                }
                            }
                            tr1_var361_2 = tr1_var361;
                        }
                    } else {
                        var tr1_var598: Int = cx;
                        var tr1_var599: Int = centerCy;
                        var tr1_var600: Int = infCx;
                        var tr1_var601: Int = infCenterCy;
                        var tr1_var61: ((Int, Int) -> Bool) = (tr1_rtFlag0 ? this.isPositionEmptyWithoutOneWay : this.isPositionEmpty);
                        if (!(tr1_var61(cx, centerCy) && tr1_var61(infCx, infCenterCy))) {
                            tr1_var361_2 = false;
                        } else {
                            var diff: Int = infCenterCy - centerCy;
                            var diff2: Int = infCx - cx;
                            var absDiff: Int = (diff < 0 ? -diff : diff);
                            var absDiff2: Int = (diff2 < 0 ? -diff2 : diff2);
                            var tr1_var611: Bool = absDiff > absDiff2;
                            if (tr1_var611) {
                                tr1_var598 = centerCy;
                                tr1_var599 = cx;
                                tr1_var600 = infCenterCy;
                                tr1_var601 = infCx;
                            }
                            if (tr1_var600 < tr1_var598) {
                                var tr1_var612: Int = tr1_var598;
                                tr1_var598 = tr1_var600;
                                tr1_var600 = tr1_var612;
                                var tr1_var613: Int = tr1_var599;
                                tr1_var599 = tr1_var601;
                                tr1_var601 = tr1_var613;
                            }
                            var diff3: Int = tr1_var600 - tr1_var598;
                            var diff4: Int = tr1_var601 - tr1_var599;
                            var absDiff3: Int = (diff4 < 0 ? -diff4 : diff4);
                            var absDiff4: Int = Math.floor(absDiff3);
                            var tr1_var623: Int = Math.floor(diff3 / 2.0);
                            var tr1_var624: Int = tr1_var599;
                            var tr1_var625: Int = (tr1_var599 < tr1_var601 ? 1 : -1);
                            var tr1_var626: Bool = true;
                            if (tr1_var611) {
                                for (i in tr1_var598...(tr1_var600 + 1)) {
                                    if (!tr1_var61(tr1_var624, i)) {
                                        tr1_var626 = false;
                                        break;
                                    }
                                    var diff: Int = tr1_var623 - absDiff4;
                                    tr1_var623 = diff;
                                    if (diff < 0) {
                                        tr1_var624 += tr1_var625;
                                        tr1_var623 += diff3;
                                    }
                                }
                            } else {
                                for (i in tr1_var598...(tr1_var600 + 1)) {
                                    if (!tr1_var61(i, tr1_var624)) {
                                        tr1_var626 = false;
                                        break;
                                    }
                                    var diff: Int = tr1_var623 - absDiff4;
                                    tr1_var623 = diff;
                                    if (diff < 0) {
                                        tr1_var624 += tr1_var625;
                                        tr1_var623 += diff3;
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
            var level: pr.Level;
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
            var toolCdInst: tool.Cooldown.ToolCdInst = cd2.fastCheck.get(cd2.key("diving"));
            if (toolCdInst!=null && frames<toolCdInst.frames && false) {} else {
                if (frames <= 0.0 && toolCdInst != null) {
                    if (toolCdInst != null) {
                        cd2.cdList.remove(toolCdInst);
                        toolCdInst.frames = 0.0;
                        cd2.fastCheck.remove(toolCdInst.k);
                    }
                } else {
                    if (toolCdInst != null) {
                        toolCdInst.frames = frames;
                    } else {
                        cdInst = new tool.Cooldown.ToolCdInst(-1556086784, frames);
                        cd2.fastCheck.set(cd2.key("diving"), cdInst);
                        cd2.cdList.push(cdInst);
                    }
                }
            }
            this.disableRepellingForS(3.0, true);
            var cd3: tool.Cooldown = this.cd;
            cd3.unset("targetTracking");
            return;
        };
        atk2.dynOnInterrupt = function(_arg: Float) {
            for (d in daggers) {
                d.kill();
            }
        };
        var inf3=super.getOldSkillInfos("fly");
        var s: OldSkill = super.createOldSkill(inf3.id, null);
        this.flyInfos = inf3;
        this.flySkill = s;
        s.setTimers(inf3.charge, inf3.coolDown, null);
        s.useSoundsFromMob(inf3);
        s.dynOnChargeStart = () -> {
            var levelMap3: Float;
            var spotFlags: Float;
            var value20: Float;
            var value21: Float;
            var toolCdInst: tool.Cooldown.ToolCdInst;
            var cdInst: tool.Cooldown.ToolCdInst;
            for (e in (cast this._level.entitiesByClass.get(33982) : Array<en.mob.Bomber>)) {
                var flag7: Bool;
                if (e != this && e.life > 0 && !e.destroyed) {
                    if (e == null) {
                        levelMap3 = 99999.0;
                    } else {
                        if (e == null) {
                            spotFlags = 99999.0;
                        } else {
                            var rpHalf2 = 0.020833333333333332;
                            var dx = this.cx + this.xr - (e.cx + e.xr);
                            var centerY = this.cy + this.yr - rpHalf2 * this.hei - (e.cy + e.yr - rpHalf2 * e.hei);
                            spotFlags = dx * dx + centerY * centerY;
                        }
                        levelMap3 = Math.sqrt(spotFlags);
                    }
                    flag7 = levelMap3 <= 12.0;
                } else {
                    flag7 = false;
                }
                if (flag7) {
                    var eCd: tool.Cooldown = e.cd;
                    var frames2: Float = Math.ffloor(cast(inf3.props.lock, Float) * e.cd.baseFps * 1000.0) / 1000.0;
                    toolCdInst = eCd.fastCheck.get(eCd.key("alliesFlightLock"));
                    if (toolCdInst != null && frames2 < toolCdInst.frames && false) {
                    }else {
                        if (frames2 <= 0.0 && toolCdInst != null) {
                            if (toolCdInst != null) {
                                eCd.cdList.remove(toolCdInst);
                                toolCdInst.frames = 0.0;
                                eCd.fastCheck.remove(toolCdInst.k);
                            }
                        } else {
                            if (toolCdInst != null) {
                                toolCdInst.frames = frames2;
                            } else {
                                cdInst = new tool.Cooldown.ToolCdInst(-2036334592, frames2);
                                eCd.fastCheck.set(eCd.key("alliesFlightLock"), cdInst);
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
            this.bump((aTarget==null?this.dir:((this.cx+this.xr)*24.0 > (aTarget.cx+aTarget.xr)*24.0 ? -1:1)) * (cast(s.data, Int) : Int) / 100.0 * cast(inf3.props.bump, Float) * 0.4, -cast(inf3.props.bump, Float), null);
            this.lockAiS(inf3.lockAiAfter);
            s.playReleaseSfx(null, null);
            var e: Event = this._level.lAudio.playEventOn(hxd.Res.sfx.enm.enm_bomber_fly, this, null, null, null);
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
        if (this.cd.has("landSquash")) {
            var spr2: HSprite = this.spr;
            var scaled: Float = spr2.scaleY * (0.5 + 0.5 * (1.0 - this.cd._getRatio(this.cd.key("landSquash"))));
            spr2.scaleY = scaled;
        }
        if (this.isFlying) {
            var spr3: HSprite = this.spr;
            var bobbed: Float = spr3.y + Math.sin(this.flightTime * 0.2) * 3.0;
            spr3.y = bobbed;
            this.flightTime += super.get_tmod();
        }
        if (this.cd.has("diving") && !this.cd.hasSetS("diveFx", 0.03, false)) {
            tool.OnionSkin.fromEntity(this, null, 16711680, false);
        }
        if (this.isFlying && !super.hasSkillCharging()) {
            this._level.fx.tailLine(this, 7812095, 0.6, 1.0, cast 1, cast 0, cast -8);
            if (!this.cd.hasSetS("jetpackFx", 0.03, false)) {
                this._level.fx.bomberJetpack(this, (((this.spr != null ? this.spr.x : (this.cx + this.xr) * 24.0)) - this.dir * 13), ((this.spr != null ? this.spr.y : (this.cy + this.yr) * 24.0)) - this.hei * 0.5 - 10.0, 1.57 + this.dir * 0.3 + this.dx * 1.1, 14522675, 7812095);
            }
            var flag: Bool;
            if (!this.cd.hasSetS("jetpackSmoke", 0.03, false)) {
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
        cd2.unset("diving");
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
            var dx: Float = this.cx - e.cx;
            if ((dx < 0.0 ? -dx : dx) <= 2.0 && e.cy >= this.cy - 8 && this.cy + 8 >= e.cy) {
                var dy: Float;
                dy = this.cy - e.cy;
                flag = (dy < 0.0 ? -dy : dy) >= 3.0;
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
        var dist: Float;
        if (roomAt == roomAt2) {
            if (e == null) {
                dist = 99999.0;
            } else {
                var distSq: Float;
                if (e == null) {
                    distSq = 99999.0;
                } else {
                    var dx: Float;
                    dx = this.cx + this.xr - (e.cx + e.xr);
                    var centerY: Float;
                    centerY = this.cy + this.yr - 0.020833333333333332 * this.hei - (e.cy + e.yr - 0.020833333333333332 * e.hei);
                    distSq = dx * dx + centerY * centerY;
                }
                dist = Math.sqrt(distSq);
            }
        } else {
            return false;
        }
        return dist <= 9.0;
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
        if (this.cd.has("diving")) {
            var inf: Rows.MobSkillRow = this.diveSkillInfos;
            super.enableRepelling();
            var cd2: tool.Cooldown = this.cd;
            cd2.unset("diving");
            this._level.fx.landHeavy((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, 1119270, 11406091);
            super.lockAiS(inf.lockAiAfter);
            super.getOldSkill("skyDive").playHitSfx(null, null);
            this.spr.get_anim().stopWithStateAnims();
            this.spr.get_anim().play("atkCIdle", null, null);
            var cd3: tool.Cooldown = this.cd;
            cd3.setF("landSquash", 0.22 * this.cd.baseFps, false);
            var nextRange: Int = cast(inf.props.range, Int) + 1;
            for (ox in -cast(inf.props.range, Int)...nextRange) {
                var levelMap: LevelMap;
                if (this._level == null) {
                    levelMap = null;
                } else {
                    levelMap = this._level.map;
                }
                var cx: Int;
                cx = this.cx + ox;
                var cy2: Int;
                cy2 = this.cy;
                var hasColl: Bool;
                if (!(levelMap.hasColl(cx, cy2))) {
                    var levelMap2: LevelMap;
                    if (this._level == null) {
                        levelMap2 = null;
                    } else {
                        levelMap2 = this._level.map;
                    }
                    var cx: Int;
                    cx = this.cx + ox;
                    var belowCy: Int;
                    belowCy = this.cy + 1;
                    hasColl = levelMap2.hasColl(cx, belowCy);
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
        if (this.cd.has("diving")) {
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
            this.cd.setF("maintainUndercover", 0.3 * this.cd.baseFps, false);
            this.targetUndercoverS += 0.03333333333333333;
        } else {
            if (!this.cd.has("maintainUndercover")) {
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
                if (!this.cd.hasSetF("landTracking", 5.0 * this.cd.baseFps, false)) {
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
                                var belowItemY: Int = item2.y + 1;
                                flag4 = !(levelMap2.hasColl(x3, belowItemY));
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
                            var ownerCellX = owner.cx + owner.xr;
                            var ownerCenterY: Float = owner.cy + owner.yr - 0.020833333333333332 * owner.hei;
                            var value3 = item3.x + 0.5;
                            var value4 = item3.y + 0.5;
                            var all2: tool.DecisionHelper.DecisionElement<h2d.col.IPoint> = dh.all[i2];
                            all2.score += -Math.sqrt((ownerCellX - value3) * (ownerCellX - value3) + (ownerCenterY - value4) * (ownerCenterY - value4));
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
                var noColl: Bool;
                if (super.distToGroundCase() <= 2.0) {
                    var levelMap3: LevelMap = (this._level == null ? null : this._level.map);
                    var cx2: Int = this.cx;
                    var cy2: Int = this.cy;
                    noColl = !(levelMap3.hasColl(cx2, cy2));
                } else {
                    noColl = false;
                }
                if (noColl) {
                    this.stopFlight(true);
                }
            } else {
                if (!this.cd.hasSetF("targetTracking", cast(this.flyInfos.props.tick, Float) * this.cd.baseFps, false)) {
                    var tcy: Int = Std.int(this.aTarget.cy - this.diveHei);
                    var levelMap4: LevelMap = (this._level == null ? null : this._level.map);
                    var ceilY: Int = levelMap4.getCeilY(this.aTarget.cx, this.aTarget.cy, null, null);
                    tcy = (ceilY < tcy ? tcy : ceilY);
                    var flyTo3: tool.CPoint = this.flyTo;
                    flyTo3.cx = this.aTarget.cx;
                    flyTo3.cy = tcy;
                    this.cd.setF("isTrackingForDive", (cast(this.flyInfos.props.tick, Float) + 0.2) * this.cd.baseFps, false);
                }
                var noColl: Bool;
                if ((targetIsUndercover || !this.diveSkill.isReady()) && super.distToGroundCase() <= 3.0) {
                    var levelMap5: LevelMap = (this._level == null ? null : this._level.map);
                    var cx3: Int = this.cx;
                    var cy3: Int = this.cy;
                    noColl = !(levelMap5.hasColl(cx3, cy3));
                } else {
                    noColl = false;
                }
                var flag7: Bool;
                if (noColl) {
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
            if (this.flySkill.isReady() && !this.cd.has("alliesFlightLock") && !this.cd.has("flightLock")) {
                if (this.affects[15].length <= 0) {
                    var flag8: Bool = this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && ({ var slopeMap: LevelMap = (this._level == null ? null : this._level.map); var slopeX: Int = this.cx; var slopeY: Int = this.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
                    if (!flag8 && super.distToGroundCase() >= 4.0) {
                        this.dy *= 0.7;
                        this.flySkill.prepare(0);
                    }
                    var aTarget6: Entity = this.aTarget;
                    var dist: Float;
                    if (aTarget6 == null) {
                        dist = 99999.0;
                    } else {
                        var distSq: Float;
                        if (aTarget6 == null) {
                            distSq = 99999.0;
                        } else {
                            var rpHalf = 0.020833333333333332;
                            var dx: Float = this.cx + this.xr - (aTarget6.cx + aTarget6.xr);
                            var centerY = this.cy + this.yr - rpHalf * this.hei - (aTarget6.cy + aTarget6.yr - rpHalf * aTarget6.hei);
                            distSq = dx * dx + centerY * centerY;
                        }
                        dist = Math.sqrt(distSq);
                    }
                    var value4 = cast(this.flyInfos.props.max, Int);
                    if (value4 >= dist && this.aTarget.canBeDetected()) {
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
            this.cd.setS("flightLock", 0.5, false);
        }
        if (this.cd.has("diving")) {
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
                var e2: Entity;
                e2 = e.next();
                var flag: Bool;
                if (e2.life > 0 && !e2.destroyed) {
                    var diveSkillArea: tool.Area;
                    diveSkillArea = this.diveSkillArea;
                    if (e2.life > 0 && !e2.destroyed) {
                        if (e2.useRectHitbox) {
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
                                e1Cx = e2.cx;
                                var e1Cx2: Float;
                                e1Cx2 = e2.cx;
                                var e1Xr: Float;
                                e1Xr = e2.xr;
                                var value3: Float;
                                value3 = (e1Cx2 + e2.xr) * 24.0;
                                var e1Radius: Float;
                                e1Radius = e2.radius;
                                var diff: Float;
                                diff = value3 - e2.radius;
                                var widPx2: Float;
                                widPx2 = diveSkillArea.widPx;
                                var flag2: Bool;
                                if (value >= diff - diveSkillArea.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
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
                                    e1Cx3 = e2.cx;
                                    var e1Cx4: Float;
                                    e1Cx4 = e2.cx;
                                    var e1Xr2: Float;
                                    e1Xr2 = e2.xr;
                                    var value7: Float;
                                    value7 = (e1Cx4 + e2.xr) * 24.0;
                                    var e1Radius2: Float;
                                    e1Radius2 = e2.radius;
                                    var value8: Float;
                                    value8 = value7 + e2.radius;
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
                                    e1Cy = e2.cy;
                                    var e1Cy2: Float;
                                    e1Cy2 = e2.cy;
                                    var e1Yr: Float;
                                    e1Yr = e2.yr;
                                    var value12: Float;
                                    value12 = (e1Cy2 + e2.yr) * 24.0;
                                    var e1Hei: Float;
                                    e1Hei = e2.hei;
                                    var value13: Float;
                                    value13 = value12 - e2.hei * 0.5;
                                    var e1Hei2: Float;
                                    e1Hei2 = e2.hei;
                                    var value14: Float;
                                    value14 = value13 - e2.hei * 0.5;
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
                                    e1Cy3 = e2.cy;
                                    var e1Cy4: Float;
                                    e1Cy4 = e2.cy;
                                    var e1Yr2: Float;
                                    e1Yr2 = e2.yr;
                                    var value18: Float;
                                    value18 = (e1Cy4 + e2.yr) * 24.0;
                                    var e1Hei3: Float;
                                    e1Hei3 = e2.hei;
                                    var value19: Float;
                                    value19 = value18 - e2.hei * 0.5;
                                    var e1Hei4: Float;
                                    e1Hei4 = e2.hei;
                                    var value20: Float;
                                    value20 = value19 + e2.hei * 0.5;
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
                                e1Cx5 = e2.cx;
                                var e1Cx6: Float;
                                e1Cx6 = e2.cx;
                                var e1Xr3: Float;
                                e1Xr3 = e2.xr;
                                var value23: Float;
                                value23 = (e1Cx6 + e2.xr) * 24.0;
                                var e1Radius3: Float;
                                e1Radius3 = e2.radius;
                                var diff: Float;
                                diff = value23 - e2.radius;
                                var widPx6: Float;
                                widPx6 = diveSkillArea.widPx;
                                var flag4: Bool;
                                if (value21 >= diff - diveSkillArea.widPx * 0.5) {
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
                                    e1Cx7 = e2.cx;
                                    var e1Cx8: Float;
                                    e1Cx8 = e2.cx;
                                    var e1Xr4: Float;
                                    e1Xr4 = e2.xr;
                                    var value27: Float;
                                    value27 = (e1Cx8 + e2.xr) * 24.0;
                                    var e1Radius4: Float;
                                    e1Radius4 = e2.radius;
                                    var value28: Float;
                                    value28 = value27 + e2.radius;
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
                                    e1Cy5 = e2.cy;
                                    var e1Cy6: Float;
                                    e1Cy6 = e2.cy;
                                    var e1Yr3: Float;
                                    e1Yr3 = e2.yr;
                                    var value32: Float;
                                    value32 = (e1Cy6 + e2.yr) * 24.0;
                                    var e1Hei5: Float;
                                    e1Hei5 = e2.hei;
                                    var value33: Float;
                                    value33 = value32 - e2.hei * 0.5;
                                    var e1Hei6: Float;
                                    e1Hei6 = e2.hei;
                                    var value34: Float;
                                    value34 = value33 - e2.hei * 0.5;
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
                                    e1Cy7 = e2.cy;
                                    var e1Cy8: Float;
                                    e1Cy8 = e2.cy;
                                    var e1Yr4: Float;
                                    e1Yr4 = e2.yr;
                                    var value38: Float;
                                    value38 = (e1Cy8 + e2.yr) * 24.0;
                                    var e1Hei7: Float;
                                    e1Hei7 = e2.hei;
                                    var value39: Float;
                                    value39 = value38 - e2.hei * 0.5;
                                    var e1Hei8: Float;
                                    e1Hei8 = e2.hei;
                                    var value40: Float;
                                    value40 = value39 + e2.hei * 0.5;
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
                                e1Cx9 = e2.cx;
                                var e1Cx10: Float;
                                e1Cx10 = e2.cx;
                                var e1Xr5: Float;
                                e1Xr5 = e2.xr;
                                var value46: Float;
                                value46 = (e1Cx10 + e2.xr) * 24.0;
                                var e1Cy9: Int;
                                e1Cy9 = e2.cy;
                                var e1Cy10: Float;
                                e1Cy10 = e2.cy;
                                var e1Yr5: Float;
                                e1Yr5 = e2.yr;
                                var value47: Float;
                                value47 = (e1Cy10 + e2.yr) * 24.0;
                                var e1Hei9: Float;
                                e1Hei9 = e2.hei;
                                var value48: Float;
                                value48 = value47 - e2.hei * 0.5;
                                var widPx8: Float;
                                widPx8 = diveSkillArea.widPx;
                                var value49: Float;
                                value49 = diveSkillArea.widPx / 24.0 * 24.0 * 0.5;
                                var e1Radius5: Float;
                                e1Radius5 = e2.radius;
                                var value50: Float;
                                value50 = value49 + e2.radius;
                                var widPx9: Float;
                                widPx9 = diveSkillArea.widPx;
                                var wid: Float;
                                wid = diveSkillArea.widPx / 24.0;
                                var e1Radius6: Float;
                                e1Radius6 = e2.radius;
                                flag = (value41 - value46) * (value41 - value46) + (value43 - value48) * (value43 - value48) <= value50 * (wid * 24.0 * 0.5 + e2.radius);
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
                                e1Cx11 = e2.cx;
                                var e1Cx12: Float;
                                e1Cx12 = e2.cx;
                                var e1Xr6: Float;
                                e1Xr6 = e2.xr;
                                var value54: Float;
                                value54 = (e1Cx12 + e2.xr) * 24.0;
                                var widPx10: Float;
                                widPx10 = diveSkillArea.widPx;
                                var value55: Float;
                                value55 = value52 - diveSkillArea.widPx * 0.5;
                                var e1Radius7: Float;
                                e1Radius7 = e2.radius;
                                var flag6: Bool;
                                if (value54 >= value55 - e2.radius * 0.75) {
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
                                    e1Cx13 = e2.cx;
                                    var e1Cx14: Float;
                                    e1Cx14 = e2.cx;
                                    var e1Xr7: Float;
                                    e1Xr7 = e2.xr;
                                    var value58: Float;
                                    value58 = e1Cx14 + e2.xr;
                                    var widPx11: Float;
                                    widPx11 = diveSkillArea.widPx;
                                    var value59: Float;
                                    value59 = value56 + diveSkillArea.widPx * 0.5;
                                    var e1Radius8: Float;
                                    e1Radius8 = e2.radius;
                                    flag6 = value58 * 24.0 < value59 + e2.radius * 0.75;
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
                                    e1Cy11 = e2.cy;
                                    var e1Cy12: Float;
                                    e1Cy12 = e2.cy;
                                    var e1Yr6: Float;
                                    e1Yr6 = e2.yr;
                                    var value63: Float;
                                    value63 = (e1Cy12 + e2.yr) * 24.0;
                                    var e1Hei10: Float;
                                    e1Hei10 = e2.hei;
                                    var value64: Float;
                                    value64 = value63 - e2.hei * 0.5;
                                    var heiPx4: Float;
                                    heiPx4 = diveSkillArea.heiPx;
                                    var value65: Float;
                                    value65 = value60 - diveSkillArea.heiPx * 0.5;
                                    var e1Radius9: Float;
                                    e1Radius9 = e2.radius;
                                    flag7 = value64 >= value65 - e2.radius * 0.75;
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
                                    e1Cy13 = e2.cy;
                                    var e1Cy14: Float;
                                    e1Cy14 = e2.cy;
                                    var e1Yr7: Float;
                                    e1Yr7 = e2.yr;
                                    var value69: Float;
                                    value69 = (e1Cy14 + e2.yr) * 24.0;
                                    var e1Hei11: Float;
                                    e1Hei11 = e2.hei;
                                    var value70: Float;
                                    value70 = value69 - e2.hei * 0.5;
                                    var heiPx5: Float;
                                    heiPx5 = diveSkillArea.heiPx;
                                    var value71: Float;
                                    value71 = value66 + diveSkillArea.heiPx * 0.5;
                                    var e1Radius10: Float;
                                    e1Radius10 = e2.radius;
                                    flag = value70 < value71 + e2.radius * 0.75;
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
                if (flag && !e2.cd.has("bomberDiveHit" + this.__uid)) {
                    var diveSkillInfos: Rows.MobSkillRow;
                    diveSkillInfos = this.diveSkillInfos;
                    var a: tool.atk.AttackData;
                    a = tool.atk.AttackUtils.createFromMob(this, this.diveSkillInfos.power, null);
                    a.addTag(7);
                    tool.atk.AttackUtils.hit(a, e2);
                    if (a.isSuccess()) {
                        var e1Cd: tool.Cooldown;
                        e1Cd = e2.cd;
                        var uid: Int;
                        uid = this.__uid;
                        var n: Int;
                        n = -1539309568 | (this.__uid & 2097151);
                        var e1Cd2: tool.Cooldown;
                        e1Cd2 = e2.cd;
                        var frames: Float;
                        frames = Math.ffloor(e2.cd.baseFps * 1000.0) / 1000.0;
                        var fastCheck2: haxe.ds.IntMap<tool.Cooldown.ToolCdInst>;
                        fastCheck2 = e1Cd.fastCheck;
                        var toolCdInst: tool.Cooldown.ToolCdInst;
                        toolCdInst = e1Cd.fastCheck.get(n);
                        if (toolCdInst != null && frames < toolCdInst.frames && false) {
                            continue;
                        }
                        if (frames <= 0.0 && toolCdInst != null) {
                            if (toolCdInst != null) {
                                var cdList: Array<tool.Cooldown.ToolCdInst>;
                                cdList = cast e1Cd.cdList;
                                e1Cd.cdList.remove(toolCdInst);
                                toolCdInst.frames = 0.0;
                                e1Cd.fastCheck.remove(toolCdInst.k);
                            }
                        } else {
                            if (toolCdInst != null) {
                                toolCdInst.frames = frames;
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
                var cellX: Float;
                cellX = this.cx + this.xr;
                var centerY: Float;
                centerY = this.cy + this.yr - 0.020833333333333332 * this.hei;
                var value74: Float;
                value74 = this.flyTo.cx + 0.5;
                var value75: Float;
                value75 = this.flyTo.cy + 0.5;
                if (Math.sqrt((cellX - value74) * (cellX - value74) + (centerY - value75) * (centerY - value75)) > 0.3) {
                    var a: Float;
                    a = Math.atan2((this.flyTo.cy + 0.5) * 24.0 - ((this.cy + this.yr) * 24.0 - this.hei * 0.5), (this.flyTo.cx + 0.5) * 24.0 - (this.cx + this.xr) * 24.0);
                    this.dx += Math.cos(a) * cast(this.flyInfos.props.speed, Float) * super.getMoveSpeedMul();
                    this.dy += Math.sin(a) * cast(this.flyInfos.props.speed, Float) * super.getMoveSpeedMul();
                    var cellX: Float;
                    cellX = this.cx + this.xr;
                    var centerY: Float;
                    centerY = this.cy + this.yr - 0.020833333333333332 * this.hei;
                    var value78: Float;
                    value78 = this.flyTo.cx + 0.5;
                    var value79: Float;
                    value79 = this.flyTo.cy + 0.5;
                    if (Math.sqrt((cellX - value78) * (cellX - value78) + (centerY - value79) * (centerY - value79)) < 0.7) {
                        this.dx *= 0.7;
                        this.dy *= 0.7;
                    }
                }
                if (!this.cd.hasSetS("dirUpdate", 0.2, false)) {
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
                var dist: Float;
                if (aTarget3 == null) {
                    dist = 99999.0;
                } else {
                    var distSq: Float;
                    if (aTarget3 == null) {
                        distSq = 99999.0;
                    } else {
                        var dx: Float;
                        dx = this.cx + this.xr - (aTarget3.cx + aTarget3.xr);
                        var centerY: Float;
                        centerY = this.cy + this.yr - 0.020833333333333332 * this.hei - (aTarget3.cy + aTarget3.yr - 0.020833333333333332 * aTarget3.hei);
                        distSq = dx * dx + centerY * centerY;
                    }
                    dist = Math.sqrt(distSq);
                }
                flag8 = dist <= 22.0;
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
        this.cd.setS("leavePf", 10.0, false);
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.Bomber.__eclids;
    }
}
