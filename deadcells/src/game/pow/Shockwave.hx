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
        var value: Float = (owner7.cx + owner7.xr) * 24.0;
        var owner2: Entity = this.owner;
        var value2: Float = (owner2.cy + owner2.yr) * 24.0 - owner2.hei * 0.5;
        var itemData: Rows.ItemRow2;
        if (this.item == null) {
            itemData = null;
        } else {
            var item3: tool.InventItem = this.item;
            itemData = (cast item3.getItemData());
        }
        fx3.dispShockWave(value, value2, cast(itemData.props.distance, Float) * 24.0, null, null);
        var fx2: Fx = this.owner._level.fx;
        var owner8: Entity = this.owner;
        var value3: Float = (owner8.cx + owner8.xr) * 24.0;
        var owner3: Entity = this.owner;
        var value4: Float = (owner3.cy + owner3.yr) * 24.0 - owner3.hei * 0.5;
        var itemData2: Rows.ItemRow2;
        if (this.item == null) {
            itemData2 = null;
        } else {
            var item4: tool.InventItem = this.item;
            itemData2 = (cast item4.getItemData());
        }
        fx2.shockwave(value3, value4, cast(itemData2.props.distance, Float) * 24.0);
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
            var map2: LevelMap = this.owner._level.map;
            var flag: Bool;
            if (map2.hasColl(x, y + 1)) {
                var map3: LevelMap = this.owner._level.map;
                flag = !(map3.hasColl(x, y));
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
                var value5: Float;
                if (e == null) {
                    value5 = 99999.0;
                } else {
                    var value6: Float;
                    if (e == null) {
                        value6 = 99999.0;
                    } else {
                        var half = 0.020833333333333332;
                        var dx = owner5.cx + owner5.xr - (e.cx + e.xr);
                        var dy = owner5.cy + owner5.yr - half * owner5.hei - (e.cy + e.yr - half * e.hei);
                        value6 = dx * dx + dy * dy;
                    }
                    value5 = Math.sqrt(value6);
                }
                var itemData4: Rows.ItemRow2;
                if (this.item == null) {
                    itemData4 = null;
                } else {
                    var item6: tool.InventItem = this.item;
                    itemData4 = (cast item6.getItemData());
                }
                isSuccess = value5 <= cast(itemData4.props.distance, Float);
            } else {
                isSuccess = false;
            }
            var tr0_var361_2: Bool;
            if (isSuccess) {
                var map4: LevelMap = this.owner._level.map;
                var e11Cx3: Int = e.cx;
                var e11Cy3: Int = e.cy;
                if (e11Cx3 >= 0 && e11Cx3 < map4.wid && e11Cy3 >= 0 && e11Cy3 < map4.hei) {
                    isSuccess = map4.collisions[e11Cx3 + e11Cy3 * map4.wid] & 1 != 0;
                } else {
                    isSuccess = true;
                }
                if (!isSuccess) {
                    var owner11: Entity = this.owner;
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
                    var tr0_rtOwner0:Entity = owner11;
                    var tr0_var13: Bool;
                    if (Std.is(e, en.inter.Door) || Std.is(e, en.active.EtheralDoorSocle)) {
                        if (owner11._level == null) {
                            tr0_var9 = null;
                        } else {
                            tr0_var9 = owner11._level.map;
                        }
                        var tr0_eCx: Int = e.cx;
                        var tr0_eCy: Int = e.cy;
                        tr0_var13 = tr0_var9.hasColl(tr0_eCx, tr0_eCy);
                    } else {
                        tr0_var13 = false;
                    }
                    if (tr0_var13) {
                        tr0_var361_2 = owner11.sightCheckCase(e.cx - 1, e.cy, (null : Null<Int>)) || owner11.sightCheckCase(e.cx + 1, e.cy, (null : Null<Int>));
                    } else {
                        var tr0_var95: Int = Std.int((owner11.cx + owner11.xr) * 24.0 / 24.0);
                        var tr0_var106: Int = Std.int(((owner11.cy + owner11.yr) * 24.0 - owner11.hei * 0.5) / 24.0);
                        var tr0_var115: Int = Std.int((e.cx + e.xr) * 24.0 / 24.0);
                        var tr0_var126: Int = Std.int(((e.cy + e.yr) * 24.0 - e.hei * 0.5) / 24.0);
                        if (tr0_rtLimit0 != null) {
                            var tr0_var127: Int = tr0_var95;
                            var tr0_var29: Int = tr0_var106;
                            var tr0_var30: Int = tr0_var115;
                            var tr0_var31: Int = tr0_var126;
                            if ((owner11 : Entity)._level == null) {
                                tr0_var129 = null;
                            } else {
                                tr0_var129 = (owner11 : Entity)._level.map;
                            }
                            var tr0_var37: Bool;
                            if (!(tr0_var95 >= 0 && tr0_var95 < tr0_var129.wid && tr0_var106 >= 0 && tr0_var106 < tr0_var129.hei) || tr0_var129.hasColl(tr0_var95, tr0_var106) && tr0_var129.collisions[tr0_var95 + tr0_var106 * tr0_var129.wid] & 4 == 0) {
                                if (tr0_rtFlag0) {
                                    if ((owner11 : Entity)._level == null) {
                                        tr0_var16 = null;
                                    } else {
                                        tr0_var16 = (owner11 : Entity)._level.map;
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
                                if ((owner11 : Entity)._level == null) {
                                    tr0_var215 = null;
                                } else {
                                    tr0_var215 = (owner11 : Entity)._level.map;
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
                                if ((owner11 : Entity)._level == null) {
                                    tr0_var231 = null;
                                } else {
                                    tr0_var231 = (owner11 : Entity)._level.map;
                                }
                                var tr0_var44: Bool;
                                if (!(tr0_var115 >= 0 && tr0_var115 < tr0_var231.wid && tr0_var126 >= 0 && tr0_var126 < tr0_var231.hei) || tr0_var231.hasColl(tr0_var115, tr0_var126) && tr0_var231.collisions[tr0_var115 + tr0_var126 * tr0_var231.wid] & 4 == 0) {
                                    if (tr0_rtFlag0) {
                                        if ((owner11 : Entity)._level == null) {
                                            tr0_var35 = null;
                                        } else {
                                            tr0_var35 = (owner11 : Entity)._level.map;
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
                                    if ((owner11 : Entity)._level == null) {
                                        tr0_var322 = null;
                                    } else {
                                        tr0_var322 = (owner11 : Entity)._level.map;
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
                            var tr0_var61: ((Int, Int) -> Bool) = (tr0_rtFlag0 ? owner11.isPositionEmptyWithoutOneWay : owner11.isPositionEmpty);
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
                        var get4: Rows.AffixRow;
                        get4 = get2;
                        var value8: Float = value7 * cast(get4.props.multiplier, Float) * 1.3;
                        var value9: Float = -(0.2 + Math.random() * 0.2);
                        var dataAffix2: cdb.Types.IndexId<Dynamic, Dynamic> = Data.affix;
                        var get3: Dynamic = dataAffix2.byId.get("SuperBump");
                        var get5: Rows.AffixRow;
                        get5 = get3;
                        e.bump(value8, value9 * cast(get5.props.radius, Float) * 1.1, null);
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
                var value10: Float;
                if (entity == null) {
                    value10 = 99999.0;
                } else {
                    var value11: Float;
                    if (entity == null) {
                        value11 = 99999.0;
                    } else {
                        var half = 0.020833333333333332;
                        var dx = owner4.cx + owner4.xr - (entity.cx + entity.xr);
                        var dy = owner4.cy + owner4.yr - half * owner4.hei - (entity.cy + entity.yr - half * entity.hei);
                        value11 = dx * dx + dy * dy;
                    }
                    value10 = Math.sqrt(value11);
                }
                var itemData10: Rows.ItemRow2;
                if (this.item == null) {
                    itemData10 = null;
                } else {
                    var item14: tool.InventItem = this.item;
                    itemData10 = (cast item14.getItemData());
                }
                if (cast(itemData10.props.distance, Float) >= value10) {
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
        for (e in (cast pr.Level.inlineL41(this.owner._level.entitiesByClass, 27931) : Array<en.Grenade>)) {
            if (e.life > 0 && !e.destroyed && e.canBeHitBy(this.owner) && this.owner.isOpponent(e)) {
                for (g in e.counter(this.item, this.tier, false)) {
                    var owner17: Entity = this.owner;
                    g.dx = (e == null ? owner17.dir : ((owner17.cx + owner17.xr) * 24.0 > (e.cx + e.xr) * 24.0 ? -1 : 1)) * (0.4 + Math.random() * 0.19999999999999996);
                }
            }
        }
        for (e in (cast pr.Level.inlineL41(this.owner._level.entitiesByClass, 1428) : Array<en.Bullet>)) {
            var flag2: Bool;
            if (e.life > 0 && !e.destroyed && this.owner.isOpponent(e)) {
                var owner18: Entity = this.owner;
                var value12: Float;
                if (e == null) {
                    value12 = 99999.0;
                } else {
                    var value13: Float;
                    if (e == null) {
                        value13 = 99999.0;
                    } else {
                        var half = 0.020833333333333332;
                        var dx = owner18.cx + owner18.xr - (e.cx + e.xr);
                        var dy = owner18.cy + owner18.yr - half * owner18.hei - (e.cy + e.yr - half * e.hei);
                        value13 = dx * dx + dy * dy;
                    }
                    value12 = Math.sqrt(value13);
                }
                var itemData12: Rows.ItemRow2;
                if (this.item == null) {
                    itemData12 = null;
                } else {
                    var item17: tool.InventItem = this.item;
                    itemData12 = (cast item17.getItemData());
                }
                flag2 = value12 <= cast(itemData12.props.distance, Float) * 1.5;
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
        var audioTmp = this.owner._level.lAudio;
        var loaderTmp = hxd.Res.get_loader();
        audioTmp.playEvent((cast loaderTmp.loadCache("sfx/active/active_denialwave.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null);
    }
}
