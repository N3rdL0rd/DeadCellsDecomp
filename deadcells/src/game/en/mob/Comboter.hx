// This file has been completely decompiled.
package en.mob;

import tool.skill.OldSkill;
import level.LevelMap;
import level.LevelTypes.SpotFlags;
import level.Platform;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.SpriteLib;
import libs.heaps.slib.HSprite;

class Comboter extends en.Mob {
    public static var __eclids: Array<Int> = [42697, 32068, 38538];

    public function new(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int) {
        super(lvl, x, y, "Comboter", dmgTier, lifeTier);
        this.hei = 72.0;
        this.radius = 28.799999999999997;
    }

    @:generated public static function create(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int): en.mob.Comboter {
        var e: en.mob.Comboter = new en.mob.Comboter(lvl, x, y, dmgTier, lifeTier);
        e.init();
        return e;
    }

    public override function initGfx(): Void {
        super.initGfx();
        var lib: SpriteLib = Assets.lib.get("atlas/comboter.atlas");
        super.initSprite(lib, null, 0.5, 0.5, null, true, null, ImageExtender.toNormalMap(hxd.Res.atlas.comboter_n));
        var spr: HSprite = this.spr;
        var scaleX: Float = 0.9 + Math.random() * 0.09999999999999998;
        spr.scaleX = scaleX;
        spr.scaleY = scaleX;
        this.spr.get_anim().registerStateAnim("stun", 10, null, function(): Bool {
        if (this.cd != null && this.cd.has("tempDeath")) {
            return true;
        }
        return this.affects[8].length > 0 && this.getHighestAffectDurationS(8) > 0.15;
    });
        this.spr.get_anim().registerStateAnim("fall", 10, null, function(): Bool {
        var levelMap4: LevelMap;
        var levelMap: LevelMap;
        var arg0Cx: Int;
        var belowCy: Int;
        var arg0Yr: Float;
        var levelMap2: LevelMap;
        var groundYr: Float;
        var flag: Bool;
        var levelMap3: LevelMap;
        var cx: Int;
        var cy: Int;
        var flag2: Bool;
        if (this._level != null) {
            if (this._level == null) {
                levelMap4 = null;
            } else {
                levelMap4 = this._level.map;
            }
            if (levelMap4 != null) {
                if (this._level == null) {
                    levelMap = null;
                } else {
                    levelMap = this._level.map;
                }
                arg0Cx = this.cx;
                belowCy = this.cy + 1;
                if ((levelMap.hasColl(arg0Cx, belowCy)) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0) {
                    flag = true;
                } else {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        if (this._level == null) {
                            levelMap3 = null;
                        } else {
                            levelMap3 = this._level.map;
                        }
                        cx = this.cx;
                        cy = this.cy;
                        flag = cx >= 0 && cx < levelMap3.wid && cy >= 0 && cy < levelMap3.hei && levelMap3.collisions[cx + cy * levelMap3.wid] & 512 != 0;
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
        if (!flag) {
            flag2 = this.collisionMode == CollisionMode.Ladder || this.collisionMode == CollisionMode.WallGrab;
        } else {
            return false;
        }
        return !flag2;
    });
        this.spr.get_anim().registerStateAnim("land", 9, null, function(): Bool {
        var levelMap4: LevelMap;
        var levelMap: LevelMap;
        var arg0Cx: Int;
        var belowCy: Int;
        var arg0Yr: Float;
        var levelMap2: LevelMap;
        var groundYr: Float;
        var flag: Bool;
        var levelMap3: LevelMap;
        var cx: Int;
        var cy: Int;
        if (this._level != null) {
            if (this._level == null) {
                levelMap4 = null;
            } else {
                levelMap4 = this._level.map;
            }
            if (levelMap4 != null) {
                if (this._level == null) {
                    levelMap = null;
                } else {
                    levelMap = this._level.map;
                }
                arg0Cx = this.cx;
                belowCy = this.cy + 1;
                if ((levelMap.hasColl(arg0Cx, belowCy)) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0) {
                    flag = true;
                } else {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        if (this._level == null) {
                            levelMap3 = null;
                        } else {
                            levelMap3 = this._level.map;
                        }
                        cx = this.cx;
                        cy = this.cy;
                        flag = cx >= 0 && cx < levelMap3.wid && cy >= 0 && cy < levelMap3.hei && levelMap3.collisions[cx + cy * levelMap3.wid] & 512 != 0;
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
            return this.cd.has("land");
        }
        return false;
    });
        this.spr.get_anim().registerStateAnim("walk", 1, null, function(): Bool {
        var levelMap4: LevelMap;
        var levelMap: LevelMap;
        var arg0Cx: Int;
        var belowCy: Int;
        var arg0Yr: Float;
        var levelMap2: LevelMap;
        var groundYr: Float;
        var flag: Bool;
        var levelMap3: LevelMap;
        var cx: Int;
        var cy: Int;
        var flag3: Bool;
        if (this._level != null) {
            if (this._level == null) {
                levelMap4 = null;
            } else {
                levelMap4 = this._level.map;
            }
            if (levelMap4 != null) {
                if (this._level == null) {
                    levelMap = null;
                } else {
                    levelMap = this._level.map;
                }
                arg0Cx = this.cx;
                belowCy = this.cy + 1;
                if ((levelMap.hasColl(arg0Cx, belowCy)) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0) {
                    flag = true;
                } else {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        if (this._level == null) {
                            levelMap3 = null;
                        } else {
                            levelMap3 = this._level.map;
                        }
                        cx = this.cx;
                        cy = this.cy;
                        flag = cx >= 0 && cx < levelMap3.wid && cy >= 0 && cy < levelMap3.hei && levelMap3.collisions[cx + cy * levelMap3.wid] & 512 != 0;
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
            flag3 = (arg0Dx < 0.0 ? -arg0Dx : arg0Dx) >= 0.03;
        } else {
            flag3 = false;
        }
        if (flag3 && !this.isUnconscious() && !this.moveBlocked()) {
            return !this.aiLocked();
        }
        return false;
    });
        this.spr.get_anim().registerStateAnim("idle", 0, null, null);
        this.spr.get_anim().registerTransition("land", "idle", "rise", null, null, null);
        this.spr.get_anim().registerTransition("stun", "idle", "stunIdle", null, null, null);
        this.spr.get_anim().onEnterFrame = function(f: Int) {
        var anim: AnimManager = this.spr.get_anim();
        if (!anim.destroyed && anim.stack.length > 0) {
            if (anim.stack[0].group == "atk") {
                if (f == 5) {
                    this._level.fx.playMobAttackAnim(this, "bigZombieFxA", 16711680, null, null);
                }
                if (f == 10) {
                    this._level.fx.playMobAttackAnim(this, "bigZombieFxB", 16711680, null, null);
                }
            }
        }
    };
    }

    public override function getMoveSpeedMul(): Float {
        return super.getMoveSpeedMul() * (this.aTarget != null ? 1.8 : 1.0);
    }

    public override function setElite(disableEliteSkill: Bool): Void {
        super.setElite(disableEliteSkill);
        this.spr.get_anim().setStateAnimSpeed("walk", 2.0);
    }

    public override function initSkills(): Void {
        super.initSkills();
        var inf: Rows.MobSkillRow = super.getOldSkillInfos("slash0");
        var slash0: tool.skill.OldMobSkill = super.createOldMobSkill(inf);
        slash0.addFrontCircle(inf.radius, null, null);
        slash0.dynOnChargeStart = () -> {
            this.spr.get_anim().play("atkLoad", null, null).loop(null);
            slash0.playChargeSfx(null, null);
            return;
        };
        slash0.dynOnAttackAnim = function(): Void { this.spr.get_anim().playCustomSequence("atk", 6, 12, null).stopOnLastFrame(); };
        slash0.dynOnChargeComplete = () -> {
            var value: Float;
            var cellX: Float;
            var left: Int;
            var pf: Platform;
            var diff: Float;
            var dx: Float = this.dir * 0.15;
            var life: Int = this.life;
            if (life > 0 && !this.destroyed) {
                var signDx: Int = (dx > 0.0 ? 1 : -1);
                var value5: Float = 0.5 + (this.dx + this.bdx + (dx < 0.0 ? -dx : dx)) * 5.0;
                if (this.get_pf() == null) {
                    value = 0.0;
                } else {
                    cellX = this.cx + this.xr;
                    if (signDx == -1) {
                        left = this.get_pf().left;
                    } else {
                        pf = this.get_pf();
                        left = pf.left + pf.wid - 1 + 1;
                    }
                    diff = cellX - left;
                    value = {var rpTmp: Float = diff; rpTmp < 0.0 ? -rpTmp : rpTmp;};
                }
                if (value5 < value) {
                    this.bump(dx, 0.0, true);
                }
            }
            slash0.playReleaseSfx(null, null);
            var oldSkill: OldSkill = this.getOldSkill("slash1");
            if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
                throw "Not a OldMobSkill: " + "slash1";
            }
            var downcast: tool.skill.OldMobSkill = Std.downcast(oldSkill, tool.skill.OldMobSkill);
            this.queueAttack(downcast, false, null);
            return;
        };
        slash0.dynOnTouchEntity = (e) -> {
            var flag: Bool;
            var levelMap: LevelMap;
            var tr0_var361_2: Bool;
            var n2: Int;
            var n57: Int;
            var n3: Int;
            var n: Int;
            var levelMap2: LevelMap;
            var levelMap3: LevelMap;
            var flag15: Bool;
            var levelMap4: LevelMap;
            var n4: Int;
            var n5: Int;
            var flag2: Bool;
            var spotFlags4: SpotFlags;
            var n6: Int;
            var levelMap5: LevelMap;
            var team: LevelMap;
            var value: Bool;
            var levelMap6: LevelMap;
            var n7: Int;
            var n8: Int;
            var value6: Bool;
            var spotFlags: SpotFlags;
            var flag3: Bool;
            var n9: Int;
            var n10: Int;
            var n11: Int;
            var n12: Int;
            var flag4: Bool;
            var n13: Int;
            var n14: Int;
            var n15: Int;
            var n16: Int;
            var n17: Int;
            var n18: Int;
            var n19: Int;
            var n56: Int;
            var flag5: Bool;
            var n20: Int;
            var levelMap7: LevelMap;
            var wid2: Int;
            var flag6: Bool;
            var wid3: Int;
            var levelMap8: LevelMap;
            var flag7: Bool;
            var levelMap9: LevelMap;
            var n21: Int;
            var wid4: Int;
            var n22: Int;
            var value7: Bool;
            var spotFlags2: SpotFlags;
            var n23: Int;
            var n24: Int;
            var levelMap10: LevelMap;
            var wid5: Int;
            var flag8: Bool;
            var wid6: Int;
            var levelMap11: LevelMap;
            var flag9: Bool;
            var levelMap12: LevelMap;
            var n25: Int;
            var wid7: Int;
            var n26: Int;
            var flag10: Bool;
            var spotFlags3: SpotFlags;
            var n27: Int;
            var n28: Int;
            var n29: Int;
            var n30: Int;
            var n31: Int;
            var value2: ((Int, Int) -> Bool);
            var n32: Int;
            var n33: Int;
            var n34: Int;
            var n35: Int;
            var flag11: Bool;
            var n36: Int;
            var n37: Int;
            var n38: Int;
            var n39: Int;
            var n40: Int;
            var n41: Int;
            var n42: Int;
            var n43: Int;
            var flag12: Bool;
            var n44: Int;
            var n45: Int;
            var n46: Int;
            var n47: Int;
            var dir: Int;
            var value9: Float;
            var levelMap13: level.LevelMap;
            var levelMap14: level.LevelMap;
            var levelMap15: level.LevelMap;
            var levelMap16: level.LevelMap;
            var fastSpot: level.LevelTypes.SpotFlags;
            var levelMap17: level.LevelMap;
            var levelMap18: level.LevelMap;
            var levelMap19: level.LevelMap;
            var fastSpot2: level.LevelTypes.SpotFlags;
            var tr0_var354: Int;
            var levelMap20: level.LevelMap;
            var levelMap21: level.LevelMap;
            var levelMap22: level.LevelMap;
            var fastSpot3: level.LevelTypes.SpotFlags;
            var levelMap23: level.LevelMap;
            var levelMap24: level.LevelMap;
            var levelMap25: level.LevelMap;
            var fastSpot4: level.LevelTypes.SpotFlags;
            var tr0_var615: Int;
            var tr0_rtFlag0:Bool = false;
            var tr0_rtLimit0:Null<Int> = null;
            var tr0_rtOwner0:Entity = this;
            var hasColl: Bool;
            if (Std.is(e, en.inter.Door) || Std.is(e, en.active.EtheralDoorSocle)) {
                if (this._level == null) {
                    levelMap13 = null;
                } else {
                    levelMap13 = this._level.map;
                }
                var tr0_eCx: Int = e.cx;
                var tr0_eCy: Int = e.cy;
                hasColl = levelMap13.hasColl(tr0_eCx, tr0_eCy);
            } else {
                hasColl = false;
            }
            if (hasColl) {
                tr0_var361_2 = this.sightCheckCase(e.cx - 1, e.cy, (null : Null<Int>)) || this.sightCheckCase(e.cx + 1, e.cy, (null : Null<Int>));
            } else {
                var cx: Int = Std.int((this.cx + this.xr) * 24.0 / 24.0);
                var centerCy: Int = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
                var eCx: Int = Std.int((e.cx + e.xr) * 24.0 / 24.0);
                var eCenterCy: Int = Std.int(((e.cy + e.yr) * 24.0 - e.hei * 0.5) / 24.0);
                if (tr0_rtLimit0 != null) {
                    var tr0_var127: Int = cx;
                    var tr0_var29: Int = centerCy;
                    var tr0_var30: Int = eCx;
                    var tr0_var31: Int = eCenterCy;
                    if (tr0_rtOwner0._level == null) {
                        levelMap14 = null;
                    } else {
                        levelMap14 = tr0_rtOwner0._level.map;
                    }
                    var tr0_var37: Bool;
                    if (!(cx >= 0 && cx < levelMap14.wid && centerCy >= 0 && centerCy < levelMap14.hei) || levelMap14.hasColl(cx, centerCy) && levelMap14.collisions[cx + centerCy * levelMap14.wid] & 4 == 0) {
                        if (tr0_rtFlag0) {
                            if (tr0_rtOwner0._level == null) {
                                levelMap15 = null;
                            } else {
                                levelMap15 = tr0_rtOwner0._level.map;
                            }
                            if (cx >= 0 && cx < levelMap15.wid && centerCy >= 0 && centerCy < levelMap15.hei) {
                                if (levelMap15.collisions[cx + centerCy * levelMap15.wid] & 8 != 0) {
                                    if (levelMap15.hasColl(cx, centerCy + 1)) {
                                        var tr0_rtIndex = centerCy - 1;
                                        tr0_var37 = cx >= 0 && cx < levelMap15.wid && tr0_rtIndex >= 0 && tr0_rtIndex < levelMap15.hei && levelMap15.collisions[cx + (tr0_rtIndex) * levelMap15.wid] & 512 != 0;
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
                            levelMap16 = null;
                        } else {
                            levelMap16 = tr0_rtOwner0._level.map;
                        }
                        var tr0_var217: Int = cast(tr0_rtLimit0, Int);
                        var cellIdx: Int = cx + centerCy * levelMap16.wid;
                        if (cellIdx >= levelMap16.fastSpots.length) {
                            tr0_var40 = false;
                        } else {
                            fastSpot = levelMap16.fastSpots[cellIdx];
                            if (fastSpot != null && (tr0_var217 > 31 ? fastSpot.high : fastSpot.low) & 1 << tr0_var217 != 0) { tr0_var40 = true; } else { tr0_var40 = false; }
                        }
                    } else {
                        tr0_var40 = true;
                    }
                    var tr0_var341: Bool;
                    if (tr0_var40) {
                        if (tr0_rtOwner0._level == null) {
                            levelMap17 = null;
                        } else {
                            levelMap17 = tr0_rtOwner0._level.map;
                        }
                        var tr0_var44: Bool;
                        if (!(eCx >= 0 && eCx < levelMap17.wid && eCenterCy >= 0 && eCenterCy < levelMap17.hei) || levelMap17.hasColl(eCx, eCenterCy) && levelMap17.collisions[eCx + eCenterCy * levelMap17.wid] & 4 == 0) {
                            if (tr0_rtFlag0) {
                                if (tr0_rtOwner0._level == null) {
                                    levelMap18 = null;
                                } else {
                                    levelMap18 = tr0_rtOwner0._level.map;
                                }
                                if (eCx >= 0 && eCx < levelMap18.wid && eCenterCy >= 0 && eCenterCy < levelMap18.hei) {
                                    if (levelMap18.collisions[eCx + eCenterCy * levelMap18.wid] & 8 != 0) {
                                        if (levelMap18.hasColl(eCx, eCenterCy + 1)) {
                                            var tr0_rtIndex = eCenterCy - 1;
                                            tr0_var44 = eCx >= 0 && eCx < levelMap18.wid && tr0_rtIndex >= 0 && tr0_rtIndex < levelMap18.hei && levelMap18.collisions[eCx + (tr0_rtIndex) * levelMap18.wid] & 512 != 0;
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
                                levelMap19 = null;
                            } else {
                                levelMap19 = tr0_rtOwner0._level.map;
                            }
                            var tr0_var324: Int = cast(tr0_rtLimit0, Int);
                            var cellIdx: Int = eCx + eCenterCy * levelMap19.wid;
                            if (cellIdx >= levelMap19.fastSpots.length) {
                                tr0_var45 = false;
                            } else {
                                fastSpot2 = levelMap19.fastSpots[cellIdx];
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
                        var diff: Int = eCenterCy - centerCy;
                        var diff2: Int = eCx - cx;
                        var absDiff: Int = (diff < 0 ? -diff : diff);
                        var absDiff2: Int = (diff2 < 0 ? -diff2 : diff2);
                        var tr0_var350: Bool = absDiff > absDiff2;
                        if (tr0_var350) {
                            tr0_var127 = centerCy;
                            tr0_var29 = cx;
                            tr0_var30 = eCenterCy;
                            tr0_var31 = eCx;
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
                                    levelMap20 = null;
                                } else {
                                    levelMap20 = tr0_rtOwner0._level.map;
                                }
                                var tr0_var58: Bool;
                                if (!(tr0_var49 >= 0 && tr0_var49 < levelMap20.wid && i >= 0 && i < levelMap20.hei) || (tr0_var49 >= 0 && tr0_var49 < levelMap20.wid && i >= 0 && i < levelMap20.hei ? levelMap20.collisions[tr0_var49 + i * levelMap20.wid] & 1 != 0 : true) && levelMap20.collisions[tr0_var49 + i * levelMap20.wid] & 4 == 0) {
                                    if (tr0_rtFlag0) {
                                        if (tr0_rtOwner0._level == null) {
                                            levelMap21 = null;
                                        } else {
                                            levelMap21 = tr0_rtOwner0._level.map;
                                        }
                                        if (tr0_var49 >= 0 && tr0_var49 < levelMap21.wid && i >= 0 && i < levelMap21.hei) {
                                            if (levelMap21.collisions[tr0_var49 + i * levelMap21.wid] & 8 != 0) {
                                                if (levelMap21.hasColl(tr0_var49, i + 1)) {
                                                    var tr0_rtIndex = i - 1;
                                                    tr0_var58 = tr0_var49 >= 0 && tr0_var49 < levelMap21.wid && tr0_rtIndex >= 0 && tr0_rtIndex < levelMap21.hei && levelMap21.collisions[tr0_var49 + (tr0_rtIndex) * levelMap21.wid] & 512 != 0;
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
                                        levelMap22 = null;
                                    } else {
                                        levelMap22 = tr0_rtOwner0._level.map;
                                    }
                                    var tr0_var453: Int = cast(tr0_rtLimit0, Int);
                                    var cellIdx: Int = tr0_var49 + i * levelMap22.wid;
                                    if (cellIdx >= levelMap22.fastSpots.length) {
                                        tr0_var60 = false;
                                    } else {
                                        fastSpot3 = levelMap22.fastSpots[cellIdx];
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
                                    levelMap23 = null;
                                } else {
                                    levelMap23 = tr0_rtOwner0._level.map;
                                }
                                var tr0_var571: Bool;
                                if (!(i >= 0 && i < levelMap23.wid && tr0_var49 >= 0 && tr0_var49 < levelMap23.hei) || (i >= 0 && i < levelMap23.wid && tr0_var49 >= 0 && tr0_var49 < levelMap23.hei ? levelMap23.collisions[i + tr0_var49 * levelMap23.wid] & 1 != 0 : true) && levelMap23.collisions[i + tr0_var49 * levelMap23.wid] & 4 == 0) {
                                    if (tr0_rtFlag0) {
                                        if (tr0_rtOwner0._level == null) {
                                            levelMap24 = null;
                                        } else {
                                            levelMap24 = tr0_rtOwner0._level.map;
                                        }
                                        if (i >= 0 && i < levelMap24.wid && tr0_var49 >= 0 && tr0_var49 < levelMap24.hei) {
                                            if (levelMap24.collisions[i + tr0_var49 * levelMap24.wid] & 8 != 0) {
                                                if (levelMap24.hasColl(i, tr0_var49 + 1)) {
                                                    var tr0_rtIndex = tr0_var49 - 1;
                                                    tr0_var571 = i >= 0 && i < levelMap24.wid && tr0_rtIndex >= 0 && tr0_rtIndex < levelMap24.hei && levelMap24.collisions[i + (tr0_rtIndex) * levelMap24.wid] & 512 != 0;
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
                                        levelMap25 = null;
                                    } else {
                                        levelMap25 = tr0_rtOwner0._level.map;
                                    }
                                    var tr0_var575: Int = cast(tr0_rtLimit0, Int);
                                    var cellIdx: Int = i + tr0_var49 * levelMap25.wid;
                                    if (cellIdx >= levelMap25.fastSpots.length) {
                                        tr0_var581 = false;
                                    } else {
                                        fastSpot4 = levelMap25.fastSpots[cellIdx];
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
                    var tr0_var600: Int = eCx;
                    var tr0_var601: Int = eCenterCy;
                    var tr0_var61: ((Int, Int) -> Bool) = (tr0_rtFlag0 ? this.isPositionEmptyWithoutOneWay : this.isPositionEmpty);
                    if (!(tr0_var61(cx, centerCy) && tr0_var61(eCx, eCenterCy))) {
                        tr0_var361_2 = false;
                    } else {
                        var diff: Int = eCenterCy - centerCy;
                        var diff2: Int = eCx - cx;
                        var absDiff: Int = (diff < 0 ? -diff : diff);
                        var absDiff2: Int = (diff2 < 0 ? -diff2 : diff2);
                        var tr0_var611: Bool = absDiff > absDiff2;
                        if (tr0_var611) {
                            tr0_var598 = centerCy;
                            tr0_var599 = cx;
                            tr0_var600 = eCenterCy;
                            tr0_var601 = eCx;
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
                var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMobAndHit(this, inf.power, null, e);
                if (a.isSuccess()) {
                    e.setAffectS(8, cast(inf.props.duration, Float));
                    if (e == null) {
                        dir = this.dir;
                    } else {
                        var rpPosX = (this.cx + this.xr) * 24.0;
                        dir = ((e.cx + e.xr) * 24.0 < rpPosX ? -1 : 1);
                    }
                    e.bump(dir * 0.1, 0.2, null);
                }
            }
            return;
        };
        var inf4: Rows.MobSkillRow = super.getOldSkillInfos("slash1");
        var slash1: tool.skill.OldMobSkill = super.createOldMobSkill(inf4);
        slash1.addFrontCircle(inf4.radius, false, null);
        slash1.dynOnBeforePrepare = function() {
            if (!this.moveBlocked()) {
                this.lookAt(this.aTarget);
            }
        };
        slash1.dynOnChargeStart = function(): Void { slash1.playChargeSfx(null, null); };
        slash1.dynOnAttackAnim = function(): Void { this.spr.get_anim().playCustomSequence("atk", 0, 6, null).stopOnLastFrame(); };
        slash1.dynOnChargeComplete = () -> {
            var value: Float;
            var cellX: Float;
            var left: Int;
            var pf: Platform;
            var diff: Float;
            var dx: Float = this.dir * 0.2;
            var life: Int = this.life;
            if (life > 0 && !this.destroyed) {
                var signDx: Int = (dx > 0.0 ? 1 : -1);
                var value5: Float = 0.5 + (this.dx + this.bdx + (dx < 0.0 ? -dx : dx)) * 5.0;
                if (this.get_pf() == null) {
                    value = 0.0;
                } else {
                    cellX = this.cx + this.xr;
                    if (signDx == -1) {
                        left = this.get_pf().left;
                    } else {
                        pf = this.get_pf();
                        left = pf.left + pf.wid - 1 + 1;
                    }
                    diff = cellX - left;
                    value = {var rpTmp: Float = diff; rpTmp < 0.0 ? -rpTmp : rpTmp;};
                }
                if (value5 < value) {
                    this.bump(dx, 0.0, true);
                }
            }
            slash1.playReleaseSfx(null, null);
            var oldSkill: OldSkill = this.getOldSkill("slash2");
            if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
                throw "Not a OldMobSkill: " + "slash2";
            }
            var downcast: tool.skill.OldMobSkill = Std.downcast(oldSkill, tool.skill.OldMobSkill);
            this.queueAttack(downcast, false, null);
            return;
        };
        slash1.dynOnTouchEntity = (inf) -> {
            var flag: Bool;
            var levelMap: LevelMap;
            var tr0_var361_2: Bool;
            var n2: Int;
            var n57: Int;
            var n3: Int;
            var n: Int;
            var levelMap2: LevelMap;
            var levelMap3: LevelMap;
            var flag15: Bool;
            var levelMap4: LevelMap;
            var n4: Int;
            var n5: Int;
            var flag2: Bool;
            var spotFlags4: SpotFlags;
            var n6: Int;
            var levelMap5: LevelMap;
            var team: LevelMap;
            var value: Bool;
            var levelMap6: LevelMap;
            var n7: Int;
            var n8: Int;
            var value6: Bool;
            var spotFlags: SpotFlags;
            var n49: Int;
            var n49: Int;
            var flag3: Bool;
            var n9: Int;
            var n10: Int;
            var n11: Int;
            var n12: Int;
            var flag4: Bool;
            var n13: Int;
            var n14: Int;
            var n15: Int;
            var n16: Int;
            var n17: Int;
            var n18: Int;
            var n19: Int;
            var n56: Int;
            var flag5: Bool;
            var n20: Int;
            var levelMap7: LevelMap;
            var wid2: Int;
            var flag6: Bool;
            var wid3: Int;
            var levelMap8: LevelMap;
            var flag7: Bool;
            var levelMap9: LevelMap;
            var n21: Int;
            var wid4: Int;
            var n22: Int;
            var value7: Bool;
            var spotFlags2: SpotFlags;
            var n48: Int;
            var n48: Int;
            var n23: Int;
            var n24: Int;
            var levelMap10: LevelMap;
            var wid5: Int;
            var flag8: Bool;
            var wid6: Int;
            var levelMap11: LevelMap;
            var flag9: Bool;
            var levelMap12: LevelMap;
            var n25: Int;
            var wid7: Int;
            var n26: Int;
            var flag10: Bool;
            var spotFlags3: SpotFlags;
            var n51: Int;
            var n51: Int;
            var n27: Int;
            var n28: Int;
            var n29: Int;
            var n30: Int;
            var n31: Int;
            var value2: ((Int, Int) -> Bool);
            var n32: Int;
            var n33: Int;
            var n34: Int;
            var n35: Int;
            var flag11: Bool;
            var n36: Int;
            var n37: Int;
            var n38: Int;
            var n39: Int;
            var n40: Int;
            var n41: Int;
            var n42: Int;
            var n43: Int;
            var flag12: Bool;
            var n44: Int;
            var n45: Int;
            var n46: Int;
            var n47: Int;
            var dir: Int;
            var value9: Float;
            var levelMap13: level.LevelMap;
            var levelMap14: level.LevelMap;
            var levelMap15: level.LevelMap;
            var levelMap16: level.LevelMap;
            var fastSpot: level.LevelTypes.SpotFlags;
            var levelMap17: level.LevelMap;
            var levelMap18: level.LevelMap;
            var levelMap19: level.LevelMap;
            var fastSpot2: level.LevelTypes.SpotFlags;
            var tr1_var354: Int;
            var levelMap20: level.LevelMap;
            var levelMap21: level.LevelMap;
            var levelMap22: level.LevelMap;
            var fastSpot3: level.LevelTypes.SpotFlags;
            var levelMap23: level.LevelMap;
            var levelMap24: level.LevelMap;
            var levelMap25: level.LevelMap;
            var fastSpot4: level.LevelTypes.SpotFlags;
            var tr1_var615: Int;
            var tr1_rtFlag0:Bool = false;
            var tr1_rtLimit0:Null<Int> = null;
            var tr1_rtOwner0:Entity = this;
            var hasColl: Bool;
            if (Std.is(inf, en.inter.Door) || Std.is(inf, en.active.EtheralDoorSocle)) {
                if (this._level == null) {
                    levelMap13 = null;
                } else {
                    levelMap13 = this._level.map;
                }
                var tr1_eCx: Int = inf.cx;
                var tr1_eCy: Int = inf.cy;
                hasColl = levelMap13.hasColl(tr1_eCx, tr1_eCy);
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
                    if (tr1_rtOwner0._level == null) {
                        levelMap14 = null;
                    } else {
                        levelMap14 = tr1_rtOwner0._level.map;
                    }
                    var tr1_var37: Bool;
                    if (!(cx >= 0 && cx < levelMap14.wid && centerCy >= 0 && centerCy < levelMap14.hei) || levelMap14.hasColl(cx, centerCy) && levelMap14.collisions[cx + centerCy * levelMap14.wid] & 4 == 0) {
                        if (tr1_rtFlag0) {
                            if (tr1_rtOwner0._level == null) {
                                levelMap15 = null;
                            } else {
                                levelMap15 = tr1_rtOwner0._level.map;
                            }
                            if (cx >= 0 && cx < levelMap15.wid && centerCy >= 0 && centerCy < levelMap15.hei) {
                                if (levelMap15.collisions[cx + centerCy * levelMap15.wid] & 8 != 0) {
                                    if (levelMap15.hasColl(cx, centerCy + 1)) {
                                        var tr1_rtIndex = centerCy - 1;
                                        tr1_var37 = cx >= 0 && cx < levelMap15.wid && tr1_rtIndex >= 0 && tr1_rtIndex < levelMap15.hei && levelMap15.collisions[cx + (tr1_rtIndex) * levelMap15.wid] & 512 != 0;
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
                            levelMap16 = null;
                        } else {
                            levelMap16 = tr1_rtOwner0._level.map;
                        }
                        var tr1_var217: Int = cast(tr1_rtLimit0, Int);
                        var cellIdx: Int = cx + centerCy * levelMap16.wid;
                        if (cellIdx >= levelMap16.fastSpots.length) {
                            tr1_var40 = false;
                        } else {
                            fastSpot = levelMap16.fastSpots[cellIdx];
                            if (fastSpot != null && (tr1_var217 > 31 ? fastSpot.high : fastSpot.low) & 1 << tr1_var217 != 0) { tr1_var40 = true; } else { tr1_var40 = false; }
                        }
                    } else {
                        tr1_var40 = true;
                    }
                    var tr1_var341: Bool;
                    if (tr1_var40) {
                        if (tr1_rtOwner0._level == null) {
                            levelMap17 = null;
                        } else {
                            levelMap17 = tr1_rtOwner0._level.map;
                        }
                        var tr1_var44: Bool;
                        if (!(infCx >= 0 && infCx < levelMap17.wid && infCenterCy >= 0 && infCenterCy < levelMap17.hei) || levelMap17.hasColl(infCx, infCenterCy) && levelMap17.collisions[infCx + infCenterCy * levelMap17.wid] & 4 == 0) {
                            if (tr1_rtFlag0) {
                                if (tr1_rtOwner0._level == null) {
                                    levelMap18 = null;
                                } else {
                                    levelMap18 = tr1_rtOwner0._level.map;
                                }
                                if (infCx >= 0 && infCx < levelMap18.wid && infCenterCy >= 0 && infCenterCy < levelMap18.hei) {
                                    if (levelMap18.collisions[infCx + infCenterCy * levelMap18.wid] & 8 != 0) {
                                        if (levelMap18.hasColl(infCx, infCenterCy + 1)) {
                                            var tr1_rtIndex = infCenterCy - 1;
                                            tr1_var44 = infCx >= 0 && infCx < levelMap18.wid && tr1_rtIndex >= 0 && tr1_rtIndex < levelMap18.hei && levelMap18.collisions[infCx + (tr1_rtIndex) * levelMap18.wid] & 512 != 0;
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
                                levelMap19 = null;
                            } else {
                                levelMap19 = tr1_rtOwner0._level.map;
                            }
                            var tr1_var324: Int = cast(tr1_rtLimit0, Int);
                            var cellIdx: Int = infCx + infCenterCy * levelMap19.wid;
                            if (cellIdx >= levelMap19.fastSpots.length) {
                                tr1_var45 = false;
                            } else {
                                fastSpot2 = levelMap19.fastSpots[cellIdx];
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
                                    levelMap20 = null;
                                } else {
                                    levelMap20 = tr1_rtOwner0._level.map;
                                }
                                var tr1_var58: Bool;
                                if (!(tr1_var49 >= 0 && tr1_var49 < levelMap20.wid && i >= 0 && i < levelMap20.hei) || (tr1_var49 >= 0 && tr1_var49 < levelMap20.wid && i >= 0 && i < levelMap20.hei ? levelMap20.collisions[tr1_var49 + i * levelMap20.wid] & 1 != 0 : true) && levelMap20.collisions[tr1_var49 + i * levelMap20.wid] & 4 == 0) {
                                    if (tr1_rtFlag0) {
                                        if (tr1_rtOwner0._level == null) {
                                            levelMap21 = null;
                                        } else {
                                            levelMap21 = tr1_rtOwner0._level.map;
                                        }
                                        if (tr1_var49 >= 0 && tr1_var49 < levelMap21.wid && i >= 0 && i < levelMap21.hei) {
                                            if (levelMap21.collisions[tr1_var49 + i * levelMap21.wid] & 8 != 0) {
                                                if (levelMap21.hasColl(tr1_var49, i + 1)) {
                                                    var tr1_rtIndex = i - 1;
                                                    tr1_var58 = tr1_var49 >= 0 && tr1_var49 < levelMap21.wid && tr1_rtIndex >= 0 && tr1_rtIndex < levelMap21.hei && levelMap21.collisions[tr1_var49 + (tr1_rtIndex) * levelMap21.wid] & 512 != 0;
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
                                        levelMap22 = null;
                                    } else {
                                        levelMap22 = tr1_rtOwner0._level.map;
                                    }
                                    var tr1_var453: Int = cast(tr1_rtLimit0, Int);
                                    var cellIdx: Int = tr1_var49 + i * levelMap22.wid;
                                    if (cellIdx >= levelMap22.fastSpots.length) {
                                        tr1_var60 = false;
                                    } else {
                                        fastSpot3 = levelMap22.fastSpots[cellIdx];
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
                                    levelMap23 = null;
                                } else {
                                    levelMap23 = tr1_rtOwner0._level.map;
                                }
                                var tr1_var571: Bool;
                                if (!(i >= 0 && i < levelMap23.wid && tr1_var49 >= 0 && tr1_var49 < levelMap23.hei) || (i >= 0 && i < levelMap23.wid && tr1_var49 >= 0 && tr1_var49 < levelMap23.hei ? levelMap23.collisions[i + tr1_var49 * levelMap23.wid] & 1 != 0 : true) && levelMap23.collisions[i + tr1_var49 * levelMap23.wid] & 4 == 0) {
                                    if (tr1_rtFlag0) {
                                        if (tr1_rtOwner0._level == null) {
                                            levelMap24 = null;
                                        } else {
                                            levelMap24 = tr1_rtOwner0._level.map;
                                        }
                                        if (i >= 0 && i < levelMap24.wid && tr1_var49 >= 0 && tr1_var49 < levelMap24.hei) {
                                            if (levelMap24.collisions[i + tr1_var49 * levelMap24.wid] & 8 != 0) {
                                                if (levelMap24.hasColl(i, tr1_var49 + 1)) {
                                                    var tr1_rtIndex = tr1_var49 - 1;
                                                    tr1_var571 = i >= 0 && i < levelMap24.wid && tr1_rtIndex >= 0 && tr1_rtIndex < levelMap24.hei && levelMap24.collisions[i + (tr1_rtIndex) * levelMap24.wid] & 512 != 0;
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
                                        levelMap25 = null;
                                    } else {
                                        levelMap25 = tr1_rtOwner0._level.map;
                                    }
                                    var tr1_var575: Int = cast(tr1_rtLimit0, Int);
                                    var cellIdx: Int = i + tr1_var49 * levelMap25.wid;
                                    if (cellIdx >= levelMap25.fastSpots.length) {
                                        tr1_var581 = false;
                                    } else {
                                        fastSpot4 = levelMap25.fastSpots[cellIdx];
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
                var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMobAndHit(this, inf4.power, null, inf);
                if (a.isSuccess()) {
                    inf.setAffectS(8, cast(inf4.props.duration, Float));
                    if (inf == null) {
                        dir = this.dir;
                    } else {
                        var rpPosX = (this.cx + this.xr) * 24.0;
                        dir = ((inf.cx + inf.xr) * 24.0 < rpPosX ? -1 : 1);
                    }
                    inf.bump(dir * 0.5, -0.2, null);
                }
            }
            return;
        };
        var inf2: Rows.MobSkillRow = super.getOldSkillInfos("slash2");
        var slash2: tool.skill.OldMobSkill = super.createOldMobSkill(inf2);
        slash2.addFrontCircle(inf2.radius, false, null);
        slash2.dynOnBeforePrepare = function() {
            if (!this.moveBlocked()) {
                this.lookAt(this.aTarget);
            }
        };
        slash2.dynOnChargeStart = () -> {
            this.spr.get_anim().stopWithoutStateAnims("atk", 6);
            slash2.playChargeSfx(null, null);
            this._level.fx.chargeStarFree((this.cx + this.xr) * 24.0 - this.dir * 24 * 0.6, (this.cy + this.yr) * 24.0 - 72.0, inf2.charge, 10862801);
            return;
        };
        slash2.dynOnAttackAnim = function(): Void { this.spr.get_anim().playCustomSequence("atk", 6, 12, null).stopOnLastFrame(); };
        var shockWaveHit: ((Float, Float) -> Void) = (inf, y) -> {
            var cdInst: tool.Cooldown.ToolCdInst;
            var propsDuration: Float;
            this._level.fx.groundExplosion(inf, y, 13117457, cast 0);
            var e: tool.Team.TeamIterator;
            if (this._team == null) {
                e = null;
            } else {
                var team: tool.Team = this._team;
                e = team.opponentsIterator.reset(team);
            }
            while (e.hasNext()) {
                var e: Entity = e.next();
                var value19: Float = (e.cx + e.xr) * 24.0 - inf;
                if ((value19 < 0.0 ? -value19 : value19) <= 14.399999999999999 && y >= (e.cy + e.yr) * 24.0 - e.hei * 0.5 - 24.0 && y - ((e.cy + e.yr) * 24.0 - e.hei * 0.5 - 24.0) <= 72.0 && !e.cd.has("slash2Hit" + this.__uid)) {
                    var e1Cd: tool.Cooldown = e.cd;
                    var n58: Int = -2084569088 | (this.__uid & 2097151);
                    var frames: Float = Math.ffloor(0.5 * e.cd.baseFps * 1000.0) / 1000.0;
                    var toolCdInst: tool.Cooldown.ToolCdInst = e1Cd.fastCheck.get(n58);
                    if (toolCdInst != null && frames < toolCdInst.frames && false) {} else {
                        if (frames <= 0.0 && toolCdInst != null) {
                            if (toolCdInst != null) {
                                e1Cd.cdList.remove(toolCdInst);
                                toolCdInst.frames = 0.0;
                                e1Cd.fastCheck.remove(toolCdInst.k);
                            }
                        } else {
                            if (toolCdInst != null) {
                                toolCdInst.frames = frames;
                            } else {
                                cdInst = new tool.Cooldown.ToolCdInst(n58, frames);
                                e1Cd.fastCheck.set(n58, cdInst);
                                e1Cd.cdList.push(cdInst);
                            }
                        }
                    }
                    var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMobAndHit(this, inf2.power, null, e);
                    if (a.isSuccess()) {
                        e.setAffectS(8, cast(inf2.props.duration, Float), true);
                        var dir5: Int;
                        if (e == null) {
                            dir5 = this.dir;
                        } else {
                            var rpPosX = (this.cx + this.xr) * 24.0;
                            dir5 = ((e.cx + e.xr) * 24.0 < rpPosX ? -1 : 1);
                        }
                        e.bump(dir5 * 0.2, 0.3, null);
                    }
                }
            }
            return;
        };
        slash2.dynOnChargeComplete = () -> {
            var cellX: Float;
            var downcast: Int;
            var pf: Platform;
            var cx2: Int;
            var comboter2: en.mob.Comboter;
            var comboter: en.mob.Comboter;
            var levelMap: LevelMap;
            var wave2: (Void -> Void);
            this._level.viewport.shakeS(0.0, 0.5, 0.8);
            var dx: Float = this.dir * 0.35;
            var life: Int = this.life;
            if (life > 0 && !this.destroyed) {
                var signDx: Int = (dx > 0.0 ? 1 : -1);
                var value7: Float = 0.5 + (this.dx + this.bdx + (dx < 0.0 ? -dx : dx)) * 5.0;
                var value8: Float;
                if (this.get_pf() == null) {
                    value8 = 0.0;
                } else {
                    cellX = this.cx + this.xr;
                    if (signDx == -1) {
                        downcast = this.get_pf().left;
                    } else {
                        pf = this.get_pf();
                        downcast = pf.left + pf.wid - 1 + 1;
                    }
                    value8 = {var rpTmp: Float = ((cellX - downcast) : Float); rpTmp < 0.0 ? -rpTmp : rpTmp;};
                }
                if (value7 < value8) {
                    this.bump(dx, 0.0, true);
                }
            }
            slash2.playReleaseSfx(null, null);
            for(o in 1...({var value11:Float = cast(inf2.props.distance, Float) + 2.0;Std.int(value11 > 0.0 ? value11+0.5 : value11 < 0.0 ? value11-0.5 : 0.0);})) {
                var levelMap13: LevelMap;
                if (this._level == null) {
                    levelMap13 = null;
                } else {
                    levelMap13 = this._level.map;
                }
                var cx = this.cx + this.dir * o; var belowCy = this.cy + 1;
                var flag14: Bool;
                if (levelMap13.hasColl(cx, belowCy)) {
                    if (this._level == null) {
                        levelMap = null;
                    } else {
                        levelMap = this._level.map;
                    }
                    var cx: Int = this.cx + this.dir * o;
                    var cy3: Int = this.cy;
                    flag14 = !(levelMap.hasColl(cx, cy3));
                } else {
                    flag14 = false;
                }
                if(flag14) {
                    var f = shockWaveHit; var x = (this.cx + o*this.dir + 0.5)*24.0; var y = (this.cy+this.yr)*24.0;
                    wave2 = () -> f(x,y);
                    slash2.delayer.addS(null, wave2, 0.1 * o / (cast(inf2.props.distance, Float) + 1.0));} else break;
            }
            return;
        };
        slash2.dynOnTouchEntity = (inf) -> {
            var flag: Bool;
            var levelMap: LevelMap;
            var tr2_var361_2: Bool;
            var n57: Int;
            var n3: Int;
            var n: Int;
            var levelMap3: LevelMap;
            var flag15: Bool;
            var levelMap2: LevelMap;
            var n6: Int;
            var flag2: Bool;
            var spotFlags3: SpotFlags;
            var n53: Int;
            var team: LevelMap;
            var value: Bool;
            var levelMap4: LevelMap;
            var spotFlags: Int;
            var value6: Bool;
            var flag3: Int;
            var n12: Int;
            var flag4: Int;
            var n14: Int;
            var n16: Int;
            var n17: Int;
            var flag5: Int;
            var n19: Int;
            var n56: Int;
            var n20: Int;
            var wid2: Int;
            var wid3: Int;
            var flag7: Bool;
            var levelMap5: LevelMap;
            var wid4: Int;
            var spotFlags2: Int;
            var value7: Bool;
            var n54: Int;
            var wid5: Int;
            var wid6: Int;
            var levelMap6: LevelMap;
            var wid7: Int;
            var n50: Int;
            var n29: Int;
            var value2: ((Int, Int) -> Bool);
            var n35: Int;
            var flag11: Int;
            var n37: Int;
            var n39: Int;
            var n40: Int;
            var n42: Int;
            var n44: Int;
            var n55: Int;
            var cdInst: tool.Cooldown.ToolCdInst;
            var levelMap7: level.LevelMap;
            var levelMap8: level.LevelMap;
            var levelMap9: level.LevelMap;
            var levelMap10: level.LevelMap;
            var fastSpot: level.LevelTypes.SpotFlags;
            var levelMap11: level.LevelMap;
            var levelMap12: level.LevelMap;
            var levelMap13: level.LevelMap;
            var fastSpot2: level.LevelTypes.SpotFlags;
            var tr2_var354: Int;
            var levelMap14: level.LevelMap;
            var levelMap15: level.LevelMap;
            var levelMap16: level.LevelMap;
            var fastSpot3: level.LevelTypes.SpotFlags;
            var levelMap17: level.LevelMap;
            var levelMap18: level.LevelMap;
            var levelMap19: level.LevelMap;
            var fastSpot4: level.LevelTypes.SpotFlags;
            var tr2_var615: Int;
            var tr2_rtFlag0:Bool = false;
            var tr2_rtLimit0:Null<Int> = null;
            var tr2_rtOwner0:Entity = this;
            var hasColl: Bool;
            if (Std.is(inf, en.inter.Door) || Std.is(inf, en.active.EtheralDoorSocle)) {
                if (this._level == null) {
                    levelMap7 = null;
                } else {
                    levelMap7 = this._level.map;
                }
                var tr2_eCx: Int = inf.cx;
                var tr2_eCy: Int = inf.cy;
                hasColl = levelMap7.hasColl(tr2_eCx, tr2_eCy);
            } else {
                hasColl = false;
            }
            if (hasColl) {
                tr2_var361_2 = this.sightCheckCase(inf.cx - 1, inf.cy, (null : Null<Int>)) || this.sightCheckCase(inf.cx + 1, inf.cy, (null : Null<Int>));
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
                    if (tr2_rtOwner0._level == null) {
                        levelMap8 = null;
                    } else {
                        levelMap8 = tr2_rtOwner0._level.map;
                    }
                    var tr2_var37: Bool;
                    if (!(cx >= 0 && cx < levelMap8.wid && centerCy >= 0 && centerCy < levelMap8.hei) || levelMap8.hasColl(cx, centerCy) && levelMap8.collisions[cx + centerCy * levelMap8.wid] & 4 == 0) {
                        if (tr2_rtFlag0) {
                            if (tr2_rtOwner0._level == null) {
                                levelMap9 = null;
                            } else {
                                levelMap9 = tr2_rtOwner0._level.map;
                            }
                            if (cx >= 0 && cx < levelMap9.wid && centerCy >= 0 && centerCy < levelMap9.hei) {
                                if (levelMap9.collisions[cx + centerCy * levelMap9.wid] & 8 != 0) {
                                    if (levelMap9.hasColl(cx, centerCy + 1)) {
                                        var tr2_rtIndex = centerCy - 1;
                                        tr2_var37 = cx >= 0 && cx < levelMap9.wid && tr2_rtIndex >= 0 && tr2_rtIndex < levelMap9.hei && levelMap9.collisions[cx + (tr2_rtIndex) * levelMap9.wid] & 512 != 0;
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
                        if (tr2_rtOwner0._level == null) {
                            levelMap10 = null;
                        } else {
                            levelMap10 = tr2_rtOwner0._level.map;
                        }
                        var tr2_var217: Int = cast(tr2_rtLimit0, Int);
                        var cellIdx: Int = cx + centerCy * levelMap10.wid;
                        if (cellIdx >= levelMap10.fastSpots.length) {
                            tr2_var40 = false;
                        } else {
                            fastSpot = levelMap10.fastSpots[cellIdx];
                            if (fastSpot != null && (tr2_var217 > 31 ? fastSpot.high : fastSpot.low) & 1 << tr2_var217 != 0) { tr2_var40 = true; } else { tr2_var40 = false; }
                        }
                    } else {
                        tr2_var40 = true;
                    }
                    var tr2_var341: Bool;
                    if (tr2_var40) {
                        if (tr2_rtOwner0._level == null) {
                            levelMap11 = null;
                        } else {
                            levelMap11 = tr2_rtOwner0._level.map;
                        }
                        var tr2_var44: Bool;
                        if (!(infCx >= 0 && infCx < levelMap11.wid && infCenterCy >= 0 && infCenterCy < levelMap11.hei) || levelMap11.hasColl(infCx, infCenterCy) && levelMap11.collisions[infCx + infCenterCy * levelMap11.wid] & 4 == 0) {
                            if (tr2_rtFlag0) {
                                if (tr2_rtOwner0._level == null) {
                                    levelMap12 = null;
                                } else {
                                    levelMap12 = tr2_rtOwner0._level.map;
                                }
                                if (infCx >= 0 && infCx < levelMap12.wid && infCenterCy >= 0 && infCenterCy < levelMap12.hei) {
                                    if (levelMap12.collisions[infCx + infCenterCy * levelMap12.wid] & 8 != 0) {
                                        if (levelMap12.hasColl(infCx, infCenterCy + 1)) {
                                            var tr2_rtIndex = infCenterCy - 1;
                                            tr2_var44 = infCx >= 0 && infCx < levelMap12.wid && tr2_rtIndex >= 0 && tr2_rtIndex < levelMap12.hei && levelMap12.collisions[infCx + (tr2_rtIndex) * levelMap12.wid] & 512 != 0;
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
                            if (tr2_rtOwner0._level == null) {
                                levelMap13 = null;
                            } else {
                                levelMap13 = tr2_rtOwner0._level.map;
                            }
                            var tr2_var324: Int = cast(tr2_rtLimit0, Int);
                            var cellIdx: Int = infCx + infCenterCy * levelMap13.wid;
                            if (cellIdx >= levelMap13.fastSpots.length) {
                                tr2_var45 = false;
                            } else {
                                fastSpot2 = levelMap13.fastSpots[cellIdx];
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
                        tr2_var361_2 = false;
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
                                    levelMap14 = null;
                                } else {
                                    levelMap14 = tr2_rtOwner0._level.map;
                                }
                                var tr2_var58: Bool;
                                if (!(tr2_var49 >= 0 && tr2_var49 < levelMap14.wid && i >= 0 && i < levelMap14.hei) || (tr2_var49 >= 0 && tr2_var49 < levelMap14.wid && i >= 0 && i < levelMap14.hei ? levelMap14.collisions[tr2_var49 + i * levelMap14.wid] & 1 != 0 : true) && levelMap14.collisions[tr2_var49 + i * levelMap14.wid] & 4 == 0) {
                                    if (tr2_rtFlag0) {
                                        if (tr2_rtOwner0._level == null) {
                                            levelMap15 = null;
                                        } else {
                                            levelMap15 = tr2_rtOwner0._level.map;
                                        }
                                        if (tr2_var49 >= 0 && tr2_var49 < levelMap15.wid && i >= 0 && i < levelMap15.hei) {
                                            if (levelMap15.collisions[tr2_var49 + i * levelMap15.wid] & 8 != 0) {
                                                if (levelMap15.hasColl(tr2_var49, i + 1)) {
                                                    var tr2_rtIndex = i - 1;
                                                    tr2_var58 = tr2_var49 >= 0 && tr2_var49 < levelMap15.wid && tr2_rtIndex >= 0 && tr2_rtIndex < levelMap15.hei && levelMap15.collisions[tr2_var49 + (tr2_rtIndex) * levelMap15.wid] & 512 != 0;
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
                                        levelMap16 = null;
                                    } else {
                                        levelMap16 = tr2_rtOwner0._level.map;
                                    }
                                    var tr2_var453: Int = cast(tr2_rtLimit0, Int);
                                    var cellIdx: Int = tr2_var49 + i * levelMap16.wid;
                                    if (cellIdx >= levelMap16.fastSpots.length) {
                                        tr2_var60 = false;
                                    } else {
                                        fastSpot3 = levelMap16.fastSpots[cellIdx];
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
                                    levelMap17 = null;
                                } else {
                                    levelMap17 = tr2_rtOwner0._level.map;
                                }
                                var tr2_var571: Bool;
                                if (!(i >= 0 && i < levelMap17.wid && tr2_var49 >= 0 && tr2_var49 < levelMap17.hei) || (i >= 0 && i < levelMap17.wid && tr2_var49 >= 0 && tr2_var49 < levelMap17.hei ? levelMap17.collisions[i + tr2_var49 * levelMap17.wid] & 1 != 0 : true) && levelMap17.collisions[i + tr2_var49 * levelMap17.wid] & 4 == 0) {
                                    if (tr2_rtFlag0) {
                                        if (tr2_rtOwner0._level == null) {
                                            levelMap18 = null;
                                        } else {
                                            levelMap18 = tr2_rtOwner0._level.map;
                                        }
                                        if (i >= 0 && i < levelMap18.wid && tr2_var49 >= 0 && tr2_var49 < levelMap18.hei) {
                                            if (levelMap18.collisions[i + tr2_var49 * levelMap18.wid] & 8 != 0) {
                                                if (levelMap18.hasColl(i, tr2_var49 + 1)) {
                                                    var tr2_rtIndex = tr2_var49 - 1;
                                                    tr2_var571 = i >= 0 && i < levelMap18.wid && tr2_rtIndex >= 0 && tr2_rtIndex < levelMap18.hei && levelMap18.collisions[i + (tr2_rtIndex) * levelMap18.wid] & 512 != 0;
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
                                        levelMap19 = null;
                                    } else {
                                        levelMap19 = tr2_rtOwner0._level.map;
                                    }
                                    var tr2_var575: Int = cast(tr2_rtLimit0, Int);
                                    var cellIdx: Int = i + tr2_var49 * levelMap19.wid;
                                    if (cellIdx >= levelMap19.fastSpots.length) {
                                        tr2_var581 = false;
                                    } else {
                                        fastSpot4 = levelMap19.fastSpots[cellIdx];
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
                        tr2_var361_2 = tr2_var361;
                    }
                } else {
                    var tr2_var598: Int = cx;
                    var tr2_var599: Int = centerCy;
                    var tr2_var600: Int = infCx;
                    var tr2_var601: Int = infCenterCy;
                    var tr2_var61: ((Int, Int) -> Bool) = (tr2_rtFlag0 ? this.isPositionEmptyWithoutOneWay : this.isPositionEmpty);
                    if (!(tr2_var61(cx, centerCy) && tr2_var61(infCx, infCenterCy))) {
                        tr2_var361_2 = false;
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
                        tr2_var361_2 = tr2_var626;
                    }
                }
            }
            if (!tr2_var361_2 || inf.cd.has("slash2Hit" + this.__uid)) {
                return;
            }
            var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMobAndHit(this, inf2.power, null, inf);
            if (a.isSuccess()) {
                inf.setAffectS(8, cast(inf2.props.duration, Float), true);
                var dir2: Int;
                if (inf == null) {
                    dir2 = this.dir;
                } else {
                    var rpPosX = (this.cx + this.xr) * 24.0;
                    dir2 = ((inf.cx + inf.xr) * 24.0 < rpPosX ? -1 : 1);
                }
                inf.bump(dir2 * 0.2, 0.3, null);
                var infCd: tool.Cooldown = inf.cd;
                infCd._setF(((-2084569088 | (this.__uid & 2097151)) : Int), 0.5 * inf.cd.baseFps, false);
            }
            return;
        };
        var inf3: Rows.MobSkillRow = super.getOldSkillInfos("blink");
        var atk: tool.skill.OldMobSkill = super.createOldMobSkill(inf3);
        var maxDist: Null<Float> = inf3.props.distance;
        atk.addFrontRect(cast(maxDist, Float) - 8.0, 2.0, cast 8, null, null);
        var target:tool.CPoint=null;
        atk.dynOnChargeStart = () -> {
            var value14: Bool;
            var value10: Float;
            var flag16: Bool;
            var comboter: Bool;
            var cx2: Int;
            var aTarget2: Entity;
            var dh: tool.DecisionHelper<tool.CPoint> = new tool.DecisionHelper<tool.CPoint>((cast this.aTarget.get_pf().getPoints() : Array<tool.CPoint>));
            for (levelMap in 0...dh.elementsCount) {
                if (!dh.all[levelMap].out) {
                    var dx: Float = this.cx - (dh.all[levelMap].item : tool.CPoint).cx;
                    value14 = (dx < 0.0 ? -dx : dx) > cast(maxDist, Float);
                } else {
                    value14 = false;
                }
                if (value14) {
                    dh.all[levelMap].out = true;
                }
            }
            for (i in 0...dh.elementsCount) {
                if (!dh.all[i].out) {
                    var dx:Float = this.cx - (dh.all[i].item : tool.CPoint).cx;
                    flag16 = (dx < 0.0 ? -dx : dx) <= 5.0;
                } else {
                    flag16 = false;
                }
                if (flag16) {
                    dh.all[i].out = true;
                }
            }
            for (i in 0...dh.elementsCount) {
                if (!dh.all[i].out) {
                    var dx: Float = this.aTarget.cx - (dh.all[i].item : tool.CPoint).cx;
                    comboter = (dx < 0.0 ? -dx : dx) <= 1.0;
                } else {
                    comboter = false;
                }
                if (comboter) {
                    dh.all[i].out = true;
                }
            }
            dh.remove(function(element1) return !this.sightCheckCase(element1.cx, element1.cy, (null:Null<Int>)));
            dh.score(function(element2) {
                var dx: Float = this.aTarget.cx - element2.cx;
                return -(dx < 0.0 ? -dx : dx);
            });
            dh.score(function(element3) {
                var aTarget: Entity = this.aTarget;
                var dir3: Int;
                if (aTarget == null) {
                    dir3 = this.dir;
                } else {
                    var rpPosX = (this.cx + this.xr) * 24.0;
                    dir3 = ((aTarget.cx + aTarget.xr) * 24.0 < rpPosX ? -1 : 1);
                }
                var aTarget4: Entity;
                var dir4: Int;
                var value18: Float;
                var flag13: Bool;
                flag13 = dir3 == -1 && element3.cx > this.aTarget.cx || {aTarget4=this.aTarget;
                    if (aTarget4==null) dir4=this.dir; else {
                        var rpPosX = (this.cx + this.xr)*24.0;
                        dir4 = ((aTarget4.cx + aTarget4.xr)*24.0 < rpPosX ? -1:1);
                    }
                    dir4==1 && element3.cx < this.aTarget.cx;};
                return flag13 ? 3.0 : 0.0;
            });
            var best: tool.CPoint = dh.getBest();
            target = best;
            var target2: tool.CPoint = target;
            if (target2 != null) {
                atk.playChargeSfx(null, null);
            } else {
                atk.interrupt();
                atk.resetCoolDown();
            }
            return;
        };
        atk.canUseOn = function(e: Entity): Bool {
            var distSq: Float;
            if (e.get_pf() != null) {
                if (e == null) {
                    distSq = 99999.0;
                } else {
                    var scale = 0.020833333333333332;
                    var dx: Float = this.cx + this.xr - (e.cx + e.xr);
                    var team: Float = this.cy + this.yr - scale * this.hei - (e.cy + e.yr - scale * e.hei);
                    distSq = dx * dx + team * team;
                }
                return distSq <= cast(maxDist, Float) * cast(maxDist, Float);
            } else {
                return false;
            }
        };
        atk.dynOnChargeComplete = () -> {
            var flag15: Float;
            var n56: Float;
            var flag16: Int;
            var aTarget2: Entity;
            var distSq: Float;
            var n57: Bool;
            if (!atk.canUse() || this.aTarget == null || target == null) return;
            atk.playReleaseSfx(null, null);
            this._level.fx.entityHorizontalTeleport(this, (this.cx+this.xr)*24.0, (this.cy+this.yr)*24.0-this.hei*0.5, (target.cx+0.5)*24.0, (target.cy+1)*24-this.hei*0.5, 3250126);
            this.get_mvWalk().hJump(target.cx - this.cx, 0.0, 3.0, true);
            this.lockAiS(0.5);
            if (this.delayedVolte != null) {
                this.onDelayedVolteCancel();
                this.delayedVolte = null;
            }
            this.lookAt(this.aTarget);
            if (this.aTarget != null) {
                aTarget2 = this.aTarget;
                var dist: Float;
                if (aTarget2 == null) {
                    dist = 99999.0;
                } else {
                    if (aTarget2 == null) {
                        distSq = 99999.0;
                    } else {
                        var scale = 0.020833333333333332;
                        var dx: Float = this.cx + this.xr - (aTarget2.cx + aTarget2.xr);
                        var centerY: Float = this.cy + this.yr - scale * this.hei - (aTarget2.cy + aTarget2.yr - scale * aTarget2.hei);
                        distSq = dx * dx + centerY * centerY;
                    }
                    dist = Math.sqrt(distSq);
                }
                n57 = dist <= 3.5;
            } else {
                n57 = false;
            }
            if (n57) {
                this._level.fx.customMask(13540416, 0.35, 0.04, 0.1, 0.15000000000000002, null);
            }
            return;
            return;
        };
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        var spd: Float = (this.aTarget != null ? 1.8 : 1.0);
        this.spr.get_anim().setStateAnimSpeed("walk", spd);
    }

    public override function behaviourAi(): Void {
        super.behaviourAi();
        var flag: Bool;
        if (this.aTarget != null) {
            var aTarget2: Entity = this.aTarget;
            var dir: Int = this.dir;
            var dir3: Int = (aTarget2 == null ? this.dir : ((aTarget2.cx + aTarget2.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1));
            flag = dir == dir3;
        } else {
            flag = false;
        }
        var inRange: Bool;
        if (flag && super.get_pf() == this.aTarget.get_pf()) {
            var aTarget3: Entity = this.aTarget;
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
            inRange = dist <= 3.0;
        } else {
            inRange = false;
        }
        if (inRange) {
            this.move.stop();
        }
    }

    public override function getSkillSpeedMul(): Float {
        return (this.elite ? 1.4 : 1.0);
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        if (!super.aiLocked() && !super.hasSkillCharging() && (this.spr.groupName == "atk" || this.spr.groupName == "hit" || this.spr.groupName == "atkLoad")) {
            this.spr.get_anim().stopWithStateAnims();
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.Comboter.__eclids;
    }
}
