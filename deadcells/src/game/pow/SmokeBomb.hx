// This file has been completely decompiled.
package pow;

import level.LevelAudio;
import level.LevelMap;
import level.LevelTypes.SpotFlags;
import libs.heaps.slib.AnimManager;
import Power;
import tool.Weapon;
import en.Active;

class SmokeBomb extends Power {
    public function new(o: Entity, i: tool.InventItem) {
        super(o, i);
        (cast this.owner : en.Hero).heroSignals.attackDealtSignal.add(this.onOwnerAttackDealt, null, null, null);
        var itemData: Data.Item;
        if (this.item == null) {
            itemData = null;
        } else {
            var item3: tool.InventItem = this.item;
            itemData = (item3.getItemData());
        }
        var castTime: Null<Float> = itemData.props.castTime;
        this.owner.spr.get_anim().play("smokeBombAtk", null, null).stopOnLastFrame();
        var anim: AnimManager = this.owner.spr.get_anim();
        var speed: Float = this.owner.spr.get_anim().getDurationS(60.0) / cast(castTime, Float);
        if (!anim.destroyed && anim.stack.length > 0) {
            anim.stack[anim.stack.length - 1].speed = speed;
        }
        this.owner.setAffectS(5, cast(castTime, Float));
        (cast this.owner : en.Hero).lockControlsS(cast(castTime, Float));
        var cd2: tool.Cooldown = this.cd;
        cd2.setF("cast", cast(castTime, Float) * this.cd.baseFps, false);
        var itemData2: Data.Item;
        if (this.item == null) {
            itemData2 = null;
        } else {
            var item4: tool.InventItem = this.item;
            itemData2 = (item4.getItemData());
        }
        super.setDurationS(cast(castTime, Float) + super.getModifiedDuration(cast(itemData2.props.duration, Float)));
    }

    public override function onCooldownEnd(k: String, subIndex: Int): Void {
        if (k == "cast") {
            this.finishCast();
        }
    }

