// This file has been completely decompiled.
package pow;

import level.LevelAudio;
import level.LevelMap;
import level.LevelTypes.SpotFlags;
import libs.heaps.slib.AnimManager;
import Power;
import tool.Cooldown.Weapon;
import en.Active;

class SmokeBomb extends Power {
    public function new(o: Entity, i: tool.InventItem) {
        super(o, i);
        (cast this.owner : en.Hero).heroSignals.attackDealtSignal.add(this.onOwnerAttackDealt, null, null, null);
        var itemData: Rows.ItemRow2;
        var enumParam: String;
        if (this.item == null) {
            itemData = null;
        } else {
            var item3: tool.InventItem = this.item;
            if (item3._itemData == null) {
                var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem = Data.item;
                var kind2: tool.InventItemKind;
                kind2 = item3.kind;
                switch (kind2) {
                    case Weapon(enumParam140):
                        enumParam = enumParam140;
                    case Active(enumParam141):
                        enumParam = enumParam141;
                    case Talisman(enumParam142):
                        enumParam = enumParam142;
                    case BagItem(enumParam143):
                        enumParam = enumParam143;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam144):
                        enumParam = enumParam144;
                    case PreciousLoot(enumParam145):
                        enumParam = enumParam145;
                    case Meta(enumParam146):
                        enumParam = enumParam146;
                    case Perk(enumParam147):
                        enumParam = enumParam147;
                    case Skin(enumParam148):
                        enumParam = enumParam148;
                    case Head(enumParam149):
                        enumParam = enumParam149;
                    case Aspect(enumParam150):
                        enumParam = enumParam150;
                    case BossRushStatueUnlock(enumParam151):
                        enumParam = enumParam151;
                }
                item3._itemData = dataItem.byId.get(enumParam);
            }
            itemData = (cast item3._itemData);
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
        cd2._setF(-2000683008, cast(castTime, Float) * this.cd.baseFps, false);
        var itemData2: Rows.ItemRow2;
        if (this.item == null) {
            itemData2 = null;
        } else {
            var item4: tool.InventItem = this.item;
            if (item4._itemData == null) {
                var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem2 = Data.item;
                var kind3: tool.InventItemKind;
                kind3 = item4.kind;
                switch (kind3) {
                    case Weapon(enumParam152):
                        enumParam = enumParam152;
                    case Active(enumParam153):
                        enumParam = enumParam153;
                    case Talisman(enumParam154):
                        enumParam = enumParam154;
                    case BagItem(enumParam155):
                        enumParam = enumParam155;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam156):
                        enumParam = enumParam156;
                    case PreciousLoot(enumParam157):
                        enumParam = enumParam157;
                    case Meta(enumParam158):
                        enumParam = enumParam158;
                    case Perk(enumParam159):
                        enumParam = enumParam159;
                    case Skin(enumParam160):
                        enumParam = enumParam160;
                    case Head(enumParam161):
                        enumParam = enumParam161;
                    case Aspect(enumParam162):
                        enumParam = enumParam162;
                    case BossRushStatueUnlock(enumParam163):
                        enumParam = enumParam163;
                }
                item4._itemData = dataItem2.byId.get(enumParam);
            }
            itemData2 = (cast item4._itemData);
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
        var loadCache: hxd.res.Sound = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/enm/enm_tkb_smoke.wav", hxd.res.Sound); }) : hxd.res.Sound);
        var owner8: Entity = this.owner;
        var owner5: Entity = this.owner;
        lAudio.playEventAt(loadCache, (owner8.cx + owner8.xr) * 24.0, (owner5.cy + owner5.yr) * 24.0 - owner5.hei * 0.5, null, null, null);
        var itemData: Rows.ItemRow2;
        var enumParam: String;
        if (this.item == null) {
            itemData = null;
        } else {
            var item3: tool.InventItem = this.item;
            if (item3._itemData == null) {
                var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem = Data.item;
                var kind2: tool.InventItemKind;
                kind2 = item3.kind;
                switch (kind2) {
                    case Weapon(enumParam1701):
                        enumParam = enumParam1701;
                    case Active(enumParam1702):
                        enumParam = enumParam1702;
                    case Talisman(enumParam1703):
                        enumParam = enumParam1703;
                    case BagItem(enumParam1704):
                        enumParam = enumParam1704;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam1705):
                        enumParam = enumParam1705;
                    case PreciousLoot(enumParam1706):
                        enumParam = enumParam1706;
                    case Meta(enumParam1707):
                        enumParam = enumParam1707;
                    case Perk(enumParam1708):
                        enumParam = enumParam1708;
                    case Skin(enumParam1709):
                        enumParam = enumParam1709;
                    case Head(enumParam1710):
                        enumParam = enumParam1710;
                    case Aspect(enumParam1711):
                        enumParam = enumParam1711;
                    case BossRushStatueUnlock(enumParam1712):
                        enumParam = enumParam1712;
                }
                item3._itemData = dataItem.byId.get(enumParam);
            }
            itemData = (cast item3._itemData);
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
            var e2: Entity;
            e2 = e.next();
            var owner6: Entity = this.owner;
            var item4: tool.InventItem = this.item;
            var itemData2: Rows.ItemRow2;
            if (this.item == null) {
                itemData2 = null;
            } else {
                var item5: tool.InventItem = this.item;
                if (item5._itemData == null) {
                    var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
                    dataItem2 = Data.item;
                    var kind3: tool.InventItemKind;
                    kind3 = item5.kind;
                    switch (kind3) {
                        case Weapon(enumParam1713):
                            enumParam = enumParam1713;
                        case Active(enumParam1714):
                            enumParam = enumParam1714;
                        case Talisman(enumParam1715):
                            enumParam = enumParam1715;
                        case BagItem(enumParam1716):
                            enumParam = enumParam1716;
                        case __D_Passive:
                            enumParam = null;
                        case Consumable(enumParam1717):
                            enumParam = enumParam1717;
                        case PreciousLoot(enumParam1718):
                            enumParam = enumParam1718;
                        case Meta(enumParam1719):
                            enumParam = enumParam1719;
                        case Perk(enumParam1720):
                            enumParam = enumParam1720;
                        case Skin(enumParam1721):
                            enumParam = enumParam1721;
                        case Head(enumParam1722):
                            enumParam = enumParam1722;
                        case Aspect(enumParam1723):
                            enumParam = enumParam1723;
                        case BossRushStatueUnlock(enumParam1724):
                            enumParam = enumParam1724;
                    }
                    var byId2: haxe.ds.StringMap<Dynamic>;
                    byId2 = dataItem2.byId;
                    item5._itemData = dataItem2.byId.get(enumParam);
                }
                itemData2 = (cast item5._itemData);
            }
            var props2: Rows.ItemRowProps = itemData2.props;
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
                            var areaRelativeTo2: Entity;
                            areaRelativeTo2 = area.relativeTo;
                            var cx2: Int;
                            cx2 = areaRelativeTo2.cx;
                            var cx3: Float;
                            cx3 = areaRelativeTo2.cx;
                            var xr2: Float;
                            xr2 = areaRelativeTo2.xr;
                            var value2: Float;
                            value2 = (cx3 + areaRelativeTo2.xr) * 24.0;
                            var areaRelativeTo: Entity;
                            areaRelativeTo = area.relativeTo;
                            value = value2 + area.x * area.relativeTo.dir;
                        }
                        var e1Cx: Int;
                        e1Cx = e2.cx;
                        var e1Cx2: Float;
                        e1Cx2 = e2.cx;
                        var e1Xr: Float;
                        e1Xr = e2.xr;
                        var value3: Float;
                        value3 = (e1Cx2 + e2.xr) * 24.0;
                        var e1Radius: Float;
                        e1Radius = e2.radius;
                        var value4: Float;
                        value4 = value3 - e2.radius;
                        var areaWidPx: Float;
                        areaWidPx = area.widPx;
                        var flag2: Bool;
                        if (value >= value4 - area.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                            var value5: Float;
                            if (area.relativeTo == null) {
                                value5 = area.x;
                            } else {
                                var areaRelativeTo3: Entity;
                                areaRelativeTo3 = area.relativeTo;
                                var cx4: Int;
                                cx4 = areaRelativeTo3.cx;
                                var cx5: Float;
                                cx5 = areaRelativeTo3.cx;
                                var xr3: Float;
                                xr3 = areaRelativeTo3.xr;
                                var value6: Float;
                                value6 = (cx5 + areaRelativeTo3.xr) * 24.0;
                                var areaRelativeTo4: Entity;
                                areaRelativeTo4 = area.relativeTo;
                                value5 = value6 + area.x * area.relativeTo.dir;
                            }
                            var e1Cx3: Int;
                            e1Cx3 = e2.cx;
                            var e1Cx4: Float;
                            e1Cx4 = e2.cx;
                            var e1Xr2: Float;
                            e1Xr2 = e2.xr;
                            var value7: Float;
                            value7 = (e1Cx4 + e2.xr) * 24.0;
                            var e1Radius2: Float;
                            e1Radius2 = e2.radius;
                            var value8: Float;
                            value8 = value7 + e2.radius;
                            var areaWidPx2: Float;
                            areaWidPx2 = area.widPx;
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
                                var areaRelativeTo5: Entity;
                                areaRelativeTo5 = area.relativeTo;
                                if (area.relativeTo.affects[0].length > 0) {
                                    var areaRelativeTo6: Entity;
                                    areaRelativeTo6 = area.relativeTo;
                                    var cy2: Int;
                                    cy2 = areaRelativeTo6.cy;
                                    var cy3: Float;
                                    cy3 = areaRelativeTo6.cy;
                                    var yr2: Float;
                                    yr2 = areaRelativeTo6.yr;
                                    var value10: Float;
                                    value10 = (cy3 + areaRelativeTo6.yr) * 24.0;
                                    var areaRelativeTo7: Entity;
                                    areaRelativeTo7 = area.relativeTo;
                                    value9 = value10 - area.relativeTo.hei * 0.5 + area.y;
                                } else {
                                    var areaRelativeTo8: Entity;
                                    areaRelativeTo8 = area.relativeTo;
                                    var cy4: Int;
                                    cy4 = areaRelativeTo8.cy;
                                    var cy5: Float;
                                    cy5 = areaRelativeTo8.cy;
                                    var yr3: Float;
                                    yr3 = areaRelativeTo8.yr;
                                    var value11: Float;
                                    value11 = (cy5 + areaRelativeTo8.yr) * 24.0;
                                    var hei2: Float;
                                    hei2 = areaRelativeTo8.hei;
                                    value9 = value11 - areaRelativeTo8.hei * 0.5 + area.y;
                                }
                            }
                            var e1Cy: Int;
                            e1Cy = e2.cy;
                            var e1Cy2: Float;
                            e1Cy2 = e2.cy;
                            var e1Yr: Float;
                            e1Yr = e2.yr;
                            var value12: Float;
                            value12 = (e1Cy2 + e2.yr) * 24.0;
                            var e1Hei: Float;
                            e1Hei = e2.hei;
                            var value13: Float;
                            value13 = value12 - e2.hei * 0.5;
                            var e1Hei2: Float;
                            e1Hei2 = e2.hei;
                            var value14: Float;
                            value14 = value13 - e2.hei * 0.5;
                            var areaWidPx3: Float;
                            areaWidPx3 = area.widPx;
                            flag3 = value9 >= value14 - area.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            flag3 = false;
                        }
                        if (flag3) {
                            var value15: Float;
                            if (area.relativeTo == null) {
                                value15 = area.y;
                            } else {
                                var areaRelativeTo9: Entity;
                                areaRelativeTo9 = area.relativeTo;
                                if (area.relativeTo.affects[0].length > 0) {
                                    var areaRelativeTo10: Entity;
                                    areaRelativeTo10 = area.relativeTo;
                                    var cy6: Int;
                                    cy6 = areaRelativeTo10.cy;
                                    var cy7: Float;
                                    cy7 = areaRelativeTo10.cy;
                                    var yr4: Float;
                                    yr4 = areaRelativeTo10.yr;
                                    var value16: Float;
                                    value16 = (cy7 + areaRelativeTo10.yr) * 24.0;
                                    var areaRelativeTo11: Entity;
                                    areaRelativeTo11 = area.relativeTo;
                                    value15 = value16 - area.relativeTo.hei * 0.5 + area.y;
                                } else {
                                    var areaRelativeTo12: Entity;
                                    areaRelativeTo12 = area.relativeTo;
                                    var cy8: Int;
                                    cy8 = areaRelativeTo12.cy;
                                    var cy9: Float;
                                    cy9 = areaRelativeTo12.cy;
                                    var yr5: Float;
                                    yr5 = areaRelativeTo12.yr;
                                    var value17: Float;
                                    value17 = (cy9 + areaRelativeTo12.yr) * 24.0;
                                    var hei3: Float;
                                    hei3 = areaRelativeTo12.hei;
                                    value15 = value17 - areaRelativeTo12.hei * 0.5 + area.y;
                                }
                            }
                            var e1Cy3: Int;
                            e1Cy3 = e2.cy;
                            var e1Cy4: Float;
                            e1Cy4 = e2.cy;
                            var e1Yr2: Float;
                            e1Yr2 = e2.yr;
                            var value18: Float;
                            value18 = (e1Cy4 + e2.yr) * 24.0;
                            var e1Hei3: Float;
                            e1Hei3 = e2.hei;
                            var value19: Float;
                            value19 = value18 - e2.hei * 0.5;
                            var e1Hei4: Float;
                            e1Hei4 = e2.hei;
                            var value20: Float;
                            value20 = value19 + e2.hei * 0.5;
                            var areaWidPx4: Float;
                            areaWidPx4 = area.widPx;
                            flag = value15 < value20 + area.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            flag = false;
                        }
                    } else {
                        var value21: Float;
                        if (area.relativeTo == null) {
                            value21 = area.x;
                        } else {
                            var areaRelativeTo13: Entity;
                            areaRelativeTo13 = area.relativeTo;
                            var cx6: Int;
                            cx6 = areaRelativeTo13.cx;
                            var cx7: Float;
                            cx7 = areaRelativeTo13.cx;
                            var xr4: Float;
                            xr4 = areaRelativeTo13.xr;
                            var value22: Float;
                            value22 = (cx7 + areaRelativeTo13.xr) * 24.0;
                            var areaRelativeTo14: Entity;
                            areaRelativeTo14 = area.relativeTo;
                            value21 = value22 + area.x * area.relativeTo.dir;
                        }
                        var e1Cx5: Int;
                        e1Cx5 = e2.cx;
                        var e1Cx6: Float;
                        e1Cx6 = e2.cx;
                        var e1Xr3: Float;
                        e1Xr3 = e2.xr;
                        var value23: Float;
                        value23 = (e1Cx6 + e2.xr) * 24.0;
                        var e1Radius3: Float;
                        e1Radius3 = e2.radius;
                        var value24: Float;
                        value24 = value23 - e2.radius;
                        var areaWidPx5: Float;
                        areaWidPx5 = area.widPx;
                        var flag4: Bool;
                        if (value21 >= value24 - area.widPx * 0.5) {
                            var value25: Float;
                            if (area.relativeTo == null) {
                                value25 = area.x;
                            } else {
                                var areaRelativeTo15: Entity;
                                areaRelativeTo15 = area.relativeTo;
                                var cx8: Int;
                                cx8 = areaRelativeTo15.cx;
                                var cx9: Float;
                                cx9 = areaRelativeTo15.cx;
                                var xr5: Float;
                                xr5 = areaRelativeTo15.xr;
                                var value26: Float;
                                value26 = (cx9 + areaRelativeTo15.xr) * 24.0;
                                var areaRelativeTo16: Entity;
                                areaRelativeTo16 = area.relativeTo;
                                value25 = value26 + area.x * area.relativeTo.dir;
                            }
                            var e1Cx7: Int;
                            e1Cx7 = e2.cx;
                            var e1Cx8: Float;
                            e1Cx8 = e2.cx;
                            var e1Xr4: Float;
                            e1Xr4 = e2.xr;
                            var value27: Float;
                            value27 = (e1Cx8 + e2.xr) * 24.0;
                            var e1Radius4: Float;
                            e1Radius4 = e2.radius;
                            var value28: Float;
                            value28 = value27 + e2.radius;
                            var areaWidPx6: Float;
                            areaWidPx6 = area.widPx;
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
                                var areaRelativeTo17: Entity;
                                areaRelativeTo17 = area.relativeTo;
                                if (area.relativeTo.affects[0].length > 0) {
                                    var areaRelativeTo18: Entity;
                                    areaRelativeTo18 = area.relativeTo;
                                    var cy10: Int;
                                    cy10 = areaRelativeTo18.cy;
                                    var cy11: Float;
                                    cy11 = areaRelativeTo18.cy;
                                    var yr6: Float;
                                    yr6 = areaRelativeTo18.yr;
                                    var value30: Float;
                                    value30 = (cy11 + areaRelativeTo18.yr) * 24.0;
                                    var areaRelativeTo19: Entity;
                                    areaRelativeTo19 = area.relativeTo;
                                    value29 = value30 - area.relativeTo.hei * 0.5 + area.y;
                                } else {
                                    var areaRelativeTo20: Entity;
                                    areaRelativeTo20 = area.relativeTo;
                                    var cy12: Int;
                                    cy12 = areaRelativeTo20.cy;
                                    var cy13: Float;
                                    cy13 = areaRelativeTo20.cy;
                                    var yr7: Float;
                                    yr7 = areaRelativeTo20.yr;
                                    var value31: Float;
                                    value31 = (cy13 + areaRelativeTo20.yr) * 24.0;
                                    var hei4: Float;
                                    hei4 = areaRelativeTo20.hei;
                                    value29 = value31 - areaRelativeTo20.hei * 0.5 + area.y;
                                }
                            }
                            var e1Cy5: Int;
                            e1Cy5 = e2.cy;
                            var e1Cy6: Float;
                            e1Cy6 = e2.cy;
                            var e1Yr3: Float;
                            e1Yr3 = e2.yr;
                            var value32: Float;
                            value32 = (e1Cy6 + e2.yr) * 24.0;
                            var e1Hei5: Float;
                            e1Hei5 = e2.hei;
                            var value33: Float;
                            value33 = value32 - e2.hei * 0.5;
                            var e1Hei6: Float;
                            e1Hei6 = e2.hei;
                            var value34: Float;
                            value34 = value33 - e2.hei * 0.5;
                            var areaHeiPx: Float;
                            areaHeiPx = area.heiPx;
                            flag5 = value29 >= value34 - area.heiPx * 0.5;
                        } else {
                            flag5 = false;
                        }
                        if (flag5) {
                            var value35: Float;
                            if (area.relativeTo == null) {
                                value35 = area.y;
                            } else {
                                var areaRelativeTo21: Entity;
                                areaRelativeTo21 = area.relativeTo;
                                if (area.relativeTo.affects[0].length > 0) {
                                    var areaRelativeTo22: Entity;
                                    areaRelativeTo22 = area.relativeTo;
                                    var cy14: Int;
                                    cy14 = areaRelativeTo22.cy;
                                    var cy15: Float;
                                    cy15 = areaRelativeTo22.cy;
                                    var yr8: Float;
                                    yr8 = areaRelativeTo22.yr;
                                    var value36: Float;
                                    value36 = (cy15 + areaRelativeTo22.yr) * 24.0;
                                    var areaRelativeTo23: Entity;
                                    areaRelativeTo23 = area.relativeTo;
                                    value35 = value36 - area.relativeTo.hei * 0.5 + area.y;
                                } else {
                                    var areaRelativeTo24: Entity;
                                    areaRelativeTo24 = area.relativeTo;
                                    var cy16: Int;
                                    cy16 = areaRelativeTo24.cy;
                                    var cy17: Float;
                                    cy17 = areaRelativeTo24.cy;
                                    var yr9: Float;
                                    yr9 = areaRelativeTo24.yr;
                                    var value37: Float;
                                    value37 = (cy17 + areaRelativeTo24.yr) * 24.0;
                                    var hei5: Float;
                                    hei5 = areaRelativeTo24.hei;
                                    value35 = value37 - areaRelativeTo24.hei * 0.5 + area.y;
                                }
                            }
                            var e1Cy7: Int;
                            e1Cy7 = e2.cy;
                            var e1Cy8: Float;
                            e1Cy8 = e2.cy;
                            var e1Yr4: Float;
                            e1Yr4 = e2.yr;
                            var value38: Float;
                            value38 = (e1Cy8 + e2.yr) * 24.0;
                            var e1Hei7: Float;
                            e1Hei7 = e2.hei;
                            var value39: Float;
                            value39 = value38 - e2.hei * 0.5;
                            var e1Hei8: Float;
                            e1Hei8 = e2.hei;
                            var value40: Float;
                            value40 = value39 + e2.hei * 0.5;
                            var areaHeiPx2: Float;
                            areaHeiPx2 = area.heiPx;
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
                            var areaRelativeTo25: Entity;
                            areaRelativeTo25 = area.relativeTo;
                            var cx10: Int;
                            cx10 = areaRelativeTo25.cx;
                            var cx11: Float;
                            cx11 = areaRelativeTo25.cx;
                            var xr6: Float;
                            xr6 = areaRelativeTo25.xr;
                            var value42: Float;
                            value42 = cx11 + areaRelativeTo25.xr;
                            var areaRelativeTo26: Entity;
                            areaRelativeTo26 = area.relativeTo;
                            value41 = value42 * 24.0 + area.x * area.relativeTo.dir;
                        }
                        var value43: Float;
                        if (area.relativeTo == null) {
                            value43 = area.y;
                        } else {
                            var areaRelativeTo27: Entity;
                            areaRelativeTo27 = area.relativeTo;
                            if (area.relativeTo.affects[0].length > 0) {
                                var areaRelativeTo28: Entity;
                                areaRelativeTo28 = area.relativeTo;
                                var cy18: Int;
                                cy18 = areaRelativeTo28.cy;
                                var cy19: Float;
                                cy19 = areaRelativeTo28.cy;
                                var yr10: Float;
                                yr10 = areaRelativeTo28.yr;
                                var value44: Float;
                                value44 = cy19 + areaRelativeTo28.yr;
                                var areaRelativeTo29: Entity;
                                areaRelativeTo29 = area.relativeTo;
                                value43 = value44 * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                            } else {
                                var areaRelativeTo30: Entity;
                                areaRelativeTo30 = area.relativeTo;
                                var cy20: Int;
                                cy20 = areaRelativeTo30.cy;
                                var cy21: Float;
                                cy21 = areaRelativeTo30.cy;
                                var yr11: Float;
                                yr11 = areaRelativeTo30.yr;
                                var value45: Float;
                                value45 = cy21 + areaRelativeTo30.yr;
                                var hei6: Float;
                                hei6 = areaRelativeTo30.hei;
                                value43 = value45 * 24.0 - areaRelativeTo30.hei * 0.5 + area.y;
                            }
                        }
                        var e1Cx9: Int;
                        e1Cx9 = e2.cx;
                        var e1Cx10: Float;
                        e1Cx10 = e2.cx;
                        var e1Xr5: Float;
                        e1Xr5 = e2.xr;
                        var value46: Float;
                        value46 = (e1Cx10 + e2.xr) * 24.0;
                        var e1Cy9: Int;
                        e1Cy9 = e2.cy;
                        var e1Cy10: Float;
                        e1Cy10 = e2.cy;
                        var e1Yr5: Float;
                        e1Yr5 = e2.yr;
                        var value47: Float;
                        value47 = (e1Cy10 + e2.yr) * 24.0;
                        var e1Hei9: Float;
                        e1Hei9 = e2.hei;
                        var value48: Float;
                        value48 = value47 - e2.hei * 0.5;
                        var value49: Float;
                        value49 = area.widPx / 24.0 * 24.0 * 0.5;
                        var radius: Float;
                        radius = e2.radius;
                        var value50: Float;
                        value50 = value49 + radius;
                        radius = area.widPx;
                        radius = area.widPx / 24.0;
                        radius *= 24.0;
                        radius *= 0.5;
                        var e1Radius5: Float;
                        e1Radius5 = e2.radius;
                        radius += e2.radius;
                        flag = (value41 - value46) * (value41 - value46) + (value43 - value48) * (value43 - value48) <= value50 * radius;
                    } else {
                        var value51: Float;
                        if (area.relativeTo == null) {
                            value51 = area.x;
                        } else {
                            var areaRelativeTo31: Entity;
                            areaRelativeTo31 = area.relativeTo;
                            var cx12: Int;
                            cx12 = areaRelativeTo31.cx;
                            var cx13: Float;
                            cx13 = areaRelativeTo31.cx;
                            var xr7: Float;
                            xr7 = areaRelativeTo31.xr;
                            var value52: Float;
                            value52 = cx13 + areaRelativeTo31.xr;
                            var areaRelativeTo32: Entity;
                            areaRelativeTo32 = area.relativeTo;
                            value51 = value52 * 24.0 + area.x * area.relativeTo.dir;
                        }
                        var e1Cx11: Int;
                        e1Cx11 = e2.cx;
                        var e1Cx12: Float;
                        e1Cx12 = e2.cx;
                        var e1Xr6: Float;
                        e1Xr6 = e2.xr;
                        var value53: Float;
                        value53 = (e1Cx12 + e2.xr) * 24.0;
                        var areaWidPx7: Float;
                        areaWidPx7 = area.widPx;
                        var value54: Float;
                        value54 = value51 - area.widPx * 0.5;
                        var e1Radius6: Float;
                        e1Radius6 = e2.radius;
                        var flag7: Bool;
                        if (value53 >= value54 - e2.radius * 0.75) {
                            var value55: Float;
                            if (area.relativeTo == null) {
                                value55 = area.x;
                            } else {
                                var areaRelativeTo33: Entity;
                                areaRelativeTo33 = area.relativeTo;
                                var cx14: Int;
                                cx14 = areaRelativeTo33.cx;
                                var cx15: Float;
                                cx15 = areaRelativeTo33.cx;
                                var xr8: Float;
                                xr8 = areaRelativeTo33.xr;
                                var value56: Float;
                                value56 = cx15 + areaRelativeTo33.xr;
                                var areaRelativeTo34: Entity;
                                areaRelativeTo34 = area.relativeTo;
                                value55 = value56 * 24.0 + area.x * area.relativeTo.dir;
                            }
                            var e1Cx13: Int;
                            e1Cx13 = e2.cx;
                            var e1Cx14: Float;
                            e1Cx14 = e2.cx;
                            var e1Xr7: Float;
                            e1Xr7 = e2.xr;
                            var value57: Float;
                            value57 = e1Cx14 + e2.xr;
                            var areaWidPx8: Float;
                            areaWidPx8 = area.widPx;
                            var value58: Float;
                            value58 = value55 + area.widPx * 0.5;
                            var e1Radius7: Float;
                            e1Radius7 = e2.radius;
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
                                var areaRelativeTo35: Entity;
                                areaRelativeTo35 = area.relativeTo;
                                if (area.relativeTo.affects[0].length > 0) {
                                    var areaRelativeTo36: Entity;
                                    areaRelativeTo36 = area.relativeTo;
                                    var cy22: Int;
                                    cy22 = areaRelativeTo36.cy;
                                    var cy23: Float;
                                    cy23 = areaRelativeTo36.cy;
                                    var yr12: Float;
                                    yr12 = areaRelativeTo36.yr;
                                    var value60: Float;
                                    value60 = cy23 + areaRelativeTo36.yr;
                                    var areaRelativeTo37: Entity;
                                    areaRelativeTo37 = area.relativeTo;
                                    value59 = value60 * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                } else {
                                    var areaRelativeTo38: Entity;
                                    areaRelativeTo38 = area.relativeTo;
                                    var cy24: Int;
                                    cy24 = areaRelativeTo38.cy;
                                    var cy25: Float;
                                    cy25 = areaRelativeTo38.cy;
                                    var yr13: Float;
                                    yr13 = areaRelativeTo38.yr;
                                    var value61: Float;
                                    value61 = cy25 + areaRelativeTo38.yr;
                                    var hei7: Float;
                                    hei7 = areaRelativeTo38.hei;
                                    value59 = value61 * 24.0 - areaRelativeTo38.hei * 0.5 + area.y;
                                }
                            }
                            var e1Cy11: Int;
                            e1Cy11 = e2.cy;
                            var e1Cy12: Float;
                            e1Cy12 = e2.cy;
                            var e1Yr6: Float;
                            e1Yr6 = e2.yr;
                            var value62: Float;
                            value62 = (e1Cy12 + e2.yr) * 24.0;
                            var e1Hei10: Float;
                            e1Hei10 = e2.hei;
                            var value63: Float;
                            value63 = value62 - e2.hei * 0.5;
                            var areaHeiPx3: Float;
                            areaHeiPx3 = area.heiPx;
                            var value64: Float;
                            value64 = value59 - area.heiPx * 0.5;
                            var e1Radius8: Float;
                            e1Radius8 = e2.radius;
                            flag8 = value63 >= value64 - e2.radius * 0.75;
                        } else {
                            flag8 = false;
                        }
                        if (flag8) {
                            var value65: Float;
                            if (area.relativeTo == null) {
                                value65 = area.y;
                            } else {
                                var areaRelativeTo39: Entity;
                                areaRelativeTo39 = area.relativeTo;
                                if (area.relativeTo.affects[0].length > 0) {
                                    var areaRelativeTo40: Entity;
                                    areaRelativeTo40 = area.relativeTo;
                                    var cy26: Int;
                                    cy26 = areaRelativeTo40.cy;
                                    var cy27: Float;
                                    cy27 = areaRelativeTo40.cy;
                                    var yr14: Float;
                                    yr14 = areaRelativeTo40.yr;
                                    var value66: Float;
                                    value66 = cy27 + areaRelativeTo40.yr;
                                    var areaRelativeTo41: Entity;
                                    areaRelativeTo41 = area.relativeTo;
                                    value65 = value66 * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                } else {
                                    var areaRelativeTo42: Entity;
                                    areaRelativeTo42 = area.relativeTo;
                                    var cy28: Int;
                                    cy28 = areaRelativeTo42.cy;
                                    var cy29: Float;
                                    cy29 = areaRelativeTo42.cy;
                                    var yr15: Float;
                                    yr15 = areaRelativeTo42.yr;
                                    var value67: Float;
                                    value67 = cy29 + areaRelativeTo42.yr;
                                    var hei8: Float;
                                    hei8 = areaRelativeTo42.hei;
                                    value65 = value67 * 24.0 - areaRelativeTo42.hei * 0.5 + area.y;
                                }
                            }
                            var e1Cy13: Int;
                            e1Cy13 = e2.cy;
                            var e1Cy14: Float;
                            e1Cy14 = e2.cy;
                            var e1Yr7: Float;
                            e1Yr7 = e2.yr;
                            var value68: Float;
                            value68 = (e1Cy14 + e2.yr) * 24.0;
                            var e1Hei11: Float;
                            e1Hei11 = e2.hei;
                            var value69: Float;
                            value69 = value68 - e2.hei * 0.5;
                            var areaHeiPx4: Float;
                            areaHeiPx4 = area.heiPx;
                            var value70: Float;
                            value70 = value65 + area.heiPx * 0.5;
                            var e1Radius9: Float;
                            e1Radius9 = e2.radius;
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
                var map: LevelMap = this.owner._level.map;
                var e1Cx15: Int = e2.cx;
                var e1Cy15: Int = e2.cy;
                var flag12: Bool;
                if (e1Cx15 >= 0 && e1Cx15 < map.wid && e1Cy15 >= 0 && e1Cy15 < map.hei) {
                    var wid2: Int;
                    wid2 = map.wid;
                    flag12 = map.collisions[e1Cx15 + e1Cy15 * map.wid] & 1 != 0;
                } else {
                    flag12 = true;
                }
                if (!flag12) {
                    var owner12: Entity;
                    owner12 = this.owner;
                    var is2: Bool;
                    is2 = Std.is(e2, en.inter.Door);
                    var flag6: Bool;
                    if (!is2 && !Std.is(e2, en.active.EtheralDoorSocle)) {
                        flag6 = false;
                    } else {
                        var levelMap3: LevelMap = (owner12._level == null ? null : owner12._level.map);
                        var e1Cx16: Int;
                        e1Cx16 = e2.cx;
                        var e1Cy16: Int;
                        e1Cy16 = e2.cy;
                        if (e1Cx16 >= 0 && e1Cx16 < levelMap3.wid && e1Cy16 >= 0 && e1Cy16 < levelMap3.hei) {
                            var wid3: Int;
                            wid3 = levelMap3.wid;
                            flag6 = levelMap3.collisions[e1Cx16 + e1Cy16 * levelMap3.wid] & 1 != 0;
                        } else {
                            flag6 = true;
                        }
                    }
                    if (flag6) {
                        var e1Cx17: Int;
                        e1Cx17 = e2.cx;
                        var n3: Int;
                        n3 = e2.cx - 1;
                        var e1Cy17: Int;
                        e1Cy17 = e2.cy;
                        flag11 = owner12.sightCheckCase(n3, e2.cy, (null : Null<Int>)) || owner12.sightCheckCase(e2.cx + 1, e2.cy, (null : Null<Int>));
                    } else {
                        var cx16: Int;
                        cx16 = owner12.cx;
                        var cx17: Float;
                        cx17 = owner12.cx;
                        var xr9: Float;
                        xr9 = owner12.xr;
                        var n4: Int;
                        n4 = Std.int((cx17 + owner12.xr) * 24.0 / 24.0);
                        var cy30: Int;
                        cy30 = owner12.cy;
                        var cy31: Float;
                        cy31 = owner12.cy;
                        var yr16: Float;
                        yr16 = owner12.yr;
                        var value71: Float;
                        value71 = (cy31 + owner12.yr) * 24.0;
                        var hei9: Float;
                        hei9 = owner12.hei;
                        var n6: Int;
                        n6 = Std.int((value71 - owner12.hei * 0.5) / 24.0);
                        var e1Cx18: Int;
                        e1Cx18 = e2.cx;
                        var e1Cx19: Float;
                        e1Cx19 = e2.cx;
                        var e1Xr8: Float;
                        e1Xr8 = e2.xr;
                        var n8: Int;
                        n8 = Std.int((e1Cx19 + e2.xr) * 24.0 / 24.0);
                        var e1Cy18: Int;
                        e1Cy18 = e2.cy;
                        var e1Cy19: Float;
                        e1Cy19 = e2.cy;
                        var e1Yr8: Float;
                        e1Yr8 = e2.yr;
                        var value72: Float;
                        value72 = (e1Cy19 + e2.yr) * 24.0;
                        var e1Hei12: Float;
                        e1Hei12 = e2.hei;
                        var n10: Int;
                        n10 = Std.int((value72 - e2.hei * 0.5) / 24.0);
                        if (pickLimit != null) {
                            var n11: Int;
                            n11 = n4;
                            var n: Int;
                            n = n6;
                            var n2: Int;
                            n2 = n8;
                            var n12: Int;
                            n12 = n10;
                            var levelMap4: LevelMap = (owner12._level == null ? null : owner12._level.map);
                            var levelMap: LevelMap;
                            var collisions: Array<Int>;
                            var wid: Int;
                            var n13: Int;
                            var collision: Int;
                            var flag9: Bool;
                            if (n4 >= 0 && n4 < levelMap4.wid && n6 >= 0 && n6 < levelMap4.hei) {
                                var flag14: Bool;
                                if (n4 >= 0 && n4 < levelMap4.wid && n6 >= 0 && n6 < levelMap4.hei) {
                                    var wid4: Int;
                                    wid4 = levelMap4.wid;
                                    flag14 = levelMap4.collisions[n4 + n6 * levelMap4.wid] & 1 != 0;
                                } else {
                                    flag14 = true;
                                }
                                if (flag14) {
                                    var wid6: Int;
                                    wid6 = levelMap4.wid;
                                    if (levelMap4.collisions[n4 + n6 * levelMap4.wid] & 4 == 0) {
                                        if (pickFlag) {
                                            if (owner12._level == null) {
                                                levelMap = null;
                                            } else {
                                                levelMap = owner12._level.map;
                                            }
                                            if (n4 >= 0 && n4 < levelMap.wid && n6 >= 0 && n6 < levelMap.hei) {
                                                collisions = cast levelMap.collisions;
                                                wid = levelMap.wid;
                                                n13 = n4 + n6 * wid;
                                                collision = collisions[n13];
                                                if (collision & 8 != 0) {
                                                    if (levelMap.hasColl(n4, n6 + 1)) {
                                                        flag9 = ({ var probeY: Int = n6 - 1; n4 >= 0 && n4 < levelMap.wid && probeY >= 0 && probeY < levelMap.hei && levelMap.collisions[n4 + probeY * levelMap.wid] & 512 != 0; });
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
                                    if (owner12._level == null) {
                                        levelMap = null;
                                    } else {
                                        levelMap = owner12._level.map;
                                    }
                                    if (n4 >= 0 && n4 < levelMap.wid && n6 >= 0 && n6 < levelMap.hei) {
                                        collisions = cast levelMap.collisions;
                                        wid = levelMap.wid;
                                        n13 = n4 + n6 * wid;
                                        collision = collisions[n13];
                                        if (collision & 8 != 0) {
                                            if (levelMap.hasColl(n4, n6 + 1)) {
                                                flag9 = ({ var probeY: Int = n6 - 1; n4 >= 0 && n4 < levelMap.wid && probeY >= 0 && probeY < levelMap.hei && levelMap.collisions[n4 + probeY * levelMap.wid] & 512 != 0; });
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
                            var flag15: Bool;
                            if (!flag9) {
                                var levelMap5: LevelMap = (owner12._level == null ? null : owner12._level.map);
                                var pickLimit2: Int;
                                pickLimit2 = cast(pickLimit, Int);
                                var wid7: Int;
                                wid7 = levelMap5.wid;
                                var n14: Int;
                                n14 = n4 + n6 * levelMap5.wid;
                                if (n14 >= levelMap5.fastSpots.length) {
                                    flag15 = false;
                                } else {
                                    var fastSpots2: Array<SpotFlags>;
                                    fastSpots2 = cast levelMap5.fastSpots;
                                    var fastSpot: SpotFlags;
                                    fastSpot = levelMap5.fastSpots[n14];
                                    if (fastSpot != null && (pickLimit2 > 31 ? fastSpot.high : fastSpot.low) & 1 << pickLimit2 != 0) { flag15 = true; } else { flag15 = false; }
                                }
                            } else {
                                flag15 = true;
                            }
                            var flag16: Bool;
                            if (flag15) {
                                var levelMap6: LevelMap = (owner12._level == null ? null : owner12._level.map);
                                var levelMap2: LevelMap;
                                var collisions2: Array<Int>;
                                var wid16: Int;
                                var n15: Int;
                                var collision2: Int;
                                var flag13: Bool;
                                if (n8 >= 0 && n8 < levelMap6.wid && n10 >= 0 && n10 < levelMap6.hei) {
                                    var flag17: Bool;
                                    if (n8 >= 0 && n8 < levelMap6.wid && n10 >= 0 && n10 < levelMap6.hei) {
                                        var wid8: Int;
                                        wid8 = levelMap6.wid;
                                        flag17 = levelMap6.collisions[n8 + n10 * levelMap6.wid] & 1 != 0;
                                    } else {
                                        flag17 = true;
                                    }
                                    if (flag17) {
                                        var wid9: Int;
                                        wid9 = levelMap6.wid;
                                        if (levelMap6.collisions[n8 + n10 * levelMap6.wid] & 4 == 0) {
                                            if (pickFlag) {
                                                if (owner12._level == null) {
                                                    levelMap2 = null;
                                                } else {
                                                    levelMap2 = owner12._level.map;
                                                }
                                                if (n8 >= 0 && n8 < levelMap2.wid && n10 >= 0 && n10 < levelMap2.hei) {
                                                    collisions2 = cast levelMap2.collisions;
                                                    wid16 = levelMap2.wid;
                                                    n15 = n8 + n10 * wid16;
                                                    collision2 = collisions2[n15];
                                                    if (collision2 & 8 != 0) {
                                                        if (levelMap2.hasColl(n8, n10 + 1)) {
                                                            flag13 = ({ var probeY: Int = n10 - 1; n8 >= 0 && n8 < levelMap2.wid && probeY >= 0 && probeY < levelMap2.hei && levelMap2.collisions[n8 + probeY * levelMap2.wid] & 512 != 0; });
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
                                    } else {
                                        flag13 = true;
                                    }
                                } else {
                                    if (pickFlag) {
                                        if (owner12._level == null) {
                                            levelMap2 = null;
                                        } else {
                                            levelMap2 = owner12._level.map;
                                        }
                                        if (n8 >= 0 && n8 < levelMap2.wid && n10 >= 0 && n10 < levelMap2.hei) {
                                            collisions2 = cast levelMap2.collisions;
                                            wid16 = levelMap2.wid;
                                            n15 = n8 + n10 * wid16;
                                            collision2 = collisions2[n15];
                                            if (collision2 & 8 != 0) {
                                                if (levelMap2.hasColl(n8, n10 + 1)) {
                                                    flag13 = ({ var probeY: Int = n10 - 1; n8 >= 0 && n8 < levelMap2.wid && probeY >= 0 && probeY < levelMap2.hei && levelMap2.collisions[n8 + probeY * levelMap2.wid] & 512 != 0; });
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
                                }
                                var flag18: Bool;
                                if (!flag13) {
                                    var levelMap7: LevelMap = (owner12._level == null ? null : owner12._level.map);
                                    var pickLimit3: Int;
                                    pickLimit3 = cast(pickLimit, Int);
                                    var wid10: Int;
                                    wid10 = levelMap7.wid;
                                    var n16: Int;
                                    n16 = n8 + n10 * levelMap7.wid;
                                    if (n16 >= levelMap7.fastSpots.length) {
                                        flag18 = false;
                                    } else {
                                        var fastSpots3: Array<SpotFlags>;
                                        fastSpots3 = cast levelMap7.fastSpots;
                                        var fastSpot2: SpotFlags;
                                        fastSpot2 = levelMap7.fastSpots[n16];
                                        if (fastSpot2 != null && (pickLimit3 > 31 ? fastSpot2.high : fastSpot2.low) & 1 << pickLimit3 != 0) { flag18 = true; } else { flag18 = false; }
                                    }
                                } else {
                                    flag18 = true;
                                }
                                flag16 = !flag18;
                            } else {
                                flag16 = true;
                            }
                            if (flag16) {
                                flag11 = false;
                            } else {
                                var n17: Int;
                                n17 = n10 - n6;
                                var n18: Int;
                                n18 = n8 - n4;
                                var n19: Int;
                                n19 = (n17 < 0 ? -n17 : n17);
                                var n20: Int;
                                n20 = (n18 < 0 ? -n18 : n18);
                                var flag19: Bool;
                                flag19 = n19 > n20;
                                if (flag19) {
                                    n11 = n6;
                                    n = n4;
                                    n2 = n10;
                                    n12 = n8;
                                }
                                if (n2 < n11) {
                                    var n21: Int;
                                    n21 = n11;
                                    n11 = n2;
                                    n2 = n21;
                                    var n22: Int;
                                    n22 = n;
                                    n = n12;
                                    n12 = n22;
                                }
                                var n23: Int;
                                n23 = n2 - n11;
                                var n24: Int;
                                n24 = n12 - n;
                                var n25: Int;
                                var n26: Int = (n24 < 0 ? -n24 : n24);
                                n25 = Math.floor(n26);
                                var n27: Int;
                                n27 = Math.floor(n23 / 2.0);
                                var n5: Int;
                                n5 = n;
                                var n7: Int;
                                n7 = (n < n12 ? 1 : -1);
                                var flag20: Bool;
                                flag20 = true;
                                if (flag19) {
                                    var n9: Int;
                                    n9 = n2 + 1;
                                    for (i in n11...n9) {
                                        var levelMap8: LevelMap = (owner12._level == null ? null : owner12._level.map);
                                        var levelMap9: LevelMap;
                                        var collisions3: Array<Int>;
                                        var wid17: Int;
                                        var n28: Int;
                                        var collision3: Int;
                                        var flag21: Bool;
                                        if (n5 >= 0 && n5 < levelMap8.wid && i >= 0 && i < levelMap8.hei) {
                                            var flag22: Bool;
                                            if (n5 >= 0 && n5 < levelMap8.wid && i >= 0 && i < levelMap8.hei) {
                                                var wid5: Int;
                                                wid5 = levelMap8.wid;
                                                flag22 = levelMap8.collisions[n5 + i * levelMap8.wid] & 1 != 0;
                                            } else {
                                                flag22 = true;
                                            }
                                            if (flag22) {
                                                var wid11: Int;
                                                wid11 = levelMap8.wid;
                                                if (levelMap8.collisions[n5 + i * levelMap8.wid] & 4 == 0) {
                                                    if (pickFlag) {
                                                        if (owner12._level == null) {
                                                            levelMap9 = null;
                                                        } else {
                                                            levelMap9 = owner12._level.map;
                                                        }
                                                        if (n5 >= 0 && n5 < levelMap9.wid && i >= 0 && i < levelMap9.hei) {
                                                            collisions3 = cast levelMap9.collisions;
                                                            wid17 = levelMap9.wid;
                                                            n28 = n5 + i * wid17;
                                                            collision3 = collisions3[n28];
                                                            if (collision3 & 8 != 0) {
                                                                if (levelMap9.hasColl(n5, i + 1)) {
                                                                    flag21 = ({ var probeY: Int = i - 1; n5 >= 0 && n5 < levelMap9.wid && probeY >= 0 && probeY < levelMap9.hei && levelMap9.collisions[n5 + probeY * levelMap9.wid] & 512 != 0; });
                                                                } else {
                                                                    flag21 = true;
                                                                }
                                                            } else {
                                                                flag21 = false;
                                                            }
                                                        } else {
                                                            flag21 = false;
                                                        }
                                                    } else {
                                                        flag21 = false;
                                                    }
                                                } else {
                                                    flag21 = true;
                                                }
                                            } else {
                                                flag21 = true;
                                            }
                                        } else {
                                            if (pickFlag) {
                                                if (owner12._level == null) {
                                                    levelMap9 = null;
                                                } else {
                                                    levelMap9 = owner12._level.map;
                                                }
                                                if (n5 >= 0 && n5 < levelMap9.wid && i >= 0 && i < levelMap9.hei) {
                                                    collisions3 = cast levelMap9.collisions;
                                                    wid17 = levelMap9.wid;
                                                    n28 = n5 + i * wid17;
                                                    collision3 = collisions3[n28];
                                                    if (collision3 & 8 != 0) {
                                                        if (levelMap9.hasColl(n5, i + 1)) {
                                                            flag21 = ({ var probeY: Int = i - 1; n5 >= 0 && n5 < levelMap9.wid && probeY >= 0 && probeY < levelMap9.hei && levelMap9.collisions[n5 + probeY * levelMap9.wid] & 512 != 0; });
                                                        } else {
                                                            flag21 = true;
                                                        }
                                                    } else {
                                                        flag21 = false;
                                                    }
                                                } else {
                                                    flag21 = false;
                                                }
                                            } else {
                                                flag21 = false;
                                            }
                                        }
                                        var flag23: Bool;
                                        if (!flag21) {
                                            var levelMap10: LevelMap = (owner12._level == null ? null : owner12._level.map);
                                            var pickLimit4: Int;
                                            pickLimit4 = cast(pickLimit, Int);
                                            var wid12: Int;
                                            wid12 = levelMap10.wid;
                                            var n29: Int;
                                            n29 = n5 + i * levelMap10.wid;
                                            if (n29 >= levelMap10.fastSpots.length) {
                                                flag23 = false;
                                            } else {
                                                var fastSpots4: Array<SpotFlags>;
                                                fastSpots4 = cast levelMap10.fastSpots;
                                                var fastSpot3: SpotFlags;
                                                fastSpot3 = levelMap10.fastSpots[n29];
                                                if (fastSpot3 != null && (pickLimit4 > 31 ? fastSpot3.high : fastSpot3.low) & 1 << pickLimit4 != 0) { flag23 = true; } else { flag23 = false; }
                                            }
                                        } else {
                                            flag23 = true;
                                        }
                                        if (!flag23) {
                                            flag20 = false;
                                            break;
                                        }
                                        var n30: Int;
                                        n30 = n27 - n25;
                                        n27 = n30;
                                        if (n30 < 0) {
                                            n5 += n7;
                                            n27 += n23;
                                        }
                                    }
                                } else {
                                    var n31: Int;
                                    n31 = n2 + 1;
                                    for (i2 in n11...n31) {
                                        var levelMap11: LevelMap = (owner12._level == null ? null : owner12._level.map);
                                        var levelMap12: LevelMap;
                                        var collisions4: Array<Int>;
                                        var wid18: Int;
                                        var n32: Int;
                                        var collision4: Int;
                                        var flag24: Bool;
                                        if (i2 >= 0 && i2 < levelMap11.wid && n5 >= 0 && n5 < levelMap11.hei) {
                                            var flag25: Bool;
                                            if (i2 >= 0 && i2 < levelMap11.wid && n5 >= 0 && n5 < levelMap11.hei) {
                                                var wid13: Int;
                                                wid13 = levelMap11.wid;
                                                flag25 = levelMap11.collisions[i2 + n5 * levelMap11.wid] & 1 != 0;
                                            } else {
                                                flag25 = true;
                                            }
                                            if (flag25) {
                                                var wid14: Int;
                                                wid14 = levelMap11.wid;
                                                if (levelMap11.collisions[i2 + n5 * levelMap11.wid] & 4 == 0) {
                                                    if (pickFlag) {
                                                        if (owner12._level == null) {
                                                            levelMap12 = null;
                                                        } else {
                                                            levelMap12 = owner12._level.map;
                                                        }
                                                        if (i2 >= 0 && i2 < levelMap12.wid && n5 >= 0 && n5 < levelMap12.hei) {
                                                            collisions4 = cast levelMap12.collisions;
                                                            wid18 = levelMap12.wid;
                                                            n32 = i2 + n5 * wid18;
                                                            collision4 = collisions4[n32];
                                                            if (collision4 & 8 != 0) {
                                                                if (levelMap12.hasColl(i2, n5 + 1)) {
                                                                    flag24 = ({ var probeY: Int = n5 - 1; i2 >= 0 && i2 < levelMap12.wid && probeY >= 0 && probeY < levelMap12.hei && levelMap12.collisions[i2 + probeY * levelMap12.wid] & 512 != 0; });
                                                                } else {
                                                                    flag24 = true;
                                                                }
                                                            } else {
                                                                flag24 = false;
                                                            }
                                                        } else {
                                                            flag24 = false;
                                                        }
                                                    } else {
                                                        flag24 = false;
                                                    }
                                                } else {
                                                    flag24 = true;
                                                }
                                            } else {
                                                flag24 = true;
                                            }
                                        } else {
                                            if (pickFlag) {
                                                if (owner12._level == null) {
                                                    levelMap12 = null;
                                                } else {
                                                    levelMap12 = owner12._level.map;
                                                }
                                                if (i2 >= 0 && i2 < levelMap12.wid && n5 >= 0 && n5 < levelMap12.hei) {
                                                    collisions4 = cast levelMap12.collisions;
                                                    wid18 = levelMap12.wid;
                                                    n32 = i2 + n5 * wid18;
                                                    collision4 = collisions4[n32];
                                                    if (collision4 & 8 != 0) {
                                                        if (levelMap12.hasColl(i2, n5 + 1)) {
                                                            flag24 = ({ var probeY: Int = n5 - 1; i2 >= 0 && i2 < levelMap12.wid && probeY >= 0 && probeY < levelMap12.hei && levelMap12.collisions[i2 + probeY * levelMap12.wid] & 512 != 0; });
                                                        } else {
                                                            flag24 = true;
                                                        }
                                                    } else {
                                                        flag24 = false;
                                                    }
                                                } else {
                                                    flag24 = false;
                                                }
                                            } else {
                                                flag24 = false;
                                            }
                                        }
                                        var flag26: Bool;
                                        if (!flag24) {
                                            var levelMap13: LevelMap = (owner12._level == null ? null : owner12._level.map);
                                            var pickLimit5: Int;
                                            pickLimit5 = cast(pickLimit, Int);
                                            var wid15: Int;
                                            wid15 = levelMap13.wid;
                                            var n33: Int;
                                            n33 = i2 + n5 * levelMap13.wid;
                                            if (n33 >= levelMap13.fastSpots.length) {
                                                flag26 = false;
                                            } else {
                                                var fastSpots5: Array<SpotFlags>;
                                                fastSpots5 = cast levelMap13.fastSpots;
                                                var fastSpot4: SpotFlags;
                                                fastSpot4 = levelMap13.fastSpots[n33];
                                                if (fastSpot4 != null && (pickLimit5 > 31 ? fastSpot4.high : fastSpot4.low) & 1 << pickLimit5 != 0) { flag26 = true; } else { flag26 = false; }
                                            }
                                        } else {
                                            flag26 = true;
                                        }
                                        if (!flag26) {
                                            flag20 = false;
                                            break;
                                        }
                                        var n34: Int;
                                        n34 = n27 - n25;
                                        n27 = n34;
                                        if (n34 < 0) {
                                            n5 += n7;
                                            n27 += n23;
                                        }
                                    }
                                }
                                flag11 = flag20;
                            }
                        } else {
                            var n35: Int;
                            n35 = n4;
                            var n36: Int;
                            n36 = n6;
                            var n37: Int;
                            n37 = n8;
                            var n38: Int;
                            n38 = n10;
                            var isPositionEmptyWithoutOneWay: ((Int, Int) -> Bool) = (pickFlag ? owner12.isPositionEmptyWithoutOneWay : owner12.isPositionEmpty);
                            if (isPositionEmptyWithoutOneWay(n4, n6) && isPositionEmptyWithoutOneWay(n8, n10)) {
                                var n39: Int;
                                n39 = n10 - n6;
                                var n40: Int;
                                n40 = n8 - n4;
                                var n41: Int;
                                n41 = (n39 < 0 ? -n39 : n39);
                                var n42: Int;
                                n42 = (n40 < 0 ? -n40 : n40);
                                var flag27: Bool;
                                flag27 = n41 > n42;
                                if (flag27) {
                                    n35 = n6;
                                    n36 = n4;
                                    n37 = n10;
                                    n38 = n8;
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
                                var flag28: Bool;
                                flag28 = true;
                                if (flag27) {
                                    var n52: Int;
                                    n52 = n37 + 1;
                                    for (i3 in n35...n52) {
                                        var flag29: Bool;
                                        flag29 = isPositionEmptyWithoutOneWay(n50, i3);
                                        if (!flag29) {
                                            flag28 = false;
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
                                        var flag30: Bool;
                                        flag30 = isPositionEmptyWithoutOneWay(i4, n50);
                                        if (!flag30) {
                                            flag28 = false;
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
                                flag11 = flag28;
                            } else {
                                flag11 = false;
                            }
                        }
                    }
                } else {
                    flag11 = true;
                }
            } else {
                flag11 = false;
            }
            if (flag11) {
                tool.atk.AttackUtils.hit(a, e2);
                if (a.isSuccess()) {
                    var itemData3: Rows.ItemRow2;
                    if (this.item == null) {
                        itemData3 = null;
                    } else {
                        var item6: tool.InventItem;
                        item6 = this.item;
                        if (item6._itemData == null) {
                            var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic>;
                            dataItem3 = Data.item;
                            var kind4: tool.InventItemKind;
                            kind4 = item6.kind;
                            switch (kind4) {
                                case Weapon(enumParam1725):
                                    enumParam = enumParam1725;
                                case Active(enumParam1726):
                                    enumParam = enumParam1726;
                                case Talisman(enumParam1727):
                                    enumParam = enumParam1727;
                                case BagItem(enumParam1728):
                                    enumParam = enumParam1728;
                                case __D_Passive:
                                    enumParam = null;
                                case Consumable(enumParam1729):
                                    enumParam = enumParam1729;
                                case PreciousLoot(enumParam1730):
                                    enumParam = enumParam1730;
                                case Meta(enumParam1731):
                                    enumParam = enumParam1731;
                                case Perk(enumParam1732):
                                    enumParam = enumParam1732;
                                case Skin(enumParam1733):
                                    enumParam = enumParam1733;
                                case Head(enumParam1734):
                                    enumParam = enumParam1734;
                                case Aspect(enumParam1735):
                                    enumParam = enumParam1735;
                                case BossRushStatueUnlock(enumParam1736):
                                    enumParam = enumParam1736;
                            }
                            var byId3: haxe.ds.StringMap<Dynamic>;
                            byId3 = dataItem3.byId;
                            item6._itemData = dataItem3.byId.get(enumParam);
                        }
                        itemData3 = (cast item6._itemData);
                    }
                    var props3: Rows.ItemRowProps;
                    props3 = itemData3.props;
                    e2.setAffectS(8, cast(itemData3.props.duration2, Float));
                    var owner13: Entity;
                    owner13 = this.owner;
                    var cx: Int = e2.cx;
                    var dir: Int;
                    if (e2 == null) {
                        dir = owner13.dir;
                    } else {
                        var cx18: Int;
                        cx18 = owner13.cx;
                        var cx19: Float;
                        cx19 = owner13.cx;
                        var xr10: Float;
                        xr10 = owner13.xr;
                        var value73: Float;
                        value73 = cx19 + owner13.xr;
                        var e1Cx20: Int;
                        e1Cx20 = e2.cx;
                        var e1Cx21: Float;
                        e1Cx21 = e2.cx;
                        var e1Xr9: Float;
                        e1Xr9 = e2.xr;
                        if ((e1Cx21 + e2.xr) * 24.0 < value73 * 24.0) {
                            dir = -1;
                        } else {
                            dir = 1;
                        }
                    }
                    var itemData4: Rows.ItemRow2;
                    if (this.item == null) {
                        itemData4 = null;
                    } else {
                        var item7: tool.InventItem;
                        item7 = this.item;
                        if (item7._itemData == null) {
                            var dataItem4: cdb.Types.IndexId<Dynamic, Dynamic>;
                            dataItem4 = Data.item;
                            var kind5: tool.InventItemKind;
                            kind5 = item7.kind;
                            switch (kind5) {
                                case Weapon(enumParam1737):
                                    enumParam = enumParam1737;
                                case Active(enumParam1738):
                                    enumParam = enumParam1738;
                                case Talisman(enumParam1739):
                                    enumParam = enumParam1739;
                                case BagItem(enumParam1740):
                                    enumParam = enumParam1740;
                                case __D_Passive:
                                    enumParam = null;
                                case Consumable(enumParam1741):
                                    enumParam = enumParam1741;
                                case PreciousLoot(enumParam1742):
                                    enumParam = enumParam1742;
                                case Meta(enumParam1743):
                                    enumParam = enumParam1743;
                                case Perk(enumParam1744):
                                    enumParam = enumParam1744;
                                case Skin(enumParam1745):
                                    enumParam = enumParam1745;
                                case Head(enumParam1746):
                                    enumParam = enumParam1746;
                                case Aspect(enumParam1747):
                                    enumParam = enumParam1747;
                                case BossRushStatueUnlock(enumParam1748):
                                    enumParam = enumParam1748;
                            }
                            var byId4: haxe.ds.StringMap<Dynamic>;
                            byId4 = dataItem4.byId;
                            item7._itemData = dataItem4.byId.get(enumParam);
                        }
                        itemData4 = (cast item7._itemData);
                    }
                    var dir2: Float;
                    dir2 = dir;
                    var props4: Rows.ItemRowProps;
                    props4 = itemData4.props;
                    e2.bump(dir2 * cast(itemData4.props.bump, Float), 0.0, null);
                }
            }
            if (Std.is(e2, en.Mob)) {
                (cast e2 : en.Mob).removeAllThreatFor(this.owner);
            }
        }
        this.owner._level.viewport.bumpAng(Math.PI / 2.0, null);
        var itemData6: Rows.ItemRow2;
        if (this.item == null) {
            itemData6 = null;
        } else {
            var item8: tool.InventItem = this.item;
            if (item8._itemData == null) {
                var dataItem5: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem5 = Data.item;
                var kind6: tool.InventItemKind;
                kind6 = item8.kind;
                switch (kind6) {
                    case Weapon(enumParam1749):
                        enumParam = enumParam1749;
                    case Active(enumParam1750):
                        enumParam = enumParam1750;
                    case Talisman(enumParam1751):
                        enumParam = enumParam1751;
                    case BagItem(enumParam1752):
                        enumParam = enumParam1752;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam1753):
                        enumParam = enumParam1753;
                    case PreciousLoot(enumParam1754):
                        enumParam = enumParam1754;
                    case Meta(enumParam1755):
                        enumParam = enumParam1755;
                    case Perk(enumParam1756):
                        enumParam = enumParam1756;
                    case Skin(enumParam1757):
                        enumParam = enumParam1757;
                    case Head(enumParam1758):
                        enumParam = enumParam1758;
                    case Aspect(enumParam1759):
                        enumParam = enumParam1759;
                    case BossRushStatueUnlock(enumParam1760):
                        enumParam = enumParam1760;
                }
                item8._itemData = dataItem5.byId.get(enumParam);
            }
            itemData6 = (cast item8._itemData);
        }
        var duration: Float = super.getModifiedDuration(cast(itemData6.props.duration, Float));
        var tier: Int = this.owner.getRelevantTierFor(this.item);
        var itemData7: Rows.ItemRow2;
        if (this.item == null) {
            itemData7 = null;
        } else {
            var item9: tool.InventItem = this.item;
            if (item9._itemData == null) {
                var dataItem6: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem6 = Data.item;
                var kind7: tool.InventItemKind;
                kind7 = item9.kind;
                switch (kind7) {
                    case Weapon(enumParam1761):
                        enumParam = enumParam1761;
                    case Active(enumParam1762):
                        enumParam = enumParam1762;
                    case Talisman(enumParam1763):
                        enumParam = enumParam1763;
                    case BagItem(enumParam1764):
                        enumParam = enumParam1764;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam1765):
                        enumParam = enumParam1765;
                    case PreciousLoot(enumParam1766):
                        enumParam = enumParam1766;
                    case Meta(enumParam1767):
                        enumParam = enumParam1767;
                    case Perk(enumParam1768):
                        enumParam = enumParam1768;
                    case Skin(enumParam1769):
                        enumParam = enumParam1769;
                    case Head(enumParam1770):
                        enumParam = enumParam1770;
                    case Aspect(enumParam1771):
                        enumParam = enumParam1771;
                    case BossRushStatueUnlock(enumParam1772):
                        enumParam = enumParam1772;
                }
                item9._itemData = dataItem6.byId.get(enumParam);
            }
            itemData7 = (cast item9._itemData);
        }
        var propsPrct: Null<Float> = itemData7.props.prct;
        var itemData8: Rows.ItemRow2;
        if (this.item == null) {
            itemData8 = null;
        } else {
            var item10: tool.InventItem = this.item;
            if (item10._itemData == null) {
                var dataItem7: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem7 = Data.item;
                var kind8: tool.InventItemKind;
                kind8 = item10.kind;
                switch (kind8) {
                    case Weapon(enumParam1773):
                        enumParam = enumParam1773;
                    case Active(enumParam1774):
                        enumParam = enumParam1774;
                    case Talisman(enumParam1775):
                        enumParam = enumParam1775;
                    case BagItem(enumParam1776):
                        enumParam = enumParam1776;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam1777):
                        enumParam = enumParam1777;
                    case PreciousLoot(enumParam1778):
                        enumParam = enumParam1778;
                    case Meta(enumParam1779):
                        enumParam = enumParam1779;
                    case Perk(enumParam1780):
                        enumParam = enumParam1780;
                    case Skin(enumParam1781):
                        enumParam = enumParam1781;
                    case Head(enumParam1782):
                        enumParam = enumParam1782;
                    case Aspect(enumParam1783):
                        enumParam = enumParam1783;
                    case BossRushStatueUnlock(enumParam1784):
                        enumParam = enumParam1784;
                }
                item10._itemData = dataItem7.byId.get(enumParam);
            }
            itemData8 = (cast item10._itemData);
        }
        var value74: Float = cast(propsPrct, Float) + cast(itemData8.commonProps.customScaling, Float) * (tier - 1);
        var itemData9: Rows.ItemRow2;
        if (this.item == null) {
            itemData9 = null;
        } else {
            var item11: tool.InventItem = this.item;
            if (item11._itemData == null) {
                var dataItem8: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem8 = Data.item;
                var kind9: tool.InventItemKind;
                kind9 = item11.kind;
                switch (kind9) {
                    case Weapon(enumParam1785):
                        enumParam = enumParam1785;
                    case Active(enumParam1786):
                        enumParam = enumParam1786;
                    case Talisman(enumParam1787):
                        enumParam = enumParam1787;
                    case BagItem(enumParam1788):
                        enumParam = enumParam1788;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam1789):
                        enumParam = enumParam1789;
                    case PreciousLoot(enumParam1790):
                        enumParam = enumParam1790;
                    case Meta(enumParam1791):
                        enumParam = enumParam1791;
                    case Perk(enumParam1792):
                        enumParam = enumParam1792;
                    case Skin(enumParam1793):
                        enumParam = enumParam1793;
                    case Head(enumParam1794):
                        enumParam = enumParam1794;
                    case Aspect(enumParam1795):
                        enumParam = enumParam1795;
                    case BossRushStatueUnlock(enumParam1796):
                        enumParam = enumParam1796;
                }
                item11._itemData = dataItem8.byId.get(enumParam);
            }
            itemData9 = (cast item11._itemData);
        }
        var propsPrct2: Float = cast(itemData9.props.prct, Float);
        var itemData5: Rows.ItemRow2;
        if (this.item == null) {
            itemData5 = null;
        } else {
            var item12: tool.InventItem = this.item;
            if (item12._itemData == null) {
                var dataItem9: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem9 = Data.item;
                var kind10: tool.InventItemKind;
                kind10 = item12.kind;
                switch (kind10) {
                    case Weapon(enumParam1797):
                        enumParam = enumParam1797;
                    case Active(enumParam1798):
                        enumParam = enumParam1798;
                    case Talisman(enumParam1799):
                        enumParam = enumParam1799;
                    case BagItem(enumParam1800):
                        enumParam = enumParam1800;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam1801):
                        enumParam = enumParam1801;
                    case PreciousLoot(enumParam1802):
                        enumParam = enumParam1802;
                    case Meta(enumParam1803):
                        enumParam = enumParam1803;
                    case Perk(enumParam1804):
                        enumParam = enumParam1804;
                    case Skin(enumParam1805):
                        enumParam = enumParam1805;
                    case Head(enumParam1806):
                        enumParam = enumParam1806;
                    case Aspect(enumParam1807):
                        enumParam = enumParam1807;
                    case BossRushStatueUnlock(enumParam1808):
                        enumParam = enumParam1808;
                }
                item12._itemData = dataItem9.byId.get(enumParam);
            }
            itemData5 = (cast item12._itemData);
        }
        var commonPropsScaledValueCap: Float = cast(itemData5.commonProps.scaledValueCap, Float);
        var dmgBuff: Float;
        if (value74 < propsPrct2) {
            dmgBuff = propsPrct2;
        } else {
            if (commonPropsScaledValueCap < value74) {
                dmgBuff = commonPropsScaledValueCap;
            } else {
                dmgBuff = value74;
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
                var aff: { var a: Int; var t: Float; var uniqId: Int; var val: Float; };
                aff = this.owner.getShortestAffect(136, null);
                this.owner.removeAffects(aff);
                var cd2: tool.Cooldown;
                cd2 = this.cd;
                var value: Float;
                cd2._setF(-2000683008, 0.1 * this.cd.baseFps, false);
            }
        }
    }

    public override function fixedUpdate(): Void {
        var owner: Entity = this.owner;
        if (owner.life > 0 && !owner.destroyed && !this.cd.fastCheck.exists(-2000683008)) {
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
