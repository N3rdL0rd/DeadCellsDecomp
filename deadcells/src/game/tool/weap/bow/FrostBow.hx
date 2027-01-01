// This file has been completely decompiled.
package tool.weap.bow;

import level.LevelMap;
import level.LevelTypes.SpotFlags;
import libs.heaps.slib.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
import libs.misc.Bresenham;

class FrostBow extends tool.weap.BaseBow {
    public function new(o: en.Hero, i: tool.InventItem) {
        super(o, i);
    }

    public function doTail(b: en.Bullet): Void {
        if (this.destroyed) {
            return;
        }
        this.owner._level.fx.tailFrost(b, Const.color("IceColor"));
        var bSpr: HSprite = b.spr;
        bSpr.scaleY *= -1.0;
    }

    public override function shoot(bulletsOut: Array<en.Bullet>): Void {
        super.shoot(bulletsOut);
        var c: Int = Const.color("IceColor");
        var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
        var ang: Float = super.getBowTargetAng(cast 11, null, null);
        var spd: Null<Float> = 1.2;
        if (spd == null) {
            spd = 1.0;
        }
        var b: en.Bullet = new en.Bullet(this.owner, atk, ang, spd, "smallArrow");
        b.init();
        b.enableHeroFalling(null);
        b.shootFromWeapon(this);
        b.maxDist = (cast 11) * 24.0;
        b.tail = en.BulletTail.Line(c, 0.3, cast 1);
        var bSpr: HSprite = b.spr;
                bSpr.set(null, "ballArrow");
        b.sprScaleY = 0.4;
        var sprColor: h3d.Vector = b.spr.color;
        var value2: Null<Float> = 1.0;
        if (value2 == null) {
            value2 = 1.0;
        }
        var color: Int = Std.int(cast(value2, Float) * 255.0) << 24 | c;
        sprColor.x = (color >> 16 & 255) / 255.0;
        sprColor.y = (color >> 8 & 255) / 255.0;
        sprColor.z = (color & 255) / 255.0;
        sprColor.w = (color >>> 24) / 255.0;
        b.spr.blendMode = h2d.BlendMode.Add;
        var value3: Null<Float> = cast 2;
        if (value3 == null) {
            value3 = 1.0;
        }
        b.removeAllLights(true);
        var rand: Float = 0.9 + Math.random() * 0.20000000000000007;
        b.createLight(c, 1.2 * cast(value3, Float), 5.0 * rand, 0.35);
        b.onBulletHit = function(e: Entity, a: tool.atk.AttackData): Void {
    var pickFlag: Bool = false;
    var pickLimit: Null<Int> = null;
                this.owner._level.fx.bulletHit((b.cx + b.xr) * 24.0, (b.cy + b.yr) * 24.0 - b.hei * 0.5, Math.atan2(b.dy + b.bdy, b.dx + b.bdx), b.getTailColor(), null);
                this.owner._level.fx.smallIceExplosion((b.cx + b.xr) * 24.0, (b.cy + b.yr) * 24.0 - b.hei * 0.5, b.getTailColor());
                if (a.isSuccess()) {
                    var f: Float = e.getDiminishingFactor(27, 5, 30, null);
                    e.setAffectS(23, cast(this.get_curSkillInf().props.duration, Float) * f);
                    var owner: en.Hero = this.owner;
                    var ee: tool.Team.TeamIterator;
                    if (owner._team == null) {
                        ee = null;
                    } else {
                        var team: tool.Team;
                        team = owner._team;
                        ee = team.opponentsIterator.reset(team);
                    }
                    while (ee.hasNext()) {
                        var ee2: Entity;
                        ee2 = ee.next();
                        var inRange: Bool;
                        if (ee2 != e) {
                            var dist: Float;
                            if (ee2 == null) {
                                dist = 99999.0;
                            } else {
                                var distSq: Float;
                                if (ee2 == null) {
                                    distSq = 99999.0;
                                } else {
                                    var bullet: en.Bullet;
                                    bullet = b;
                                    var cx3: Float;
                                    cx3 = bullet.cx;
                                    var bullet2: en.Bullet;
                                    bullet2 = b;
                                    var value7: Float;
                                    value7 = cx3 + bullet2.xr;
                                    var ee1Cx2: Float;
                                    ee1Cx2 = ee2.cx;
                                    var value8: Float;
                                    value8 = value7 - (ee1Cx2 + ee2.xr);
                                    var bullet3: en.Bullet;
                                    bullet3 = b;
                                    var cy3: Float;
                                    cy3 = bullet3.cy;
                                    var bullet4: en.Bullet;
                                    bullet4 = b;
                                    var value9: Float;
                                    value9 = cy3 + bullet4.yr;
                                    var bullet5: en.Bullet;
                                    bullet5 = b;
                                    var value3: Float;
                                    value3 = value9 - 0.020833333333333332 * bullet5.hei;
                                    var ee1Cy2: Float;
                                    ee1Cy2 = ee2.cy;
                                    var value10: Float;
                                    value10 = ee1Cy2 + ee2.yr;
                                    var value4: Float;
                                    value4 = value3 - (value10 - 0.020833333333333332 * ee2.hei);
                                    distSq = value8 * value8 + value4 * value4;
                                }
                                dist = Math.sqrt(distSq);
                            }
                            inRange = dist <= cast(this.get_curSkillInf().props.range, Float);
                        } else {
                            inRange = false;
                        }
                        var sightCheckCase: Bool;
                        if (inRange) {
                            var entity2: Entity;
                            entity2 = b;
                            var flag2: Bool;
                            if (!Std.is(ee2, en.inter.Door) && !Std.is(ee2, en.active.EtheralDoorSocle)) {
                                flag2 = false;
                            } else {
                                var levelMap: LevelMap = (b._level == null ? null : b._level.map);
                                var ee1Cx3: Int;
                                ee1Cx3 = ee2.cx;
                                var ee1Cy3: Int;
                                ee1Cy3 = ee2.cy;
                                if (ee1Cx3 >= 0 && ee1Cx3 < levelMap.wid && ee1Cy3 >= 0 && ee1Cy3 < levelMap.hei) {
                                    var wid2: Int;
                                    flag2 = levelMap.collisions[ee1Cx3 + ee1Cy3 * levelMap.wid] & 1 != 0;
                                } else {
                                    flag2 = true;
                                }
                            }
                            if (flag2) {
                                sightCheckCase = (!b.sightCheckCase(ee2.cx - 1, ee2.cy, (null : Null<Int>)) ? b.sightCheckCase(ee2.cx + 1, ee2.cy, (null : Null<Int>)) : true);
                            } else {
                                var bullet6: en.Bullet;
                                bullet6 = b;
                                var cx5: Float;
                                cx5 = bullet6.cx;
                                var bullet7: en.Bullet;
                                bullet7 = b;
                                var cx: Int;
                                cx = Std.int((cx5 + bullet7.xr) * 24.0 / 24.0);
                                var bullet8: en.Bullet;
                                bullet8 = b;
                                var cy5: Float;
                                cy5 = bullet8.cy;
                                var bullet9: en.Bullet;
                                bullet9 = b;
                                var value11: Float;
                                value11 = (cy5 + bullet9.yr) * 24.0;
                                var bullet10: en.Bullet;
                                bullet10 = b;
                                var n3: Int;
                                n3 = Std.int((value11 - bullet10.hei * 0.5) / 24.0);
                                var ee1Cx7: Float;
                                ee1Cx7 = ee2.cx;
                                var cx2: Int;
                                cx2 = Std.int((ee1Cx7 + ee2.xr) * 24.0 / 24.0);
                                var ee1Cy7: Float;
                                ee1Cy7 = ee2.cy;
                                var value12: Float;
                                value12 = (ee1Cy7 + ee2.yr) * 24.0;
                                var n5: Int;
                                n5 = Std.int((value12 - ee2.hei * 0.5) / 24.0);
                                if (pickLimit != null) {
                                    var n6: Int;
                                    n6 = cx;
                                    var n7: Int;
                                    n7 = n3;
                                    var n8: Int;
                                    n8 = cx2;
                                    var n9: Int;
                                    n9 = n5;
                                    var levelMap2: LevelMap = (entity2._level == null ? null : entity2._level.map);
                                    var levelMap3: LevelMap;
                                    var flag3: Bool;
                                    if (!(cx >= 0 && cx < levelMap2.wid && n3 >= 0 && n3 < levelMap2.hei) || (cx >= 0 && cx < levelMap2.wid && n3 >= 0 && n3 < levelMap2.hei ? levelMap2.collisions[cx + n3 * levelMap2.wid] & 1 != 0 : true) && levelMap2.collisions[cx + n3 * levelMap2.wid] & 4 == 0) {
                                        if (pickFlag) {
                                            if (entity2._level == null) {
                                                levelMap3 = null;
                                            } else {
                                                levelMap3 = entity2._level.map;
                                            }
                                            if (cx >= 0 && cx < levelMap3.wid && n3 >= 0 && n3 < levelMap3.hei) {
                                                if (levelMap3.collisions[cx + n3 * levelMap3.wid] & 8 != 0) {
                                                    if (levelMap3.hasColl(cx, n3 + 1)) {
                                                        var rtIndex = n3 - 1;
                                                        flag3 = cx >= 0 && cx < levelMap3.wid && rtIndex >= 0 && rtIndex < levelMap3.hei && levelMap3.collisions[cx + (rtIndex) * levelMap3.wid] & 512 != 0;
                                                    } else {
                                                        flag3 = true;
                                                    }
                                                } else {
                                                    flag3 = false;
                                                }
                                            } else {
                                                flag3 = false;
                                            }
                                        } else {
                                            flag3 = false;
                                        }
                                    } else {
                                        flag3 = true;
                                    }
                                    var flag4: Bool;
                                    if (!flag3) {
                                        var levelMap4: LevelMap = (entity2._level == null ? null : entity2._level.map);
                                        var pickLimit2: Int;
                                        pickLimit2 = cast(pickLimit, Int);
                                        var wid6: Int;
                                        var cellIdx: Int;
                                        cellIdx = cx + n3 * levelMap4.wid;
                                        if (cellIdx >= levelMap4.fastSpots.length) {
                                            flag4 = false;
                                        } else {
                                            var fastSpot: SpotFlags;
                                            fastSpot = levelMap4.fastSpots[cellIdx];
                                            if (fastSpot != null && (pickLimit2 > 31 ? fastSpot.high : fastSpot.low) & 1 << pickLimit2 != 0) { flag4 = true; } else { flag4 = false; }
                                        }
                                    } else {
                                        flag4 = true;
                                    }
                                    var flag5: Bool;
                                    if (flag4) {
                                        var levelMap5: LevelMap = (entity2._level == null ? null : entity2._level.map);
                                        var levelMap6: LevelMap;
                                        var flag6: Bool;
                                        if (!(cx2 >= 0 && cx2 < levelMap5.wid && n5 >= 0 && n5 < levelMap5.hei) || (cx2 >= 0 && cx2 < levelMap5.wid && n5 >= 0 && n5 < levelMap5.hei ? levelMap5.collisions[cx2 + n5 * levelMap5.wid] & 1 != 0 : true) && levelMap5.collisions[cx2 + n5 * levelMap5.wid] & 4 == 0) {
                                            if (pickFlag) {
                                                if (entity2._level == null) {
                                                    levelMap6 = null;
                                                } else {
                                                    levelMap6 = entity2._level.map;
                                                }
                                                if (cx2 >= 0 && cx2 < levelMap6.wid && n5 >= 0 && n5 < levelMap6.hei) {
                                                    if (levelMap6.collisions[cx2 + n5 * levelMap6.wid] & 8 != 0) {
                                                        if (levelMap6.hasColl(cx2, n5 + 1)) {
                                                            var rtIndex = n5 - 1;
                                                            flag6 = cx2 >= 0 && cx2 < levelMap6.wid && rtIndex >= 0 && rtIndex < levelMap6.hei && levelMap6.collisions[cx2 + (rtIndex) * levelMap6.wid] & 512 != 0;
                                                        } else {
                                                            flag6 = true;
                                                        }
                                                    } else {
                                                        flag6 = false;
                                                    }
                                                } else {
                                                    flag6 = false;
                                                }
                                            } else {
                                                flag6 = false;
                                            }
                                        } else {
                                            flag6 = true;
                                        }
                                        var flag7: Bool;
                                        if (!flag6) {
                                            var levelMap7: LevelMap = (entity2._level == null ? null : entity2._level.map);
                                            var pickLimit3: Int;
                                            pickLimit3 = cast(pickLimit, Int);
                                            var wid9: Int;
                                            var cellIdx: Int;
                                            cellIdx = cx2 + n5 * levelMap7.wid;
                                            if (cellIdx >= levelMap7.fastSpots.length) {
                                                flag7 = false;
                                            } else {
                                                var fastSpot2: SpotFlags;
                                                fastSpot2 = levelMap7.fastSpots[cellIdx];
                                                if (fastSpot2 != null && (pickLimit3 > 31 ? fastSpot2.high : fastSpot2.low) & 1 << pickLimit3 != 0) { flag7 = true; } else { flag7 = false; }
                                            }
                                        } else {
                                            flag7 = true;
                                        }
                                        flag5 = !flag7;
                                    } else {
                                        flag5 = true;
                                    }
                                    if (flag5) {
                                        sightCheckCase = false;
                                    } else {
                                        var diff: Int;
                                        diff = n5 - n3;
                                        var dx: Int;
                                        dx = cx2 - cx;
                                        var absDiff: Int;
                                        absDiff = (diff < 0 ? -diff : diff);
                                        var absDx: Int;
                                        absDx = (dx < 0 ? -dx : dx);
                                        var flag8: Bool;
                                        flag8 = absDiff > absDx;
                                        if (flag8) {
                                            n6 = n3;
                                            n7 = cx;
                                            n8 = n5;
                                            n9 = cx2;
                                        }
                                        if (n8 < n6) {
                                            var n16: Int;
                                            n16 = n6;
                                            n6 = n8;
                                            n8 = n16;
                                            var n17: Int;
                                            n17 = n7;
                                            n7 = n9;
                                            n9 = n17;
                                        }
                                        var diff2: Int;
                                        diff2 = n8 - n6;
                                        var diff3: Int;
                                        diff3 = n9 - n7;
                                        var abs: Int;
                                        var abs1: Int = (diff3 < 0 ? -diff3 : diff3);
                                        abs = Math.floor(abs1);
                                        var n20: Int;
                                        n20 = Math.floor(diff2 / 2.0);
                                        var n21: Int;
                                        n21 = n7;
                                        var n22: Int;
                                        n22 = (n7 < n9 ? 1 : -1);
                                        var sightCheckCase2: Bool;
                                        sightCheckCase2 = true;
                                        if (flag8) {
                                            for (i in n6...n8 + 1) {
                                                var levelMap8: LevelMap = (entity2._level == null ? null : entity2._level.map);
                                                var levelMap9: LevelMap;
                                                var flag10: Bool;
                                                if (!(n21 >= 0 && n21 < levelMap8.wid && i >= 0 && i < levelMap8.hei) || (n21 >= 0 && n21 < levelMap8.wid && i >= 0 && i < levelMap8.hei ? levelMap8.collisions[n21 + i * levelMap8.wid] & 1 != 0 : true) && levelMap8.collisions[n21 + i * levelMap8.wid] & 4 == 0) {
                                                    if (pickFlag) {
                                                        if (entity2._level == null) {
                                                            levelMap9 = null;
                                                        } else {
                                                            levelMap9 = entity2._level.map;
                                                        }
                                                        if (n21 >= 0 && n21 < levelMap9.wid && i >= 0 && i < levelMap9.hei) {
                                                            if (levelMap9.collisions[n21 + i * levelMap9.wid] & 8 != 0) {
                                                                if (levelMap9.hasColl(n21, i + 1)) {
                                                                    var rtIndex = i - 1;
                                                                    flag10 = n21 >= 0 && n21 < levelMap9.wid && rtIndex >= 0 && rtIndex < levelMap9.hei && levelMap9.collisions[n21 + (rtIndex) * levelMap9.wid] & 512 != 0;
                                                                } else {
                                                                    flag10 = true;
                                                                }
                                                            } else {
                                                                flag10 = false;
                                                            }
                                                        } else {
                                                            flag10 = false;
                                                        }
                                                    } else {
                                                        flag10 = false;
                                                    }
                                                } else {
                                                    flag10 = true;
                                                }
                                                var flag11: Bool;
                                                if (!flag10) {
                                                    var levelMap10: LevelMap = (entity2._level == null ? null : entity2._level.map);
                                                    var pickLimit4: Int;
                                                    pickLimit4 = cast(pickLimit, Int);
                                                    var wid11: Int;
                                                    var cellIdx: Int;
                                                    cellIdx = n21 + i * levelMap10.wid;
                                                    if (cellIdx >= levelMap10.fastSpots.length) {
                                                        flag11 = false;
                                                    } else {
                                                        var fastSpot3: SpotFlags;
                                                        fastSpot3 = levelMap10.fastSpots[cellIdx];
                                                        if (fastSpot3 != null && (pickLimit4 > 31 ? fastSpot3.high : fastSpot3.low) & 1 << pickLimit4 != 0) { flag11 = true; } else { flag11 = false; }
                                                    }
                                                } else {
                                                    flag11 = true;
                                                }
                                                if (!flag11) {
                                                    sightCheckCase2 = false;
                                                    break;
                                                }
                                                var diff: Int;
                                                diff = n20 - abs;
                                                n20 = diff;
                                                if (diff < 0) {
                                                    n21 += n22;
                                                    n20 += diff2;
                                                }
                                            }
                                        } else {
                                            for (i2 in n6...n8 + 1) {
                                                var levelMap11: LevelMap = (entity2._level == null ? null : entity2._level.map);
                                                var levelMap12: LevelMap;
                                                var flag12: Bool;
                                                if (!(i2 >= 0 && i2 < levelMap11.wid && n21 >= 0 && n21 < levelMap11.hei) || (i2 >= 0 && i2 < levelMap11.wid && n21 >= 0 && n21 < levelMap11.hei ? levelMap11.collisions[i2 + n21 * levelMap11.wid] & 1 != 0 : true) && levelMap11.collisions[i2 + n21 * levelMap11.wid] & 4 == 0) {
                                                    if (pickFlag) {
                                                        if (entity2._level == null) {
                                                            levelMap12 = null;
                                                        } else {
                                                            levelMap12 = entity2._level.map;
                                                        }
                                                        if (i2 >= 0 && i2 < levelMap12.wid && n21 >= 0 && n21 < levelMap12.hei) {
                                                            if (levelMap12.collisions[i2 + n21 * levelMap12.wid] & 8 != 0) {
                                                                if (levelMap12.hasColl(i2, n21 + 1)) {
                                                                    var rtIndex = n21 - 1;
                                                                    flag12 = i2 >= 0 && i2 < levelMap12.wid && rtIndex >= 0 && rtIndex < levelMap12.hei && levelMap12.collisions[i2 + (rtIndex) * levelMap12.wid] & 512 != 0;
                                                                } else {
                                                                    flag12 = true;
                                                                }
                                                            } else {
                                                                flag12 = false;
                                                            }
                                                        } else {
                                                            flag12 = false;
                                                        }
                                                    } else {
                                                        flag12 = false;
                                                    }
                                                } else {
                                                    flag12 = true;
                                                }
                                                var flag13: Bool;
                                                if (!flag12) {
                                                    var levelMap13: LevelMap = (entity2._level == null ? null : entity2._level.map);
                                                    var pickLimit5: Int;
                                                    pickLimit5 = cast(pickLimit, Int);
                                                    var wid14: Int;
                                                    var cellIdx: Int;
                                                    cellIdx = i2 + n21 * levelMap13.wid;
                                                    if (cellIdx >= levelMap13.fastSpots.length) {
                                                        flag13 = false;
                                                    } else {
                                                        var fastSpot4: SpotFlags;
                                                        fastSpot4 = levelMap13.fastSpots[cellIdx];
                                                        if (fastSpot4 != null && (pickLimit5 > 31 ? fastSpot4.high : fastSpot4.low) & 1 << pickLimit5 != 0) { flag13 = true; } else { flag13 = false; }
                                                    }
                                                } else {
                                                    flag13 = true;
                                                }
                                                if (!flag13) {
                                                    sightCheckCase2 = false;
                                                    break;
                                                }
                                                var diff: Int;
                                                diff = n20 - abs;
                                                n20 = diff;
                                                if (diff < 0) {
                                                    n21 += n22;
                                                    n20 += diff2;
                                                }
                                            }
                                        }
                                        sightCheckCase = sightCheckCase2;
                                    }
                                } else {
                                    var n27: Int;
                                    n27 = cx;
                                    var n28: Int;
                                    n28 = n3;
                                    var n29: Int;
                                    n29 = cx2;
                                    var n30: Int;
                                    n30 = n5;
                                    var isPositionEmptyWithoutOneWay: ((Int, Int) -> Bool) = (pickFlag ? b.isPositionEmptyWithoutOneWay : b.isPositionEmpty);
                                    if (!(isPositionEmptyWithoutOneWay(cx, n3) && isPositionEmptyWithoutOneWay(cx2, n5))) {
                                        sightCheckCase = false;
                                    } else {
                                        var diff: Int;
                                        diff = n5 - n3;
                                        var dx: Int;
                                        dx = cx2 - cx;
                                        var absDiff: Int;
                                        absDiff = (diff < 0 ? -diff : diff);
                                        var absDx: Int;
                                        absDx = (dx < 0 ? -dx : dx);
                                        var flag14: Bool;
                                        flag14 = absDiff > absDx;
                                        if (flag14) {
                                            n27 = n3;
                                            n28 = cx;
                                            n29 = n5;
                                            n30 = cx2;
                                        }
                                        if (n29 < n27) {
                                            var n35: Int;
                                            n35 = n27;
                                            n27 = n29;
                                            n29 = n35;
                                            var n36: Int;
                                            n36 = n28;
                                            n28 = n30;
                                            n30 = n36;
                                        }
                                        var diff2: Int;
                                        diff2 = n29 - n27;
                                        var diff3: Int;
                                        diff3 = n30 - n28;
                                        var abs3: Int;
                                        var abs2: Int = (diff3 < 0 ? -diff3 : diff3);
                                        abs3 = Math.floor(abs2);
                                        var n39: Int;
                                        n39 = Math.floor(diff2 / 2.0);
                                        var n40: Int;
                                        n40 = n28;
                                        var n41: Int;
                                        n41 = (n28 < n30 ? 1 : -1);
                                        var sightCheckCase2: Bool;
                                        sightCheckCase2 = true;
                                        if (flag14) {
                                            for (i3 in n27...n29 + 1) {
                                                if (!isPositionEmptyWithoutOneWay(n40, i3)) {
                                                    sightCheckCase2 = false;
                                                    break;
                                                }
                                                var diff: Int;
                                                diff = n39 - abs3;
                                                n39 = diff;
                                                if (diff < 0) {
                                                    n40 += n41;
                                                    n39 += diff2;
                                                }
                                            }
                                        } else {
                                            for (i4 in n27...n29 + 1) {
                                                if (!isPositionEmptyWithoutOneWay(i4, n40)) {
                                                    sightCheckCase2 = false;
                                                    break;
                                                }
                                                var diff: Int;
                                                diff = n39 - abs3;
                                                n39 = diff;
                                                if (diff < 0) {
                                                    n40 += n41;
                                                    n39 += diff2;
                                                }
                                            }
                                        }
                                        sightCheckCase = sightCheckCase2;
                                    }
                                }
                            }
                        } else {
                            sightCheckCase = false;
                        }
                        if (sightCheckCase) {
                            f = ee2.getDiminishingFactor(27, 5, 30, null);
                            ee2.setAffectS(23, cast(this.get_curSkillInf().props.duration, Float) * f);
                        }
                    }
                    Bresenham.iterateDisc(b.cx, b.cy, 2, function(x2: Int, y: Int) {
                if (b.sightCheckCase(x2, y, (null : Null<Int>))) {
                    this.owner._level.addTickAreaAffectS(x2, y, 92, 4.0, 0.0);
                }
            });
                }
        };
        b.onBlock = function(e: Bool): Void {
            this.owner._level.fx.bulletHit((b.cx + b.xr) * 24.0, (b.cy + b.yr) * 24.0 - b.hei * 0.5, Math.atan2(b.dy + b.bdy, b.dx + b.bdx), b.getTailColor(), null);
            this.owner._level.fx.smallIceExplosion((b.cx + b.xr) * 24.0, (b.cy + b.yr) * 24.0 - b.hei * 0.5, b.getTailColor());
        };
        b.doExtraTail = this.doTail.bind(b);
        if (bulletsOut != null) {
            bulletsOut.push(b);
        }
        this.owner._level.fx.shoot(super.get_shootX(), super.get_shootY(), ang, b.getTailColor());
        FlashLight.create(this.owner._level, super.get_shootX(), super.get_shootY(), b.getTailColor(), 48.0, 0.8, null, null);
    }
}
