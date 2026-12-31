// This file has been completely decompiled.
package en.mob;

import tool.skill.OldSkill;
import level.LevelMap;
import level.LevelTypes.SpotFlags;
import level.Platform;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;

enum __ClosureCtx_12071_Comboter {
    Ctx(arg0: ((Float, Float) -> Void), arg1: Float, arg2: Float);
}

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
        var get2: SpriteLib = Assets.lib.get("atlas/comboter.atlas");
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        super.initSprite(get2, null, 0.5, 0.5, null, true, null, ImageExtender.toNormalMap((cast loader.loadCache("atlas/comboter_n.png", hxd.res.Image) : hxd.res.Image)));
        var spr: HSprite = this.spr;
        var scaleX: Float = 0.9 + Math.random() * 0.09999999999999998;
        spr.scaleX = scaleX;
        spr.scaleY = scaleX;
        this.spr.get_anim().registerStateAnim("stun", 10, null, function(): Bool {
        if (this.cd != null && this.cd.fastCheck.exists(46137344)) {
            return true;
        }
        return this.affects[8].length > 0 && this.getHighestAffectDurationS(8) > 0.15;
    });
        this.spr.get_anim().registerStateAnim("fall", 10, null, function(): Bool {
        var get2: LevelMap;
        var levelMap: LevelMap;
        var arg0Cx: Int;
        var n: Int;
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
                arg0Cx = this.cx;
                n = this.cy + 1;
                if ((levelMap.hasColl(arg0Cx, n)) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0) {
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
        var get2: LevelMap;
        var levelMap: LevelMap;
        var arg0Cx: Int;
        var n: Int;
        var arg0Yr: Float;
        var levelMap2: LevelMap;
        var groundYr: Float;
        var flag: Bool;
        var levelMap3: LevelMap;
        var cx: Int;
        var cy: Int;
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
                arg0Cx = this.cx;
                n = this.cy + 1;
                if ((levelMap.hasColl(arg0Cx, n)) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0) {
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
            return this.cd.fastCheck.exists(65011712);
        }
        return false;
    });
        this.spr.get_anim().registerStateAnim("walk", 1, null, function(): Bool {
        var get2: LevelMap;
        var levelMap: LevelMap;
        var arg0Cx: Int;
        var n: Int;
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
                arg0Cx = this.cx;
                n = this.cy + 1;
                if ((levelMap.hasColl(arg0Cx, n)) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0) {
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
            var n56: Float;
            var left: Int;
            var pf: Platform;
            var value2: Float;
            var value3: Float = this.dir * 0.15;
            var life: Int = this.life;
            if (life > 0 && !this.destroyed) {
                var n: Int = (value3 > 0.0 ? 1 : -1);
                var value5: Float = 0.5 + (this.dx + this.bdx + (value3 < 0.0 ? -value3 : value3)) * 5.0;
                if (this.get_pf() == null) {
                    value = 0.0;
                } else {
                    n56 = this.cx + this.xr;
                    if (n == -1) {
                        left = this.get_pf().left;
                    } else {
                        pf = this.get_pf();
                        left = pf.left + pf.wid - 1 + 1;
                    }
                    value2 = n56 - left;
                    value = {var rpTmp: Float = value2; rpTmp < 0.0 ? -rpTmp : rpTmp;};
                }
                if (value5 < value) {
                    this.bump(value3, 0.0, true);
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
        slash0.dynOnTouchEntity = (this_) -> {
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
            var value5: SpotFlags;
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
            if (Std.is(this_, en.inter.Door) || Std.is(this_, en.active.EtheralDoorSocle)) {
                if (this._level == null) {
                    tr0_var9 = null;
                } else {
                    tr0_var9 = this._level.map;
                }
                var tr0_eCx: Int = this_.cx;
                var tr0_eCy: Int = this_.cy;
                tr0_var13 = tr0_var9.hasColl(tr0_eCx, tr0_eCy);
            } else {
                tr0_var13 = false;
            }
            if (tr0_var13) {
                tr0_var361_2 = this.sightCheckCase(this_.cx - 1, this_.cy, (null : Null<Int>)) || this.sightCheckCase(this_.cx + 1, this_.cy, (null : Null<Int>));
            } else {
                var tr0_var95: Int = Std.int((this.cx + this.xr) * 24.0 / 24.0);
                var tr0_var106: Int = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
                var tr0_var115: Int = Std.int((this_.cx + this_.xr) * 24.0 / 24.0);
                var tr0_var126: Int = Std.int(((this_.cy + this_.yr) * 24.0 - this_.hei * 0.5) / 24.0);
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
            if (tr0_var361_2) {
                var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMobAndHit(this, inf.power, null, this_);
                if (a.isSuccess()) {
                    this_.setAffectS(8, cast(inf.props.duration, Float));
                    if (this_ == null) {
                        dir = this.dir;
                    } else {
                        var rpPosX = (this.cx + this.xr) * 24.0;
                        dir = ((this_.cx + this_.xr) * 24.0 < rpPosX ? -1 : 1);
                    }
                    this_.bump(dir * 0.1, 0.2, null);
                }
            }
            return;
        };
        var inf1: Rows.MobSkillRow = super.getOldSkillInfos("slash1");
        var slash1: tool.skill.OldMobSkill = super.createOldMobSkill(inf1);
        slash1.addFrontCircle(inf1.radius, false, null);
        slash1.dynOnBeforePrepare = function() {
            if (!this.moveBlocked()) {
                this.lookAt(this.aTarget);
            }
        };
        slash1.dynOnChargeStart = function(): Void { slash1.playChargeSfx(null, null); };
        slash1.dynOnAttackAnim = function(): Void { this.spr.get_anim().playCustomSequence("atk", 0, 6, null).stopOnLastFrame(); };
        slash1.dynOnChargeComplete = () -> {
            var value: Float;
            var n56: Float;
            var left: Int;
            var pf: Platform;
            var value2: Float;
            var value3: Float = this.dir * 0.2;
            var life: Int = this.life;
            if (life > 0 && !this.destroyed) {
                var n: Int = (value3 > 0.0 ? 1 : -1);
                var value5: Float = 0.5 + (this.dx + this.bdx + (value3 < 0.0 ? -value3 : value3)) * 5.0;
                if (this.get_pf() == null) {
                    value = 0.0;
                } else {
                    n56 = this.cx + this.xr;
                    if (n == -1) {
                        left = this.get_pf().left;
                    } else {
                        pf = this.get_pf();
                        left = pf.left + pf.wid - 1 + 1;
                    }
                    value2 = n56 - left;
                    value = {var rpTmp: Float = value2; rpTmp < 0.0 ? -rpTmp : rpTmp;};
                }
                if (value5 < value) {
                    this.bump(value3, 0.0, true);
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
            var value5: SpotFlags;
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
                tr0_var361_2 = this.sightCheckCase(inf.cx - 1, inf.cy, (null : Null<Int>)) || this.sightCheckCase(inf.cx + 1, inf.cy, (null : Null<Int>));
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
                        tr0_var361_2 = false;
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
                        tr0_var361_2 = tr1_var361;
                    }
                } else {
                    var tr1_var598: Int = tr1_var95;
                    var tr1_var599: Int = tr1_var106;
                    var tr1_var600: Int = tr1_var115;
                    var tr1_var601: Int = tr1_var126;
                    var tr1_var61: ((Int, Int) -> Bool) = (tr1_rtFlag0 ? this.isPositionEmptyWithoutOneWay : this.isPositionEmpty);
                    if (!(tr1_var61(tr1_var95, tr1_var106) && tr1_var61(tr1_var115, tr1_var126))) {
                        tr0_var361_2 = false;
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
                        tr0_var361_2 = tr1_var626;
                    }
                }
            }
            if (tr0_var361_2) {
                var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMobAndHit(this, inf1.power, null, inf);
                if (a.isSuccess()) {
                    inf.setAffectS(8, cast(inf1.props.duration, Float));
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
        var shockWaveHit: ((Float, Float) -> Void) = (inf, x) -> {
            var cdInst: tool.Cooldown.ToolCdInst;
            var propsDuration: Float;
            this._level.fx.groundExplosion(inf, x, 13117457, cast 0);
            var e: tool.Team.TeamIterator;
            if (this._team == null) {
                e = null;
            } else {
                var team: tool.Team = this._team;
                e = team.opponentsIterator.reset(team);
            }
            while (e.hasNext()) {
                var e1: Entity = e.next();
                var value19: Float = (e1.cx + e1.xr) * 24.0 - inf;
                if ((value19 < 0.0 ? -value19 : value19) <= 14.399999999999999 && x >= (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 - 24.0 && x - ((e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 - 24.0) <= 72.0 && !e1.cd.fastCheck.exists(-2084569088 | (this.__uid & 2097151))) {
                    var e1Cd: tool.Cooldown = e1.cd;
                    var n58: Int = -2084569088 | (this.__uid & 2097151);
                    var frames: Float = Math.ffloor(0.5 * e1.cd.baseFps * 1000.0) / 1000.0;
                    var get2: tool.Cooldown.ToolCdInst = e1Cd.fastCheck.get(n58);
                    if (get2 != null && frames < get2.frames && false) {} else {
                        if (frames <= 0.0 && get2 != null) {
                            if (get2 != null) {
                                e1Cd.cdList.remove(get2);
                                get2.frames = 0.0;
                                e1Cd.fastCheck.remove(get2.k);
                            }
                        } else {
                            if (get2 != null) {
                                get2.frames = frames;
                            } else {
                                cdInst = new tool.Cooldown.ToolCdInst(n58, frames);
                                e1Cd.fastCheck.set(n58, cdInst);
                                e1Cd.cdList.push(cdInst);
                            }
                        }
                    }
                    var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMobAndHit(this, inf2.power, null, e1);
                    if (a.isSuccess()) {
                        e1.setAffectS(8, cast(inf2.props.duration, Float), true);
                        var dir5: Int;
                        if (e1 == null) {
                            dir5 = this.dir;
                        } else {
                            var rpPosX = (this.cx + this.xr) * 24.0;
                            dir5 = ((e1.cx + e1.xr) * 24.0 < rpPosX ? -1 : 1);
                        }
                        e1.bump(dir5 * 0.2, 0.3, null);
                    }
                }
            }
            return;
        };
        slash2.dynOnChargeComplete = () -> {
            var value10: Float;
            var downcast: Int;
            var pf: Platform;
            var cx2: Int;
            var tr2_var361_2: en.mob.Comboter;
            var comboter: en.mob.Comboter;
            var n3: LevelMap;
            var wave2: (Void -> Void);
            this._level.viewport.shakeS(0.0, 0.5, 0.8);
            var value6: Float = this.dir * 0.35;
            var life: Int = this.life;
            if (life > 0 && !this.destroyed) {
                var n56: Int = (value6 > 0.0 ? 1 : -1);
                var value7: Float = 0.5 + (this.dx + this.bdx + (value6 < 0.0 ? -value6 : value6)) * 5.0;
                var value8: Float;
                if (this.get_pf() == null) {
                    value8 = 0.0;
                } else {
                    value10 = this.cx + this.xr;
                    if (n56 == -1) {
                        downcast = this.get_pf().left;
                    } else {
                        pf = this.get_pf();
                        downcast = pf.left + pf.wid - 1 + 1;
                    }
                    value8 = {var rpTmp: Float = ((value10 - downcast) : Float); rpTmp < 0.0 ? -rpTmp : rpTmp;};
                }
                if (value7 < value8) {
                    this.bump(value6, 0.0, true);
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
                var value12 = this.cx + this.dir * o; var value13 = this.cy + 1;
                var flag14: Bool;
                if (levelMap13.hasColl(value12, value13)) {
                    if (this._level == null) {
                        n3 = null;
                    } else {
                        n3 = this._level.map;
                    }
                    var n52: Int = this.cx + this.dir * o;
                    var cy3: Int = this.cy;
                    flag14 = !(n3.hasColl(n52, cy3));
                } else {
                    flag14 = false;
                }
                if(flag14) {
                    var wave = shockWaveHit; var px = (this.cx + o*this.dir + 0.5)*24.0; var py = (this.cy+this.yr)*24.0;
                    wave2 = () -> wave(px,py);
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
            var n5: LevelMap;
            var n6: Int;
            var flag2: Bool;
            var value5: SpotFlags;
            var n53: Int;
            var team: LevelMap;
            var value: Bool;
            var n8: LevelMap;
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
            var n22: LevelMap;
            var wid4: Int;
            var spotFlags2: Int;
            var value7: Bool;
            var n54: Int;
            var wid5: Int;
            var wid6: Int;
            var n26: LevelMap;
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
            var tr2_var9: level.LevelMap;
            var tr2_var129: level.LevelMap;
            var tr2_var16: level.LevelMap;
            var tr2_var215: level.LevelMap;
            var tr2_var41: level.LevelTypes.SpotFlags;
            var tr2_var231: level.LevelMap;
            var tr2_var35: level.LevelMap;
            var tr2_var322: level.LevelMap;
            var tr2_var332: level.LevelTypes.SpotFlags;
            var tr2_var354: Int;
            var tr2_var364: level.LevelMap;
            var tr2_var397: level.LevelMap;
            var tr2_var451: level.LevelMap;
            var tr2_var461: level.LevelTypes.SpotFlags;
            var tr2_var480: level.LevelMap;
            var tr2_var516: level.LevelMap;
            var tr2_var573: level.LevelMap;
            var tr2_var584: level.LevelTypes.SpotFlags;
            var tr2_var615: Int;
            var tr2_rtFlag0:Bool = false;
            var tr2_rtLimit0:Null<Int> = null;
            var tr2_rtOwner0:Entity = this;
            var tr2_var13: Bool;
            if (Std.is(inf, en.inter.Door) || Std.is(inf, en.active.EtheralDoorSocle)) {
                if (this._level == null) {
                    tr2_var9 = null;
                } else {
                    tr2_var9 = this._level.map;
                }
                var tr2_eCx: Int = inf.cx;
                var tr2_eCy: Int = inf.cy;
                tr2_var13 = tr2_var9.hasColl(tr2_eCx, tr2_eCy);
            } else {
                tr2_var13 = false;
            }
            if (tr2_var13) {
                tr2_var361_2 = this.sightCheckCase(inf.cx - 1, inf.cy, (null : Null<Int>)) || this.sightCheckCase(inf.cx + 1, inf.cy, (null : Null<Int>));
            } else {
                var tr2_var95: Int = Std.int((this.cx + this.xr) * 24.0 / 24.0);
                var tr2_var106: Int = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
                var tr2_var115: Int = Std.int((inf.cx + inf.xr) * 24.0 / 24.0);
                var tr2_var126: Int = Std.int(((inf.cy + inf.yr) * 24.0 - inf.hei * 0.5) / 24.0);
                if (tr2_rtLimit0 != null) {
                    var tr2_var127: Int = tr2_var95;
                    var tr2_var29: Int = tr2_var106;
                    var tr2_var30: Int = tr2_var115;
                    var tr2_var31: Int = tr2_var126;
                    if (tr2_rtOwner0._level == null) {
                        tr2_var129 = null;
                    } else {
                        tr2_var129 = tr2_rtOwner0._level.map;
                    }
                    var tr2_var37: Bool;
                    if (!(tr2_var95 >= 0 && tr2_var95 < tr2_var129.wid && tr2_var106 >= 0 && tr2_var106 < tr2_var129.hei) || tr2_var129.hasColl(tr2_var95, tr2_var106) && tr2_var129.collisions[tr2_var95 + tr2_var106 * tr2_var129.wid] & 4 == 0) {
                        if (tr2_rtFlag0) {
                            if (tr2_rtOwner0._level == null) {
                                tr2_var16 = null;
                            } else {
                                tr2_var16 = tr2_rtOwner0._level.map;
                            }
                            if (tr2_var95 >= 0 && tr2_var95 < tr2_var16.wid && tr2_var106 >= 0 && tr2_var106 < tr2_var16.hei) {
                                if (tr2_var16.collisions[tr2_var95 + tr2_var106 * tr2_var16.wid] & 8 != 0) {
                                    if (tr2_var16.hasColl(tr2_var95, tr2_var106 + 1)) {
                                        var tr2_rtIndex = tr2_var106 - 1;
                                        tr2_var37 = tr2_var95 >= 0 && tr2_var95 < tr2_var16.wid && tr2_rtIndex >= 0 && tr2_rtIndex < tr2_var16.hei && tr2_var16.collisions[tr2_var95 + (tr2_rtIndex) * tr2_var16.wid] & 512 != 0;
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
                            tr2_var215 = null;
                        } else {
                            tr2_var215 = tr2_rtOwner0._level.map;
                        }
                        var tr2_var217: Int = cast(tr2_rtLimit0, Int);
                        var tr2_var220: Int = tr2_var95 + tr2_var106 * tr2_var215.wid;
                        if (tr2_var220 >= tr2_var215.fastSpots.length) {
                            tr2_var40 = false;
                        } else {
                            tr2_var41 = tr2_var215.fastSpots[tr2_var220];
                            if (tr2_var41 != null && (tr2_var217 > 31 ? tr2_var41.high : tr2_var41.low) & 1 << tr2_var217 != 0) { tr2_var40 = true; } else { tr2_var40 = false; }
                        }
                    } else {
                        tr2_var40 = true;
                    }
                    var tr2_var341: Bool;
                    if (tr2_var40) {
                        if (tr2_rtOwner0._level == null) {
                            tr2_var231 = null;
                        } else {
                            tr2_var231 = tr2_rtOwner0._level.map;
                        }
                        var tr2_var44: Bool;
                        if (!(tr2_var115 >= 0 && tr2_var115 < tr2_var231.wid && tr2_var126 >= 0 && tr2_var126 < tr2_var231.hei) || tr2_var231.hasColl(tr2_var115, tr2_var126) && tr2_var231.collisions[tr2_var115 + tr2_var126 * tr2_var231.wid] & 4 == 0) {
                            if (tr2_rtFlag0) {
                                if (tr2_rtOwner0._level == null) {
                                    tr2_var35 = null;
                                } else {
                                    tr2_var35 = tr2_rtOwner0._level.map;
                                }
                                if (tr2_var115 >= 0 && tr2_var115 < tr2_var35.wid && tr2_var126 >= 0 && tr2_var126 < tr2_var35.hei) {
                                    if (tr2_var35.collisions[tr2_var115 + tr2_var126 * tr2_var35.wid] & 8 != 0) {
                                        if (tr2_var35.hasColl(tr2_var115, tr2_var126 + 1)) {
                                            var tr2_rtIndex = tr2_var126 - 1;
                                            tr2_var44 = tr2_var115 >= 0 && tr2_var115 < tr2_var35.wid && tr2_rtIndex >= 0 && tr2_rtIndex < tr2_var35.hei && tr2_var35.collisions[tr2_var115 + (tr2_rtIndex) * tr2_var35.wid] & 512 != 0;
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
                                tr2_var322 = null;
                            } else {
                                tr2_var322 = tr2_rtOwner0._level.map;
                            }
                            var tr2_var324: Int = cast(tr2_rtLimit0, Int);
                            var tr2_var327: Int = tr2_var115 + tr2_var126 * tr2_var322.wid;
                            if (tr2_var327 >= tr2_var322.fastSpots.length) {
                                tr2_var45 = false;
                            } else {
                                tr2_var332 = tr2_var322.fastSpots[tr2_var327];
                                if (tr2_var332 != null && (tr2_var324 > 31 ? tr2_var332.high : tr2_var332.low) & 1 << tr2_var324 != 0) { tr2_var45 = true; } else { tr2_var45 = false; }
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
                        var tr2_var344: Int = tr2_var126 - tr2_var106;
                        var tr2_var345: Int = tr2_var115 - tr2_var95;
                        var tr2_var347: Int = (tr2_var344 < 0 ? -tr2_var344 : tr2_var344);
                        var tr2_var349: Int = (tr2_var345 < 0 ? -tr2_var345 : tr2_var345);
                        var tr2_var350: Bool = tr2_var347 > tr2_var349;
                        if (tr2_var350) {
                            tr2_var127 = tr2_var106;
                            tr2_var29 = tr2_var95;
                            tr2_var30 = tr2_var126;
                            tr2_var31 = tr2_var115;
                        }
                        if (tr2_var30 < tr2_var127) {
                            var tr2_var351: Int = tr2_var127;
                            tr2_var127 = tr2_var30;
                            tr2_var30 = tr2_var351;
                            var tr2_var352: Int = tr2_var29;
                            tr2_var29 = tr2_var31;
                            tr2_var31 = tr2_var352;
                        }
                        var tr2_var353: Int = tr2_var30 - tr2_var127;
                        var tr2_var354: Int = tr2_var31 - tr2_var29;
                        var tr2_var356T: Int = (tr2_var354 < 0 ? -tr2_var354 : tr2_var354);
                        var tr2_var356: Int = Math.floor(tr2_var356T);
                        var tr2_var360: Int = Math.floor(tr2_var353 / 2.0);
                        var tr2_var49: Int = tr2_var29;
                        var tr2_var50: Int = (tr2_var29 < tr2_var31 ? 1 : -1);
                        var tr2_var361: Bool = true;
                        if (tr2_var350) {
                            for (tr2_var362 in tr2_var127...(tr2_var30 + 1)) {
                                if (tr2_rtOwner0._level == null) {
                                    tr2_var364 = null;
                                } else {
                                    tr2_var364 = tr2_rtOwner0._level.map;
                                }
                                var tr2_var58: Bool;
                                if (!(tr2_var49 >= 0 && tr2_var49 < tr2_var364.wid && tr2_var362 >= 0 && tr2_var362 < tr2_var364.hei) || (tr2_var49 >= 0 && tr2_var49 < tr2_var364.wid && tr2_var362 >= 0 && tr2_var362 < tr2_var364.hei ? tr2_var364.collisions[tr2_var49 + tr2_var362 * tr2_var364.wid] & 1 != 0 : true) && tr2_var364.collisions[tr2_var49 + tr2_var362 * tr2_var364.wid] & 4 == 0) {
                                    if (tr2_rtFlag0) {
                                        if (tr2_rtOwner0._level == null) {
                                            tr2_var397 = null;
                                        } else {
                                            tr2_var397 = tr2_rtOwner0._level.map;
                                        }
                                        if (tr2_var49 >= 0 && tr2_var49 < tr2_var397.wid && tr2_var362 >= 0 && tr2_var362 < tr2_var397.hei) {
                                            if (tr2_var397.collisions[tr2_var49 + tr2_var362 * tr2_var397.wid] & 8 != 0) {
                                                if (tr2_var397.hasColl(tr2_var49, tr2_var362 + 1)) {
                                                    var tr2_rtIndex = tr2_var362 - 1;
                                                    tr2_var58 = tr2_var49 >= 0 && tr2_var49 < tr2_var397.wid && tr2_rtIndex >= 0 && tr2_rtIndex < tr2_var397.hei && tr2_var397.collisions[tr2_var49 + (tr2_rtIndex) * tr2_var397.wid] & 512 != 0;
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
                                        tr2_var451 = null;
                                    } else {
                                        tr2_var451 = tr2_rtOwner0._level.map;
                                    }
                                    var tr2_var453: Int = cast(tr2_rtLimit0, Int);
                                    var tr2_var456: Int = tr2_var49 + tr2_var362 * tr2_var451.wid;
                                    if (tr2_var456 >= tr2_var451.fastSpots.length) {
                                        tr2_var60 = false;
                                    } else {
                                        tr2_var461 = tr2_var451.fastSpots[tr2_var456];
                                        if (tr2_var461 != null && (tr2_var453 > 31 ? tr2_var461.high : tr2_var461.low) & 1 << tr2_var453 != 0) { tr2_var60 = true; } else { tr2_var60 = false; }
                                    }
                                } else {
                                    tr2_var60 = true;
                                }
                                if (!tr2_var60) {
                                    tr2_var361 = false;
                                    break;
                                }
                                var tr2_var471: Int = tr2_var360 - tr2_var356;
                                tr2_var360 = tr2_var471;
                                if (tr2_var471 < 0) {
                                    tr2_var49 += tr2_var50;
                                    tr2_var360 += tr2_var353;
                                }
                            }
                        } else {
                            for (tr2_var478 in tr2_var127...(tr2_var30 + 1)) {
                                if (tr2_rtOwner0._level == null) {
                                    tr2_var480 = null;
                                } else {
                                    tr2_var480 = tr2_rtOwner0._level.map;
                                }
                                var tr2_var571: Bool;
                                if (!(tr2_var478 >= 0 && tr2_var478 < tr2_var480.wid && tr2_var49 >= 0 && tr2_var49 < tr2_var480.hei) || (tr2_var478 >= 0 && tr2_var478 < tr2_var480.wid && tr2_var49 >= 0 && tr2_var49 < tr2_var480.hei ? tr2_var480.collisions[tr2_var478 + tr2_var49 * tr2_var480.wid] & 1 != 0 : true) && tr2_var480.collisions[tr2_var478 + tr2_var49 * tr2_var480.wid] & 4 == 0) {
                                    if (tr2_rtFlag0) {
                                        if (tr2_rtOwner0._level == null) {
                                            tr2_var516 = null;
                                        } else {
                                            tr2_var516 = tr2_rtOwner0._level.map;
                                        }
                                        if (tr2_var478 >= 0 && tr2_var478 < tr2_var516.wid && tr2_var49 >= 0 && tr2_var49 < tr2_var516.hei) {
                                            if (tr2_var516.collisions[tr2_var478 + tr2_var49 * tr2_var516.wid] & 8 != 0) {
                                                if (tr2_var516.hasColl(tr2_var478, tr2_var49 + 1)) {
                                                    var tr2_rtIndex = tr2_var49 - 1;
                                                    tr2_var571 = tr2_var478 >= 0 && tr2_var478 < tr2_var516.wid && tr2_rtIndex >= 0 && tr2_rtIndex < tr2_var516.hei && tr2_var516.collisions[tr2_var478 + (tr2_rtIndex) * tr2_var516.wid] & 512 != 0;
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
                                        tr2_var573 = null;
                                    } else {
                                        tr2_var573 = tr2_rtOwner0._level.map;
                                    }
                                    var tr2_var575: Int = cast(tr2_rtLimit0, Int);
                                    var tr2_var578: Int = tr2_var478 + tr2_var49 * tr2_var573.wid;
                                    if (tr2_var578 >= tr2_var573.fastSpots.length) {
                                        tr2_var581 = false;
                                    } else {
                                        tr2_var584 = tr2_var573.fastSpots[tr2_var578];
                                        if (tr2_var584 != null && (tr2_var575 > 31 ? tr2_var584.high : tr2_var584.low) & 1 << tr2_var575 != 0) { tr2_var581 = true; } else { tr2_var581 = false; }
                                    }
                                } else {
                                    tr2_var581 = true;
                                }
                                if (!tr2_var581) {
                                    tr2_var361 = false;
                                    break;
                                }
                                var tr2_var594: Int = tr2_var360 - tr2_var356;
                                tr2_var360 = tr2_var594;
                                if (tr2_var594 < 0) {
                                    tr2_var49 += tr2_var50;
                                    tr2_var360 += tr2_var353;
                                }
                            }
                        }
                        tr2_var361_2 = tr2_var361;
                    }
                } else {
                    var tr2_var598: Int = tr2_var95;
                    var tr2_var599: Int = tr2_var106;
                    var tr2_var600: Int = tr2_var115;
                    var tr2_var601: Int = tr2_var126;
                    var tr2_var61: ((Int, Int) -> Bool) = (tr2_rtFlag0 ? this.isPositionEmptyWithoutOneWay : this.isPositionEmpty);
                    if (!(tr2_var61(tr2_var95, tr2_var106) && tr2_var61(tr2_var115, tr2_var126))) {
                        tr2_var361_2 = false;
                    } else {
                        var tr2_var605: Int = tr2_var126 - tr2_var106;
                        var tr2_var606: Int = tr2_var115 - tr2_var95;
                        var tr2_var608: Int = (tr2_var605 < 0 ? -tr2_var605 : tr2_var605);
                        var tr2_var610: Int = (tr2_var606 < 0 ? -tr2_var606 : tr2_var606);
                        var tr2_var611: Bool = tr2_var608 > tr2_var610;
                        if (tr2_var611) {
                            tr2_var598 = tr2_var106;
                            tr2_var599 = tr2_var95;
                            tr2_var600 = tr2_var126;
                            tr2_var601 = tr2_var115;
                        }
                        if (tr2_var600 < tr2_var598) {
                            var tr2_var612: Int = tr2_var598;
                            tr2_var598 = tr2_var600;
                            tr2_var600 = tr2_var612;
                            var tr2_var613: Int = tr2_var599;
                            tr2_var599 = tr2_var601;
                            tr2_var601 = tr2_var613;
                        }
                        var tr2_var614: Int = tr2_var600 - tr2_var598;
                        var tr2_var615: Int = tr2_var601 - tr2_var599;
                        var tr2_var619T: Int = (tr2_var615 < 0 ? -tr2_var615 : tr2_var615);
                        var tr2_var619: Int = Math.floor(tr2_var619T);
                        var tr2_var623: Int = Math.floor(tr2_var614 / 2.0);
                        var tr2_var624: Int = tr2_var599;
                        var tr2_var625: Int = (tr2_var599 < tr2_var601 ? 1 : -1);
                        var tr2_var626: Bool = true;
                        if (tr2_var611) {
                            for (tr2_var630 in tr2_var598...(tr2_var600 + 1)) {
                                if (!tr2_var61(tr2_var624, tr2_var630)) {
                                    tr2_var626 = false;
                                    break;
                                }
                                var tr2_var633: Int = tr2_var623 - tr2_var619;
                                tr2_var623 = tr2_var633;
                                if (tr2_var633 < 0) {
                                    tr2_var624 += tr2_var625;
                                    tr2_var623 += tr2_var614;
                                }
                            }
                        } else {
                            for (tr2_var640 in tr2_var598...(tr2_var600 + 1)) {
                                if (!tr2_var61(tr2_var640, tr2_var624)) {
                                    tr2_var626 = false;
                                    break;
                                }
                                var tr2_var643: Int = tr2_var623 - tr2_var619;
                                tr2_var623 = tr2_var643;
                                if (tr2_var643 < 0) {
                                    tr2_var624 += tr2_var625;
                                    tr2_var623 += tr2_var614;
                                }
                            }
                        }
                        tr2_var361_2 = tr2_var626;
                    }
                }
            }
            if (!tr2_var361_2 || inf.cd.fastCheck.exists(-2084569088 | (this.__uid & 2097151))) {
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
                    var value15: Float = this.cx - (dh.all[levelMap].item : tool.CPoint).cx;
                    value14 = (value15 < 0.0 ? -value15 : value15) > cast(maxDist, Float);
                } else {
                    value14 = false;
                }
                if (value14) {
                    dh.all[levelMap].out = true;
                }
            }
            for (i in 0...dh.elementsCount) {
                if (!dh.all[i].out) {
                    var value10:Float = this.cx - (dh.all[i].item : tool.CPoint).cx;
                    flag16 = (value10 < 0.0 ? -value10 : value10) <= 5.0;
                } else {
                    flag16 = false;
                }
                if (flag16) {
                    dh.all[i].out = true;
                }
            }
            for (n58 in 0...dh.elementsCount) {
                if (!dh.all[n58].out) {
                    var value16: Float = this.aTarget.cx - (dh.all[n58].item : tool.CPoint).cx;
                    comboter = (value16 < 0.0 ? -value16 : value16) <= 1.0;
                } else {
                    comboter = false;
                }
                if (comboter) {
                    dh.all[n58].out = true;
                }
            }
            dh.remove(function(element1) return !this.sightCheckCase(element1.cx, element1.cy, (null:Null<Int>)));
            dh.score(function(element2) {
                var value17: Float = this.aTarget.cx - element2.cx;
                return -(value17 < 0.0 ? -value17 : value17);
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
        atk.canUseOn = function(entity: Entity): Bool {
            var value4: Float;
            if (entity.get_pf() != null) {
                if (entity == null) {
                    value4 = 99999.0;
                } else {
                    var scale = 0.020833333333333332;
                    var value14: Float = this.cx + this.xr - (entity.cx + entity.xr);
                    var team: Float = this.cy + this.yr - scale * this.hei - (entity.cy + entity.yr - scale * entity.hei);
                    value4 = value14 * value14 + team * team;
                }
                return value4 <= cast(maxDist, Float) * cast(maxDist, Float);
            } else {
                return false;
            }
        };
        atk.dynOnChargeComplete = () -> {
            var flag15: Float;
            var n56: Float;
            var flag16: Int;
            var aTarget2: Entity;
            var value20: Float;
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
                var value21: Float;
                if (aTarget2 == null) {
                    value21 = 99999.0;
                } else {
                    if (aTarget2 == null) {
                        value20 = 99999.0;
                    } else {
                        var scale = 0.020833333333333332;
                        var value22: Float = this.cx + this.xr - (aTarget2.cx + aTarget2.xr);
                        var value23: Float = this.cy + this.yr - scale * this.hei - (aTarget2.cy + aTarget2.yr - scale * aTarget2.hei);
                        value20 = value22 * value22 + value23 * value23;
                    }
                    value21 = Math.sqrt(value20);
                }
                n57 = value21 <= 3.5;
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
        var value: Float = (this.aTarget != null ? 1.8 : 1.0);
        this.spr.get_anim().setStateAnimSpeed("walk", value);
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
        var flag2: Bool;
        if (flag && super.get_pf() == this.aTarget.get_pf()) {
            var aTarget3: Entity = this.aTarget;
            var value: Float;
            if (aTarget3 == null) {
                value = 99999.0;
            } else {
                var value2: Float;
                if (aTarget3 == null) {
                    value2 = 99999.0;
                } else {
                    var value3: Float;
                    value3 = this.cx + this.xr - (aTarget3.cx + aTarget3.xr);
                    var value4: Float;
                    value4 = this.cy + this.yr - 0.020833333333333332 * this.hei - (aTarget3.cy + aTarget3.yr - 0.020833333333333332 * aTarget3.hei);
                    value2 = value3 * value3 + value4 * value4;
                }
                value = Math.sqrt(value2);
            }
            flag2 = value <= 3.0;
        } else {
            flag2 = false;
        }
        if (flag2) {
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
