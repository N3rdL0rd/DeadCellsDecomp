// This file has been completely decompiled.
package tool.weap.bow;

import level.LevelMap;
import level.LevelTypes.SpotFlags;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;

class ExplosiveCrossBow extends tool.weap.BaseBow {
    public function new(o: en.Hero, i: tool.InventItem) {
        super(o, i);
    }

    public override function get_shootY(): Float {
        var owner: en.Hero = this.owner;
        return (owner.cy + owner.yr) * 24.0 - (this.owner.affects[0].length > 0 ? 24.0 : 37.599999999999994);
    }

    public override function get_shootX(): Float {
        return this.owner.get_shootX() + (this.owner.affects[0].length > 0 ? 4 : 0);
    }

    public override function onBowCharging(r: Float): Void {
        super.onBowCharging(r);
        this.owner._level.fx.chargeCircleToDot(this.get_shootX() + this.owner.dir * 30, this.get_shootY(), 20.0, r, 14768158, null);
    }

    public function explode(b: en.Bullet, te: Entity): Void {
        if (this.destroyed || super.get_curSkill() == null) {
            return;
        }
        super.playHitSfx(null, null);
        this.owner._level.fx.deflagration((b.cx + b.xr) * 24.0, (b.cy + b.yr) * 24.0 - b.hei * 0.5, 24.0 * cast(this.get_curSkillInf().props.range, Float), 16701503, 9717936);
        this.owner._level.viewport.shakeS(0.6, 0.2, 0.5);
        var a: tool.atk.AttackData;
        if (te != null) {
            a = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
            a.carrier = b;
            a.addTag(2);
            tool.atk.AttackUtils.hit(a, te);
            if (Std.is(te, en.Mob)) {
                te.bump((((te == null ? b.dir : ((te.cx + te.xr) * 24.0 < (b.cx + b.xr) * 24.0 ? -1 : 1))) * (0.4 + (Math.random() * 0.19999999999999996)) * cast(this.get_curSkillInf().props.bump, Float)), -(0.1 + Math.random() * 0.1) * (cast(this.get_curSkillInf().props.bump, Float)), null);
            }
            if (a.isSuccess()) {
                te.setAffectS(8, cast(this.get_curSkillInf().props.duration, Float) * te.getDiminishingFactor(26, 1, 2, null));
            }
        }
        var owner: en.Hero = this.owner;
        var e: tool.Team.TeamIterator;
        if (owner._team == null) {
            e = null;
        } else {
            var team: tool.Team = owner._team;
            e = team.opponentsIterator.reset(team);
        }
        while (e.hasNext()) {
            var e1: Entity = e.next();
            var flag: Bool;
            if (e1 != te && e1.life > 0 && !e1.destroyed && e1.canBeHitBy(this.owner)) {
                var value: Float;
                if (e1 == null) {
                    value = 99999.0;
                } else {
                    var value2: Float;
                    if (e1 == null) {
                        value2 = 99999.0;
                    } else {
                        var heiScale: Float = 0.020833333333333332;
                        var value3: Float;
                        value3 = (b.cx + b.xr) - (e1.cx + e1.xr);
                        var dy: Float = ((b.cy + b.yr) - heiScale * b.hei) - ((e1.cy + e1.yr) - heiScale * e1.hei);
                        value2 = value3 * value3 + dy * dy;
                    }
                    value = Math.sqrt(value2);
                }
                var curSkillInf: Rows.StrikeRow = this.get_curSkillInf();
                flag = value <= cast(curSkillInf.props.range, Float);
            } else {
                flag = false;
            }
            var flag2: Bool;
            if (flag) {
                var sightSelf: en.Bullet = b;
                var pickFlag: Bool = false;
                var pickLimit: Null<Int> = null;
                var sightB: en.Bullet = sightSelf;
                var flag3: Bool;
                if (Std.is(e1, en.inter.Door) || Std.is(e1, en.active.EtheralDoorSocle)) {
                    var levelMap: LevelMap = (sightB._level == null ? null : sightB._level.map);
                    var e1Cx3: Int;
                    e1Cx3 = e1.cx;
                    var e1Cy3: Int;
                    e1Cy3 = e1.cy;
                    if (e1Cx3 >= 0 && e1Cx3 < levelMap.wid && e1Cy3 >= 0 && e1Cy3 < levelMap.hei) {
                        var wid2: Int;
                        flag3 = levelMap.collisions[e1Cx3 + e1Cy3 * levelMap.wid] & 1 != 0;
                    } else {
                        flag3 = true;
                    }
                } else {
                    flag3 = false;
                }
                if (flag3) {
                    flag2 = sightB.sightCheckCase((e1.cx - 1), e1.cy, (null : Null<Int>)) || sightB.sightCheckCase(e1.cx + 1, e1.cy, (null : Null<Int>));
                } else {
                    var n: Int;
                    n = Std.int((sightB.cx + sightB.xr) * 24.0 / 24.0);
                    var n2: Int;
                    n2 = Std.int((((sightB.cy + sightB.yr) * 24.0) - sightB.hei * 0.5) / 24.0);
                    var n3: Int;
                    n3 = Std.int((e1.cx + e1.xr) * 24.0 / 24.0);
                    var n4: Int;
                    n4 = Std.int((((e1.cy + e1.yr) * 24.0) - e1.hei * 0.5) / 24.0);
                    if (pickLimit != null) {
                        var n5: Int;
                        n5 = n;
                        var n6: Int;
                        n6 = n2;
                        var n7: Int;
                        n7 = n3;
                        var n8: Int;
                        n8 = n4;
                        var levelMap2: LevelMap = (sightB._level == null ? null : sightB._level.map);
                        var levelMap3: LevelMap;
                        var flag4: Bool;
                        if (!(n >= 0 && n < levelMap2.wid && n2 >= 0 && n2 < levelMap2.hei) || (n >= 0 && n < levelMap2.wid && n2 >= 0 && n2 < levelMap2.hei ? levelMap2.collisions[n + n2 * levelMap2.wid] & 1 != 0 : true) && levelMap2.collisions[n + n2 * levelMap2.wid] & 4 == 0) {
                            if (pickFlag) {
                                if (sightB._level == null) {
                                    levelMap3 = null;
                                } else {
                                    levelMap3 = sightB._level.map;
                                }
                                if (n >= 0 && n < levelMap3.wid && n2 >= 0 && n2 < levelMap3.hei) {
                                    if (levelMap3.collisions[n + n2 * levelMap3.wid] & 8 != 0) {
                                        if (levelMap3.hasColl(n, n2 + 1)) {
                                            var rtIndex = n2 - 1;
                                            flag4 = n >= 0 && n < levelMap3.wid && rtIndex >= 0 && rtIndex < levelMap3.hei && levelMap3.collisions[n + (rtIndex) * levelMap3.wid] & 512 != 0;
                                        } else {
                                            flag4 = true;
                                        }
                                    } else {
                                        flag4 = false;
                                    }
                                } else {
                                    flag4 = false;
                                }
                            } else {
                                flag4 = false;
                            }
                        } else {
                            flag4 = true;
                        }
                        var flag5: Bool;
                        if (!flag4) {
                            var levelMap4: LevelMap = (sightB._level == null ? null : sightB._level.map);
                            var pickLimit2: Int;
                            pickLimit2 = cast(pickLimit, Int);
                            var wid6: Int;
                            var n9: Int;
                            n9 = n + n2 * levelMap4.wid;
                            if (n9 >= levelMap4.fastSpots.length) {
                                flag5 = false;
                            } else {
                                var fastSpots2: Array<SpotFlags>;
                                var fastSpot: SpotFlags;
                                fastSpot = levelMap4.fastSpots[n9];
                                if (fastSpot != null && (pickLimit2 > 31 ? fastSpot.high : fastSpot.low) & 1 << pickLimit2 != 0) { flag5 = true; } else { flag5 = false; }
                            }
                        } else {
                            flag5 = true;
                        }
                        var flag6: Bool;
                        if (flag5) {
                            var levelMap5: LevelMap = (sightB._level == null ? null : sightB._level.map);
                            var levelMap6: LevelMap;
                            var flag7: Bool;
                            if (!(n3 >= 0 && n3 < levelMap5.wid && n4 >= 0 && n4 < levelMap5.hei) || (n3 >= 0 && n3 < levelMap5.wid && n4 >= 0 && n4 < levelMap5.hei ? levelMap5.collisions[n3 + n4 * levelMap5.wid] & 1 != 0 : true) && levelMap5.collisions[n3 + n4 * levelMap5.wid] & 4 == 0) {
                                if (pickFlag) {
                                    if (sightB._level == null) {
                                        levelMap6 = null;
                                    } else {
                                        levelMap6 = sightB._level.map;
                                    }
                                    if (n3 >= 0 && n3 < levelMap6.wid && n4 >= 0 && n4 < levelMap6.hei) {
                                        if (levelMap6.collisions[n3 + n4 * levelMap6.wid] & 8 != 0) {
                                            if (levelMap6.hasColl(n3, n4 + 1)) {
                                                var rtIndex = n4 - 1;
                                                flag7 = n3 >= 0 && n3 < levelMap6.wid && rtIndex >= 0 && rtIndex < levelMap6.hei && levelMap6.collisions[n3 + (rtIndex) * levelMap6.wid] & 512 != 0;
                                            } else {
                                                flag7 = true;
                                            }
                                        } else {
                                            flag7 = false;
                                        }
                                    } else {
                                        flag7 = false;
                                    }
                                } else {
                                    flag7 = false;
                                }
                            } else {
                                flag7 = true;
                            }
                            var flag8: Bool;
                            if (!flag7) {
                                var levelMap7: LevelMap = (sightB._level == null ? null : sightB._level.map);
                                var pickLimit3: Int;
                                pickLimit3 = cast(pickLimit, Int);
                                var wid9: Int;
                                var n10: Int;
                                n10 = n3 + n4 * levelMap7.wid;
                                if (n10 >= levelMap7.fastSpots.length) {
                                    flag8 = false;
                                } else {
                                    var fastSpots3: Array<SpotFlags>;
                                    var fastSpot2: SpotFlags;
                                    fastSpot2 = levelMap7.fastSpots[n10];
                                    if (fastSpot2 != null && (pickLimit3 > 31 ? fastSpot2.high : fastSpot2.low) & 1 << pickLimit3 != 0) { flag8 = true; } else { flag8 = false; }
                                }
                            } else {
                                flag8 = true;
                            }
                            flag6 = !flag8;
                        } else {
                            flag6 = true;
                        }
                        if (flag6) {
                            flag2 = false;
                        } else {
                            var n11: Int;
                            n11 = n4 - n2;
                            var n12: Int;
                            n12 = n3 - n;
                            var n13: Int;
                            n13 = (n11 < 0 ? -n11 : n11);
                            var n14: Int;
                            n14 = (n12 < 0 ? -n12 : n12);
                            var flag9: Bool;
                            flag9 = n13 > n14;
                            if (flag9) {
                                n5 = n2;
                                n6 = n;
                                n7 = n4;
                                n8 = n3;
                            }
                            if (n7 < n5) {
                                var tmpSwap: Int = n5;
                                n5 = n7;
                                n7 = tmpSwap;
                                tmpSwap = n6;
                                n6 = n8;
                                n8 = tmpSwap;
                            }
                            var n15: Int;
                            n15 = n7 - n5;
                            var n16: Int;
                            n16 = n8 - n6;
                            var absTmp2: Int;
                            var absTmp: Int = (n16 < 0 ? -n16 : n16);
                            absTmp2 = Math.floor(absTmp);
                            var n17: Int;
                            n17 = Math.floor(n15 / 2.0);
                            var n18: Int;
                            n18 = n6;
                            var n19: Int;
                            n19 = (n6 < n8 ? 1 : -1);
                            var flag10: Bool;
                            flag10 = true;
                            if (flag9) {
                                for (i in n5...n7 + 1) {
                                    var levelMap8: LevelMap = (sightB._level == null ? null : sightB._level.map);
                                    var levelMap9: LevelMap;
                                    var flag11: Bool;
                                    if (!(n18 >= 0 && n18 < levelMap8.wid && i >= 0 && i < levelMap8.hei) || (n18 >= 0 && n18 < levelMap8.wid && i >= 0 && i < levelMap8.hei ? levelMap8.collisions[n18 + i * levelMap8.wid] & 1 != 0 : true) && levelMap8.collisions[n18 + i * levelMap8.wid] & 4 == 0) {
                                        if (pickFlag) {
                                            if (sightB._level == null) {
                                                levelMap9 = null;
                                            } else {
                                                levelMap9 = sightB._level.map;
                                            }
                                            if (n18 >= 0 && n18 < levelMap9.wid && i >= 0 && i < levelMap9.hei) {
                                                if (levelMap9.collisions[n18 + i * levelMap9.wid] & 8 != 0) {
                                                    if (levelMap9.hasColl(n18, i + 1)) {
                                                        var rtIndex = i - 1;
                                                        flag11 = n18 >= 0 && n18 < levelMap9.wid && rtIndex >= 0 && rtIndex < levelMap9.hei && levelMap9.collisions[n18 + (rtIndex) * levelMap9.wid] & 512 != 0;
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
                                    } else {
                                        flag11 = true;
                                    }
                                    var flag12: Bool;
                                    if (!flag11) {
                                        var levelMap10: LevelMap = (sightB._level == null ? null : sightB._level.map);
                                        var pickLimit4: Int;
                                        pickLimit4 = cast(pickLimit, Int);
                                        var wid11: Int;
                                        var n20: Int;
                                        n20 = n18 + i * levelMap10.wid;
                                        if (n20 >= levelMap10.fastSpots.length) {
                                            flag12 = false;
                                        } else {
                                            var fastSpots4: Array<SpotFlags>;
                                            var fastSpot3: SpotFlags;
                                            fastSpot3 = levelMap10.fastSpots[n20];
                                            if (fastSpot3 != null && (pickLimit4 > 31 ? fastSpot3.high : fastSpot3.low) & 1 << pickLimit4 != 0) { flag12 = true; } else { flag12 = false; }
                                        }
                                    } else {
                                        flag12 = true;
                                    }
                                    if (!flag12) {
                                        flag10 = false;
                                        break;
                                    }
                                    var n21: Int;
                                    n21 = n17 - absTmp2;
                                    n17 = n21;
                                    if (n21 < 0) {
                                        n18 += n19;
                                        n17 += n15;
                                    }
                                }
                            } else {
                                for (i2 in n5...n7 + 1) {
                                    var levelMap11: LevelMap = (sightB._level == null ? null : sightB._level.map);
                                    var levelMap12: LevelMap;
                                    var flag13: Bool;
                                    if (!(i2 >= 0 && i2 < levelMap11.wid && n18 >= 0 && n18 < levelMap11.hei) || (i2 >= 0 && i2 < levelMap11.wid && n18 >= 0 && n18 < levelMap11.hei ? levelMap11.collisions[i2 + n18 * levelMap11.wid] & 1 != 0 : true) && levelMap11.collisions[i2 + n18 * levelMap11.wid] & 4 == 0) {
                                        if (pickFlag) {
                                            if (sightB._level == null) {
                                                levelMap12 = null;
                                            } else {
                                                levelMap12 = sightB._level.map;
                                            }
                                            if (i2 >= 0 && i2 < levelMap12.wid && n18 >= 0 && n18 < levelMap12.hei) {
                                                if (levelMap12.collisions[i2 + n18 * levelMap12.wid] & 8 != 0) {
                                                    if (levelMap12.hasColl(i2, n18 + 1)) {
                                                        var rtIndex = n18 - 1;
                                                        flag13 = i2 >= 0 && i2 < levelMap12.wid && rtIndex >= 0 && rtIndex < levelMap12.hei && levelMap12.collisions[i2 + (rtIndex) * levelMap12.wid] & 512 != 0;
                                                    } else {
                                                        flag13 = true;
                                                    }
                                                } else {
                                                    flag13 = false;
                                                }
                                            } else {
                                                flag13 = false;
                                            }
                                        } else {
                                            flag13 = false;
                                        }
                                    } else {
                                        flag13 = true;
                                    }
                                    var flag14: Bool;
                                    if (!flag13) {
                                        var levelMap13: LevelMap = (sightB._level == null ? null : sightB._level.map);
                                        var pickLimit5: Int;
                                        pickLimit5 = cast(pickLimit, Int);
                                        var wid14: Int;
                                        var n22: Int;
                                        n22 = i2 + n18 * levelMap13.wid;
                                        if (n22 >= levelMap13.fastSpots.length) {
                                            flag14 = false;
                                        } else {
                                            var fastSpots5: Array<SpotFlags>;
                                            var fastSpot4: SpotFlags;
                                            fastSpot4 = levelMap13.fastSpots[n22];
                                            if (fastSpot4 != null && (pickLimit5 > 31 ? fastSpot4.high : fastSpot4.low) & 1 << pickLimit5 != 0) { flag14 = true; } else { flag14 = false; }
                                        }
                                    } else {
                                        flag14 = true;
                                    }
                                    if (!flag14) {
                                        flag10 = false;
                                        break;
                                    }
                                    var n23: Int;
                                    n23 = n17 - absTmp2;
                                    n17 = n23;
                                    if (n23 < 0) {
                                        n18 += n19;
                                        n17 += n15;
                                    }
                                }
                            }
                            flag2 = flag10;
                        }
                    } else {
                        var n24: Int;
                        n24 = n;
                        var n25: Int;
                        n25 = n2;
                        var n26: Int;
                        n26 = n3;
                        var n27: Int;
                        n27 = n4;
                        var isPositionEmptyWithoutOneWay: ((Int, Int) -> Bool) = (pickFlag ? sightB.isPositionEmptyWithoutOneWay : sightB.isPositionEmpty);
                        if (!(isPositionEmptyWithoutOneWay(n, n2) && isPositionEmptyWithoutOneWay(n3, n4))) {
                            flag2 = false;
                        } else {
                            var n28: Int;
                            n28 = n4 - n2;
                            var n29: Int;
                            n29 = n3 - n;
                            var n30: Int;
                            n30 = (n28 < 0 ? -n28 : n28);
                            var n31: Int;
                            n31 = (n29 < 0 ? -n29 : n29);
                            var flag15: Bool;
                            flag15 = n30 > n31;
                            if (flag15) {
                                n24 = n2;
                                n25 = n;
                                n26 = n4;
                                n27 = n3;
                            }
                            if (n26 < n24) {
                                var tmpSwap: Int = n24;
                                n24 = n26;
                                n26 = tmpSwap;
                                tmpSwap = n25;
                                n25 = n27;
                                n27 = tmpSwap;
                            }
                            var n32: Int;
                            n32 = n26 - n24;
                            var n33: Int;
                            n33 = n27 - n25;
                            var absTmp3: Int;
                            var absTmp: Int = (n33 < 0 ? -n33 : n33);
                            absTmp3 = Math.floor(absTmp);
                            var n34: Int;
                            n34 = Math.floor(n32 / 2.0);
                            var n35: Int;
                            n35 = n25;
                            var n36: Int;
                            n36 = (n25 < n27 ? 1 : -1);
                            var flag16: Bool;
                            flag16 = true;
                            if (flag15) {
                                for (i3 in n24...n26 + 1) {
                                    if (!isPositionEmptyWithoutOneWay(n35, i3)) {
                                        flag16 = false;
                                        break;
                                    }
                                    var n37: Int;
                                    n37 = n34 - absTmp3;
                                    n34 = n37;
                                    if (n37 < 0) {
                                        n35 += n36;
                                        n34 += n32;
                                    }
                                }
                            } else {
                                for (i4 in n24...n26 + 1) {
                                    if (!isPositionEmptyWithoutOneWay(i4, n35)) {
                                        flag16 = false;
                                        break;
                                    }
                                    var n38: Int;
                                    n38 = n34 - absTmp3;
                                    n34 = n38;
                                    if (n38 < 0) {
                                        n35 += n36;
                                        n34 += n32;
                                    }
                                }
                            }
                            flag2 = flag16;
                        }
                    }
                }
            } else {
                flag2 = false;
            }
            if (flag2) {
                a = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
                a.carrier = b;
                var curSkillInf2: Rows.StrikeRow = this.get_curSkillInf();
                a.overrideBaseDamage(curSkillInf2.props.power2);
                tool.atk.AttackUtils.hit(a, e1);
                if (Std.is(e1, en.Mob)) {
                    e1.bump((e1 == null ? b.dir : ((b.cx + b.xr) * 24.0 > (e1.cx + e1.xr) * 24.0 ? -1 : 1)) * (0.4 + Math.random() * 0.19999999999999996) * cast(this.get_curSkillInf().props.bump, Float), -(0.1 + Math.random() * 0.1) * cast(this.get_curSkillInf().props.bump, Float), null);
                }
                if (a.isSuccess()) {
                                        e1.setAffectS(8, cast(this.get_curSkillInf().props.duration2, Float) * e1.getDiminishingFactor(26, 1, 3, null));
                }
            }
        }
    }

    public override function shoot(bulletsOut: Array<en.Bullet>): Void {
        super.shoot(bulletsOut);
        var ang: Float = super.getBowTargetAng(cast 11, null, false);
        var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
        atk.overrideBaseDamage(0);
        var value: Null<Float> = cast 1;
        if (value == null) {
            value = 1.0;
        }
        var b: en.Bullet = new en.Bullet(this.owner, atk, ang, value, "smallArrow");
        b.init();
        b.enableHeroFalling(null);
        b.shootFromWeapon(this);
        b.maxDist = (cast 11) * 24.0;
        b.tail = en.BulletTail.Line(cast(super.get_curSkillInf().glowColor, Int), 0.7, null);
        var bSpr: HSprite = b.spr;
        bSpr.set(null, "explosiveArrow");
        b.ammoSkin = "brokenExplosiveArrow";
        var glowColor: Int = cast(super.get_curSkillInf().glowColor, Int);
        var value2: Null<Float> = cast 2;
        if (value2 == null) {
            value2 = 1.0;
        }
        b.removeAllLights(true);
        var value3: Float = 0.9 + Math.random() * 0.20000000000000007;
        b.createLight(glowColor, 1.2 * cast(value2, Float), 5.0 * value3, 0.35);
        b.onBulletHit = (this_, e) -> {
            if (!this_.dontStopBullets) {
                this.explode(b, this_);
            }
            return;
        };
        b.onBlock = (__lam0: Bool) -> {
            explode(b, null);
        };
        if (bulletsOut != null) {
            bulletsOut.push(b);
        }
        this.owner._level.fx.shoot(this.get_shootX(), this.get_shootY(), ang, b.getTailColor());
        FlashLight.create(this.owner._level, this.get_shootX() + this.owner.dir * 30, this.get_shootY(), 33023, 48.0, 0.8, null, null);
    }
}
