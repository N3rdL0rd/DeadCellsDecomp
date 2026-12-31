// This file has been completely decompiled.
package tool.weap.bow;

import level.LevelMap;
import level.LevelTypes.SpotFlags;
import libs.heaps.slib.AnimManager.SpriteLib;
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
        this.owner._level.fx.tailFrost(b, 8747717);
        var bSpr: HSprite = b.spr;
        bSpr.scaleY *= -1.0;
    }

    public override function shoot(bulletsOut: Array<en.Bullet>): Void {
        super.shoot(bulletsOut);
        var c: Int = 8747717;
        var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
        var ang: Float = super.getBowTargetAng(cast 11, null, null);
        var value: Null<Float> = 1.2;
        if (value == null) {
            value = 1.0;
        }
        var b: en.Bullet = new en.Bullet(this.owner, atk, ang, value, "smallArrow");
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
        var n: Int = Std.int(cast(value2, Float) * 255.0) << 24 | c;
        sprColor.x = (n >> 16 & 255) / 255.0;
        sprColor.y = (n >> 8 & 255) / 255.0;
        sprColor.z = (n & 255) / 255.0;
        sprColor.w = (n >>> 24) / 255.0;
        b.spr.blendMode = h2d.BlendMode.Add;
        var value3: Null<Float> = cast 2;
        if (value3 == null) {
            value3 = 1.0;
        }
        b.removeAllLights(true);
        var value4: Float = 0.9 + Math.random() * 0.20000000000000007;
        b.createLight(c, 1.2 * cast(value3, Float), 5.0 * value4, 0.35);
        b.onBulletHit = function(entity: Entity, __lam1: tool.atk.AttackData): Void {
    var pickFlag: Bool = false;
    var pickLimit: Null<Int> = null;
                this.owner._level.fx.bulletHit((b.cx + b.xr) * 24.0, (b.cy + b.yr) * 24.0 - b.hei * 0.5, Math.atan2(b.dy + b.bdy, b.dx + b.bdx), b.getTailColor(), null);
                this.owner._level.fx.smallIceExplosion((b.cx + b.xr) * 24.0, (b.cy + b.yr) * 24.0 - b.hei * 0.5, b.getTailColor());
                if (__lam1.isSuccess()) {
                    var f: Float = entity.getDiminishingFactor(27, 5, 30, null);
                    entity.setAffectS(23, cast(this.get_curSkillInf().props.duration, Float) * f);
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
                        var ee1: Entity;
                        ee1 = ee.next();
                        var flag: Bool;
                        if (ee1 != entity) {
                            var value5: Float;
                            if (ee1 == null) {
                                value5 = 99999.0;
                            } else {
                                var value6: Float;
                                if (ee1 == null) {
                                    value6 = 99999.0;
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
                                    ee1Cx2 = ee1.cx;
                                    var value8: Float;
                                    value8 = value7 - (ee1Cx2 + ee1.xr);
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
                                    ee1Cy2 = ee1.cy;
                                    var value10: Float;
                                    value10 = ee1Cy2 + ee1.yr;
                                    var value4: Float;
                                    value4 = value3 - (value10 - 0.020833333333333332 * ee1.hei);
                                    value6 = value8 * value8 + value4 * value4;
                                }
                                value5 = Math.sqrt(value6);
                            }
                            flag = value5 <= cast(this.get_curSkillInf().props.range, Float);
                        } else {
                            flag = false;
                        }
                        var sightCheckCase: Bool;
                        if (flag) {
                            var entity2: Entity;
                            entity2 = b;
                            var flag2: Bool;
                            if (!Std.is(ee1, en.inter.Door) && !Std.is(ee1, en.active.EtheralDoorSocle)) {
                                flag2 = false;
                            } else {
                                var levelMap: LevelMap = (b._level == null ? null : b._level.map);
                                var ee1Cx3: Int;
                                ee1Cx3 = ee1.cx;
                                var ee1Cy3: Int;
                                ee1Cy3 = ee1.cy;
                                if (ee1Cx3 >= 0 && ee1Cx3 < levelMap.wid && ee1Cy3 >= 0 && ee1Cy3 < levelMap.hei) {
                                    var wid2: Int;
                                    flag2 = levelMap.collisions[ee1Cx3 + ee1Cy3 * levelMap.wid] & 1 != 0;
                                } else {
                                    flag2 = true;
                                }
                            }
                            if (flag2) {
                                sightCheckCase = (!b.sightCheckCase(ee1.cx - 1, ee1.cy, (null : Null<Int>)) ? b.sightCheckCase(ee1.cx + 1, ee1.cy, (null : Null<Int>)) : true);
                            } else {
                                var bullet6: en.Bullet;
                                bullet6 = b;
                                var cx5: Float;
                                cx5 = bullet6.cx;
                                var bullet7: en.Bullet;
                                bullet7 = b;
                                var n2: Int;
                                n2 = Std.int((cx5 + bullet7.xr) * 24.0 / 24.0);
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
                                ee1Cx7 = ee1.cx;
                                var n4: Int;
                                n4 = Std.int((ee1Cx7 + ee1.xr) * 24.0 / 24.0);
                                var ee1Cy7: Float;
                                ee1Cy7 = ee1.cy;
                                var value12: Float;
                                value12 = (ee1Cy7 + ee1.yr) * 24.0;
                                var n5: Int;
                                n5 = Std.int((value12 - ee1.hei * 0.5) / 24.0);
                                if (pickLimit != null) {
                                    var n6: Int;
                                    n6 = n2;
                                    var n7: Int;
                                    n7 = n3;
                                    var n8: Int;
                                    n8 = n4;
                                    var n9: Int;
                                    n9 = n5;
                                    var levelMap2: LevelMap = (entity2._level == null ? null : entity2._level.map);
                                    var levelMap3: LevelMap;
                                    var flag3: Bool;
                                    if (!(n2 >= 0 && n2 < levelMap2.wid && n3 >= 0 && n3 < levelMap2.hei) || (n2 >= 0 && n2 < levelMap2.wid && n3 >= 0 && n3 < levelMap2.hei ? levelMap2.collisions[n2 + n3 * levelMap2.wid] & 1 != 0 : true) && levelMap2.collisions[n2 + n3 * levelMap2.wid] & 4 == 0) {
                                        if (pickFlag) {
                                            if (entity2._level == null) {
                                                levelMap3 = null;
                                            } else {
                                                levelMap3 = entity2._level.map;
                                            }
                                            if (n2 >= 0 && n2 < levelMap3.wid && n3 >= 0 && n3 < levelMap3.hei) {
                                                if (levelMap3.collisions[n2 + n3 * levelMap3.wid] & 8 != 0) {
                                                    if (levelMap3.hasColl(n2, n3 + 1)) {
                                                        var rtIndex = n3 - 1;
                                                        flag3 = n2 >= 0 && n2 < levelMap3.wid && rtIndex >= 0 && rtIndex < levelMap3.hei && levelMap3.collisions[n2 + (rtIndex) * levelMap3.wid] & 512 != 0;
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
                                        var n10: Int;
                                        n10 = n2 + n3 * levelMap4.wid;
                                        if (n10 >= levelMap4.fastSpots.length) {
                                            flag4 = false;
                                        } else {
                                            var fastSpot: SpotFlags;
                                            fastSpot = levelMap4.fastSpots[n10];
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
                                        if (!(n4 >= 0 && n4 < levelMap5.wid && n5 >= 0 && n5 < levelMap5.hei) || (n4 >= 0 && n4 < levelMap5.wid && n5 >= 0 && n5 < levelMap5.hei ? levelMap5.collisions[n4 + n5 * levelMap5.wid] & 1 != 0 : true) && levelMap5.collisions[n4 + n5 * levelMap5.wid] & 4 == 0) {
                                            if (pickFlag) {
                                                if (entity2._level == null) {
                                                    levelMap6 = null;
                                                } else {
                                                    levelMap6 = entity2._level.map;
                                                }
                                                if (n4 >= 0 && n4 < levelMap6.wid && n5 >= 0 && n5 < levelMap6.hei) {
                                                    if (levelMap6.collisions[n4 + n5 * levelMap6.wid] & 8 != 0) {
                                                        if (levelMap6.hasColl(n4, n5 + 1)) {
                                                            var rtIndex = n5 - 1;
                                                            flag6 = n4 >= 0 && n4 < levelMap6.wid && rtIndex >= 0 && rtIndex < levelMap6.hei && levelMap6.collisions[n4 + (rtIndex) * levelMap6.wid] & 512 != 0;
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
                                            var n11: Int;
                                            n11 = n4 + n5 * levelMap7.wid;
                                            if (n11 >= levelMap7.fastSpots.length) {
                                                flag7 = false;
                                            } else {
                                                var fastSpot2: SpotFlags;
                                                fastSpot2 = levelMap7.fastSpots[n11];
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
                                        var n12: Int;
                                        n12 = n5 - n3;
                                        var n13: Int;
                                        n13 = n4 - n2;
                                        var n14: Int;
                                        n14 = (n12 < 0 ? -n12 : n12);
                                        var n15: Int;
                                        n15 = (n13 < 0 ? -n13 : n13);
                                        var flag8: Bool;
                                        flag8 = n14 > n15;
                                        if (flag8) {
                                            n6 = n3;
                                            n7 = n2;
                                            n8 = n5;
                                            n9 = n4;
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
                                        var n18: Int;
                                        n18 = n8 - n6;
                                        var n19: Int;
                                        n19 = n9 - n7;
                                        var abs: Int;
                                        var abs1: Int = (n19 < 0 ? -n19 : n19);
                                        abs = Math.floor(abs1);
                                        var n20: Int;
                                        n20 = Math.floor(n18 / 2.0);
                                        var n21: Int;
                                        n21 = n7;
                                        var n22: Int;
                                        n22 = (n7 < n9 ? 1 : -1);
                                        var flag9: Bool;
                                        flag9 = true;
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
                                                    var n23: Int;
                                                    n23 = n21 + i * levelMap10.wid;
                                                    if (n23 >= levelMap10.fastSpots.length) {
                                                        flag11 = false;
                                                    } else {
                                                        var fastSpot3: SpotFlags;
                                                        fastSpot3 = levelMap10.fastSpots[n23];
                                                        if (fastSpot3 != null && (pickLimit4 > 31 ? fastSpot3.high : fastSpot3.low) & 1 << pickLimit4 != 0) { flag11 = true; } else { flag11 = false; }
                                                    }
                                                } else {
                                                    flag11 = true;
                                                }
                                                if (!flag11) {
                                                    flag9 = false;
                                                    break;
                                                }
                                                var n24: Int;
                                                n24 = n20 - abs;
                                                n20 = n24;
                                                if (n24 < 0) {
                                                    n21 += n22;
                                                    n20 += n18;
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
                                                    var n25: Int;
                                                    n25 = i2 + n21 * levelMap13.wid;
                                                    if (n25 >= levelMap13.fastSpots.length) {
                                                        flag13 = false;
                                                    } else {
                                                        var fastSpot4: SpotFlags;
                                                        fastSpot4 = levelMap13.fastSpots[n25];
                                                        if (fastSpot4 != null && (pickLimit5 > 31 ? fastSpot4.high : fastSpot4.low) & 1 << pickLimit5 != 0) { flag13 = true; } else { flag13 = false; }
                                                    }
                                                } else {
                                                    flag13 = true;
                                                }
                                                if (!flag13) {
                                                    flag9 = false;
                                                    break;
                                                }
                                                var n26: Int;
                                                n26 = n20 - abs;
                                                n20 = n26;
                                                if (n26 < 0) {
                                                    n21 += n22;
                                                    n20 += n18;
                                                }
                                            }
                                        }
                                        sightCheckCase = flag9;
                                    }
                                } else {
                                    var n27: Int;
                                    n27 = n2;
                                    var n28: Int;
                                    n28 = n3;
                                    var n29: Int;
                                    n29 = n4;
                                    var n30: Int;
                                    n30 = n5;
                                    var isPositionEmptyWithoutOneWay: ((Int, Int) -> Bool) = (pickFlag ? b.isPositionEmptyWithoutOneWay : b.isPositionEmpty);
                                    if (!(isPositionEmptyWithoutOneWay(n2, n3) && isPositionEmptyWithoutOneWay(n4, n5))) {
                                        sightCheckCase = false;
                                    } else {
                                        var n31: Int;
                                        n31 = n5 - n3;
                                        var n32: Int;
                                        n32 = n4 - n2;
                                        var n33: Int;
                                        n33 = (n31 < 0 ? -n31 : n31);
                                        var n34: Int;
                                        n34 = (n32 < 0 ? -n32 : n32);
                                        var flag14: Bool;
                                        flag14 = n33 > n34;
                                        if (flag14) {
                                            n27 = n3;
                                            n28 = n2;
                                            n29 = n5;
                                            n30 = n4;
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
                                        var n37: Int;
                                        n37 = n29 - n27;
                                        var n38: Int;
                                        n38 = n30 - n28;
                                        var abs3: Int;
                                        var abs2: Int = (n38 < 0 ? -n38 : n38);
                                        abs3 = Math.floor(abs2);
                                        var n39: Int;
                                        n39 = Math.floor(n37 / 2.0);
                                        var n40: Int;
                                        n40 = n28;
                                        var n41: Int;
                                        n41 = (n28 < n30 ? 1 : -1);
                                        var flag15: Bool;
                                        flag15 = true;
                                        if (flag14) {
                                            for (i3 in n27...n29 + 1) {
                                                if (!isPositionEmptyWithoutOneWay(n40, i3)) {
                                                    flag15 = false;
                                                    break;
                                                }
                                                var n42: Int;
                                                n42 = n39 - abs3;
                                                n39 = n42;
                                                if (n42 < 0) {
                                                    n40 += n41;
                                                    n39 += n37;
                                                }
                                            }
                                        } else {
                                            for (i4 in n27...n29 + 1) {
                                                if (!isPositionEmptyWithoutOneWay(i4, n40)) {
                                                    flag15 = false;
                                                    break;
                                                }
                                                var n43: Int;
                                                n43 = n39 - abs3;
                                                n39 = n43;
                                                if (n43 < 0) {
                                                    n40 += n41;
                                                    n39 += n37;
                                                }
                                            }
                                        }
                                        sightCheckCase = flag15;
                                    }
                                }
                            }
                        } else {
                            sightCheckCase = false;
                        }
                        if (sightCheckCase) {
                            f = ee1.getDiminishingFactor(27, 5, 30, null);
                            ee1.setAffectS(23, cast(this.get_curSkillInf().props.duration, Float) * f);
                        }
                    }
                    Bresenham.iterateDisc(b.cx, b.cy, 2, function(this__in: Int, x: Int) {
                if (b.sightCheckCase(this__in, x, (null : Null<Int>))) {
                    this.owner._level.addTickAreaAffectS(this__in, x, 92, 4.0, 0.0);
                }
            });
                }
        };
        b.onBlock = function(entity: Bool): Void {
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
