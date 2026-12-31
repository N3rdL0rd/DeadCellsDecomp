// This file has been completely decompiled.
package pow;

import level.LevelMap;
import level.LevelTypes.SpotFlags;

class BackBlink extends Power {
    @:s public var color: Int = 8859647;

    public function new(o: Entity, i: tool.InventItem) {
        super(o, i);
        var all: Array<en.Mob> = ([] : Array<en.Mob>);
        var e: en.Mob;
        var e: en.Mob;
        var enumParam: String;
        var distance: Float;
        for (e_it in (cast pr.Level.inlineL41(this.owner._level.entitiesByClass, 32068) : Array<en.Mob>)) {
            e = e_it;
            var owner3: Entity;
            owner3 = this.owner;
            var value: Float;
            if (e == null) {
                value = 99999.0;
            } else {
                var value2: Float;
                if (e == null) {
                    value2 = 99999.0;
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
                    value2 = value4 * value4 + (value6 - value8) * (value6 - value8);
                }
                value = Math.sqrt(value2);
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
                        case Weapon(enumParam1296):
                            enumParam = enumParam1296;
                        case Active(enumParam1297):
                            enumParam = enumParam1297;
                        case Talisman(enumParam1298):
                            enumParam = enumParam1298;
                        case BagItem(enumParam1299):
                            enumParam = enumParam1299;
                        case __D_Passive:
                            enumParam = null;
                        case Consumable(enumParam1300):
                            enumParam = enumParam1300;
                        case PreciousLoot(enumParam1301):
                            enumParam = enumParam1301;
                        case Meta(enumParam1302):
                            enumParam = enumParam1302;
                        case Perk(enumParam1303):
                            enumParam = enumParam1303;
                        case Skin(enumParam1304):
                            enumParam = enumParam1304;
                        case Head(enumParam1305):
                            enumParam = enumParam1305;
                        case Aspect(enumParam1306):
                            enumParam = enumParam1306;
                        case BossRushStatueUnlock(enumParam1307):
                            enumParam = enumParam1307;
                    }
                    var byId: haxe.ds.StringMap<Dynamic>;
                    byId = dataItem.byId;
                    item4._itemData = dataItem.byId.get(enumParam);
                }
                itemData = (cast item4._itemData);
            }
            var props: Rows.ItemRowProps;
            props = itemData.props;
            distance = cast(itemData.props.distance, Float);
            if (distance >= value && e._targetable && this.owner.isOpponent(e) && e.canBeDetected()) {
                all.push(e);
            }
        }
        var dh: tool.DecisionHelper<en.Mob> = new tool.DecisionHelper<en.Mob>((cast all : Array<en.Mob>));
        dh.remove(function(item3) {
            var owner4: Entity;
            owner4 = this.owner;
            var map: LevelMap;
            map = this.owner._level.map;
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
            if (n2 >= 0 && n2 < map.wid && cy4 >= 0 && cy4 < map.hei) {
                var wid: Int;
                wid = map.wid;
                flag = map.collisions[n2 + cy4 * map.wid] & 1 != 0;
            } else {
                flag = true;
            }
            if (!flag) {
                var owner5: Entity;
                owner5 = this.owner;
                var is2: Bool;
                var tr0_var361_2: Bool;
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
                var tr0_rtOwner0:Entity = owner5;
                var tr0_var13: Bool;
                if (Std.is(item3, en.inter.Door) || Std.is(item3, en.active.EtheralDoorSocle)) {
                    if (owner5._level == null) {
                        tr0_var9 = null;
                    } else {
                        tr0_var9 = owner5._level.map;
                    }
                    var tr0_eCx: Int = item3.cx;
                    var tr0_eCy: Int = item3.cy;
                    tr0_var13 = tr0_var9.hasColl(tr0_eCx, tr0_eCy);
                } else {
                    tr0_var13 = false;
                }
                if (tr0_var13) {
                    tr0_var361_2 = owner5.sightCheckCase(item3.cx - 1, item3.cy, (null : Null<Int>)) || owner5.sightCheckCase(item3.cx + 1, item3.cy, (null : Null<Int>));
                } else {
                    var tr0_var95: Int = Std.int((owner5.cx + owner5.xr) * 24.0 / 24.0);
                    var tr0_var106: Int = Std.int(((owner5.cy + owner5.yr) * 24.0 - owner5.hei * 0.5) / 24.0);
                    var tr0_var115: Int = Std.int((item3.cx + item3.xr) * 24.0 / 24.0);
                    var tr0_var126: Int = Std.int(((item3.cy + item3.yr) * 24.0 - item3.hei * 0.5) / 24.0);
                    if (tr0_rtLimit0 != null) {
                        var tr0_var127: Int = tr0_var95;
                        var tr0_var29: Int = tr0_var106;
                        var tr0_var30: Int = tr0_var115;
                        var tr0_var31: Int = tr0_var126;
                        if ((owner5 : Entity)._level == null) {
                            tr0_var129 = null;
                        } else {
                            tr0_var129 = (owner5 : Entity)._level.map;
                        }
                        var tr0_var37: Bool;
                        if (!(tr0_var95 >= 0 && tr0_var95 < tr0_var129.wid && tr0_var106 >= 0 && tr0_var106 < tr0_var129.hei) || tr0_var129.hasColl(tr0_var95, tr0_var106) && tr0_var129.collisions[tr0_var95 + tr0_var106 * tr0_var129.wid] & 4 == 0) {
                            if (tr0_rtFlag0) {
                                if ((owner5 : Entity)._level == null) {
                                    tr0_var16 = null;
                                } else {
                                    tr0_var16 = (owner5 : Entity)._level.map;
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
                            if ((owner5 : Entity)._level == null) {
                                tr0_var215 = null;
                            } else {
                                tr0_var215 = (owner5 : Entity)._level.map;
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
                            if ((owner5 : Entity)._level == null) {
                                tr0_var231 = null;
                            } else {
                                tr0_var231 = (owner5 : Entity)._level.map;
                            }
                            var tr0_var44: Bool;
                            if (!(tr0_var115 >= 0 && tr0_var115 < tr0_var231.wid && tr0_var126 >= 0 && tr0_var126 < tr0_var231.hei) || tr0_var231.hasColl(tr0_var115, tr0_var126) && tr0_var231.collisions[tr0_var115 + tr0_var126 * tr0_var231.wid] & 4 == 0) {
                                if (tr0_rtFlag0) {
                                    if ((owner5 : Entity)._level == null) {
                                        tr0_var35 = null;
                                    } else {
                                        tr0_var35 = (owner5 : Entity)._level.map;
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
                                if ((owner5 : Entity)._level == null) {
                                    tr0_var322 = null;
                                } else {
                                    tr0_var322 = (owner5 : Entity)._level.map;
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
                        var tr0_var61: ((Int, Int) -> Bool) = (tr0_rtFlag0 ? owner5.isPositionEmptyWithoutOneWay : owner5.isPositionEmpty);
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
                        case Weapon(enumParam1308):
                            enumParam = enumParam1308;
                        case Active(enumParam1309):
                            enumParam = enumParam1309;
                        case Talisman(enumParam1310):
                            enumParam = enumParam1310;
                        case BagItem(enumParam1311):
                            enumParam = enumParam1311;
                        case __D_Passive:
                            enumParam = null;
                        case Consumable(enumParam1312):
                            enumParam = enumParam1312;
                        case PreciousLoot(enumParam1313):
                            enumParam = enumParam1313;
                        case Meta(enumParam1314):
                            enumParam = enumParam1314;
                        case Perk(enumParam1315):
                            enumParam = enumParam1315;
                        case Skin(enumParam1316):
                            enumParam = enumParam1316;
                        case Head(enumParam1317):
                            enumParam = enumParam1317;
                        case Aspect(enumParam1318):
                            enumParam = enumParam1318;
                        case BossRushStatueUnlock(enumParam1319):
                            enumParam = enumParam1319;
                    }
                    item14._itemData = dataItem2.byId.get(enumParam);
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
                var other1: Entity;
                other1 = other.next();
                var flag2: Bool;
                if (other1 != e) {
                    var value17: Float;
                    if (other1 == null) {
                        value17 = 99999.0;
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
                        other1Cx = other1.cx;
                        var other1Cx2: Float;
                        other1Cx2 = other1.cx;
                        var other1Xr: Float;
                        other1Xr = other1.xr;
                        var value19: Float;
                        value19 = value18 - (other1Cx2 + other1.xr);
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
                        other1Cy = other1.cy;
                        var other1Cy2: Float;
                        other1Cy2 = other1.cy;
                        var other1Yr: Float;
                        other1Yr = other1.yr;
                        var value22: Float;
                        value22 = other1Cy2 + other1.yr;
                        var other1Hei: Float;
                        other1Hei = other1.hei;
                        var value23: Float;
                        value23 = value22 - 0.020833333333333332 * other1.hei;
                        value17 = value19 * value19 + (value21 - value23) * (value21 - value23);
                    }
                    flag2 = value17 <= 64.0;
                } else {
                    flag2 = false;
                }
                if (flag2) {
                    other1.setAffectS(25, 2.0);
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
            if (oCd.fastCheck.exists(-1981808640)) {
                flag3 = true;
            } else {
                var value24: Float;
                oCd._setF(-1981808640, cdBaseFps, false);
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
            oCd2._setF(482344960, 0.2 * o.cd.baseFps, false);
        }
        var audioTmp = this.owner._level.lAudio;
        var loaderTmp = hxd.Res.get_loader();
        audioTmp.playEventAt((cast loaderTmp.loadCache("sfx/active/active_phaser.wav", hxd.res.Sound) : hxd.res.Sound), (o.cx + o.xr) * 24.0, (o.cy + o.yr) * 24.0 - o.hei * 0.5, 0.8, null, null);
    }
}
