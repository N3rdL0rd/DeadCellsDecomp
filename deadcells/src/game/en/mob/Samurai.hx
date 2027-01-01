// This file has been completely decompiled.
package en.mob;

import tool.skill.OldSkill;
import level.LevelMap;
import level.LevelTypes.SpotFlags;
import level.Platform;
import libs.MLib;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.SpriteLib;

class Samurai extends en.Mob {
    public static function create(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int): en.mob.Samurai {
        var e: en.mob.Samurai = new en.mob.Samurai(lvl, x, y, dmgTier, lifeTier);
        tool.EntityHelper.EntityInit.spawn(e);
    }

    public static var __eclids: Array<Int> = [18133, 32068, 38538];

    public var stanceInf: Rows.MobSkillRow;
    public var isSlashing: Bool;
    @:s public var bulletProtec: en.Bullet;

    public function new(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int) {
        super(lvl, x, y, "Samurai", dmgTier, lifeTier);
        this.hei = 48.0;
        this.radius = 18.0;
    }

    public override function initGfx(): Void {
        super.initGfx();
        var lib: SpriteLib = Assets.lib.get("atlas/Samurai.atlas");
        super.initSprite(lib, null, 0.5, 0.5, null, true, null, ImageExtender.toNormalMap(hxd.Res.atlas.Samurai0_n));
        this.spr.get_anim().registerStateAnim("loadParry", 15, null, () -> this.affects[6].length > 0);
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
        this.spr.get_anim().registerTransition("land", "idle", "rise", null, null, null);
        this.spr.get_anim().registerTransition("stun", "idle", "stunIdle", null, null, null);
        this.spr.get_anim().registerTransition("atkA", "idle", "atkAIdle", null, null, null);
        var anim: AnimManager = this.spr.get_anim();
        var value2 = ["idle", "walk", "atkA"];
        var list: Array<String> = ["loadAtkA"];
        for (item in value2) {
            for (item2 in list) {
                anim.registerTransition(item, item2, "idleLoadAtkA", 1.0, false, null);
            }
        }
    }

