// This file has been completely decompiled.
package tool.weap.sh;

import level.LevelMap;
import level.LevelTypes.SpotFlags;
import tool.Cooldown.Weapon;
import en.Active;

class ThunderShield extends tool.weap.BaseShield {
    public var hitArea: tool.Area;
    public var hitIdx: Int;
    public var isHoldingAndLightning: Bool;

    public function new(o: en.Hero, i: tool.InventItem) {
        this.hitIdx = 0;
        super(o, i);
        this.holdAnimId = "blockLightningShield";
        this.parryAnimId = "blockEndLightningShield";
        this.isHoldingAndLightning = false;
        var item: tool.InventItem = this.item;
        if (item._itemData == null) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind: tool.InventItemKind = item.kind;
            var enumParam: String;
            switch (kind) {
                case Weapon(enumParam49):
                    enumParam = enumParam49;
                case Active(enumParam50):
                    enumParam = enumParam50;
                case Talisman(enumParam51):
                    enumParam = enumParam51;
                case BagItem(enumParam52):
                    enumParam = enumParam52;
                case __D_Passive:
                    enumParam = null;
                case Consumable(enumParam53):
                    enumParam = enumParam53;
                case PreciousLoot(enumParam54):
                    enumParam = enumParam54;
                case Meta(enumParam55):
                    enumParam = enumParam55;
                case Perk(enumParam56):
                    enumParam = enumParam56;
                case Skin(enumParam57):
                    enumParam = enumParam57;
                case Head(enumParam58):
                    enumParam = enumParam58;
                case Aspect(enumParam59):
                    enumParam = enumParam59;
                case BossRushStatueUnlock(enumParam60):
                    enumParam = enumParam60;
            }
            item._itemData = dataItem.byId.get(enumParam);
        }
        var inf: Rows.ItemRow2 = item._itemData;
        this.hitArea = new tool.Area(cast(inf.props.width, Float) * 24.0, cast 48);
        this.hitArea.setRelativePos(this.owner, this.hitArea.widPx * 0.5, 0.0);
    }

    public override function onShieldChargeStart(): Void {
        var flag: Bool;
        if (this.owner != null) {
            var owner: en.Hero = this.owner;
            flag = owner.life > 0 && !owner.destroyed;
        } else {
            flag = false;
        }
        if (flag && this.owner.cd.fastCheck.exists(1470103552)) {
            this.damageNearby(true);
            var ownerCd: tool.Cooldown = this.owner.cd;
            ownerCd._unsetK(1470103552);
            super.stopCritFeedback();
        }
    }

    public override function onShieldBlock(sourceAtk: tool.atk.AttackData, fullParry: Bool): Void {
        super.onShieldBlock(sourceAtk, fullParry);
        if (fullParry) {
            var ownerCd: tool.Cooldown = this.owner.cd;
            ownerCd._setF(1470103552, cast(this.itemInf.props.duration, Float) * this.owner.cd.baseFps, false);
            super.setCritFeedback(this.itemInf.props.duration);
            pr.Game.ME.curLevel.lAudio.playEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/weapon/weapon_electricshield_loop.wav", hxd.res.Sound); }) : hxd.res.Sound), 0.75, null, null).holdWhile(this.isBuffed, true, 0.15, null);
            if (sourceAtk != null && sourceAtk.source != null) {
                var dotDmg: Float;
                dotDmg = this.owner.getDoTValue(this.item, this.itemInf.props.dps, sourceAtk.source, this);
                sourceAtk.source.setAffectS(91, cast(this.itemInf.props.duration, Float), dotDmg, null);
            }
        }
    }

    public function damageNearby(discharge: Bool = false): Void {
        var range: Float = cast(this.itemInf.props.range, Float) * (discharge ? 1.5 : 1.0);
        var owner2: en.Hero = this.owner;
        var e: tool.Team.TeamIterator;
        if (owner2._team == null) {
            e = null;
        } else {
            var team: tool.Team = owner2._team;
            e = team.opponentsIterator.reset(team);
        }
        while (e.hasNext()) {
            var e1: Entity = e.next();
            var tr0_var361_2: Bool;
            if (e1.life > 0 && !e1.destroyed && e1.canBeHitBy(this.owner)) {
                var owner4: en.Hero = this.owner;
                var tr0_rtLimit0:Null<Int> = null;
                var tr0_rtOwner0:Entity = owner4;
                var tr0_var13: Bool;
                if (Std.is(e1, en.inter.Door) || Std.is(e1, en.active.EtheralDoorSocle)) {
                    var tr0_var9: level.LevelMap;
                    if (owner4._level == null) {
                        tr0_var9 = null;
                    } else {
                        tr0_var9 = owner4._level.map;
                    }
                    var tr0_eCx: Int = e1.cx;
                    var tr0_eCy: Int = e1.cy;
                    tr0_var13 = tr0_var9.hasColl(tr0_eCx, tr0_eCy);
                } else {
                    tr0_var13 = false;
                }
                if (tr0_var13) {
                    tr0_var361_2 = tr0_rtOwner0.sightCheckCase(e1.cx - 1, e1.cy, (null : Null<Int>)) || tr0_rtOwner0.sightCheckCase(e1.cx + 1, e1.cy, (null : Null<Int>));
                } else {
                    var tr0_var95: Int = Std.int((owner4.cx + owner4.xr) * 24.0 / 24.0);
                    var tr0_var106: Int = Std.int(((owner4.cy + owner4.yr) * 24.0 - owner4.hei * 0.5) / 24.0);
                    var tr0_var115: Int = Std.int((e1.cx + e1.xr) * 24.0 / 24.0);
                    var tr0_var126: Int = Std.int(((e1.cy + e1.yr) * 24.0 - e1.hei * 0.5) / 24.0);
                    if (tr0_rtLimit0 != null) {
                        var tr0_var127: Int = tr0_var95;
                        var tr0_var29: Int = tr0_var106;
                        var tr0_var30: Int = tr0_var115;
                        var tr0_var31: Int = tr0_var126;
                        var tr0_var129: level.LevelMap;
                        if ((owner4 : Entity)._level == null) {
                            tr0_var129 = null;
                        } else {
                            tr0_var129 = (owner4 : Entity)._level.map;
                        }
                        var tr0_var37: Bool;
                        if (!(tr0_var95 >= 0 && tr0_var95 < tr0_var129.wid && tr0_var106 >= 0 && tr0_var106 < tr0_var129.hei) || tr0_var129.hasColl(tr0_var95, tr0_var106) && tr0_var129.collisions[tr0_var95 + tr0_var106 * tr0_var129.wid] & 4 == 0) {
                            if (true) {
                                var tr0_var16: level.LevelMap;
                                if ((owner4 : Entity)._level == null) {
                                    tr0_var16 = null;
                                } else {
                                    tr0_var16 = (owner4 : Entity)._level.map;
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
                            var tr0_var215: level.LevelMap;
                            if ((owner4 : Entity)._level == null) {
                                tr0_var215 = null;
                            } else {
                                tr0_var215 = (owner4 : Entity)._level.map;
                            }
                            var tr0_var217: Int = cast(tr0_rtLimit0, Int);
                            var tr0_var220: Int = tr0_var95 + tr0_var106 * tr0_var215.wid;
                            if (tr0_var220 >= tr0_var215.fastSpots.length) {
                                tr0_var40 = false;
                            } else {
                                var tr0_var41: level.LevelTypes.SpotFlags = tr0_var215.fastSpots[tr0_var220];
                                if (tr0_var41 != null && (tr0_var217 > 31 ? tr0_var41.high : tr0_var41.low) & 1 << tr0_var217 != 0) { tr0_var40 = true; } else { tr0_var40 = false; }
                            }
                        } else {
                            tr0_var40 = true;
                        }
                        var tr0_var341: Bool;
                        if (tr0_var40) {
                            var tr0_var231: level.LevelMap;
                            if ((owner4 : Entity)._level == null) {
                                tr0_var231 = null;
                            } else {
                                tr0_var231 = (owner4 : Entity)._level.map;
                            }
                            var tr0_var44: Bool;
                            if (!(tr0_var115 >= 0 && tr0_var115 < tr0_var231.wid && tr0_var126 >= 0 && tr0_var126 < tr0_var231.hei) || tr0_var231.hasColl(tr0_var115, tr0_var126) && tr0_var231.collisions[tr0_var115 + tr0_var126 * tr0_var231.wid] & 4 == 0) {
                                if (true) {
                                    var tr0_var35: level.LevelMap;
                                    if ((owner4 : Entity)._level == null) {
                                        tr0_var35 = null;
                                    } else {
                                        tr0_var35 = (owner4 : Entity)._level.map;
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
                                var tr0_var322: level.LevelMap;
                                if ((owner4 : Entity)._level == null) {
                                    tr0_var322 = null;
                                } else {
                                    tr0_var322 = (owner4 : Entity)._level.map;
                                }
                                var tr0_var324: Int = cast(tr0_rtLimit0, Int);
                                var tr0_var327: Int = tr0_var115 + tr0_var126 * tr0_var322.wid;
                                if (tr0_var327 >= tr0_var322.fastSpots.length) {
                                    tr0_var45 = false;
                                } else {
                                    var tr0_var332: level.LevelTypes.SpotFlags = tr0_var322.fastSpots[tr0_var327];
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
                            var tr0_var354: Int;
                            var tr0_var354: Int = tr0_var31 - tr0_var29;
                            var tr0_var356T: Int = (tr0_var354 < 0 ? -tr0_var354 : tr0_var354);
                            var tr0_var356: Int = Math.floor(tr0_var356T);
                            var tr0_var360: Int = Math.floor(tr0_var353 / 2.0);
                            var tr0_var49: Int = tr0_var29;
                            var tr0_var50: Int = (tr0_var29 < tr0_var31 ? 1 : -1);
                            var tr0_var361: Bool = true;
                            if (tr0_var350) {
                                for (tr0_var362 in tr0_var127...(tr0_var30 + 1)) {
                                    var tr0_var364: level.LevelMap;
                                    if (tr0_rtOwner0._level == null) {
                                        tr0_var364 = null;
                                    } else {
                                        tr0_var364 = tr0_rtOwner0._level.map;
                                    }
                                    var tr0_var58: Bool;
                                    if (!(tr0_var49 >= 0 && tr0_var49 < tr0_var364.wid && tr0_var362 >= 0 && tr0_var362 < tr0_var364.hei) || (tr0_var49 >= 0 && tr0_var49 < tr0_var364.wid && tr0_var362 >= 0 && tr0_var362 < tr0_var364.hei ? tr0_var364.collisions[tr0_var49 + tr0_var362 * tr0_var364.wid] & 1 != 0 : true) && tr0_var364.collisions[tr0_var49 + tr0_var362 * tr0_var364.wid] & 4 == 0) {
                                        if (true) {
                                            var tr0_var397: level.LevelMap;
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
                                        var tr0_var451: level.LevelMap;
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
                                            var tr0_var461: level.LevelTypes.SpotFlags = tr0_var451.fastSpots[tr0_var456];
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
                                    var tr0_var480: level.LevelMap;
                                    if (tr0_rtOwner0._level == null) {
                                        tr0_var480 = null;
                                    } else {
                                        tr0_var480 = tr0_rtOwner0._level.map;
                                    }
                                    var tr0_var571: Bool;
                                    if (!(tr0_var478 >= 0 && tr0_var478 < tr0_var480.wid && tr0_var49 >= 0 && tr0_var49 < tr0_var480.hei) || (tr0_var478 >= 0 && tr0_var478 < tr0_var480.wid && tr0_var49 >= 0 && tr0_var49 < tr0_var480.hei ? tr0_var480.collisions[tr0_var478 + tr0_var49 * tr0_var480.wid] & 1 != 0 : true) && tr0_var480.collisions[tr0_var478 + tr0_var49 * tr0_var480.wid] & 4 == 0) {
                                        if (true) {
                                            var tr0_var516: level.LevelMap;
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
                                        var tr0_var573: level.LevelMap;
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
                                            var tr0_var584: level.LevelTypes.SpotFlags = tr0_var573.fastSpots[tr0_var578];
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
                        var tr0_var61: ((Int, Int) -> Bool) = (true ? owner4.isPositionEmptyWithoutOneWay : owner4.isPositionEmpty);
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
                            var tr0_var615: Int;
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
                tr0_var361_2 = false;
            }
            var flag2: Bool;
            if (tr0_var361_2 && Std.is(e1, en.Mob)) {
                var owner5: en.Hero = this.owner;
                var value3: Float;
                if (e1 == null) {
                    value3 = 99999.0;
                } else {
                    var value4: Float;
                    if (e1 == null) {
                        value4 = 99999.0;
                    } else {
                        var rpHalf = 0.020833333333333332;
                        var rpDX = (owner5.cx + owner5.xr) - (e1.cx + e1.xr);
                        var rpDY = (owner5.cy + owner5.yr - rpHalf * owner5.hei) - (e1.cy + e1.yr - rpHalf * e1.hei);
                        value4 = rpDX * rpDX + rpDY * rpDY;
                    }
                    value3 = Math.sqrt(value4);
                }
                flag2 = value3 <= range;
            } else {
                flag2 = false;
            }
            var flag3: Bool;
            if (flag2) {
                if (!discharge) {
                    flag3 = !e1.cd._hasSetF(1472200704, cast(this.itemInf.props.tick, Float) * e1.cd.baseFps, false);
                } else {
                    flag3 = true;
                }
            } else {
                flag3 = false;
            }
            if (flag3) {
                var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
                var propsDps: Dynamic = this.itemInf.props.dps;
                var propsDps2: Float;
                var rand: libs.Rand = null;
                var flag: Bool = false;
                if (propsDps == null) {
                    propsDps2 = 0.0;
                } else {
                    var typeof: Type.ValueType = Type.typeof(propsDps);
                    switch (typeof) {
                        case TInt, TFloat:
                            propsDps2 = cast(propsDps, Float);
                        case TBool:
                            propsDps2 = (cast(propsDps, Bool) == true ? 1.0 : 0.0);
                        case TClass(Array):
                            var propsDps3: Array<Float>;
                            propsDps3 = propsDps;
                            if (propsDps3.length == 1) {
                                if (flag || Cdb.NO_RANDOM) {
                                    propsDps2 = propsDps3[0];
                                } else {
                                    var value: Float = propsDps3[0];
                                    var value5: Float;
                                    if (rand == null) {
                                        value5 = 0.9 + Math.random() * 0.20000000000000007;
                                    } else {
                                        var seed: Float = (rand.seed * 16807.0) % 2147483647.0;
                                        rand.seed = seed;
                                        value5 = 0.9 + ((Std.int(seed) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                    }
                                    var value2: Float = value * value5;
                                    propsDps2 = (Type.typeof(propsDps3[0]) == Type.ValueType.TInt ? Std.int((value2 > 0.0 ? value2 + 0.5 : (value2 < 0.0 ? value2 - 0.5 : 0.0))) : value2);
                                }
                            } else {
                                if (flag) {
                                    propsDps2 = (propsDps3[0] + propsDps3[1]) * 0.5;
                                } else {
                                    if (rand == null) {
                                        var propsDp: Float = propsDps3[0];
                                        var propsDp2: Float = propsDps3[1];
                                        propsDps2 = propsDp + Math.random() * (propsDp2 - propsDp);
                                    } else {
                                        var propsDp3: Float = propsDps3[0];
                                        var seed2: Float = (rand.seed * 16807.0) % 2147483647.0;
                                        rand.seed = seed2;
                                        propsDps2 = propsDp3 + ((Std.int(seed2) & 1073741823) : Int) % 10007 / 10007.0 * (propsDps3[1] - propsDp3);
                                    }
                                }
                            }
                        case TClass(String):
                            propsDps2 = cast(Std.parseInt("0x" + (propsDps == null ? null : Std.string(propsDps)).substr(1, 999)), Int);
                        default:
                            propsDps2 = 0.0;
                    }
                }
                var prct: Null<Float>;
                if (discharge) {
                    var itemInf4: Rows.ItemRow2;
                    itemInf4 = this.itemInf;
                    prct = itemInf4.props.prct;
                } else {
                    var itemInf5: Rows.ItemRow2;
                    itemInf5 = this.itemInf;
                    prct = itemInf5.props.tick;
                }
                var damage: Float = propsDps2 * cast(prct, Float);
                a.overrideBaseDamage(damage);
                a.setTag(2, discharge);
                a.critMul = 1.0;
                a.removeTag(1);
                a.addTag(14);
                a.addTag(12);
                var propsDp: DamageType = DamageType.Electricity;
                a.dmgType = propsDp;
                var curSkillInf: Rows.StrikeRow = super.get_curSkillInf();
                a.breachBonus = curSkillInf.breachBonus;
                tool.atk.AttackUtils.hit(a, e1);
                var isSuccess: Bool = a.isSuccess();
                if (isSuccess && discharge) {
                    e1.setAffectS(8, cast(this.itemInf.props.duration2, Float));
                    e1.setAffectS(91, (3:Int), Const.scaleHeroValueToTier(this.itemInf.props.dps, this.owner.getRelevantTierFor(this.item)) * (1.0 + this.item.getDamageBonus()), null);
                }
                var i: Int = 0;
                var n: Int = (discharge ? 3 : 1);
                while (i < n) {
                    i++;
                    var fx2 = this.owner._level.fx;
                    var owner7 = this.owner;
                    var value6 = (owner7.cx + owner7.xr) * 24.0 + Math.random() * 10.0 * (Std.random(2) * 2 - 1);
                    var owner3: en.Hero = this.owner;
                    fx2.shieldLightningBolt(value6, (owner3.cy + owner3.yr) * 24.0 - owner3.hei * 0.5 + Math.random() * 20.0 * (Std.random(2) * 2 - 1), (e1.cx + e1.xr) * 24.0 + Math.random() * 10.0 * (Std.random(2) * 2 - 1), (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 + Math.random() * 20.0 * (Std.random(2) * 2 - 1), 0.0, (discharge ? 15613457 : 7569860), (discharge ? 16760576 : 4478114), true);
                }
            }
        }
        if (discharge) {
            this.owner._level.fx.electricArea(this.owner, range * 24.0, 15613457, 16760576);
        }
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        var flag: Bool;
        if (this.owner != null) {
            var owner: en.Hero = this.owner;
            flag = owner.life > 0 && !owner.destroyed;
        } else {
            flag = false;
        }
        if (flag && this.owner.cd.fastCheck.exists(1470103552)) {
            this.damageNearby();
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        var flag: Bool;
        if (this.owner != null) {
            var owner5: en.Hero = this.owner;
            flag = owner5.life > 0 && !owner5.destroyed;
        } else {
            flag = false;
        }
        if (flag && this.owner.cd.fastCheck.exists(1470103552)) {
            if (!this.owner.cd._hasSetF(1474297856, 0.02 * this.owner.cd.baseFps, false)) {
                var p: Float;
                p = Math.random() * 2.0 * Math.PI;
                var x: Float;
                x = 28.799999999999997 * Math.cos(p);
                var y: Float;
                y = 28.799999999999997 * Math.sin(p);
                var fx2: Fx;
                fx2 = this.owner._level.fx;
                var owner6: en.Hero;
                owner6 = this.owner;
                var value: Float;
                value = owner6.cx + owner6.xr;
                var owner2: en.Hero;
                owner2 = this.owner;
                var value2: Float;
                value2 = (owner2.cy + owner2.yr) * 24.0 - owner2.hei * 0.5 + Math.random() * 24.0 * (Std.random(2) * 2 - 1);
                var owner3: en.Hero;
                owner3 = this.owner;
                var value3: Float;
                value3 = (owner3.cx + owner3.xr) * 24.0 + x + Math.random() * 5.0 * (Std.random(2) * 2 - 1);
                var owner4: en.Hero;
                owner4 = this.owner;
                fx2.shieldLightningBolt(value * 24.0, value2, value3, (owner4.cy + owner4.yr) * 24.0 - owner4.hei * 0.5 + y + Math.random() * 5.0 * (Std.random(2) * 2 - 1), 0.0, 7569860, 4478114, false);
            }
        }
    }

    public function isBuffed(): Bool {
        var flag: Bool;
        if (this.owner != null) {
            var owner: en.Hero = this.owner;
            flag = owner.life > 0 && !owner.destroyed;
        } else {
            flag = false;
        }
        if (flag) {
            return this.owner.cd.fastCheck.exists(1470103552);
        }
        return false;
    }

    public override function onShieldHolding(ratio: Float): Void {
        var omitted: Null<Int> = null;
        var pickFlag: Bool = false;
        var pickLimit: Null<Int> = null;
        super.onShieldHolding(ratio);
        if (ratio <= 0.66) {
            return;
        }
        if (!this.isHoldingAndLightning) {
            this.isHoldingAndLightning = true;
            pr.Game.ME.curLevel.lAudio.playEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/weapon/weapon_electricshield_loop.wav", hxd.res.Sound); }) : hxd.res.Sound), 0.75, null, null).holdWhile(() -> this.isHoldingAndLightning, true, 0.15, null);
        }
        var item: tool.InventItem = this.item;
        if (item._itemData == null) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind: tool.InventItemKind = item.kind;
            var enumParam: String;
            switch (kind) {
                case Weapon(enumParam2069):
                    enumParam = enumParam2069;
                case Active(enumParam2070):
                    enumParam = enumParam2070;
                case Talisman(enumParam2071):
                    enumParam = enumParam2071;
                case BagItem(enumParam2072):
                    enumParam = enumParam2072;
                case __D_Passive:
                    enumParam = null;
                case Consumable(enumParam2073):
                    enumParam = enumParam2073;
                case PreciousLoot(enumParam2074):
                    enumParam = enumParam2074;
                case Meta(enumParam2075):
                    enumParam = enumParam2075;
                case Perk(enumParam2076):
                    enumParam = enumParam2076;
                case Skin(enumParam2077):
                    enumParam = enumParam2077;
                case Head(enumParam2078):
                    enumParam = enumParam2078;
                case Aspect(enumParam2079):
                    enumParam = enumParam2079;
                case BossRushStatueUnlock(enumParam2080):
                    enumParam = enumParam2080;
            }
            item._itemData = dataItem.byId.get(enumParam);
        }
        var inf: Rows.ItemRow2 = item._itemData;
        if (!this.owner.cd._hasSetF(1476395008, cast(inf.props.tick, Float) * this.owner.cd.baseFps, false)) {
            var lastHit: Entity = null;
            var owner4: en.Hero = this.owner;
            var e: tool.Team.TeamIterator;
            if (owner4._team == null) {
                e = null;
            } else {
                var team: tool.Team;
                team = owner4._team;
                e = team.opponentsIterator.reset(team);
            }
            while (e.hasNext()) {
                var e1: Entity;
                e1 = e.next();
                var flag: Bool;
                if (e1.life > 0 && !e1.destroyed && e1.canBeHitBy(this.owner)) {
                    var hitArea: tool.Area;
                    hitArea = this.hitArea;
                    if (e1.life > 0 && !e1.destroyed) {
                        if (e1.useRectHitbox) {
                            if (hitArea.isCircle) {
                                var value: Float;
                                if (hitArea.relativeTo == null) {
                                    value = hitArea.x;
                                } else {
                                    var relativeTo3: Entity;
                                    relativeTo3 = hitArea.relativeTo;
                                    var cx2: Int;
                                    cx2 = relativeTo3.cx;
                                    var cx3: Float;
                                    cx3 = relativeTo3.cx;
                                    var xr2: Float;
                                    xr2 = relativeTo3.xr;
                                    var value2: Float;
                                    value2 = (cx3 + relativeTo3.xr) * 24.0;
                                    var relativeTo2: Entity;
                                    relativeTo2 = hitArea.relativeTo;
                                    value = value2 + hitArea.x * hitArea.relativeTo.dir;
                                }
                                var e1Cx: Int;
                                e1Cx = e1.cx;
                                var e1Cx2: Float;
                                e1Cx2 = e1.cx;
                                var e1Xr: Float;
                                e1Xr = e1.xr;
                                var value3: Float;
                                value3 = (e1Cx2 + e1.xr) * 24.0;
                                var e1Radius: Float;
                                e1Radius = e1.radius;
                                var value4: Float;
                                value4 = value3 - e1.radius;
                                var widPx2: Float;
                                widPx2 = hitArea.widPx;
                                var flag2: Bool;
                                if (value >= value4 - hitArea.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                    var value5: Float;
                                    if (hitArea.relativeTo == null) {
                                        value5 = hitArea.x;
                                    } else {
                                        var relativeTo4: Entity;
                                        relativeTo4 = hitArea.relativeTo;
                                        var cx4: Int;
                                        cx4 = relativeTo4.cx;
                                        var cx5: Float;
                                        cx5 = relativeTo4.cx;
                                        var xr3: Float;
                                        xr3 = relativeTo4.xr;
                                        var value6: Float;
                                        value6 = (cx5 + relativeTo4.xr) * 24.0;
                                        var relativeTo5: Entity;
                                        relativeTo5 = hitArea.relativeTo;
                                        value5 = value6 + hitArea.x * hitArea.relativeTo.dir;
                                    }
                                    var e1Cx3: Int;
                                    e1Cx3 = e1.cx;
                                    var e1Cx4: Float;
                                    e1Cx4 = e1.cx;
                                    var e1Xr2: Float;
                                    e1Xr2 = e1.xr;
                                    var value7: Float;
                                    value7 = (e1Cx4 + e1.xr) * 24.0;
                                    var e1Radius2: Float;
                                    e1Radius2 = e1.radius;
                                    var value8: Float;
                                    value8 = value7 + e1.radius;
                                    var widPx3: Float;
                                    widPx3 = hitArea.widPx;
                                    flag2 = value5 < value8 + hitArea.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    flag2 = false;
                                }
                                var flag3: Bool;
                                if (flag2) {
                                    var value9: Float;
                                    if (hitArea.relativeTo == null) {
                                        value9 = hitArea.y;
                                    } else {
                                        var relativeTo6: Entity;
                                        relativeTo6 = hitArea.relativeTo;
                                        if (hitArea.relativeTo.affects[0].length > 0) {
                                            var relativeTo7: Entity;
                                            relativeTo7 = hitArea.relativeTo;
                                            var cy2: Int;
                                            cy2 = relativeTo7.cy;
                                            var cy3: Float;
                                            cy3 = relativeTo7.cy;
                                            var yr2: Float;
                                            yr2 = relativeTo7.yr;
                                            var value10: Float;
                                            value10 = (cy3 + relativeTo7.yr) * 24.0;
                                            var relativeTo8: Entity;
                                            relativeTo8 = hitArea.relativeTo;
                                            value9 = value10 - hitArea.relativeTo.hei * 0.5 + hitArea.y;
                                        } else {
                                            var relativeTo9: Entity;
                                            relativeTo9 = hitArea.relativeTo;
                                            var cy4: Int;
                                            cy4 = relativeTo9.cy;
                                            var cy5: Float;
                                            cy5 = relativeTo9.cy;
                                            var yr3: Float;
                                            yr3 = relativeTo9.yr;
                                            var value11: Float;
                                            value11 = (cy5 + relativeTo9.yr) * 24.0;
                                            var hei2: Float;
                                            hei2 = relativeTo9.hei;
                                            value9 = value11 - relativeTo9.hei * 0.5 + hitArea.y;
                                        }
                                    }
                                    var e1Cy: Int;
                                    e1Cy = e1.cy;
                                    var e1Cy2: Float;
                                    e1Cy2 = e1.cy;
                                    var e1Yr: Float;
                                    e1Yr = e1.yr;
                                    var value12: Float;
                                    value12 = (e1Cy2 + e1.yr) * 24.0;
                                    var e1Hei: Float;
                                    e1Hei = e1.hei;
                                    var value13: Float;
                                    value13 = value12 - e1.hei * 0.5;
                                    var e1Hei2: Float;
                                    e1Hei2 = e1.hei;
                                    var value14: Float;
                                    value14 = value13 - e1.hei * 0.5;
                                    var widPx4: Float;
                                    widPx4 = hitArea.widPx;
                                    flag3 = value9 >= value14 - hitArea.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    flag3 = false;
                                }
                                if (flag3) {
                                    var value15: Float;
                                    if (hitArea.relativeTo == null) {
                                        value15 = hitArea.y;
                                    } else {
                                        var relativeTo10: Entity;
                                        relativeTo10 = hitArea.relativeTo;
                                        if (hitArea.relativeTo.affects[0].length > 0) {
                                            var relativeTo11: Entity;
                                            relativeTo11 = hitArea.relativeTo;
                                            var cy6: Int;
                                            cy6 = relativeTo11.cy;
                                            var cy7: Float;
                                            cy7 = relativeTo11.cy;
                                            var yr4: Float;
                                            yr4 = relativeTo11.yr;
                                            var value16: Float;
                                            value16 = (cy7 + relativeTo11.yr) * 24.0;
                                            var relativeTo12: Entity;
                                            relativeTo12 = hitArea.relativeTo;
                                            value15 = value16 - hitArea.relativeTo.hei * 0.5 + hitArea.y;
                                        } else {
                                            var relativeTo13: Entity;
                                            relativeTo13 = hitArea.relativeTo;
                                            var cy8: Int;
                                            cy8 = relativeTo13.cy;
                                            var cy9: Float;
                                            cy9 = relativeTo13.cy;
                                            var yr5: Float;
                                            yr5 = relativeTo13.yr;
                                            var value17: Float;
                                            value17 = (cy9 + relativeTo13.yr) * 24.0;
                                            var hei3: Float;
                                            hei3 = relativeTo13.hei;
                                            value15 = value17 - relativeTo13.hei * 0.5 + hitArea.y;
                                        }
                                    }
                                    var e1Cy3: Int;
                                    e1Cy3 = e1.cy;
                                    var e1Cy4: Float;
                                    e1Cy4 = e1.cy;
                                    var e1Yr2: Float;
                                    e1Yr2 = e1.yr;
                                    var value18: Float;
                                    value18 = (e1Cy4 + e1.yr) * 24.0;
                                    var e1Hei3: Float;
                                    e1Hei3 = e1.hei;
                                    var value19: Float;
                                    value19 = value18 - e1.hei * 0.5;
                                    var e1Hei4: Float;
                                    e1Hei4 = e1.hei;
                                    var value20: Float;
                                    value20 = value19 + e1.hei * 0.5;
                                    var widPx5: Float;
                                    widPx5 = hitArea.widPx;
                                    flag = value15 < value20 + hitArea.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    flag = false;
                                }
                            } else {
                                var value21: Float;
                                if (hitArea.relativeTo == null) {
                                    value21 = hitArea.x;
                                } else {
                                    var relativeTo14: Entity;
                                    relativeTo14 = hitArea.relativeTo;
                                    var cx6: Int;
                                    cx6 = relativeTo14.cx;
                                    var cx7: Float;
                                    cx7 = relativeTo14.cx;
                                    var xr4: Float;
                                    xr4 = relativeTo14.xr;
                                    var value22: Float;
                                    value22 = (cx7 + relativeTo14.xr) * 24.0;
                                    var relativeTo15: Entity;
                                    relativeTo15 = hitArea.relativeTo;
                                    value21 = value22 + hitArea.x * hitArea.relativeTo.dir;
                                }
                                var e1Cx5: Int;
                                e1Cx5 = e1.cx;
                                var e1Cx6: Float;
                                e1Cx6 = e1.cx;
                                var e1Xr3: Float;
                                e1Xr3 = e1.xr;
                                var value23: Float;
                                value23 = (e1Cx6 + e1.xr) * 24.0;
                                var e1Radius3: Float;
                                e1Radius3 = e1.radius;
                                var value24: Float;
                                value24 = value23 - e1.radius;
                                var widPx6: Float;
                                widPx6 = hitArea.widPx;
                                var flag4: Bool;
                                if (value21 >= value24 - hitArea.widPx * 0.5) {
                                    var value25: Float;
                                    if (hitArea.relativeTo == null) {
                                        value25 = hitArea.x;
                                    } else {
                                        var relativeTo16: Entity;
                                        relativeTo16 = hitArea.relativeTo;
                                        var cx8: Int;
                                        cx8 = relativeTo16.cx;
                                        var cx9: Float;
                                        cx9 = relativeTo16.cx;
                                        var xr5: Float;
                                        xr5 = relativeTo16.xr;
                                        var value26: Float;
                                        value26 = (cx9 + relativeTo16.xr) * 24.0;
                                        var relativeTo17: Entity;
                                        relativeTo17 = hitArea.relativeTo;
                                        value25 = value26 + hitArea.x * hitArea.relativeTo.dir;
                                    }
                                    var e1Cx7: Int;
                                    e1Cx7 = e1.cx;
                                    var e1Cx8: Float;
                                    e1Cx8 = e1.cx;
                                    var e1Xr4: Float;
                                    e1Xr4 = e1.xr;
                                    var value27: Float;
                                    value27 = (e1Cx8 + e1.xr) * 24.0;
                                    var e1Radius4: Float;
                                    e1Radius4 = e1.radius;
                                    var value28: Float;
                                    value28 = value27 + e1.radius;
                                    var widPx7: Float;
                                    widPx7 = hitArea.widPx;
                                    flag4 = value25 < value28 + hitArea.widPx * 0.5;
                                } else {
                                    flag4 = false;
                                }
                                var flag5: Bool;
                                if (flag4) {
                                    var value29: Float;
                                    if (hitArea.relativeTo == null) {
                                        value29 = hitArea.y;
                                    } else {
                                        var relativeTo18: Entity;
                                        relativeTo18 = hitArea.relativeTo;
                                        if (hitArea.relativeTo.affects[0].length > 0) {
                                            var relativeTo19: Entity;
                                            relativeTo19 = hitArea.relativeTo;
                                            var cy10: Int;
                                            cy10 = relativeTo19.cy;
                                            var cy11: Float;
                                            cy11 = relativeTo19.cy;
                                            var yr6: Float;
                                            yr6 = relativeTo19.yr;
                                            var value30: Float;
                                            value30 = (cy11 + relativeTo19.yr) * 24.0;
                                            var relativeTo20: Entity;
                                            relativeTo20 = hitArea.relativeTo;
                                            value29 = value30 - hitArea.relativeTo.hei * 0.5 + hitArea.y;
                                        } else {
                                            var relativeTo21: Entity;
                                            relativeTo21 = hitArea.relativeTo;
                                            var cy12: Int;
                                            cy12 = relativeTo21.cy;
                                            var cy13: Float;
                                            cy13 = relativeTo21.cy;
                                            var yr7: Float;
                                            yr7 = relativeTo21.yr;
                                            var value31: Float;
                                            value31 = (cy13 + relativeTo21.yr) * 24.0;
                                            var hei4: Float;
                                            hei4 = relativeTo21.hei;
                                            value29 = value31 - relativeTo21.hei * 0.5 + hitArea.y;
                                        }
                                    }
                                    var e1Cy5: Int;
                                    e1Cy5 = e1.cy;
                                    var e1Cy6: Float;
                                    e1Cy6 = e1.cy;
                                    var e1Yr3: Float;
                                    e1Yr3 = e1.yr;
                                    var value32: Float;
                                    value32 = (e1Cy6 + e1.yr) * 24.0;
                                    var e1Hei5: Float;
                                    e1Hei5 = e1.hei;
                                    var value33: Float;
                                    value33 = value32 - e1.hei * 0.5;
                                    var e1Hei6: Float;
                                    e1Hei6 = e1.hei;
                                    var value34: Float;
                                    value34 = value33 - e1.hei * 0.5;
                                    var heiPx2: Float;
                                    heiPx2 = hitArea.heiPx;
                                    flag5 = value29 >= value34 - hitArea.heiPx * 0.5;
                                } else {
                                    flag5 = false;
                                }
                                if (flag5) {
                                    var value35: Float;
                                    if (hitArea.relativeTo == null) {
                                        value35 = hitArea.y;
                                    } else {
                                        var relativeTo22: Entity;
                                        relativeTo22 = hitArea.relativeTo;
                                        if (hitArea.relativeTo.affects[0].length > 0) {
                                            var relativeTo23: Entity;
                                            relativeTo23 = hitArea.relativeTo;
                                            var cy14: Int;
                                            cy14 = relativeTo23.cy;
                                            var cy15: Float;
                                            cy15 = relativeTo23.cy;
                                            var yr8: Float;
                                            yr8 = relativeTo23.yr;
                                            var value36: Float;
                                            value36 = (cy15 + relativeTo23.yr) * 24.0;
                                            var relativeTo24: Entity;
                                            relativeTo24 = hitArea.relativeTo;
                                            value35 = value36 - hitArea.relativeTo.hei * 0.5 + hitArea.y;
                                        } else {
                                            var relativeTo25: Entity;
                                            relativeTo25 = hitArea.relativeTo;
                                            var cy16: Int;
                                            cy16 = relativeTo25.cy;
                                            var cy17: Float;
                                            cy17 = relativeTo25.cy;
                                            var yr9: Float;
                                            yr9 = relativeTo25.yr;
                                            var value37: Float;
                                            value37 = (cy17 + relativeTo25.yr) * 24.0;
                                            var hei5: Float;
                                            hei5 = relativeTo25.hei;
                                            value35 = value37 - relativeTo25.hei * 0.5 + hitArea.y;
                                        }
                                    }
                                    var e1Cy7: Int;
                                    e1Cy7 = e1.cy;
                                    var e1Cy8: Float;
                                    e1Cy8 = e1.cy;
                                    var e1Yr4: Float;
                                    e1Yr4 = e1.yr;
                                    var value38: Float;
                                    value38 = (e1Cy8 + e1.yr) * 24.0;
                                    var e1Hei7: Float;
                                    e1Hei7 = e1.hei;
                                    var value39: Float;
                                    value39 = value38 - e1.hei * 0.5;
                                    var e1Hei8: Float;
                                    e1Hei8 = e1.hei;
                                    var value40: Float;
                                    value40 = value39 + e1.hei * 0.5;
                                    var heiPx3: Float;
                                    heiPx3 = hitArea.heiPx;
                                    flag = value35 < value40 + hitArea.heiPx * 0.5;
                                } else {
                                    flag = false;
                                }
                            }
                        } else {
                            if (hitArea.isCircle) {
                                var value41: Float;
                                if (hitArea.relativeTo == null) {
                                    value41 = hitArea.x;
                                } else {
                                    var relativeTo26: Entity;
                                    relativeTo26 = hitArea.relativeTo;
                                    var cx10: Int;
                                    cx10 = relativeTo26.cx;
                                    var cx11: Float;
                                    cx11 = relativeTo26.cx;
                                    var xr6: Float;
                                    xr6 = relativeTo26.xr;
                                    var value42: Float;
                                    value42 = cx11 + relativeTo26.xr;
                                    var relativeTo27: Entity;
                                    relativeTo27 = hitArea.relativeTo;
                                    value41 = value42 * 24.0 + hitArea.x * hitArea.relativeTo.dir;
                                }
                                var value43: Float;
                                if (hitArea.relativeTo == null) {
                                    value43 = hitArea.y;
                                } else {
                                    var relativeTo28: Entity;
                                    relativeTo28 = hitArea.relativeTo;
                                    if (hitArea.relativeTo.affects[0].length > 0) {
                                        var relativeTo29: Entity;
                                        relativeTo29 = hitArea.relativeTo;
                                        var cy18: Int;
                                        cy18 = relativeTo29.cy;
                                        var cy19: Float;
                                        cy19 = relativeTo29.cy;
                                        var yr10: Float;
                                        yr10 = relativeTo29.yr;
                                        var value44: Float;
                                        value44 = cy19 + relativeTo29.yr;
                                        var relativeTo30: Entity;
                                        relativeTo30 = hitArea.relativeTo;
                                        value43 = value44 * 24.0 - hitArea.relativeTo.hei * 0.5 + hitArea.y;
                                    } else {
                                        var relativeTo31: Entity;
                                        relativeTo31 = hitArea.relativeTo;
                                        var cy20: Int;
                                        cy20 = relativeTo31.cy;
                                        var cy21: Float;
                                        cy21 = relativeTo31.cy;
                                        var yr11: Float;
                                        yr11 = relativeTo31.yr;
                                        var value45: Float;
                                        value45 = cy21 + relativeTo31.yr;
                                        var hei6: Float;
                                        hei6 = relativeTo31.hei;
                                        value43 = value45 * 24.0 - relativeTo31.hei * 0.5 + hitArea.y;
                                    }
                                }
                                var e1Cx9: Int;
                                e1Cx9 = e1.cx;
                                var e1Cx10: Float;
                                e1Cx10 = e1.cx;
                                var e1Xr5: Float;
                                e1Xr5 = e1.xr;
                                var value46: Float;
                                value46 = (e1Cx10 + e1.xr) * 24.0;
                                var e1Cy9: Int;
                                e1Cy9 = e1.cy;
                                var e1Cy10: Float;
                                e1Cy10 = e1.cy;
                                var e1Yr5: Float;
                                e1Yr5 = e1.yr;
                                var value47: Float;
                                value47 = (e1Cy10 + e1.yr) * 24.0;
                                var e1Hei9: Float;
                                e1Hei9 = e1.hei;
                                var value48: Float;
                                value48 = value47 - e1.hei * 0.5;
                                var widPx8: Float;
                                widPx8 = hitArea.widPx;
                                var value49: Float;
                                value49 = hitArea.widPx / 24.0 * 24.0 * 0.5;
                                var e1Radius5: Float;
                                e1Radius5 = e1.radius;
                                var value50: Float;
                                value50 = value49 + e1.radius;
                                var widPx9: Float;
                                widPx9 = hitArea.widPx;
                                var value51: Float;
                                value51 = hitArea.widPx / 24.0;
                                var e1Radius6: Float;
                                e1Radius6 = e1.radius;
                                flag = (value41 - value46) * (value41 - value46) + (value43 - value48) * (value43 - value48) <= value50 * (value51 * 24.0 * 0.5 + e1.radius);
                            } else {
                                var value52: Float;
                                if (hitArea.relativeTo == null) {
                                    value52 = hitArea.x;
                                } else {
                                    var relativeTo32: Entity;
                                    relativeTo32 = hitArea.relativeTo;
                                    var cx12: Int;
                                    cx12 = relativeTo32.cx;
                                    var cx13: Float;
                                    cx13 = relativeTo32.cx;
                                    var xr7: Float;
                                    xr7 = relativeTo32.xr;
                                    var value53: Float;
                                    value53 = cx13 + relativeTo32.xr;
                                    var relativeTo33: Entity;
                                    relativeTo33 = hitArea.relativeTo;
                                    value52 = value53 * 24.0 + hitArea.x * hitArea.relativeTo.dir;
                                }
                                var e1Cx11: Int;
                                e1Cx11 = e1.cx;
                                var e1Cx12: Float;
                                e1Cx12 = e1.cx;
                                var e1Xr6: Float;
                                e1Xr6 = e1.xr;
                                var value54: Float;
                                value54 = (e1Cx12 + e1.xr) * 24.0;
                                var widPx10: Float;
                                widPx10 = hitArea.widPx;
                                var value55: Float;
                                value55 = value52 - hitArea.widPx * 0.5;
                                var e1Radius7: Float;
                                e1Radius7 = e1.radius;
                                var flag6: Bool;
                                if (value54 >= value55 - e1.radius * 0.75) {
                                    var value56: Float;
                                    if (hitArea.relativeTo == null) {
                                        value56 = hitArea.x;
                                    } else {
                                        var relativeTo34: Entity;
                                        relativeTo34 = hitArea.relativeTo;
                                        var cx14: Int;
                                        cx14 = relativeTo34.cx;
                                        var cx15: Float;
                                        cx15 = relativeTo34.cx;
                                        var xr8: Float;
                                        xr8 = relativeTo34.xr;
                                        var value57: Float;
                                        value57 = cx15 + relativeTo34.xr;
                                        var relativeTo35: Entity;
                                        relativeTo35 = hitArea.relativeTo;
                                        value56 = value57 * 24.0 + hitArea.x * hitArea.relativeTo.dir;
                                    }
                                    var e1Cx13: Int;
                                    e1Cx13 = e1.cx;
                                    var e1Cx14: Float;
                                    e1Cx14 = e1.cx;
                                    var e1Xr7: Float;
                                    e1Xr7 = e1.xr;
                                    var value58: Float;
                                    value58 = e1Cx14 + e1.xr;
                                    var widPx11: Float;
                                    widPx11 = hitArea.widPx;
                                    var value59: Float;
                                    value59 = value56 + hitArea.widPx * 0.5;
                                    var e1Radius8: Float;
                                    e1Radius8 = e1.radius;
                                    flag6 = value58 * 24.0 < value59 + e1.radius * 0.75;
                                } else {
                                    flag6 = false;
                                }
                                var flag7: Bool;
                                if (flag6) {
                                    var value60: Float;
                                    if (hitArea.relativeTo == null) {
                                        value60 = hitArea.y;
                                    } else {
                                        var relativeTo36: Entity;
                                        relativeTo36 = hitArea.relativeTo;
                                        if (hitArea.relativeTo.affects[0].length > 0) {
                                            var relativeTo37: Entity;
                                            relativeTo37 = hitArea.relativeTo;
                                            var cy22: Int;
                                            cy22 = relativeTo37.cy;
                                            var cy23: Float;
                                            cy23 = relativeTo37.cy;
                                            var yr12: Float;
                                            yr12 = relativeTo37.yr;
                                            var value61: Float;
                                            value61 = cy23 + relativeTo37.yr;
                                            var relativeTo38: Entity;
                                            relativeTo38 = hitArea.relativeTo;
                                            value60 = value61 * 24.0 - hitArea.relativeTo.hei * 0.5 + hitArea.y;
                                        } else {
                                            var relativeTo39: Entity;
                                            relativeTo39 = hitArea.relativeTo;
                                            var cy24: Int;
                                            cy24 = relativeTo39.cy;
                                            var cy25: Float;
                                            cy25 = relativeTo39.cy;
                                            var yr13: Float;
                                            yr13 = relativeTo39.yr;
                                            var value62: Float;
                                            value62 = cy25 + relativeTo39.yr;
                                            var hei7: Float;
                                            hei7 = relativeTo39.hei;
                                            value60 = value62 * 24.0 - relativeTo39.hei * 0.5 + hitArea.y;
                                        }
                                    }
                                    var e1Cy11: Int;
                                    e1Cy11 = e1.cy;
                                    var e1Cy12: Float;
                                    e1Cy12 = e1.cy;
                                    var e1Yr6: Float;
                                    e1Yr6 = e1.yr;
                                    var value63: Float;
                                    value63 = (e1Cy12 + e1.yr) * 24.0;
                                    var e1Hei10: Float;
                                    e1Hei10 = e1.hei;
                                    var value64: Float;
                                    value64 = value63 - e1.hei * 0.5;
                                    var heiPx4: Float;
                                    heiPx4 = hitArea.heiPx;
                                    var value65: Float;
                                    value65 = value60 - hitArea.heiPx * 0.5;
                                    var e1Radius9: Float;
                                    e1Radius9 = e1.radius;
                                    flag7 = value64 >= value65 - e1.radius * 0.75;
                                } else {
                                    flag7 = false;
                                }
                                if (flag7) {
                                    var value66: Float;
                                    if (hitArea.relativeTo == null) {
                                        value66 = hitArea.y;
                                    } else {
                                        var relativeTo40: Entity;
                                        relativeTo40 = hitArea.relativeTo;
                                        if (hitArea.relativeTo.affects[0].length > 0) {
                                            var relativeTo41: Entity;
                                            relativeTo41 = hitArea.relativeTo;
                                            var cy26: Int;
                                            cy26 = relativeTo41.cy;
                                            var cy27: Float;
                                            cy27 = relativeTo41.cy;
                                            var yr14: Float;
                                            yr14 = relativeTo41.yr;
                                            var value67: Float;
                                            value67 = cy27 + relativeTo41.yr;
                                            var relativeTo42: Entity;
                                            relativeTo42 = hitArea.relativeTo;
                                            value66 = value67 * 24.0 - hitArea.relativeTo.hei * 0.5 + hitArea.y;
                                        } else {
                                            var relativeTo43: Entity;
                                            relativeTo43 = hitArea.relativeTo;
                                            var cy28: Int;
                                            cy28 = relativeTo43.cy;
                                            var cy29: Float;
                                            cy29 = relativeTo43.cy;
                                            var yr15: Float;
                                            yr15 = relativeTo43.yr;
                                            var value68: Float;
                                            value68 = cy29 + relativeTo43.yr;
                                            var hei8: Float;
                                            hei8 = relativeTo43.hei;
                                            value66 = value68 * 24.0 - relativeTo43.hei * 0.5 + hitArea.y;
                                        }
                                    }
                                    var e1Cy13: Int;
                                    e1Cy13 = e1.cy;
                                    var e1Cy14: Float;
                                    e1Cy14 = e1.cy;
                                    var e1Yr7: Float;
                                    e1Yr7 = e1.yr;
                                    var value69: Float;
                                    value69 = (e1Cy14 + e1.yr) * 24.0;
                                    var e1Hei11: Float;
                                    e1Hei11 = e1.hei;
                                    var value70: Float;
                                    value70 = value69 - e1.hei * 0.5;
                                    var heiPx5: Float;
                                    heiPx5 = hitArea.heiPx;
                                    var value71: Float;
                                    value71 = value66 + hitArea.heiPx * 0.5;
                                    var e1Radius10: Float;
                                    e1Radius10 = e1.radius;
                                    flag = value70 < value71 + e1.radius * 0.75;
                                } else {
                                    flag = false;
                                }
                            }
                        }
                    } else {
                        flag = false;
                    }
                } else {
                    flag = false;
                }
                var flag8: Bool;
                if (flag && !e1.cd.fastCheck.exists(1478492160)) {
                    var owner5: en.Hero;
                    owner5 = this.owner;
                    var is2: Bool;
                    is2 = Std.is(e1, en.inter.Door);
                    var flag10: Bool;
                    if (!is2 && !Std.is(e1, en.active.EtheralDoorSocle)) {
                        flag10 = false;
                    } else {
                        var levelMap: LevelMap = (owner5._level == null ? null : owner5._level.map);
                        var e1Cx15: Int;
                        e1Cx15 = e1.cx;
                        var e1Cy15: Int;
                        e1Cy15 = e1.cy;
                        if (e1Cx15 >= 0 && e1Cx15 < levelMap.wid && e1Cy15 >= 0 && e1Cy15 < levelMap.hei) {
                            var wid2: Int;
                            wid2 = levelMap.wid;
                            flag10 = levelMap.collisions[e1Cx15 + e1Cy15 * levelMap.wid] & 1 != 0;
                        } else {
                            flag10 = true;
                        }
                    }
                    if (flag10) {
                        var e1Cx16: Int;
                        e1Cx16 = e1.cx;
                        var n3: Int;
                        n3 = e1.cx - 1;
                        var e1Cy16: Int;
                        e1Cy16 = e1.cy;
                        flag8 = owner5.sightCheckCase(n3, e1.cy, (null : Null<Int>)) || owner5.sightCheckCase(e1.cx + 1, e1.cy, (null : Null<Int>));
                    } else {
                        var cx16: Int;
                        cx16 = owner5.cx;
                        var cx17: Float;
                        cx17 = owner5.cx;
                        var xr9: Float;
                        xr9 = owner5.xr;
                        var n4: Int;
                        n4 = Std.int((cx17 + owner5.xr) * 24.0 / 24.0);
                        var cy30: Int;
                        cy30 = owner5.cy;
                        var cy31: Float;
                        cy31 = owner5.cy;
                        var yr16: Float;
                        yr16 = owner5.yr;
                        var value72: Float;
                        value72 = (cy31 + owner5.yr) * 24.0;
                        var hei9: Float;
                        hei9 = owner5.hei;
                        var n5: Int;
                        n5 = Std.int((value72 - owner5.hei * 0.5) / 24.0);
                        var e1Cx17: Int;
                        e1Cx17 = e1.cx;
                        var e1Cx18: Float;
                        e1Cx18 = e1.cx;
                        var e1Xr8: Float;
                        e1Xr8 = e1.xr;
                        var n6: Int;
                        n6 = Std.int((e1Cx18 + e1.xr) * 24.0 / 24.0);
                        var e1Cy17: Int;
                        e1Cy17 = e1.cy;
                        var e1Cy18: Float;
                        e1Cy18 = e1.cy;
                        var e1Yr8: Float;
                        e1Yr8 = e1.yr;
                        var value73: Float;
                        value73 = (e1Cy18 + e1.yr) * 24.0;
                        var e1Hei12: Float;
                        e1Hei12 = e1.hei;
                        var n7: Int;
                        n7 = Std.int((value73 - e1.hei * 0.5) / 24.0);
                        if (pickLimit != null) {
                            var n8: Int;
                            n8 = n4;
                            var n: Int;
                            n = n5;
                            var n2: Int;
                            n2 = n6;
                            var n9: Int;
                            n9 = n7;
                            var levelMap3: LevelMap = (owner5._level == null ? null : owner5._level.map);
                            var levelMap2: LevelMap;
                            var collisions: Array<Int>;
                            var wid: Int;
                            var n11: Int;
                            var collision: Int;
                            var flag9: Bool;
                            if (n4 >= 0 && n4 < levelMap3.wid && n5 >= 0 && n5 < levelMap3.hei) {
                                var flag14: Bool;
                                if (n4 >= 0 && n4 < levelMap3.wid && n5 >= 0 && n5 < levelMap3.hei) {
                                    var wid3: Int;
                                    wid3 = levelMap3.wid;
                                    flag14 = levelMap3.collisions[n4 + n5 * levelMap3.wid] & 1 != 0;
                                } else {
                                    flag14 = true;
                                }
                                if (flag14) {
                                    var wid5: Int;
                                    wid5 = levelMap3.wid;
                                    if (levelMap3.collisions[n4 + n5 * levelMap3.wid] & 4 == 0) {
                                        if (pickFlag) {
                                            if (owner5._level == null) {
                                                levelMap2 = null;
                                            } else {
                                                levelMap2 = owner5._level.map;
                                            }
                                            if (n4 >= 0 && n4 < levelMap2.wid && n5 >= 0 && n5 < levelMap2.hei) {
                                                collisions = cast levelMap2.collisions;
                                                wid = levelMap2.wid;
                                                n11 = n4 + n5 * wid;
                                                collision = collisions[n11];
                                                if (collision & 8 != 0) {
                                                    if (levelMap2.hasColl(n4, n5 + 1)) {
                                                        flag9 = n4 >= 0 && n4 < levelMap2.wid && n5 - 1 >= 0 && n5 - 1 < levelMap2.hei && levelMap2.collisions[n4 + (n5 - 1) * levelMap2.wid] & 512 != 0;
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
                                } else {
                                    flag9 = true;
                                }
                            } else {
                                if (pickFlag) {
                                    if (owner5._level == null) {
                                        levelMap2 = null;
                                    } else {
                                        levelMap2 = owner5._level.map;
                                    }
                                    if (n4 >= 0 && n4 < levelMap2.wid && n5 >= 0 && n5 < levelMap2.hei) {
                                        collisions = cast levelMap2.collisions;
                                        wid = levelMap2.wid;
                                        n11 = n4 + n5 * wid;
                                        collision = collisions[n11];
                                        if (collision & 8 != 0) {
                                            if (levelMap2.hasColl(n4, n5 + 1)) {
                                                flag9 = n4 >= 0 && n4 < levelMap2.wid && n5 - 1 >= 0 && n5 - 1 < levelMap2.hei && levelMap2.collisions[n4 + (n5 - 1) * levelMap2.wid] & 512 != 0;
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
                            }
                            var flag11: Bool;
                            if (!flag9) {
                                var levelMap4: LevelMap = (owner5._level == null ? null : owner5._level.map);
                                var pickLimit2: Int;
                                pickLimit2 = cast(pickLimit, Int);
                                var wid6: Int;
                                wid6 = levelMap4.wid;
                                var n12: Int;
                                n12 = n4 + n5 * levelMap4.wid;
                                if (n12 >= levelMap4.fastSpots.length) {
                                    flag11 = false;
                                } else {
                                    var fastSpots2: Array<SpotFlags>;
                                    fastSpots2 = cast levelMap4.fastSpots;
                                    var fastSpot: SpotFlags;
                                    fastSpot = levelMap4.fastSpots[n12];
                                    if (fastSpot != null && (pickLimit2 > 31 ? fastSpot.high : fastSpot.low) & 1 << pickLimit2 != 0) { flag11 = true; } else { flag11 = false; }
                                }
                            } else {
                                flag11 = true;
                            }
                            var flag15: Bool;
                            if (flag11) {
                                var levelMap5: LevelMap = (owner5._level == null ? null : owner5._level.map);
                                var levelMap6: LevelMap;
                                var collisions2: Array<Int>;
                                var wid16: Int;
                                var n13: Int;
                                var collision2: Int;
                                var flag12: Bool;
                                if (n6 >= 0 && n6 < levelMap5.wid && n7 >= 0 && n7 < levelMap5.hei) {
                                    var flag17: Bool;
                                    if (n6 >= 0 && n6 < levelMap5.wid && n7 >= 0 && n7 < levelMap5.hei) {
                                        var wid7: Int;
                                        wid7 = levelMap5.wid;
                                        flag17 = levelMap5.collisions[n6 + n7 * levelMap5.wid] & 1 != 0;
                                    } else {
                                        flag17 = true;
                                    }
                                    if (flag17) {
                                        var wid8: Int;
                                        wid8 = levelMap5.wid;
                                        if (levelMap5.collisions[n6 + n7 * levelMap5.wid] & 4 == 0) {
                                            if (pickFlag) {
                                                if (owner5._level == null) {
                                                    levelMap6 = null;
                                                } else {
                                                    levelMap6 = owner5._level.map;
                                                }
                                                if (n6 >= 0 && n6 < levelMap6.wid && n7 >= 0 && n7 < levelMap6.hei) {
                                                    collisions2 = cast levelMap6.collisions;
                                                    wid16 = levelMap6.wid;
                                                    n13 = n6 + n7 * wid16;
                                                    collision2 = collisions2[n13];
                                                    if (collision2 & 8 != 0) {
                                                        if (levelMap6.hasColl(n6, n7 + 1)) {
                                                            flag12 = n6 >= 0 && n6 < levelMap6.wid && n7 - 1 >= 0 && n7 - 1 < levelMap6.hei && levelMap6.collisions[n6 + (n7 - 1) * levelMap6.wid] & 512 != 0;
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
                                    } else {
                                        flag12 = true;
                                    }
                                } else {
                                    if (pickFlag) {
                                        if (owner5._level == null) {
                                            levelMap6 = null;
                                        } else {
                                            levelMap6 = owner5._level.map;
                                        }
                                        if (n6 >= 0 && n6 < levelMap6.wid && n7 >= 0 && n7 < levelMap6.hei) {
                                            collisions2 = cast levelMap6.collisions;
                                            wid16 = levelMap6.wid;
                                            n13 = n6 + n7 * wid16;
                                            collision2 = collisions2[n13];
                                            if (collision2 & 8 != 0) {
                                                if (levelMap6.hasColl(n6, n7 + 1)) {
                                                    flag12 = n6 >= 0 && n6 < levelMap6.wid && n7 - 1 >= 0 && n7 - 1 < levelMap6.hei && levelMap6.collisions[n6 + (n7 - 1) * levelMap6.wid] & 512 != 0;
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
                                }
                                var flag13: Bool;
                                if (!flag12) {
                                    var levelMap7: LevelMap = (owner5._level == null ? null : owner5._level.map);
                                    var pickLimit3: Int;
                                    pickLimit3 = cast(pickLimit, Int);
                                    var wid9: Int;
                                    wid9 = levelMap7.wid;
                                    var n14: Int;
                                    n14 = n6 + n7 * levelMap7.wid;
                                    if (n14 >= levelMap7.fastSpots.length) {
                                        flag13 = false;
                                    } else {
                                        var fastSpots3: Array<SpotFlags>;
                                        fastSpots3 = cast levelMap7.fastSpots;
                                        var fastSpot2: SpotFlags;
                                        fastSpot2 = levelMap7.fastSpots[n14];
                                        if (fastSpot2 != null && (pickLimit3 > 31 ? fastSpot2.high : fastSpot2.low) & 1 << pickLimit3 != 0) { flag13 = true; } else { flag13 = false; }
                                    }
                                } else {
                                    flag13 = true;
                                }
                                flag15 = !flag13;
                            } else {
                                flag15 = true;
                            }
                            if (flag15) {
                                flag8 = false;
                            } else {
                                var n15: Int;
                                n15 = n7 - n5;
                                var n16: Int;
                                n16 = n6 - n4;
                                var n17: Int;
                                n17 = (n15 < 0 ? -n15 : n15);
                                var n18: Int;
                                n18 = (n16 < 0 ? -n16 : n16);
                                var flag19: Bool;
                                flag19 = n17 > n18;
                                if (flag19) {
                                    n8 = n5;
                                    n = n4;
                                    n2 = n7;
                                    n9 = n6;
                                }
                                if (n2 < n8) {
                                    var n19: Int;
                                    n19 = n8;
                                    n8 = n2;
                                    n2 = n19;
                                    var n20: Int;
                                    n20 = n;
                                    n = n9;
                                    n9 = n20;
                                }
                                var n21: Int;
                                n21 = n2 - n8;
                                var n22: Int;
                                n22 = n9 - n;
                                var n23: Int;
                                var n24: Int = (n22 < 0 ? -n22 : n22);
                                n23 = Math.floor(n24);
                                var n25: Int;
                                n25 = Math.floor(n21 / 2.0);
                                var n10: Int;
                                n10 = n;
                                var n26: Int;
                                n26 = (n < n9 ? 1 : -1);
                                var flag20: Bool;
                                flag20 = true;
                                if (flag19) {
                                    var n27: Int;
                                    n27 = n2 + 1;
                                    for (i in n8...n27) {
                                        var levelMap8: LevelMap = (owner5._level == null ? null : owner5._level.map);
                                        var levelMap9: LevelMap;
                                        var collisions3: Array<Int>;
                                        var wid17: Int;
                                        var n28: Int;
                                        var collision3: Int;
                                        var flag18: Bool;
                                        if (n10 >= 0 && n10 < levelMap8.wid && i >= 0 && i < levelMap8.hei) {
                                            var flag21: Bool;
                                            if (n10 >= 0 && n10 < levelMap8.wid && i >= 0 && i < levelMap8.hei) {
                                                var wid4: Int;
                                                wid4 = levelMap8.wid;
                                                flag21 = levelMap8.collisions[n10 + i * levelMap8.wid] & 1 != 0;
                                            } else {
                                                flag21 = true;
                                            }
                                            if (flag21) {
                                                var wid10: Int;
                                                wid10 = levelMap8.wid;
                                                if (levelMap8.collisions[n10 + i * levelMap8.wid] & 4 == 0) {
                                                    if (pickFlag) {
                                                        if (owner5._level == null) {
                                                            levelMap9 = null;
                                                        } else {
                                                            levelMap9 = owner5._level.map;
                                                        }
                                                        if (n10 >= 0 && n10 < levelMap9.wid && i >= 0 && i < levelMap9.hei) {
                                                            collisions3 = cast levelMap9.collisions;
                                                            wid17 = levelMap9.wid;
                                                            n28 = n10 + i * wid17;
                                                            collision3 = collisions3[n28];
                                                            if (collision3 & 8 != 0) {
                                                                if (levelMap9.hasColl(n10, i + 1)) {
                                                                    flag18 = n10 >= 0 && n10 < levelMap9.wid && i - 1 >= 0 && i - 1 < levelMap9.hei && levelMap9.collisions[n10 + (i - 1) * levelMap9.wid] & 512 != 0;
                                                                } else {
                                                                    flag18 = true;
                                                                }
                                                            } else {
                                                                flag18 = false;
                                                            }
                                                        } else {
                                                            flag18 = false;
                                                        }
                                                    } else {
                                                        flag18 = false;
                                                    }
                                                } else {
                                                    flag18 = true;
                                                }
                                            } else {
                                                flag18 = true;
                                            }
                                        } else {
                                            if (pickFlag) {
                                                if (owner5._level == null) {
                                                    levelMap9 = null;
                                                } else {
                                                    levelMap9 = owner5._level.map;
                                                }
                                                if (n10 >= 0 && n10 < levelMap9.wid && i >= 0 && i < levelMap9.hei) {
                                                    collisions3 = cast levelMap9.collisions;
                                                    wid17 = levelMap9.wid;
                                                    n28 = n10 + i * wid17;
                                                    collision3 = collisions3[n28];
                                                    if (collision3 & 8 != 0) {
                                                        if (levelMap9.hasColl(n10, i + 1)) {
                                                            flag18 = n10 >= 0 && n10 < levelMap9.wid && i - 1 >= 0 && i - 1 < levelMap9.hei && levelMap9.collisions[n10 + (i - 1) * levelMap9.wid] & 512 != 0;
                                                        } else {
                                                            flag18 = true;
                                                        }
                                                    } else {
                                                        flag18 = false;
                                                    }
                                                } else {
                                                    flag18 = false;
                                                }
                                            } else {
                                                flag18 = false;
                                            }
                                        }
                                        var flag16: Bool;
                                        if (!flag18) {
                                            var levelMap10: LevelMap = (owner5._level == null ? null : owner5._level.map);
                                            var pickLimit4: Int;
                                            pickLimit4 = cast(pickLimit, Int);
                                            var wid11: Int;
                                            wid11 = levelMap10.wid;
                                            var n29: Int;
                                            n29 = n10 + i * levelMap10.wid;
                                            if (n29 >= levelMap10.fastSpots.length) {
                                                flag16 = false;
                                            } else {
                                                var fastSpots4: Array<SpotFlags>;
                                                fastSpots4 = cast levelMap10.fastSpots;
                                                var fastSpot3: SpotFlags;
                                                fastSpot3 = levelMap10.fastSpots[n29];
                                                if (fastSpot3 != null && (pickLimit4 > 31 ? fastSpot3.high : fastSpot3.low) & 1 << pickLimit4 != 0) { flag16 = true; } else { flag16 = false; }
                                            }
                                        } else {
                                            flag16 = true;
                                        }
                                        if (!flag16) {
                                            flag20 = false;
                                            break;
                                        }
                                        var n30: Int;
                                        n30 = n25 - n23;
                                        n25 = n30;
                                        if (n30 < 0) {
                                            n10 += n26;
                                            n25 += n21;
                                        }
                                    }
                                } else {
                                    var n31: Int;
                                    n31 = n2 + 1;
                                    for (i2 in n8...n31) {
                                        var levelMap11: LevelMap = (owner5._level == null ? null : owner5._level.map);
                                        var levelMap12: LevelMap;
                                        var collisions4: Array<Int>;
                                        var wid18: Int;
                                        var n32: Int;
                                        var collision4: Int;
                                        var flag22: Bool;
                                        if (i2 >= 0 && i2 < levelMap11.wid && n10 >= 0 && n10 < levelMap11.hei) {
                                            var flag23: Bool;
                                            if (i2 >= 0 && i2 < levelMap11.wid && n10 >= 0 && n10 < levelMap11.hei) {
                                                var wid12: Int;
                                                wid12 = levelMap11.wid;
                                                flag23 = levelMap11.collisions[i2 + n10 * levelMap11.wid] & 1 != 0;
                                            } else {
                                                flag23 = true;
                                            }
                                            if (flag23) {
                                                var wid13: Int;
                                                wid13 = levelMap11.wid;
                                                if (levelMap11.collisions[i2 + n10 * levelMap11.wid] & 4 == 0) {
                                                    if (pickFlag) {
                                                        if (owner5._level == null) {
                                                            levelMap12 = null;
                                                        } else {
                                                            levelMap12 = owner5._level.map;
                                                        }
                                                        if (i2 >= 0 && i2 < levelMap12.wid && n10 >= 0 && n10 < levelMap12.hei) {
                                                            collisions4 = cast levelMap12.collisions;
                                                            wid18 = levelMap12.wid;
                                                            n32 = i2 + n10 * wid18;
                                                            collision4 = collisions4[n32];
                                                            if (collision4 & 8 != 0) {
                                                                if (levelMap12.hasColl(i2, n10 + 1)) {
                                                                    flag22 = i2 >= 0 && i2 < levelMap12.wid && n10 - 1 >= 0 && n10 - 1 < levelMap12.hei && levelMap12.collisions[i2 + (n10 - 1) * levelMap12.wid] & 512 != 0;
                                                                } else {
                                                                    flag22 = true;
                                                                }
                                                            } else {
                                                                flag22 = false;
                                                            }
                                                        } else {
                                                            flag22 = false;
                                                        }
                                                    } else {
                                                        flag22 = false;
                                                    }
                                                } else {
                                                    flag22 = true;
                                                }
                                            } else {
                                                flag22 = true;
                                            }
                                        } else {
                                            if (pickFlag) {
                                                if (owner5._level == null) {
                                                    levelMap12 = null;
                                                } else {
                                                    levelMap12 = owner5._level.map;
                                                }
                                                if (i2 >= 0 && i2 < levelMap12.wid && n10 >= 0 && n10 < levelMap12.hei) {
                                                    collisions4 = cast levelMap12.collisions;
                                                    wid18 = levelMap12.wid;
                                                    n32 = i2 + n10 * wid18;
                                                    collision4 = collisions4[n32];
                                                    if (collision4 & 8 != 0) {
                                                        if (levelMap12.hasColl(i2, n10 + 1)) {
                                                            flag22 = i2 >= 0 && i2 < levelMap12.wid && n10 - 1 >= 0 && n10 - 1 < levelMap12.hei && levelMap12.collisions[i2 + (n10 - 1) * levelMap12.wid] & 512 != 0;
                                                        } else {
                                                            flag22 = true;
                                                        }
                                                    } else {
                                                        flag22 = false;
                                                    }
                                                } else {
                                                    flag22 = false;
                                                }
                                            } else {
                                                flag22 = false;
                                            }
                                        }
                                        var flag24: Bool;
                                        if (!flag22) {
                                            var levelMap13: LevelMap = (owner5._level == null ? null : owner5._level.map);
                                            var pickLimit5: Int;
                                            pickLimit5 = cast(pickLimit, Int);
                                            var wid14: Int;
                                            wid14 = levelMap13.wid;
                                            var n33: Int;
                                            n33 = i2 + n10 * levelMap13.wid;
                                            if (n33 >= levelMap13.fastSpots.length) {
                                                flag24 = false;
                                            } else {
                                                var fastSpots5: Array<SpotFlags>;
                                                fastSpots5 = cast levelMap13.fastSpots;
                                                var fastSpot4: SpotFlags;
                                                fastSpot4 = levelMap13.fastSpots[n33];
                                                if (fastSpot4 != null && (pickLimit5 > 31 ? fastSpot4.high : fastSpot4.low) & 1 << pickLimit5 != 0) { flag24 = true; } else { flag24 = false; }
                                            }
                                        } else {
                                            flag24 = true;
                                        }
                                        if (!flag24) {
                                            flag20 = false;
                                            break;
                                        }
                                        var n34: Int;
                                        n34 = n25 - n23;
                                        n25 = n34;
                                        if (n34 < 0) {
                                            n10 += n26;
                                            n25 += n21;
                                        }
                                    }
                                }
                                flag8 = flag20;
                            }
                        } else {
                            var n35: Int;
                            n35 = n4;
                            var n36: Int;
                            n36 = n5;
                            var n37: Int;
                            n37 = n6;
                            var n38: Int;
                            n38 = n7;
                            var isPositionEmptyWithoutOneWay: ((Int, Int) -> Bool) = (pickFlag ? owner5.isPositionEmptyWithoutOneWay : owner5.isPositionEmpty);
                            if (isPositionEmptyWithoutOneWay(n4, n5) && isPositionEmptyWithoutOneWay(n6, n7)) {
                                var n39: Int;
                                n39 = n7 - n5;
                                var n40: Int;
                                n40 = n6 - n4;
                                var n41: Int;
                                n41 = (n39 < 0 ? -n39 : n39);
                                var n42: Int;
                                n42 = (n40 < 0 ? -n40 : n40);
                                var flag25: Bool;
                                flag25 = n41 > n42;
                                if (flag25) {
                                    n35 = n5;
                                    n36 = n4;
                                    n37 = n7;
                                    n38 = n6;
                                }
                                if (n37 < n35) {
                                    var n43: Int;
                                    n43 = n35;
                                    n35 = n37;
                                    n37 = n43;
                                    var n44: Int;
                                    n44 = n36;
                                    n36 = n38;
                                    n38 = n44;
                                }
                                var n45: Int;
                                n45 = n37 - n35;
                                var n46: Int;
                                n46 = n38 - n36;
                                var n47: Int;
                                var n48: Int = (n46 < 0 ? -n46 : n46);
                                n47 = Math.floor(n48);
                                var n49: Int;
                                n49 = Math.floor(n45 / 2.0);
                                var n50: Int;
                                n50 = n36;
                                var n51: Int;
                                n51 = (n36 < n38 ? 1 : -1);
                                var flag26: Bool;
                                flag26 = true;
                                if (flag25) {
                                    var n52: Int;
                                    n52 = n37 + 1;
                                    for (i3 in n35...n52) {
                                        var flag27: Bool;
                                        flag27 = isPositionEmptyWithoutOneWay(n50, i3);
                                        if (!flag27) {
                                            flag26 = false;
                                            break;
                                        }
                                        var n53: Int;
                                        n53 = n49 - n47;
                                        n49 = n53;
                                        if (n53 < 0) {
                                            n50 += n51;
                                            n49 += n45;
                                        }
                                    }
                                } else {
                                    var n54: Int;
                                    n54 = n37 + 1;
                                    for (i4 in n35...n54) {
                                        var flag28: Bool;
                                        flag28 = isPositionEmptyWithoutOneWay(i4, n50);
                                        if (!flag28) {
                                            flag26 = false;
                                            break;
                                        }
                                        var n55: Int;
                                        n55 = n49 - n47;
                                        n49 = n55;
                                        if (n55 < 0) {
                                            n50 += n51;
                                            n49 += n45;
                                        }
                                    }
                                }
                                flag8 = flag26;
                            } else {
                                flag8 = false;
                            }
                        }
                    }
                } else {
                    flag8 = false;
                }
                if (flag8) {
                    lastHit = e1;
                    var a: tool.atk.AttackData;
                    a = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
                    var infProps: Rows.ItemRowProps;
                    infProps = inf.props;
                    var propsDps: Dynamic;
                    propsDps = inf.props.dps;
                    var propsDps3: Float;
                    if (propsDps == null) {
                        propsDps3 = 0.0;
                    } else {
                        var typeof2: Type.ValueType;
                        typeof2 = Type.typeof(propsDps);
                        switch (typeof2) {
                            case TInt, TFloat:
                                propsDps3 = cast(propsDps, Float);
                            case TBool:
                                propsDps3 = (cast(propsDps, Bool) == true ? 1.0 : 0.0);
                            case TClass(var112):
                                if (var112 != hl.types.ArrayBase) {
                                    if (var112 != String) {
                                        propsDps3 = 0.0;
                                    } else {
                                        var propsDps4: String = (propsDps == null ? null : Std.string(propsDps));
                                        propsDps3 = cast(Std.parseInt("0x" + propsDps4.substr(1, 999)), Int);
                                    }
                                } else {
                                    var propsDps2: Array<Float>;
                                    propsDps2 = propsDps;
                                    if (propsDps2.length == 1) {
                                        if (pickFlag || Cdb.NO_RANDOM) {
                                            propsDps3 = propsDps2[0];
                                        } else {
                                            var propsDp: Float;
                                            propsDp = propsDps2[0];
                                            var value74: Float;
                                            if (omitted == null) {
                                                value74 = 0.9 + Math.random() * 0.20000000000000007;
                                            } else {
                                                var seed2: Float;
                                                seed2 = null.seed;
                                                var seed: Float;
                                                seed = (null.seed * 16807.0) % 2147483647.0;
                                                null.seed = seed;
                                                value74 = 0.9 + ((Std.int(seed) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                            }
                                            var value75: Float;
                                            value75 = propsDp * value74;
                                            var typeof3: Type.ValueType;
                                            typeof3 = Type.typeof(propsDps2[0]);
                                            var tInt: Type.ValueType;
                                            tInt = Type.ValueType.TInt;
                                            var value76: Float = (typeof3 == tInt ? Std.int((value75 > 0.0 ? value75 + 0.5 : (value75 < 0.0 ? value75 - 0.5 : 0.0))) : value75);
                                            propsDps3 = value76;
                                        }
                                    } else {
                                        if (pickFlag) {
                                            propsDps3 = (propsDps2[0] + propsDps2[1]) * 0.5;
                                        } else {
                                            if (omitted == null) {
                                                var propsDp2: Float = propsDps2[0];
                                                var propsDp3: Float = propsDps2[1];
                                                propsDps3 = propsDp2 + Math.random() * (propsDp3 - propsDp2);
                                            } else {
                                                var propsDp4: Float;
                                                propsDp4 = propsDps2[0];
                                                var seed3: Float;
                                                seed3 = null.seed;
                                                var seed4: Float;
                                                seed4 = (null.seed * 16807.0) % 2147483647.0;
                                                null.seed = seed4;
                                                propsDps3 = propsDp4 + ((Std.int(seed4) & 1073741823) : Int) % 10007 / 10007.0 * (propsDps2[1] - propsDp4);
                                            }
                                        }
                                    }
                                }
                            default:
                                propsDps3 = 0.0;
                        }
                    }
                    a.overrideBaseDamage(propsDps3 * cast(inf.props.tick, Float));
                    a.removeTag(1);
                    a.addTag(14);
                    a.addTag(12);
                    var electricity: DamageType;
                    electricity = DamageType.Electricity;
                    a.dmgType = electricity;
                    var curSkillInf: Rows.StrikeRow;
                    curSkillInf = super.get_curSkillInf();
                    var breachBonus: Float;
                    breachBonus = curSkillInf.breachBonus;
                    a.breachBonus = curSkillInf.breachBonus;
                    tool.atk.AttackUtils.hit(a, lastHit);
                    var lastHitCd2: tool.Cooldown;
                    lastHitCd2 = lastHit.cd;
                    var infProps3: Rows.ItemRowProps;
                    infProps3 = inf.props;
                    var propsTick: Float;
                    propsTick = cast(inf.props.tick, Float);
                    var lastHitCd: tool.Cooldown;
                    lastHitCd = lastHit.cd;
                    var ffloor: Float;
                    ffloor = Math.ffloor(propsTick * lastHit.cd.baseFps * 1000.0);
                    var frames: Float;
                    frames = ffloor / 1000.0;
                    var fastCheck2: haxe.ds.IntMap<tool.Cooldown.ToolCdInst>;
                    fastCheck2 = lastHitCd2.fastCheck;
                    var get3: Dynamic;
                    get3 = lastHitCd2.fastCheck.get(1478492160);
                    var get2: tool.Cooldown.ToolCdInst;
                    get2 = get3;
                    if (get2 != null && frames < get2.frames && false) {
                        continue;
                    }
                    if (frames <= 0.0 && get2 != null) {
                        if (get2 != null) {
                            var cdList: Array<tool.Cooldown.ToolCdInst>;
                            cdList = cast lastHitCd2.cdList;
                            lastHitCd2.cdList.remove(get2);
                            get2.frames = 0.0;
                            lastHitCd2.fastCheck.remove(get2.k);
                        }
                    } else {
                        if (get2 != null) {
                            get2.frames = frames;
                        } else {
                            var cdInst: tool.Cooldown.ToolCdInst;
                            cdInst = new tool.Cooldown.ToolCdInst(1478492160, frames);
                            var fastCheck3: haxe.ds.IntMap<tool.Cooldown.ToolCdInst>;
                            fastCheck3 = lastHitCd2.fastCheck;
                            lastHitCd2.fastCheck.set(1478492160, cdInst);
                            lastHitCd2.cdList.push(cdInst);
                        }
                    }
                }
            }
            var dist: Float = 1.0;
            while (true) {
                var infProps4: Rows.ItemRowProps;
                infProps4 = inf.props;
                var flag29: Bool;
                if (dist < cast(inf.props.width, Float)) {
                    var owner6: en.Hero;
                    owner6 = this.owner;
                    var map: LevelMap;
                    map = this.owner._level.map;
                    var owner7: en.Hero;
                    owner7 = this.owner;
                    var ownerCx: Int;
                    ownerCx = this.owner.cx;
                    var owner8: en.Hero;
                    owner8 = this.owner;
                    var n56: Int;
                    n56 = ownerCx + this.owner.dir * Std.int(dist);
                    var owner9: en.Hero;
                    owner9 = this.owner;
                    var n57: Int;
                    n57 = this.owner.cy - 1;
                    var flag30: Bool;
                    if (n56 >= 0 && n56 < map.wid && n57 >= 0 && n57 < map.hei) {
                        var wid15: Int;
                        wid15 = map.wid;
                        flag30 = map.collisions[n56 + n57 * map.wid] & 1 != 0;
                    } else {
                        flag30 = true;
                    }
                    flag29 = !flag30;
                } else {
                    flag29 = false;
                }
                if (!flag29) {
                    break;
                }
                dist += 1.0;
            }
            if ((this.hitIdx : Int) % 2 == 0) {
                dist -= 0.5 + Math.random();
            }
            dist = (dist > 1.0 ? dist : 1.0);
            var level2: pr.Level = this.owner._level;
            var owner10: en.Hero = this.owner;
            var value77: Float = owner10.cx + owner10.xr;
            var owner11: en.Hero = this.owner;
            var value78: Float = (owner11.cy + owner11.yr) * 24.0 - owner11.hei * 0.5;
            var owner2: en.Hero = this.owner;
            var value79: Float = owner2.cx + owner2.xr;
            var ownerDir: Int = this.owner.dir;
            var value80: Float = 10.0 + Math.random() * 10.0;
            var owner12: en.Hero = this.owner;
            level2.addTickLineAreaAffectS(value77 * 24.0, value78, value79 * 24.0 + ownerDir * (24.0 * dist - value80), (owner12.cy + owner12.yr) * 24.0 - owner12.hei * 0.5 + Math.random() * 20.0 * (Std.random(2) * 2 - 1), 93, cast(inf.props.aoeDuration, Float), cast(inf.props.dotDps, Float));
            if (lastHit == null) {
                var fx2: Fx;
                fx2 = this.owner._level.fx;
                var owner13: en.Hero;
                owner13 = this.owner;
                var value81: Float;
                value81 = owner13.cx + owner13.xr;
                var ownerDir2: Int;
                ownerDir2 = this.owner.dir;
                var value82: Float;
                value82 = 13.0 + Math.random() * 2.0;
                var owner14: en.Hero;
                owner14 = this.owner;
                var value83: Float;
                value83 = (owner14.cy + owner14.yr) * 24.0 - owner14.hei * 0.5;
                var ftime: Float = (pr.Game.ME == null ? 0.0 : pr.Game.ME.ftime);
                var value84: Float;
                value84 = value83 + Math.cos(ftime * cast(inf.props.speed, Float)) * 6.0;
                var value85: Float;
                value85 = value84 + Math.random() * 5.0 * (Std.random(2) * 2 - 1);
                var owner3: en.Hero;
                owner3 = this.owner;
                var value86: Float;
                value86 = owner3.cx + owner3.xr;
                var ownerDir3: Int;
                ownerDir3 = this.owner.dir;
                var value87: Float;
                value87 = 10.0 + Math.random() * 25.0;
                var owner15: en.Hero;
                owner15 = this.owner;
                var value88: Float;
                value88 = (owner15.cy + owner15.yr) * 24.0 - owner15.hei * 0.5 + Math.random() * 20.0 * (Std.random(2) * 2 - 1);
                var flag31: Bool;
                if (this.owner != null) {
                    var owner16: en.Hero;
                    owner16 = this.owner;
                    flag31 = owner16.life > 0 && !owner16.destroyed;
                } else {
                    flag31 = false;
                }
                var n58: Int;
                n58 = (flag31 && this.owner.cd.fastCheck.exists(1470103552) ? 15613457 : 7569860);
                var flag32: Bool;
                if (this.owner != null) {
                    var owner17: en.Hero;
                    owner17 = this.owner;
                    flag32 = owner17.life > 0 && !owner17.destroyed;
                } else {
                    flag32 = false;
                }
                fx2.shieldLightningBolt(value81 * 24.0 + ownerDir2 * value82, value85, value86 * 24.0 + ownerDir3 * (24.0 * dist - value87), value88, 0.0, n58, (flag32 && this.owner.cd.fastCheck.exists(1470103552) ? 16760576 : 4478114), false);
            } else {
                var fx3: Fx;
                fx3 = this.owner._level.fx;
                var owner18: en.Hero;
                owner18 = this.owner;
                var value89: Float;
                value89 = owner18.cx + owner18.xr;
                var ownerDir4: Int;
                ownerDir4 = this.owner.dir;
                var value90: Float;
                value90 = 13.0 + Math.random() * 2.0;
                var owner19: en.Hero;
                owner19 = this.owner;
                var value91: Float;
                value91 = (owner19.cy + owner19.yr) * 24.0 - owner19.hei * 0.5;
                var ftime2: Float = (pr.Game.ME == null ? 0.0 : pr.Game.ME.ftime);
                var value92: Float;
                value92 = value91 + Math.cos(ftime2 * cast(inf.props.speed, Float)) * 6.0;
                var value93: Float;
                value93 = value92 + Math.random() * 5.0 * (Std.random(2) * 2 - 1);
                var value94: Float;
                value94 = (lastHit.cx + lastHit.xr) * 24.0 + Math.random() * 10.0 * (Std.random(2) * 2 - 1);
                var value95: Float;
                value95 = (lastHit.cy + lastHit.yr) * 24.0 - lastHit.hei * 0.5 + Math.random() * 20.0 * (Std.random(2) * 2 - 1);
                var flag33: Bool;
                if (this.owner != null) {
                    var owner20: en.Hero;
                    owner20 = this.owner;
                    flag33 = owner20.life > 0 && !owner20.destroyed;
                } else {
                    flag33 = false;
                }
                var n59: Int;
                n59 = (flag33 && this.owner.cd.fastCheck.exists(1470103552) ? 15613457 : 7569860);
                var flag34: Bool;
                if (this.owner != null) {
                    var owner21: en.Hero;
                    owner21 = this.owner;
                    flag34 = owner21.life > 0 && !owner21.destroyed;
                } else {
                    flag34 = false;
                }
                fx3.shieldLightningBolt(value89 * 24.0 + ownerDir4 * value90, value93, value94, value95, 0.0, n59, (flag34 && this.owner.cd.fastCheck.exists(1470103552) ? 16760576 : 4478114), true);
            }
            var fx4: Fx = this.owner._level.fx;
            var owner22: en.Hero = this.owner;
            var value96: Float = owner22.cx + owner22.xr;
            var ownerDir5: Int = this.owner.dir;
            var value97: Float = 13.0 + Math.random() * 2.0;
            var owner23: en.Hero = this.owner;
            var value98: Float = (owner23.cy + owner23.yr) * 24.0 - owner23.hei * 0.5;
            var ftime3: Float = (pr.Game.ME == null ? 0.0 : pr.Game.ME.ftime);
            var value99: Float = value98 + Math.cos(2.5 + ftime3 * cast(inf.props.speed, Float)) * 6.0;
            var value100: Float = value99 + Math.random() * 5.0 * (Std.random(2) * 2 - 1);
            var owner24: en.Hero = this.owner;
            var value101: Float = owner24.cx + owner24.xr;
            var ownerDir6: Int = this.owner.dir;
            var value102: Float = 10.0 + Math.random() * 25.0;
            var owner25: en.Hero = this.owner;
            var value103: Float = (owner25.cy + owner25.yr) * 24.0 - owner25.hei * 0.5 + Math.random() * 20.0 * (Std.random(2) * 2 - 1);
            var flag35: Bool;
            if (this.owner != null) {
                var owner26: en.Hero;
                owner26 = this.owner;
                flag35 = owner26.life > 0 && !owner26.destroyed;
            } else {
                flag35 = false;
            }
            var n60: Int = (flag35 && this.owner.cd.fastCheck.exists(1470103552) ? 15613457 : 7569860);
            var flag36: Bool;
            if (this.owner != null) {
                var owner27: en.Hero;
                owner27 = this.owner;
                flag36 = owner27.life > 0 && !owner27.destroyed;
            } else {
                flag36 = false;
            }
            fx4.shieldLightningBolt(value96 * 24.0 + ownerDir5 * value97, value100, value101 * 24.0 + ownerDir6 * (24.0 * dist - value102), value103, 0.0, n60, (flag36 && this.owner.cd.fastCheck.exists(1470103552) ? 16760576 : 4478114), lastHit != null);
            this.hitIdx++;
        }
    }

    public override function onShieldReleased(): Void {
        super.onShieldReleased();
        this.isHoldingAndLightning = false;
    }
}
