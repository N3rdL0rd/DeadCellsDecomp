// This file has been completely decompiled.
package pow;

import level.LevelAudio;
import level.LevelMap;
import level.LevelTypes.SpotFlags;
import Power;
import tool.Cooldown.Weapon;
import en.Active;

class Wings extends Power {
    public var targetCy: Int;
    public var isHovering: Bool = true;
    public var lastFrameDy: Int = 0;

    public function new(owner: Entity, i: tool.InventItem) {
        super(owner, i);
        this.targetCy = owner.cy;
        (cast this.owner : en.Hero).airControl();
        var itemData: Rows.ItemRow2;
        if (this.item == null) {
            itemData = null;
        } else {
            var item: tool.InventItem = this.item;
            itemData = (cast item.getItemData());
        }
        var d: Float = super.getModifiedDuration(cast(itemData.props.duration, Float));
        owner.setAffectS(61, d);
        owner.setAffectS(13, d);
        super.setDurationS(d);
        (cast this.owner : en.Hero).resetCooldownForItem(i);
        Boot.ME.slowMo(0.4, 0.3, null, null);
        this.owner._level.fx.customMask(5417449, 0.35, 0.04, 0.1, 0.15000000000000002, null);
        FlashLight.create(owner._level, owner.get_shootX(), owner.get_shootY(), 826611, 48.0, 0.8, null, null);
        this.owner._level.lAudio.playEvent(hxd.Res.sfx.active.active_feather_release, null, null, null);
        this.owner._level.lAudio.playEvent(hxd.Res.sfx.active.active_feather_loop, 0.75, null, null).holdWhile(() -> !this.destroyed, true, (null : Null<(hxd.snd.Channel) -> Void>));
        var heroSignals: tool.signals.HeroSignals = (cast this.owner : en.Hero).heroSignals;
        heroSignals.cleanSignal.add(this.destroy, true, null, null);
        heroSignals.startHoldPullSignal.add(this.destroy, true, null, null);
        heroSignals.startClimbingSignal.add(this.onOwnerStartClimbing, true, null, null);
        heroSignals.jumpSignal.add(this.onOwnerJump, null, null, null);
        heroSignals.touchGroundSignal.add(this.onOwnerTouchGround, null, null, null);
        heroSignals.landSignal.add(this.onOwnerLand, null, null, null);
        heroSignals.attackDealtSignal.add(this.onOwnerAttackDealt, null, null, null);
        heroSignals.diveAttackLandSignal.add(this.onOwnerDiveAttackLand, null, null, null);
    }

    public override function shouldChangeLevelWithHero(): Bool {
        return true;
    }

