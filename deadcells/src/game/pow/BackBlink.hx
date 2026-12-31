// This file has been completely decompiled.
package pow;

import level.LevelMap;

class BackBlink extends Power {
    @:s public var color: Int = 8859647;

    public function new(o: Entity, i: tool.InventItem) {
        super(o, i);
        var all: Array<en.Mob> = ([] : Array<en.Mob>);
        var e: en.Mob;
        var e: en.Mob;
        var kindId: String;
        var distance: Float;
        for (e2 in (cast this.owner._level.entitiesByClass.get(32068) : Array<en.Mob>)) {
            e = e2;
            var owner3: Entity;
            owner3 = this.owner;
            var dist: Float;
            if (e == null) {
                dist = 99999.0;
            } else {
                var distSq: Float;
                if (e == null) {
                    distSq = 99999.0;
                } else {
                    var cx4: Int;
                    cx4 = owner3.cx;
                    var cx2: Float;
                    cx2 = owner3.cx;
                    var xr2: Float;
                    xr2 = owner3.xr;
                    var value3: Float;
                    value3 = cx2 + owner3.xr;
                    var eCx: Int;
                    eCx = e.cx;
                    var eCx2: Float;
                    eCx2 = e.cx;
                    var eXr: Float;
                    eXr = e.xr;
                    var value4: Float;
                    value4 = value3 - (eCx2 + e.xr);
                    var cy2: Int;
                    cy2 = owner3.cy;
                    var cy3: Float;
                    cy3 = owner3.cy;
                    var yr2: Float;
                    yr2 = owner3.yr;
                    var value5: Float;
                    value5 = cy3 + owner3.yr;
                    var hei2: Float;
                    hei2 = owner3.hei;
                    var value6: Float;
                    value6 = value5 - 0.020833333333333332 * owner3.hei;
                    var eCy: Int;
                    eCy = e.cy;
                    var eCy2: Float;
                    eCy2 = e.cy;
                    var eYr: Float;
                    eYr = e.yr;
                    var value7: Float;
                    value7 = eCy2 + e.yr;
                    var eHei: Float;
                    eHei = e.hei;
                    var value8: Float;
                    value8 = value7 - 0.020833333333333332 * e.hei;
                    distSq = value4 * value4 + (value6 - value8) * (value6 - value8);
                }
                dist = Math.sqrt(distSq);
            }
            var itemData: Rows.ItemRow2;
            if (this.item == null) {
                itemData = null;
            } else {
                var item4: tool.InventItem;
                item4 = this.item;
                if (item4._itemData == null) {
                    var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
                    dataItem = Data.item;
                    var kind2: tool.InventItemKind;
                    kind2 = item4.kind;
                    switch (kind2) {
                        case Weapon(id):
                            kindId = id;
                        case Active(id):
                            kindId = id;
                        case Talisman(id):
                            kindId = id;
                        case BagItem(id):
                            kindId = id;
                        case __D_Passive:
                            kindId = null;
                        case Consumable(id):
                            kindId = id;
                        case PreciousLoot(id):
                            kindId = id;
                        case Meta(id):
                            kindId = id;
                        case Perk(id):
                            kindId = id;
                        case Skin(id):
                            kindId = id;
                        case Head(id):
                            kindId = id;
                        case Aspect(id):
                            kindId = id;
                        case BossRushStatueUnlock(id):
                            kindId = id;
                    }
                    var byId: haxe.ds.StringMap<Dynamic>;
                    byId = dataItem.byId;
                    item4._itemData = dataItem.byId.get(kindId);
                }
                itemData = (cast item4._itemData);
            }
            var props: Rows.ItemRowProps;
            props = itemData.props;
            distance = cast(itemData.props.distance, Float);
            if (distance >= dist && e._targetable && this.owner.isOpponent(e) && e.canBeDetected()) {
                all.push(e);
            }
        }
        var dh: tool.DecisionHelper<en.Mob> = new tool.DecisionHelper<en.Mob>((cast all : Array<en.Mob>));
        dh.remove(function(item3) {
            var owner4: Entity;
            owner4 = this.owner;
            var levelMap: LevelMap;
            levelMap = this.owner._level.map;
            var cx3: Int;
            cx3 = item3.cx;
            var dir: Int;
            dir = item3.dir;
            var radius: Float;
            radius = item3.radius;
            var n: Int;
            n = Math.floor(item3.radius / 24.0);
            var n2: Int;
            n2 = cx3 - dir * n;
            var cy4: Int;
            cy4 = item3.cy;
            var flag: Bool;
            if (n2 >= 0 && n2 < levelMap.wid && cy4 >= 0 && cy4 < levelMap.hei) {
                var wid: Int;
                wid = levelMap.wid;
                flag = levelMap.collisions[n2 + cy4 * levelMap.wid] & 1 != 0;
            } else {
                flag = true;
            }
            if (!flag) {
                var owner5: Entity;
                owner5 = this.owner;
                var is2: Bool;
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
                var tr0_rtOwner0:Entity = owner5;
                var hasColl: Bool;
                if (Std.is(item3, en.inter.Door) || Std.is(item3, en.active.EtheralDoorSocle)) {
                    if (owner5._level == null) {
                        levelMap = null;
                    } else {
                        levelMap = owner5._level.map;
                    }
                    var tr0_eCx: Int = item3.cx;
                    var tr0_eCy: Int = item3.cy;
                    hasColl = levelMap.hasColl(tr0_eCx, tr0_eCy);
                } else {
                    hasColl = false;
                }
                if (hasColl) {
                    tr0_var361_2 = owner5.sightCheckCase(item3.cx - 1, item3.cy, (null : Null<Int>)) || owner5.sightCheckCase(item3.cx + 1, item3.cy, (null : Null<Int>));
                } else {
                    var ownerCx: Int = Std.int((owner5.cx + owner5.xr) * 24.0 / 24.0);
                    var ownerCenterCy: Int = Std.int(((owner5.cy + owner5.yr) * 24.0 - owner5.hei * 0.5) / 24.0);
                    var targetCx: Int = Std.int((item3.cx + item3.xr) * 24.0 / 24.0);
                    var targetCenterCy: Int = Std.int(((item3.cy + item3.yr) * 24.0 - item3.hei * 0.5) / 24.0);
                    if (tr0_rtLimit0 != null) {
                        var tr0_var127: Int = ownerCx;
                        var tr0_var29: Int = ownerCenterCy;
                        var tr0_var30: Int = targetCx;
                        var tr0_var31: Int = targetCenterCy;
                        if ((owner5 : Entity)._level == null) {
                            levelMap2 = null;
                        } else {
                            levelMap2 = (owner5 : Entity)._level.map;
                        }
                        var tr0_var37: Bool;
                        if (!(ownerCx >= 0 && ownerCx < levelMap2.wid && ownerCenterCy >= 0 && ownerCenterCy < levelMap2.hei) || levelMap2.hasColl(ownerCx, ownerCenterCy) && levelMap2.collisions[ownerCx + ownerCenterCy * levelMap2.wid] & 4 == 0) {
                            if (tr0_rtFlag0) {
                                if ((owner5 : Entity)._level == null) {
                                    levelMap3 = null;
                                } else {
                                    levelMap3 = (owner5 : Entity)._level.map;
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
                            if ((owner5 : Entity)._level == null) {
                                levelMap4 = null;
                            } else {
                                levelMap4 = (owner5 : Entity)._level.map;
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
                            if ((owner5 : Entity)._level == null) {
                                levelMap5 = null;
                            } else {
                                levelMap5 = (owner5 : Entity)._level.map;
                            }
                            var tr0_var44: Bool;
                            if (!(targetCx >= 0 && targetCx < levelMap5.wid && targetCenterCy >= 0 && targetCenterCy < levelMap5.hei) || levelMap5.hasColl(targetCx, targetCenterCy) && levelMap5.collisions[targetCx + targetCenterCy * levelMap5.wid] & 4 == 0) {
                                if (tr0_rtFlag0) {
                                    if ((owner5 : Entity)._level == null) {
                                        levelMap6 = null;
                                    } else {
                                        levelMap6 = (owner5 : Entity)._level.map;
                                    }
                                    if (targetCx >= 0 && targetCx < levelMap6.wid && targetCenterCy >= 0 && targetCenterCy < levelMap6.hei) {
                                        if (levelMap6.collisions[targetCx + targetCenterCy * levelMap6.wid] & 8 != 0) {
                                            if (levelMap6.hasColl(targetCx, targetCenterCy + 1)) {
                                                var tr0_rtIndex = targetCenterCy - 1;
                                                tr0_var44 = targetCx >= 0 && targetCx < levelMap6.wid && tr0_rtIndex >= 0 && tr0_rtIndex < levelMap6.hei && levelMap6.collisions[targetCx + (tr0_rtIndex) * levelMap6.wid] & 512 != 0;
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
                                if ((owner5 : Entity)._level == null) {
                                    levelMap7 = null;
                                } else {
                                    levelMap7 = (owner5 : Entity)._level.map;
                                }
                                var tr0_var324: Int = cast(tr0_rtLimit0, Int);
                                var cellIdx: Int = targetCx + targetCenterCy * levelMap7.wid;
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
                            var diff: Int = targetCenterCy - ownerCenterCy;
                            var diff2: Int = targetCx - ownerCx;
                            var absDiff: Int = (diff < 0 ? -diff : diff);
                            var absDiff2: Int = (diff2 < 0 ? -diff2 : diff2);
                            var tr0_var350: Bool = absDiff > absDiff2;
                            if (tr0_var350) {
                                tr0_var127 = ownerCenterCy;
                                tr0_var29 = ownerCx;
                                tr0_var30 = targetCenterCy;
                                tr0_var31 = targetCx;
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
                        var tr0_var600: Int = targetCx;
                        var tr0_var601: Int = targetCenterCy;
                        var tr0_var61: ((Int, Int) -> Bool) = (tr0_rtFlag0 ? owner5.isPositionEmptyWithoutOneWay : owner5.isPositionEmpty);
                        if (!(tr0_var61(ownerCx, ownerCenterCy) && tr0_var61(targetCx, targetCenterCy))) {
                            tr0_var361_2 = false;
                        } else {
                            var diff: Int = targetCenterCy - ownerCenterCy;
                            var diff2: Int = targetCx - ownerCx;
                            var absDiff: Int = (diff < 0 ? -diff : diff);
                            var absDiff2: Int = (diff2 < 0 ? -diff2 : diff2);
                            var tr0_var611: Bool = absDiff > absDiff2;
                            if (tr0_var611) {
                                tr0_var598 = ownerCenterCy;
                                tr0_var599 = ownerCx;
                                tr0_var600 = targetCenterCy;
                                tr0_var601 = targetCx;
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
                return !tr0_var361_2;
            } else {
                return true;
            }
        });
        dh.score(function(element1) {
            var trSelf = this.owner;
            return trSelf.dir == (element1 == null ? trSelf.dir : ((trSelf.cx + trSelf.xr) * 24.0 > (element1.cx + element1.xr) * 24.0 ? -1 : 1)) ? 2.0 : 0.0;
        });
        dh.score(function(element2) {
            var trSelf = this.owner;
            return element2.dir == (trSelf == null ? element2.dir : ((element2.cx + element2.xr) * 24.0 > (trSelf.cx + trSelf.xr) * 24.0 ? -1 : 1)) ? 1.0 : 0.0;
        });
        dh.score(function(element3) {
            distance = element3.getLifeRatio();
            var value9: Float;
            value9 = 1.0 - distance;
            distance = 3.0;
            return value9 * 3.0;
        });
        dh.score(function(element4) return element4.isSideKick() ? -5.0 : 0.0);
        dh.score(function(item13) {
            var owner8: Entity;
                owner8 = this.owner;
                var value10: Float;
                var trDistanceSq: Float;
                if (item13 == null) {
                    value10 = 99999.0;
                } else {
                    if (item13 == null) {
                        trDistanceSq = 99999.0;
                    } else {
                        var cx16: Int;
                        cx16 = owner8.cx;
                        var cx17: Float;
                        cx17 = owner8.cx;
                        var xr7: Float;
                        xr7 = owner8.xr;
                        var value11: Float;
                        value11 = cx17 + owner8.xr;
                        var cx18: Int;
                        cx18 = item13.cx;
                        var cx19: Float;
                        cx19 = item13.cx;
                        var xr8: Float;
                        xr8 = item13.xr;
                        var value12: Float;
                        value12 = value11 - (cx19 + item13.xr);
                        var cy11: Int;
                        cy11 = owner8.cy;
                        var cy12: Float;
                        cy12 = owner8.cy;
                        var yr4: Float;
                        yr4 = owner8.yr;
                        var value13: Float;
                        value13 = cy12 + owner8.yr;
                        var hei5: Float;
                        hei5 = owner8.hei;
                        var value14: Float;
                        value14 = value13 - 0.020833333333333332 * owner8.hei;
                        var cy13: Int;
                        cy13 = item13.cy;
                        var cy14: Float;
                        cy14 = item13.cy;
                        var yr5: Float;
                        yr5 = item13.yr;
                        var value15: Float;
                        value15 = cy14 + item13.yr;
                        var hei3: Float;
                        hei3 = item13.hei;
                        var value16: Float;
                        value16 = value15 - 0.020833333333333332 * item13.hei;
                        trDistanceSq = value12 * value12 + (value14 - value16) * (value14 - value16);
                    }
                    value10 = Math.sqrt(trDistanceSq);
                }
                return -value10 * 0.5;
        });
        e = dh.getBest();
        if (e != null) {
            (cast this.owner : en.Hero).cancelMainSkills(null);
            (cast this.owner : en.Hero).cancelVelocities();
            var posDir: Int = -e.dir;
            var owner9: Entity = this.owner;
            var from: tool.FPoint = new tool.FPoint((owner9.cx + owner9.xr) * 24.0, (owner9.cy + owner9.yr) * 24.0 - owner9.hei * 0.5);
            var tcx: Int = e.cx;
            this.owner.disableRepellingForS(0.4, null);
            (cast this.owner : en.Hero).safeTpTo(e.cx + posDir * Math.floor(e.radius / 24.0), e.cy, (posDir == 1 ? 0.95 : 0.05), e.yr, false);
            var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromHero(this.owner, 1, 1);
            a.addTag(12);
            a.useItemAffixes(this.item);
            tool.atk.AttackUtils.hit(a, e);
            e.xr = (posDir == 1 ? 0.05 : 0.95);
            e.bump(-posDir * 0.3, 0.0, null);
            e.setAffectS(15, 0.5);
            var itemData2: Rows.ItemRow2;
            if (this.item == null) {
                itemData2 = null;
            } else {
                var item14: tool.InventItem;
                item14 = this.item;
                if (item14._itemData == null) {
                    var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
                    dataItem2 = Data.item;
                    var kind3: tool.InventItemKind;
                    kind3 = item14.kind;
                    switch (kind3) {
                        case Weapon(id):
                            kindId = id;
                        case Active(id):
                            kindId = id;
                        case Talisman(id):
                            kindId = id;
                        case BagItem(id):
                            kindId = id;
                        case __D_Passive:
                            kindId = null;
                        case Consumable(id):
                            kindId = id;
                        case PreciousLoot(id):
                            kindId = id;
                        case Meta(id):
                            kindId = id;
                        case Perk(id):
                            kindId = id;
                        case Skin(id):
                            kindId = id;
                        case Head(id):
                            kindId = id;
                        case Aspect(id):
                            kindId = id;
                        case BossRushStatueUnlock(id):
                            kindId = id;
                    }
                    item14._itemData = dataItem2.byId.get(kindId);
                }
                itemData2 = (cast item14._itemData);
            }
            var dmg: Float = Const.scaleHeroValueToTier(itemData2.props.power, this.owner.getRelevantTierFor(this.item)) * (1.0 + this.item.getDamageBonus());
            e.setAffectS(111, 2.5, dmg, null);
            if (Std.is(e.attackTarget, tool.atk.atkTargets.MobAttackTarget)) {
                (cast e.attackTarget : tool.atk.atkTargets.MobAttackTarget).addTargetAffixes(111, cast this.item.affixes);
            }
            var owner10: Entity = this.owner;
            var owner2: Entity = this.owner;
            var dir3: Int = (e == null ? owner2.dir : ((e.cx + e.xr) * 24.0 < (owner2.cx + owner2.xr) * 24.0 ? -1 : 1));
            var dir4: Int = (dir3 >= 0 ? 1 : -1);
            if (owner10.onDirChange != null && owner10.dir != dir4) {
                owner10.onDirChange(dir4);
            }
            @:bypassAccessor owner10.dir = dir4;
            Boot.ME.slowMo(0.18, 0.1, null, null);
            var owner11: Entity = this.owner;
            var other: tool.Team.TeamIterator;
            if (owner11._team == null) {
                other = null;
            } else {
                var team: tool.Team;
                team = owner11._team;
                other = team.opponentsIterator.reset(team);
            }
            while (other.hasNext()) {
                var other2: Entity;
                other2 = other.next();
                var flag2: Bool;
                if (other2 != e) {
                    var distSq: Float;
                    if (other2 == null) {
                        distSq = 99999.0;
                    } else {
                        var eCx3: Int;
                        eCx3 = e.cx;
                        var eCx4: Float;
                        eCx4 = e.cx;
                        var eXr2: Float;
                        eXr2 = e.xr;
                        var value18: Float;
                        value18 = eCx4 + e.xr;
                        var other1Cx: Int;
                        other1Cx = other2.cx;
                        var other1Cx2: Float;
                        other1Cx2 = other2.cx;
                        var other1Xr: Float;
                        other1Xr = other2.xr;
                        var value19: Float;
                        value19 = value18 - (other1Cx2 + other2.xr);
                        var eCy3: Int;
                        eCy3 = e.cy;
                        var eCy4: Float;
                        eCy4 = e.cy;
                        var eYr2: Float;
                        eYr2 = e.yr;
                        var value20: Float;
                        value20 = eCy4 + e.yr;
                        var eHei2: Float;
                        eHei2 = e.hei;
                        var value21: Float;
                        value21 = value20 - 0.020833333333333332 * e.hei;
                        var other1Cy: Int;
                        other1Cy = other2.cy;
                        var other1Cy2: Float;
                        other1Cy2 = other2.cy;
                        var other1Yr: Float;
                        other1Yr = other2.yr;
                        var value22: Float;
                        value22 = other1Cy2 + other2.yr;
                        var other1Hei: Float;
                        other1Hei = other2.hei;
                        var value23: Float;
                        value23 = value22 - 0.020833333333333332 * other2.hei;
                        distSq = value19 * value19 + (value21 - value23) * (value21 - value23);
                    }
                    flag2 = distSq <= 64.0;
                } else {
                    flag2 = false;
                }
                if (flag2) {
                    other2.setAffectS(25, 2.0);
                }
            }
            var owner12: Entity = this.owner;
            var owner13: Entity = this.owner;
            this.owner._level.fx.shadowStep(from.x, from.y, (owner12.cx + owner12.xr) * 24.0, (owner13.cy + owner13.yr) * 24.0 - owner13.hei * 0.5, 11258065);
            if (e._infos == null) {
                e._infos = Data.mob.byId.get(e.type);
            }
            if (e._infos.genTags & 1 << 2 == 0 && !Std.is(e, en.mob.AmazonBase)) {
                e.lockAiS(0.3);
            }
            (cast this.owner : en.Hero).lockControlsS(0.15);
        } else {
            (cast this.owner : en.Hero).startCooldownForItem(this.item, 0.5);
            var oCd: tool.Cooldown = o.cd;
            var cdBaseFps: Float = o.cd.baseFps;
            var flag3: Bool;
            if (oCd.has("failedBlink")) {
                flag3 = true;
            } else {
                var value24: Float;
                oCd.setF("failedBlink", cdBaseFps, false);
                flag3 = false;
            }
            if (!flag3) {
                var owner14: Entity;
                owner14 = this.owner;
                var owner15: Entity;
                owner15 = this.owner;
                this.owner._level.fx.smokeBomb((owner14.cx + owner14.xr) * 24.0, (owner15.cy + owner15.yr) * 24.0 - owner15.hei * 0.5, 48.0, 13319224, null, null);
            }
            var oCd2: tool.Cooldown = o.cd;
            oCd2.setF("activeSkillFailed", 0.2 * o.cd.baseFps, false);
        }
        this.owner._level.lAudio.playEventAt(hxd.Res.sfx.active.active_phaser, (o.cx + o.xr) * 24.0, (o.cy + o.yr) * 24.0 - o.hei * 0.5, 0.8, null, null);
    }
}