    public override function initSkills(): Void {
        super.initSkills();
        var initSlash: ((String, String) -> (Void -> Void)) = function(id: String, followUp: String): (Void -> Void) {
        var inf: Rows.MobSkillRow = this.getOldSkillInfos(id);
        var atk: tool.skill.OldMobSkill = this.createOldMobSkill(inf);
        atk.addFrontRect(inf.radius, 4.0, null, null, null);
        atk.canUse = function(): Bool {
        if (this.aTarget != null && this.aTarget.get_pf() == this.get_pf()) {
            return !this.moveBlocked();
        }
        return false;
        };
        atk.dynOnChargeStart = () -> {
        var loop: AnimManager = this.spr.get_anim().play(inf.chargeAnim, null, null).loop(null);
        if (!loop.destroyed && loop.stack.length > 0) {
            loop.stack[loop.stack.length - 1].speed = cast(inf.chargeAnimSpd, Float);
        }
        atk.playChargeSfx(null, null);
        var baseX: Float = (this.cx + this.xr) * 24.0 + this.dir * 4 * 24;
        var endX: Float = (this.cx + this.xr) * 24.0 + this.dir * 24 * (Std.int((inf.radius : Float)) + 1);
        this._level.fx.tailLineFree(baseX, (this.cy + this.yr) * 24.0 - this.hei * 0.5, endX, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 56831, 1.0, 1.0, 0.5);
        return;
        };
        atk.dynOnAnnounce = function(): Void {
        var baseX: Float = (this.cx + this.xr) * 24.0 + this.dir * 4 * 24;
        var endX: Float = (this.cx + this.xr) * 24.0 + this.dir * 24 * (Std.int((inf.radius : Float)) + 1);
        this._level.fx.tailLineFree(baseX, (this.cy + this.yr) * 24.0 - this.hei * 0.5, endX, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 16768256, 1.0, 1.0, 0.5);
        };
        atk.dynOnAttackAnim = () -> {
        var play: AnimManager = this.spr.get_anim().play(inf.execAnim, null, null);
        if (!play.destroyed && play.stack.length > 0) {
            play.stack[play.stack.length - 1].speed = cast(inf.execAnimSpd, Float);
        }
        play.stopOnLastFrame();
        atk.playReleaseSfx(null, null);
        return;
        };
        var dynOnChargeComplete: (Void -> Void) = function(): Void {
        var e: tool.Team.TeamIterator;
        var flag: Bool;
        var levelMap: LevelMap;
        var sightCheckCase: Bool;
        var levelMap2: LevelMap;
        var flag2: Bool;
        var levelMap3: LevelMap;
        var flag3: Bool;
        var levelMap4: LevelMap;
        var flag4: Bool;
        var n: Int;
        var levelMap5: LevelMap;
        var flag5: Bool;
        var levelMap6: LevelMap;
        var flag6: Bool;
        var levelMap7: LevelMap;
        var flag7: Bool;
        var n2: Int;
        var flag8: Bool;
        var levelMap8: LevelMap;
        var flag9: Bool;
        var levelMap9: LevelMap;
        var flag10: Bool;
        var levelMap10: LevelMap;
        var flag11: Bool;
        var n3: Int;
        var levelMap11: LevelMap;
        var flag12: Bool;
        var levelMap12: LevelMap;
        var flag13: Bool;
        var levelMap13: LevelMap;
        var flag14: Bool;
        var n6: Int;
        var isPositionEmptyWithoutOneWay: ((Int, Int) -> Bool);
        var inf2: Rows.MobSkillRow;
        var absDiff: Float;
        var left: Int;
        var value2: Float;
        var flag15: Bool;
        this.isSlashing = true;
        this._level.fx.playWeaponFx(this, "fxSaberA", (atk.getCastSpeed()), null, null, null);
        this._level.fx.dash(this, this.dir, 7628951);
        tool.OnionSkin.fromEntity(this, null, 2654423, 1, false);
        var x: Int = Std.int((this.dir == -1 ? this.cx - inf.radius : this.cx + inf.radius));
        if (this.get_pf() != null) {
            var fn: ((Int, Int) -> Int) = (this.dir == -1 ? MLib.max : MLib.min);
            var pf: Platform = this.get_pf();
            x = fn((this.dir == -1 ? pf.left : pf.left + pf.wid - 1), x);
        }
        var res: HitResult = HitResult.Miss;
        if (this._team == null) {
            e = null;
        } else {
            var team: tool.Team = this._team;
            e = team.opponentsIterator.reset(team);
        }
        while (e.hasNext()) {
            var e: Entity = e.next();
            if (atk.getTouchingAreaFor(e) != null) {
                var rtFlag:Bool = false;
                var rtLimit:Null<Int> = null;
                var this2: Entity = this;
                if (Std.is(e, en.inter.Door) || Std.is(e, en.active.EtheralDoorSocle)) {
                    if (this._level == null) {
                        levelMap = null;
                    } else {
                        levelMap = this._level.map;
                    }
                    var e1Cx: Int = e.cx;
                    var e1Cy: Int = e.cy;
                    if (e1Cx >= 0 && e1Cx < levelMap.wid && e1Cy >= 0 && e1Cy < levelMap.hei) {
                        flag = levelMap.collisions[e1Cx + e1Cy * levelMap.wid] & 1 != 0;
                    } else {
                        flag = true;
                    }
                } else {
                    flag = false;
                }
                if (flag) {
                    sightCheckCase = (!this.sightCheckCase((e.cx - 1), e.cy, (null : Null<Int>)) ? this.sightCheckCase((e.cx + 1), e.cy, (null : Null<Int>)) : true);
                } else {
                    var cx: Int = Std.int((this.cx + this.xr) * 24.0 / 24.0);
                    var cy3: Float = this.cy;
                    var this3: en.mob.Samurai = this;
                    var value3: Float = (cy3 + this3.yr) * 24.0;
                    var this4: en.mob.Samurai = this;
                    var n8: Int = Std.int((value3 - this4.hei * 0.5) / 24.0);
                    var e1Cx5: Float = e.cx;
                    var n9: Int = Std.int((e1Cx5 + e.xr) * 24.0 / 24.0);
                    var e1Cy5: Float = e.cy;
                    var value4: Float = (e1Cy5 + e.yr) * 24.0;
                    var n10: Int = Std.int((value4 - e.hei * 0.5) / 24.0);
                    if (rtLimit != null) {
                        var n11: Int = cx;
                        var n4: Int = n8;
                        var n5: Int = n9;
                        var n12: Int = n10;
                        if (this2._level == null) {
                            levelMap2 = null;
                        } else {
                            levelMap2 = this2._level.map;
                        }
                        flag3 = cx >= 0 && cx < levelMap2.wid && n8 >= 0 && n8 < levelMap2.hei && (!levelMap2.hasColl(cx, n8) || levelMap2.collisions[cx + n8 * levelMap2.wid] & 4 != 0) || rtFlag && ({
                            var oneWayMap: LevelMap = (this2._level == null ? null : this2._level.map);
                            cx >= 0 && cx < oneWayMap.wid && n8 >= 0 && n8 < oneWayMap.hei && oneWayMap.collisions[cx + n8 * oneWayMap.wid] & 8 != 0 && (!oneWayMap.hasColl(cx, n8 + 1) || ({ var probeY: Int = n8 - 1; cx >= 0 && cx < oneWayMap.wid && probeY >= 0 && probeY < oneWayMap.hei && oneWayMap.collisions[cx + probeY * oneWayMap.wid] & 512 != 0; }));
                        });
                        if (!flag3) {
                            if (this2._level == null) {
                                levelMap4 = null;
                            } else {
                                levelMap4 = this2._level.map;
                            }
                            var rtLimit2: Int = cast(rtLimit, Int);
                            var cellIdx: Int = cx + n8 * levelMap4.wid;
                            if (cellIdx >= levelMap4.fastSpots.length) {
                                flag4 = false;
                            } else {
                                var fastSpot: SpotFlags = levelMap4.fastSpots[cellIdx];
                                if (fastSpot != null && (rtLimit2 > 31 ? fastSpot.high : fastSpot.low) & 1 << rtLimit2 != 0) { flag4 = true; } else { flag4 = false; }
                            }
                        } else {
                            flag4 = true;
                        }
                        if (flag4) {
                            if (this2._level == null) {
                                levelMap5 = null;
                            } else {
                                levelMap5 = this2._level.map;
                            }
                            flag6 = n9 >= 0 && n9 < levelMap5.wid && n10 >= 0 && n10 < levelMap5.hei && (!levelMap5.hasColl(n9, n10) || levelMap5.collisions[n9 + n10 * levelMap5.wid] & 4 != 0) || rtFlag && ({
                                var oneWayMap: LevelMap = (this2._level == null ? null : this2._level.map);
                                n9 >= 0 && n9 < oneWayMap.wid && n10 >= 0 && n10 < oneWayMap.hei && oneWayMap.collisions[n9 + n10 * oneWayMap.wid] & 8 != 0 && (!oneWayMap.hasColl(n9, n10 + 1) || ({ var probeY: Int = n10 - 1; n9 >= 0 && n9 < oneWayMap.wid && probeY >= 0 && probeY < oneWayMap.hei && oneWayMap.collisions[n9 + probeY * oneWayMap.wid] & 512 != 0; }));
                            });
                            if (!flag6) {
                                if (this2._level == null) {
                                    levelMap7 = null;
                                } else {
                                    levelMap7 = this2._level.map;
                                }
                                var rtLimit3: Int = cast(rtLimit, Int);
                                var cellIdx: Int = n9 + n10 * levelMap7.wid;
                                if (cellIdx >= levelMap7.fastSpots.length) {
                                    flag7 = false;
                                } else {
                                    var fastSpot2: SpotFlags = levelMap7.fastSpots[cellIdx];
                                    if (fastSpot2 != null && (rtLimit3 > 31 ? fastSpot2.high : fastSpot2.low) & 1 << rtLimit3 != 0) { flag7 = true; } else { flag7 = false; }
                                }
                            } else {
                                flag7 = true;
                            }
                            flag8 = !flag7;
                        } else {
                            flag8 = true;
                        }
                        if (flag8) {
                            sightCheckCase = false;
                        } else {
                            var diff: Int = n10 - n8;
                            var diff2: Int = n9 - cx;
                            var absDiff: Int = (diff < 0 ? -diff : diff);
                            var absDiff2: Int = (diff2 < 0 ? -diff2 : diff2);
                            var flag16: Bool = absDiff > absDiff2;
                            if (flag16) {
                                n11 = n8;
                                n4 = cx;
                                n5 = n10;
                                n12 = n9;
                            }
                            if (n5 < n11) {
                                var n19: Int = n11;
                                n11 = n5;
                                n5 = n19;
                                var n20: Int = n4;
                                n4 = n12;
                                n12 = n20;
                            }
                            var diff3: Int = n5 - n11;
                            var diff4: Int = n12 - n4;
                            var absDiff3: Int = Math.floor(((diff4 < 0 ? -diff4 : diff4) : Int));
                            var n24: Int = Math.floor(diff3 / 2.0);
                            var n25: Int = n4;
                            var n26: Int = (n4 < n12 ? 1 : -1);
                            var sightCheckCase2: Bool = true;
                            if (flag16) {
                                for (i in n11...n5 + 1) {
                                    if (this2._level == null) {
                                        levelMap8 = null;
                                    } else {
                                        levelMap8 = this2._level.map;
                                    }
                                    flag10 = n25 >= 0 && n25 < levelMap8.wid && i >= 0 && i < levelMap8.hei && (!levelMap8.hasColl(n25, i) || levelMap8.collisions[n25 + i * levelMap8.wid] & 4 != 0) || rtFlag && ({
                                        var oneWayMap: LevelMap = (this2._level == null ? null : this2._level.map);
                                        n25 >= 0 && n25 < oneWayMap.wid && i >= 0 && i < oneWayMap.hei && oneWayMap.collisions[n25 + i * oneWayMap.wid] & 8 != 0 && (!oneWayMap.hasColl(n25, i + 1) || ({ var probeY: Int = i - 1; n25 >= 0 && n25 < oneWayMap.wid && probeY >= 0 && probeY < oneWayMap.hei && oneWayMap.collisions[n25 + probeY * oneWayMap.wid] & 512 != 0; }));
                                    });
                                    if (!flag10) {
                                        if (this2._level == null) {
                                            levelMap10 = null;
                                        } else {
                                            levelMap10 = this2._level.map;
                                        }
                                        var rtLimit4: Int = cast(rtLimit, Int);
                                        var cellIdx: Int = n25 + i * levelMap10.wid;
                                        if (cellIdx >= levelMap10.fastSpots.length) {
                                            flag11 = false;
                                        } else {
                                            var fastSpot3: SpotFlags = levelMap10.fastSpots[cellIdx];
                                            if (fastSpot3 != null && (rtLimit4 > 31 ? fastSpot3.high : fastSpot3.low) & 1 << rtLimit4 != 0) { flag11 = true; } else { flag11 = false; }
                                        }
                                    } else {
                                        flag11 = true;
                                    }
                                    if (!flag11) {
                                        sightCheckCase2 = false;
                                        break;
                                    }
                                    var diff: Int = n24 - absDiff3;
                                    n24 = diff;
                                    if (diff < 0) {
                                        n25 += n26;
                                        n24 += diff3;
                                    }
                                }
                            } else {
                                for (i2 in n11...n5 + 1) {
                                    if (this2._level == null) {
                                        levelMap11 = null;
                                    } else {
                                        levelMap11 = this2._level.map;
                                    }
                                    flag13 = i2 >= 0 && i2 < levelMap11.wid && n25 >= 0 && n25 < levelMap11.hei && (!levelMap11.hasColl(i2, n25) || levelMap11.collisions[i2 + n25 * levelMap11.wid] & 4 != 0) || rtFlag && ({
                                        var oneWayMap: LevelMap = (this2._level == null ? null : this2._level.map);
                                        i2 >= 0 && i2 < oneWayMap.wid && n25 >= 0 && n25 < oneWayMap.hei && oneWayMap.collisions[i2 + n25 * oneWayMap.wid] & 8 != 0 && (!oneWayMap.hasColl(i2, n25 + 1) || ({ var probeY: Int = n25 - 1; i2 >= 0 && i2 < oneWayMap.wid && probeY >= 0 && probeY < oneWayMap.hei && oneWayMap.collisions[i2 + probeY * oneWayMap.wid] & 512 != 0; }));
                                    });
                                    if (!flag13) {
                                        if (this2._level == null) {
                                            levelMap13 = null;
                                        } else {
                                            levelMap13 = this2._level.map;
                                        }
                                        var rtLimit5: Int = cast(rtLimit, Int);
                                        var cellIdx: Int = i2 + n25 * levelMap13.wid;
                                        if (cellIdx >= levelMap13.fastSpots.length) {
                                            flag14 = false;
                                        } else {
                                            var fastSpot4: SpotFlags = levelMap13.fastSpots[cellIdx];
                                            if (fastSpot4 != null && (rtLimit5 > 31 ? fastSpot4.high : fastSpot4.low) & 1 << rtLimit5 != 0) { flag14 = true; } else { flag14 = false; }
                                        }
                                    } else {
                                        flag14 = true;
                                    }
                                    if (!flag14) {
                                        sightCheckCase2 = false;
                                        break;
                                    }
                                    var diff: Int = n24 - absDiff3;
                                    n24 = diff;
                                    if (diff < 0) {
                                        n25 += n26;
                                        n24 += diff3;
                                    }
                                }
                            }
                            sightCheckCase = sightCheckCase2;
                        }
                    } else {
                        var n31: Int = cx;
                        var n32: Int = n8;
                        var n33: Int = n9;
                        var n34: Int = n10;
                        if (rtFlag) {
                            isPositionEmptyWithoutOneWay = this.isPositionEmptyWithoutOneWay;
                        } else {
                            isPositionEmptyWithoutOneWay = this.isPositionEmpty;
                        }
                        if (isPositionEmptyWithoutOneWay(cx, n8) && isPositionEmptyWithoutOneWay(n9, n10)) {
                            var diff: Int = n10 - n8;
                            var diff2: Int = n9 - cx;
                            var absDiff: Int = (diff < 0 ? -diff : diff);
                            var absDiff2: Int = (diff2 < 0 ? -diff2 : diff2);
                            var flag18: Bool = absDiff > absDiff2;
                            if (flag18) {
                                n31 = n8;
                                n32 = cx;
                                n33 = n10;
                                n34 = n9;
                            }
                            if (n33 < n31) {
                                var n39: Int = n31;
                                n31 = n33;
                                n33 = n39;
                                var n40: Int = n32;
                                n32 = n34;
                                n34 = n40;
                            }
                            var diff3: Int = n33 - n31;
                            var diff4: Int = n34 - n32;
                            var absDiff3: Int = Math.floor(((diff4 < 0 ? -diff4 : diff4) : Int));
                            var n44: Int = Math.floor(diff3 / 2.0);
                            var n45: Int = n32;
                            var n46: Int = (n32 < n34 ? 1 : -1);
                            var sightCheckCase2: Bool = true;
                            if (flag18) {
                                for (i3 in n31...n33 + 1) {
                                    if (!isPositionEmptyWithoutOneWay(n45, i3)) {
                                        sightCheckCase2 = false;
                                        break;
                                    }
                                    var diff: Int = n44 - absDiff3;
                                    n44 = diff;
                                    if (diff < 0) {
                                        n45 += n46;
                                        n44 += diff3;
                                    }
                                }
                            } else {
                                for (i4 in n31...n33 + 1) {
                                    if (!isPositionEmptyWithoutOneWay(i4, n45)) {
                                        sightCheckCase2 = false;
                                        break;
                                    }
                                    var diff: Int = n44 - absDiff3;
                                    n44 = diff;
                                    if (diff < 0) {
                                        n45 += n46;
                                        n44 += diff3;
                                    }
                                }
                            }
                            sightCheckCase = sightCheckCase2;
                        } else {
                            sightCheckCase = false;
                        }
                    }
                }
            } else {
                sightCheckCase = false;
            }
            if (sightCheckCase) {
                if (this.isTargetReachable(x, e)) {
                    var this5: en.mob.Samurai = this;
                    inf2 = inf;
                    var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMobAndHit(this5, inf2.power, null, e);
                    if (Std.is(e, en.Hero)) {
                        res = a.hitResult;
                    }
                }
            }
        }
        var dis: Int = Std.int(cast(inf.props.distance, Float));
        switch (res) {
            case Normal, Critical:
                x = this.aTarget.cx + this.dir * dis;
            case Partial, Block:
                x = this.aTarget.cx - this.dir;
            default:
                x = this.cx + this.dir * Std.int((inf.radius - dis : Float));
        }
        if (this.get_pf() != null) {
            var fn2: ((Int, Int) -> Int) = (this.dir == -1 ? MLib.max : MLib.min);
            var pf2: Platform = this.get_pf();
            x = fn2((this.dir == -1 ? pf2.left : pf2.left + pf2.wid - 1), x);
        }
        var oldX: Int = this.cx;
        this.setPosCase(x, this.cy, null, null);
        this._level.fx.tailLineFree((oldX + this.dir * 2 + 0.5) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, (this.cx + this.xr) * 24.0 + this.dir * 2 * 24, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 14483456, 1.0, 2.0, 1.0);
        if (res != HitResult.Block && res != HitResult.Partial) {
            var dx: Float = this.dir * 0.4;
            if (this.life > 0 && !this.destroyed) {
                var signDx: Int = (dx > 0.0 ? 1 : -1);
                var value6: Float = 0.5 + (this.dx + this.bdx + (dx < 0.0 ? -dx : dx)) * 5.0;
                if (this.get_pf() == null) {
                    absDiff = 0.0;
                } else {
                    var cellX: Float = this.cx + this.xr;
                    if (signDx == -1) {
                        left = this.get_pf().left;
                    } else {
                        var pf3: Platform = this.get_pf();
                        left = pf3.left + pf3.wid - 1 + 1;
                    }
                    absDiff = hxd.Math.abs((cellX - left : Float));
                }
                if (value6 < absDiff) {
                    this.bump(dx, 0.0, true);
                }
            }
        }
        var dx: Int = this.cx - oldX;
        var dist: Int = (dx < 0 ? -dx : dx);
        var count: Int = 2;
        for (dx in 0...dist * count) {
            var fx3: Fx = this._level.fx;
            var this6: en.mob.Samurai = this;
            var this7: en.mob.Samurai = this;
            fx3.minimothGroundSparks(this6, 16477444, 6, dx * -this7.dir * 24 / count);
        }
        if (followUp != null) {
            var aTarget: Entity = this.aTarget;
            flag15 = (aTarget == null ? this.dir : ((this.cx + this.xr) * 24.0 > (aTarget.cx + aTarget.xr) * 24.0 ? -1 : 1)) != this.dir;
        } else {
            flag15 = false;
        }
        if (flag15) {
            this.cd.setF("turnAround", inf.lockAiAfter * this.cd.baseFps, false);
            var oldSkill: OldSkill = this.getOldSkill(followUp);
            if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
                throw "Not a OldMobSkill: " + followUp;
            }
            this.queueAttack((Std.downcast(oldSkill, tool.skill.OldMobSkill)), true, null);
        }
        this.isSlashing = false;
        };
        atk.dynOnChargeComplete = dynOnChargeComplete;
        return dynOnChargeComplete;
    };
        initSlash("slash", "backSlash");
        initSlash("backSlash", null);
        this.stanceInf = super.getOldSkillInfos("defensiveStance");
    }

    public function isTargetReachable(x: Int, e: Entity): Bool {
        if (this.dir == 1) {
            return x >= e.cx && e.cx >= this.cx;
        }
        return e.cx >= x && e.cx <= this.cx;
    }

    public override function behaviourAi(): Void {
        super.behaviourAi();
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        if (this.life > 0 && !this.destroyed && !super.aiLocked()) {
            if (this.affects[8].length <= 0) {
                if (this.affects[23].length <= 0) {
                    var chargingSkill: OldSkill;
                    chargingSkill = null;
                    for (s in this.oldSkills) {
                        if (s.chargeF > 0.0) {
                            chargingSkill = s;
                            break;
                        }
                    }
                    for (b in this._level.getEntities(en.Bullet)) {
                        var inRange: Bool;
                        if (b.dir == ((b.cx + b.xr) * 24.0 > (this.cx + this.xr) * 24.0 ? -1 : 1)) {
                            var dx: Float;
                            dx = b.cx + b.xr - (this.cx + this.xr);
                            inRange = (dx < 0.0 ? -dx : dx) <= this.stanceInf.radius;
                        } else {
                            inRange = false;
                        }
                        var inRange2: Bool;
                        if (inRange) {
                            var dy: Float;
                            dy = b.cy + b.yr - (this.cy + this.yr);
                            inRange2 = (dy < 0.0 ? -dy : dy) <= cast(this.stanceInf.props.height, Float);
                        } else {
                            inRange2 = false;
                        }
                        if (inRange2) {
                            if (chargingSkill == null || (chargingSkill.chargeF > 0.0 ? chargingSkill.framesToSec(chargingSkill.chargeF) : 0.0) > Const.value0("MobAttackAnnounce")) {
                                if (chargingSkill != null) {
                                    chargingSkill.interrupt();
                                }
                                this.bulletProtec = b;
                                var dirToBullet: Int = (b == null ? this.dir : ((this.cx + this.xr) * 24.0 > (b.cx + b.xr) * 24.0 ? -1 : 1));
                                var newDir: Int = (dirToBullet >= 0 ? 1 : -1);
                                if (this.onDirChange != null && this.dir != newDir) {
                                    this.onDirChange(newDir);
                                }
                                @:bypassAccessor this.dir = newDir;
                                this.spr.get_anim().stopWithStateAnims();
                                super.setAffectS(6, this.stanceInf.coolDown);
                                super.lockAiS(this.stanceInf.coolDown);
                                break;
                            }
                        }
                    }
                }
            }
        }
        if (this.affects[6].length > 0 && this.bulletProtec != null) {
            if (this.affects[8].length <= 0) {
                var bulletProtec: en.Bullet;
                bulletProtec = this.bulletProtec;
                var dirToBullet2: Int = (bulletProtec == null ? this.dir : ((this.cx + this.xr) * 24.0 > (bulletProtec.cx + bulletProtec.xr) * 24.0 ? -1 : 1));
                var newDir2: Int = (dirToBullet2 >= 0 ? 1 : -1);
                if (this.onDirChange != null && this.dir != newDir2) {
                    this.onDirChange(newDir2);
                }
                @:bypassAccessor this.dir = newDir2;
            }
        }
        var flag3: Bool;
        if (!super.aiLocked()) {
            var anim: AnimManager = this.spr.get_anim();
            flag3 = (anim.destroyed || anim.stack.length <= 0) && anim.spr.frame == anim.spr.totalFrames() - 1;
        } else {
            flag3 = false;
        }
        if (flag3) {
            if (this.dx != 0.0) {
                var anim2: AnimManager;
                anim2 = this.spr.get_anim();
                anim2.play("walk", null, null).loop(null);
                if (!anim2.destroyed && anim2.stack.length > 0) {
                    anim2.stack[anim2.stack.length - 1].playDuration = 1.0;
                }
            } else {
                var anim3: AnimManager;
                anim3 = this.spr.get_anim();
                anim3.play("idle", null, null).loop(null);
                if (!anim3.destroyed && anim3.stack.length > 0) {
                    anim3.stack[anim3.stack.length - 1].playDuration = 1.0;
                }
            }
        }
    }

    public override function onTouch(e: Entity): Void {
        super.onTouch(e);
        if (Std.is(e, en.Bullet)) {
            if (this.affects[6].length > 0) {
                var dx: Float;
                dx = -this.dir * 0.1;
                if (this.life > 0 && !this.destroyed) {
                    var signDx: Int;
                    signDx = (dx > 0.0 ? 1 : -1);
                    var value2: Float;
                    value2 = 0.5 + (this.dx + this.bdx + (dx < 0.0 ? -dx : dx)) * 5.0;
                    var absDiff: Float;
                    if (!(super.get_pf() == null)) {
                        var cellX: Float;
                        cellX = this.cx + this.xr;
                        var left: Int;
                        if (signDx == -1) {
                            left = super.get_pf().left;
                        } else {
                            var pf: Platform;
                            pf = super.get_pf();
                            left = pf.left + pf.wid - 1 + 1;
                        }
                        var diff: Float;
                        diff = cellX - left;
                        absDiff = (diff < 0.0 ? -diff : diff);
                    } else {
                        absDiff = 0.0;
                    }
                    if (value2 < absDiff) {
                        super.bump(dx, 0.0, true);
                    }
                }
                this._level.fx.hitLines((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, this.dir, 16777215, null);
            }
        }
    }

    public override function onDamage(a: tool.atk.AttackData): Void {
        super.onDamage(a);
        if (this.life <= 0 && this.isSlashing && a.hasTag(13)) {
            super.setPosCase(this.aTarget.cx - this.dir, this.cy, null, null);
        }
    }

    public override function onCooldownEnd(k: String, subIndex: Int): Void {
        super.onCooldownEnd(k, subIndex);
        var flag: Bool;
        if (k == "turnAround" && this.aTarget != null) {
            var aTarget2: Entity = this.aTarget;
            var dir: Int = (aTarget2 == null ? this.dir : ((aTarget2.cx + aTarget2.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1));
            flag = dir == -this.dir;
        } else {
            flag = false;
        }
        var inRange: Bool;
        if (flag) {
            var aTarget3: Entity = this.aTarget;
            var dx: Float = aTarget3.cx + aTarget3.xr - (this.cx + this.xr);
            inRange = (dx < 0.0 ? -dx : dx) <= super.getOldSkillInfos("backSlash").radius;
        } else {
            inRange = false;
        }
        if (inRange) {
            var dir2: Int = (-this.dir >= 0 ? 1 : -1);
            if (this.onDirChange != null && this.dir != dir2) {
                this.onDirChange(dir2);
            }
            @:bypassAccessor this.dir = dir2;
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.Samurai.__eclids;
    }
}
