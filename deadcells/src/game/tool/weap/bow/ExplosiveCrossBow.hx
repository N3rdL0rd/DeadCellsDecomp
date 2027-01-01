// This file has been completely decompiled.
package tool.weap.bow;

import level.LevelMap;
import level.LevelTypes.SpotFlags;
import libs.heaps.slib.HSprite;
import level.Platform;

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
            var e: Entity = e.next();
            var flag: Bool;
            if (e != te && e.life > 0 && !e.destroyed && e.canBeHitBy(this.owner)) {
                var dist: Float;
                if (e == null) {
                    dist = 99999.0;
                } else {
                    var distSq: Float;
                    if (e == null) {
                        distSq = 99999.0;
                    } else {
                        var heiScale: Float = 0.020833333333333332;
                        var dx: Float = (b.cx + b.xr) - (e.cx + e.xr);
                        var dy: Float = ((b.cy + b.yr) - heiScale * b.hei) - ((e.cy + e.yr) - heiScale * e.hei);
                        distSq = dx * dx + dy * dy;
                    }
                    dist = Math.sqrt(distSq);
                }
                var curSkillInf: Data.Weapon_strikeChain = this.get_curSkillInf();
                flag = dist <= cast(curSkillInf.props.range, Float);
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
                if (Std.is(e, en.inter.Door) || Std.is(e, en.active.EtheralDoorSocle)) {
                    var levelMap: LevelMap = (sightB._level == null ? null : sightB._level.map);
                    var e1Cx3: Int = e.cx;
                    var e1Cy3: Int = e.cy;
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
                    flag2 = sightB.sightCheckCase((e.cx - 1), e.cy, (null : Null<Int>)) || sightB.sightCheckCase(e.cx + 1, e.cy, (null : Null<Int>));
                } else {
                    var sightBCx: Int = Std.int((sightB.cx + sightB.xr) * 24.0 / 24.0);
                    var sightBCenterCy: Int = Std.int((((sightB.cy + sightB.yr) * 24.0) - sightB.hei * 0.5) / 24.0);
                    var eCx: Int = Std.int((e.cx + e.xr) * 24.0 / 24.0);
                    var eCenterCy: Int = Std.int((((e.cy + e.yr) * 24.0) - e.hei * 0.5) / 24.0);
                    if (pickLimit != null) {
                        var n5: Int = sightBCx;
                        var n6: Int = sightBCenterCy;
                        var n7: Int = eCx;
                        var n8: Int = eCenterCy;
                        var levelMap2: LevelMap = (sightB._level == null ? null : sightB._level.map);
                        var levelMap3: LevelMap;
                        var flag4: Bool;
                        if (!(sightBCx >= 0 && sightBCx < levelMap2.wid && sightBCenterCy >= 0 && sightBCenterCy < levelMap2.hei) || (sightBCx >= 0 && sightBCx < levelMap2.wid && sightBCenterCy >= 0 && sightBCenterCy < levelMap2.hei ? levelMap2.collisions[sightBCx + sightBCenterCy * levelMap2.wid] & 1 != 0 : true) && levelMap2.collisions[sightBCx + sightBCenterCy * levelMap2.wid] & 4 == 0) {
                            if (pickFlag) {
                                if (sightB._level == null) {
                                    levelMap3 = null;
                                } else {
                                    levelMap3 = sightB._level.map;
                                }
                                if (sightBCx >= 0 && sightBCx < levelMap3.wid && sightBCenterCy >= 0 && sightBCenterCy < levelMap3.hei) {
                                    if (levelMap3.collisions[sightBCx + sightBCenterCy * levelMap3.wid] & 8 != 0) {
                                        if (levelMap3.hasColl(sightBCx, sightBCenterCy + 1)) {
                                            var rtIndex = sightBCenterCy - 1;
                                            flag4 = sightBCx >= 0 && sightBCx < levelMap3.wid && rtIndex >= 0 && rtIndex < levelMap3.hei && levelMap3.collisions[sightBCx + (rtIndex) * levelMap3.wid] & 512 != 0;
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
                            var pickLimit2: Int = cast(pickLimit, Int);
                            var wid6: Int;
                            var cellIdx: Int = sightBCx + sightBCenterCy * levelMap4.wid;
                            if (cellIdx >= levelMap4.fastSpots.length) {
                                flag5 = false;
                            } else {
                                var fastSpots2: Array<SpotFlags>;
                                var fastSpot: SpotFlags = levelMap4.fastSpots[cellIdx];
                                flag5 = fastSpot != null
                                    && (pickLimit2 > 31 ? fastSpot.high : fastSpot.low) & 1 << pickLimit2 != 0;
                            }
                        } else {
                            flag5 = true;
                        }
                        var flag6: Bool;
                        if (flag5) {
                            var levelMap5: LevelMap = (sightB._level == null ? null : sightB._level.map);
                            var levelMap6: LevelMap;
                            var flag7: Bool;
                            if (!(eCx >= 0 && eCx < levelMap5.wid && eCenterCy >= 0 && eCenterCy < levelMap5.hei) || (eCx >= 0 && eCx < levelMap5.wid && eCenterCy >= 0 && eCenterCy < levelMap5.hei ? levelMap5.collisions[eCx + eCenterCy * levelMap5.wid] & 1 != 0 : true) && levelMap5.collisions[eCx + eCenterCy * levelMap5.wid] & 4 == 0) {
                                if (pickFlag) {
                                    if (sightB._level == null) {
                                        levelMap6 = null;
                                    } else {
                                        levelMap6 = sightB._level.map;
                                    }
                                    if (eCx >= 0 && eCx < levelMap6.wid && eCenterCy >= 0 && eCenterCy < levelMap6.hei) {
                                        if (levelMap6.collisions[eCx + eCenterCy * levelMap6.wid] & 8 != 0) {
                                            if (levelMap6.hasColl(eCx, eCenterCy + 1)) {
                                                var rtIndex = eCenterCy - 1;
                                                flag7 = eCx >= 0 && eCx < levelMap6.wid && rtIndex >= 0 && rtIndex < levelMap6.hei && levelMap6.collisions[eCx + (rtIndex) * levelMap6.wid] & 512 != 0;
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
                                var pickLimit3: Int = cast(pickLimit, Int);
                                var wid9: Int;
                                var cellIdx: Int = eCx + eCenterCy * levelMap7.wid;
                                if (cellIdx >= levelMap7.fastSpots.length) {
                                    flag8 = false;
                                } else {
                                    var fastSpots3: Array<SpotFlags>;
                                    var fastSpot2: SpotFlags = levelMap7.fastSpots[cellIdx];
                                    flag8 = fastSpot2 != null
                                        && (pickLimit3 > 31 ? fastSpot2.high : fastSpot2.low) & 1 << pickLimit3 != 0;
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
                            var diff: Int = eCenterCy - sightBCenterCy;
                            var diff2: Int = eCx - sightBCx;
                            var absDiff: Int = (diff < 0 ? -diff : diff);
                            var absDiff2: Int = (diff2 < 0 ? -diff2 : diff2);
                            var flag9: Bool = absDiff > absDiff2;
                            if (flag9) {
                                n5 = sightBCenterCy;
                                n6 = sightBCx;
                                n7 = eCenterCy;
                                n8 = eCx;
                            }
                            if (n7 < n5) {
                                var tmpSwap: Int = n5;
                                n5 = n7;
                                n7 = tmpSwap;
                                tmpSwap = n6;
                                n6 = n8;
                                n8 = tmpSwap;
                            }
                            var diff3: Int = n7 - n5;
                            var diff4: Int = n8 - n6;
                            var absTmp2: Int;
                            var absTmp: Int = (diff4 < 0 ? -diff4 : diff4);
                            absTmp2 = Math.floor(absTmp);
                            var n17: Int = Math.floor(diff3 / 2.0);
                            var n18: Int = n6;
                            var n19: Int = (n6 < n8 ? 1 : -1);
                            var flag10: Bool = true;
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
                                        var pickLimit4: Int = cast(pickLimit, Int);
                                        var wid11: Int;
                                        var cellIdx: Int = n18 + i * levelMap10.wid;
                                        if (cellIdx >= levelMap10.fastSpots.length) {
                                            flag12 = false;
                                        } else {
                                            var fastSpots4: Array<SpotFlags>;
                                            var fastSpot3: SpotFlags = levelMap10.fastSpots[cellIdx];
                                            flag12 = fastSpot3 != null
                                                && (pickLimit4 > 31 ? fastSpot3.high : fastSpot3.low) & 1 << pickLimit4 != 0;
                                        }
                                    } else {
                                        flag12 = true;
                                    }
                                    if (!flag12) {
                                        flag10 = false;
                                        break;
                                    }
                                    var diff: Int = n17 - absTmp2;
                                    n17 = diff;
                                    if (diff < 0) {
                                        n18 += n19;
                                        n17 += diff3;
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
                                        var pickLimit5: Int = cast(pickLimit, Int);
                                        var wid14: Int;
                                        var cellIdx: Int = i2 + n18 * levelMap13.wid;
                                        if (cellIdx >= levelMap13.fastSpots.length) {
                                            flag14 = false;
                                        } else {
                                            var fastSpots5: Array<SpotFlags>;
                                            var fastSpot4: SpotFlags = levelMap13.fastSpots[cellIdx];
                                            flag14 = fastSpot4 != null
                                                && (pickLimit5 > 31 ? fastSpot4.high : fastSpot4.low) & 1 << pickLimit5 != 0;
                                        }
                                    } else {
                                        flag14 = true;
                                    }
                                    if (!flag14) {
                                        flag10 = false;
                                        break;
                                    }
                                    var diff: Int = n17 - absTmp2;
                                    n17 = diff;
                                    if (diff < 0) {
                                        n18 += n19;
                                        n17 += diff3;
                                    }
                                }
                            }
                            flag2 = flag10;
                        }
                    } else {
                        var n24: Int = sightBCx;
                        var n25: Int = sightBCenterCy;
                        var n26: Int = eCx;
                        var n27: Int = eCenterCy;
                        var isPositionEmptyWithoutOneWay: ((Int, Int) -> Bool) = (pickFlag ? sightB.isPositionEmptyWithoutOneWay : sightB.isPositionEmpty);
                        if (!(isPositionEmptyWithoutOneWay(sightBCx, sightBCenterCy) && isPositionEmptyWithoutOneWay(eCx, eCenterCy))) {
                            flag2 = false;
                        } else {
                            var diff: Int = eCenterCy - sightBCenterCy;
                            var diff2: Int = eCx - sightBCx;
                            var absDiff: Int = (diff < 0 ? -diff : diff);
                            var absDiff2: Int = (diff2 < 0 ? -diff2 : diff2);
                            var flag15: Bool = absDiff > absDiff2;
                            if (flag15) {
                                n24 = sightBCenterCy;
                                n25 = sightBCx;
                                n26 = eCenterCy;
                                n27 = eCx;
                            }
                            if (n26 < n24) {
                                var tmpSwap: Int = n24;
                                n24 = n26;
                                n26 = tmpSwap;
                                tmpSwap = n25;
                                n25 = n27;
                                n27 = tmpSwap;
                            }
                            var diff3: Int = n26 - n24;
                            var diff4: Int = n27 - n25;
                            var absTmp3: Int;
                            var absTmp: Int = (diff4 < 0 ? -diff4 : diff4);
                            absTmp3 = Math.floor(absTmp);
                            var n34: Int = Math.floor(diff3 / 2.0);
                            var n35: Int = n25;
                            var n36: Int = (n25 < n27 ? 1 : -1);
                            var flag16: Bool = true;
                            if (flag15) {
                                for (i3 in n24...n26 + 1) {
                                    if (!isPositionEmptyWithoutOneWay(n35, i3)) {
                                        flag16 = false;
                                        break;
                                    }
                                    var diff: Int = n34 - absTmp3;
                                    n34 = diff;
                                    if (diff < 0) {
                                        n35 += n36;
                                        n34 += diff3;
                                    }
                                }
                            } else {
                                for (i4 in n24...n26 + 1) {
                                    if (!isPositionEmptyWithoutOneWay(i4, n35)) {
                                        flag16 = false;
                                        break;
                                    }
                                    var diff: Int = n34 - absTmp3;
                                    n34 = diff;
                                    if (diff < 0) {
                                        n35 += n36;
                                        n34 += diff3;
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
                var curSkillInf2: Data.Weapon_strikeChain = this.get_curSkillInf();
                a.overrideBaseDamage(curSkillInf2.props.power2);
                tool.atk.AttackUtils.hit(a, e);
                if (Std.is(e, en.Mob)) {
                    e.bump((e == null ? b.dir : ((b.cx + b.xr) * 24.0 > (e.cx + e.xr) * 24.0 ? -1 : 1)) * (0.4 + Math.random() * 0.19999999999999996) * cast(this.get_curSkillInf().props.bump, Float), -(0.1 + Math.random() * 0.1) * cast(this.get_curSkillInf().props.bump, Float), null);
                }
                if (a.isSuccess()) {
                                        e.setAffectS(8, cast(this.get_curSkillInf().props.duration2, Float) * e.getDiminishingFactor(26, 1, 3, null));
                }
            }
        }
    }

    public override function shoot(bulletsOut: Array<en.Bullet>): Void {
        super.shoot(bulletsOut);
        var ang: Float = super.getBowTargetAng(cast 11, null, false);
        var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
        atk.overrideBaseDamage(0);
        var b: en.Bullet = en.Bullet.shoot(this.owner, atk, ang, 1, "smallArrow");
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
        var rand: Float = 0.9 + Math.random() * 0.20000000000000007;
        b.createLight(glowColor, 1.2 * cast(value2, Float), 5.0 * rand, 0.35);
        b.onBulletHit = (e2, a) -> {
            if (!e2.dontStopBullets) {
                this.explode(b, e2);
            }
            return;
        };
        b.onBlock = (byEnt: Bool) -> {
            explode(b, null);
        };
        if (bulletsOut != null) {
            bulletsOut.push(b);
        }
        this.owner._level.fx.shoot(this.get_shootX(), this.get_shootY(), ang, b.getTailColor());
        FlashLight.create(this.owner._level, this.get_shootX() + this.owner.dir * 30, this.get_shootY(), 33023, 48.0, 0.8, null, null);
    }
}

class ExplosiveCrossBowOffHand extends tool.Weapon {
    public function new(o: en.Hero, i: tool.InventItem) {
        super(o, i);
    }

    public override function onExecute(): Bool {
        super.onExecute();
        this.owner._level.viewport.bumpDir(this.owner.dir, 0.3);
        var owner2: en.Hero = this.owner;
        var value: Float = 0.1 * this.owner.dir;
        if (owner2.life > 0 && !owner2.destroyed) {
            var n: Int = (value > 0.0 ? 1 : -1);
            var value2: Float = 0.5 + (owner2.dx + owner2.bdx + (value < 0.0 ? -value : value)) * 5.0;
            var absDiff: Float;
            if (owner2.get_pf() == null) {
                absDiff = 0.0;
            } else {
                var ownerCellX: Float = owner2.cx + owner2.xr;
                var left: Int;
                if (n == -1) {
                    left = owner2.get_pf().left;
                } else {
                    var pf: Platform = owner2.get_pf();
                    left = pf.left + pf.wid - 1 + 1;
                }
                var diff: Float = ownerCellX - left;
                absDiff = (diff < 0.0 ? -diff : diff);
            }
            if (value2 < absDiff) {
                (cast owner2 : Entity).bump(value, 0.0, true);
            }
        }
        var anyHit: Bool = false;
        var owner3: en.Hero = this.owner;
        var e: tool.Team.TeamIterator;
        if (owner3._team == null) {
            e = null;
        } else {
            var team: tool.Team = owner3._team;
            e = team.opponentsIterator.reset(team);
        }
        while (e.hasNext()) {
            var e2: Entity = e.next();
            if (super.canHit(e2, null)) {
                var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
                atk.addTag(2);
                tool.atk.AttackUtils.hit(atk, e2);
                if (atk.isSuccess()) {
                    var e1Cd: tool.Cooldown = e2.cd;
                    e1Cd.setF("explosiveXboxMeleeHit", 0.1 * e2.cd.baseFps, false);
                    var value6: Float = this.owner.dir * cast(super.get_curSkillInf().props.bump, Float);
                    e2.bump(value6, -0.15, null);
                    anyHit = true;
                }
            }
        }
        this.explode(this.owner.cx + this.owner.dir * 2, this.owner.cy);
        return anyHit;
    }

    public function explode(cx: Int, cy: Int): Void {
        if (this.destroyed || super.get_curSkill() == null) {
            return;
        }
        var px: Float = 24.0 * (cx + 0.5);
        var py: Float = 24.0 * (cy + 0.9);
        this.owner._level.lAudio.playEventAt(hxd.Res.sfx.env.explode, px, py, 1.0, null, null);
        this.owner._level.fx.deflagration(px, py, 24.0 * cast(super.get_curSkillInf().props.range, Float), 16701503, 9717936);
        this.owner._level.viewport.shakeS(0.6, 0.2, 0.5);
        var owner: en.Hero = this.owner;
        var e: tool.Team.TeamIterator;
        if (owner._team == null) {
            e = null;
        } else {
            var team: tool.Team = owner._team;
            e = team.opponentsIterator.reset(team);
        }
        while (e.hasNext()) {
            var e2: Entity = e.next();
            var eAlive: Bool = e2.life > 0 && !e2.destroyed && e2.canBeHitBy(this.owner) && Math.sqrt(((e2.cx + e2.xr) - (cx + 0.5)) * ((e2.cx + e2.xr) - (cx + 0.5)) + ((e2.cy + e2.yr - 0.020833333333333332 * e2.hei) - (cy + 0.5)) * ((e2.cy + e2.yr - 0.020833333333333332 * e2.hei) - (cy + 0.5))) <= cast(super.get_curSkillInf().props.range, Float);
            if (eAlive && e2.sightCheckCase(cx, cy, false, null) && !e2.cd.has("explosiveXboxMeleeHit")) {
                var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
                a.addTag(14);
                tool.atk.AttackUtils.hit(a, e2);
                if (Std.is(e2, en.Mob)) {
                    var rand: Float = (px < (e2.cx + e2.xr) * 24.0 ? 1 : -1) * (0.4 + Math.random() * 0.19999999999999996) * cast(super.get_curSkillInf().props.bump, Float);
                    var rand2: Float = -(0.1 + Math.random() * 0.1) * cast(super.get_curSkillInf().props.bump, Float);
                    e2.bump(rand, rand2, null);
                }
                if (a.isSuccess()) {
                    var sec: Float = cast(super.get_curSkillInf().props.duration, Float) * e2.getDiminishingFactor(26, 1, 3, null);
                    e2.setAffectS(8, sec);
                }
            }
        }
    }
}