    public function finishCast(): Void {
        var pickFlag: Bool = false;
        var pickLimit: Null<Int> = null;
        var owner2: Entity = this.owner;
        var owner3: Entity = this.owner;
        this.owner._level.fx.smokeBombGrenade((owner2.cx + owner2.xr) * 24.0, (owner3.cy + owner3.yr) * 24.0, 48.0, 15132390);
        var owner7: Entity = this.owner;
        var owner4: Entity = this.owner;
        this.owner._level.fx.invisiblityStart((owner7.cx + owner7.xr) * 24.0, (owner4.cy + owner4.yr) * 24.0 - owner4.hei * 0.5, 12175323);
        var lAudio: LevelAudio = this.owner._level.lAudio;
        var loadCache: hxd.res.Sound = hxd.Res.sfx.enm.enm_tkb_smoke;
        var owner8: Entity = this.owner;
        var owner5: Entity = this.owner;
        lAudio.playEventAt(loadCache, (owner8.cx + owner8.xr) * 24.0, (owner5.cy + owner5.yr) * 24.0 - owner5.hei * 0.5, null, null, null);
        var itemData: Data.Item;
        var kindId: String;
        if (this.item == null) {
            itemData = null;
        } else {
            var item3: tool.InventItem = this.item;
            if (item3._itemData == null) {
                var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                var kind2: tool.InventItemKind = item3.kind;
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
                item3._itemData = dataItem.byId.get(kindId);
            }
            itemData = (item3._itemData);
        }
        var area: tool.Area = new tool.Area(cast(itemData.props.width, Float) * 24.0, null);
        area.setAbsolutePos(this.owner.get_headX(), this.owner.get_headY());
        var owner9: Entity = this.owner;
        var e: tool.Team.TeamIterator;
        if (owner9._team == null) {
            e = null;
        } else {
            var team: tool.Team = owner9._team;
            e = team.opponentsIterator.reset(team);
        }
        while (e.hasNext()) {
            var e2: Entity = e.next();
            var owner6: Entity = this.owner;
            var item4: tool.InventItem = this.item;
            var itemData2: Data.Item;
            if (this.item == null) {
                itemData2 = null;
            } else {
                var item5: tool.InventItem = this.item;
                if (item5._itemData == null) {
                    var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                    var kind3: tool.InventItemKind = item5.kind;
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
                    var byId2: haxe.ds.StringMap<Dynamic> = dataItem2.byId;
                    item5._itemData = dataItem2.byId.get(kindId);
                }
                itemData2 = (item5._itemData);
            }
            var props2: Data.Item_props = itemData2.props;
            var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroItem(owner6, item4, itemData2.props.power);
            a.addTag(14);
            var flag: Bool;
            if (e2.life > 0 && !e2.destroyed) {
                if (e2.useRectHitbox) {
                    if (area.isCircle) {
                        var value: Float;
                        if (area.relativeTo == null) {
                            value = area.x;
                        } else {
                            var areaRelativeTo2: Entity = area.relativeTo;
                            var cx2: Int = areaRelativeTo2.cx;
                            var cx3: Float = areaRelativeTo2.cx;
                            var xr2: Float = areaRelativeTo2.xr;
                            var value2: Float = (cx3 + areaRelativeTo2.xr) * 24.0;
                            var areaRelativeTo: Entity = area.relativeTo;
                            value = value2 + area.x * area.relativeTo.dir;
                        }
                        var e1Cx: Int = e2.cx;
                        var e1Cx2: Float = e2.cx;
                        var e1Xr: Float = e2.xr;
                        var value3: Float = (e1Cx2 + e2.xr) * 24.0;
                        var e1Radius: Float = e2.radius;
                        var diff: Float = value3 - e2.radius;
                        var areaWidPx: Float = area.widPx;
                        var flag2: Bool;
                        if (value >= diff - area.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                            var value5: Float;
                            if (area.relativeTo == null) {
                                value5 = area.x;
                            } else {
                                var areaRelativeTo3: Entity = area.relativeTo;
                                var cx4: Int = areaRelativeTo3.cx;
                                var cx5: Float = areaRelativeTo3.cx;
                                var xr3: Float = areaRelativeTo3.xr;
                                var value6: Float = (cx5 + areaRelativeTo3.xr) * 24.0;
                                var areaRelativeTo4: Entity = area.relativeTo;
                                value5 = value6 + area.x * area.relativeTo.dir;
                            }
                            var e1Cx3: Int = e2.cx;
                            var e1Cx4: Float = e2.cx;
                            var e1Xr2: Float = e2.xr;
                            var value7: Float = (e1Cx4 + e2.xr) * 24.0;
                            var e1Radius2: Float = e2.radius;
                            var value8: Float = value7 + e2.radius;
                            var areaWidPx2: Float = area.widPx;
                            flag2 = value5 < value8 + area.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            flag2 = false;
                        }
                        var flag3: Bool;
                        if (flag2) {
                            var value9: Float;
                            if (area.relativeTo == null) {
                                value9 = area.y;
                            } else {
                                var areaRelativeTo5: Entity = area.relativeTo;
                                if (area.relativeTo.affects[0].length > 0) {
                                    var areaRelativeTo6: Entity = area.relativeTo;
                                    var cy2: Int = areaRelativeTo6.cy;
                                    var cy3: Float = areaRelativeTo6.cy;
                                    var yr2: Float = areaRelativeTo6.yr;
                                    var value10: Float = (cy3 + areaRelativeTo6.yr) * 24.0;
                                    var areaRelativeTo7: Entity = area.relativeTo;
                                    value9 = value10 - area.relativeTo.hei * 0.5 + area.y;
                                } else {
                                    var areaRelativeTo8: Entity = area.relativeTo;
                                    var cy4: Int = areaRelativeTo8.cy;
                                    var cy5: Float = areaRelativeTo8.cy;
                                    var yr3: Float = areaRelativeTo8.yr;
                                    var value11: Float = (cy5 + areaRelativeTo8.yr) * 24.0;
                                    var hei2: Float = areaRelativeTo8.hei;
                                    value9 = value11 - areaRelativeTo8.hei * 0.5 + area.y;
                                }
                            }
                            var e1Cy: Int = e2.cy;
                            var e1Cy2: Float = e2.cy;
                            var e1Yr: Float = e2.yr;
                            var value12: Float = (e1Cy2 + e2.yr) * 24.0;
                            var e1Hei: Float = e2.hei;
                            var value13: Float = value12 - e2.hei * 0.5;
                            var e1Hei2: Float = e2.hei;
                            var value14: Float = value13 - e2.hei * 0.5;
                            var areaWidPx3: Float = area.widPx;
                            flag3 = value9 >= value14 - area.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            flag3 = false;
                        }
                        if (flag3) {
                            var value15: Float;
                            if (area.relativeTo == null) {
                                value15 = area.y;
                            } else {
                                var areaRelativeTo9: Entity = area.relativeTo;
                                if (area.relativeTo.affects[0].length > 0) {
                                    var areaRelativeTo10: Entity = area.relativeTo;
                                    var cy6: Int = areaRelativeTo10.cy;
                                    var cy7: Float = areaRelativeTo10.cy;
                                    var yr4: Float = areaRelativeTo10.yr;
                                    var value16: Float = (cy7 + areaRelativeTo10.yr) * 24.0;
                                    var areaRelativeTo11: Entity = area.relativeTo;
                                    value15 = value16 - area.relativeTo.hei * 0.5 + area.y;
                                } else {
                                    var areaRelativeTo12: Entity = area.relativeTo;
                                    var cy8: Int = areaRelativeTo12.cy;
                                    var cy9: Float = areaRelativeTo12.cy;
                                    var yr5: Float = areaRelativeTo12.yr;
                                    var value17: Float = (cy9 + areaRelativeTo12.yr) * 24.0;
                                    var hei3: Float = areaRelativeTo12.hei;
                                    value15 = value17 - areaRelativeTo12.hei * 0.5 + area.y;
                                }
                            }
                            var e1Cy3: Int = e2.cy;
                            var e1Cy4: Float = e2.cy;
                            var e1Yr2: Float = e2.yr;
                            var value18: Float = (e1Cy4 + e2.yr) * 24.0;
                            var e1Hei3: Float = e2.hei;
                            var value19: Float = value18 - e2.hei * 0.5;
                            var e1Hei4: Float = e2.hei;
                            var value20: Float = value19 + e2.hei * 0.5;
                            var areaWidPx4: Float = area.widPx;
                            flag = value15 < value20 + area.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            flag = false;
                        }
                    } else {
                        var value21: Float;
                        if (area.relativeTo == null) {
                            value21 = area.x;
                        } else {
                            var areaRelativeTo13: Entity = area.relativeTo;
                            var cx6: Int = areaRelativeTo13.cx;
                            var cx7: Float = areaRelativeTo13.cx;
                            var xr4: Float = areaRelativeTo13.xr;
                            var value22: Float = (cx7 + areaRelativeTo13.xr) * 24.0;
                            var areaRelativeTo14: Entity = area.relativeTo;
                            value21 = value22 + area.x * area.relativeTo.dir;
                        }
                        var e1Cx5: Int = e2.cx;
                        var e1Cx6: Float = e2.cx;
                        var e1Xr3: Float = e2.xr;
                        var value23: Float = (e1Cx6 + e2.xr) * 24.0;
                        var e1Radius3: Float = e2.radius;
                        var diff: Float = value23 - e2.radius;
                        var areaWidPx5: Float = area.widPx;
                        var flag4: Bool;
                        if (value21 >= diff - area.widPx * 0.5) {
                            var value25: Float;
                            if (area.relativeTo == null) {
                                value25 = area.x;
                            } else {
                                var areaRelativeTo15: Entity = area.relativeTo;
                                var cx8: Int = areaRelativeTo15.cx;
                                var cx9: Float = areaRelativeTo15.cx;
                                var xr5: Float = areaRelativeTo15.xr;
                                var value26: Float = (cx9 + areaRelativeTo15.xr) * 24.0;
                                var areaRelativeTo16: Entity = area.relativeTo;
                                value25 = value26 + area.x * area.relativeTo.dir;
                            }
                            var e1Cx7: Int = e2.cx;
                            var e1Cx8: Float = e2.cx;
                            var e1Xr4: Float = e2.xr;
                            var value27: Float = (e1Cx8 + e2.xr) * 24.0;
                            var e1Radius4: Float = e2.radius;
                            var value28: Float = value27 + e2.radius;
                            var areaWidPx6: Float = area.widPx;
                            flag4 = value25 < value28 + area.widPx * 0.5;
                        } else {
                            flag4 = false;
                        }
                        var flag5: Bool;
                        if (flag4) {
                            var value29: Float;
                            if (area.relativeTo == null) {
                                value29 = area.y;
                            } else {
                                var areaRelativeTo17: Entity = area.relativeTo;
                                if (area.relativeTo.affects[0].length > 0) {
                                    var areaRelativeTo18: Entity = area.relativeTo;
                                    var cy10: Int = areaRelativeTo18.cy;
                                    var cy11: Float = areaRelativeTo18.cy;
                                    var yr6: Float = areaRelativeTo18.yr;
                                    var value30: Float = (cy11 + areaRelativeTo18.yr) * 24.0;
                                    var areaRelativeTo19: Entity = area.relativeTo;
                                    value29 = value30 - area.relativeTo.hei * 0.5 + area.y;
                                } else {
                                    var areaRelativeTo20: Entity = area.relativeTo;
                                    var cy12: Int = areaRelativeTo20.cy;
                                    var cy13: Float = areaRelativeTo20.cy;
                                    var yr7: Float = areaRelativeTo20.yr;
                                    var value31: Float = (cy13 + areaRelativeTo20.yr) * 24.0;
                                    var hei4: Float = areaRelativeTo20.hei;
                                    value29 = value31 - areaRelativeTo20.hei * 0.5 + area.y;
                                }
                            }
                            var e1Cy5: Int = e2.cy;
                            var e1Cy6: Float = e2.cy;
                            var e1Yr3: Float = e2.yr;
                            var value32: Float = (e1Cy6 + e2.yr) * 24.0;
                            var e1Hei5: Float = e2.hei;
                            var value33: Float = value32 - e2.hei * 0.5;
                            var e1Hei6: Float = e2.hei;
                            var value34: Float = value33 - e2.hei * 0.5;
                            var areaHeiPx: Float = area.heiPx;
                            flag5 = value29 >= value34 - area.heiPx * 0.5;
                        } else {
                            flag5 = false;
                        }
                        if (flag5) {
                            var value35: Float;
                            if (area.relativeTo == null) {
                                value35 = area.y;
                            } else {
                                var areaRelativeTo21: Entity = area.relativeTo;
                                if (area.relativeTo.affects[0].length > 0) {
                                    var areaRelativeTo22: Entity = area.relativeTo;
                                    var cy14: Int = areaRelativeTo22.cy;
                                    var cy15: Float = areaRelativeTo22.cy;
                                    var yr8: Float = areaRelativeTo22.yr;
                                    var value36: Float = (cy15 + areaRelativeTo22.yr) * 24.0;
                                    var areaRelativeTo23: Entity = area.relativeTo;
                                    value35 = value36 - area.relativeTo.hei * 0.5 + area.y;
                                } else {
                                    var areaRelativeTo24: Entity = area.relativeTo;
                                    var cy16: Int = areaRelativeTo24.cy;
                                    var cy17: Float = areaRelativeTo24.cy;
                                    var yr9: Float = areaRelativeTo24.yr;
                                    var value37: Float = (cy17 + areaRelativeTo24.yr) * 24.0;
                                    var hei5: Float = areaRelativeTo24.hei;
                                    value35 = value37 - areaRelativeTo24.hei * 0.5 + area.y;
                                }
                            }
                            var e1Cy7: Int = e2.cy;
                            var e1Cy8: Float = e2.cy;
                            var e1Yr4: Float = e2.yr;
                            var value38: Float = (e1Cy8 + e2.yr) * 24.0;
                            var e1Hei7: Float = e2.hei;
                            var value39: Float = value38 - e2.hei * 0.5;
                            var e1Hei8: Float = e2.hei;
                            var value40: Float = value39 + e2.hei * 0.5;
                            var areaHeiPx2: Float = area.heiPx;
                            flag = value35 < value40 + area.heiPx * 0.5;
                        } else {
                            flag = false;
                        }
                    }
                } else {
                    if (area.isCircle) {
                        var value41: Float;
                        if (area.relativeTo == null) {
                            value41 = area.x;
                        } else {
                            var areaRelativeTo25: Entity = area.relativeTo;
                            var cx10: Int = areaRelativeTo25.cx;
                            var cx11: Float = areaRelativeTo25.cx;
                            var xr6: Float = areaRelativeTo25.xr;
                            var value42: Float = cx11 + areaRelativeTo25.xr;
                            var areaRelativeTo26: Entity = area.relativeTo;
                            value41 = value42 * 24.0 + area.x * area.relativeTo.dir;
                        }
                        var value43: Float;
                        if (area.relativeTo == null) {
                            value43 = area.y;
                        } else {
                            var areaRelativeTo27: Entity = area.relativeTo;
                            if (area.relativeTo.affects[0].length > 0) {
                                var areaRelativeTo28: Entity = area.relativeTo;
                                var cy18: Int = areaRelativeTo28.cy;
                                var cy19: Float = areaRelativeTo28.cy;
                                var yr10: Float = areaRelativeTo28.yr;
                                var value44: Float = cy19 + areaRelativeTo28.yr;
                                var areaRelativeTo29: Entity = area.relativeTo;
                                value43 = value44 * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                            } else {
                                var areaRelativeTo30: Entity = area.relativeTo;
                                var cy20: Int = areaRelativeTo30.cy;
                                var cy21: Float = areaRelativeTo30.cy;
                                var yr11: Float = areaRelativeTo30.yr;
                                var value45: Float = cy21 + areaRelativeTo30.yr;
                                var hei6: Float = areaRelativeTo30.hei;
                                value43 = value45 * 24.0 - areaRelativeTo30.hei * 0.5 + area.y;
                            }
                        }
                        var e1Cx9: Int = e2.cx;
                        var e1Cx10: Float = e2.cx;
                        var e1Xr5: Float = e2.xr;
                        var value46: Float = (e1Cx10 + e2.xr) * 24.0;
                        var e1Cy9: Int = e2.cy;
                        var e1Cy10: Float = e2.cy;
                        var e1Yr5: Float = e2.yr;
                        var value47: Float = (e1Cy10 + e2.yr) * 24.0;
                        var e1Hei9: Float = e2.hei;
                        var value48: Float = value47 - e2.hei * 0.5;
                        var value49: Float = area.widPx / 24.0 * 24.0 * 0.5;
                        var radius: Float;
                        radius = e2.radius;
                        var value50: Float = value49 + radius;
                        radius = area.widPx;
                        radius = area.widPx / 24.0;
                        radius *= 24.0;
                        radius *= 0.5;
                        var e1Radius5: Float = e2.radius;
                        radius += e2.radius;
                        flag = (value41 - value46) * (value41 - value46) + (value43 - value48) * (value43 - value48) <= value50 * radius;
                    } else {
                        var value51: Float;
                        if (area.relativeTo == null) {
                            value51 = area.x;
                        } else {
                            var areaRelativeTo31: Entity = area.relativeTo;
                            var cx12: Int = areaRelativeTo31.cx;
                            var cx13: Float = areaRelativeTo31.cx;
                            var xr7: Float = areaRelativeTo31.xr;
                            var value52: Float = cx13 + areaRelativeTo31.xr;
                            var areaRelativeTo32: Entity = area.relativeTo;
                            value51 = value52 * 24.0 + area.x * area.relativeTo.dir;
                        }
                        var e1Cx11: Int = e2.cx;
                        var e1Cx12: Float = e2.cx;
                        var e1Xr6: Float = e2.xr;
                        var value53: Float = (e1Cx12 + e2.xr) * 24.0;
                        var areaWidPx7: Float = area.widPx;
                        var value54: Float = value51 - area.widPx * 0.5;
                        var e1Radius6: Float = e2.radius;
                        var flag7: Bool;
                        if (value53 >= value54 - e2.radius * 0.75) {
                            var value55: Float;
                            if (area.relativeTo == null) {
                                value55 = area.x;
                            } else {
                                var areaRelativeTo33: Entity = area.relativeTo;
                                var cx14: Int = areaRelativeTo33.cx;
                                var cx15: Float = areaRelativeTo33.cx;
                                var xr8: Float = areaRelativeTo33.xr;
                                var value56: Float = cx15 + areaRelativeTo33.xr;
                                var areaRelativeTo34: Entity = area.relativeTo;
                                value55 = value56 * 24.0 + area.x * area.relativeTo.dir;
                            }
                            var e1Cx13: Int = e2.cx;
                            var e1Cx14: Float = e2.cx;
                            var e1Xr7: Float = e2.xr;
                            var value57: Float = e1Cx14 + e2.xr;
                            var areaWidPx8: Float = area.widPx;
                            var value58: Float = value55 + area.widPx * 0.5;
                            var e1Radius7: Float = e2.radius;
                            flag7 = value57 * 24.0 < value58 + e2.radius * 0.75;
                        } else {
                            flag7 = false;
                        }
                        var flag8: Bool;
                        if (flag7) {
                            var value59: Float;
                            if (area.relativeTo == null) {
                                value59 = area.y;
                            } else {
                                var areaRelativeTo35: Entity = area.relativeTo;
                                if (area.relativeTo.affects[0].length > 0) {
                                    var areaRelativeTo36: Entity = area.relativeTo;
                                    var cy22: Int = areaRelativeTo36.cy;
                                    var cy23: Float = areaRelativeTo36.cy;
                                    var yr12: Float = areaRelativeTo36.yr;
                                    var value60: Float = cy23 + areaRelativeTo36.yr;
                                    var areaRelativeTo37: Entity = area.relativeTo;
                                    value59 = value60 * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                } else {
                                    var areaRelativeTo38: Entity = area.relativeTo;
                                    var cy24: Int = areaRelativeTo38.cy;
                                    var cy25: Float = areaRelativeTo38.cy;
                                    var yr13: Float = areaRelativeTo38.yr;
                                    var value61: Float = cy25 + areaRelativeTo38.yr;
                                    var hei7: Float = areaRelativeTo38.hei;
                                    value59 = value61 * 24.0 - areaRelativeTo38.hei * 0.5 + area.y;
                                }
                            }
                            var e1Cy11: Int = e2.cy;
                            var e1Cy12: Float = e2.cy;
                            var e1Yr6: Float = e2.yr;
                            var value62: Float = (e1Cy12 + e2.yr) * 24.0;
                            var e1Hei10: Float = e2.hei;
                            var value63: Float = value62 - e2.hei * 0.5;
                            var areaHeiPx3: Float = area.heiPx;
                            var value64: Float = value59 - area.heiPx * 0.5;
                            var e1Radius8: Float = e2.radius;
                            flag8 = value63 >= value64 - e2.radius * 0.75;
                        } else {
                            flag8 = false;
                        }
                        if (flag8) {
                            var value65: Float;
                            if (area.relativeTo == null) {
                                value65 = area.y;
                            } else {
                                var areaRelativeTo39: Entity = area.relativeTo;
                                if (area.relativeTo.affects[0].length > 0) {
                                    var areaRelativeTo40: Entity = area.relativeTo;
                                    var cy26: Int = areaRelativeTo40.cy;
                                    var cy27: Float = areaRelativeTo40.cy;
                                    var yr14: Float = areaRelativeTo40.yr;
                                    var value66: Float = cy27 + areaRelativeTo40.yr;
                                    var areaRelativeTo41: Entity = area.relativeTo;
                                    value65 = value66 * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                } else {
                                    var areaRelativeTo42: Entity = area.relativeTo;
                                    var cy28: Int = areaRelativeTo42.cy;
                                    var cy29: Float = areaRelativeTo42.cy;
                                    var yr15: Float = areaRelativeTo42.yr;
                                    var value67: Float = cy29 + areaRelativeTo42.yr;
                                    var hei8: Float = areaRelativeTo42.hei;
                                    value65 = value67 * 24.0 - areaRelativeTo42.hei * 0.5 + area.y;
                                }
                            }
                            var e1Cy13: Int = e2.cy;
                            var e1Cy14: Float = e2.cy;
                            var e1Yr7: Float = e2.yr;
                            var value68: Float = (e1Cy14 + e2.yr) * 24.0;
                            var e1Hei11: Float = e2.hei;
                            var value69: Float = value68 - e2.hei * 0.5;
                            var areaHeiPx4: Float = area.heiPx;
                            var value70: Float = value65 + area.heiPx * 0.5;
                            var e1Radius9: Float = e2.radius;
                            flag = value69 < value70 + e2.radius * 0.75;
                        } else {
                            flag = false;
                        }
                    }
                }
            } else {
                flag = false;
            }
            var flag10: Bool;
            if (flag && e2.life > 0 && !e2.destroyed) {
                var owner10: Entity = this.owner;
                flag10 = owner10.life > 0 && !owner10.destroyed;
            } else {
                flag10 = false;
            }
            var flag11: Bool;
            if (flag10 && e2.canBeHit()) {
                var owner11: Entity = this.owner;
                var levelMap: LevelMap = this.owner._level.map;
                var e1Cx15: Int = e2.cx;
                var e1Cy15: Int = e2.cy;
                var flag12: Bool;
                if (e1Cx15 >= 0 && e1Cx15 < levelMap.wid && e1Cy15 >= 0 && e1Cy15 < levelMap.hei) {
                    var wid2: Int = levelMap.wid;
                    flag12 = levelMap.collisions[e1Cx15 + e1Cy15 * levelMap.wid] & 1 != 0;
                } else {
                    flag12 = true;
                }
                if (!flag12) {
                    flag11 = this.owner.sightCheck(e2, pickFlag);
                } else {
                    flag11 = true;
                }
            } else {
                flag11 = false;
            }
            if (flag11) {
                tool.atk.AttackUtils.hit(a, e2);
                if (a.isSuccess()) {
                    var itemData3: Data.Item;
                    if (this.item == null) {
                        itemData3 = null;
                    } else {
                        var item6: tool.InventItem = this.item;
                        if (item6._itemData == null) {
                            var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                            var kind4: tool.InventItemKind = item6.kind;
                            switch (kind4) {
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
                            var byId3: haxe.ds.StringMap<Dynamic> = dataItem3.byId;
                            item6._itemData = dataItem3.byId.get(kindId);
                        }
                        itemData3 = (item6._itemData);
                    }
                    var props3: Data.Item_props = itemData3.props;
                    e2.setAffectS(8, cast(itemData3.props.duration2, Float));
                    var owner13: Entity = this.owner;
                    var cx: Int = e2.cx;
                    var dir: Int;
                    if (e2 == null) {
                        dir = owner13.dir;
                    } else {
                        var cx18: Int = owner13.cx;
                        var cx19: Float = owner13.cx;
                        var xr10: Float = owner13.xr;
                        var value73: Float = cx19 + owner13.xr;
                        var e1Cx20: Int = e2.cx;
                        var e1Cx21: Float = e2.cx;
                        var e1Xr9: Float = e2.xr;
                        if ((e1Cx21 + e2.xr) * 24.0 < value73 * 24.0) {
                            dir = -1;
                        } else {
                            dir = 1;
                        }
                    }
                    var itemData4: Data.Item;
                    if (this.item == null) {
                        itemData4 = null;
                    } else {
                        var item7: tool.InventItem = this.item;
                        if (item7._itemData == null) {
                            var dataItem4: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                            var kind5: tool.InventItemKind = item7.kind;
                            switch (kind5) {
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
                            var byId4: haxe.ds.StringMap<Dynamic> = dataItem4.byId;
                            item7._itemData = dataItem4.byId.get(kindId);
                        }
                        itemData4 = (item7._itemData);
                    }
                    var dir2: Float = dir;
                    var props4: Data.Item_props = itemData4.props;
                    e2.bump(dir2 * cast(itemData4.props.bump, Float), 0.0, null);
                }
            }
            if (Std.is(e2, en.Mob)) {
                (cast e2 : en.Mob).removeAllThreatFor(this.owner);
            }
        }
        this.owner._level.viewport.bumpAng(Math.PI / 2.0, null);
        var itemData6: Data.Item;
        if (this.item == null) {
            itemData6 = null;
        } else {
            var item8: tool.InventItem = this.item;
            if (item8._itemData == null) {
                var dataItem5: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                var kind6: tool.InventItemKind = item8.kind;
                switch (kind6) {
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
                item8._itemData = dataItem5.byId.get(kindId);
            }
            itemData6 = (item8._itemData);
        }
        var duration: Float = super.getModifiedDuration(cast(itemData6.props.duration, Float));
        var tier: Int = this.owner.getRelevantTierFor(this.item);
        var itemData7: Data.Item;
        if (this.item == null) {
            itemData7 = null;
        } else {
            var item9: tool.InventItem = this.item;
            if (item9._itemData == null) {
                var dataItem6: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                var kind7: tool.InventItemKind = item9.kind;
                switch (kind7) {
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
                item9._itemData = dataItem6.byId.get(kindId);
            }
            itemData7 = (item9._itemData);
        }
        var propsPrct: Null<Float> = itemData7.props.prct;
        var itemData8: Data.Item;
        if (this.item == null) {
            itemData8 = null;
        } else {
            var item10: tool.InventItem = this.item;
            if (item10._itemData == null) {
                var dataItem7: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                var kind8: tool.InventItemKind = item10.kind;
                switch (kind8) {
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
                item10._itemData = dataItem7.byId.get(kindId);
            }
            itemData8 = (item10._itemData);
        }
        var dmgBuff2: Float = cast(propsPrct, Float) + cast(itemData8.commonProps.customScaling, Float) * (tier - 1);
        var itemData9: Data.Item;
        if (this.item == null) {
            itemData9 = null;
        } else {
            var item11: tool.InventItem = this.item;
            if (item11._itemData == null) {
                var dataItem8: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                var kind9: tool.InventItemKind = item11.kind;
                switch (kind9) {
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
                item11._itemData = dataItem8.byId.get(kindId);
            }
            itemData9 = (item11._itemData);
        }
        var propsPrct2: Float = cast(itemData9.props.prct, Float);
        var itemData5: Data.Item;
        if (this.item == null) {
            itemData5 = null;
        } else {
            var item12: tool.InventItem = this.item;
            if (item12._itemData == null) {
                var dataItem9: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                var kind10: tool.InventItemKind = item12.kind;
                switch (kind10) {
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
                item12._itemData = dataItem9.byId.get(kindId);
            }
            itemData5 = (item12._itemData);
        }
        var commonPropsScaledValueCap: Float = cast(itemData5.commonProps.scaledValueCap, Float);
        var dmgBuff: Float;
        if (dmgBuff2 < propsPrct2) {
            dmgBuff = propsPrct2;
        } else {
            if (commonPropsScaledValueCap < dmgBuff2) {
                dmgBuff = commonPropsScaledValueCap;
            } else {
                dmgBuff = dmgBuff2;
            }
        }
        this.owner.setAffectS(123, duration, dmgBuff, null);
        this.owner.setAffectS(48, duration);
        if (this.item.hasAffix("Assassin")) {
            this.owner.setAffectS(136, duration);
        }
    }

    public function onOwnerAttackDealt(atk: tool.atk.AttackData, target: Entity): Void {
        if (!atk.hasTag(29) && this.item.hasAffix("Assassin") && Std.is(target, en.Mob)) {
            if (this.owner.affects[136].length > 0 && target.life <= 0) {
                var aff: { var a: Int; var t: Float; var uniqId: Int; var val: Float; } = this.owner.getShortestAffect(136, null);
                this.owner.removeAffects(aff);
                var cd2: tool.Cooldown = this.cd;
                cd2.setF("cast", 0.1 * this.cd.baseFps, false);
            }
        }
    }

    public override function fixedUpdate(): Void {
        var owner: Entity = this.owner;
        if (owner.life > 0 && !owner.destroyed && !this.cd.has("cast")) {
            if (this.owner.affects[48].length <= 0 && !this.destroyed) {
                this.destroyed = true;
                if (!this.owner.destroyed && this.owner._level != null) {
                    super.onEnd();
                }
            }
        }
    }

    public override function onDispose(): Void {
        super.onDispose();
        (cast this.owner : en.Hero).heroSignals.attackDealtSignal.remove(this.onOwnerAttackDealt);
    }
}
