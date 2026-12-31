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
        e.init();
        return e;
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
        var levelMap3: LevelMap;
        var levelMap: LevelMap;
        var arg0Cx: Int;
        var n: Int;
        var arg0Yr: Float;
        var levelMap2: LevelMap;
        var groundYr: Float;
        var flag: Bool;
        var levelMap4: LevelMap;
        var cx: Int;
        var cy: Int;
        var flag2: Bool;
        flag = this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && { var value = (this._level == null ? null : this._level.map); var cx = this.cx; var cy = this.cy; cx >= 0 && cx < value.wid && cy >= 0 && cy < value.hei && value.collisions[cx + cy * value.wid] & 512 != 0; });
        if (flag) {
            return false;
        }
        return !(this.collisionMode == CollisionMode.Ladder || this.collisionMode == CollisionMode.WallGrab);
    });
        this.spr.get_anim().registerStateAnim("stun", 10, null, () -> this.affects[8].length > 0 && this.getHighestAffectDurationS(8) > 0.15);
        this.spr.get_anim().registerStateAnim("land", 9, null, function(): Bool {
        var levelMap3: LevelMap;
        var levelMap: LevelMap;
        var arg0Cx: Int;
        var n: Int;
        var arg0Yr: Float;
        var levelMap2: LevelMap;
        var groundYr: Float;
        var flag: Bool;
        var levelMap4: LevelMap;
        var cx: Int;
        var cy: Int;
        flag = this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && { var value = (this._level == null ? null : this._level.map); var cx = this.cx; var cy = this.cy; cx >= 0 && cx < value.wid && cy >= 0 && cy < value.hei && value.collisions[cx + cy * value.wid] & 512 != 0; });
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
        var inf: Rows.MobSkillRow = super.getOldSkillInfos("cc0");
        var atk: tool.skill.OldMobSkill = super.createOldMobSkill(inf);
        atk.canUse = () -> !(this.cd.has("jumping") || this.cd.has("swapping"));
        atk.addFrontRect(inf.radius, 2.0, inf.props.x, null, null);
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
        var flag: Bool;
        var levelMap: LevelMap;
        var tr0_var361_2: Bool;
        var n2: Int;
        var n3: Int;
        var n4: Int;
        var n5: Int;
        var levelMap2: LevelMap;
        var levelMap3: LevelMap;
        var value5: Bool;
        var levelMap4: LevelMap;
        var n6: Int;
        var n7: Int;
        var flag2: Bool;
        var spotFlags4: SpotFlags;
        var n9: Int;
        var levelMap5: LevelMap;
        var levelMap6: LevelMap;
        var flag3: Bool;
        var levelMap7: LevelMap;
        var n10: Int;
        var n11: Int;
        var value: Bool;
        var spotFlags: SpotFlags;
        var n12: Int;
        var flag4: Bool;
        var n13: Int;
        var n14: Int;
        var n15: Int;
        var n16: Int;
        var flag5: Bool;
        var n17: Int;
        var n18: Int;
        var n19: Int;
        var n20: Int;
        var n21: Int;
        var n22: Int;
        var n23: Int;
        var n24: Int;
        var flag6: Bool;
        var n25: Int;
        var levelMap8: LevelMap;
        var wid2: Int;
        var flag7: Bool;
        var wid3: Int;
        var levelMap9: LevelMap;
        var flag8: Bool;
        var levelMap10: LevelMap;
        var n26: Int;
        var wid4: Int;
        var n27: Int;
        var value6: Bool;
        var spotFlags2: SpotFlags;
        var n28: Int;
        var n29: Int;
        var n30: Int;
        var levelMap11: LevelMap;
        var wid5: Int;
        var flag9: Bool;
        var wid6: Int;
        var levelMap12: LevelMap;
        var flag10: Bool;
        var levelMap13: LevelMap;
        var n31: Int;
        var wid7: Int;
        var n32: Int;
        var flag11: Bool;
        var spotFlags3: SpotFlags;
        var n33: Int;
        var n34: Int;
        var n35: Int;
        var n36: Int;
        var n37: Int;
        var n38: Int;
        var fn: ((Int, Int) -> Bool);
        var n39: Int;
        var n40: Int;
        var n41: Int;
        var n42: Int;
        var flag12: Bool;
        var n43: Int;
        var n44: Int;
        var n45: Int;
        var n46: Int;
        var n47: Int;
        var n48: Int;
        var n49: Int;
        var n50: Int;
        var flag13: Bool;
        var n51: Int;
        var n52: Int;
        var n53: Int;
        var n54: Int;
        var this2: Entity = this;
        var levelMap14: level.LevelMap;
        var levelMap15: level.LevelMap;
        var levelMap16: level.LevelMap;
        var levelMap17: level.LevelMap;
        var fastSpot: level.LevelTypes.SpotFlags;
        var levelMap18: level.LevelMap;
        var levelMap19: level.LevelMap;
        var levelMap20: level.LevelMap;
        var fastSpot2: level.LevelTypes.SpotFlags;
        var tr0_var354: Int;
        var levelMap21: level.LevelMap;
        var levelMap22: level.LevelMap;
        var levelMap23: level.LevelMap;
        var fastSpot3: level.LevelTypes.SpotFlags;
        var levelMap24: level.LevelMap;
        var levelMap25: level.LevelMap;
        var levelMap26: level.LevelMap;
        var fastSpot4: level.LevelTypes.SpotFlags;
        var tr0_var615: Int;
        var tr0_rtFlag0:Bool = false;
        var tr0_rtLimit0:Null<Int> = null;
        var tr0_rtOwner0:Entity = this;
        var hasColl: Bool;
        if (Std.is(this_, en.inter.Door) || Std.is(this_, en.active.EtheralDoorSocle)) {
            if (this._level == null) {
                levelMap14 = null;
            } else {
                levelMap14 = this._level.map;
            }
            var tr0_eCx: Int = this_.cx;
            var tr0_eCy: Int = this_.cy;
            hasColl = levelMap14.hasColl(tr0_eCx, tr0_eCy);
        } else {
            hasColl = false;
        }
        if (hasColl) {
            tr0_var361_2 = this.sightCheckCase(this_.cx - 1, this_.cy, (null : Null<Int>)) || this.sightCheckCase(this_.cx + 1, this_.cy, (null : Null<Int>));
        } else {
            var cx: Int = Std.int((this.cx + this.xr) * 24.0 / 24.0);
            var centerCy: Int = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
            var this_Cx: Int = Std.int((this_.cx + this_.xr) * 24.0 / 24.0);
            var this_CenterCy: Int = Std.int(((this_.cy + this_.yr) * 24.0 - this_.hei * 0.5) / 24.0);
            if (tr0_rtLimit0 != null) {
                var tr0_var127: Int = cx;
                var tr0_var29: Int = centerCy;
                var tr0_var30: Int = this_Cx;
                var tr0_var31: Int = this_CenterCy;
                if ((this : Entity)._level == null) {
                    levelMap15 = null;
                } else {
                    levelMap15 = (this : Entity)._level.map;
                }
                var tr0_var37: Bool;
                if (!(cx >= 0 && cx < levelMap15.wid && centerCy >= 0 && centerCy < levelMap15.hei) || levelMap15.hasColl(cx, centerCy) && levelMap15.collisions[cx + centerCy * levelMap15.wid] & 4 == 0) {
                    if (tr0_rtFlag0) {
                        if ((this : Entity)._level == null) {
                            levelMap16 = null;
                        } else {
                            levelMap16 = (this : Entity)._level.map;
                        }
                        if (cx >= 0 && cx < levelMap16.wid && centerCy >= 0 && centerCy < levelMap16.hei) {
                            if (levelMap16.collisions[cx + centerCy * levelMap16.wid] & 8 != 0) {
                                if (levelMap16.hasColl(cx, centerCy + 1)) {
                                    var tr0_rtIndex = centerCy - 1;
                                    tr0_var37 = cx >= 0 && cx < levelMap16.wid && tr0_rtIndex >= 0 && tr0_rtIndex < levelMap16.hei && levelMap16.collisions[cx + (tr0_rtIndex) * levelMap16.wid] & 512 != 0;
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
                    if ((this : Entity)._level == null) {
                        levelMap17 = null;
                    } else {
                        levelMap17 = (this : Entity)._level.map;
                    }
                    var tr0_var217: Int = cast(tr0_rtLimit0, Int);
                    var cellIdx: Int = cx + centerCy * levelMap17.wid;
                    if (cellIdx >= levelMap17.fastSpots.length) {
                        tr0_var40 = false;
                    } else {
                        fastSpot = levelMap17.fastSpots[cellIdx];
                        if (fastSpot != null && (tr0_var217 > 31 ? fastSpot.high : fastSpot.low) & 1 << tr0_var217 != 0) { tr0_var40 = true; } else { tr0_var40 = false; }
                    }
                } else {
                    tr0_var40 = true;
                }
                var tr0_var341: Bool;
                if (tr0_var40) {
                    if ((this : Entity)._level == null) {
                        levelMap18 = null;
                    } else {
                        levelMap18 = (this : Entity)._level.map;
                    }
                    var tr0_var44: Bool;
                    if (!(this_Cx >= 0 && this_Cx < levelMap18.wid && this_CenterCy >= 0 && this_CenterCy < levelMap18.hei) || levelMap18.hasColl(this_Cx, this_CenterCy) && levelMap18.collisions[this_Cx + this_CenterCy * levelMap18.wid] & 4 == 0) {
                        if (tr0_rtFlag0) {
                            if ((this : Entity)._level == null) {
                                levelMap19 = null;
                            } else {
                                levelMap19 = (this : Entity)._level.map;
                            }
                            if (this_Cx >= 0 && this_Cx < levelMap19.wid && this_CenterCy >= 0 && this_CenterCy < levelMap19.hei) {
                                if (levelMap19.collisions[this_Cx + this_CenterCy * levelMap19.wid] & 8 != 0) {
                                    if (levelMap19.hasColl(this_Cx, this_CenterCy + 1)) {
                                        var tr0_rtIndex = this_CenterCy - 1;
                                        tr0_var44 = this_Cx >= 0 && this_Cx < levelMap19.wid && tr0_rtIndex >= 0 && tr0_rtIndex < levelMap19.hei && levelMap19.collisions[this_Cx + (tr0_rtIndex) * levelMap19.wid] & 512 != 0;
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
                        if ((this : Entity)._level == null) {
                            levelMap20 = null;
                        } else {
                            levelMap20 = (this : Entity)._level.map;
                        }
                        var tr0_var324: Int = cast(tr0_rtLimit0, Int);
                        var cellIdx: Int = this_Cx + this_CenterCy * levelMap20.wid;
                        if (cellIdx >= levelMap20.fastSpots.length) {
                            tr0_var45 = false;
                        } else {
                            fastSpot2 = levelMap20.fastSpots[cellIdx];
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
                    var diff: Int = this_CenterCy - centerCy;
                    var diff2: Int = this_Cx - cx;
                    var absDiff: Int = (diff < 0 ? -diff : diff);
                    var absDiff2: Int = (diff2 < 0 ? -diff2 : diff2);
                    var tr0_var350: Bool = absDiff > absDiff2;
                    if (tr0_var350) {
                        tr0_var127 = centerCy;
                        tr0_var29 = cx;
                        tr0_var30 = this_CenterCy;
                        tr0_var31 = this_Cx;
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
                                levelMap21 = null;
                            } else {
                                levelMap21 = tr0_rtOwner0._level.map;
                            }
                            var tr0_var58: Bool;
                            if (!(tr0_var49 >= 0 && tr0_var49 < levelMap21.wid && i >= 0 && i < levelMap21.hei) || (tr0_var49 >= 0 && tr0_var49 < levelMap21.wid && i >= 0 && i < levelMap21.hei ? levelMap21.collisions[tr0_var49 + i * levelMap21.wid] & 1 != 0 : true) && levelMap21.collisions[tr0_var49 + i * levelMap21.wid] & 4 == 0) {
                                if (tr0_rtFlag0) {
                                    if (tr0_rtOwner0._level == null) {
                                        levelMap22 = null;
                                    } else {
                                        levelMap22 = tr0_rtOwner0._level.map;
                                    }
                                    if (tr0_var49 >= 0 && tr0_var49 < levelMap22.wid && i >= 0 && i < levelMap22.hei) {
                                        if (levelMap22.collisions[tr0_var49 + i * levelMap22.wid] & 8 != 0) {
                                            if (levelMap22.hasColl(tr0_var49, i + 1)) {
                                                var tr0_rtIndex = i - 1;
                                                tr0_var58 = tr0_var49 >= 0 && tr0_var49 < levelMap22.wid && tr0_rtIndex >= 0 && tr0_rtIndex < levelMap22.hei && levelMap22.collisions[tr0_var49 + (tr0_rtIndex) * levelMap22.wid] & 512 != 0;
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
                                    levelMap23 = null;
                                } else {
                                    levelMap23 = tr0_rtOwner0._level.map;
                                }
                                var tr0_var453: Int = cast(tr0_rtLimit0, Int);
                                var cellIdx: Int = tr0_var49 + i * levelMap23.wid;
                                if (cellIdx >= levelMap23.fastSpots.length) {
                                    tr0_var60 = false;
                                } else {
                                    fastSpot3 = levelMap23.fastSpots[cellIdx];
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
                                levelMap24 = null;
                            } else {
                                levelMap24 = tr0_rtOwner0._level.map;
                            }
                            var tr0_var571: Bool;
                            if (!(i >= 0 && i < levelMap24.wid && tr0_var49 >= 0 && tr0_var49 < levelMap24.hei) || (i >= 0 && i < levelMap24.wid && tr0_var49 >= 0 && tr0_var49 < levelMap24.hei ? levelMap24.collisions[i + tr0_var49 * levelMap24.wid] & 1 != 0 : true) && levelMap24.collisions[i + tr0_var49 * levelMap24.wid] & 4 == 0) {
                                if (tr0_rtFlag0) {
                                    if (tr0_rtOwner0._level == null) {
                                        levelMap25 = null;
                                    } else {
                                        levelMap25 = tr0_rtOwner0._level.map;
                                    }
                                    if (i >= 0 && i < levelMap25.wid && tr0_var49 >= 0 && tr0_var49 < levelMap25.hei) {
                                        if (levelMap25.collisions[i + tr0_var49 * levelMap25.wid] & 8 != 0) {
                                            if (levelMap25.hasColl(i, tr0_var49 + 1)) {
                                                var tr0_rtIndex = tr0_var49 - 1;
                                                tr0_var571 = i >= 0 && i < levelMap25.wid && tr0_rtIndex >= 0 && tr0_rtIndex < levelMap25.hei && levelMap25.collisions[i + (tr0_rtIndex) * levelMap25.wid] & 512 != 0;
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
                                    levelMap26 = null;
                                } else {
                                    levelMap26 = tr0_rtOwner0._level.map;
                                }
                                var tr0_var575: Int = cast(tr0_rtLimit0, Int);
                                var cellIdx: Int = i + tr0_var49 * levelMap26.wid;
                                if (cellIdx >= levelMap26.fastSpots.length) {
                                    tr0_var581 = false;
                                } else {
                                    fastSpot4 = levelMap26.fastSpots[cellIdx];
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
                var tr0_var600: Int = this_Cx;
                var tr0_var601: Int = this_CenterCy;
                var tr0_var61: ((Int, Int) -> Bool) = (tr0_rtFlag0 ? this.isPositionEmptyWithoutOneWay : this.isPositionEmpty);
                if (!(tr0_var61(cx, centerCy) && tr0_var61(this_Cx, this_CenterCy))) {
                    tr0_var361_2 = false;
                } else {
                    var diff: Int = this_CenterCy - centerCy;
                    var diff2: Int = this_Cx - cx;
                    var absDiff: Int = (diff < 0 ? -diff : diff);
                    var absDiff2: Int = (diff2 < 0 ? -diff2 : diff2);
                    var tr0_var611: Bool = absDiff > absDiff2;
                    if (tr0_var611) {
                        tr0_var598 = centerCy;
                        tr0_var599 = cx;
                        tr0_var600 = this_CenterCy;
                        tr0_var601 = this_Cx;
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
        if (tr0_var361_2) {
            tool.atk.AttackUtils.createFromMobAndHit(this, inf.power, null, this_);
        }
        return;
    };
        var inf1: Rows.MobSkillRow = super.getOldSkillInfos("cc1");
        var atk1: tool.skill.OldMobSkill = super.createOldMobSkill(inf1);
        atk1.addFrontRect(inf1.radius, 2.0, inf1.props.x, null, null);
        atk1.dynOnChargeStart = () -> {
        var loop: AnimManager = this.spr.get_anim().play(inf1.chargeAnim, null, null).loop(null);
        if (!loop.destroyed && loop.stack.length > 0) {
            loop.stack[loop.stack.length - 1].speed = cast(inf1.chargeAnimSpd, Float);
        }
        atk1.playChargeSfx(null, null);
        return;
    };
        atk1.dynOnAttackAnim = () -> {
        var play: AnimManager = this.spr.get_anim().play(inf1.execAnim, null, null);
        if (!play.destroyed && play.stack.length > 0) {
            play.stack[play.stack.length - 1].speed = cast(inf1.execAnimSpd, Float);
        }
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
        var flag: Bool;
        var levelMap: LevelMap;
        var tr0_var361_2: Bool;
        var n2: Int;
        var n3: Int;
        var n4: Int;
        var n5: Int;
        var levelMap2: LevelMap;
        var levelMap3: LevelMap;
        var value5: Bool;
        var levelMap4: LevelMap;
        var n6: Int;
        var n7: Int;
        var flag2: Bool;
        var spotFlags4: SpotFlags;
        var n9: Int;
        var levelMap5: LevelMap;
        var levelMap6: LevelMap;
        var flag3: Bool;
        var levelMap7: LevelMap;
        var n10: Int;
        var n11: Int;
        var value: Bool;
        var spotFlags: SpotFlags;
        var n12: Int;
        var flag4: Bool;
        var n13: Int;
        var n14: Int;
        var n15: Int;
        var n16: Int;
        var flag5: Bool;
        var n17: Int;
        var n18: Int;
        var n19: Int;
        var n20: Int;
        var n21: Int;
        var n22: Int;
        var n23: Int;
        var n24: Int;
        var flag6: Bool;
        var n25: Int;
        var levelMap8: LevelMap;
        var wid2: Int;
        var flag7: Bool;
        var wid3: Int;
        var levelMap9: LevelMap;
        var flag8: Bool;
        var levelMap10: LevelMap;
        var n26: Int;
        var wid4: Int;
        var n27: Int;
        var value6: Bool;
        var spotFlags2: SpotFlags;
        var n28: Int;
        var n29: Int;
        var n30: Int;
        var levelMap11: LevelMap;
        var wid5: Int;
        var flag9: Bool;
        var wid6: Int;
        var levelMap12: LevelMap;
        var flag10: Bool;
        var levelMap13: LevelMap;
        var n31: Int;
        var wid7: Int;
        var n32: Int;
        var flag11: Bool;
        var spotFlags3: SpotFlags;
        var n33: Int;
        var n34: Int;
        var n35: Int;
        var n36: Int;
        var n37: Int;
        var n38: Int;
        var fn: ((Int, Int) -> Bool);
        var n39: Int;
        var n40: Int;
        var n41: Int;
        var n42: Int;
        var flag12: Bool;
        var n43: Int;
        var n44: Int;
        var n45: Int;
        var n46: Int;
        var n47: Int;
        var n48: Int;
        var n49: Int;
        var n50: Int;
        var flag13: Bool;
        var n51: Int;
        var n52: Int;
        var n53: Int;
        var n54: Int;
        var this2: Entity = this;
        var levelMap14: level.LevelMap;
        var levelMap15: level.LevelMap;
        var levelMap16: level.LevelMap;
        var levelMap17: level.LevelMap;
        var fastSpot: level.LevelTypes.SpotFlags;
        var levelMap18: level.LevelMap;
        var levelMap19: level.LevelMap;
        var levelMap20: level.LevelMap;
        var fastSpot2: level.LevelTypes.SpotFlags;
        var tr1_var354: Int;
        var levelMap21: level.LevelMap;
        var levelMap22: level.LevelMap;
        var levelMap23: level.LevelMap;
        var fastSpot3: level.LevelTypes.SpotFlags;
        var levelMap24: level.LevelMap;
        var levelMap25: level.LevelMap;
        var levelMap26: level.LevelMap;
        var fastSpot4: level.LevelTypes.SpotFlags;
        var tr1_var615: Int;
        var tr1_rtFlag0:Bool = false;
        var tr1_rtLimit0:Null<Int> = null;
        var tr1_rtOwner0:Entity = this;
        var hasColl: Bool;
        if (Std.is(inf, en.inter.Door) || Std.is(inf, en.active.EtheralDoorSocle)) {
            if (this._level == null) {
                levelMap14 = null;
            } else {
                levelMap14 = this._level.map;
            }
            var tr1_eCx: Int = inf.cx;
            var tr1_eCy: Int = inf.cy;
            hasColl = levelMap14.hasColl(tr1_eCx, tr1_eCy);
        } else {
            hasColl = false;
        }
        if (hasColl) {
            tr0_var361_2 = this.sightCheckCase(inf.cx - 1, inf.cy, (null : Null<Int>)) || this.sightCheckCase(inf.cx + 1, inf.cy, (null : Null<Int>));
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
                if ((this : Entity)._level == null) {
                    levelMap15 = null;
                } else {
                    levelMap15 = (this : Entity)._level.map;
                }
                var tr1_var37: Bool;
                if (!(cx >= 0 && cx < levelMap15.wid && centerCy >= 0 && centerCy < levelMap15.hei) || levelMap15.hasColl(cx, centerCy) && levelMap15.collisions[cx + centerCy * levelMap15.wid] & 4 == 0) {
                    if (tr1_rtFlag0) {
                        if ((this : Entity)._level == null) {
                            levelMap16 = null;
                        } else {
                            levelMap16 = (this : Entity)._level.map;
                        }
                        if (cx >= 0 && cx < levelMap16.wid && centerCy >= 0 && centerCy < levelMap16.hei) {
                            if (levelMap16.collisions[cx + centerCy * levelMap16.wid] & 8 != 0) {
                                if (levelMap16.hasColl(cx, centerCy + 1)) {
                                    var tr1_rtIndex = centerCy - 1;
                                    tr1_var37 = cx >= 0 && cx < levelMap16.wid && tr1_rtIndex >= 0 && tr1_rtIndex < levelMap16.hei && levelMap16.collisions[cx + (tr1_rtIndex) * levelMap16.wid] & 512 != 0;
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
                    if ((this : Entity)._level == null) {
                        levelMap17 = null;
                    } else {
                        levelMap17 = (this : Entity)._level.map;
                    }
                    var tr1_var217: Int = cast(tr1_rtLimit0, Int);
                    var cellIdx: Int = cx + centerCy * levelMap17.wid;
                    if (cellIdx >= levelMap17.fastSpots.length) {
                        tr1_var40 = false;
                    } else {
                        fastSpot = levelMap17.fastSpots[cellIdx];
                        if (fastSpot != null && (tr1_var217 > 31 ? fastSpot.high : fastSpot.low) & 1 << tr1_var217 != 0) { tr1_var40 = true; } else { tr1_var40 = false; }
                    }
                } else {
                    tr1_var40 = true;
                }
                var tr1_var341: Bool;
                if (tr1_var40) {
                    if ((this : Entity)._level == null) {
                        levelMap18 = null;
                    } else {
                        levelMap18 = (this : Entity)._level.map;
                    }
                    var tr1_var44: Bool;
                    if (!(infCx >= 0 && infCx < levelMap18.wid && infCenterCy >= 0 && infCenterCy < levelMap18.hei) || levelMap18.hasColl(infCx, infCenterCy) && levelMap18.collisions[infCx + infCenterCy * levelMap18.wid] & 4 == 0) {
                        if (tr1_rtFlag0) {
                            if ((this : Entity)._level == null) {
                                levelMap19 = null;
                            } else {
                                levelMap19 = (this : Entity)._level.map;
                            }
                            if (infCx >= 0 && infCx < levelMap19.wid && infCenterCy >= 0 && infCenterCy < levelMap19.hei) {
                                if (levelMap19.collisions[infCx + infCenterCy * levelMap19.wid] & 8 != 0) {
                                    if (levelMap19.hasColl(infCx, infCenterCy + 1)) {
                                        var tr1_rtIndex = infCenterCy - 1;
                                        tr1_var44 = infCx >= 0 && infCx < levelMap19.wid && tr1_rtIndex >= 0 && tr1_rtIndex < levelMap19.hei && levelMap19.collisions[infCx + (tr1_rtIndex) * levelMap19.wid] & 512 != 0;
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
                        if ((this : Entity)._level == null) {
                            levelMap20 = null;
                        } else {
                            levelMap20 = (this : Entity)._level.map;
                        }
                        var tr1_var324: Int = cast(tr1_rtLimit0, Int);
                        var cellIdx: Int = infCx + infCenterCy * levelMap20.wid;
                        if (cellIdx >= levelMap20.fastSpots.length) {
                            tr1_var45 = false;
                        } else {
                            fastSpot2 = levelMap20.fastSpots[cellIdx];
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
                    tr0_var361_2 = false;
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
                                levelMap21 = null;
                            } else {
                                levelMap21 = tr1_rtOwner0._level.map;
                            }
                            var tr1_var58: Bool;
                            if (!(tr1_var49 >= 0 && tr1_var49 < levelMap21.wid && i >= 0 && i < levelMap21.hei) || (tr1_var49 >= 0 && tr1_var49 < levelMap21.wid && i >= 0 && i < levelMap21.hei ? levelMap21.collisions[tr1_var49 + i * levelMap21.wid] & 1 != 0 : true) && levelMap21.collisions[tr1_var49 + i * levelMap21.wid] & 4 == 0) {
                                if (tr1_rtFlag0) {
                                    if (tr1_rtOwner0._level == null) {
                                        levelMap22 = null;
                                    } else {
                                        levelMap22 = tr1_rtOwner0._level.map;
                                    }
                                    if (tr1_var49 >= 0 && tr1_var49 < levelMap22.wid && i >= 0 && i < levelMap22.hei) {
                                        if (levelMap22.collisions[tr1_var49 + i * levelMap22.wid] & 8 != 0) {
                                            if (levelMap22.hasColl(tr1_var49, i + 1)) {
                                                var tr1_rtIndex = i - 1;
                                                tr1_var58 = tr1_var49 >= 0 && tr1_var49 < levelMap22.wid && tr1_rtIndex >= 0 && tr1_rtIndex < levelMap22.hei && levelMap22.collisions[tr1_var49 + (tr1_rtIndex) * levelMap22.wid] & 512 != 0;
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
                                    levelMap23 = null;
                                } else {
                                    levelMap23 = tr1_rtOwner0._level.map;
                                }
                                var tr1_var453: Int = cast(tr1_rtLimit0, Int);
                                var cellIdx: Int = tr1_var49 + i * levelMap23.wid;
                                if (cellIdx >= levelMap23.fastSpots.length) {
                                    tr1_var60 = false;
                                } else {
                                    fastSpot3 = levelMap23.fastSpots[cellIdx];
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
                                levelMap24 = null;
                            } else {
                                levelMap24 = tr1_rtOwner0._level.map;
                            }
                            var tr1_var571: Bool;
                            if (!(i >= 0 && i < levelMap24.wid && tr1_var49 >= 0 && tr1_var49 < levelMap24.hei) || (i >= 0 && i < levelMap24.wid && tr1_var49 >= 0 && tr1_var49 < levelMap24.hei ? levelMap24.collisions[i + tr1_var49 * levelMap24.wid] & 1 != 0 : true) && levelMap24.collisions[i + tr1_var49 * levelMap24.wid] & 4 == 0) {
                                if (tr1_rtFlag0) {
                                    if (tr1_rtOwner0._level == null) {
                                        levelMap25 = null;
                                    } else {
                                        levelMap25 = tr1_rtOwner0._level.map;
                                    }
                                    if (i >= 0 && i < levelMap25.wid && tr1_var49 >= 0 && tr1_var49 < levelMap25.hei) {
                                        if (levelMap25.collisions[i + tr1_var49 * levelMap25.wid] & 8 != 0) {
                                            if (levelMap25.hasColl(i, tr1_var49 + 1)) {
                                                var tr1_rtIndex = tr1_var49 - 1;
                                                tr1_var571 = i >= 0 && i < levelMap25.wid && tr1_rtIndex >= 0 && tr1_rtIndex < levelMap25.hei && levelMap25.collisions[i + (tr1_rtIndex) * levelMap25.wid] & 512 != 0;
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
                                    levelMap26 = null;
                                } else {
                                    levelMap26 = tr1_rtOwner0._level.map;
                                }
                                var tr1_var575: Int = cast(tr1_rtLimit0, Int);
                                var cellIdx: Int = i + tr1_var49 * levelMap26.wid;
                                if (cellIdx >= levelMap26.fastSpots.length) {
                                    tr1_var581 = false;
                                } else {
                                    fastSpot4 = levelMap26.fastSpots[cellIdx];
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
                    tr0_var361_2 = tr1_var361;
                }
            } else {
                var tr1_var598: Int = cx;
                var tr1_var599: Int = centerCy;
                var tr1_var600: Int = infCx;
                var tr1_var601: Int = infCenterCy;
                var tr1_var61: ((Int, Int) -> Bool) = (tr1_rtFlag0 ? this.isPositionEmptyWithoutOneWay : this.isPositionEmpty);
                if (!(tr1_var61(cx, centerCy) && tr1_var61(infCx, infCenterCy))) {
                    tr0_var361_2 = false;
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
                    tr0_var361_2 = tr1_var626;
                }
            }
        }
        if (tr0_var361_2) {
            tool.atk.AttackUtils.createFromMobAndHit(this, inf1.power, null, inf);
        }
        return;
    };
        var inf2: Rows.MobSkillRow = super.getOldSkillInfos("cc2");
        var atk2: tool.skill.OldMobSkill = super.createOldMobSkill(inf2);
        atk2.addFrontRect(inf2.radius, 2.0, inf2.props.x, null, null);
        atk2.dynOnChargeStart = () -> {
        var loop: AnimManager = this.spr.get_anim().play(inf2.chargeAnim, null, null).loop(null);
        if (!loop.destroyed && loop.stack.length > 0) {
            loop.stack[loop.stack.length - 1].speed = cast(inf2.chargeAnimSpd, Float);
        }
        atk2.playChargeSfx(null, null);
        return;
    };
        atk2.dynOnAttackAnim = () -> {
        var play: AnimManager = this.spr.get_anim().play(inf2.execAnim, null, null);
        if (!play.destroyed && play.stack.length > 0) {
            play.stack[play.stack.length - 1].speed = cast(inf2.execAnimSpd, Float);
        }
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
        var flag: Bool;
        var levelMap: LevelMap;
        var tr0_var361_2: Bool;
        var n2: Int;
        var n3: Int;
        var n4: Int;
        var n5: Int;
        var levelMap2: LevelMap;
        var levelMap3: LevelMap;
        var value5: Bool;
        var levelMap4: LevelMap;
        var n6: Int;
        var n7: Int;
        var flag2: Bool;
        var spotFlags4: SpotFlags;
        var n9: Int;
        var levelMap5: LevelMap;
        var levelMap6: LevelMap;
        var flag3: Bool;
        var levelMap7: LevelMap;
        var n10: Int;
        var n11: Int;
        var value: Bool;
        var spotFlags: SpotFlags;
        var n12: Int;
        var flag4: Bool;
        var n13: Int;
        var n14: Int;
        var n15: Int;
        var n16: Int;
        var flag5: Bool;
        var n17: Int;
        var n18: Int;
        var n19: Int;
        var n20: Int;
        var n21: Int;
        var n22: Int;
        var n23: Int;
        var n24: Int;
        var flag6: Bool;
        var n25: Int;
        var levelMap8: LevelMap;
        var wid2: Int;
        var flag7: Bool;
        var wid3: Int;
        var levelMap9: LevelMap;
        var flag8: Bool;
        var levelMap10: LevelMap;
        var n26: Int;
        var wid4: Int;
        var n27: Int;
        var value6: Bool;
        var spotFlags2: SpotFlags;
        var n28: Int;
        var n29: Int;
        var n30: Int;
        var levelMap11: LevelMap;
        var wid5: Int;
        var flag9: Bool;
        var wid6: Int;
        var levelMap12: LevelMap;
        var flag10: Bool;
        var levelMap13: LevelMap;
        var n31: Int;
        var wid7: Int;
        var n32: Int;
        var flag11: Bool;
        var spotFlags3: SpotFlags;
        var n33: Int;
        var n34: Int;
        var n35: Int;
        var n36: Int;
        var n37: Int;
        var n38: Int;
        var fn: ((Int, Int) -> Bool);
        var n39: Int;
        var n40: Int;
        var n41: Int;
        var n42: Int;
        var flag12: Bool;
        var n43: Int;
        var n44: Int;
        var n45: Int;
        var n46: Int;
        var n47: Int;
        var n48: Int;
        var n49: Int;
        var n50: Int;
        var flag13: Bool;
        var n51: Int;
        var n52: Int;
        var n53: Int;
        var n54: Int;
        var this2: Entity = this;
        var levelMap14: level.LevelMap;
        var levelMap15: level.LevelMap;
        var levelMap16: level.LevelMap;
        var levelMap17: level.LevelMap;
        var fastSpot: level.LevelTypes.SpotFlags;
        var levelMap18: level.LevelMap;
        var levelMap19: level.LevelMap;
        var levelMap20: level.LevelMap;
        var fastSpot2: level.LevelTypes.SpotFlags;
        var tr2_var354: Int;
        var levelMap21: level.LevelMap;
        var levelMap22: level.LevelMap;
        var levelMap23: level.LevelMap;
        var fastSpot3: level.LevelTypes.SpotFlags;
        var levelMap24: level.LevelMap;
        var levelMap25: level.LevelMap;
        var levelMap26: level.LevelMap;
        var fastSpot4: level.LevelTypes.SpotFlags;
        var tr2_var615: Int;
        var tr2_rtFlag0:Bool = false;
        var tr2_rtLimit0:Null<Int> = null;
        var tr2_rtOwner0:Entity = this;
        var hasColl: Bool;
        if (Std.is(inf, en.inter.Door) || Std.is(inf, en.active.EtheralDoorSocle)) {
            if (this._level == null) {
                levelMap14 = null;
            } else {
                levelMap14 = this._level.map;
            }
            var tr2_eCx: Int = inf.cx;
            var tr2_eCy: Int = inf.cy;
            hasColl = levelMap14.hasColl(tr2_eCx, tr2_eCy);
        } else {
            hasColl = false;
        }
        if (hasColl) {
            tr0_var361_2 = this.sightCheckCase(inf.cx - 1, inf.cy, (null : Null<Int>)) || this.sightCheckCase(inf.cx + 1, inf.cy, (null : Null<Int>));
        } else {
            var cx: Int = Std.int((this.cx + this.xr) * 24.0 / 24.0);
            var centerCy: Int = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
            var infCx: Int = Std.int((inf.cx + inf.xr) * 24.0 / 24.0);
            var infCenterCy: Int = Std.int(((inf.cy + inf.yr) * 24.0 - inf.hei * 0.5) / 24.0);
            if (tr2_rtLimit0 != null) {
                var tr2_var127: Int = cx;
                var tr2_var29: Int = centerCy;
                var tr2_var30: Int = infCx;
                var tr2_var31: Int = infCenterCy;
                if ((this : Entity)._level == null) {
                    levelMap15 = null;
                } else {
                    levelMap15 = (this : Entity)._level.map;
                }
                var tr2_var37: Bool;
                if (!(cx >= 0 && cx < levelMap15.wid && centerCy >= 0 && centerCy < levelMap15.hei) || levelMap15.hasColl(cx, centerCy) && levelMap15.collisions[cx + centerCy * levelMap15.wid] & 4 == 0) {
                    if (tr2_rtFlag0) {
                        if ((this : Entity)._level == null) {
                            levelMap16 = null;
                        } else {
                            levelMap16 = (this : Entity)._level.map;
                        }
                        if (cx >= 0 && cx < levelMap16.wid && centerCy >= 0 && centerCy < levelMap16.hei) {
                            if (levelMap16.collisions[cx + centerCy * levelMap16.wid] & 8 != 0) {
                                if (levelMap16.hasColl(cx, centerCy + 1)) {
                                    var tr2_rtIndex = centerCy - 1;
                                    tr2_var37 = cx >= 0 && cx < levelMap16.wid && tr2_rtIndex >= 0 && tr2_rtIndex < levelMap16.hei && levelMap16.collisions[cx + (tr2_rtIndex) * levelMap16.wid] & 512 != 0;
                                } else {
                                    tr2_var37 = true;
                                }
                            } else {
                                tr2_var37 = false;
                            }
                        } else {
                            tr2_var37 = false;
                        }
                    } else {
                        tr2_var37 = false;
                    }
                } else {
                    tr2_var37 = true;
                }
                var tr2_var40: Bool;
                if (!tr2_var37) {
                    if ((this : Entity)._level == null) {
                        levelMap17 = null;
                    } else {
                        levelMap17 = (this : Entity)._level.map;
                    }
                    var tr2_var217: Int = cast(tr2_rtLimit0, Int);
                    var cellIdx: Int = cx + centerCy * levelMap17.wid;
                    if (cellIdx >= levelMap17.fastSpots.length) {
                        tr2_var40 = false;
                    } else {
                        fastSpot = levelMap17.fastSpots[cellIdx];
                        if (fastSpot != null && (tr2_var217 > 31 ? fastSpot.high : fastSpot.low) & 1 << tr2_var217 != 0) { tr2_var40 = true; } else { tr2_var40 = false; }
                    }
                } else {
                    tr2_var40 = true;
                }
                var tr2_var341: Bool;
                if (tr2_var40) {
                    if ((this : Entity)._level == null) {
                        levelMap18 = null;
                    } else {
                        levelMap18 = (this : Entity)._level.map;
                    }
                    var tr2_var44: Bool;
                    if (!(infCx >= 0 && infCx < levelMap18.wid && infCenterCy >= 0 && infCenterCy < levelMap18.hei) || levelMap18.hasColl(infCx, infCenterCy) && levelMap18.collisions[infCx + infCenterCy * levelMap18.wid] & 4 == 0) {
                        if (tr2_rtFlag0) {
                            if ((this : Entity)._level == null) {
                                levelMap19 = null;
                            } else {
                                levelMap19 = (this : Entity)._level.map;
                            }
                            if (infCx >= 0 && infCx < levelMap19.wid && infCenterCy >= 0 && infCenterCy < levelMap19.hei) {
                                if (levelMap19.collisions[infCx + infCenterCy * levelMap19.wid] & 8 != 0) {
                                    if (levelMap19.hasColl(infCx, infCenterCy + 1)) {
                                        var tr2_rtIndex = infCenterCy - 1;
                                        tr2_var44 = infCx >= 0 && infCx < levelMap19.wid && tr2_rtIndex >= 0 && tr2_rtIndex < levelMap19.hei && levelMap19.collisions[infCx + (tr2_rtIndex) * levelMap19.wid] & 512 != 0;
                                    } else {
                                        tr2_var44 = true;
                                    }
                                } else {
                                    tr2_var44 = false;
                                }
                            } else {
                                tr2_var44 = false;
                            }
                        } else {
                            tr2_var44 = false;
                        }
                    } else {
                        tr2_var44 = true;
                    }
                    var tr2_var45: Bool;
                    if (!tr2_var44) {
                        if ((this : Entity)._level == null) {
                            levelMap20 = null;
                        } else {
                            levelMap20 = (this : Entity)._level.map;
                        }
                        var tr2_var324: Int = cast(tr2_rtLimit0, Int);
                        var cellIdx: Int = infCx + infCenterCy * levelMap20.wid;
                        if (cellIdx >= levelMap20.fastSpots.length) {
                            tr2_var45 = false;
                        } else {
                            fastSpot2 = levelMap20.fastSpots[cellIdx];
                            if (fastSpot2 != null && (tr2_var324 > 31 ? fastSpot2.high : fastSpot2.low) & 1 << tr2_var324 != 0) { tr2_var45 = true; } else { tr2_var45 = false; }
                        }
                    } else {
                        tr2_var45 = true;
                    }
                    tr2_var341 = !tr2_var45;
                } else {
                    tr2_var341 = true;
                }
                if (tr2_var341) {
                    tr0_var361_2 = false;
                } else {
                    var diff: Int = infCenterCy - centerCy;
                    var diff2: Int = infCx - cx;
                    var absDiff: Int = (diff < 0 ? -diff : diff);
                    var absDiff2: Int = (diff2 < 0 ? -diff2 : diff2);
                    var tr2_var350: Bool = absDiff > absDiff2;
                    if (tr2_var350) {
                        tr2_var127 = centerCy;
                        tr2_var29 = cx;
                        tr2_var30 = infCenterCy;
                        tr2_var31 = infCx;
                    }
                    if (tr2_var30 < tr2_var127) {
                        var tr2_var351: Int = tr2_var127;
                        tr2_var127 = tr2_var30;
                        tr2_var30 = tr2_var351;
                        var tr2_var352: Int = tr2_var29;
                        tr2_var29 = tr2_var31;
                        tr2_var31 = tr2_var352;
                    }
                    var diff3: Int = tr2_var30 - tr2_var127;
                    var diff4: Int = tr2_var31 - tr2_var29;
                    var absDiff3: Int = (diff4 < 0 ? -diff4 : diff4);
                    var absDiff4: Int = Math.floor(absDiff3);
                    var tr2_var360: Int = Math.floor(diff3 / 2.0);
                    var tr2_var49: Int = tr2_var29;
                    var tr2_var50: Int = (tr2_var29 < tr2_var31 ? 1 : -1);
                    var tr2_var361: Bool = true;
                    if (tr2_var350) {
                        for (i in tr2_var127...(tr2_var30 + 1)) {
                            if (tr2_rtOwner0._level == null) {
                                levelMap21 = null;
                            } else {
                                levelMap21 = tr2_rtOwner0._level.map;
                            }
                            var tr2_var58: Bool;
                            if (!(tr2_var49 >= 0 && tr2_var49 < levelMap21.wid && i >= 0 && i < levelMap21.hei) || (tr2_var49 >= 0 && tr2_var49 < levelMap21.wid && i >= 0 && i < levelMap21.hei ? levelMap21.collisions[tr2_var49 + i * levelMap21.wid] & 1 != 0 : true) && levelMap21.collisions[tr2_var49 + i * levelMap21.wid] & 4 == 0) {
                                if (tr2_rtFlag0) {
                                    if (tr2_rtOwner0._level == null) {
                                        levelMap22 = null;
                                    } else {
                                        levelMap22 = tr2_rtOwner0._level.map;
                                    }
                                    if (tr2_var49 >= 0 && tr2_var49 < levelMap22.wid && i >= 0 && i < levelMap22.hei) {
                                        if (levelMap22.collisions[tr2_var49 + i * levelMap22.wid] & 8 != 0) {
                                            if (levelMap22.hasColl(tr2_var49, i + 1)) {
                                                var tr2_rtIndex = i - 1;
                                                tr2_var58 = tr2_var49 >= 0 && tr2_var49 < levelMap22.wid && tr2_rtIndex >= 0 && tr2_rtIndex < levelMap22.hei && levelMap22.collisions[tr2_var49 + (tr2_rtIndex) * levelMap22.wid] & 512 != 0;
                                            } else {
                                                tr2_var58 = true;
                                            }
                                        } else {
                                            tr2_var58 = false;
                                        }
                                    } else {
                                        tr2_var58 = false;
                                    }
                                } else {
                                    tr2_var58 = false;
                                }
                            } else {
                                tr2_var58 = true;
                            }
                            var tr2_var60: Bool;
                            if (!tr2_var58) {
                                if (tr2_rtOwner0._level == null) {
                                    levelMap23 = null;
                                } else {
                                    levelMap23 = tr2_rtOwner0._level.map;
                                }
                                var tr2_var453: Int = cast(tr2_rtLimit0, Int);
                                var cellIdx: Int = tr2_var49 + i * levelMap23.wid;
                                if (cellIdx >= levelMap23.fastSpots.length) {
                                    tr2_var60 = false;
                                } else {
                                    fastSpot3 = levelMap23.fastSpots[cellIdx];
                                    if (fastSpot3 != null && (tr2_var453 > 31 ? fastSpot3.high : fastSpot3.low) & 1 << tr2_var453 != 0) { tr2_var60 = true; } else { tr2_var60 = false; }
                                }
                            } else {
                                tr2_var60 = true;
                            }
                            if (!tr2_var60) {
                                tr2_var361 = false;
                                break;
                            }
                            var diff: Int = tr2_var360 - absDiff4;
                            tr2_var360 = diff;
                            if (diff < 0) {
                                tr2_var49 += tr2_var50;
                                tr2_var360 += diff3;
                            }
                        }
                    } else {
                        for (i in tr2_var127...(tr2_var30 + 1)) {
                            if (tr2_rtOwner0._level == null) {
                                levelMap24 = null;
                            } else {
                                levelMap24 = tr2_rtOwner0._level.map;
                            }
                            var tr2_var571: Bool;
                            if (!(i >= 0 && i < levelMap24.wid && tr2_var49 >= 0 && tr2_var49 < levelMap24.hei) || (i >= 0 && i < levelMap24.wid && tr2_var49 >= 0 && tr2_var49 < levelMap24.hei ? levelMap24.collisions[i + tr2_var49 * levelMap24.wid] & 1 != 0 : true) && levelMap24.collisions[i + tr2_var49 * levelMap24.wid] & 4 == 0) {
                                if (tr2_rtFlag0) {
                                    if (tr2_rtOwner0._level == null) {
                                        levelMap25 = null;
                                    } else {
                                        levelMap25 = tr2_rtOwner0._level.map;
                                    }
                                    if (i >= 0 && i < levelMap25.wid && tr2_var49 >= 0 && tr2_var49 < levelMap25.hei) {
                                        if (levelMap25.collisions[i + tr2_var49 * levelMap25.wid] & 8 != 0) {
                                            if (levelMap25.hasColl(i, tr2_var49 + 1)) {
                                                var tr2_rtIndex = tr2_var49 - 1;
                                                tr2_var571 = i >= 0 && i < levelMap25.wid && tr2_rtIndex >= 0 && tr2_rtIndex < levelMap25.hei && levelMap25.collisions[i + (tr2_rtIndex) * levelMap25.wid] & 512 != 0;
                                            } else {
                                                tr2_var571 = true;
                                            }
                                        } else {
                                            tr2_var571 = false;
                                        }
                                    } else {
                                        tr2_var571 = false;
                                    }
                                } else {
                                    tr2_var571 = false;
                                }
                            } else {
                                tr2_var571 = true;
                            }
                            var tr2_var581: Bool;
                            if (!tr2_var571) {
                                if (tr2_rtOwner0._level == null) {
                                    levelMap26 = null;
                                } else {
                                    levelMap26 = tr2_rtOwner0._level.map;
                                }
                                var tr2_var575: Int = cast(tr2_rtLimit0, Int);
                                var cellIdx: Int = i + tr2_var49 * levelMap26.wid;
                                if (cellIdx >= levelMap26.fastSpots.length) {
                                    tr2_var581 = false;
                                } else {
                                    fastSpot4 = levelMap26.fastSpots[cellIdx];
                                    if (fastSpot4 != null && (tr2_var575 > 31 ? fastSpot4.high : fastSpot4.low) & 1 << tr2_var575 != 0) { tr2_var581 = true; } else { tr2_var581 = false; }
                                }
                            } else {
                                tr2_var581 = true;
                            }
                            if (!tr2_var581) {
                                tr2_var361 = false;
                                break;
                            }
                            var diff: Int = tr2_var360 - absDiff4;
                            tr2_var360 = diff;
                            if (diff < 0) {
                                tr2_var49 += tr2_var50;
                                tr2_var360 += diff3;
                            }
                        }
                    }
                    tr0_var361_2 = tr2_var361;
                }
            } else {
                var tr2_var598: Int = cx;
                var tr2_var599: Int = centerCy;
                var tr2_var600: Int = infCx;
                var tr2_var601: Int = infCenterCy;
                var tr2_var61: ((Int, Int) -> Bool) = (tr2_rtFlag0 ? this.isPositionEmptyWithoutOneWay : this.isPositionEmpty);
                if (!(tr2_var61(cx, centerCy) && tr2_var61(infCx, infCenterCy))) {
                    tr0_var361_2 = false;
                } else {
                    var diff: Int = infCenterCy - centerCy;
                    var diff2: Int = infCx - cx;
                    var absDiff: Int = (diff < 0 ? -diff : diff);
                    var absDiff2: Int = (diff2 < 0 ? -diff2 : diff2);
                    var tr2_var611: Bool = absDiff > absDiff2;
                    if (tr2_var611) {
                        tr2_var598 = centerCy;
                        tr2_var599 = cx;
                        tr2_var600 = infCenterCy;
                        tr2_var601 = infCx;
                    }
                    if (tr2_var600 < tr2_var598) {
                        var tr2_var612: Int = tr2_var598;
                        tr2_var598 = tr2_var600;
                        tr2_var600 = tr2_var612;
                        var tr2_var613: Int = tr2_var599;
                        tr2_var599 = tr2_var601;
                        tr2_var601 = tr2_var613;
                    }
                    var diff3: Int = tr2_var600 - tr2_var598;
                    var diff4: Int = tr2_var601 - tr2_var599;
                    var absDiff3: Int = (diff4 < 0 ? -diff4 : diff4);
                    var absDiff4: Int = Math.floor(absDiff3);
                    var tr2_var623: Int = Math.floor(diff3 / 2.0);
                    var tr2_var624: Int = tr2_var599;
                    var tr2_var625: Int = (tr2_var599 < tr2_var601 ? 1 : -1);
                    var tr2_var626: Bool = true;
                    if (tr2_var611) {
                        for (i in tr2_var598...(tr2_var600 + 1)) {
                            if (!tr2_var61(tr2_var624, i)) {
                                tr2_var626 = false;
                                break;
                            }
                            var diff: Int = tr2_var623 - absDiff4;
                            tr2_var623 = diff;
                            if (diff < 0) {
                                tr2_var624 += tr2_var625;
                                tr2_var623 += diff3;
                            }
                        }
                    } else {
                        for (i in tr2_var598...(tr2_var600 + 1)) {
                            if (!tr2_var61(i, tr2_var624)) {
                                tr2_var626 = false;
                                break;
                            }
                            var diff: Int = tr2_var623 - absDiff4;
                            tr2_var623 = diff;
                            if (diff < 0) {
                                tr2_var624 += tr2_var625;
                                tr2_var623 += diff3;
                            }
                        }
                    }
                    tr0_var361_2 = tr2_var626;
                }
            }
        }
        if (tr0_var361_2) {
            tool.atk.AttackUtils.createFromMobAndHit(this, inf2.power, null, inf);
        }
        return;
    };
        var inf3: Rows.MobSkillRow = super.getOldSkillInfos("cc3");
        var atk3: tool.skill.OldMobSkill = super.createOldMobSkill(inf3);
        atk3.addFrontRect(inf3.radius, 2.0, inf3.props.x, null, null);
        atk3.dynOnChargeStart = () -> {
        if (!this.moveBlocked()) {
            this.lookAt(this.aTarget);
        }
        var loop: AnimManager = this.spr.get_anim().play(inf3.chargeAnim, null, null).loop(null);
        if (!loop.destroyed && loop.stack.length > 0) {
            loop.stack[loop.stack.length - 1].speed = cast(inf3.chargeAnimSpd, Float);
        }
        atk3.playChargeSfx(null, null);
        return;
    };
        atk3.dynOnAttackAnim = () -> {
        var play: AnimManager = this.spr.get_anim().play(inf3.execAnim, null, null);
        if (!play.destroyed && play.stack.length > 0) {
            play.stack[play.stack.length - 1].speed = cast(inf3.execAnimSpd, Float);
        }
        play.stopOnLastFrame();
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
        var flag: Bool;
        var levelMap: LevelMap;
        var tr0_var361_2: Bool;
        var n2: Int;
        var n3: Int;
        var n4: Int;
        var n5: Int;
        var levelMap2: LevelMap;
        var levelMap3: LevelMap;
        var value5: Bool;
        var levelMap4: LevelMap;
        var n6: Int;
        var n7: Int;
        var flag2: Bool;
        var spotFlags4: SpotFlags;
        var n9: Int;
        var levelMap5: LevelMap;
        var levelMap6: LevelMap;
        var flag3: Bool;
        var levelMap7: LevelMap;
        var n10: Int;
        var n11: Int;
        var value: Bool;
        var spotFlags: SpotFlags;
        var n12: Int;
        var flag4: Bool;
        var n13: Int;
        var n14: Int;
        var n15: Int;
        var n16: Int;
        var flag5: Bool;
        var n17: Int;
        var n18: Int;
        var n19: Int;
        var n20: Int;
        var n21: Int;
        var n22: Int;
        var n23: Int;
        var n24: Int;
        var flag6: Bool;
        var n25: Int;
        var levelMap8: LevelMap;
        var wid2: Int;
        var flag7: Bool;
        var wid3: Int;
        var levelMap9: LevelMap;
        var flag8: Bool;
        var levelMap10: LevelMap;
        var n26: Int;
        var wid4: Int;
        var n27: Int;
        var value6: Bool;
        var spotFlags2: SpotFlags;
        var n28: Int;
        var n29: Int;
        var n30: Int;
        var levelMap11: LevelMap;
        var wid5: Int;
        var flag9: Bool;
        var wid6: Int;
        var levelMap12: LevelMap;
        var flag10: Bool;
        var levelMap13: LevelMap;
        var n31: Int;
        var wid7: Int;
        var n32: Int;
        var flag11: Bool;
        var spotFlags3: SpotFlags;
        var n33: Int;
        var n34: Int;
        var n35: Int;
        var n36: Int;
        var n37: Int;
        var n38: Int;
        var fn: ((Int, Int) -> Bool);
        var n39: Int;
        var n40: Int;
        var n41: Int;
        var n42: Int;
        var flag12: Bool;
        var n43: Int;
        var n44: Int;
        var n45: Int;
        var n46: Int;
        var n47: Int;
        var n48: Int;
        var n49: Int;
        var n50: Int;
        var flag13: Bool;
        var n51: Int;
        var n52: Int;
        var n53: Int;
        var n54: Int;
        var this2: Entity = this;
        var levelMap14: level.LevelMap;
        var levelMap15: level.LevelMap;
        var levelMap16: level.LevelMap;
        var levelMap17: level.LevelMap;
        var fastSpot: level.LevelTypes.SpotFlags;
        var levelMap18: level.LevelMap;
        var levelMap19: level.LevelMap;
        var levelMap20: level.LevelMap;
        var fastSpot2: level.LevelTypes.SpotFlags;
        var tr3_var354: Int;
        var levelMap21: level.LevelMap;
        var levelMap22: level.LevelMap;
        var levelMap23: level.LevelMap;
        var fastSpot3: level.LevelTypes.SpotFlags;
        var levelMap24: level.LevelMap;
        var levelMap25: level.LevelMap;
        var levelMap26: level.LevelMap;
        var fastSpot4: level.LevelTypes.SpotFlags;
        var tr3_var615: Int;
        var tr3_rtFlag0:Bool = false;
        var tr3_rtLimit0:Null<Int> = null;
        var tr3_rtOwner0:Entity = this;
        var hasColl: Bool;
        if (Std.is(inf, en.inter.Door) || Std.is(inf, en.active.EtheralDoorSocle)) {
            if (this._level == null) {
                levelMap14 = null;
            } else {
                levelMap14 = this._level.map;
            }
            var tr3_eCx: Int = inf.cx;
            var tr3_eCy: Int = inf.cy;
            hasColl = levelMap14.hasColl(tr3_eCx, tr3_eCy);
        } else {
            hasColl = false;
        }
        if (hasColl) {
            tr0_var361_2 = this.sightCheckCase(inf.cx - 1, inf.cy, (null : Null<Int>)) || this.sightCheckCase(inf.cx + 1, inf.cy, (null : Null<Int>));
        } else {
            var cx: Int = Std.int((this.cx + this.xr) * 24.0 / 24.0);
            var centerCy: Int = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
            var infCx: Int = Std.int((inf.cx + inf.xr) * 24.0 / 24.0);
            var infCenterCy: Int = Std.int(((inf.cy + inf.yr) * 24.0 - inf.hei * 0.5) / 24.0);
            if (tr3_rtLimit0 != null) {
                var tr3_var127: Int = cx;
                var tr3_var29: Int = centerCy;
                var tr3_var30: Int = infCx;
                var tr3_var31: Int = infCenterCy;
                if ((this : Entity)._level == null) {
                    levelMap15 = null;
                } else {
                    levelMap15 = (this : Entity)._level.map;
                }
                var tr3_var37: Bool;
                if (!(cx >= 0 && cx < levelMap15.wid && centerCy >= 0 && centerCy < levelMap15.hei) || levelMap15.hasColl(cx, centerCy) && levelMap15.collisions[cx + centerCy * levelMap15.wid] & 4 == 0) {
                    if (tr3_rtFlag0) {
                        if ((this : Entity)._level == null) {
                            levelMap16 = null;
                        } else {
                            levelMap16 = (this : Entity)._level.map;
                        }
                        if (cx >= 0 && cx < levelMap16.wid && centerCy >= 0 && centerCy < levelMap16.hei) {
                            if (levelMap16.collisions[cx + centerCy * levelMap16.wid] & 8 != 0) {
                                if (levelMap16.hasColl(cx, centerCy + 1)) {
                                    var tr3_rtIndex = centerCy - 1;
                                    tr3_var37 = cx >= 0 && cx < levelMap16.wid && tr3_rtIndex >= 0 && tr3_rtIndex < levelMap16.hei && levelMap16.collisions[cx + (tr3_rtIndex) * levelMap16.wid] & 512 != 0;
                                } else {
                                    tr3_var37 = true;
                                }
                            } else {
                                tr3_var37 = false;
                            }
                        } else {
                            tr3_var37 = false;
                        }
                    } else {
                        tr3_var37 = false;
                    }
                } else {
                    tr3_var37 = true;
                }
                var tr3_var40: Bool;
                if (!tr3_var37) {
                    if ((this : Entity)._level == null) {
                        levelMap17 = null;
                    } else {
                        levelMap17 = (this : Entity)._level.map;
                    }
                    var tr3_var217: Int = cast(tr3_rtLimit0, Int);
                    var cellIdx: Int = cx + centerCy * levelMap17.wid;
                    if (cellIdx >= levelMap17.fastSpots.length) {
                        tr3_var40 = false;
                    } else {
                        fastSpot = levelMap17.fastSpots[cellIdx];
                        if (fastSpot != null && (tr3_var217 > 31 ? fastSpot.high : fastSpot.low) & 1 << tr3_var217 != 0) { tr3_var40 = true; } else { tr3_var40 = false; }
                    }
                } else {
                    tr3_var40 = true;
                }
                var tr3_var341: Bool;
                if (tr3_var40) {
                    if ((this : Entity)._level == null) {
                        levelMap18 = null;
                    } else {
                        levelMap18 = (this : Entity)._level.map;
                    }
                    var tr3_var44: Bool;
                    if (!(infCx >= 0 && infCx < levelMap18.wid && infCenterCy >= 0 && infCenterCy < levelMap18.hei) || levelMap18.hasColl(infCx, infCenterCy) && levelMap18.collisions[infCx + infCenterCy * levelMap18.wid] & 4 == 0) {
                        if (tr3_rtFlag0) {
                            if ((this : Entity)._level == null) {
                                levelMap19 = null;
                            } else {
                                levelMap19 = (this : Entity)._level.map;
                            }
                            if (infCx >= 0 && infCx < levelMap19.wid && infCenterCy >= 0 && infCenterCy < levelMap19.hei) {
                                if (levelMap19.collisions[infCx + infCenterCy * levelMap19.wid] & 8 != 0) {
                                    if (levelMap19.hasColl(infCx, infCenterCy + 1)) {
                                        var tr3_rtIndex = infCenterCy - 1;
                                        tr3_var44 = infCx >= 0 && infCx < levelMap19.wid && tr3_rtIndex >= 0 && tr3_rtIndex < levelMap19.hei && levelMap19.collisions[infCx + (tr3_rtIndex) * levelMap19.wid] & 512 != 0;
                                    } else {
                                        tr3_var44 = true;
                                    }
                                } else {
                                    tr3_var44 = false;
                                }
                            } else {
                                tr3_var44 = false;
                            }
                        } else {
                            tr3_var44 = false;
                        }
                    } else {
                        tr3_var44 = true;
                    }
                    var tr3_var45: Bool;
                    if (!tr3_var44) {
                        if ((this : Entity)._level == null) {
                            levelMap20 = null;
                        } else {
                            levelMap20 = (this : Entity)._level.map;
                        }
                        var tr3_var324: Int = cast(tr3_rtLimit0, Int);
                        var cellIdx: Int = infCx + infCenterCy * levelMap20.wid;
                        if (cellIdx >= levelMap20.fastSpots.length) {
                            tr3_var45 = false;
                        } else {
                            fastSpot2 = levelMap20.fastSpots[cellIdx];
                            if (fastSpot2 != null && (tr3_var324 > 31 ? fastSpot2.high : fastSpot2.low) & 1 << tr3_var324 != 0) { tr3_var45 = true; } else { tr3_var45 = false; }
                        }
                    } else {
                        tr3_var45 = true;
                    }
                    tr3_var341 = !tr3_var45;
                } else {
                    tr3_var341 = true;
                }
                if (tr3_var341) {
                    tr0_var361_2 = false;
                } else {
                    var diff: Int = infCenterCy - centerCy;
                    var diff2: Int = infCx - cx;
                    var absDiff: Int = (diff < 0 ? -diff : diff);
                    var absDiff2: Int = (diff2 < 0 ? -diff2 : diff2);
                    var tr3_var350: Bool = absDiff > absDiff2;
                    if (tr3_var350) {
                        tr3_var127 = centerCy;
                        tr3_var29 = cx;
                        tr3_var30 = infCenterCy;
                        tr3_var31 = infCx;
                    }
                    if (tr3_var30 < tr3_var127) {
                        var tr3_var351: Int = tr3_var127;
                        tr3_var127 = tr3_var30;
                        tr3_var30 = tr3_var351;
                        var tr3_var352: Int = tr3_var29;
                        tr3_var29 = tr3_var31;
                        tr3_var31 = tr3_var352;
                    }
                    var diff3: Int = tr3_var30 - tr3_var127;
                    var diff4: Int = tr3_var31 - tr3_var29;
                    var absDiff3: Int = (diff4 < 0 ? -diff4 : diff4);
                    var absDiff4: Int = Math.floor(absDiff3);
                    var tr3_var360: Int = Math.floor(diff3 / 2.0);
                    var tr3_var49: Int = tr3_var29;
                    var tr3_var50: Int = (tr3_var29 < tr3_var31 ? 1 : -1);
                    var tr3_var361: Bool = true;
                    if (tr3_var350) {
                        for (i in tr3_var127...(tr3_var30 + 1)) {
                            if (tr3_rtOwner0._level == null) {
                                levelMap21 = null;
                            } else {
                                levelMap21 = tr3_rtOwner0._level.map;
                            }
                            var tr3_var58: Bool;
                            if (!(tr3_var49 >= 0 && tr3_var49 < levelMap21.wid && i >= 0 && i < levelMap21.hei) || (tr3_var49 >= 0 && tr3_var49 < levelMap21.wid && i >= 0 && i < levelMap21.hei ? levelMap21.collisions[tr3_var49 + i * levelMap21.wid] & 1 != 0 : true) && levelMap21.collisions[tr3_var49 + i * levelMap21.wid] & 4 == 0) {
                                if (tr3_rtFlag0) {
                                    if (tr3_rtOwner0._level == null) {
                                        levelMap22 = null;
                                    } else {
                                        levelMap22 = tr3_rtOwner0._level.map;
                                    }
                                    if (tr3_var49 >= 0 && tr3_var49 < levelMap22.wid && i >= 0 && i < levelMap22.hei) {
                                        if (levelMap22.collisions[tr3_var49 + i * levelMap22.wid] & 8 != 0) {
                                            if (levelMap22.hasColl(tr3_var49, i + 1)) {
                                                var tr3_rtIndex = i - 1;
                                                tr3_var58 = tr3_var49 >= 0 && tr3_var49 < levelMap22.wid && tr3_rtIndex >= 0 && tr3_rtIndex < levelMap22.hei && levelMap22.collisions[tr3_var49 + (tr3_rtIndex) * levelMap22.wid] & 512 != 0;
                                            } else {
                                                tr3_var58 = true;
                                            }
                                        } else {
                                            tr3_var58 = false;
                                        }
                                    } else {
                                        tr3_var58 = false;
                                    }
                                } else {
                                    tr3_var58 = false;
                                }
                            } else {
                                tr3_var58 = true;
                            }
                            var tr3_var60: Bool;
                            if (!tr3_var58) {
                                if (tr3_rtOwner0._level == null) {
                                    levelMap23 = null;
                                } else {
                                    levelMap23 = tr3_rtOwner0._level.map;
                                }
                                var tr3_var453: Int = cast(tr3_rtLimit0, Int);
                                var cellIdx: Int = tr3_var49 + i * levelMap23.wid;
                                if (cellIdx >= levelMap23.fastSpots.length) {
                                    tr3_var60 = false;
                                } else {
                                    fastSpot3 = levelMap23.fastSpots[cellIdx];
                                    if (fastSpot3 != null && (tr3_var453 > 31 ? fastSpot3.high : fastSpot3.low) & 1 << tr3_var453 != 0) { tr3_var60 = true; } else { tr3_var60 = false; }
                                }
                            } else {
                                tr3_var60 = true;
                            }
                            if (!tr3_var60) {
                                tr3_var361 = false;
                                break;
                            }
                            var diff: Int = tr3_var360 - absDiff4;
                            tr3_var360 = diff;
                            if (diff < 0) {
                                tr3_var49 += tr3_var50;
                                tr3_var360 += diff3;
                            }
                        }
                    } else {
                        for (i in tr3_var127...(tr3_var30 + 1)) {
                            if (tr3_rtOwner0._level == null) {
                                levelMap24 = null;
                            } else {
                                levelMap24 = tr3_rtOwner0._level.map;
                            }
                            var tr3_var571: Bool;
                            if (!(i >= 0 && i < levelMap24.wid && tr3_var49 >= 0 && tr3_var49 < levelMap24.hei) || (i >= 0 && i < levelMap24.wid && tr3_var49 >= 0 && tr3_var49 < levelMap24.hei ? levelMap24.collisions[i + tr3_var49 * levelMap24.wid] & 1 != 0 : true) && levelMap24.collisions[i + tr3_var49 * levelMap24.wid] & 4 == 0) {
                                if (tr3_rtFlag0) {
                                    if (tr3_rtOwner0._level == null) {
                                        levelMap25 = null;
                                    } else {
                                        levelMap25 = tr3_rtOwner0._level.map;
                                    }
                                    if (i >= 0 && i < levelMap25.wid && tr3_var49 >= 0 && tr3_var49 < levelMap25.hei) {
                                        if (levelMap25.collisions[i + tr3_var49 * levelMap25.wid] & 8 != 0) {
                                            if (levelMap25.hasColl(i, tr3_var49 + 1)) {
                                                var tr3_rtIndex = tr3_var49 - 1;
                                                tr3_var571 = i >= 0 && i < levelMap25.wid && tr3_rtIndex >= 0 && tr3_rtIndex < levelMap25.hei && levelMap25.collisions[i + (tr3_rtIndex) * levelMap25.wid] & 512 != 0;
                                            } else {
                                                tr3_var571 = true;
                                            }
                                        } else {
                                            tr3_var571 = false;
                                        }
                                    } else {
                                        tr3_var571 = false;
                                    }
                                } else {
                                    tr3_var571 = false;
                                }
                            } else {
                                tr3_var571 = true;
                            }
                            var tr3_var581: Bool;
                            if (!tr3_var571) {
                                if (tr3_rtOwner0._level == null) {
                                    levelMap26 = null;
                                } else {
                                    levelMap26 = tr3_rtOwner0._level.map;
                                }
                                var tr3_var575: Int = cast(tr3_rtLimit0, Int);
                                var cellIdx: Int = i + tr3_var49 * levelMap26.wid;
                                if (cellIdx >= levelMap26.fastSpots.length) {
                                    tr3_var581 = false;
                                } else {
                                    fastSpot4 = levelMap26.fastSpots[cellIdx];
                                    if (fastSpot4 != null && (tr3_var575 > 31 ? fastSpot4.high : fastSpot4.low) & 1 << tr3_var575 != 0) { tr3_var581 = true; } else { tr3_var581 = false; }
                                }
                            } else {
                                tr3_var581 = true;
                            }
                            if (!tr3_var581) {
                                tr3_var361 = false;
                                break;
                            }
                            var diff: Int = tr3_var360 - absDiff4;
                            tr3_var360 = diff;
                            if (diff < 0) {
                                tr3_var49 += tr3_var50;
                                tr3_var360 += diff3;
                            }
                        }
                    }
                    tr0_var361_2 = tr3_var361;
                }
            } else {
                var tr3_var598: Int = cx;
                var tr3_var599: Int = centerCy;
                var tr3_var600: Int = infCx;
                var tr3_var601: Int = infCenterCy;
                var tr3_var61: ((Int, Int) -> Bool) = (tr3_rtFlag0 ? this.isPositionEmptyWithoutOneWay : this.isPositionEmpty);
                if (!(tr3_var61(cx, centerCy) && tr3_var61(infCx, infCenterCy))) {
                    tr0_var361_2 = false;
                } else {
                    var diff: Int = infCenterCy - centerCy;
                    var diff2: Int = infCx - cx;
                    var absDiff: Int = (diff < 0 ? -diff : diff);
                    var absDiff2: Int = (diff2 < 0 ? -diff2 : diff2);
                    var tr3_var611: Bool = absDiff > absDiff2;
                    if (tr3_var611) {
                        tr3_var598 = centerCy;
                        tr3_var599 = cx;
                        tr3_var600 = infCenterCy;
                        tr3_var601 = infCx;
                    }
                    if (tr3_var600 < tr3_var598) {
                        var tr3_var612: Int = tr3_var598;
                        tr3_var598 = tr3_var600;
                        tr3_var600 = tr3_var612;
                        var tr3_var613: Int = tr3_var599;
                        tr3_var599 = tr3_var601;
                        tr3_var601 = tr3_var613;
                    }
                    var diff3: Int = tr3_var600 - tr3_var598;
                    var diff4: Int = tr3_var601 - tr3_var599;
                    var absDiff3: Int = (diff4 < 0 ? -diff4 : diff4);
                    var absDiff4: Int = Math.floor(absDiff3);
                    var tr3_var623: Int = Math.floor(diff3 / 2.0);
                    var tr3_var624: Int = tr3_var599;
                    var tr3_var625: Int = (tr3_var599 < tr3_var601 ? 1 : -1);
                    var tr3_var626: Bool = true;
                    if (tr3_var611) {
                        for (i in tr3_var598...(tr3_var600 + 1)) {
                            if (!tr3_var61(tr3_var624, i)) {
                                tr3_var626 = false;
                                break;
                            }
                            var diff: Int = tr3_var623 - absDiff4;
                            tr3_var623 = diff;
                            if (diff < 0) {
                                tr3_var624 += tr3_var625;
                                tr3_var623 += diff3;
                            }
                        }
                    } else {
                        for (i in tr3_var598...(tr3_var600 + 1)) {
                            if (!tr3_var61(i, tr3_var624)) {
                                tr3_var626 = false;
                                break;
                            }
                            var diff: Int = tr3_var623 - absDiff4;
                            tr3_var623 = diff;
                            if (diff < 0) {
                                tr3_var624 += tr3_var625;
                                tr3_var623 += diff3;
                            }
                        }
                    }
                    tr0_var361_2 = tr3_var626;
                }
            }
        }
        if (tr0_var361_2) {
            tool.atk.AttackUtils.createFromMobAndHit(this, inf3.power, null, inf);
        }
        return;
    };
        var inf4: Rows.MobSkillRow = super.getOldSkillInfos("jump");
        var atk4: tool.skill.OldMobSkill = super.createOldMobSkill(inf4);
        atk4.addFrontRect(cast(inf4.props.distance, Float), 3.0, cast 3, null, null);
        atk4.canUseOn = (e) -> this.get_pf() != null && e.get_pf() == this.get_pf();
        atk4.dynOnExecute = (inf) -> {
        this.resetQueuedOldSkill();
        var play: AnimManager = this.spr.get_anim().play(inf4.execAnim, null, null);
        if (!play.destroyed && play.stack.length > 0) {
            play.stack[play.stack.length - 1].speed = cast(inf4.execAnimSpd, Float);
        }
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
        var loop: AnimManager = this.spr.get_anim().play(inf4.chargeAnim, null, null).loop(null);
        if (!loop.destroyed && loop.stack.length > 0) {
            loop.stack[loop.stack.length - 1].speed = cast(inf4.chargeAnimSpd, Float);
        }
        return;
    };
        this.jumpHit = new tool.Area(38.400000000000006, cast 72);
        this.jumpHit.setRelativePos(this, this.jumpHit.widPx / 24.0 * 24.0 * 0.5, 0.0);
        var inf5: Rows.MobSkillRow = super.getOldSkillInfos("swap");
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
            var dir: Int = (-(aTarget == null ? this.dir : ((this.cx + this.xr : Float) * 24.0 > (aTarget.cx + aTarget.xr) * 24.0 ? -1 : 1)) >= 0 ? 1 : -1);
            if (this.onDirChange != null && this.dir != dir) {
                this.onDirChange(dir);
            }
            @:bypassAccessor this.dir = dir;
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
                var levelMap: LevelMap = (hero2._level == null ? null : hero2._level.map);
                if (levelMap != null) {
                    var levelMap2: LevelMap = (hero2._level == null ? null : hero2._level.map);
                    var belowHeroCy: Int;
                    belowHeroCy = hero2.cy + 1;
                    if (levelMap2.hasColl(hero2.cx, belowHeroCy) && hero2.yr >= (hero2._level == null ? null : hero2._level.map).getGroundYr(hero2.cx, hero2.cy, hero2.xr, hero2.yr) && hero2.dy == 0.0) {
                        flag3 = true;
                    } else if (!hero2.ignoreSlopes && Math.abs(hero2.dy) < 0.1) {
                        var levelMap3: LevelMap;
                        if (hero2._level == null) {
                            levelMap3 = null;
                        } else {
                            levelMap3 = hero2._level.map;
                        }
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
                var hero3: en.Hero;
                hero3 = pr.Game.ME.hero;
                var absDy: Float;
                if (hero3 == null) {
                    absDy = 99999.0;
                } else {
                    var dy: Float;
                    dy = this.cy + this.yr - (hero3.cy + hero3.yr);
                    absDy = (dy < 0.0 ? -dy : dy);
                }
                inRange = absDy < 3.0;
            } else {
                inRange = false;
            }
            if (inRange) {
                var hero4: en.Hero;
                hero4 = pr.Game.ME.hero;
                var absDx: Float;
                if (hero4 == null) {
                    absDx = 99999.0;
                } else {
                    var dx: Float;
                    dx = this.cx + this.xr - (hero4.cx + hero4.xr);
                    absDx = (dx < 0.0 ? -dx : dx);
                }
                if (this._infos == null) {
                    this._infos = Data.mob.byId.get(this.type);
                }
                var diff: Float;
                diff = absDx - cast(this._infos.props.near, Float);
                if (this._infos == null) {
                    this._infos = Data.mob.byId.get(this.type);
                }
                var propsFar: Float;
                propsFar = cast(this._infos.props.far, Float);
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
                var t: Float;
                t = propsFar2 / cast(this._infos.props.far, Float);
                var bumpForce: Float;
                bumpForce = -1.0 * t + 1.0;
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
            this._level.fx.landHeavy((this.cx + this.xr) * 24.0, ((this._level == null ? null : this._level.map).getGroundY(this.cx, this.cy) + 1) * 24, null, null);
        }
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        for (trap in (cast this._level.entitiesByClass.get(41441) : Array<en.LevelTrap>)) {
            if ((Std.is(trap, en.ltrap.Spikes) || Std.is(trap, en.ltrap.AutoRetractableSpikes) || Std.is(trap, en.ltrap.RetractableSpikes) || Std.is(trap, en.ltrap.TriggeredSpikes) || Std.is(trap, en.ltrap.RetractableSpikesChallenge)) && trap.cx == this.cx && trap.cy == this.cy) {
                trap.onTouch(this);
            }
        }
        if (this.cd.has("jumping")) {
            var lastStablePt: tool.CPoint = this.lastStablePt;
            var cx2: Int = this.cx;
            var levelMap: LevelMap = (this._level == null ? null : this._level.map);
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
                                    var rpHit0Relativeto2: Entity;
                                    rpHit0Relativeto2 = jumpHit.relativeTo;
                                    rpHit0Var17 = (rpHit0Relativeto2.cx + rpHit0Relativeto2.xr) * 24.0 + jumpHit.x * jumpHit.relativeTo.dir;
                                }
                                var rpHit0Var22: Bool;
                                if (rpHit0Var17 >= (e.cx + e.xr) * 24.0 - e.radius - jumpHit.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                    var rpHit0Var64: Float;
                                    if (jumpHit.relativeTo == null) {
                                        rpHit0Var64 = jumpHit.x;
                                    } else {
                                        var rpHit0Relativeto3: Entity;
                                        rpHit0Relativeto3 = jumpHit.relativeTo;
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
                                            var rpHit0Relativeto4: Entity;
                                            rpHit0Relativeto4 = jumpHit.relativeTo;
                                            rpHit0Var95 = (rpHit0Relativeto4.cy + rpHit0Relativeto4.yr) * 24.0 - jumpHit.relativeTo.hei * 0.5 + jumpHit.y;
                                        } else {
                                            var rpHit0Relativeto5: Entity;
                                            rpHit0Relativeto5 = jumpHit.relativeTo;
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
                                            var rpHit0Relativeto6: Entity;
                                            rpHit0Relativeto6 = jumpHit.relativeTo;
                                            rpHit0Var153 = (rpHit0Relativeto6.cy + rpHit0Relativeto6.yr) * 24.0 - jumpHit.relativeTo.hei * 0.5 + jumpHit.y;
                                        } else {
                                            var rpHit0Relativeto7: Entity;
                                            rpHit0Relativeto7 = jumpHit.relativeTo;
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
                                    var rpHit0Relativeto8: Entity;
                                    rpHit0Relativeto8 = jumpHit.relativeTo;
                                    rpHit0Var215 = (rpHit0Relativeto8.cx + rpHit0Relativeto8.xr) * 24.0 + jumpHit.x * jumpHit.relativeTo.dir;
                                }
                                var rpHit0Var266: Bool;
                                if (rpHit0Var215 >= (e.cx + e.xr) * 24.0 - e.radius - jumpHit.widPx * 0.5) {
                                    var rpHit0Var241: Float;
                                    if (jumpHit.relativeTo == null) {
                                        rpHit0Var241 = jumpHit.x;
                                    } else {
                                        var rpHit0Relativeto9: Entity;
                                        rpHit0Relativeto9 = jumpHit.relativeTo;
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
                                            var rpHit0Relativeto10: Entity;
                                            rpHit0Relativeto10 = jumpHit.relativeTo;
                                            rpHit0Var268 = (rpHit0Relativeto10.cy + rpHit0Relativeto10.yr) * 24.0 - jumpHit.relativeTo.hei * 0.5 + jumpHit.y;
                                        } else {
                                            var rpHit0Relativeto11: Entity;
                                            rpHit0Relativeto11 = jumpHit.relativeTo;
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
                                            var rpHit0Relativeto12: Entity;
                                            rpHit0Relativeto12 = jumpHit.relativeTo;
                                            rpHit0Var323 = (rpHit0Relativeto12.cy + rpHit0Relativeto12.yr) * 24.0 - jumpHit.relativeTo.hei * 0.5 + jumpHit.y;
                                        } else {
                                            var rpHit0Relativeto13: Entity;
                                            rpHit0Relativeto13 = jumpHit.relativeTo;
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
                                    var rpHit0Relativeto14: Entity;
                                    rpHit0Relativeto14 = jumpHit.relativeTo;
                                    rpHit0Var16 = (rpHit0Relativeto14.cx + rpHit0Relativeto14.xr) * 24.0 + jumpHit.x * jumpHit.relativeTo.dir;
                                }
                                var rpHit0Var396: Float;
                                if (jumpHit.relativeTo == null) {
                                    rpHit0Var396 = jumpHit.y;
                                } else {
                                    if (jumpHit.relativeTo.affects[0].length > 0) {
                                        var rpHit0Relativeto15: Entity;
                                        rpHit0Relativeto15 = jumpHit.relativeTo;
                                        rpHit0Var396 = (rpHit0Relativeto15.cy + rpHit0Relativeto15.yr) * 24.0 - jumpHit.relativeTo.hei * 0.5 + jumpHit.y;
                                    } else {
                                        var rpHit0Relativeto16: Entity;
                                        rpHit0Relativeto16 = jumpHit.relativeTo;
                                        rpHit0Var396 = (rpHit0Relativeto16.cy + rpHit0Relativeto16.yr) * 24.0 - rpHit0Relativeto16.hei * 0.5 + jumpHit.y;
                                    }
                                }
                                var rpHit0Var438: Float;
                                rpHit0Var438 = (e.cx + e.xr) * 24.0;
                                var rpHit0Var448: Float;
                                rpHit0Var448 = (e.cy + e.yr) * 24.0 - e.hei * 0.5;
                                flag = (rpHit0Var16 - rpHit0Var438) * (rpHit0Var16 - rpHit0Var438) + (rpHit0Var396 - rpHit0Var448) * (rpHit0Var396 - rpHit0Var448) <= (jumpHit.widPx / 24.0 * 24.0 * 0.5 + e.radius) * (jumpHit.widPx / 24.0 * 24.0 * 0.5 + e.radius);
                            } else {
                                var rpHit0Var476: Float;
                                if (jumpHit.relativeTo == null) {
                                    rpHit0Var476 = jumpHit.x;
                                } else {
                                    var rpHit0Relativeto17: Entity;
                                    rpHit0Relativeto17 = jumpHit.relativeTo;
                                    rpHit0Var476 = (rpHit0Relativeto17.cx + rpHit0Relativeto17.xr) * 24.0 + jumpHit.x * jumpHit.relativeTo.dir;
                                }
                                var rpHit0Var534: Bool;
                                if ((e.cx + e.xr) * 24.0 >= rpHit0Var476 - jumpHit.widPx * 0.5 - e.radius * 0.75) {
                                    var rpHit0Var506: Float;
                                    if (jumpHit.relativeTo == null) {
                                        rpHit0Var506 = jumpHit.x;
                                    } else {
                                        var rpHit0Relativeto18: Entity;
                                        rpHit0Relativeto18 = jumpHit.relativeTo;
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
                                            var rpHit0Relativeto19: Entity;
                                            rpHit0Relativeto19 = jumpHit.relativeTo;
                                            rpHit0Var537 = (rpHit0Relativeto19.cy + rpHit0Relativeto19.yr) * 24.0 - jumpHit.relativeTo.hei * 0.5 + jumpHit.y;
                                        } else {
                                            var rpHit0Relativeto20: Entity;
                                            rpHit0Relativeto20 = jumpHit.relativeTo;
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
                                            var rpHit0Relativeto21: Entity;
                                            rpHit0Relativeto21 = jumpHit.relativeTo;
                                            rpHit0Var595 = (rpHit0Relativeto21.cy + rpHit0Relativeto21.yr) * 24.0 - jumpHit.relativeTo.hei * 0.5 + jumpHit.y;
                                        } else {
                                            var rpHit0Relativeto22: Entity;
                                            rpHit0Relativeto22 = jumpHit.relativeTo;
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
                var noSetF: Bool;
                if (flag) {
                    var cd4: tool.Cooldown = this.cd;
                    noSetF = !cd4.hasSetF("jumpAtk" + e.__uid, 2.0 * this.cd.baseFps, false);
                } else {
                    noSetF = false;
                }
                if (noSetF && !super.moveBlocked()) {
                    var oldSkillInfos: Rows.MobSkillRow;
                    oldSkillInfos = super.getOldSkillInfos("jump");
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
        var flag3: Bool = this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && ({ var slopeMap: LevelMap = (this._level == null ? null : this._level.map); var slopeX: Int = this.cx; var slopeY: Int = this.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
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
            var inf: Rows.MobSkillRow = super.getOldSkillInfos("swap");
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
