// This file has been completely decompiled.
package pow;

import level.LevelMap;
import libs.misc.Bresenham;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.AnimManager.AnimInstance;

class Shockwave extends Power {
    public function new(owner: Entity, i: tool.InventItem) {
        super(owner, i);
        var itemData: Rows.ItemRow2;
        if (this.item == null) {
            itemData = null;
        } else {
            var item3: tool.InventItem = this.item;
            itemData = (cast item3.getItemData());
        }
        if (cast(itemData.props.effectCharge, Float) > 0.0) {
            var play: AnimManager = owner.spr.get_anim().play("headPopStart", null, null);
            var itemData2: Rows.ItemRow2;
            if (this.item == null) {
                itemData2 = null;
            } else {
                var item4: tool.InventItem;
                item4 = this.item;
                itemData2 = (cast item4.getItemData());
            }
            if (!play.destroyed && play.stack.length > 0) {
                var stack: AnimInstance;
                stack = play.stack[play.stack.length - 1];
                var propsSpeed: Null<Float>;
                propsSpeed = itemData2.props.speed;
                stack.speed = cast(propsSpeed, Float);
            }
        }
        var owner2: en.Hero = (cast this.owner : en.Hero);
        var itemData3: Rows.ItemRow2;
        if (this.item == null) {
            itemData3 = null;
        } else {
            var item5: tool.InventItem = this.item;
            itemData3 = (cast item5.getItemData());
        }
        owner2.lockControlsS(cast(itemData3.props.lock, Float));
        (cast this.owner : en.Hero).airControl();
        var itemData4: Rows.ItemRow2;
        if (this.item == null) {
            itemData4 = null;
        } else {
            var item6: tool.InventItem = this.item;
            itemData4 = (cast item6.getItemData());
        }
        super.setDurationS(cast(itemData4.props.effectCharge, Float));
    }