    public function onOwnerAttackDealt(atk: tool.atk.AttackData, target: Entity): Void {
        var pickFlag: Bool = false;
        var pickLimit: Null<Int> = null;
        if (!atk.hasTag(17)) {
            return;
        }
        var owner2: en.Hero = (cast this.owner : en.Hero);
        var item3: tool.InventItem = this.item;
        var itemData: Rows.ItemRow2;
        if (this.item == null) {
            itemData = null;
        } else {
            var item4: tool.InventItem = this.item;
            itemData = (cast item4.getItemData());
        }
        var dotDmg: Float = owner2.getDoTValue(item3, itemData.props.dps2, target, null);
        target.setAffectS(91, cast 3, dotDmg, null);
        var owner4: Entity = this.owner;
        var e: tool.Team.TeamIterator;
        if (owner4._team == null) {
            e = null;
        } else {
            var team: tool.Team = owner4._team;
            e = team.opponentsIterator.reset(team);
        }
        while (e.hasNext()) {
            var e: Entity = e.next();
            var flag: Bool;
            if (e != target && Std.is(e, en.Mob)) {
                var dist: Float;
                if (e == null) {
                    dist = 99999.0;
                } else {
                    var distSq: Float;
                    if (e == null) {
                        distSq = 99999.0;
                    } else {
                        var footRatio: Float = 0.020833333333333332;
                        var dx: Float;
                        dx = (target.cx + target.xr) - (e.cx + e.xr);
                        var targetCenterY: Float;
                        targetCenterY = (target.cy + target.yr) - footRatio * target.hei;
                        var eCenterY: Float;
                        eCenterY = (e.cy + e.yr) - footRatio * e.hei;
                        var dyv: Float = targetCenterY - eCenterY;
                        distSq = dx * dx + dyv * dyv;
                    }
                    dist = Math.sqrt(distSq);
                }
                var itemData2: Rows.ItemRow2;
                if (this.item == null) {
                    itemData2 = null;
                } else {
                    var item5: tool.InventItem;
                    item5 = this.item;
                    itemData2 = (cast item5.getItemData());
                }
                flag = dist > cast(itemData2.props.distance, Float);
            } else {
                flag = true;
            }
            var flag2: Bool;
            if (!flag) {
                var flag3: Bool;
                if (!Std.is(e, en.inter.Door) && !Std.is(e, en.active.EtheralDoorSocle)) {
                    flag3 = false;
                } else {
                    var levelMap: LevelMap = (target._level == null ? null : target._level.map);
                    var e1Cx3: Int;
                    e1Cx3 = e.cx;
                    var e1Cy3: Int;
                    e1Cy3 = e.cy;
                    if (e1Cx3 >= 0 && e1Cx3 < levelMap.wid && e1Cy3 >= 0 && e1Cy3 < levelMap.hei) {
                        flag3 = levelMap.collisions[e1Cx3 + e1Cy3 * levelMap.wid] & 1 != 0;
                    } else {
                        flag3 = true;
                    }
                }
                var flag4: Bool;
                if (flag3) {
                    flag4 = target.sightCheckCase((e.cx - 1), e.cy, (null : Null<Int>)) || target.sightCheckCase(e.cx + 1, e.cy, (null : Null<Int>));
                } else {
                    var targetCx: Int;
                    targetCx = Std.int((target.cx + target.xr) * 24.0 / 24.0);
                    var targetCenterCy: Int;
                    targetCenterCy = Std.int((((target.cy + target.yr) * 24.0) - target.hei * 0.5) / 24.0);
                    var eCx: Int;
                    eCx = Std.int((e.cx + e.xr) * 24.0 / 24.0);
                    var eCenterCy: Int;
                    eCenterCy = Std.int((((e.cy + e.yr) * 24.0) - e.hei * 0.5) / 24.0);
                    if (pickLimit != null) {
                        var n5: Int;
                        n5 = targetCx;
                        var n6: Int;
                        n6 = targetCenterCy;
                        var n7: Int;
                        n7 = eCx;
                        var n8: Int;
                        n8 = eCenterCy;
                        var levelMap2: LevelMap = (target._level == null ? null : target._level.map);
                        var levelMap3: LevelMap;
                        var collision: Int;
                        var flag5: Bool;
                        if (!(targetCx >= 0 && targetCx < levelMap2.wid && targetCenterCy >= 0 && targetCenterCy < levelMap2.hei) || (targetCx >= 0 && targetCx < levelMap2.wid && targetCenterCy >= 0 && targetCenterCy < levelMap2.hei ? levelMap2.collisions[targetCx + targetCenterCy * levelMap2.wid] & 1 != 0 : true) && levelMap2.collisions[targetCx + targetCenterCy * levelMap2.wid] & 4 == 0) {
                            if (pickFlag) {
                                if (target._level == null) {
                                    levelMap3 = null;
                                } else {
                                    levelMap3 = target._level.map;
                                }
                                if (targetCx >= 0 && targetCx < levelMap3.wid && targetCenterCy >= 0 && targetCenterCy < levelMap3.hei) {
                                    collision = levelMap3.collisions[targetCx + targetCenterCy * levelMap3.wid];
                                    if (collision & 8 != 0) {
                                        if (levelMap3.hasColl(targetCx, targetCenterCy + 1)) {
                                            flag5 = ({ var probeY: Int = targetCenterCy - 1; targetCx >= 0 && targetCx < levelMap3.wid && probeY >= 0 && probeY < levelMap3.hei && levelMap3.collisions[targetCx + probeY * levelMap3.wid] & 512 != 0; });
                                        } else {
                                            flag5 = true;
                                        }
                                    } else {
                                        flag5 = false;
                                    }
                                } else {
                                    flag5 = false;
                                }
                            } else {
                                flag5 = false;
                            }
                        } else {
                            flag5 = true;
                        }
                        var flag6: Bool;
                        if (!flag5) {
                            var levelMap4: LevelMap = (target._level == null ? null : target._level.map);
                            var pickLimit2: Int;
                            pickLimit2 = cast(pickLimit, Int);
                            var cellIdx: Int;
                            cellIdx = targetCx + targetCenterCy * levelMap4.wid;
                            if (cellIdx >= levelMap4.fastSpots.length) {
                                flag6 = false;
                            } else {
                                var fastSpot: SpotFlags;
                                fastSpot = levelMap4.fastSpots[cellIdx];
                                if (fastSpot != null && (pickLimit2 > 31 ? fastSpot.high : fastSpot.low) & 1 << pickLimit2 != 0) { flag6 = true; } else { flag6 = false; }
                            }
                        } else {
                            flag6 = true;
                        }
                        var flag7: Bool;
                        if (flag6) {
                            var levelMap5: LevelMap = (target._level == null ? null : target._level.map);
                            var levelMap6: LevelMap;
                            var collision2: Int;
                            var flag8: Bool;
                            if (!(eCx >= 0 && eCx < levelMap5.wid && eCenterCy >= 0 && eCenterCy < levelMap5.hei) || (eCx >= 0 && eCx < levelMap5.wid && eCenterCy >= 0 && eCenterCy < levelMap5.hei ? levelMap5.collisions[eCx + eCenterCy * levelMap5.wid] & 1 != 0 : true) && levelMap5.collisions[eCx + eCenterCy * levelMap5.wid] & 4 == 0) {
                                if (pickFlag) {
                                    if (target._level == null) {
                                        levelMap6 = null;
                                    } else {
                                        levelMap6 = target._level.map;
                                    }
                                    if (eCx >= 0 && eCx < levelMap6.wid && eCenterCy >= 0 && eCenterCy < levelMap6.hei) {
                                        collision2 = levelMap6.collisions[eCx + eCenterCy * levelMap6.wid];
                                        if (collision2 & 8 != 0) {
                                            if (levelMap6.hasColl(eCx, eCenterCy + 1)) {
                                                flag8 = ({ var probeY: Int = eCenterCy - 1; eCx >= 0 && eCx < levelMap6.wid && probeY >= 0 && probeY < levelMap6.hei && levelMap6.collisions[eCx + probeY * levelMap6.wid] & 512 != 0; });
                                            } else {
                                                flag8 = true;
                                            }
                                        } else {
                                            flag8 = false;
                                        }
                                    } else {
                                        flag8 = false;
                                    }
                                } else {
                                    flag8 = false;
                                }
                            } else {
                                flag8 = true;
                            }
                            var flag9: Bool;
                            if (!flag8) {
                                var levelMap7: LevelMap = (target._level == null ? null : target._level.map);
                                var pickLimit3: Int;
                                pickLimit3 = cast(pickLimit, Int);
                                var cellIdx: Int;
                                cellIdx = eCx + eCenterCy * levelMap7.wid;
                                if (cellIdx >= levelMap7.fastSpots.length) {
                                    flag9 = false;
                                } else {
                                    var fastSpot2: SpotFlags;
                                    fastSpot2 = levelMap7.fastSpots[cellIdx];
                                    if (fastSpot2 != null && (pickLimit3 > 31 ? fastSpot2.high : fastSpot2.low) & 1 << pickLimit3 != 0) { flag9 = true; } else { flag9 = false; }
                                }
                            } else {
                                flag9 = true;
                            }
                            flag7 = !flag9;
                        } else {
                            flag7 = true;
                        }
                        if (flag7) {
                            flag4 = false;
                        } else {
                            var diff: Int;
                            diff = eCenterCy - targetCenterCy;
                            var diff2: Int;
                            diff2 = eCx - targetCx;
                            var flag10: Bool;
                            flag10 = ((diff < 0 ? -diff : diff)) > ((diff2 < 0 ? -diff2 : diff2));
                            if (flag10) {
                                n5 = targetCenterCy;
                                n6 = targetCx;
                                n7 = eCenterCy;
                                n8 = eCx;
                            }
                            if (n7 < n5) {
                                var swapT1: Int = n5;
                                n5 = n7;
                                n7 = swapT1;
                                var swapT2: Int = n6;
                                n6 = n8;
                                n8 = swapT2;
                            }
                            var diff3: Int;
                            diff3 = n7 - n5;
                            var diff4: Int;
                            diff4 = n8 - n6;
                            var absDiff: Int;
                            absDiff = Math.floor(cast((diff4 < 0 ? -diff4 : diff4), Int));
                            var n20: Int;
                            n20 = Math.floor(diff3 / 2.0);
                            var n21: Int;
                            n21 = n6;
                            var n22: Int;
                            n22 = (n6 < n8 ? 1 : -1);
                            var flag11: Bool;
                            flag11 = true;
                            if (flag10) {
                                for (i in n5...n7 + 1) {
                                    var levelMap8: LevelMap = (target._level == null ? null : target._level.map);
                                    var levelMap9: LevelMap;
                                    var collision3: Int;
                                    var flag12: Bool;
                                    if (!(n21 >= 0 && n21 < levelMap8.wid && i >= 0 && i < levelMap8.hei) || (n21 >= 0 && n21 < levelMap8.wid && i >= 0 && i < levelMap8.hei ? levelMap8.collisions[n21 + i * levelMap8.wid] & 1 != 0 : true) && levelMap8.collisions[n21 + i * levelMap8.wid] & 4 == 0) {
                                        if (pickFlag) {
                                            if (target._level == null) {
                                                levelMap9 = null;
                                            } else {
                                                levelMap9 = target._level.map;
                                            }
                                            if (n21 >= 0 && n21 < levelMap9.wid && i >= 0 && i < levelMap9.hei) {
                                                collision3 = levelMap9.collisions[n21 + i * levelMap9.wid];
                                                if (collision3 & 8 != 0) {
                                                    if (levelMap9.hasColl(n21, i + 1)) {
                                                        flag12 = ({ var probeY: Int = i - 1; n21 >= 0 && n21 < levelMap9.wid && probeY >= 0 && probeY < levelMap9.hei && levelMap9.collisions[n21 + probeY * levelMap9.wid] & 512 != 0; });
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
                                        var levelMap10: LevelMap = (target._level == null ? null : target._level.map);
                                        var pickLimit4: Int;
                                        pickLimit4 = cast(pickLimit, Int);
                                        var cellIdx: Int;
                                        cellIdx = n21 + i * levelMap10.wid;
                                        if (cellIdx >= levelMap10.fastSpots.length) {
                                            flag13 = false;
                                        } else {
                                            var fastSpot3: SpotFlags;
                                            fastSpot3 = levelMap10.fastSpots[cellIdx];
                                            if (fastSpot3 != null && (pickLimit4 > 31 ? fastSpot3.high : fastSpot3.low) & 1 << pickLimit4 != 0) { flag13 = true; } else { flag13 = false; }
                                        }
                                    } else {
                                        flag13 = true;
                                    }
                                    if (!flag13) {
                                        flag11 = false;
                                        break;
                                    }
                                    var diff: Int;
                                    diff = n20 - absDiff;
                                    n20 = diff;
                                    if (diff < 0) {
                                        n21 += n22;
                                        n20 += diff3;
                                    }
                                }
                            } else {
                                for (i2 in n5...n7 + 1) {
                                    var levelMap11: LevelMap = (target._level == null ? null : target._level.map);
                                    var levelMap12: LevelMap;
                                    var collision4: Int;
                                    var flag14: Bool;
                                    if (!(i2 >= 0 && i2 < levelMap11.wid && n21 >= 0 && n21 < levelMap11.hei) || (i2 >= 0 && i2 < levelMap11.wid && n21 >= 0 && n21 < levelMap11.hei ? levelMap11.collisions[i2 + n21 * levelMap11.wid] & 1 != 0 : true) && levelMap11.collisions[i2 + n21 * levelMap11.wid] & 4 == 0) {
                                        if (pickFlag) {
                                            if (target._level == null) {
                                                levelMap12 = null;
                                            } else {
                                                levelMap12 = target._level.map;
                                            }
                                            if (i2 >= 0 && i2 < levelMap12.wid && n21 >= 0 && n21 < levelMap12.hei) {
                                                collision4 = levelMap12.collisions[i2 + n21 * levelMap12.wid];
                                                if (collision4 & 8 != 0) {
                                                    if (levelMap12.hasColl(i2, n21 + 1)) {
                                                        flag14 = ({ var probeY: Int = n21 - 1; i2 >= 0 && i2 < levelMap12.wid && probeY >= 0 && probeY < levelMap12.hei && levelMap12.collisions[i2 + probeY * levelMap12.wid] & 512 != 0; });
                                                    } else {
                                                        flag14 = true;
                                                    }
                                                } else {
                                                    flag14 = false;
                                                }
                                            } else {
                                                flag14 = false;
                                            }
                                        } else {
                                            flag14 = false;
                                        }
                                    } else {
                                        flag14 = true;
                                    }
                                    var flag15: Bool;
                                    if (!flag14) {
                                        var levelMap13: LevelMap = (target._level == null ? null : target._level.map);
                                        var pickLimit5: Int;
                                        pickLimit5 = cast(pickLimit, Int);
                                        var cellIdx: Int;
                                        cellIdx = i2 + n21 * levelMap13.wid;
                                        if (cellIdx >= levelMap13.fastSpots.length) {
                                            flag15 = false;
                                        } else {
                                            var fastSpot4: SpotFlags;
                                            fastSpot4 = levelMap13.fastSpots[cellIdx];
                                            if (fastSpot4 != null && (pickLimit5 > 31 ? fastSpot4.high : fastSpot4.low) & 1 << pickLimit5 != 0) { flag15 = true; } else { flag15 = false; }
                                        }
                                    } else {
                                        flag15 = true;
                                    }
                                    if (!flag15) {
                                        flag11 = false;
                                        break;
                                    }
                                    var diff: Int;
                                    diff = n20 - absDiff;
                                    n20 = diff;
                                    if (diff < 0) {
                                        n21 += n22;
                                        n20 += diff3;
                                    }
                                }
                            }
                            flag4 = flag11;
                        }
                    } else {
                        var n31: Int;
                        n31 = targetCx;
                        var n32: Int;
                        n32 = targetCenterCy;
                        var n33: Int;
                        n33 = eCx;
                        var n34: Int;
                        n34 = eCenterCy;
                        var isPositionEmptyWithoutOneWay: ((Int, Int) -> Bool) = (pickFlag ? target.isPositionEmptyWithoutOneWay : target.isPositionEmpty);
                        if (!(isPositionEmptyWithoutOneWay(targetCx, targetCenterCy) && isPositionEmptyWithoutOneWay(eCx, eCenterCy))) {
                            flag4 = false;
                        } else {
                            var diff: Int;
                            diff = eCenterCy - targetCenterCy;
                            var diff2: Int;
                            diff2 = eCx - targetCx;
                            var flag16: Bool;
                            flag16 = ((diff < 0 ? -diff : diff)) > ((diff2 < 0 ? -diff2 : diff2));
                            if (flag16) {
                                n31 = targetCenterCy;
                                n32 = targetCx;
                                n33 = eCenterCy;
                                n34 = eCx;
                            }
                            if (n33 < n31) {
                                var swapT3: Int = n31;
                                n31 = n33;
                                n33 = swapT3;
                                var swapT4: Int = n32;
                                n32 = n34;
                                n34 = swapT4;
                            }
                            var diff3: Int;
                            diff3 = n33 - n31;
                            var diff4: Int;
                            diff4 = n34 - n32;
                            var absDiff: Int;
                            absDiff = Math.floor(cast((diff4 < 0 ? -diff4 : diff4), Int));
                            var n40: Int;
                            n40 = Math.floor(diff3 / 2.0);
                            var n41: Int;
                            n41 = n32;
                            var n42: Int;
                            n42 = (n32 < n34 ? 1 : -1);
                            var flag17: Bool;
                            flag17 = true;
                            if (flag16) {
                                for (i3 in n31...n33 + 1) {
                                    if (!isPositionEmptyWithoutOneWay(n41, i3)) {
                                        flag17 = false;
                                        break;
                                    }
                                    var diff: Int;
                                    diff = n40 - absDiff;
                                    n40 = diff;
                                    if (diff < 0) {
                                        n41 += n42;
                                        n40 += diff3;
                                    }
                                }
                            } else {
                                for (i4 in n31...n33 + 1) {
                                    if (!isPositionEmptyWithoutOneWay(i4, n41)) {
                                        flag17 = false;
                                        break;
                                    }
                                    var diff: Int;
                                    diff = n40 - absDiff;
                                    n40 = diff;
                                    if (diff < 0) {
                                        n41 += n42;
                                        n40 += diff3;
                                    }
                                }
                            }
                            flag4 = flag17;
                        }
                    }
                }
                flag2 = !flag4;
            } else {
                flag2 = true;
            }
            if (flag2) {
                continue;
            }
            var owner5: Entity = this.owner;
            var item6: tool.InventItem = this.item;
            var itemData3: Rows.ItemRow2;
            if (this.item == null) {
                itemData3 = null;
            } else {
                var item7: tool.InventItem = this.item;
                itemData3 = (cast item7.getItemData());
            }
            var followUpAtk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroItem(owner5, item6, itemData3.props.power);
            followUpAtk.dmgType = DamageType.Electricity;
            followUpAtk.addTag(14);
            tool.atk.AttackUtils.hit(followUpAtk, e);
            var snd: hxd.res.Sound = hxd.Res.sfx.weapon.weapon_electricwhip_release1;
            var sounds: Array<hxd.res.Sound> = [snd, hxd.Res.sfx.weapon.weapon_electricwhip_release2];
            pr.Game.ME.curLevel.lAudio.playEventOn(sounds[Std.random(2)], this.owner, 0.75, null, null);
            var targetCenterY: Float = ((target.cy + target.yr) * 24.0) - target.hei * 0.5;
            var eCenterY: Float = ((e.cy + e.yr) * 24.0) - e.hei * 0.5;
            var midY: Float = ((targetCenterY < eCenterY ? targetCenterY : eCenterY)) - 48.0;
            var e1Cx8: Float = e.cx;
            var value8: Float = (e1Cx8 + e.xr) * 24.0;
            var targetCx: Float = target.cx;
            var midX: Float = (value8 + (targetCx + target.xr) * 24.0) / 2.0;
            var fx2: Fx = this.owner._level.fx;
            fx2.lightningBoltWhip((e.cx + e.xr) * 24.0, (e.cy + e.yr) * 24.0 - (e.hei * 0.5), midX, midY, (Math.random()) * 5.0, 8158428, 16770905, true);
            var fx3: Fx = this.owner._level.fx;
            fx3.lightningBoltWhip(midX, midY, (target.cx + target.xr) * 24.0, ((target.cy + target.yr) * 24.0) - target.hei * 0.5, Math.random() * 5.0, 8158428, 16770905, true);
        }
        var fx4: Fx = this.owner._level.fx;
        var owner8: Entity = this.owner;
        var fx: Float = (owner8.cx + owner8.xr) * 24.0 + Math.random() * 30.0 * (Std.random(2) * 2 - 1);
        var owner3: Entity = this.owner;
        fx4.lightningBoltWhip(fx, (owner3.cy + owner3.yr) * 24.0 + 24.0, (target.cx + target.xr) * 24.0, (target.cy + target.yr) * 24.0 - target.hei * 0.5, Math.random() * 5.0, 8158428, 16770905, true);
    }

    public function onOwnerDiveAttackLand(): Void {
        var owner2: Entity = this.owner;
        var e: tool.Team.TeamIterator;
        if (owner2._team == null) {
            e = null;
        } else {
            var team: tool.Team = owner2._team;
            e = team.opponentsIterator.reset(team);
        }
        while (e.hasNext()) {
            var e: Entity = e.next();
            var is3: Bool = Std.is(e, en.Mob);
            var flag: Bool;
            if (is3) {
                var owner3: Entity = this.owner;
                var dist: Float;
                if (e == null) {
                    dist = 99999.0;
                } else {
                    var distSq: Float;
                    if (e == null) {
                        distSq = 99999.0;
                    } else {
                        var footOffset: Float = 0.020833333333333332;
                        var cx2: Float;
                        cx2 = owner3.cx;
                        var value3: Float;
                        value3 = cx2 + owner3.xr;
                        var e1Cx2: Float;
                        e1Cx2 = e.cx;
                        var value4: Float;
                        value4 = value3 - (e1Cx2 + e.xr);
                        var cy3: Float;
                        cy3 = owner3.cy;
                        var value5: Float;
                        value5 = cy3 + owner3.yr;
                        var value6: Float;
                        value6 = value5 - footOffset * owner3.hei;
                        var e1Cy3: Float;
                        e1Cy3 = e.cy;
                        var value7: Float;
                        value7 = e1Cy3 + e.yr;
                        var value8: Float;
                        value8 = value7 - footOffset * e.hei;
                        var deltaY: Float = value6 - value8;
                        distSq = value4 * value4 + deltaY * deltaY;
                    }
                    dist = Math.sqrt(distSq);
                }
                var itemData: Rows.ItemRow2;
                if (this.item == null) {
                    itemData = null;
                } else {
                    var item3: tool.InventItem;
                    item3 = this.item;
                    itemData = (cast item3.getItemData());
                }
                flag = dist > cast(itemData.props.range, Float);
            } else {
                flag = true;
            }
            var flag2: Bool;
            if (!flag) {
                var tmpOwner: Entity = this.owner;
                var pickFlag: Bool = false;
                var pickLimit: Null<Int> = null;
                var owner4: Entity = tmpOwner;
                var is2: Bool = Std.is(e, en.inter.Door);
                var flag3: Bool;
                flag3 = (is2 || Std.is(e, en.active.EtheralDoorSocle)) && ({
                    var levelMap: LevelMap = (owner4._level == null ? null : owner4._level.map);
                    var e1Cx3: Int;
                    e1Cx3 = e.cx;
                    var e1Cy: Int;
                    e1Cy = e.cy;
                    e1Cx3 >= 0 && e1Cx3 < levelMap.wid && e1Cy >= 0 && e1Cy < levelMap.hei ? levelMap.collisions[e1Cx3 + e1Cy * levelMap.wid] & 1 != 0 : true;
                });
                var flag4: Bool;
                if (flag3) {
                    var leftECx: Int;
                    leftECx = e.cx - 1;
                    flag4 = owner4.sightCheckCase(leftECx, e.cy, (null : Null<Int>)) || owner4.sightCheckCase(e.cx + 1, e.cy, (null : Null<Int>));
                } else {
                    var cx5: Float;
                    cx5 = owner4.cx;
                    var cx: Int;
                    cx = Std.int((cx5 + owner4.xr) * 24.0 / 24.0);
                    var cy5: Float;
                    cy5 = owner4.cy;
                    var value9: Float;
                    value9 = (cy5 + owner4.yr) * 24.0;
                    var cy: Int;
                    cy = Std.int((value9 - owner4.hei * 0.5) / 24.0);
                    var e1Cx6: Float;
                    e1Cx6 = e.cx;
                    var cx2: Int;
                    cx2 = Std.int((e1Cx6 + e.xr) * 24.0 / 24.0);
                    var e1Cy6: Float;
                    e1Cy6 = e.cy;
                    var value10: Float;
                    value10 = (e1Cy6 + e.yr) * 24.0;
                    var cy2: Int;
                    cy2 = Std.int((value10 - e.hei * 0.5) / 24.0);
                    if (pickLimit != null) {
                        var n6: Int;
                        n6 = cx;
                        var n7: Int;
                        n7 = cy;
                        var n8: Int;
                        n8 = cx2;
                        var n9: Int;
                        n9 = cy2;
                        var levelMap2: LevelMap = (owner4._level == null ? null : owner4._level.map);
                        var flag5: Bool;
                        flag5 = (cx >= 0 && cx < levelMap2.wid && cy >= 0 && cy < levelMap2.hei) && (!(levelMap2.hasColl(cx, cy) && levelMap2.collisions[cx + cy * levelMap2.wid] & 4 == 0)) || (pickFlag && ({ var probeMap: LevelMap = (owner4._level == null ? null : owner4._level.map); cx >= 0 && cx < probeMap.wid && cy >= 0 && cy < probeMap.hei && (probeMap.collisions[cx + cy * probeMap.wid] & 8 != 0 && (!(probeMap.hasColl(cx, cy + 1)) || ({ var probeY: Int = cy - 1; cx >= 0 && cx < probeMap.wid && probeY >= 0 && probeY < probeMap.hei && probeMap.collisions[cx + probeY * probeMap.wid] & 512 != 0; }))); }));
                        var flag6: Bool;
                        if (!flag5) {
                            var levelMap3: LevelMap = (owner4._level == null ? null : owner4._level.map);
                            var pickLimit2: Int;
                            pickLimit2 = cast(pickLimit, Int);
                            var cellIdx: Int;
                            cellIdx = cx + cy * levelMap3.wid;
                            if (cellIdx >= levelMap3.fastSpots.length) {
                                flag6 = false;
                            } else {
                                var fastSpot: SpotFlags;
                                fastSpot = levelMap3.fastSpots[cellIdx];
                                if (fastSpot != null && (pickLimit2 > 31 ? fastSpot.high : fastSpot.low) & 1 << pickLimit2 != 0) { flag6 = true; } else { flag6 = false; }
                            }
                        } else {
                            flag6 = true;
                        }
                        var flag7: Bool;
                        if (flag6) {
                            var levelMap4: LevelMap = (owner4._level == null ? null : owner4._level.map);
                            var flag8: Bool;
                            flag8 = (cx2 >= 0 && cx2 < levelMap4.wid && cy2 >= 0 && cy2 < levelMap4.hei) && (!(levelMap4.hasColl(cx2, cy2) && levelMap4.collisions[cx2 + cy2 * levelMap4.wid] & 4 == 0)) || (pickFlag && ({ var probeMap: LevelMap = (owner4._level == null ? null : owner4._level.map); cx2 >= 0 && cx2 < probeMap.wid && cy2 >= 0 && cy2 < probeMap.hei && (probeMap.collisions[cx2 + cy2 * probeMap.wid] & 8 != 0 && (!(probeMap.hasColl(cx2, cy2 + 1)) || ({ var probeY: Int = cy2 - 1; cx2 >= 0 && cx2 < probeMap.wid && probeY >= 0 && probeY < probeMap.hei && probeMap.collisions[cx2 + probeY * probeMap.wid] & 512 != 0; }))); }));
                            var flag9: Bool;
                            if (!flag8) {
                                var levelMap5: LevelMap = (owner4._level == null ? null : owner4._level.map);
                                var pickLimit3: Int;
                                pickLimit3 = cast(pickLimit, Int);
                                var cellIdx: Int;
                                cellIdx = cx2 + cy2 * levelMap5.wid;
                                if (cellIdx >= levelMap5.fastSpots.length) {
                                    flag9 = false;
                                } else {
                                    var fastSpot2: SpotFlags;
                                    fastSpot2 = levelMap5.fastSpots[cellIdx];
                                    if (fastSpot2 != null && (pickLimit3 > 31 ? fastSpot2.high : fastSpot2.low) & 1 << pickLimit3 != 0) { flag9 = true; } else { flag9 = false; }
                                }
                            } else {
                                flag9 = true;
                            }
                            flag7 = !flag9;
                        } else {
                            flag7 = true;
                        }
                        if (flag7) {
                            flag4 = false;
                        } else {
                            var dy: Int;
                            dy = cy2 - cy;
                            var dx: Int;
                            dx = cx2 - cx;
                            var absDy: Int;
                            absDy = (dy < 0 ? -dy : dy);
                            var absDx: Int;
                            absDx = (dx < 0 ? -dx : dx);
                            var steep: Bool;
                            steep = absDy > absDx;
                            if (steep) {
                                n6 = cy;
                                n7 = cx;
                                n8 = cy2;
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
                            var diff: Int;
                            diff = n8 - n6;
                            var diff2: Int;
                            diff2 = n9 - n7;
                            var absDiff: Int;
                            absDiff = Math.floor(cast((diff2 < 0 ? -diff2 : diff2), Int));
                            var n21: Int;
                            n21 = Math.floor(diff / 2.0);
                            var n22: Int;
                            n22 = n7;
                            var n23: Int;
                            n23 = (n7 < n9 ? 1 : -1);
                            var flag11: Bool;
                            flag11 = true;
                            if (steep) {
                                for (i in n6...n8 + 1) {
                                    var levelMap6: LevelMap = (owner4._level == null ? null : owner4._level.map);
                                    var flag12: Bool;
                                    flag12 = (n22 >= 0 && n22 < levelMap6.wid && i >= 0 && i < levelMap6.hei) && (!(levelMap6.hasColl(n22, i) && levelMap6.collisions[n22 + i * levelMap6.wid] & 4 == 0)) || (pickFlag && ({ var probeMap: LevelMap = (owner4._level == null ? null : owner4._level.map); n22 >= 0 && n22 < probeMap.wid && i >= 0 && i < probeMap.hei && (probeMap.collisions[n22 + i * probeMap.wid] & 8 != 0 && (!(probeMap.hasColl(n22, i + 1)) || ({ var probeY: Int = i - 1; n22 >= 0 && n22 < probeMap.wid && probeY >= 0 && probeY < probeMap.hei && probeMap.collisions[n22 + probeY * probeMap.wid] & 512 != 0; }))); }));
                                    var flag13: Bool;
                                    if (!flag12) {
                                        var levelMap7: LevelMap = (owner4._level == null ? null : owner4._level.map);
                                        var pickLimit4: Int;
                                        pickLimit4 = cast(pickLimit, Int);
                                        var cellIdx: Int;
                                        cellIdx = n22 + i * levelMap7.wid;
                                        if (cellIdx >= levelMap7.fastSpots.length) {
                                            flag13 = false;
                                        } else {
                                            var fastSpot3: SpotFlags;
                                            fastSpot3 = levelMap7.fastSpots[cellIdx];
                                            if (fastSpot3 != null && (pickLimit4 > 31 ? fastSpot3.high : fastSpot3.low) & 1 << pickLimit4 != 0) { flag13 = true; } else { flag13 = false; }
                                        }
                                    } else {
                                        flag13 = true;
                                    }
                                    if (!flag13) {
                                        flag11 = false;
                                        break;
                                    }
                                    var diff2: Int;
                                    diff2 = n21 - absDiff;
                                    n21 = diff2;
                                    if (diff2 < 0) {
                                        n22 += n23;
                                        n21 += diff;
                                    }
                                }
                            } else {
                                for (i2 in n6...n8 + 1) {
                                    var levelMap8: LevelMap = (owner4._level == null ? null : owner4._level.map);
                                    var flag14: Bool;
                                    flag14 = (i2 >= 0 && i2 < levelMap8.wid && n22 >= 0 && n22 < levelMap8.hei) && (!(levelMap8.hasColl(i2, n22) && levelMap8.collisions[i2 + n22 * levelMap8.wid] & 4 == 0)) || (pickFlag && ({ var probeMap: LevelMap = (owner4._level == null ? null : owner4._level.map); i2 >= 0 && i2 < probeMap.wid && n22 >= 0 && n22 < probeMap.hei && (probeMap.collisions[i2 + n22 * probeMap.wid] & 8 != 0 && (!(probeMap.hasColl(i2, n22 + 1)) || ({ var probeY: Int = n22 - 1; i2 >= 0 && i2 < probeMap.wid && probeY >= 0 && probeY < probeMap.hei && probeMap.collisions[i2 + probeY * probeMap.wid] & 512 != 0; }))); }));
                                    var flag15: Bool;
                                    if (!flag14) {
                                        var levelMap9: LevelMap = (owner4._level == null ? null : owner4._level.map);
                                        var pickLimit5: Int;
                                        pickLimit5 = cast(pickLimit, Int);
                                        var cellIdx: Int;
                                        cellIdx = i2 + n22 * levelMap9.wid;
                                        if (cellIdx >= levelMap9.fastSpots.length) {
                                            flag15 = false;
                                        } else {
                                            var fastSpot4: SpotFlags;
                                            fastSpot4 = levelMap9.fastSpots[cellIdx];
                                            if (fastSpot4 != null && (pickLimit5 > 31 ? fastSpot4.high : fastSpot4.low) & 1 << pickLimit5 != 0) { flag15 = true; } else { flag15 = false; }
                                        }
                                    } else {
                                        flag15 = true;
                                    }
                                    if (!flag15) {
                                        flag11 = false;
                                        break;
                                    }
                                    var diff2: Int;
                                    diff2 = n21 - absDiff;
                                    n21 = diff2;
                                    if (diff2 < 0) {
                                        n22 += n23;
                                        n21 += diff;
                                    }
                                }
                            }
                            flag4 = flag11;
                        }
                    } else {
                        var n28: Int;
                        n28 = cx;
                        var n29: Int;
                        n29 = cy;
                        var n30: Int;
                        n30 = cx2;
                        var n31: Int;
                        n31 = cy2;
                        var isPositionEmptyWithoutOneWay: ((Int, Int) -> Bool) = (pickFlag ? owner4.isPositionEmptyWithoutOneWay : owner4.isPositionEmpty);
                        if (isPositionEmptyWithoutOneWay(cx, cy) && isPositionEmptyWithoutOneWay(cx2, cy2)) {
                            var dy: Int;
                            dy = cy2 - cy;
                            var dx: Int;
                            dx = cx2 - cx;
                            var absDy: Int;
                            absDy = (dy < 0 ? -dy : dy);
                            var absDx: Int;
                            absDx = (dx < 0 ? -dx : dx);
                            var steep: Bool;
                            steep = absDy > absDx;
                            if (steep) {
                                n28 = cy;
                                n29 = cx;
                                n30 = cy2;
                                n31 = cx2;
                            }
                            if (n30 < n28) {
                                var n36: Int;
                                n36 = n28;
                                n28 = n30;
                                n30 = n36;
                                var n37: Int;
                                n37 = n29;
                                n29 = n31;
                                n31 = n37;
                            }
                            var diff: Int;
                            diff = n30 - n28;
                            var diff2: Int;
                            diff2 = n31 - n29;
                            var absDiff: Int;
                            absDiff = Math.floor(cast((diff2 < 0 ? -diff2 : diff2), Int));
                            var n41: Int;
                            n41 = Math.floor(diff / 2.0);
                            var n42: Int;
                            n42 = n29;
                            var n43: Int;
                            n43 = (n29 < n31 ? 1 : -1);
                            var flag17: Bool;
                            flag17 = true;
                            if (steep) {
                                for (i3 in n28...n30 + 1) {
                                    var isPositionEmptyWithoutOneWay2: Bool;
                                    isPositionEmptyWithoutOneWay2 = isPositionEmptyWithoutOneWay(n42, i3);
                                    if (!isPositionEmptyWithoutOneWay2) {
                                        flag17 = false;
                                        break;
                                    }
                                    var diff2: Int;
                                    diff2 = n41 - absDiff;
                                    n41 = diff2;
                                    if (diff2 < 0) {
                                        n42 += n43;
                                        n41 += diff;
                                    }
                                }
                            } else {
                                for (i4 in n28...n30 + 1) {
                                    var isPositionEmptyWithoutOneWay2: Bool;
                                    isPositionEmptyWithoutOneWay2 = isPositionEmptyWithoutOneWay(i4, n42);
                                    if (!isPositionEmptyWithoutOneWay2) {
                                        flag17 = false;
                                        break;
                                    }
                                    var diff2: Int;
                                    diff2 = n41 - absDiff;
                                    n41 = diff2;
                                    if (diff2 < 0) {
                                        n42 += n43;
                                        n41 += diff;
                                    }
                                }
                            }
                            flag4 = flag17;
                        } else {
                            flag4 = false;
                        }
                    }
                }
                flag2 = !flag4;
            } else {
                flag2 = true;
            }
            if (flag2) {
                continue;
            }
            if (e.life > 0 && !e.destroyed) {
                var owner5: Entity = this.owner;
                var item4: tool.InventItem = this.item;
                var itemData2: Rows.ItemRow2;
                if (this.item == null) {
                    itemData2 = null;
                } else {
                    var item5: tool.InventItem;
                    item5 = this.item;
                    itemData2 = (cast item5.getItemData());
                }
                var followUpAtk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroItem(owner5, item4, itemData2.props.power);
                followUpAtk.dmgType = DamageType.Electricity;
                followUpAtk.addTag(14);
                tool.atk.AttackUtils.hit(followUpAtk, e);
            }
            var loader: hxd.res.Loader = hxd.Res.get_loader();
            var loadCache: hxd.res.Resource = loader.loadCache("sfx/weapon/weapon_electricwhip_release1.wav", hxd.res.Sound);
            var loadCache3: hxd.res.Sound = (cast loadCache : hxd.res.Sound);
            var loader2: hxd.res.Loader = hxd.Res.get_loader();
            var nativeArray: hl.NativeArray<hxd.res.Sound> = new hl.NativeArray<hxd.res.Sound>(2);
            nativeArray[0] = loadCache3;
            nativeArray[1] = (cast (loader2.loadCache("sfx/weapon/weapon_electricwhip_release2.wav", hxd.res.Sound)) : hxd.res.Sound);
            var sounds: Array<hxd.res.Sound> = cast hl.types.ArrayObj.alloc(nativeArray);
            var me: pr.Game = pr.Game.ME;
            var curLevelLAudio: LevelAudio = me.curLevel.lAudio;
            curLevelLAudio.playEventOn(sounds[(Std.random(2))], this.owner, 1.0, null, null);
            var fx2: Fx = this.owner._level.fx;
            fx2.lightningBoltWhip((e.cx + e.xr) * 24.0, (((e.cy + e.yr) * 24.0) - e.hei * 0.5) - 120.0, (e.cx + e.xr) * 24.0, (e.cy + e.yr) * 24.0, (Math.random()) * 5.0, 8158428, 16770905, true);
            var fx3: Fx = this.owner._level.fx;
            fx3.lightningBoltWhip((e.cx + e.xr) * 24.0, (((e.cy + e.yr) * 24.0) - e.hei * 0.5) - 120.0, (e.cx + e.xr) * 24.0, (((e.cy + e.yr) * 24.0) - e.hei * 0.5), (Math.random()) * 5.0, 16777215, 16777215, true);
            var fx4: Fx = this.owner._level.fx;
            fx4.lightningBoltWhip((e.cx + e.xr) * 24.0, (((e.cy + e.yr) * 24.0) - e.hei * 0.5) - 120.0, (e.cx + e.xr) * 24.0, ((e.cy + e.yr) * 24.0) - e.hei * 0.5 - 110.0, Math.random() * 5.0, 11184895, 11184729, true);
        }
    }

    public override function onCooldownEnd(k: String, subIndex: Int): Void {
        if (k == "wingsJump") {
            var jumpBB: tool.mainSkills.blackboards.JumpBlackBoard = (cast ((cast this.owner : en.Hero).mainSkillsManager.getBlackBoard(tool.mainSkills.blackboards.JumpBlackBoard)) : tool.mainSkills.blackboards.JumpBlackBoard);
            jumpBB.airJumps = 0;
        }
    }

    public override function onEnd(): Void {
        super.onEnd();
        if (this.owner.affects[61].length > 0 && !this.isHovering) {
            (cast this.owner : en.Hero).dy = 1.0;
        }
        this.owner.removeAllAffects(61);
        this.owner.removeAllAffects(13);
        (cast this.owner : en.Hero).startCooldownForItem(this.item, null);
        this.owner.ignoreGround = null;
        var owner3: Entity = this.owner;
        this.owner.fallStartY = (owner3.cy + owner3.yr) * 24.0;
        var owner4: Entity = this.owner;
        var owner2: Entity = this.owner;
        this.owner._level.fx.dotsExplosion((owner4.cx + owner4.xr) * 24.0, (owner2.cy + owner2.yr) * 24.0 - owner2.hei * 0.5, 96.0, 16711680);
        var lAudio = this.owner._level.lAudio;
        lAudio.playEvent(hxd.Res.sfx.active.active_feather_end, null, null, null);
    }

    public function onOwnerJump(isDoubleJump: Bool): Void {
        if (isDoubleJump) {
            var cd2: tool.Cooldown = this.cd;
            cd2.setF("wingsJump", 0.6 * this.cd.baseFps, false);
        }
        var owner: Entity = this.owner;
        var toolCdInst: tool.Cooldown.ToolCdInst = this.cd.fastCheck.get(this.cd.key("duration"));
        owner.setAffectS(61, (toolCdInst == null ? 0.0 : toolCdInst.frames) / this.cd.baseFps);
        this.shootGround();
    }

    public function onOwnerStartClimbing(onLadder: Bool): Void {
        if (!this.destroyed) {
            this.destroyed = true;
            if (!this.owner.destroyed && this.owner._level != null) {
                this.onEnd();
            }
        }
    }

    public function onOwnerTouchGround(): Void {
        this.owner.removeAllAffects(61);
    }

    public function onOwnerLand(height: Float): Void {
        this.owner.removeAllAffects(61);
        var lAudio = pr.Game.ME.curLevel.lAudio;
        lAudio.playEventOn(hxd.Res.sfx.weapon.weapon_electricwhip_release1, this.owner, 0.75, null, null);
    }

    public function shootGround(): Void {
        var owner2: Entity = this.owner;
        var th: tool.TargetHelper = owner2._team.get_targetHelper().init(owner2);
        var e: Entity;
        var propsDps2: Array<Float>;
        var itemData: Rows.ItemRow2;
        var kind5: tool.InventItemKind;
        var eCd: tool.Cooldown;
        var x: Int;
        th.removeIf(function(e: Entity): Bool {
        var dist: Float;
        var distSq: Float;
        var itemData2: Rows.ItemRow2;
        var propsCount: String;
        var hasColl: Bool;
        var flag: Bool;
        var flag2: Bool;
        var itemData: Bool;
        var n: Int;
        var flag3: Bool;
        var eCd: Bool;
        var n2: Int;
        var flag4: Bool;
        var flag5: Bool;
        var flag6: Bool;
        var flag7: Bool;
        var n4: Int;
        var flag8: Bool;
        var flag9: Bool;
        var flag10: Bool;
        var n6: Int;
        var flag11: Bool;
        var arg0Owner: Entity = this.owner;
        if (e == null) {
            dist = 99999.0;
        } else {
            if (e == null) {
                distSq = 99999.0;
            } else {
                var dx: Float = arg0Owner.cx + arg0Owner.xr - (e.cx + e.xr);
                var arg0OwnerCenterY: Float = arg0Owner.cy + arg0Owner.yr - 0.020833333333333332 * arg0Owner.hei - (e.cy + e.yr - 0.020833333333333332 * e.hei);
                distSq = dx * dx + arg0OwnerCenterY * arg0OwnerCenterY;
            }
            dist = Math.sqrt(distSq);
        }
        if (this.item == null) {
            itemData2 = null;
        } else {
            var arg0Item: tool.InventItem = this.item;
            if (arg0Item._itemData == null) {
                var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                var kind2: tool.InventItemKind = arg0Item.kind;
                switch (kind2) {
                    case Weapon(id):
                        propsCount = id;
                    case Active(id):
                        propsCount = id;
                    case Talisman(id):
                        propsCount = id;
                    case BagItem(id):
                        propsCount = id;
                    case __D_Passive:
                        propsCount = null;
                    case Consumable(id):
                        propsCount = id;
                    case PreciousLoot(id):
                        propsCount = id;
                    case Meta(id):
                        propsCount = id;
                    case Perk(id):
                        propsCount = id;
                    case Skin(id):
                        propsCount = id;
                    case Head(id):
                        propsCount = id;
                    case Aspect(id):
                        propsCount = id;
                    case BossRushStatueUnlock(id):
                        propsCount = id;
                }
                arg0Item._itemData = dataItem.byId.get(propsCount);
            }
            itemData2 = (cast arg0Item._itemData);
        }
        if (!(cast(itemData2.props.range, Float) < dist)) {
            var arg0Owner2: Entity = this.owner;
            var rtFlag:Bool = false;
            var rtLimit:Null<Int> = null;
            var rtOwner:Entity = arg0Owner2;
            if (Std.is(e, en.inter.Door) || Std.is(e, en.active.EtheralDoorSocle)) {
                var owner3: LevelMap = (arg0Owner2._level == null ? null : arg0Owner2._level.map);
                hasColl = owner3.hasColl((e.cx), (e.cy));
            } else {
                hasColl = false;
            }
            if (hasColl) {
                flag = arg0Owner2.sightCheckCase(e.cx - 1, e.cy, (null : Null<Int>)) || arg0Owner2.sightCheckCase(e.cx + 1, e.cy, (null : Null<Int>));
            } else {
                var arg0OwnerCx: Int = Std.int((arg0Owner2.cx + arg0Owner2.xr) * 24.0 / 24.0);
                var arg0OwnerCenterCy: Int = Std.int(((arg0Owner2.cy + arg0Owner2.yr) * 24.0 - arg0Owner2.hei * 0.5) / 24.0);
                var eCx: Int = Std.int((e.cx + e.xr) * 24.0 / 24.0);
                var eCenterCy: Int = Std.int(((e.cy + e.yr) * 24.0 - e.hei * 0.5) / 24.0);
                if (rtLimit != null) {
                    var n11: Int = arg0OwnerCx;
                    var n12: Int = arg0OwnerCenterCy;
                    var n3: Int = eCx;
                    var n13: Int = eCenterCy;
                    var levelMap: LevelMap = (arg0Owner2._level == null ? null : arg0Owner2._level.map);
                    if (!(arg0OwnerCx >= 0 && arg0OwnerCx < levelMap.wid && arg0OwnerCenterCy >= 0 && arg0OwnerCenterCy < levelMap.hei) || levelMap.hasColl(arg0OwnerCx, arg0OwnerCenterCy) && levelMap.collisions[arg0OwnerCx + arg0OwnerCenterCy * levelMap.wid] & 4 == 0) {
                        if (rtFlag) {
                            var levelMap2: LevelMap = (arg0Owner2._level == null ? null : arg0Owner2._level.map);
                            if (arg0OwnerCx >= 0 && arg0OwnerCx < levelMap2.wid && arg0OwnerCenterCy >= 0 && arg0OwnerCenterCy < levelMap2.hei) {
                                if (levelMap2.collisions[arg0OwnerCx + arg0OwnerCenterCy * levelMap2.wid] & 8 != 0) {
                                    if (levelMap2.hasColl(arg0OwnerCx, arg0OwnerCenterCy + 1)) {
                                        var rtIndex = arg0OwnerCenterCy - 1;
                                        flag2 = arg0OwnerCx >= 0 && arg0OwnerCx < levelMap2.wid && rtIndex >= 0 && rtIndex < levelMap2.hei && levelMap2.collisions[arg0OwnerCx + (rtIndex) * levelMap2.wid] & 512 != 0;
                                    } else {
                                        flag2 = true;
                                    }
                                } else {
                                    flag2 = false;
                                }
                            } else {
                                flag2 = false;
                            }
                        } else {
                            flag2 = false;
                        }
                    } else {
                        flag2 = true;
                    }
                    if (!flag2) {
                        var levelMap3: LevelMap = (arg0Owner2._level == null ? null : arg0Owner2._level.map);
                        var rtLimit2: Int = cast(rtLimit, Int);
                        var kind5: Int = arg0OwnerCx + arg0OwnerCenterCy * levelMap3.wid;
                        if (kind5 >= levelMap3.fastSpots.length) {
                            itemData = false;
                        } else {
                            var fastSpot: SpotFlags = levelMap3.fastSpots[kind5];
                            if (fastSpot != null && (rtLimit2 > 31 ? fastSpot.high : fastSpot.low) & 1 << rtLimit2 != 0) { itemData = true; } else { itemData = false; }
                        }
                    } else {
                        itemData = true;
                    }
                    if (itemData) {
                        var levelMap4: LevelMap = (arg0Owner2._level == null ? null : arg0Owner2._level.map);
                        if (!(eCx >= 0 && eCx < levelMap4.wid && eCenterCy >= 0 && eCenterCy < levelMap4.hei) || levelMap4.hasColl(eCx, eCenterCy) && levelMap4.collisions[eCx + eCenterCy * levelMap4.wid] & 4 == 0) {
                            if (rtFlag) {
                                var propsDps2: LevelMap = (arg0Owner2._level == null ? null : arg0Owner2._level.map);
                                if (eCx >= 0 && eCx < propsDps2.wid && eCenterCy >= 0 && eCenterCy < propsDps2.hei) {
                                    if (propsDps2.collisions[eCx + eCenterCy * propsDps2.wid] & 8 != 0) {
                                        if (propsDps2.hasColl(eCx, eCenterCy + 1)) {
                                            var rtIndex = eCenterCy - 1;
                                            flag3 = eCx >= 0 && eCx < propsDps2.wid && rtIndex >= 0 && rtIndex < propsDps2.hei && propsDps2.collisions[eCx + (rtIndex) * propsDps2.wid] & 512 != 0;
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
                        if (!flag3) {
                            var levelMap5: LevelMap = (arg0Owner2._level == null ? null : arg0Owner2._level.map);
                            var rtLimit3: Int = cast(rtLimit, Int);
                            var cellIdx: Int = eCx + eCenterCy * levelMap5.wid;
                            if (cellIdx >= levelMap5.fastSpots.length) {
                                eCd = false;
                            } else {
                                var fastSpot2: SpotFlags = levelMap5.fastSpots[cellIdx];
                                if (fastSpot2 != null && (rtLimit3 > 31 ? fastSpot2.high : fastSpot2.low) & 1 << rtLimit3 != 0) { eCd = true; } else { eCd = false; }
                            }
                        } else {
                            eCd = true;
                        }
                        flag4 = !eCd;
                    } else {
                        flag4 = true;
                    }
                    if (flag4) {
                        flag = false;
                    } else {
                        var diff: Int = eCenterCy - arg0OwnerCenterCy;
                        var diff2: Int = eCx - arg0OwnerCx;
                        var absDiff: Int = (diff < 0 ? -diff : diff);
                        var absDiff2: Int = (diff2 < 0 ? -diff2 : diff2);
                        var flag12: Bool = absDiff > absDiff2;
                        if (flag12) {
                            n11 = arg0OwnerCenterCy;
                            n12 = arg0OwnerCx;
                            n3 = eCenterCy;
                            n13 = eCx;
                        }
                        if (n3 < n11) {
                            var n19: Int = n11;
                            n11 = n3;
                            n3 = n19;
                            var n20: Int = n12;
                            n12 = n13;
                            n13 = n20;
                        }
                        var diff3: Int = n3 - n11;
                        var diff4: Int = n13 - n12;
                        var absDiff3: Int = Math.floor(cast((diff4 < 0 ? -diff4 : diff4), Int));
                        var n24: Int = Math.floor(diff3 / 2.0);
                        var n25: Int = n12;
                        var n5: Int = (n12 < n13 ? 1 : -1);
                        var flag13: Bool = true;
                        if (flag12) {
                            for (i2 in n11...(n3 + 1)) {
                                var levelMap6: LevelMap = (rtOwner._level == null ? null : rtOwner._level.map);
                                if (!(n25 >= 0 && n25 < levelMap6.wid && i2 >= 0 && i2 < levelMap6.hei) || (n25 >= 0 && n25 < levelMap6.wid && i2 >= 0 && i2 < levelMap6.hei ? levelMap6.collisions[n25 + i2 * levelMap6.wid] & 1 != 0 : true) && levelMap6.collisions[n25 + i2 * levelMap6.wid] & 4 == 0) {
                                    if (rtFlag) {
                                        var levelMap7: LevelMap = (rtOwner._level == null ? null : rtOwner._level.map);
                                        if (n25 >= 0 && n25 < levelMap7.wid && i2 >= 0 && i2 < levelMap7.hei) {
                                            if (levelMap7.collisions[n25 + i2 * levelMap7.wid] & 8 != 0) {
                                                if (levelMap7.hasColl(n25, i2 + 1)) {
                                                    var rtIndex = i2 - 1;
                                                    flag6 = n25 >= 0 && n25 < levelMap7.wid && rtIndex >= 0 && rtIndex < levelMap7.hei && levelMap7.collisions[n25 + (rtIndex) * levelMap7.wid] & 512 != 0;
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
                                if (!flag6) {
                                    var levelMap8: LevelMap = (rtOwner._level == null ? null : rtOwner._level.map);
                                    var rtLimit4: Int = cast(rtLimit, Int);
                                    var cellIdx: Int = n25 + i2 * levelMap8.wid;
                                    if (cellIdx >= levelMap8.fastSpots.length) {
                                        flag7 = false;
                                    } else {
                                        var fastSpot3: SpotFlags = levelMap8.fastSpots[cellIdx];
                                        if (fastSpot3 != null && (rtLimit4 > 31 ? fastSpot3.high : fastSpot3.low) & 1 << rtLimit4 != 0) { flag7 = true; } else { flag7 = false; }
                                    }
                                } else {
                                    flag7 = true;
                                }
                                if (!flag7) {
                                    flag13 = false;
                                    break;
                                }
                                n24 -= absDiff3;
                                if (n24 < 0) {
                                    n25 += n5;
                                    n24 += diff3;
                                }
                            }
                        } else {
                            for (i3 in n11...(n3 + 1)) {
                                var levelMap9: LevelMap = (rtOwner._level == null ? null : rtOwner._level.map);
                                if (!(i3 >= 0 && i3 < levelMap9.wid && n25 >= 0 && n25 < levelMap9.hei) || (i3 >= 0 && i3 < levelMap9.wid && n25 >= 0 && n25 < levelMap9.hei ? levelMap9.collisions[i3 + n25 * levelMap9.wid] & 1 != 0 : true) && levelMap9.collisions[i3 + n25 * levelMap9.wid] & 4 == 0) {
                                    if (rtFlag) {
                                        var levelMap10: LevelMap = (rtOwner._level == null ? null : rtOwner._level.map);
                                        if (i3 >= 0 && i3 < levelMap10.wid && n25 >= 0 && n25 < levelMap10.hei) {
                                            if (levelMap10.collisions[i3 + n25 * levelMap10.wid] & 8 != 0) {
                                                if (levelMap10.hasColl(i3, n25 + 1)) {
                                                    var rtIndex = n25 - 1;
                                                    flag9 = i3 >= 0 && i3 < levelMap10.wid && rtIndex >= 0 && rtIndex < levelMap10.hei && levelMap10.collisions[i3 + (rtIndex) * levelMap10.wid] & 512 != 0;
                                                } else {
                                                    flag9 = true;
                                                }
                                            } else {
                                                flag9 = false;
                                            }
                                        } else {
                                            flag9 = false;
                                        }
                                    } else {
                                        flag9 = false;
                                    }
                                } else {
                                    flag9 = true;
                                }
                                if (!flag9) {
                                    var levelMap11: LevelMap = (rtOwner._level == null ? null : rtOwner._level.map);
                                    var rtLimit5: Int = cast(rtLimit, Int);
                                    var cellIdx: Int = i3 + n25 * levelMap11.wid;
                                    if (cellIdx >= levelMap11.fastSpots.length) {
                                        flag10 = false;
                                    } else {
                                        var fastSpot4: SpotFlags = levelMap11.fastSpots[cellIdx];
                                        if (fastSpot4 != null && (rtLimit5 > 31 ? fastSpot4.high : fastSpot4.low) & 1 << rtLimit5 != 0) { flag10 = true; } else { flag10 = false; }
                                    }
                                } else {
                                    flag10 = true;
                                }
                                if (!flag10) {
                                    flag13 = false;
                                    break;
                                }
                                n24 -= absDiff3;
                                if (n24 < 0) {
                                    n25 += n5;
                                    n24 += diff3;
                                }
                            }
                        }
                        flag = flag13;
                    }
                } else {
                    var n28: Int = arg0OwnerCx;
                    var n29: Int = arg0OwnerCenterCy;
                    var n30: Int = eCx;
                    var n31: Int = eCenterCy;
                    var isPositionEmptyWithoutOneWay: ((Int, Int) -> Bool) = (rtFlag ? arg0Owner2.isPositionEmptyWithoutOneWay : arg0Owner2.isPositionEmpty);
                    if (!(isPositionEmptyWithoutOneWay(arg0OwnerCx, arg0OwnerCenterCy) && isPositionEmptyWithoutOneWay(eCx, eCenterCy))) {
                        flag = false;
                    } else {
                        var diff: Int = eCenterCy - arg0OwnerCenterCy;
                        var diff2: Int = eCx - arg0OwnerCx;
                        var absDiff: Int = (diff < 0 ? -diff : diff);
                        var absDiff2: Int = (diff2 < 0 ? -diff2 : diff2);
                        var flag14: Bool = absDiff > absDiff2;
                        if (flag14) {
                            n28 = arg0OwnerCenterCy;
                            n29 = arg0OwnerCx;
                            n30 = eCenterCy;
                            n31 = eCx;
                        }
                        if (n30 < n28) {
                            var n36: Int = n28;
                            n28 = n30;
                            n30 = n36;
                            var n37: Int = n29;
                            n29 = n31;
                            n31 = n37;
                        }
                        var diff3: Int = n30 - n28;
                        var diff4: Int = n31 - n29;
                        var absDiff3: Int = Math.floor(cast((diff4 < 0 ? -diff4 : diff4), Int));
                        var n41: Int = Math.floor(diff3 / 2.0);
                        var n42: Int = n29;
                        var n43: Int = (n29 < n31 ? 1 : -1);
                        var flag15: Bool = true;
                        if (flag14) {
                            for (i4 in n28...(n30 + 1)) {
                                if (!isPositionEmptyWithoutOneWay(n42, i4)) {
                                    flag15 = false;
                                    break;
                                }
                                n41 -= absDiff3;
                                if (n41 < 0) {
                                    n42 += n43;
                                    n41 += diff3;
                                }
                            }
                        } else {
                            for (i5 in n28...(n30 + 1)) {
                                if (!isPositionEmptyWithoutOneWay(i5, n42)) {
                                    flag15 = false;
                                    break;
                                }
                                n41 -= absDiff3;
                                if (n41 < 0) {
                                    n42 += n43;
                                    n41 += diff3;
                                }
                            }
                        }
                        flag = flag15;
                    }
                }
            }
            flag11 = !flag;
        } else {
            flag11 = true;
        }
        if (!flag11) {
            var arg0Owner3: Entity = this.owner;
            var result: Bool = (e.cy + e.yr) * 24.0 <= (arg0Owner3.cy + arg0Owner3.yr) * 24.0;
            return result;
        }
        return true;
    });
        var i: Int = 0;
        var itemData4: Rows.ItemRow2;
        var enumParam: String;
        if (this.item == null) {
            itemData4 = null;
        } else {
            var item3: tool.InventItem = this.item;
            if (item3._itemData == null) {
                var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                var kind3: tool.InventItemKind = item3.kind;
                switch (kind3) {
                    case Weapon(id):
                        enumParam = id;
                    case Active(id):
                        enumParam = id;
                    case Talisman(id):
                        enumParam = id;
                    case BagItem(id):
                        enumParam = id;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(id):
                        enumParam = id;
                    case PreciousLoot(id):
                        enumParam = id;
                    case Meta(id):
                        enumParam = id;
                    case Perk(id):
                        enumParam = id;
                    case Skin(id):
                        enumParam = id;
                    case Head(id):
                        enumParam = id;
                    case Aspect(id):
                        enumParam = id;
                    case BossRushStatueUnlock(id):
                        enumParam = id;
                }
                item3._itemData = dataItem2.byId.get(enumParam);
            }
            itemData4 = (cast item3._itemData);
        }
        var propsCount: Null<Int> = itemData4.props.count;
        while (i < cast(propsCount, Int)) {
            i++;
            e = th.getBest();
            if (e != null && !e.cd.has("wingHit")) {
                th.scoreOne(e, -1.0);
                var fx2: Fx = this.owner._level.fx;
                var owner5: Entity = this.owner;
                var fx: Float = (owner5.cx + owner5.xr) * 24.0 + Math.random() * 30.0 * (Std.random(2) * 2 - 1);
                var owner3: Entity = this.owner;
                fx2.lightningBoltWhip(fx, (owner3.cy + owner3.yr) * 24.0 + 24.0, (e.cx + e.xr) * 24.0, (e.cy + e.yr) * 24.0 - e.hei * 0.5, Math.random() * 5.0, 8158428, 16770905, true);
                var owner4: Entity = this.owner;
                var item4: tool.InventItem = this.item;
                var itemData3: Rows.ItemRow2;
                if (this.item == null) {
                    itemData3 = null;
                } else {
                    var item5: tool.InventItem = this.item;
                    if (item5._itemData == null) {
                        var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                        var kind4: tool.InventItemKind = item5.kind;
                        switch (kind4) {
                            case Weapon(id):
                                enumParam = id;
                            case Active(id):
                                enumParam = id;
                            case Talisman(id):
                                enumParam = id;
                            case BagItem(id):
                                enumParam = id;
                            case __D_Passive:
                                enumParam = null;
                            case Consumable(id):
                                enumParam = id;
                            case PreciousLoot(id):
                                enumParam = id;
                            case Meta(id):
                                enumParam = id;
                            case Perk(id):
                                enumParam = id;
                            case Skin(id):
                                enumParam = id;
                            case Head(id):
                                enumParam = id;
                            case Aspect(id):
                                enumParam = id;
                            case BossRushStatueUnlock(id):
                                enumParam = id;
                        }
                        item5._itemData = dataItem3.byId.get(enumParam);
                    }
                    itemData3 = (cast item5._itemData);
                }
                var propsDps: Dynamic = itemData3.props.dps;
                var propsDps3: Float;
                var rangeRng: libs.Rand = null;
                var rangeDeterministic: Bool = false;
                if (propsDps == null) {
                    propsDps3 = 0.0;
                } else {
                    var typeof: Type.ValueType = Type.typeof(propsDps);
                    switch (typeof) {
                        case TInt, TFloat:
                            propsDps3 = cast(propsDps, Float);
                        case TBool:
                            propsDps3 = (cast(propsDps, Bool) == true ? 1.0 : 0.0);
                        case TClass(var46):
                            if (var46 != hl.types.ArrayBase) {
                                if (var46 != String) {
                                    propsDps3 = 0.0;
                                } else {
                                    var propsDps4: String = (propsDps == null ? null : Std.string(propsDps));
                                    enumParam = propsDps4.substr(1, 999);
                                    propsDps3 = cast(Std.parseInt("0x" + enumParam), Int);
                                }
                            } else {
                                propsDps2 = propsDps;
                                if (propsDps2.length == 1) {
                                    if (!rangeDeterministic && !Cdb.NO_RANDOM) {
                                        var rand: Float = propsDps2[0] * (rangeRng == null ? 0.9 + Math.random() * 0.20000000000000007 : 0.9 + rangeRng.rand() * 0.20000000000000007);
                                        var propsDps: Float = (Type.typeof(propsDps2[0]) == Type.ValueType.TInt ? Std.int((rand > 0.0 ? rand + 0.5 : (rand < 0.0 ? rand - 0.5 : 0.0))) : rand);
                                        propsDps3 = propsDps;
                                    } else {
                                        propsDps3 = propsDps2[0];
                                    }
                                } else {
                                    if (rangeDeterministic) {
                                        propsDps3 = (propsDps2[0] + propsDps2[1]) * 0.5;
                                    } else {
                                        if (rangeRng == null) {
                                            var propsDp: Float = propsDps2[0];
                                            var rangeUpper: Float = propsDps2[1];
                                            propsDps3 = propsDp + Math.random() * (rangeUpper - propsDp);
                                        } else {
                                            var propsDp2: Float = propsDps2[0];
                                            propsDps3 = propsDp2 + rangeRng.rand() * (propsDps2[1] - propsDp2);
                                        }
                                    }
                                }
                            }
                        default:
                            propsDps3 = 0.0;
                    }
                }
                if (this.item == null) {
                    itemData = null;
                } else {
                    var item6: tool.InventItem = this.item;
                    if (item6._itemData == null) {
                        var dataItem4: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                        kind5 = item6.kind;
                        switch (kind5) {
                            case Weapon(id):
                                enumParam = id;
                            case Active(id):
                                enumParam = id;
                            case Talisman(id):
                                enumParam = id;
                            case BagItem(id):
                                enumParam = id;
                            case __D_Passive:
                                enumParam = null;
                            case Consumable(id):
                                enumParam = id;
                            case PreciousLoot(id):
                                enumParam = id;
                            case Meta(id):
                                enumParam = id;
                            case Perk(id):
                                enumParam = id;
                            case Skin(id):
                                enumParam = id;
                            case Head(id):
                                enumParam = id;
                            case Aspect(id):
                                enumParam = id;
                            case BossRushStatueUnlock(id):
                                enumParam = id;
                        }
                        item6._itemData = dataItem4.byId.get(enumParam);
                    }
                    itemData = (cast item6._itemData);
                }
                var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroItem(owner4, item4, propsDps3 * cast(itemData.props.effectCD, Float));
                a.addTag(14);
                a.addTag(7);
                a.dmgType = DamageType.Electricity;
                tool.atk.AttackUtils.hit(a, e);
                if (a.isSuccess()) {
                    var eCd2: tool.Cooldown = e.cd;
                    eCd = e.cd;
                    var itemData5: Rows.ItemRow2;
                    if (this.item == null) {
                        itemData5 = null;
                    } else {
                        var item7: tool.InventItem = this.item;
                        if (item7._itemData == null) {
                            var dataItem5: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                            var kind6: tool.InventItemKind = item7.kind;
                            switch (kind6) {
                                case Weapon(id):
                                    enumParam = id;
                                case Active(id):
                                    enumParam = id;
                                case Talisman(id):
                                    enumParam = id;
                                case BagItem(id):
                                    enumParam = id;
                                case __D_Passive:
                                    enumParam = null;
                                case Consumable(id):
                                    enumParam = id;
                                case PreciousLoot(id):
                                    enumParam = id;
                                case Meta(id):
                                    enumParam = id;
                                case Perk(id):
                                    enumParam = id;
                                case Skin(id):
                                    enumParam = id;
                                case Head(id):
                                    enumParam = id;
                                case Aspect(id):
                                    enumParam = id;
                                case BossRushStatueUnlock(id):
                                    enumParam = id;
                            }
                            item7._itemData = dataItem5.byId.get(enumParam);
                        }
                        itemData5 = (cast item7._itemData);
                    }
                    var frames: Float = Math.ffloor(cast(itemData5.props.effectCD, Float) * 0.5 * eCd.baseFps * 1000.0) / 1000.0;
                    var toolCdInst: tool.Cooldown.ToolCdInst = eCd2.fastCheck.get(eCd2.key("wingHit"));
                    if (toolCdInst != null && frames < toolCdInst.frames && false) {
                        continue;
                    }
                    if (frames <= 0.0 && toolCdInst != null) {
                        if (toolCdInst != null) {
                            eCd2.cdList.remove(toolCdInst);
                            toolCdInst.frames = 0.0;
                            eCd2.fastCheck.remove(toolCdInst.k);
                        }
                    } else {
                        if (toolCdInst != null) {
                            toolCdInst.frames = frames;
                        } else {
                            var cdInst: tool.Cooldown.ToolCdInst = new tool.Cooldown.ToolCdInst(1096810496, frames);
                            eCd2.fastCheck.set(eCd2.key("wingHit"), cdInst);
                            eCd2.cdList.push(cdInst);
                        }
                    }
                }
            } else {
                var tries: Int = 30;
                while (tries > 0) {
                    x = this.owner.cx + Std.random(6) * (Std.random(2) * 2 - 1);
                    var ownerCy: Int = this.owner.cy;
                    var groundY: Int = this.owner._level.map.getGroundY(x, ownerCy);
                    if (groundY - ownerCy <= 6) {
                        var fx3: Fx = this.owner._level.fx;
                        var owner6: Entity = this.owner;
                        var fx: Float = (owner6.cx + owner6.xr) * 24.0 + Math.random() * 30.0 * (Std.random(2) * 2 - 1);
                        var owner7: Entity = this.owner;
                        fx3.lightningBoltWhip(fx, (owner7.cy + owner7.yr) * 24.0 + 24.0, (x + Math.random()) * 24.0, (this.owner._level.map.getGroundY(x, this.owner.cy) + 1) * 24, Math.random() * 5.0, 8158428, 16770905, false);
                        break;
                    }
                    tries--;
                }
            }
        }
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        if ((cast this.owner : en.Hero).activeSkillsManager.getOldSkill(this.item) == null) {
            if (!this.destroyed) {
                this.destroyed = true;
                if (!this.owner.destroyed && this.owner._level != null) {
                    this.onEnd();
                }
            }
            return;
        }
        var lastFrameNeutral: Bool = this.lastFrameDy == 0;
        var controller2: tool.Controller.ControllerAccess = (cast this.owner : en.Hero).controller;
        var n: Int = (Main.ME.options.invertPlayerMovements ? -1 : 1);
        controller2.getMovementSticks(true);
        var value:Float;{var up=12;var down=10;    var leftDeadZone2: Null<Float> = controller2.leftDeadZone;
            if(controller2.manualLock||controller2.parent.isLocked||controller2.parent.exclusiveId!=null&&controller2.parent.exclusiveId!=controller2.id||Sys.time()<controller2.parent.suspendTimer)value=0.;else{
                var controller=controller2.parent;var one:Bool;var binding=controller.get_bindings().primary[up]; if(controller.mode&tool.Controller.ENABLE_KEY==0||binding<0)one=false;else one=hxd.Key.isDown(binding);
                var two:Bool;if(!one){var binding=controller.get_bindings().secondary[up]; if(controller.mode&tool.Controller.ENABLE_KEY==0||binding<0)two=false;else two=hxd.Key.isDown(binding);}else two=true;
                var three:Bool;if(!two){var binding=controller.get_bindings().third[up]; if(controller.mode&tool.Controller.ENABLE_KEY==0||binding<0)three=false;else three=hxd.Key.isDown(binding);}else three=true;
                if(three||controller.padIsDown(controller.get_bindings().padA[up])||controller.padIsDown(controller.get_bindings().padB[up])||controller.padIsDown(controller.get_bindings().padC[up]))value=-1.*n;else{
                    var controller=controller2.parent;var one:Bool;var binding=controller.get_bindings().primary[down]; if(controller.mode&tool.Controller.ENABLE_KEY==0||binding<0)one=false;else one=hxd.Key.isDown(binding);
                    var two:Bool;if(!one){var binding=controller.get_bindings().secondary[down]; if(controller.mode&tool.Controller.ENABLE_KEY==0||binding<0)two=false;else two=hxd.Key.isDown(binding);}else two=true;
                    var three:Bool;if(!two){var binding=controller.get_bindings().third[down]; if(controller.mode&tool.Controller.ENABLE_KEY==0||binding<0)three=false;else three=hxd.Key.isDown(binding);}else three=true;
                    if(three||controller.padIsDown(controller.get_bindings().padA[down])||controller.padIsDown(controller.get_bindings().padB[down])||controller.padIsDown(controller.get_bindings().padC[down]))value=1.*n;else value=0.;}}}
        var lastFrameDy: Int;
        if (value < 0.0) {
            lastFrameDy = 1;
        } else {
            var controller3: tool.Controller.ControllerAccess = (cast this.owner : en.Hero).controller;
            var n2: Int = (Main.ME.options.invertPlayerMovements ? -1 : 1);
            controller3.getMovementSticks(true);
            var value2:Float;{var up=12;var down=10;        var leftDeadZone3: Null<Float> = controller3.leftDeadZone;
                if(controller3.manualLock||controller3.parent.isLocked||controller3.parent.exclusiveId!=null&&controller3.parent.exclusiveId!=controller3.id||Sys.time()<controller3.parent.suspendTimer)value2=0.;else{
                    var controller=controller3.parent;var one:Bool;var binding=controller.get_bindings().primary[up]; if(controller.mode&tool.Controller.ENABLE_KEY==0||binding<0)one=false;else one=hxd.Key.isDown(binding);
                    var two:Bool;if(!one){var binding=controller.get_bindings().secondary[up]; if(controller.mode&tool.Controller.ENABLE_KEY==0||binding<0)two=false;else two=hxd.Key.isDown(binding);}else two=true;
                    var three:Bool;if(!two){var binding=controller.get_bindings().third[up]; if(controller.mode&tool.Controller.ENABLE_KEY==0||binding<0)three=false;else three=hxd.Key.isDown(binding);}else three=true;
                    if(three||controller.padIsDown(controller.get_bindings().padA[up])||controller.padIsDown(controller.get_bindings().padB[up])||controller.padIsDown(controller.get_bindings().padC[up]))value2=-1.*n2;else{
                        var controller=controller3.parent;var one:Bool;var binding=controller.get_bindings().primary[down]; if(controller.mode&tool.Controller.ENABLE_KEY==0||binding<0)one=false;else one=hxd.Key.isDown(binding);
                        var two:Bool;if(!one){var binding=controller.get_bindings().secondary[down]; if(controller.mode&tool.Controller.ENABLE_KEY==0||binding<0)two=false;else two=hxd.Key.isDown(binding);}else two=true;
                        var three:Bool;if(!two){var binding=controller.get_bindings().third[down]; if(controller.mode&tool.Controller.ENABLE_KEY==0||binding<0)three=false;else three=hxd.Key.isDown(binding);}else three=true;
                        if(three||controller.padIsDown(controller.get_bindings().padA[down])||controller.padIsDown(controller.get_bindings().padB[down])||controller.padIsDown(controller.get_bindings().padC[down]))value2=1.*n2;else value2=0.;}}}
            lastFrameDy = (value2 > 0.0 ? -1 : 0);
        }
        this.lastFrameDy = lastFrameDy;
        if (this.owner.affects[61].length <= 0) {
            return;
        }
        var flag: Bool;
        if (lastFrameNeutral) {
            var controller4: tool.Controller.ControllerAccess = (cast this.owner : en.Hero).controller;
            var n3: Int = (Main.ME.options.invertPlayerMovements ? -1 : 1);
            controller4.getMovementSticks(true);
            var value3:Float;{var up=12;var down=10;        var leftDeadZone4: Null<Float> = controller4.leftDeadZone;
                if(controller4.manualLock||controller4.parent.isLocked||controller4.parent.exclusiveId!=null&&controller4.parent.exclusiveId!=controller4.id||Sys.time()<controller4.parent.suspendTimer)value3=0.;else{
                    var controller=controller4.parent;var one:Bool;var binding=controller.get_bindings().primary[up]; if(controller.mode&tool.Controller.ENABLE_KEY==0||binding<0)one=false;else one=hxd.Key.isDown(binding);
                    var two:Bool;if(!one){var binding=controller.get_bindings().secondary[up]; if(controller.mode&tool.Controller.ENABLE_KEY==0||binding<0)two=false;else two=hxd.Key.isDown(binding);}else two=true;
                    var three:Bool;if(!two){var binding=controller.get_bindings().third[up]; if(controller.mode&tool.Controller.ENABLE_KEY==0||binding<0)three=false;else three=hxd.Key.isDown(binding);}else three=true;
                    if(three||controller.padIsDown(controller.get_bindings().padA[up])||controller.padIsDown(controller.get_bindings().padB[up])||controller.padIsDown(controller.get_bindings().padC[up]))value3=-1.*n3;else{
                        var controller=controller4.parent;var one:Bool;var binding=controller.get_bindings().primary[down]; if(controller.mode&tool.Controller.ENABLE_KEY==0||binding<0)one=false;else one=hxd.Key.isDown(binding);
                        var two:Bool;if(!one){var binding=controller.get_bindings().secondary[down]; if(controller.mode&tool.Controller.ENABLE_KEY==0||binding<0)two=false;else two=hxd.Key.isDown(binding);}else two=true;
                        var three:Bool;if(!two){var binding=controller.get_bindings().third[down]; if(controller.mode&tool.Controller.ENABLE_KEY==0||binding<0)three=false;else three=hxd.Key.isDown(binding);}else three=true;
                        if(three||controller.padIsDown(controller.get_bindings().padA[down])||controller.padIsDown(controller.get_bindings().padB[down])||controller.padIsDown(controller.get_bindings().padC[down]))value3=1.*n3;else value3=0.;}}}
            flag = value3 < 0.0;
        } else {
            flag = false;
        }
        if (flag && !this.isHovering && !this.cd.has("wingsJump")) {
            (cast this.owner : en.Hero).removeAllAffects(61);
            (cast this.owner : en.Hero).dy = 1.0;
            this.owner._level.lAudio.playEvent(hxd.Res.sfx.active.active_feather_end, 0.66, null, null);
            return;
        }
        var isJumping: Bool = this.cd.has("wingsJump");
        if (this.owner.dy > 0.0 && this.owner.distToGroundCase() <= 2.0) {
            var cd2: tool.Cooldown = this.cd;
            cd2.unset("wingsJump");
            var jumpBB: tool.mainSkills.blackboards.JumpBlackBoard = (cast ((cast this.owner : en.Hero).mainSkillsManager.getBlackBoard(tool.mainSkills.blackboards.JumpBlackBoard)) : tool.mainSkills.blackboards.JumpBlackBoard);
            jumpBB.airJumps = 0;
            isJumping = false;
        }
        var flag2: Bool;
        if (this.isHovering) {
            var controller5: tool.Controller.ControllerAccess = (cast this.owner : en.Hero).controller;
            var n4: Int = (Main.ME.options.invertPlayerMovements ? -1 : 1);
            controller5.getMovementSticks(true);
            var value4:Float;{var up=12;var down=10;        var leftDeadZone5: Null<Float> = controller5.leftDeadZone;
                if(controller5.manualLock||controller5.parent.isLocked||controller5.parent.exclusiveId!=null&&controller5.parent.exclusiveId!=controller5.id||Sys.time()<controller5.parent.suspendTimer)value4=0.;else{
                    var controller=controller5.parent;var one:Bool;var binding=controller.get_bindings().primary[up]; if(controller.mode&tool.Controller.ENABLE_KEY==0||binding<0)one=false;else one=hxd.Key.isDown(binding);
                    var two:Bool;if(!one){var binding=controller.get_bindings().secondary[up]; if(controller.mode&tool.Controller.ENABLE_KEY==0||binding<0)two=false;else two=hxd.Key.isDown(binding);}else two=true;
                    var three:Bool;if(!two){var binding=controller.get_bindings().third[up]; if(controller.mode&tool.Controller.ENABLE_KEY==0||binding<0)three=false;else three=hxd.Key.isDown(binding);}else three=true;
                    if(three||controller.padIsDown(controller.get_bindings().padA[up])||controller.padIsDown(controller.get_bindings().padB[up])||controller.padIsDown(controller.get_bindings().padC[up]))value4=-1.*n4;else{
                        var controller=controller5.parent;var one:Bool;var binding=controller.get_bindings().primary[down]; if(controller.mode&tool.Controller.ENABLE_KEY==0||binding<0)one=false;else one=hxd.Key.isDown(binding);
                        var two:Bool;if(!one){var binding=controller.get_bindings().secondary[down]; if(controller.mode&tool.Controller.ENABLE_KEY==0||binding<0)two=false;else two=hxd.Key.isDown(binding);}else two=true;
                        var three:Bool;if(!two){var binding=controller.get_bindings().third[down]; if(controller.mode&tool.Controller.ENABLE_KEY==0||binding<0)three=false;else three=hxd.Key.isDown(binding);}else three=true;
                        if(three||controller.padIsDown(controller.get_bindings().padA[down])||controller.padIsDown(controller.get_bindings().padB[down])||controller.padIsDown(controller.get_bindings().padC[down]))value4=1.*n4;else value4=0.;}}}
            flag2 = !(value4 < 0.0);
        } else {
            flag2 = false;
        }
        var flag3: Bool;
        if (!flag2) {
            var controller6: tool.Controller.ControllerAccess = (cast this.owner : en.Hero).controller;
            var n5: Int = (Main.ME.options.invertPlayerMovements ? -1 : 1);
            controller6.getMovementSticks(true);
            var value5:Float;{var up=12;var down=10;        var leftDeadZone6: Null<Float> = controller6.leftDeadZone;
                if(controller6.manualLock||controller6.parent.isLocked||controller6.parent.exclusiveId!=null&&controller6.parent.exclusiveId!=controller6.id||Sys.time()<controller6.parent.suspendTimer)value5=0.;else{
                    var controller=controller6.parent;var one:Bool;var binding=controller.get_bindings().primary[up]; if(controller.mode&tool.Controller.ENABLE_KEY==0||binding<0)one=false;else one=hxd.Key.isDown(binding);
                    var two:Bool;if(!one){var binding=controller.get_bindings().secondary[up]; if(controller.mode&tool.Controller.ENABLE_KEY==0||binding<0)two=false;else two=hxd.Key.isDown(binding);}else two=true;
                    var three:Bool;if(!two){var binding=controller.get_bindings().third[up]; if(controller.mode&tool.Controller.ENABLE_KEY==0||binding<0)three=false;else three=hxd.Key.isDown(binding);}else three=true;
                    if(three||controller.padIsDown(controller.get_bindings().padA[up])||controller.padIsDown(controller.get_bindings().padB[up])||controller.padIsDown(controller.get_bindings().padC[up]))value5=-1.*n5;else{
                        var controller=controller6.parent;var one:Bool;var binding=controller.get_bindings().primary[down]; if(controller.mode&tool.Controller.ENABLE_KEY==0||binding<0)one=false;else one=hxd.Key.isDown(binding);
                        var two:Bool;if(!one){var binding=controller.get_bindings().secondary[down]; if(controller.mode&tool.Controller.ENABLE_KEY==0||binding<0)two=false;else two=hxd.Key.isDown(binding);}else two=true;
                        var three:Bool;if(!two){var binding=controller.get_bindings().third[down]; if(controller.mode&tool.Controller.ENABLE_KEY==0||binding<0)three=false;else three=hxd.Key.isDown(binding);}else three=true;
                        if(three||controller.padIsDown(controller.get_bindings().padA[down])||controller.padIsDown(controller.get_bindings().padB[down])||controller.padIsDown(controller.get_bindings().padC[down]))value5=1.*n5;else value5=0.;}}}
            flag3 = value5 > 0.0;
        } else {
            flag3 = true;
        }
        this.isHovering = flag3 || isJumping;
        var flag4: Bool;
        if (lastFrameNeutral) {
            var controller7: tool.Controller.ControllerAccess = (cast this.owner : en.Hero).controller;
            var n6: Int = (Main.ME.options.invertPlayerMovements ? -1 : 1);
            controller7.getMovementSticks(true);
            var value6:Float;{var up=12;var down=10;        var leftDeadZone7: Null<Float> = controller7.leftDeadZone;
                if(controller7.manualLock||controller7.parent.isLocked||controller7.parent.exclusiveId!=null&&controller7.parent.exclusiveId!=controller7.id||Sys.time()<controller7.parent.suspendTimer)value6=0.;else{
                    var controller=controller7.parent;var one:Bool;var binding=controller.get_bindings().primary[up]; if(controller.mode&tool.Controller.ENABLE_KEY==0||binding<0)one=false;else one=hxd.Key.isDown(binding);
                    var two:Bool;if(!one){var binding=controller.get_bindings().secondary[up]; if(controller.mode&tool.Controller.ENABLE_KEY==0||binding<0)two=false;else two=hxd.Key.isDown(binding);}else two=true;
                    var three:Bool;if(!two){var binding=controller.get_bindings().third[up]; if(controller.mode&tool.Controller.ENABLE_KEY==0||binding<0)three=false;else three=hxd.Key.isDown(binding);}else three=true;
                    if(three||controller.padIsDown(controller.get_bindings().padA[up])||controller.padIsDown(controller.get_bindings().padB[up])||controller.padIsDown(controller.get_bindings().padC[up]))value6=-1.*n6;else{
                        var controller=controller7.parent;var one:Bool;var binding=controller.get_bindings().primary[down]; if(controller.mode&tool.Controller.ENABLE_KEY==0||binding<0)one=false;else one=hxd.Key.isDown(binding);
                        var two:Bool;if(!one){var binding=controller.get_bindings().secondary[down]; if(controller.mode&tool.Controller.ENABLE_KEY==0||binding<0)two=false;else two=hxd.Key.isDown(binding);}else two=true;
                        var three:Bool;if(!two){var binding=controller.get_bindings().third[down]; if(controller.mode&tool.Controller.ENABLE_KEY==0||binding<0)three=false;else three=hxd.Key.isDown(binding);}else three=true;
                        if(three||controller.padIsDown(controller.get_bindings().padA[down])||controller.padIsDown(controller.get_bindings().padB[down])||controller.padIsDown(controller.get_bindings().padC[down]))value6=1.*n6;else value6=0.;}}}
            flag4 = value6 < 0.0;
        } else {
            flag4 = false;
        }
        if (flag4) {
            var cd3: tool.Cooldown = this.cd;
            cd3.setF("quickDown", 1.5 * this.cd.baseFps, false);
        }
        var levelMap: LevelMap = this.owner._level.map;
        var spotK: Int = 0;    var idx: Int = this.owner.cx + 1 + this.owner.cy * levelMap.wid;
        var flag5: Bool;
        if (idx >= levelMap.fastSpots.length) {
            flag5 = false;
        } else {
            var fastSpot: SpotFlags = levelMap.fastSpots[idx];
            if (fastSpot != null && (spotK > 31 ? fastSpot.high : fastSpot.low) & 1 << spotK != 0) { flag5 = true; } else { flag5 = false; }
        }
        var flag6: Bool;
        if (flag5) {
            var controller8: tool.Controller.ControllerAccess = (cast this.owner : en.Hero).controller;
            var n8: Int = (Main.ME.options.invertPlayerMovements ? -1 : 1);
            controller8.getMovementSticks(true);
            var value7:Float;{var up=12;var down=10;        var leftDeadZone8: Null<Float> = controller8.leftDeadZone;
                if(controller8.manualLock||controller8.parent.isLocked||controller8.parent.exclusiveId!=null&&controller8.parent.exclusiveId!=controller8.id||Sys.time()<controller8.parent.suspendTimer)value7=0.;else{
                    var controller=controller8.parent;var one:Bool;var binding=controller.get_bindings().primary[up]; if(controller.mode&tool.Controller.ENABLE_KEY==0||binding<0)one=false;else one=hxd.Key.isDown(binding);
                    var two:Bool;if(!one){var binding=controller.get_bindings().secondary[up]; if(controller.mode&tool.Controller.ENABLE_KEY==0||binding<0)two=false;else two=hxd.Key.isDown(binding);}else two=true;
                    var three:Bool;if(!two){var binding=controller.get_bindings().third[up]; if(controller.mode&tool.Controller.ENABLE_KEY==0||binding<0)three=false;else three=hxd.Key.isDown(binding);}else three=true;
                    if(three||controller.padIsDown(controller.get_bindings().padA[up])||controller.padIsDown(controller.get_bindings().padB[up])||controller.padIsDown(controller.get_bindings().padC[up]))value7=-1.*n8;else{
                        var controller=controller8.parent;var one:Bool;var binding=controller.get_bindings().primary[down]; if(controller.mode&tool.Controller.ENABLE_KEY==0||binding<0)one=false;else one=hxd.Key.isDown(binding);
                        var two:Bool;if(!one){var binding=controller.get_bindings().secondary[down]; if(controller.mode&tool.Controller.ENABLE_KEY==0||binding<0)two=false;else two=hxd.Key.isDown(binding);}else two=true;
                        var three:Bool;if(!two){var binding=controller.get_bindings().third[down]; if(controller.mode&tool.Controller.ENABLE_KEY==0||binding<0)three=false;else three=hxd.Key.isDown(binding);}else three=true;
                        if(three||controller.padIsDown(controller.get_bindings().padA[down])||controller.padIsDown(controller.get_bindings().padB[down])||controller.padIsDown(controller.get_bindings().padC[down]))value7=1.*n8;else value7=0.;}}}
            flag6 = value7 > 0.0;
        } else {
            flag6 = false;
        }
        if (flag6) {
            this.owner.setPosCase(this.owner.cx + 1, this.owner.cy, 0.5, this.owner.yr);
        }
        var levelMap2: LevelMap = this.owner._level.map;
        var spotK2: Int = 0;    var idx2: Int = this.owner.cx - 1 + this.owner.cy * levelMap2.wid;
        var flag7: Bool;
        if (idx2 >= levelMap2.fastSpots.length) {
            flag7 = false;
        } else {
            var fastSpot2: SpotFlags = levelMap2.fastSpots[idx2];
            if (fastSpot2 != null && (spotK2 > 31 ? fastSpot2.high : fastSpot2.low) & 1 << spotK2 != 0) { flag7 = true; } else { flag7 = false; }
        }
        var flag8: Bool;
        if (flag7) {
            var controller9: tool.Controller.ControllerAccess = (cast this.owner : en.Hero).controller;
            var n10: Int = (Main.ME.options.invertPlayerMovements ? -1 : 1);
            controller9.getMovementSticks(true);
            var value8:Float;{var up=12;var down=10;        var leftDeadZone9: Null<Float> = controller9.leftDeadZone;
                if(controller9.manualLock||controller9.parent.isLocked||controller9.parent.exclusiveId!=null&&controller9.parent.exclusiveId!=controller9.id||Sys.time()<controller9.parent.suspendTimer)value8=0.;else{
                    var controller=controller9.parent;var one:Bool;var binding=controller.get_bindings().primary[up]; if(controller.mode&tool.Controller.ENABLE_KEY==0||binding<0)one=false;else one=hxd.Key.isDown(binding);
                    var two:Bool;if(!one){var binding=controller.get_bindings().secondary[up]; if(controller.mode&tool.Controller.ENABLE_KEY==0||binding<0)two=false;else two=hxd.Key.isDown(binding);}else two=true;
                    var three:Bool;if(!two){var binding=controller.get_bindings().third[up]; if(controller.mode&tool.Controller.ENABLE_KEY==0||binding<0)three=false;else three=hxd.Key.isDown(binding);}else three=true;
                    if(three||controller.padIsDown(controller.get_bindings().padA[up])||controller.padIsDown(controller.get_bindings().padB[up])||controller.padIsDown(controller.get_bindings().padC[up]))value8=-1.*n10;else{
                        var controller=controller9.parent;var one:Bool;var binding=controller.get_bindings().primary[down]; if(controller.mode&tool.Controller.ENABLE_KEY==0||binding<0)one=false;else one=hxd.Key.isDown(binding);
                        var two:Bool;if(!one){var binding=controller.get_bindings().secondary[down]; if(controller.mode&tool.Controller.ENABLE_KEY==0||binding<0)two=false;else two=hxd.Key.isDown(binding);}else two=true;
                        var three:Bool;if(!two){var binding=controller.get_bindings().third[down]; if(controller.mode&tool.Controller.ENABLE_KEY==0||binding<0)three=false;else three=hxd.Key.isDown(binding);}else three=true;
                        if(three||controller.padIsDown(controller.get_bindings().padA[down])||controller.padIsDown(controller.get_bindings().padB[down])||controller.padIsDown(controller.get_bindings().padC[down]))value8=1.*n10;else value8=0.;}}}
            flag8 = value8 > 0.0;
        } else {
            flag8 = false;
        }
        if (flag8) {
            this.owner.setPosCase(this.owner.cx - 1, this.owner.cy, 0.5, this.owner.yr);
        }
        var levelMap3: LevelMap = this.owner._level.map;
        var spotK3: Int = 0;    var cellIdx: Int = this.owner.cx + this.owner.cy * levelMap3.wid;
        var flag9: Bool;
        if (cellIdx >= levelMap3.fastSpots.length) {
            flag9 = false;
        } else {
            var fastSpot3: SpotFlags = levelMap3.fastSpots[cellIdx];
            if (fastSpot3 != null && (spotK3 > 31 ? fastSpot3.high : fastSpot3.low) & 1 << spotK3 != 0) { flag9 = true; } else { flag9 = false; }
        }
        var flag10: Bool;
        if (flag9) {
            var controller10: tool.Controller.ControllerAccess = (cast this.owner : en.Hero).controller;
            var n12: Int = (Main.ME.options.invertPlayerMovements ? -1 : 1);
            controller10.getMovementSticks(true);
            var value9:Float;{var up=12;var down=10;        var leftDeadZone10: Null<Float> = controller10.leftDeadZone;
                if(controller10.manualLock||controller10.parent.isLocked||controller10.parent.exclusiveId!=null&&controller10.parent.exclusiveId!=controller10.id||Sys.time()<controller10.parent.suspendTimer)value9=0.;else{
                    var controller=controller10.parent;var one:Bool;var binding=controller.get_bindings().primary[up]; if(controller.mode&tool.Controller.ENABLE_KEY==0||binding<0)one=false;else one=hxd.Key.isDown(binding);
                    var two:Bool;if(!one){var binding=controller.get_bindings().secondary[up]; if(controller.mode&tool.Controller.ENABLE_KEY==0||binding<0)two=false;else two=hxd.Key.isDown(binding);}else two=true;
                    var three:Bool;if(!two){var binding=controller.get_bindings().third[up]; if(controller.mode&tool.Controller.ENABLE_KEY==0||binding<0)three=false;else three=hxd.Key.isDown(binding);}else three=true;
                    if(three||controller.padIsDown(controller.get_bindings().padA[up])||controller.padIsDown(controller.get_bindings().padB[up])||controller.padIsDown(controller.get_bindings().padC[up]))value9=-1.*n12;else{
                        var controller=controller10.parent;var one:Bool;var binding=controller.get_bindings().primary[down]; if(controller.mode&tool.Controller.ENABLE_KEY==0||binding<0)one=false;else one=hxd.Key.isDown(binding);
                        var two:Bool;if(!one){var binding=controller.get_bindings().secondary[down]; if(controller.mode&tool.Controller.ENABLE_KEY==0||binding<0)two=false;else two=hxd.Key.isDown(binding);}else two=true;
                        var three:Bool;if(!two){var binding=controller.get_bindings().third[down]; if(controller.mode&tool.Controller.ENABLE_KEY==0||binding<0)three=false;else three=hxd.Key.isDown(binding);}else three=true;
                        if(three||controller.padIsDown(controller.get_bindings().padA[down])||controller.padIsDown(controller.get_bindings().padB[down])||controller.padIsDown(controller.get_bindings().padC[down]))value9=1.*n12;else value9=0.;}}}
            flag10 = !(value9 < 0.0);
        } else {
            flag10 = false;
        }
        if (flag10) {
            this.targetCy = this.owner.cy;
            var controller11: tool.Controller.ControllerAccess = (cast this.owner : en.Hero).controller;
            var n13: Int = (Main.ME.options.invertPlayerMovements ? -1 : 1);
            controller11.getMovementSticks(true);
            var value10:Float;{var up=12;var down=10;        var leftDeadZone11: Null<Float> = controller11.leftDeadZone;
                if(controller11.manualLock||controller11.parent.isLocked||controller11.parent.exclusiveId!=null&&controller11.parent.exclusiveId!=controller11.id||Sys.time()<controller11.parent.suspendTimer)value10=0.;else{
                    var controller=controller11.parent;var one:Bool;var binding=controller.get_bindings().primary[up]; if(controller.mode&tool.Controller.ENABLE_KEY==0||binding<0)one=false;else one=hxd.Key.isDown(binding);
                    var two:Bool;if(!one){var binding=controller.get_bindings().secondary[up]; if(controller.mode&tool.Controller.ENABLE_KEY==0||binding<0)two=false;else two=hxd.Key.isDown(binding);}else two=true;
                    var three:Bool;if(!two){var binding=controller.get_bindings().third[up]; if(controller.mode&tool.Controller.ENABLE_KEY==0||binding<0)three=false;else three=hxd.Key.isDown(binding);}else three=true;
                    if(three||controller.padIsDown(controller.get_bindings().padA[up])||controller.padIsDown(controller.get_bindings().padB[up])||controller.padIsDown(controller.get_bindings().padC[up]))value10=-1.*n13;else{
                        var controller=controller11.parent;var one:Bool;var binding=controller.get_bindings().primary[down]; if(controller.mode&tool.Controller.ENABLE_KEY==0||binding<0)one=false;else one=hxd.Key.isDown(binding);
                        var two:Bool;if(!one){var binding=controller.get_bindings().secondary[down]; if(controller.mode&tool.Controller.ENABLE_KEY==0||binding<0)two=false;else two=hxd.Key.isDown(binding);}else two=true;
                        var three:Bool;if(!two){var binding=controller.get_bindings().third[down]; if(controller.mode&tool.Controller.ENABLE_KEY==0||binding<0)three=false;else three=hxd.Key.isDown(binding);}else three=true;
                        if(three||controller.padIsDown(controller.get_bindings().padA[down])||controller.padIsDown(controller.get_bindings().padB[down])||controller.padIsDown(controller.get_bindings().padC[down]))value10=1.*n13;else value10=0.;}}}
            if (value10 > 0.0) {
                while (true) {
                    var owner2: Entity = this.owner;
                    var levelMap: LevelMap = owner2._level.map;
                    var spotK4: Int = 0;                var owner3: Entity = this.owner;
                    var ownerCx: Int = owner3.cx;
                    var cellIdx: Int = ownerCx + this.targetCy * levelMap.wid;
                    var flag11: Bool;
                    if (cellIdx >= levelMap.fastSpots.length) {
                        flag11 = false;
                    } else {
                        var fastSpot4: SpotFlags = levelMap.fastSpots[cellIdx];
                        if (fastSpot4 != null && (spotK4 > 31 ? fastSpot4.high : fastSpot4.low) & 1 << spotK4 != 0) { flag11 = true; } else { flag11 = false; }
                    }
                    if (!flag11) {
                        break;
                    }
                    this.targetCy--;
                }
            }
        } else {
            var hoverHeight: Int = (this.isHovering ? 3 : -1);
            this.targetCy = this.owner._level.map.getGroundY(this.owner.cx, this.owner.cy) - hoverHeight;
            var n15: Int = this.owner._level.map.getCeilY(this.owner.cx, this.owner.cy, isJumping, null) + 2;
            var targetCy: Int = this.targetCy;
            this.targetCy = (((targetCy < n15 ? n15 : targetCy)) : Int);
        }
        var owner: Entity;
        if (!isJumping) {
            if (this.owner.affects[11].length > 0) {
                owner = this.owner;
                owner.dy += this.owner.gravity * (this.owner.affects[11].length > 0 ? 2.4 : 1.5);
            } else {
                var owner4: Entity = this.owner;
                var value11: Float = this.targetCy * 24 - (owner4.cy + owner4.yr) * 24.0;
                var itemData: Rows.ItemRow2;
                if (this.item == null) {
                    itemData = null;
                } else {
                    var item3: tool.InventItem = this.item;
                    itemData = (cast item3.getItemData());
                }
                var value12: Float = value11 / cast(itemData.props.limit, Float);
                var heightDiff: Float = (value12 < -1.0 ? -1.0 : (value12 > 1.0 ? 1.0 : value12));
                var heightDiff2: Float = (heightDiff < 0.0 ? -heightDiff : heightDiff);
                var itemData2: Rows.ItemRow2;
                if (this.item == null) {
                    itemData2 = null;
                } else {
                    var item4: tool.InventItem = this.item;
                    itemData2 = (cast item4.getItemData());
                }
                if (cast(itemData2.props.size, Float) < heightDiff2) {
                    var itemData3: Rows.ItemRow2;
                    if (this.item == null) {
                        itemData3 = null;
                    } else {
                        var item5: tool.InventItem = this.item;
                        itemData3 = (cast item5.getItemData());
                    }
                    var props: Rows.ItemRowProps;
                    props = itemData3.props;
                }
                this.owner.dy = heightDiff;
                if (this.owner.dy <= 0.0) {
                    var cd4: tool.Cooldown = this.cd;
                    cd4.unset("quickDown");
                }
                if (this.targetCy > this.owner.cy && !this.cd.has("quickDown")) {
                    var owner5: Entity = this.owner;
                    owner5.dy *= 0.33;
                }
            }
        } else {
            owner = this.owner;
            owner.dy += this.owner.gravity * (this.owner.affects[11].length > 0 ? 2.4 : 1.5);
        }
        var dodgeSkill: tool.mainSkills.Dodge = (cast ((cast this.owner : en.Hero).mainSkillsManager.getEnabledMainSkill(tool.mainSkills.Dodge)) : tool.mainSkills.Dodge);
        var flag12: Bool;
        if (dodgeSkill != null && dodgeSkill.isActive()) {
            var toolCdInst: tool.Cooldown.ToolCdInst = dodgeSkill.cd.fastCheck.get(dodgeSkill.cd.key("active"));
            flag12 = (((toolCdInst == null ? 0.0 : toolCdInst.frames)) : Float) / dodgeSkill.cd.baseFps > 0.25;
        } else {
            flag12 = false;
        }
        if (flag12) {
            this.owner.dy = 0.0;
            var owner6: Entity = this.owner;
            var bdx: Float = owner6.bdx;
            var ownerDir: Int = this.owner.dir;
            var itemData4: Rows.ItemRow2;
            if (this.item == null) {
                itemData4 = null;
            } else {
                var item6: tool.InventItem = this.item;
                itemData4 = (cast item6.getItemData());
            }
            var value13: Float = ownerDir * cast(itemData4.props.speed2, Float);
            var value14: Float = 0.5 * (1.0 - dodgeSkill.cd._getRatio(dodgeSkill.cd.key("active")));
            owner6.bdx = bdx + value13 * (value14 < 1.0 ? 1.0 : value14);
        }
        var cd5: tool.Cooldown = this.cd;
        var cd6: tool.Cooldown = this.cd;
        var itemData5: Rows.ItemRow2;
        if (this.item == null) {
            itemData5 = null;
        } else {
            var item7: tool.InventItem = this.item;
            itemData5 = (cast item7.getItemData());
        }
        var frames: Float = cast(itemData5.props.effectCD, Float) * cd6.baseFps;
        var flag13: Bool;
        if (cd5.has("shoot")) {
            flag13 = true;
        } else {
            cd5.setF("shoot", frames, false);
            flag13 = false;
        }
        if (!flag13) {
            this.shootGround();
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        if (this.owner.affects[61].length > 0) {
            var cd2: tool.Cooldown = this.cd;
            var frames: Float = 0.06 * this.cd.baseFps;
            var flag: Bool;
            if (cd2.has("fx")) {
                flag = true;
            } else {
                var value2: Float;
                cd2.setF("fx", frames, false);
                flag = false;
            }
            if (!flag) {
                this.owner._level.fx.wings(this.owner, 8417483);
            }
            var flag2: Bool;
            if (this.owner.affects[3].length > 0) {
                var cd3: tool.Cooldown;
                cd3 = this.cd;
                var frames: Float;
                frames = 0.1 * this.cd.baseFps;
                var flag3: Bool;
                if (cd3.has("wingsDodgeFx")) {
                    flag3 = true;
                } else {
                    var value4: Float;
                    cd3.setF("wingsDodgeFx", frames, false);
                    flag3 = false;
                }
                flag2 = !flag3;
            } else {
                flag2 = false;
            }
            if (flag2) {
                this.owner._level.fx.wingsDodge(this.owner, 8417483);
            }
        } else {
            var cd4: tool.Cooldown = this.cd;
            var frames: Float = 0.12 * this.cd.baseFps;
            var flag4: Bool;
            if (cd4.has("fx")) {
                flag4 = true;
            } else {
                var value6: Float;
                cd4.setF("fx", frames, false);
                flag4 = false;
            }
            if (!flag4 && this.owner.distToGroundCase() <= 4.0) {
                var groundY: Int;
                groundY = (this.owner._level.map.getGroundY(this.owner.cx, this.owner.cy) + 1) * 24;
                var owner4: Entity;
                owner4 = this.owner;
                var owner2: Entity;
                owner2 = this.owner;
                var owner3: Entity;
                owner3 = this.owner;
                this.owner._level.fx.lightningBoltWhip((owner4.cx + owner4.xr) * 24.0, (owner2.cy + owner2.yr) * 24.0 - owner2.hei * 0.5, (owner3.cx + owner3.xr) * 24.0 + Math.random() * 30.0 * (Std.random(2) * 2 - 1), groundY, Math.random() * 5.0, 8158428, 16770905, true);
            }
        }
    }

    public override function onDispose(): Void {
        super.onDispose();
        var heroSignals: tool.signals.HeroSignals = (cast this.owner : en.Hero).heroSignals;
        heroSignals.cleanSignal.remove(this.destroy);
        heroSignals.startHoldPullSignal.remove(this.destroy);
        heroSignals.startClimbingSignal.remove(this.onOwnerStartClimbing);
        heroSignals.jumpSignal.remove(this.onOwnerJump);
        heroSignals.touchGroundSignal.remove(this.onOwnerTouchGround);
        heroSignals.landSignal.remove(this.onOwnerLand);
        heroSignals.attackDealtSignal.remove(this.onOwnerAttackDealt);
        heroSignals.diveAttackLandSignal.remove(this.onOwnerDiveAttackLand);
    }
}
