// This file has been completely decompiled.
package en.mob;

import level.LevelMap;
import level.LevelTypes.SpotFlags;
import level.Platform;
import libs.heaps.HParticle;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.AnimManager.AnimInstance;
import libs.heaps.slib.HSprite;
import libs.misc.Bresenham;
import libs.misc.Tweenie.TType;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;

class Blobby extends en.Mob {
    public static var __eclids: Array<Int> = [2953, 32068, 38538];

    public function new(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int) {
        super(lvl, x, y, "Blobby", dmgTier, lifeTier);
        this.hei = 48.0;
        this.radius = 36.0;
        this.pfEndMinDist = 2;
    }

    @:generated public static function create(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int): en.mob.Blobby {
        var e: en.mob.Blobby = new en.mob.Blobby(lvl, x, y, dmgTier, lifeTier);
        e.init();
        return e;
    }

    public override function get_shootX(): Float {
        return (this.cx + this.xr) * 24.0 + this.dir * 60;
    }

    public override function get_shootY(): Float {
        return (this.cy + this.yr) * 24.0 - 45.0;
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.initSprite(Assets.lib.get("atlas/blobby.atlas"), null, 0.55, 0.5, null, true, null, null);
        this.spr.get_anim().registerStateAnim("fall", 11, 0.5, function(): Bool {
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
            return false;
        }
        return !(this.collisionMode == CollisionMode.Ladder || this.collisionMode == CollisionMode.WallGrab);
    });
        this.spr.get_anim().registerStateAnim("stun", 10, 0.5, () -> this.affects[8].length > 0 && this.getHighestAffectDurationS(8) > 0.15);
        this.spr.get_anim().registerStateAnim("land", 9, 0.5, function(): Bool {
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
        this.spr.get_anim().registerStateAnim("walk", 1, 0.5, this.isWalking);
        this.spr.get_anim().registerStateAnim("idle", 0, 0.5, null);
        this.spr.get_anim().registerTransition("land", "idle", "rise", 0.5, null, null);
        this.spr.get_anim().registerTransition("stun", "idle", "stunIdle", 0.5, null, null);
    }

    public override function setElite(disableEliteSkill: Bool): Void {
        super.setElite(disableEliteSkill);
        this.spr.get_anim().setStateAnimSpeed("walk", 2.0);
    }

    public override function initSkills(): Void {
        super.initSkills();
        var inf: Rows.MobSkillRow = super.getOldSkillInfos("teleport");
        var atk: tool.skill.OldMobSkill = super.createOldMobSkill(inf);
        atk.addSurroundingCircle(inf.radius);
        atk.canUse = () -> {
            var aTarget2: Entity = this.aTarget;
            var dist: Float;
            if (aTarget2 == null) {
                dist = 99999.0;
            } else {
                var distSq: Float;
                if (aTarget2 == null) {
                    distSq = 99999.0;
                } else {
                    var scale=0.020833333333333332;            var dx: Float = this.cx + this.xr - (aTarget2.cx + aTarget2.xr);
                    var centerY: Float = this.cy + this.yr - scale * this.hei - (aTarget2.cy + aTarget2.yr - scale * aTarget2.hei);
                    distSq = dx * dx + centerY * centerY;
                }
                dist = Math.sqrt(distSq);
            }
            var propsDistance: Float = cast(inf.props.distance, Float);
            if (!(dist >= propsDistance)) {
                return this.aTarget.get_pf() != null && this.aTarget.get_pf() != this.get_pf();
            }
            return true;
        };
        atk.canUseOn = (e) -> Std.is(e, en.Hero);
        atk.dynOnChargeStart = function():Void {
            this.setAffectS(5, inf.charge + inf.lockAiAfter);
            var _tween: Tween = this.tw.createS(this.sprScaleY, 0.0, TType.TElasticStart, inf.charge);
            var fn: (Void -> Float) = function(): Float {return this.sprScaleX=2.0-this.sprScaleY;};
            var fn2: (Void -> Void);
            fn2 = fn;
            _tween.update(fn2);
            this.delayer.addS(null, function() {
                var fx2: Fx = this._level.fx;
                var cellX: Float = this.cx + this.xr;
                var fastSpot: Float = this.cy + this.yr;
                var radius: Float = this.radius;
                if (this._infos == null) {
                    var mobData: Rows.MobRow = Data.mob.byId.get(this.type);
                    this._infos = mobData;
                }
                var flesh: Null<Int> = this._infos.flesh1;
                if (this._infos == null) {
                    var mobData: Rows.MobRow = Data.mob.byId.get(this.type);
                    this._infos = mobData;
                }
                fx2.dirtExplosion(cellX * 24.0, fastSpot * 24.0, radius, cast(flesh, Int), cast(this._infos.flesh2, Int), true);
            }, cast(inf.props.delay, Float));
            this.spr.get_anim().play("stunIdle", null, null).stopOnLastFrame().reverse();
            atk.playChargeSfx(null, null);
        };
        atk.dynOnChargeComplete = function():Void {
            var propsRange: Float = cast(inf.props.range, Int);
            var dh: tool.DecisionHelper<h2d.col.IPoint> = new tool.DecisionHelper((cast Bresenham.getDisc(this.aTarget.cx, this.aTarget.cy, Std.int(propsRange)) : Array<h2d.col.IPoint>));
            for (i2 in 0...dh.elementsCount) {
                var out: Bool;
                out = dh.all[i2].out;
                var flag2: Bool;
                if (!out) {
                    var all: tool.DecisionHelper.DecisionElement<h2d.col.IPoint>;
                    all = dh.all[i2];
                    var item2: h2d.col.IPoint;
                    item2 = all.item;
                    var levelMap: LevelMap = (this._level == null ? null : this._level.map);
                    var spotK2:Int=17;                var cellIdx: Int;
                    cellIdx = item2.x + item2.y * levelMap.wid;
                    var flag3: Bool;
                    if (cellIdx >= levelMap.fastSpots.length) {
                        flag3 = false;
                    } else {
                        var fastSpot: SpotFlags;
                        fastSpot = levelMap.fastSpots[cellIdx];
                        if (fastSpot != null && (spotK2 > 31 ? fastSpot.high : fastSpot.low) & 1 << spotK2 != 0) { flag3 = true; } else { flag3 = false; }
                    }
                    var flag4: Bool;
                    if (!flag3) {
                        var levelMap: LevelMap = (this._level == null ? null : this._level.map);
                        var x2: Int;
                        x2 = item2.x;
                        var aboveItemY: Int;
                        aboveItemY = item2.y - 1;
                        var flag6: Bool;
                        if (x2 >= 0 && x2 < levelMap.wid && aboveItemY >= 0 && aboveItemY < levelMap.hei) {
                            flag6 = levelMap.collisions[x2 + aboveItemY * levelMap.wid] & 1 != 0;
                        } else {
                            flag6 = true;
                        }
                        flag4 = !flag6;
                    } else {
                        flag4 = false;
                    }
                    var flag7: Bool;
                    if (flag4) {
                        var levelMap2: LevelMap = (this._level == null ? null : this._level.map);
                        var x3: Int;
                        x3 = item2.x;
                        var y3: Int;
                        y3 = item2.y;
                        var flag8: Bool;
                        if (x3 >= 0 && x3 < levelMap2.wid && y3 >= 0 && y3 < levelMap2.hei) {
                            flag8 = levelMap2.collisions[x3 + y3 * levelMap2.wid] & 1 != 0;
                        } else {
                            flag8 = true;
                        }
                        flag7 = !flag8;
                    } else {
                        flag7 = false;
                    }
                    var fn: Bool;
                    if (flag7) {
                        var levelMap3: LevelMap = (this._level == null ? null : this._level.map);
                        var x4: Int;
                        x4 = item2.x;
                        var belowItemY: Int;
                        belowItemY = item2.y + 1;
                        if (x4 >= 0 && x4 < levelMap3.wid && belowItemY >= 0 && belowItemY < levelMap3.hei) {
                            fn = levelMap3.collisions[x4 + belowItemY * levelMap3.wid] & 1 != 0;
                        } else {
                            fn = true;
                        }
                    } else {
                        fn = false;
                    }
                    flag2 = !fn;
                } else {
                    flag2 = false;
                }
                if (flag2) {
                    dh.all[i2].out = true;
                }
            }
            for (i3 in 0...dh.elementsCount) {
                var flag9: Bool;
                if (!dh.all[i3].out) {
                    var all2: tool.DecisionHelper.DecisionElement<h2d.col.IPoint>;
                    all2 = dh.all[i3];
                    var item5: h2d.col.IPoint;
                    item5 = all2.item;
                    var levelMap4: LevelMap = (this._level == null ? null : this._level.map);
                    var platformGrid:Platform=levelMap4.platformGrid[item5.x+(item5.y+1)*levelMap4.wid];
                    flag9 = platformGrid == null || platformGrid.wid < 3 || item5.x - platformGrid.left < 2 || platformGrid.left + platformGrid.wid - 1 - item5.x < 2;
                } else {
                    flag9 = false;
                }
                if (flag9) {
                    dh.all[i3].out = true;
                }
            }
            for (i4 in 0...dh.elementsCount) {
                if (!dh.all[i4].out) {
                    var all3: tool.DecisionHelper.DecisionElement<h2d.col.IPoint>;
                    all3 = dh.all[i4];
                    var score2: Float;
                    score2 = all3.score;
                    var all4: tool.DecisionHelper.DecisionElement<h2d.col.IPoint>;
                    all4 = dh.all[i4];
                    var item7: h2d.col.IPoint;
                    item7 = all4.item;
                    var checkSpecial:Bool=false;var flag:Null<Int>=null;                var this2: Entity;
                    this2 = this;
                    var n4: Int;
                    n4 = item7.x;
                    var n5: Int;
                    n5 = item7.y;
                    var cx: Int;
                    cx = this.aTarget.cx;
                    var cy: Int;
                    cy = this.aTarget.cy;
                    var levelMap6: LevelMap = (this2._level == null ? null : this2._level.map);
                    var flag10: Bool;
                    if (levelMap6 == null) {
                        flag10 = true;
                    } else {
                        var levelMap7: LevelMap = (this2._level == null ? null : this2._level.map);
                        var levelMap8: LevelMap;
                        var list: Array<Int>;
                        var n6: Int;
                        var n7: Int;
                        var collision: Int;
                        var flag11: Bool;
                        if (!(n4 >= 0 && n4 < levelMap7.wid && n5 >= 0 && n5 < levelMap7.hei && (!levelMap7.hasColl(n4,n5) || levelMap7.collisions[n4 + n5 * levelMap7.wid] & 4 != 0))){
                            if(checkSpecial){
                                if (this2._level == null) {
                                    levelMap8 = null;
                                } else {
                                    levelMap8 = this2._level.map;
                                }
                                if (n4 >= 0 && n4 < levelMap8.wid && n5 >= 0 && n5 < levelMap8.hei) {
                                    collision =levelMap8.collisions[n4+n5*levelMap8.wid];
                                    if (collision & 8 != 0) {
                                        if (levelMap8.hasColl(n4, n5 + 1)) {
                                            var above=n5-1;                                                flag11 = n4 >= 0 && n4 < levelMap8.wid && above >= 0 && above < levelMap8.hei && levelMap8.collisions[n4 + (above) * levelMap8.wid] & 512 != 0;
                                        } else {
                                            flag11 = true;
                                        }
                                    } else {
                                        flag11 = false;
                                    }
                                } else {
                                    flag11 = false;
                                }
                            } else {
                                flag11 = false;
                            }
                        }else{flag11=true;}
                        if (!flag11) {
                            if (flag != null) {
                                var levelMap9: LevelMap = (this2._level == null ? null : this2._level.map);
                                var flag12: Int;
                                flag12 = cast(flag,Int);
                                var cellIdx: Int;
                                cellIdx = n4 + n5 * levelMap9.wid;
                                if (cellIdx >= levelMap9.fastSpots.length) {
                                    flag10 = false;
                                } else {
                                    var fastSpot2: SpotFlags;
                                    fastSpot2 = levelMap9.fastSpots[cellIdx];
                                    var flag13: Bool;
                                    if (fastSpot2 != null && (flag12 > 31 ? fastSpot2.high : fastSpot2.low) & 1 << flag12 != 0) { flag13 = true; } else { flag13 = false; }
                                    flag10 = flag13;
                                }
                            } else {
                                flag10 = false;
                            }
                        } else {
                            flag10 = true;
                        }
                    }
                    var flag14: Bool;
                    if (flag10) {
                        var levelMap10: LevelMap = (this2._level == null ? null : this2._level.map);
                        var flag16: Bool;
                        if (levelMap10 == null) {
                            flag16 = true;
                        } else {
                            var levelMap11: LevelMap = (this2._level == null ? null : this2._level.map);
                            var levelMap12: LevelMap;
                            var list2: Array<Int>;
                            var n9: Int;
                            var n10: Int;
                            var collision2: Int;
                            var flag17: Bool;
                            if (!(cx >= 0 && cx < levelMap11.wid && cy >= 0 && cy < levelMap11.hei && (!levelMap11.hasColl(cx,cy) || levelMap11.collisions[cx + cy * levelMap11.wid] & 4 != 0))){
                                if(checkSpecial){
                                    if (this2._level == null) {
                                        levelMap12 = null;
                                    } else {
                                        levelMap12 = this2._level.map;
                                    }
                                    if (cx >= 0 && cx < levelMap12.wid && cy >= 0 && cy < levelMap12.hei) {
                                        collision2 =levelMap12.collisions[cx+cy*levelMap12.wid];
                                        if (collision2 & 8 != 0) {
                                            if (levelMap12.hasColl(cx, cy + 1)) {
                                                var above=cy-1;                                                    flag17 = cx >= 0 && cx < levelMap12.wid && above >= 0 && above < levelMap12.hei && levelMap12.collisions[cx + (above) * levelMap12.wid] & 512 != 0;
                                            } else {
                                                flag17 = true;
                                            }
                                        } else {
                                            flag17 = false;
                                        }
                                    } else {
                                        flag17 = false;
                                    }
                                } else {
                                    flag17 = false;
                                }
                            }else{flag17=true;}
                            if (!flag17) {
                                if (flag != null) {
                                    var levelMap13: LevelMap = (this2._level == null ? null : this2._level.map);
                                    var flag18: Int;
                                    flag18 = cast(flag,Int);
                                    var cellIdx: Int;
                                    cellIdx = cx + cy * levelMap13.wid;
                                    if (cellIdx >= levelMap13.fastSpots.length) {
                                        flag16 = false;
                                    } else {
                                        var fastSpot3: SpotFlags;
                                        fastSpot3 = levelMap13.fastSpots[cellIdx];
                                        var flag19: Bool;
                                        if (fastSpot3 != null && (flag18 > 31 ? fastSpot3.high : fastSpot3.low) & 1 << flag18 != 0) { flag19 = true; } else { flag19 = false; }
                                        flag16 = flag19;
                                    }
                                } else {
                                    flag16 = false;
                                }
                            } else {
                                flag16 = true;
                            }
                        }
                        flag14 = !flag16;
                    } else {
                        flag14 = true;
                    }
                    var flag20: Bool;
                    if (flag14) {
                        flag20 = false;
                    } else {
                        var diff: Int;
                        diff = cy - n5;
                        var diff2: Int;
                        diff2 = cx - n4;
                        var absDiff: Int;
                        absDiff = (diff < 0 ? -diff : diff);
                        var absDiff2: Int;
                        absDiff2 = (diff2 < 0 ? -diff2 : diff2);
                        var flag21: Bool;
                        flag21 = absDiff > absDiff2;
                        if (flag21){
                            var n18: Int;
                            n18 = n4;
                            n4 = n5;
                            n5 = n18;
                            var cx2: Int;
                            cx2 = cx;
                            cx = cy;
                            cy = cx2;
                        }
                        if (cx < n4) {
                            var cx2: Int;
                            cx2 = n4;
                            n4 = cx;
                            cx = cx2;
                            var cy2: Int;
                            cy2 = n5;
                            n5 = cy;
                            cy = cy2;
                        }
                        var diff3: Int;
                        diff3 = cx - n4;
                        var diff4: Int;
                        diff4 = cy - n5;
                        var absDiff4: Int;
                        var absDiff3: Int = (diff4 < 0 ? -diff4 : diff4);
                        absDiff4 = Math.floor(absDiff3);
                        var n25: Int;
                        n25 = Math.floor(diff3 / 2.0);
                        var n11: Int;
                        n11 = n5;
                        var value6: Int;
                        value6 = (n5 < cy ? 1 : -1);
                        var flag22: Bool;
                        flag22 = true;
                        if (flag21) {
                            var rightCx: Int;
                            rightCx = cx + 1;
                            for (i5 in n4...rightCx) {
                                var levelMap14: LevelMap = (this2._level == null ? null : this2._level.map);
                                var flag15: Bool;
                                if (levelMap14 == null) {
                                    flag15 = true;
                                } else {
                                    var levelMap15: LevelMap = (this2._level == null ? null : this2._level.map);
                                    var levelMap16: LevelMap;
                                    var list3: Array<Int>;
                                    var n27: Int;
                                    var n28: Int;
                                    var collision3: Int;
                                    var flag23: Bool;
                                    if (!(n11 >= 0 && n11 < levelMap15.wid && i5 >= 0 && i5 < levelMap15.hei && (!levelMap15.hasColl(n11,i5) || levelMap15.collisions[n11 + i5 * levelMap15.wid] & 4 != 0))){
                                        if(checkSpecial){
                                            if (this2._level == null) {
                                                levelMap16 = null;
                                            } else {
                                                levelMap16 = this2._level.map;
                                            }
                                            if (n11 >= 0 && n11 < levelMap16.wid && i5 >= 0 && i5 < levelMap16.hei) {
                                                collision3 =levelMap16.collisions[n11+i5*levelMap16.wid];
                                                if (collision3 & 8 != 0) {
                                                    if (levelMap16.hasColl(n11, i5 + 1)) {
                                                        var above=i5-1;                                                            flag23 = n11 >= 0 && n11 < levelMap16.wid && above >= 0 && above < levelMap16.hei && levelMap16.collisions[n11 + (above) * levelMap16.wid] & 512 != 0;
                                                    } else {
                                                        flag23 = true;
                                                    }
                                                } else {
                                                    flag23 = false;
                                                }
                                            } else {
                                                flag23 = false;
                                            }
                                        } else {
                                            flag23 = false;
                                        }
                                    }else{flag23=true;}
                                    if (!flag23) {
                                        if (flag != null) {
                                            var levelMap17: LevelMap = (this2._level == null ? null : this2._level.map);
                                            var flag24: Int;
                                            flag24 = cast(flag,Int);
                                            var cellIdx: Int;
                                            cellIdx = n11 + i5 * levelMap17.wid;
                                            if (cellIdx >= levelMap17.fastSpots.length) {
                                                flag15 = false;
                                            } else {
                                                var fastSpot4: SpotFlags;
                                                fastSpot4 = levelMap17.fastSpots[cellIdx];
                                                var flag25: Bool;
                                                if (fastSpot4 != null && (flag24 > 31 ? fastSpot4.high : fastSpot4.low) & 1 << flag24 != 0) { flag25 = true; } else { flag25 = false; }
                                                flag15 = flag25;
                                            }
                                        } else {
                                            flag15 = false;
                                        }
                                    } else {
                                        flag15 = true;
                                    }
                                }
                                if (!flag15) {
                                    flag22 = false;
                                    break;
                                }
                                var diff: Int;
                                diff = n25 - absDiff4;
                                n25 = diff;
                                if (diff < 0) {
                                    n11 += value6;
                                    n25 += diff3;
                                }
                            }
                        } else {
                            var rightCx: Int;
                            rightCx = cx + 1;
                            for (i6 in n4...rightCx) {
                                var levelMap18: LevelMap = (this2._level == null ? null : this2._level.map);
                                var flag26: Bool;
                                if (levelMap18 == null) {
                                    flag26 = true;
                                } else {
                                    var levelMap19: LevelMap = (this2._level == null ? null : this2._level.map);
                                    var levelMap20: LevelMap;
                                    var list4: Array<Int>;
                                    var n32: Int;
                                    var n33: Int;
                                    var collision4: Int;
                                    var flag27: Bool;
                                    if (!(i6 >= 0 && i6 < levelMap19.wid && n11 >= 0 && n11 < levelMap19.hei && (!levelMap19.hasColl(i6,n11) || levelMap19.collisions[i6 + n11 * levelMap19.wid] & 4 != 0))){
                                        if(checkSpecial){
                                            if (this2._level == null) {
                                                levelMap20 = null;
                                            } else {
                                                levelMap20 = this2._level.map;
                                            }
                                            if (i6 >= 0 && i6 < levelMap20.wid && n11 >= 0 && n11 < levelMap20.hei) {
                                                collision4 =levelMap20.collisions[i6+n11*levelMap20.wid];
                                                if (collision4 & 8 != 0) {
                                                    if (levelMap20.hasColl(i6, n11 + 1)) {
                                                        var above=n11-1;                                                            flag27 = i6 >= 0 && i6 < levelMap20.wid && above >= 0 && above < levelMap20.hei && levelMap20.collisions[i6 + (above) * levelMap20.wid] & 512 != 0;
                                                    } else {
                                                        flag27 = true;
                                                    }
                                                } else {
                                                    flag27 = false;
                                                }
                                            } else {
                                                flag27 = false;
                                            }
                                        } else {
                                            flag27 = false;
                                        }
                                    }else{flag27=true;}
                                    if (!flag27) {
                                        if (flag != null) {
                                            var levelMap21: LevelMap = (this2._level == null ? null : this2._level.map);
                                            var flag28: Int;
                                            flag28 = cast(flag,Int);
                                            var cellIdx: Int;
                                            cellIdx = i6 + n11 * levelMap21.wid;
                                            if (cellIdx >= levelMap21.fastSpots.length) {
                                                flag26 = false;
                                            } else {
                                                var fastSpot5: SpotFlags;
                                                fastSpot5 = levelMap21.fastSpots[cellIdx];
                                                var flag29: Bool;
                                                if (fastSpot5 != null && (flag28 > 31 ? fastSpot5.high : fastSpot5.low) & 1 << flag28 != 0) { flag29 = true; } else { flag29 = false; }
                                                flag26 = flag29;
                                            }
                                        } else {
                                            flag26 = false;
                                        }
                                    } else {
                                        flag26 = true;
                                    }
                                }
                                if (!flag26) {
                                    flag22 = false;
                                    break;
                                }
                                var diff: Int;
                                diff = n25 - absDiff4;
                                n25 = diff;
                                if (diff < 0) {
                                    n11 += value6;
                                    n25 += diff3;
                                }
                            }
                        }
                        flag20 = flag22;
                    }
                    all3.score = score2 + (flag20 ? 7.0 : 0.0);
                }
            }
            for (i7 in 0...dh.elementsCount) {
                if (!dh.all[i7].out) {
                    var flag30: Bool;
                    if (this.aTarget.dx != 0.0) {
                        var aTargetDx: Float;
                        aTargetDx = this.aTarget.dx;
                        var all5: tool.DecisionHelper.DecisionElement<h2d.col.IPoint>;
                        all5 = dh.all[i7];
                        var x5: Int;
                        x5 = (all5.item : h2d.col.IPoint).x;
                        var dx: Float;
                        dx = x5 - this.aTarget.cx;
                        flag30 = (aTargetDx > 0.0 ? 1 : (aTargetDx < 0.0 ? -1 : 0)) == (dx > 0.0 ? 1 : (dx < 0.0 ? -1 : 0));
                    } else {
                        flag30 = false;
                    }
                    var all6: tool.DecisionHelper.DecisionElement<h2d.col.IPoint>;
                    all6 = dh.all[i7];
                    all6.score += (flag30 ? 5.0 : 0.0);
                }
            }
            for (i8 in 0...dh.elementsCount) {
                if (!dh.all[i8].out) {
                    var all7: tool.DecisionHelper.DecisionElement<h2d.col.IPoint>;
                    all7 = dh.all[i8];
                    var item10: h2d.col.IPoint;
                    item10 = all7.item;
                    var aTarget7: Entity;
                    aTarget7 = this.aTarget;
                    var cx3: Float;
                    cx3 = aTarget7.cx;
                    var value8: Float;
                    value8 = cx3 + aTarget7.xr;
                    var cy3: Float;
                    cy3 = aTarget7.cy;
                    var value9: Float;
                    value9 = cy3 + aTarget7.yr;
                    var value10: Float;
                    value10 = value9 - 0.020833333333333332 * aTarget7.hei;
                    var value11: Float;
                    value11 = item10.x + 0.5;
                    var value12: Float;
                    value12 = item10.y + 0.5;
                    var all8: tool.DecisionHelper.DecisionElement<h2d.col.IPoint>;
                    all8 = dh.all[i8];
                    var score3: Float;
                    score3 = all8.score;
                    var dist: Float;
                    dist = Math.sqrt((value8 - value11) * (value8 - value11) + (value10 - value12) * (value10 - value12));
                    var inf3: Rows.MobSkillRow;
                    inf3 = inf;
                    all8.score = score3 + -Math.abs(dist - cast(inf3.props.x, Float));
                }
            }
            for (i9 in 0...dh.elementsCount) {
                if (!dh.all[i9].out) {
                    var all9: tool.DecisionHelper.DecisionElement<h2d.col.IPoint>;
                    all9 = dh.all[i9];
                    var item12: h2d.col.IPoint;
                    item12 = all9.item;
                    var cx5: Float;
                    cx5 = this.cx;
                    var value14: Float;
                    value14 = cx5 + this.xr;
                    var cy5: Float;
                    cy5 = this.cy;
                    var value15: Float;
                    value15 = cy5 + this.yr;
                    var value16: Float;
                    value16 = value15 - 0.020833333333333332 * this.hei;
                    var value17: Float;
                    value17 = item12.x + 0.5;
                    var value18: Float;
                    value18 = item12.y + 0.5;
                    var all10: tool.DecisionHelper.DecisionElement<h2d.col.IPoint>;
                    all10 = dh.all[i9];
                    all10.score += Math.sqrt((value14 - value17) * (value14 - value17) + (value16 - value18) * (value16 - value18));
                }
            }
            for (i10 in 0...dh.elementsCount) {
                if (!dh.all[i10].out) {
                    var all11: tool.DecisionHelper.DecisionElement<h2d.col.IPoint>;
                    all11 = dh.all[i10];
                    var score4: Float;
                    score4 = all11.score;
                    var aTargetCy: Int;
                    aTargetCy = this.aTarget.cy;
                    var all12: tool.DecisionHelper.DecisionElement<h2d.col.IPoint>;
                    all12 = dh.all[i10];
                    var item14: h2d.col.IPoint;
                    item14 = all12.item;
                    all11.score = score4 + -Math.abs(aTargetCy - item14.y);
                }
            }
            var pt: h2d.col.IPoint = dh.getBest();
            if (pt == null) {
                pt = new h2d.col.IPoint(this.cx, this.cy);
            }
            this.setPosCase(pt.x, pt.y, null, null);
            var aTarget9: Entity = this.aTarget;
            var dir3: Int;
            if (aTarget9 == null) {
                dir3 = this.dir;
            } else {
                var cellX: Float = this.cx + this.xr;
                dir3 = ((aTarget9.cx + aTarget9.xr) * 24.0 < cellX * 24.0 ? -1 : 1);
            }
            var dir4: Int = (dir3 >= 0 ? 1 : -1);
            if (this.onDirChange != null && this.dir != dir4) {
                this.onDirChange(dir4);
            }
            @:bypassAccessor this.dir = dir4;
            var fx2: Fx = this._level.fx;
            var cellX: Float = this.cx + this.xr;
            var cellY: Float = this.cy + this.yr;
            if (this._infos == null) {
                var mobData: Rows.MobRow = Data.mob.byId.get(this.type);
                this._infos = mobData;
            }
            var flesh: Null<Int> = this._infos.flesh1;
            if (this._infos == null) {
                var mobData: Rows.MobRow = Data.mob.byId.get(this.type);
                this._infos = mobData;
            }
            fx2.dirtExplosion(cellX * 24.0, cellY * 24.0, 3.0, cast(flesh, Int), cast(this._infos.flesh2, Int), true);
            var _tween: Tween = this.tw.createS(this.sprScaleY, 1.0, TType.TElasticEnd, inf.lockAiAfter);
            var fn4: (Void -> Float) = function(): Float {return this.sprScaleX=2.0-this.sprScaleY;};
            var fn3: (Void -> Void);
            fn3 = fn4;
            _tween.update(fn3);
            this.spr.get_anim().play("stun", null, null);
            atk.playReleaseSfx(null, null);
        };
        var inf3: Rows.MobSkillRow = super.getOldSkillInfos("bodySlam");
        var atk3: tool.skill.OldMobSkill = super.createOldMobSkill(inf3);
        var offset: Float = -18.0;
        atk3.addSurroundingCircle(inf3.radius, offset);
        atk3.dynOnChargeStart = () -> {
            var play: AnimManager = this.spr.get_anim().play(inf3.chargeAnim, null, null);
            if (!play.destroyed && play.stack.length > 0) {
                play.stack[play.stack.length - 1].speed = cast(inf3.chargeAnimSpd, Float);
            }
            play.stopOnLastFrame();
            atk3.playChargeSfx(null, null);
            return;
        };
        atk3.dynOnCharging = (inf) -> {
            var f=0.32;var announce=1.0-f;
            this._level.fx.chargeSemiCircle((this.cx + this.xr) * 24.0 + this.dir * offset, (this.cy + this.yr) * 24.0 - this.hei * 0.5, inf3.radius * 24.0, Math.min(1.0, inf / announce), 30952);
            return;
        };
        atk3.dynOnAttackAnim = () -> {
            var level: pr.Level;
            var blobby: en.mob.Blobby;
            var mobData: Rows.MobRow;
            var mob: Rows.MobRow;
            var mobData2: Rows.MobRow;
            var mob2: Rows.MobRow;
            var play: AnimManager = this.spr.get_anim().play(inf3.execAnim, null, null);
            if (!play.destroyed && play.stack.length > 0) {
                play.stack[play.stack.length - 1].speed = cast(inf3.execAnimSpd, Float);
            }
            atk3.playReleaseSfx(null, null);
            var start: Int = -3;
            var stop: Int = 6;
            var count: Int = 4;
            for (i in 0...count) {
                var fx2:Fx=this._level.fx;        var x: Float = (this.cx + this.xr) * 24.0 + (i * (stop - start) / count + Math.random() * 0.35 * (Std.random(2) * 2 - 1) + start) * 24.0;var yPx=(this.cy+this.yr)*24.0;
                if (this._infos == null) {
                    mobData = Data.mob.byId.get(this.type);
                    this._infos = mobData;
                }
                var flesh=this._infos.flesh1;
                if (this._infos == null) {
                    mobData2 = Data.mob.byId.get(this.type);
                    this._infos = mobData2;
                }
                fx2.dirtExplosion(x,yPx,5.0,cast(flesh,Int),cast(this._infos.flesh2,Int),true);
            }
            return;
        };
        atk3.dynOnChargeComplete = () -> {
            var p: HParticle = this._level.fx.playEnmAnim("fxBlobbyAtkB/fxBlobbyAtkB", (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, this.dir, 1.0, atk3.getCastSpeed(), null);
            var pT: h2d.Tile = p.t;
            pT.dx = -Std.int(0.55 * pT.width);
            pT.dy = -Std.int(0.5 * pT.height);
            p.animXr = 0.55;
            p.animYr = 0.5;
            return;
        };
        var dynOnChargeComplete: (Void -> Void);
        atk3.dynOnTouchEntity = (inf) -> {
            var fn5: Int;
            var n36: Int;
            var value24: Bool;
            var n37: Int;
            var value6: Int;
            var dynOnChargeComplete: Int;
            var n17: Int;
            var n38: Int;
            var n39: Int;
            var fn6: ((Int, Int) -> Bool);
            var toolCdInst: tool.Cooldown.ToolCdInst;
            var flag5: Bool;
            var tr0_var361_2: Bool;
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
            if (Std.is(inf, en.inter.Door) || Std.is(inf, en.active.EtheralDoorSocle)) {
                if (this._level == null) {
                    levelMap = null;
                } else {
                    levelMap = this._level.map;
                }
                var tr0_eCx: Int = inf.cx;
                var tr0_eCy: Int = inf.cy;
                hasColl = levelMap.hasColl(tr0_eCx, tr0_eCy);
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
                if (tr0_rtLimit0 != null) {
                    var tr0_var127: Int = cx;
                    var tr0_var29: Int = centerCy;
                    var tr0_var30: Int = infCx;
                    var tr0_var31: Int = infCenterCy;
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
                        if (!(infCx >= 0 && infCx < levelMap5.wid && infCenterCy >= 0 && infCenterCy < levelMap5.hei) || levelMap5.hasColl(infCx, infCenterCy) && levelMap5.collisions[infCx + infCenterCy * levelMap5.wid] & 4 == 0) {
                            if (tr0_rtFlag0) {
                                if (tr0_rtOwner0._level == null) {
                                    levelMap6 = null;
                                } else {
                                    levelMap6 = tr0_rtOwner0._level.map;
                                }
                                if (infCx >= 0 && infCx < levelMap6.wid && infCenterCy >= 0 && infCenterCy < levelMap6.hei) {
                                    if (levelMap6.collisions[infCx + infCenterCy * levelMap6.wid] & 8 != 0) {
                                        if (levelMap6.hasColl(infCx, infCenterCy + 1)) {
                                            var tr0_rtIndex = infCenterCy - 1;
                                            tr0_var44 = infCx >= 0 && infCx < levelMap6.wid && tr0_rtIndex >= 0 && tr0_rtIndex < levelMap6.hei && levelMap6.collisions[infCx + (tr0_rtIndex) * levelMap6.wid] & 512 != 0;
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
                            var cellIdx: Int = infCx + infCenterCy * levelMap7.wid;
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
                        var diff: Int = infCenterCy - centerCy;
                        var diff2: Int = infCx - cx;
                        var absDiff: Int = (diff < 0 ? -diff : diff);
                        var absDiff2: Int = (diff2 < 0 ? -diff2 : diff2);
                        var tr0_var350: Bool = absDiff > absDiff2;
                        if (tr0_var350) {
                            tr0_var127 = centerCy;
                            tr0_var29 = cx;
                            tr0_var30 = infCenterCy;
                            tr0_var31 = infCx;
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
                    var tr0_var600: Int = infCx;
                    var tr0_var601: Int = infCenterCy;
                    var tr0_var61: ((Int, Int) -> Bool) = (tr0_rtFlag0 ? this.isPositionEmptyWithoutOneWay : this.isPositionEmpty);
                    if (!(tr0_var61(cx, centerCy) && tr0_var61(infCx, infCenterCy))) {
                        tr0_var361_2 = false;
                    } else {
                        var diff: Int = infCenterCy - centerCy;
                        var diff2: Int = infCx - cx;
                        var absDiff: Int = (diff < 0 ? -diff : diff);
                        var absDiff2: Int = (diff2 < 0 ? -diff2 : diff2);
                        var tr0_var611: Bool = absDiff > absDiff2;
                        if (tr0_var611) {
                            tr0_var598 = centerCy;
                            tr0_var599 = cx;
                            tr0_var600 = infCenterCy;
                            tr0_var601 = infCx;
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
            if (!tr0_var361_2) {
                return;
            }
            var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMobAndHit(this, inf3.power, null, inf);
            if (a.isSuccess()) {
                inf.bump(cast(inf3.props.bump,Float)*(inf==null?this.dir:((this.cx+this.xr)*24.0>(inf.cx+inf.xr)*24.0?-1:1)),0.1,null);
                var cd2: tool.Cooldown = this.cd;
                var value25: Float = 0.5 * this.cd.baseFps;
                var flag31: Bool;
                if (cd2.has("oneBodySlamSFX")) {
                    flag31 = true;
                } else {
                    var frames: Float = Math.ffloor(value25 * 1000.0) / 1000.0;
                    toolCdInst = cd2.fastCheck.get(cd2.key("oneBodySlamSFX"));
                    if (toolCdInst != null && frames < toolCdInst.frames && false) {} else {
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
                                var cdInst: tool.Cooldown.ToolCdInst = new tool.Cooldown.ToolCdInst(1950351360, frames);
                                cd2.fastCheck.set(cd2.key("oneBodySlamSFX"), cdInst);
                                cd2.cdList.push(cdInst);
                            }
                        }
                    }
                    flag31 = false;
                }
                if (!flag31) {
                    atk3.playHitSfx(null, null);
                }
            }
            return;
        };
        atk3.dynOnAnnounce = function(): Void { this._level.fx.attackAnnounceFree(this.get_headX() + this.dir * offset, this.get_headY(), null); };
        var inf2: Rows.MobSkillRow = super.getOldSkillInfos("spit");
        var atk2: tool.skill.OldMobSkill = super.createOldMobSkill(inf2);
        atk2.addFrontRect(inf2.radius, 3.0, inf2.props.triggerDistance, null, null);
        atk2.canUse = function(): Bool {
            var levelMap: LevelMap;
            var levelMap5: LevelMap;
            var arg0Cx: Int;
            var flag3: Int;
            var arg0Yr: Float;
            var levelMap22: LevelMap;
            var groundYr: Float;
            var dynOnChargeComplete: LevelMap;
            var n17: Int;
            var n26: Int;
            var flag32: Bool = this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && ({ var slopeMap: LevelMap = (this._level == null ? null : this._level.map); var slopeX: Int = this.cx; var slopeY: Int = this.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
            return flag32 && this.aTarget != null;
        };
        atk2.dynOnChargeStart = () -> {
            var play: AnimManager = this.spr.get_anim().play(inf2.chargeAnim, null, null);
            if (!play.destroyed && play.stack.length > 0) {
                play.stack[play.stack.length - 1].speed = cast(inf2.chargeAnimSpd, Float);
            }
            play.stopOnLastFrame();
            atk2.playChargeSfx(null, null);
            return;
        };
        atk2.dynOnAnnounce = function() {
            var ang: Float = (this.dir == 1 ? 0.0 : 3.14);
        };
        atk2.dynOnAttackAnim = () -> {
            var play: AnimManager = this.spr.get_anim().play(inf2.execAnim, null, null);
            if (!play.destroyed && play.stack.length > 0) {
                play.stack[play.stack.length - 1].speed = cast(inf2.execAnimSpd, Float);
            }
            atk2.playReleaseSfx(null, null);
            return;
        };
        var fn5: (Void -> ((Entity, tool.atk.AttackData) -> Void)) = () -> {
            var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(this, inf2.power, null);
            var dir: Int = this.dir;
            var ang: Float = (dir == 1 ? -cast(inf2.props.ang, Float) : 3.14 + cast(inf2.props.ang, Float));
            var b: en.bu.BlobbySpit = new en.bu.BlobbySpit(this, a, ang, cast(inf2.props.speed, Float), inf2.sfxHit);
            b.init();
            b.setPosPixel(this.get_shootX(), this.get_shootY());
            var value24: Null<Float> = 2.0;
            if (value24 == null) {
                value24 = 1.0;
            }
            b.removeAllLights(true);
            var rand: Float = 0.9 + Math.random() * 0.20000000000000007;
            b.createLight(16758801, 1.2 * cast(value24, Float), 5.0 * rand, 0.35);
            b.enableDefaultGravity(null);
            b.maxDist = cast(inf2.props.distance, Float) * 24.0;
            if (this._infos == null) {
                var mobData: Rows.MobRow = Data.mob.byId.get(this.type);
                this._infos = mobData;
            }
            b.trailColor1 = cast(this._infos.flesh1, Int);
            if (this._infos == null) {
                var mobData: Rows.MobRow = Data.mob.byId.get(this.type);
                this._infos = mobData;
            }
            b.trailColor2 = cast(this._infos.flesh2, Int);
            b.tail = en.BulletTail.Line(16758801, 0.4, null);
            b.isHeavy = true;
            var fastSpot: ((Entity, tool.atk.AttackData) -> Void) = function(inf: Entity, a: tool.atk.AttackData): Void {
                if (a.isSuccess()) {
                    this._level.fx.dirtExplosion((b.cx + b.xr) * 24.0, (b.cy + b.yr) * 24.0 - b.hei * 0.5, 5.0, 6507316, 6451334);
                    inf.bump(this.dir * cast(inf2.props.bump, Float), 0.0, null);
                }
            };
            b.onBulletHit = fastSpot;
            return fastSpot;
        };
        dynOnChargeComplete = fn5;
        atk2.dynOnChargeComplete = dynOnChargeComplete;
    }

    public override function preUpdate(): Void {
        super.preUpdate();
        if (this.aTarget != null && Std.is(this.aTarget, en.Hero) && this.nemesisTarget != this.aTarget) {
            super.setNemesisTarget(this.aTarget);
        }
        if (this.aTarget != null && !this.aTarget.canBeDetected()) {
            super.setNemesisTarget(null);
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        var flag: Bool;
        if (!super.isWalking()) {
            var anim: AnimManager = this.spr.get_anim();
            flag = !anim.destroyed && anim.stack.length > 0 && anim.stack[0].group == "idle";
        } else {
            flag = true;
        }
        var chirp: Bool;
        if (flag) {
            var cd2: tool.Cooldown = this.cd;
            var cdFps: tool.Cooldown = this.cd;
            var frames: Float = (0.1 + Math.random() * 0.19999999999999998) * cdFps.baseFps;
            chirp = !cd2.hasSetF("dripFx", frames, false);
        } else {
            chirp = false;
        }
        if (chirp) {
            var rearX: Float = (this.cx + this.xr) * 24.0 + this.dir * (this.radius + 24.0 * (0.3 + Math.random() * 0.2));
            var frontX: Float = (this.cx + this.xr) * 24.0 - this.dir * (this.radius * 1.5 + 24.0 * (0.3 + Math.random() * 1.5));
            var minX: Float = (rearX < frontX ? rearX : frontX);
            var maxX: Float = (frontX < rearX ? rearX : frontX);
            var x: Float = minX;
            while (maxX >= x) {
                var y: Float;
                y = (this.cy + this.yr) * 24.0;
                var caseX: Int;
                caseX = Std.int(x / 24.0);
                var levelMap: LevelMap = (this._level == null ? null : this._level.map);
                var cy2: Int;
                cy2 = this.cy;
                var hasColl: Bool = levelMap.hasColl(caseX, cy2);
                var flag2: Bool;
                if (!hasColl) {
                    var levelMap2: LevelMap = (this._level == null ? null : this._level.map);
                    var belowCy: Int = this.cy + 1;
                    if (caseX >= 0 && caseX < levelMap2.wid && belowCy >= 0 && belowCy < levelMap2.hei) {
if (caseX >= 0 && caseX < levelMap2.wid && belowCy >= 0 && belowCy < levelMap2.hei) {
if (levelMap2.collisions[caseX + belowCy * levelMap2.wid] & 8 != 0) {
                        if (levelMap2.hasColl(caseX, belowCy + 1)) {
                            flag2 = ({ var probeY: Int = belowCy - 1; caseX >= 0 && caseX < levelMap2.wid && probeY >= 0 && probeY < levelMap2.hei && levelMap2.collisions[caseX + probeY * levelMap2.wid] & 512 != 0; });
                        } else {
                            flag2 = true;
                        }
                    } else {flag2 = false;}
} else {flag2 = false;}
} else {
                        flag2 = false;
                    }
                } else {
                    flag2 = false;
                }
                var flag3: Bool;
                if (flag2) {
                    var levelMap: LevelMap;
                    levelMap = this._level.map;
                    var spotK: Int = cast 5;
                    var cellIdx: Int;
                    cellIdx = this.cx + this.cy * levelMap.wid;
                    var flag4: Bool;
                    if (cellIdx >= levelMap.fastSpots.length) {
                        flag4 = false;
                    } else {
                        var fastSpot: SpotFlags;
                        fastSpot = levelMap.fastSpots[cellIdx];
                        if (fastSpot != null && (spotK > 31 ? fastSpot.high : fastSpot.low) & 1 << spotK != 0) { flag4 = true; } else { flag4 = false; }
                    }
                    flag3 = !flag4;
                } else {
                    flag3 = false;
                }
                if (flag3) {
                    this._level.fx.aoeOil(x, y, ({
                        if (this._infos == null) {
                            this._infos = Data.mob.byId.get(this.type);
                        }
                        this._infos.flesh1;
                    }), ({
                        if (this._infos == null) {
                            this._infos = Data.mob.byId.get(this.type);
                        }
                        this._infos.flesh2;
                    }));
                }
                x += (0.75 + Math.random() * 0.25) * 24.0;
            }
        }
        var flag5: Bool;
        flag5 = this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && ({ var slopeMap: LevelMap = (this._level == null ? null : this._level.map); var slopeX: Int = this.cx; var slopeY: Int = this.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
        if (flag5 && super.isWalking() && this.spr != null && this.spr.get_anim() != null) {
            var stack: AnimInstance = this.spr.get_anim().stack[0];
            if (stack != null) {
                var t: Float;
                t = 1.0 - Math.cos((this.spr.frame + this.spr.get_anim().stack[0].curFrameCpt) / 4.0 * Math.PI);
                var spr2: HSprite;
                spr2 = this.spr;
                spr2.scaleX = this.dir * (1.0 + t * 0.1);
                var spr3: HSprite;
                spr3 = this.spr;
                var sprScaleX: Float;
                sprScaleX = this.spr.scaleX;
                spr3.scaleY = 1.0 / (sprScaleX < 0.0 ? -sprScaleX : sprScaleX);
            }
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.Blobby.__eclids;
    }
}