    public override function onEnd(): Void {
        super.onEnd();
        Boot.ME.slowMo(0.25, 0.8, null, null);
        this.owner._level.fx.customMask(5417449, 0.35, 0.04, 0.1, 0.15000000000000002, null);
        var fx3: Fx = this.owner._level.fx;
        var owner7: Entity = this.owner;
        var ownerX: Float = (owner7.cx + owner7.xr) * 24.0;
        var owner2: Entity = this.owner;
        var ownerCenterY: Float = (owner2.cy + owner2.yr) * 24.0 - owner2.hei * 0.5;
        var itemData: Rows.ItemRow2;
        if (this.item == null) {
            itemData = null;
        } else {
            var item3: tool.InventItem = this.item;
            itemData = (cast item3.getItemData());
        }
        fx3.dispShockWave(ownerX, ownerCenterY, cast(itemData.props.distance, Float) * 24.0, null, null);
        var fx2: Fx = this.owner._level.fx;
        var owner8: Entity = this.owner;
        var ownerX2: Float = (owner8.cx + owner8.xr) * 24.0;
        var owner3: Entity = this.owner;
        var ownerCenterY2: Float = (owner3.cy + owner3.yr) * 24.0 - owner3.hei * 0.5;
        var itemData2: Rows.ItemRow2;
        if (this.item == null) {
            itemData2 = null;
        } else {
            var item4: tool.InventItem = this.item;
            itemData2 = (cast item4.getItemData());
        }
        fx2.shockwave(ownerX2, ownerCenterY2, cast(itemData2.props.distance, Float) * 24.0);
        var ownerCx: Int = this.owner.cx;
        var ownerCy: Int = this.owner.cy;
        var itemData3: Rows.ItemRow2;
        if (this.item == null) {
            itemData3 = null;
        } else {
            var item5: tool.InventItem = this.item;
            itemData3 = (cast item5.getItemData());
        }
        Bresenham.iterateDisc(ownerCx, ownerCy, Std.int(cast(itemData3.props.distance, Float)), function(x: Int, y: Int) {
            var levelMap: LevelMap = this.owner._level.map;
            var flag: Bool;
            if (levelMap.hasColl(x, y + 1)) {
                var levelMap: LevelMap = this.owner._level.map;
                flag = !(levelMap.hasColl(x, y));
            } else {
                flag = false;
            }
            if (flag) {
                this.owner._level.fx.shockwaveGroundSmoke((x + 0.5) * 24.0, (y + 1) * 24, (x < this.owner.cx ? -1 : 1));
            }
        });
        var owner9: Entity = this.owner;
        var e: tool.Team.TeamIterator;
        if (owner9._team == null) {
            e = null;
        } else {
            var team: tool.Team = owner9._team;
            e = team.opponentsIterator.reset(team);
        }
        var ang: Float;
        var atk: tool.atk.AttackData;
        while (e.hasNext()) {
            var e: Entity = e.next();
            var isSuccess: Bool;
            if (e.life > 0 && !e.destroyed && e.canBeHitBy(this.owner)) {
                var owner5: Entity = this.owner;
                var dist: Float;
                if (e == null) {
                    dist = 99999.0;
                } else {
                    var distSq: Float;
                    if (e == null) {
                        distSq = 99999.0;
                    } else {
                        var half = 0.020833333333333332;
                        var dx = owner5.cx + owner5.xr - (e.cx + e.xr);
                        var dy = owner5.cy + owner5.yr - half * owner5.hei - (e.cy + e.yr - half * e.hei);
                        distSq = dx * dx + dy * dy;
                    }
                    dist = Math.sqrt(distSq);
                }
                var itemData4: Rows.ItemRow2;
                if (this.item == null) {
                    itemData4 = null;
                } else {
                    var item6: tool.InventItem = this.item;
                    itemData4 = (cast item6.getItemData());
                }
                isSuccess = dist <= cast(itemData4.props.distance, Float);
            } else {
                isSuccess = false;
            }
            var tr0_var361_2: Bool;
            if (isSuccess) {
                var levelMap: LevelMap = this.owner._level.map;
                var e11Cx3: Int = e.cx;
                var e11Cy3: Int = e.cy;
                if (e11Cx3 >= 0 && e11Cx3 < levelMap.wid && e11Cy3 >= 0 && e11Cy3 < levelMap.hei) {
                    isSuccess = levelMap.collisions[e11Cx3 + e11Cy3 * levelMap.wid] & 1 != 0;
                } else {
                    isSuccess = true;
                }
                if (!isSuccess) {
                    var owner11: Entity = this.owner;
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
                    var tr0_rtOwner0:Entity = owner11;
                    var hasColl: Bool;
                    if (Std.is(e, en.inter.Door) || Std.is(e, en.active.EtheralDoorSocle)) {
                        if (owner11._level == null) {
                            levelMap = null;
                        } else {
                            levelMap = owner11._level.map;
                        }
                        var tr0_eCx: Int = e.cx;
                        var tr0_eCy: Int = e.cy;
                        hasColl = levelMap.hasColl(tr0_eCx, tr0_eCy);
                    } else {
                        hasColl = false;
                    }
                    if (hasColl) {
                        tr0_var361_2 = owner11.sightCheckCase(e.cx - 1, e.cy, (null : Null<Int>)) || owner11.sightCheckCase(e.cx + 1, e.cy, (null : Null<Int>));
                    } else {
                        var ownerCx: Int = Std.int((owner11.cx + owner11.xr) * 24.0 / 24.0);
                        var ownerCenterCy: Int = Std.int(((owner11.cy + owner11.yr) * 24.0 - owner11.hei * 0.5) / 24.0);
                        var eCx: Int = Std.int((e.cx + e.xr) * 24.0 / 24.0);
                        var eCenterCy: Int = Std.int(((e.cy + e.yr) * 24.0 - e.hei * 0.5) / 24.0);
                        if (tr0_rtLimit0 != null) {
                            var tr0_var127: Int = ownerCx;
                            var tr0_var29: Int = ownerCenterCy;
                            var tr0_var30: Int = eCx;
                            var tr0_var31: Int = eCenterCy;
                            if ((owner11 : Entity)._level == null) {
                                levelMap2 = null;
                            } else {
                                levelMap2 = (owner11 : Entity)._level.map;
                            }
                            var tr0_var37: Bool;
                            if (!(ownerCx >= 0 && ownerCx < levelMap2.wid && ownerCenterCy >= 0 && ownerCenterCy < levelMap2.hei) || levelMap2.hasColl(ownerCx, ownerCenterCy) && levelMap2.collisions[ownerCx + ownerCenterCy * levelMap2.wid] & 4 == 0) {
                                if (tr0_rtFlag0) {
                                    if ((owner11 : Entity)._level == null) {
                                        levelMap3 = null;
                                    } else {
                                        levelMap3 = (owner11 : Entity)._level.map;
                                    }
                                    if (ownerCx >= 0 && ownerCx < levelMap3.wid && ownerCenterCy >= 0 && ownerCenterCy < levelMap3.hei) {
                                        if (levelMap3.collisions[ownerCx + ownerCenterCy * levelMap3.wid] & 8 != 0) {
                                            if (levelMap3.hasColl(ownerCx, ownerCenterCy + 1)) {
                                                var tr0_rtIndex = ownerCenterCy - 1;
                                                tr0_var37 = ownerCx >= 0 && ownerCx < levelMap3.wid && tr0_rtIndex >= 0 && tr0_rtIndex < levelMap3.hei && levelMap3.collisions[ownerCx + (tr0_rtIndex) * levelMap3.wid] & 512 != 0;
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
                                if ((owner11 : Entity)._level == null) {
                                    levelMap4 = null;
                                } else {
                                    levelMap4 = (owner11 : Entity)._level.map;
                                }
                                var tr0_var217: Int = cast(tr0_rtLimit0, Int);
                                var cellIdx: Int = ownerCx + ownerCenterCy * levelMap4.wid;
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
                                if ((owner11 : Entity)._level == null) {
                                    levelMap5 = null;
                                } else {
                                    levelMap5 = (owner11 : Entity)._level.map;
                                }
                                var tr0_var44: Bool;
                                if (!(eCx >= 0 && eCx < levelMap5.wid && eCenterCy >= 0 && eCenterCy < levelMap5.hei) || levelMap5.hasColl(eCx, eCenterCy) && levelMap5.collisions[eCx + eCenterCy * levelMap5.wid] & 4 == 0) {
                                    if (tr0_rtFlag0) {
                                        if ((owner11 : Entity)._level == null) {
                                            levelMap6 = null;
                                        } else {
                                            levelMap6 = (owner11 : Entity)._level.map;
                                        }
                                        if (eCx >= 0 && eCx < levelMap6.wid && eCenterCy >= 0 && eCenterCy < levelMap6.hei) {
                                            if (levelMap6.collisions[eCx + eCenterCy * levelMap6.wid] & 8 != 0) {
                                                if (levelMap6.hasColl(eCx, eCenterCy + 1)) {
                                                    var tr0_rtIndex = eCenterCy - 1;
                                                    tr0_var44 = eCx >= 0 && eCx < levelMap6.wid && tr0_rtIndex >= 0 && tr0_rtIndex < levelMap6.hei && levelMap6.collisions[eCx + (tr0_rtIndex) * levelMap6.wid] & 512 != 0;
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
                                    if ((owner11 : Entity)._level == null) {
                                        levelMap7 = null;
                                    } else {
                                        levelMap7 = (owner11 : Entity)._level.map;
                                    }
                                    var tr0_var324: Int = cast(tr0_rtLimit0, Int);
                                    var cellIdx: Int = eCx + eCenterCy * levelMap7.wid;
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
                                var diff: Int = eCenterCy - ownerCenterCy;
                                var diff2: Int = eCx - ownerCx;
                                var absDiff: Int = (diff < 0 ? -diff : diff);
                                var absDiff2: Int = (diff2 < 0 ? -diff2 : diff2);
                                var tr0_var350: Bool = absDiff > absDiff2;
                                if (tr0_var350) {
                                    tr0_var127 = ownerCenterCy;
                                    tr0_var29 = ownerCx;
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
                            var tr0_var598: Int = ownerCx;
                            var tr0_var599: Int = ownerCenterCy;
                            var tr0_var600: Int = eCx;
                            var tr0_var601: Int = eCenterCy;
                            var tr0_var61: ((Int, Int) -> Bool) = (tr0_rtFlag0 ? owner11.isPositionEmptyWithoutOneWay : owner11.isPositionEmpty);
                            if (!(tr0_var61(ownerCx, ownerCenterCy) && tr0_var61(eCx, eCenterCy))) {
                                tr0_var361_2 = false;
                            } else {
                                var diff: Int = eCenterCy - ownerCenterCy;
                                var diff2: Int = eCx - ownerCx;
                                var absDiff: Int = (diff < 0 ? -diff : diff);
                                var absDiff2: Int = (diff2 < 0 ? -diff2 : diff2);
                                var tr0_var611: Bool = absDiff > absDiff2;
                                if (tr0_var611) {
                                    tr0_var598 = ownerCenterCy;
                                    tr0_var599 = ownerCx;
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
                } else {
                    isSuccess = true;
                    tr0_var361_2 = isSuccess;
                }
            } else {
                isSuccess = false;
                tr0_var361_2 = isSuccess;
            }
            if (tr0_var361_2) {
                var owner12: Entity = this.owner;
                var item7: tool.InventItem = this.item;
                var itemData5: Rows.ItemRow2;
                if (this.item == null) {
                    itemData5 = null;
                } else {
                    var item8: tool.InventItem = this.item;
                    itemData5 = (cast item8.getItemData());
                }
                var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroItem(owner12, item7, itemData5.props.power);
                a.addTag(14);
                tool.atk.AttackUtils.hit(a, e);
                isSuccess = a.isSuccess();
                if (isSuccess) {
                    e.setAffectS(17, 5.0);
                    var itemData6: Rows.ItemRow2;
                    if (this.item == null) {
                        itemData6 = null;
                    } else {
                        var item9: tool.InventItem = this.item;
                        itemData6 = (cast item9.getItemData());
                    }
                    e.setAffectS(8, cast(itemData6.props.duration, Float) * e.getDiminishingFactor(22, 3, 10, null));
                    var itemData7: Rows.ItemRow2;
                    if (this.item == null) {
                        itemData7 = null;
                    } else {
                        var item10: tool.InventItem = this.item;
                        itemData7 = (cast item10.getItemData());
                    }
                    var propsPower2: Dynamic = itemData7.props.power2;
                    var trR0_var2: libs.Rand = null;
                    var trR0_var3: Bool = false;
                    var propsPower: Float;
                    if (propsPower2 == null) {
                        propsPower = 0.0;
                    } else {
                        var trR0_typeof2: Type.ValueType = Type.typeof(propsPower2);
                        switch (trR0_typeof2) {
                            case TInt, TFloat:
                                propsPower = cast(propsPower2, Float);
                            case TBool:
                                propsPower = (cast(propsPower2, Bool) == true ? 1.0 : 0.0);
                            case TClass(Array):
                                var trR0_var15: Array<Float> = propsPower2;
                                if (trR0_var15.length == 1) {
                                    if (trR0_var3 || Cdb.NO_RANDOM) {
                                        propsPower = trR0_var15[0];
                                    } else {
                                        var trR0_var41: Float = trR0_var15[0];
                                        var trR0_var19: Float;
                                        if (trR0_var2 == null) {
                                            trR0_var19 = 0.9 + Math.random() * 0.20000000000000007;
                                        } else {
                                            var trR0_var51: Float = (trR0_var2.seed * 16807.0) % 2147483647.0;
                                            trR0_var2.seed = trR0_var51;
                                            trR0_var19 = 0.9 + ((Std.int(trR0_var51) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                        }
                                        var trR0_var63: Float = trR0_var41 * trR0_var19;
                                        propsPower = (Type.typeof(trR0_var15[0]) == Type.ValueType.TInt ? Std.int((trR0_var63 > 0.0 ? trR0_var63 + 0.5 : (trR0_var63 < 0.0 ? trR0_var63 - 0.5 : 0.0))) : trR0_var63);
                                    }
                                } else {
                                    if (trR0_var3) {
                                        propsPower = (trR0_var15[0] + trR0_var15[1]) * 0.5;
                                    } else {
                                        if (trR0_var2 == null) {
                                            var trR0_var94: Float = trR0_var15[0];
                                            var trR0_var100: Float = trR0_var15[1];
                                            propsPower = trR0_var94 + Math.random() * (trR0_var100 - trR0_var94);
                                        } else {
                                            var trR0_var110: Float = trR0_var15[0];
                                            var trR0_var118: Float = (trR0_var2.seed * 16807.0) % 2147483647.0;
                                            trR0_var2.seed = trR0_var118;
                                            propsPower = trR0_var110 + ((Std.int(trR0_var118) & 1073741823) : Int) % 10007 / 10007.0 * (trR0_var15[1] - trR0_var110);
                                        }
                                    }
                                }
                            case TClass(String):
                                propsPower = cast(Std.parseInt("0x" + (propsPower2 == null ? null : Std.string(propsPower2)).substr(1, 999)), Int);
                            default:
                                propsPower = 0.0;
                        }
                    }
                    e.setAffectS(104, 0.66, Const.scaleHeroValueToTier(propsPower, this.tier) * (1.0 + this.item.getDamageBonus()), null);
                    if (a.hasAffix("SuperBump")) {
                        var owner13: Entity = this.owner;
                        var dir = e == null ? owner13.dir : ((owner13.cx + owner13.xr) * 24.0 > (e.cx + e.xr) * 24.0 ? -1 : 1);
                        var itemData8: Rows.ItemRow2;
                        if (this.item == null) {
                            itemData8 = null;
                        } else {
                            var item12: tool.InventItem = this.item;
                            itemData8 = (cast item12.getItemData());
                        }
                        var value7: Float = dir * cast(itemData8.props.bump, Float);
                        var dataAffix: cdb.Types.IndexId<Dynamic, Dynamic> = Data.affix;
                        var get2: Dynamic = dataAffix.byId.get("SuperBump");
                        var affix: Rows.AffixRow;
                        affix = get2;
                        var value8: Float = value7 * cast(affix.props.multiplier, Float) * 1.3;
                        var negRand: Float = -(0.2 + Math.random() * 0.2);
                        var dataAffix2: cdb.Types.IndexId<Dynamic, Dynamic> = Data.affix;
                        var get3: Dynamic = dataAffix2.byId.get("SuperBump");
                        var affix2: Rows.AffixRow;
                        affix2 = get3;
                        e.bump(value8, negRand * cast(affix2.props.radius, Float) * 1.1, null);
                    } else {
                        var owner14: Entity = this.owner;
                        var dir2 = e == null ? owner14.dir : ((owner14.cx + owner14.xr) * 24.0 > (e.cx + e.xr) * 24.0 ? -1 : 1);
                        var itemData9: Rows.ItemRow2;
                        if (this.item == null) {
                            itemData9 = null;
                        } else {
                            var item13: tool.InventItem = this.item;
                            itemData9 = (cast item13.getItemData());
                        }
                        e.bump(dir2 * cast(itemData9.props.bump, Float), -(0.2 + Math.random() * 0.2), null);
                    }
                } else {
                    var owner15: Entity = this.owner;
                    e.bump((e == null ? owner15.dir : ((owner15.cx + owner15.xr) * 24.0 > (e.cx + e.xr) * 24.0 ? -1 : 1)) * 0.1, 0.0, null);
                }
            }
        }
        var isSuccess: Bool;
        if (this.owner._level != null) {
            var gen: Null<Int> = null;
            var loot: Null<Int> = null;
            var n: Null<Int> = 5;
            var meta: Null<Int> = null;
            var visual: Null<Int> = null;
            var infosFlagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; } = this.owner._level.map.infos.flagsProps;
            if (gen != null) {
                isSuccess = infosFlagsProps.genFlags & 1 << cast(gen, Int) != 0;
            } else {
                if (loot != null) {
                    isSuccess = infosFlagsProps.lootFlags & 1 << cast(loot, Int) != 0;
                } else {
                    if (n != null) {
                        isSuccess = infosFlagsProps.gameplayFlags & 1 << cast(n, Int) != 0;
                    } else {
                        if (meta != null) {
                            isSuccess = infosFlagsProps.metaFlags & 1 << cast(meta, Int) != 0;
                        } else {
                            if (visual != null) {
                                isSuccess = infosFlagsProps.visualFlags & 1 << cast(visual, Int) != 0;
                            } else {
                                isSuccess = true;
                            }
                        }
                    }
                }
            }
        } else {
            isSuccess = false;
        }
        if (isSuccess) {
            for (entity in this.owner._level.listCurrentQuadElements) {
                var owner4: Entity = this.owner;
                var dist: Float;
                if (entity == null) {
                    dist = 99999.0;
                } else {
                    var distSq: Float;
                    if (entity == null) {
                        distSq = 99999.0;
                    } else {
                        var half = 0.020833333333333332;
                        var dx = owner4.cx + owner4.xr - (entity.cx + entity.xr);
                        var dy = owner4.cy + owner4.yr - half * owner4.hei - (entity.cy + entity.yr - half * entity.hei);
                        distSq = dx * dx + dy * dy;
                    }
                    dist = Math.sqrt(distSq);
                }
                var itemData10: Rows.ItemRow2;
                if (this.item == null) {
                    itemData10 = null;
                } else {
                    var item14: tool.InventItem = this.item;
                    itemData10 = (cast item14.getItemData());
                }
                if (cast(itemData10.props.distance, Float) >= dist) {
                    var owner6: en.Hero = (cast this.owner : en.Hero);
                    var itemData11: Rows.ItemRow2;
                    if (this.item == null) {
                        itemData11 = null;
                    } else {
                        var item15: tool.InventItem = this.item;
                        itemData11 = (cast item15.getItemData());
                    }
                    tool.atk.AttackUtils.createFromHeroAndHit(owner6, itemData11.props.power, null, entity);
                }
            }
        }
        for (e in (cast this.owner._level.entitiesByClass.get(27931) : Array<en.Grenade>)) {
            if (e.life > 0 && !e.destroyed && e.canBeHitBy(this.owner) && this.owner.isOpponent(e)) {
                for (g in e.counter(this.item, this.tier, false)) {
                    var owner17: Entity = this.owner;
                    g.dx = (e == null ? owner17.dir : ((owner17.cx + owner17.xr) * 24.0 > (e.cx + e.xr) * 24.0 ? -1 : 1)) * (0.4 + Math.random() * 0.19999999999999996);
                }
            }
        }
        for (e in (cast this.owner._level.entitiesByClass.get(1428) : Array<en.Bullet>)) {
            var flag2: Bool;
            if (e.life > 0 && !e.destroyed && this.owner.isOpponent(e)) {
                var owner18: Entity = this.owner;
                var dist: Float;
                if (e == null) {
                    dist = 99999.0;
                } else {
                    var distSq: Float;
                    if (e == null) {
                        distSq = 99999.0;
                    } else {
                        var half = 0.020833333333333332;
                        var dx = owner18.cx + owner18.xr - (e.cx + e.xr);
                        var dy = owner18.cy + owner18.yr - half * owner18.hei - (e.cy + e.yr - half * e.hei);
                        distSq = dx * dx + dy * dy;
                    }
                    dist = Math.sqrt(distSq);
                }
                var itemData12: Rows.ItemRow2;
                if (this.item == null) {
                    itemData12 = null;
                } else {
                    var item17: tool.InventItem = this.item;
                    itemData12 = (cast item17.getItemData());
                }
                flag2 = dist <= cast(itemData12.props.distance, Float) * 1.5;
            } else {
                flag2 = false;
            }
            if (flag2 && !e.noCounterBullet) {
                var owner19: Entity = this.owner;
                if (e == null) {
                    ang = 0.0;
                } else {
                    ang = Math.atan2((e.cy + e.yr) * 24.0 - e.hei * 0.5 - ((owner19.cy + owner19.yr) * 24.0 - owner19.hei * 0.5), (e.cx + e.xr) * 24.0 - (owner19.cx + owner19.xr) * 24.0);
                }
                var owner20: Entity = this.owner;
                var itemData13: Rows.ItemRow2;
                if (this.item == null) {
                    itemData13 = null;
                } else {
                    var item18: tool.InventItem = this.item;
                    itemData13 = (cast item18.getItemData());
                }
                var propsPower3: Dynamic = itemData13.props.power3;
                atk = tool.atk.AttackUtils.createFromHero(owner20, propsPower3, this.tier);
                var b: en.bu.CounteredBullet = new en.bu.CounteredBullet(this.owner, e, atk, ang, 1.0, 4361932);
                b.init();
                var pierceCount: Int = b.pierceCount + 1;
                b.pierceCount = pierceCount;
                e.destroy();
            }
        }
        FlashLight.create(this.owner._level, this.owner.get_shootX(), this.owner.get_shootY(), 826611, 48.0, 0.8, null, null);
        this.owner._level.lAudio.playEvent(hxd.Res.sfx.active.active_denialwave, null, null, null);
    }
}
