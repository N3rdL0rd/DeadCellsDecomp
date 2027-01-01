// This file has been completely decompiled.
package tool.weap;

import level.Platform;
import tool.Weapon;
import en.Active;

class ParryBlade extends tool.Weapon {
    public function new(o: en.Hero, i: tool.InventItem) {
        super(o, i);
    }

    public override function onExecute(): Bool {
        super.onExecute();
        var owner2: en.Hero = this.owner;
        var ownerDir: Int = this.owner.dir;
        var propsBump: Float = cast(super.get_curSkillInf().props.bump, Float);
        var value: Float = ownerDir * propsBump;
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
        this.owner._level.viewport.bumpDir(this.owner.dir, this.itemInf.props.bump);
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
                this.hitFromWeapon(e2);
                anyHit = true;
            }
        }
        return anyHit;
    }

    public override function doAreaEffect(area: tool.Area): Void {
        for (e in this.owner._level.getEntities(en.Grenade)) {
            if (e.parent != null && e.life > 0 && !e.destroyed) {
                var flag: Bool;
                if (e.life > 0 && !e.destroyed) {
                    if (e.useRectHitbox) {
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
                            var eCx: Int = e.cx;
                            var eCx2: Float = e.cx;
                            var eXr: Float = e.xr;
                            var value3: Float = (eCx2 + e.xr) * 24.0;
                            var eRadius: Float = e.radius;
                            var diff: Float = value3 - e.radius;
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
                                var eCx3: Int = e.cx;
                                var eCx4: Float = e.cx;
                                var eXr2: Float = e.xr;
                                var value7: Float = (eCx4 + e.xr) * 24.0;
                                var eRadius2: Float = e.radius;
                                var value8: Float = value7 + e.radius;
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
                                var eCy: Int = e.cy;
                                var eCy2: Float = e.cy;
                                var eYr: Float = e.yr;
                                var value12: Float = (eCy2 + e.yr) * 24.0;
                                var eHei: Float = e.hei;
                                var value13: Float = value12 - e.hei * 0.5;
                                var eHei2: Float = e.hei;
                                var value14: Float = value13 - e.hei * 0.5;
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
                                var eCy3: Int = e.cy;
                                var eCy4: Float = e.cy;
                                var eYr2: Float = e.yr;
                                var value18: Float = (eCy4 + e.yr) * 24.0;
                                var eHei3: Float = e.hei;
                                var value19: Float = value18 - e.hei * 0.5;
                                var eHei4: Float = e.hei;
                                var value20: Float = value19 + e.hei * 0.5;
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
                            var eCx5: Int = e.cx;
                            var eCx6: Float = e.cx;
                            var eXr3: Float = e.xr;
                            var value23: Float = (eCx6 + e.xr) * 24.0;
                            var eRadius3: Float = e.radius;
                            var diff: Float = value23 - e.radius;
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
                                var eCx7: Int = e.cx;
                                var eCx8: Float = e.cx;
                                var eXr4: Float = e.xr;
                                var value27: Float = (eCx8 + e.xr) * 24.0;
                                var eRadius4: Float = e.radius;
                                var value28: Float = value27 + e.radius;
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
                                var eCy5: Int = e.cy;
                                var eCy6: Float = e.cy;
                                var eYr3: Float = e.yr;
                                var value32: Float = (eCy6 + e.yr) * 24.0;
                                var eHei5: Float = e.hei;
                                var value33: Float = value32 - e.hei * 0.5;
                                var eHei6: Float = e.hei;
                                var value34: Float = value33 - e.hei * 0.5;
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
                                var eCy7: Int = e.cy;
                                var eCy8: Float = e.cy;
                                var eYr4: Float = e.yr;
                                var value38: Float = (eCy8 + e.yr) * 24.0;
                                var eHei7: Float = e.hei;
                                var value39: Float = value38 - e.hei * 0.5;
                                var eHei8: Float = e.hei;
                                var value40: Float = value39 + e.hei * 0.5;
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
                            var eCx9: Int = e.cx;
                            var eCx10: Float = e.cx;
                            var eXr5: Float = e.xr;
                            var value46: Float = (eCx10 + e.xr) * 24.0;
                            var eCy9: Int = e.cy;
                            var eCy10: Float = e.cy;
                            var eYr5: Float = e.yr;
                            var value47: Float = (eCy10 + e.yr) * 24.0;
                            var eHei9: Float = e.hei;
                            var value48: Float = value47 - e.hei * 0.5;
                            var areaWidPx7: Float = area.widPx;
                            var value49: Float = area.widPx / 24.0 * 24.0 * 0.5;
                            var eRadius5: Float = e.radius;
                            var value50: Float = value49 + e.radius;
                            var areaWidPx8: Float = area.widPx;
                            var wid: Float = area.widPx / 24.0;
                            var eRadius6: Float = e.radius;
                            flag = (value41 - value46) * (value41 - value46) + (value43 - value48) * (value43 - value48) <= value50 * (wid * 24.0 * 0.5 + e.radius);
                        } else {
                            var value52: Float;
                            if (area.relativeTo == null) {
                                value52 = area.x;
                            } else {
                                var areaRelativeTo31: Entity = area.relativeTo;
                                var cx12: Int = areaRelativeTo31.cx;
                                var cx13: Float = areaRelativeTo31.cx;
                                var xr7: Float = areaRelativeTo31.xr;
                                var value53: Float = cx13 + areaRelativeTo31.xr;
                                var areaRelativeTo32: Entity = area.relativeTo;
                                value52 = value53 * 24.0 + area.x * area.relativeTo.dir;
                            }
                            var eCx11: Int = e.cx;
                            var eCx12: Float = e.cx;
                            var eXr6: Float = e.xr;
                            var value54: Float = (eCx12 + e.xr) * 24.0;
                            var areaWidPx9: Float = area.widPx;
                            var value55: Float = value52 - area.widPx * 0.5;
                            var eRadius7: Float = e.radius;
                            var flag6: Bool;
                            if (value54 >= value55 - e.radius * 0.75) {
                                var value56: Float;
                                if (area.relativeTo == null) {
                                    value56 = area.x;
                                } else {
                                    var areaRelativeTo33: Entity = area.relativeTo;
                                    var cx14: Int = areaRelativeTo33.cx;
                                    var cx15: Float = areaRelativeTo33.cx;
                                    var xr8: Float = areaRelativeTo33.xr;
                                    var value57: Float = cx15 + areaRelativeTo33.xr;
                                    var areaRelativeTo34: Entity = area.relativeTo;
                                    value56 = value57 * 24.0 + area.x * area.relativeTo.dir;
                                }
                                var eCx13: Int = e.cx;
                                var eCx14: Float = e.cx;
                                var eXr7: Float = e.xr;
                                var value58: Float = eCx14 + e.xr;
                                var areaWidPx10: Float = area.widPx;
                                var value59: Float = value56 + area.widPx * 0.5;
                                var eRadius8: Float = e.radius;
                                flag6 = value58 * 24.0 < value59 + e.radius * 0.75;
                            } else {
                                flag6 = false;
                            }
                            var flag7: Bool;
                            if (flag6) {
                                var value60: Float;
                                if (area.relativeTo == null) {
                                    value60 = area.y;
                                } else {
                                    var areaRelativeTo35: Entity = area.relativeTo;
                                    if (area.relativeTo.affects[0].length > 0) {
                                        var areaRelativeTo36: Entity = area.relativeTo;
                                        var cy22: Int = areaRelativeTo36.cy;
                                        var cy23: Float = areaRelativeTo36.cy;
                                        var yr12: Float = areaRelativeTo36.yr;
                                        var value61: Float = cy23 + areaRelativeTo36.yr;
                                        var areaRelativeTo37: Entity = area.relativeTo;
                                        value60 = value61 * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                    } else {
                                        var areaRelativeTo38: Entity = area.relativeTo;
                                        var cy24: Int = areaRelativeTo38.cy;
                                        var cy25: Float = areaRelativeTo38.cy;
                                        var yr13: Float = areaRelativeTo38.yr;
                                        var value62: Float = cy25 + areaRelativeTo38.yr;
                                        var hei7: Float = areaRelativeTo38.hei;
                                        value60 = value62 * 24.0 - areaRelativeTo38.hei * 0.5 + area.y;
                                    }
                                }
                                var eCy11: Int = e.cy;
                                var eCy12: Float = e.cy;
                                var eYr6: Float = e.yr;
                                var value63: Float = (eCy12 + e.yr) * 24.0;
                                var eHei10: Float = e.hei;
                                var value64: Float = value63 - e.hei * 0.5;
                                var areaHeiPx3: Float = area.heiPx;
                                var value65: Float = value60 - area.heiPx * 0.5;
                                var eRadius9: Float = e.radius;
                                flag7 = value64 >= value65 - e.radius * 0.75;
                            } else {
                                flag7 = false;
                            }
                            if (flag7) {
                                var value66: Float;
                                if (area.relativeTo == null) {
                                    value66 = area.y;
                                } else {
                                    var areaRelativeTo39: Entity = area.relativeTo;
                                    if (area.relativeTo.affects[0].length > 0) {
                                        var areaRelativeTo40: Entity = area.relativeTo;
                                        var cy26: Int = areaRelativeTo40.cy;
                                        var cy27: Float = areaRelativeTo40.cy;
                                        var yr14: Float = areaRelativeTo40.yr;
                                        var value67: Float = cy27 + areaRelativeTo40.yr;
                                        var areaRelativeTo41: Entity = area.relativeTo;
                                        value66 = value67 * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                    } else {
                                        var areaRelativeTo42: Entity = area.relativeTo;
                                        var cy28: Int = areaRelativeTo42.cy;
                                        var cy29: Float = areaRelativeTo42.cy;
                                        var yr15: Float = areaRelativeTo42.yr;
                                        var value68: Float = cy29 + areaRelativeTo42.yr;
                                        var hei8: Float = areaRelativeTo42.hei;
                                        value66 = value68 * 24.0 - areaRelativeTo42.hei * 0.5 + area.y;
                                    }
                                }
                                var eCy13: Int = e.cy;
                                var eCy14: Float = e.cy;
                                var eYr7: Float = e.yr;
                                var value69: Float = (eCy14 + e.yr) * 24.0;
                                var eHei11: Float = e.hei;
                                var value70: Float = value69 - e.hei * 0.5;
                                var areaHeiPx4: Float = area.heiPx;
                                var value71: Float = value66 + area.heiPx * 0.5;
                                var eRadius10: Float = e.radius;
                                flag = value70 < value71 + e.radius * 0.75;
                            } else {
                                flag = false;
                            }
                        }
                    }
                } else {
                    flag = false;
                }
                var flag8: Bool;
                if (flag) {
                    var item: tool.InventItem;
                    item = this.item;
                    var itemKind: tool.InventItemKind = this.item.kind;
                    var kindId: String;
                    switch (itemKind) {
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
                    flag8 = kindId == "Shovel" || !this.owner.cd.has("gRepel");
                } else {
                    flag8 = false;
                }
                if (flag8 && Std.is(e.parent, en.Mob)) {
                    this.activateCrits();
                }
            }
        }
        super.doAreaEffect(area);
        for (b in this.owner._level.getEntities(en.Bullet)) {
            var flag9: Bool;
            if (!b.noCounterBullet) {
                if (b.life > 0 && !b.destroyed) {
                    if (b.useRectHitbox) {
                        if (area.isCircle) {
                            var value72: Float;
                            if (area.relativeTo == null) {
                                value72 = area.x;
                            } else {
                                var areaRelativeTo43: Entity = area.relativeTo;
                                var cx16: Int = areaRelativeTo43.cx;
                                var cx17: Float = areaRelativeTo43.cx;
                                var xr9: Float = areaRelativeTo43.xr;
                                var value73: Float = (cx17 + areaRelativeTo43.xr) * 24.0;
                                var areaRelativeTo44: Entity = area.relativeTo;
                                value72 = value73 + area.x * area.relativeTo.dir;
                            }
                            var bCx: Int = b.cx;
                            var bCx2: Float = b.cx;
                            var bXr: Float = b.xr;
                            var value74: Float = (bCx2 + b.xr) * 24.0;
                            var bRadius: Float = b.radius;
                            var diff: Float = value74 - b.radius;
                            var areaWidPx11: Float = area.widPx;
                            var flag10: Bool;
                            if (value72 >= diff - area.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                var value76: Float;
                                if (area.relativeTo == null) {
                                    value76 = area.x;
                                } else {
                                    var areaRelativeTo45: Entity = area.relativeTo;
                                    var cx18: Int = areaRelativeTo45.cx;
                                    var cx19: Float = areaRelativeTo45.cx;
                                    var xr10: Float = areaRelativeTo45.xr;
                                    var value77: Float = (cx19 + areaRelativeTo45.xr) * 24.0;
                                    var areaRelativeTo46: Entity = area.relativeTo;
                                    value76 = value77 + area.x * area.relativeTo.dir;
                                }
                                var bCx3: Int = b.cx;
                                var bCx4: Float = b.cx;
                                var bXr2: Float = b.xr;
                                var value78: Float = (bCx4 + b.xr) * 24.0;
                                var bRadius2: Float = b.radius;
                                var value79: Float = value78 + b.radius;
                                var areaWidPx12: Float = area.widPx;
                                flag10 = value76 < value79 + area.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                flag10 = false;
                            }
                            var flag11: Bool;
                            if (flag10) {
                                var value80: Float;
                                if (area.relativeTo == null) {
                                    value80 = area.y;
                                } else {
                                    var areaRelativeTo47: Entity = area.relativeTo;
                                    if (area.relativeTo.affects[0].length > 0) {
                                        var areaRelativeTo48: Entity = area.relativeTo;
                                        var cy30: Int = areaRelativeTo48.cy;
                                        var cy31: Float = areaRelativeTo48.cy;
                                        var yr16: Float = areaRelativeTo48.yr;
                                        var value81: Float = (cy31 + areaRelativeTo48.yr) * 24.0;
                                        var areaRelativeTo49: Entity = area.relativeTo;
                                        value80 = value81 - area.relativeTo.hei * 0.5 + area.y;
                                    } else {
                                        var areaRelativeTo50: Entity = area.relativeTo;
                                        var cy32: Int = areaRelativeTo50.cy;
                                        var cy33: Float = areaRelativeTo50.cy;
                                        var yr17: Float = areaRelativeTo50.yr;
                                        var value82: Float = (cy33 + areaRelativeTo50.yr) * 24.0;
                                        var hei9: Float = areaRelativeTo50.hei;
                                        value80 = value82 - areaRelativeTo50.hei * 0.5 + area.y;
                                    }
                                }
                                var bCy: Int = b.cy;
                                var bCy2: Float = b.cy;
                                var bYr: Float = b.yr;
                                var value83: Float = (bCy2 + b.yr) * 24.0;
                                var bHei: Float = b.hei;
                                var value84: Float = value83 - b.hei * 0.5;
                                var bHei2: Float = b.hei;
                                var value85: Float = value84 - b.hei * 0.5;
                                var areaWidPx13: Float = area.widPx;
                                flag11 = value80 >= value85 - area.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                flag11 = false;
                            }
                            if (flag11) {
                                var value86: Float;
                                if (area.relativeTo == null) {
                                    value86 = area.y;
                                } else {
                                    var areaRelativeTo51: Entity = area.relativeTo;
                                    if (area.relativeTo.affects[0].length > 0) {
                                        var areaRelativeTo52: Entity = area.relativeTo;
                                        var cy34: Int = areaRelativeTo52.cy;
                                        var cy35: Float = areaRelativeTo52.cy;
                                        var yr18: Float = areaRelativeTo52.yr;
                                        var value87: Float = (cy35 + areaRelativeTo52.yr) * 24.0;
                                        var areaRelativeTo53: Entity = area.relativeTo;
                                        value86 = value87 - area.relativeTo.hei * 0.5 + area.y;
                                    } else {
                                        var areaRelativeTo54: Entity = area.relativeTo;
                                        var cy36: Int = areaRelativeTo54.cy;
                                        var cy37: Float = areaRelativeTo54.cy;
                                        var yr19: Float = areaRelativeTo54.yr;
                                        var value88: Float = (cy37 + areaRelativeTo54.yr) * 24.0;
                                        var hei10: Float = areaRelativeTo54.hei;
                                        value86 = value88 - areaRelativeTo54.hei * 0.5 + area.y;
                                    }
                                }
                                var bCy3: Int = b.cy;
                                var bCy4: Float = b.cy;
                                var bYr2: Float = b.yr;
                                var value89: Float = (bCy4 + b.yr) * 24.0;
                                var bHei3: Float = b.hei;
                                var value90: Float = value89 - b.hei * 0.5;
                                var bHei4: Float = b.hei;
                                var value91: Float = value90 + b.hei * 0.5;
                                var areaWidPx14: Float = area.widPx;
                                flag9 = value86 < value91 + area.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                flag9 = false;
                            }
                        } else {
                            var value92: Float;
                            if (area.relativeTo == null) {
                                value92 = area.x;
                            } else {
                                var areaRelativeTo55: Entity = area.relativeTo;
                                var cx20: Int = areaRelativeTo55.cx;
                                var cx21: Float = areaRelativeTo55.cx;
                                var xr11: Float = areaRelativeTo55.xr;
                                var value93: Float = (cx21 + areaRelativeTo55.xr) * 24.0;
                                var areaRelativeTo56: Entity = area.relativeTo;
                                value92 = value93 + area.x * area.relativeTo.dir;
                            }
                            var bCx5: Int = b.cx;
                            var bCx6: Float = b.cx;
                            var bXr3: Float = b.xr;
                            var value94: Float = (bCx6 + b.xr) * 24.0;
                            var bRadius3: Float = b.radius;
                            var diff: Float = value94 - b.radius;
                            var areaWidPx15: Float = area.widPx;
                            var flag12: Bool;
                            if (value92 >= diff - area.widPx * 0.5) {
                                var value96: Float;
                                if (area.relativeTo == null) {
                                    value96 = area.x;
                                } else {
                                    var areaRelativeTo57: Entity = area.relativeTo;
                                    var cx22: Int = areaRelativeTo57.cx;
                                    var cx23: Float = areaRelativeTo57.cx;
                                    var xr12: Float = areaRelativeTo57.xr;
                                    var value97: Float = (cx23 + areaRelativeTo57.xr) * 24.0;
                                    var areaRelativeTo58: Entity = area.relativeTo;
                                    value96 = value97 + area.x * area.relativeTo.dir;
                                }
                                var bCx7: Int = b.cx;
                                var bCx8: Float = b.cx;
                                var bXr4: Float = b.xr;
                                var value98: Float = (bCx8 + b.xr) * 24.0;
                                var bRadius4: Float = b.radius;
                                var value99: Float = value98 + b.radius;
                                var areaWidPx16: Float = area.widPx;
                                flag12 = value96 < value99 + area.widPx * 0.5;
                            } else {
                                flag12 = false;
                            }
                            var flag13: Bool;
                            if (flag12) {
                                var value100: Float;
                                if (area.relativeTo == null) {
                                    value100 = area.y;
                                } else {
                                    var areaRelativeTo59: Entity = area.relativeTo;
                                    if (area.relativeTo.affects[0].length > 0) {
                                        var areaRelativeTo60: Entity = area.relativeTo;
                                        var cy38: Int = areaRelativeTo60.cy;
                                        var cy39: Float = areaRelativeTo60.cy;
                                        var yr20: Float = areaRelativeTo60.yr;
                                        var value101: Float = (cy39 + areaRelativeTo60.yr) * 24.0;
                                        var areaRelativeTo61: Entity = area.relativeTo;
                                        value100 = value101 - area.relativeTo.hei * 0.5 + area.y;
                                    } else {
                                        var areaRelativeTo62: Entity = area.relativeTo;
                                        var cy40: Int = areaRelativeTo62.cy;
                                        var cy41: Float = areaRelativeTo62.cy;
                                        var yr21: Float = areaRelativeTo62.yr;
                                        var value102: Float = (cy41 + areaRelativeTo62.yr) * 24.0;
                                        var hei11: Float = areaRelativeTo62.hei;
                                        value100 = value102 - areaRelativeTo62.hei * 0.5 + area.y;
                                    }
                                }
                                var bCy5: Int = b.cy;
                                var bCy6: Float = b.cy;
                                var bYr3: Float = b.yr;
                                var value103: Float = (bCy6 + b.yr) * 24.0;
                                var bHei5: Float = b.hei;
                                var value104: Float = value103 - b.hei * 0.5;
                                var bHei6: Float = b.hei;
                                var value105: Float = value104 - b.hei * 0.5;
                                var areaHeiPx5: Float = area.heiPx;
                                flag13 = value100 >= value105 - area.heiPx * 0.5;
                            } else {
                                flag13 = false;
                            }
                            if (flag13) {
                                var value106: Float;
                                if (area.relativeTo == null) {
                                    value106 = area.y;
                                } else {
                                    var areaRelativeTo63: Entity = area.relativeTo;
                                    if (area.relativeTo.affects[0].length > 0) {
                                        var areaRelativeTo64: Entity = area.relativeTo;
                                        var cy42: Int = areaRelativeTo64.cy;
                                        var cy43: Float = areaRelativeTo64.cy;
                                        var yr22: Float = areaRelativeTo64.yr;
                                        var value107: Float = (cy43 + areaRelativeTo64.yr) * 24.0;
                                        var areaRelativeTo65: Entity = area.relativeTo;
                                        value106 = value107 - area.relativeTo.hei * 0.5 + area.y;
                                    } else {
                                        var areaRelativeTo66: Entity = area.relativeTo;
                                        var cy44: Int = areaRelativeTo66.cy;
                                        var cy45: Float = areaRelativeTo66.cy;
                                        var yr23: Float = areaRelativeTo66.yr;
                                        var value108: Float = (cy45 + areaRelativeTo66.yr) * 24.0;
                                        var hei12: Float = areaRelativeTo66.hei;
                                        value106 = value108 - areaRelativeTo66.hei * 0.5 + area.y;
                                    }
                                }
                                var bCy7: Int = b.cy;
                                var bCy8: Float = b.cy;
                                var bYr4: Float = b.yr;
                                var value109: Float = (bCy8 + b.yr) * 24.0;
                                var bHei7: Float = b.hei;
                                var value110: Float = value109 - b.hei * 0.5;
                                var bHei8: Float = b.hei;
                                var value111: Float = value110 + b.hei * 0.5;
                                var areaHeiPx6: Float = area.heiPx;
                                flag9 = value106 < value111 + area.heiPx * 0.5;
                            } else {
                                flag9 = false;
                            }
                        }
                    } else {
                        if (area.isCircle) {
                            var value112: Float;
                            if (area.relativeTo == null) {
                                value112 = area.x;
                            } else {
                                var areaRelativeTo67: Entity = area.relativeTo;
                                var cx24: Int = areaRelativeTo67.cx;
                                var cx25: Float = areaRelativeTo67.cx;
                                var xr13: Float = areaRelativeTo67.xr;
                                var value113: Float = cx25 + areaRelativeTo67.xr;
                                var areaRelativeTo68: Entity = area.relativeTo;
                                value112 = value113 * 24.0 + area.x * area.relativeTo.dir;
                            }
                            var value114: Float;
                            if (area.relativeTo == null) {
                                value114 = area.y;
                            } else {
                                var areaRelativeTo69: Entity = area.relativeTo;
                                if (area.relativeTo.affects[0].length > 0) {
                                    var areaRelativeTo70: Entity = area.relativeTo;
                                    var cy46: Int = areaRelativeTo70.cy;
                                    var cy47: Float = areaRelativeTo70.cy;
                                    var yr24: Float = areaRelativeTo70.yr;
                                    var value115: Float = cy47 + areaRelativeTo70.yr;
                                    var areaRelativeTo71: Entity = area.relativeTo;
                                    value114 = value115 * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                } else {
                                    var areaRelativeTo72: Entity = area.relativeTo;
                                    var cy48: Int = areaRelativeTo72.cy;
                                    var cy49: Float = areaRelativeTo72.cy;
                                    var yr25: Float = areaRelativeTo72.yr;
                                    var value116: Float = cy49 + areaRelativeTo72.yr;
                                    var hei13: Float = areaRelativeTo72.hei;
                                    value114 = value116 * 24.0 - areaRelativeTo72.hei * 0.5 + area.y;
                                }
                            }
                            var bCx9: Int = b.cx;
                            var bCx10: Float = b.cx;
                            var bXr5: Float = b.xr;
                            var value117: Float = (bCx10 + b.xr) * 24.0;
                            var bCy9: Int = b.cy;
                            var bCy10: Float = b.cy;
                            var bYr5: Float = b.yr;
                            var value118: Float = (bCy10 + b.yr) * 24.0;
                            var bHei9: Float = b.hei;
                            var value119: Float = value118 - b.hei * 0.5;
                            var areaWidPx17: Float = area.widPx;
                            var value120: Float = area.widPx / 24.0 * 24.0 * 0.5;
                            var bRadius5: Float = b.radius;
                            var value121: Float = value120 + b.radius;
                            var areaWidPx18: Float = area.widPx;
                            var wid: Float = area.widPx / 24.0;
                            var bRadius6: Float = b.radius;
                            flag9 = (value112 - value117) * (value112 - value117) + (value114 - value119) * (value114 - value119) <= value121 * (wid * 24.0 * 0.5 + b.radius);
                        } else {
                            var value123: Float;
                            if (area.relativeTo == null) {
                                value123 = area.x;
                            } else {
                                var areaRelativeTo73: Entity = area.relativeTo;
                                var cx26: Int = areaRelativeTo73.cx;
                                var cx27: Float = areaRelativeTo73.cx;
                                var xr14: Float = areaRelativeTo73.xr;
                                var value124: Float = cx27 + areaRelativeTo73.xr;
                                var areaRelativeTo74: Entity = area.relativeTo;
                                value123 = value124 * 24.0 + area.x * area.relativeTo.dir;
                            }
                            var bCx11: Int = b.cx;
                            var bCx12: Float = b.cx;
                            var bXr6: Float = b.xr;
                            var value125: Float = (bCx12 + b.xr) * 24.0;
                            var areaWidPx19: Float = area.widPx;
                            var value126: Float = value123 - area.widPx * 0.5;
                            var bRadius7: Float = b.radius;
                            var flag14: Bool;
                            if (value125 >= value126 - b.radius * 0.75) {
                                var value127: Float;
                                if (area.relativeTo == null) {
                                    value127 = area.x;
                                } else {
                                    var areaRelativeTo75: Entity = area.relativeTo;
                                    var cx28: Int = areaRelativeTo75.cx;
                                    var cx29: Float = areaRelativeTo75.cx;
                                    var xr15: Float = areaRelativeTo75.xr;
                                    var value128: Float = cx29 + areaRelativeTo75.xr;
                                    var areaRelativeTo76: Entity = area.relativeTo;
                                    value127 = value128 * 24.0 + area.x * area.relativeTo.dir;
                                }
                                var bCx13: Int = b.cx;
                                var bCx14: Float = b.cx;
                                var bXr7: Float = b.xr;
                                var value129: Float = bCx14 + b.xr;
                                var areaWidPx20: Float = area.widPx;
                                var value130: Float = value127 + area.widPx * 0.5;
                                var bRadius8: Float = b.radius;
                                flag14 = value129 * 24.0 < value130 + b.radius * 0.75;
                            } else {
                                flag14 = false;
                            }
                            var flag15: Bool;
                            if (flag14) {
                                var value131: Float;
                                if (area.relativeTo == null) {
                                    value131 = area.y;
                                } else {
                                    var areaRelativeTo77: Entity = area.relativeTo;
                                    if (area.relativeTo.affects[0].length > 0) {
                                        var areaRelativeTo78: Entity = area.relativeTo;
                                        var cy50: Int = areaRelativeTo78.cy;
                                        var cy51: Float = areaRelativeTo78.cy;
                                        var yr26: Float = areaRelativeTo78.yr;
                                        var value132: Float = cy51 + areaRelativeTo78.yr;
                                        var areaRelativeTo79: Entity = area.relativeTo;
                                        value131 = value132 * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                    } else {
                                        var areaRelativeTo80: Entity = area.relativeTo;
                                        var cy52: Int = areaRelativeTo80.cy;
                                        var cy53: Float = areaRelativeTo80.cy;
                                        var yr27: Float = areaRelativeTo80.yr;
                                        var value133: Float = cy53 + areaRelativeTo80.yr;
                                        var hei14: Float = areaRelativeTo80.hei;
                                        value131 = value133 * 24.0 - areaRelativeTo80.hei * 0.5 + area.y;
                                    }
                                }
                                var bCy11: Int = b.cy;
                                var bCy12: Float = b.cy;
                                var bYr6: Float = b.yr;
                                var value134: Float = (bCy12 + b.yr) * 24.0;
                                var bHei10: Float = b.hei;
                                var value135: Float = value134 - b.hei * 0.5;
                                var areaHeiPx7: Float = area.heiPx;
                                var value136: Float = value131 - area.heiPx * 0.5;
                                var bRadius9: Float = b.radius;
                                flag15 = value135 >= value136 - b.radius * 0.75;
                            } else {
                                flag15 = false;
                            }
                            if (flag15) {
                                var value137: Float;
                                if (area.relativeTo == null) {
                                    value137 = area.y;
                                } else {
                                    var areaRelativeTo81: Entity = area.relativeTo;
                                    if (area.relativeTo.affects[0].length > 0) {
                                        var areaRelativeTo82: Entity = area.relativeTo;
                                        var cy54: Int = areaRelativeTo82.cy;
                                        var cy55: Float = areaRelativeTo82.cy;
                                        var yr28: Float = areaRelativeTo82.yr;
                                        var value138: Float = cy55 + areaRelativeTo82.yr;
                                        var areaRelativeTo83: Entity = area.relativeTo;
                                        value137 = value138 * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                    } else {
                                        var areaRelativeTo84: Entity = area.relativeTo;
                                        var cy56: Int = areaRelativeTo84.cy;
                                        var cy57: Float = areaRelativeTo84.cy;
                                        var yr29: Float = areaRelativeTo84.yr;
                                        var value139: Float = cy57 + areaRelativeTo84.yr;
                                        var hei15: Float = areaRelativeTo84.hei;
                                        value137 = value139 * 24.0 - areaRelativeTo84.hei * 0.5 + area.y;
                                    }
                                }
                                var bCy13: Int = b.cy;
                                var bCy14: Float = b.cy;
                                var bYr7: Float = b.yr;
                                var value140: Float = (bCy14 + b.yr) * 24.0;
                                var bHei11: Float = b.hei;
                                var value141: Float = value140 - b.hei * 0.5;
                                var areaHeiPx8: Float = area.heiPx;
                                var value142: Float = value137 + area.heiPx * 0.5;
                                var bRadius10: Float = b.radius;
                                flag9 = value141 < value142 + b.radius * 0.75;
                            } else {
                                flag9 = false;
                            }
                        }
                    }
                } else {
                    flag9 = false;
                }
            } else {
                flag9 = false;
            }
            if (flag9 && this.owner.isOpponent(b)) {
                super.areaCounterBullet(b);
                this.activateCrits();
            }
        }
        for (f in this.owner._level.getEntities(en.bu.Flail)) {
            var flag16: Bool;
            if (f.life > 0 && !f.destroyed) {
                if (f.useRectHitbox) {
                    if (area.isCircle) {
                        var value143: Float;
                        if (area.relativeTo == null) {
                            value143 = area.x;
                        } else {
                            var areaRelativeTo85: Entity = area.relativeTo;
                            var cx30: Int = areaRelativeTo85.cx;
                            var cx31: Float = areaRelativeTo85.cx;
                            var xr16: Float = areaRelativeTo85.xr;
                            var value144: Float = (cx31 + areaRelativeTo85.xr) * 24.0;
                            var areaRelativeTo86: Entity = area.relativeTo;
                            value143 = value144 + area.x * area.relativeTo.dir;
                        }
                        var fCx: Int = f.cx;
                        var fCx2: Float = f.cx;
                        var fXr: Float = f.xr;
                        var value145: Float = (fCx2 + f.xr) * 24.0;
                        var fRadius: Float = f.radius;
                        var diff: Float = value145 - f.radius;
                        var areaWidPx21: Float = area.widPx;
                        var flag17: Bool;
                        if (value143 >= diff - area.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                            var value147: Float;
                            if (area.relativeTo == null) {
                                value147 = area.x;
                            } else {
                                var areaRelativeTo87: Entity = area.relativeTo;
                                var cx32: Int = areaRelativeTo87.cx;
                                var cx33: Float = areaRelativeTo87.cx;
                                var xr17: Float = areaRelativeTo87.xr;
                                var value148: Float = (cx33 + areaRelativeTo87.xr) * 24.0;
                                var areaRelativeTo88: Entity = area.relativeTo;
                                value147 = value148 + area.x * area.relativeTo.dir;
                            }
                            var fCx3: Int = f.cx;
                            var fCx4: Float = f.cx;
                            var fXr2: Float = f.xr;
                            var value149: Float = (fCx4 + f.xr) * 24.0;
                            var fRadius2: Float = f.radius;
                            var value150: Float = value149 + f.radius;
                            var areaWidPx22: Float = area.widPx;
                            flag17 = value147 < value150 + area.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            flag17 = false;
                        }
                        var flag18: Bool;
                        if (flag17) {
                            var value151: Float;
                            if (area.relativeTo == null) {
                                value151 = area.y;
                            } else {
                                var areaRelativeTo89: Entity = area.relativeTo;
                                if (area.relativeTo.affects[0].length > 0) {
                                    var areaRelativeTo90: Entity = area.relativeTo;
                                    var cy58: Int = areaRelativeTo90.cy;
                                    var cy59: Float = areaRelativeTo90.cy;
                                    var yr30: Float = areaRelativeTo90.yr;
                                    var value152: Float = (cy59 + areaRelativeTo90.yr) * 24.0;
                                    var areaRelativeTo91: Entity = area.relativeTo;
                                    value151 = value152 - area.relativeTo.hei * 0.5 + area.y;
                                } else {
                                    var areaRelativeTo92: Entity = area.relativeTo;
                                    var cy60: Int = areaRelativeTo92.cy;
                                    var cy61: Float = areaRelativeTo92.cy;
                                    var yr31: Float = areaRelativeTo92.yr;
                                    var value153: Float = (cy61 + areaRelativeTo92.yr) * 24.0;
                                    var hei16: Float = areaRelativeTo92.hei;
                                    value151 = value153 - areaRelativeTo92.hei * 0.5 + area.y;
                                }
                            }
                            var fCy: Int = f.cy;
                            var fCy2: Float = f.cy;
                            var fYr: Float = f.yr;
                            var value154: Float = (fCy2 + f.yr) * 24.0;
                            var fHei: Float = f.hei;
                            var value155: Float = value154 - f.hei * 0.5;
                            var fHei2: Float = f.hei;
                            var value156: Float = value155 - f.hei * 0.5;
                            var areaWidPx23: Float = area.widPx;
                            flag18 = value151 >= value156 - area.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            flag18 = false;
                        }
                        if (flag18) {
                            var value157: Float;
                            if (area.relativeTo == null) {
                                value157 = area.y;
                            } else {
                                var areaRelativeTo93: Entity = area.relativeTo;
                                if (area.relativeTo.affects[0].length > 0) {
                                    var areaRelativeTo94: Entity = area.relativeTo;
                                    var cy62: Int = areaRelativeTo94.cy;
                                    var cy63: Float = areaRelativeTo94.cy;
                                    var yr32: Float = areaRelativeTo94.yr;
                                    var value158: Float = (cy63 + areaRelativeTo94.yr) * 24.0;
                                    var areaRelativeTo95: Entity = area.relativeTo;
                                    value157 = value158 - area.relativeTo.hei * 0.5 + area.y;
                                } else {
                                    var areaRelativeTo96: Entity = area.relativeTo;
                                    var cy64: Int = areaRelativeTo96.cy;
                                    var cy65: Float = areaRelativeTo96.cy;
                                    var yr33: Float = areaRelativeTo96.yr;
                                    var value159: Float = (cy65 + areaRelativeTo96.yr) * 24.0;
                                    var hei17: Float = areaRelativeTo96.hei;
                                    value157 = value159 - areaRelativeTo96.hei * 0.5 + area.y;
                                }
                            }
                            var fCy3: Int = f.cy;
                            var fCy4: Float = f.cy;
                            var fYr2: Float = f.yr;
                            var value160: Float = (fCy4 + f.yr) * 24.0;
                            var fHei3: Float = f.hei;
                            var value161: Float = value160 - f.hei * 0.5;
                            var fHei4: Float = f.hei;
                            var value162: Float = value161 + f.hei * 0.5;
                            var areaWidPx24: Float = area.widPx;
                            flag16 = value157 < value162 + area.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            flag16 = false;
                        }
                    } else {
                        var value163: Float;
                        if (area.relativeTo == null) {
                            value163 = area.x;
                        } else {
                            var areaRelativeTo97: Entity = area.relativeTo;
                            var cx34: Int = areaRelativeTo97.cx;
                            var cx35: Float = areaRelativeTo97.cx;
                            var xr18: Float = areaRelativeTo97.xr;
                            var value164: Float = (cx35 + areaRelativeTo97.xr) * 24.0;
                            var areaRelativeTo98: Entity = area.relativeTo;
                            value163 = value164 + area.x * area.relativeTo.dir;
                        }
                        var fCx5: Int = f.cx;
                        var fCx6: Float = f.cx;
                        var fXr3: Float = f.xr;
                        var value165: Float = (fCx6 + f.xr) * 24.0;
                        var fRadius3: Float = f.radius;
                        var diff: Float = value165 - f.radius;
                        var areaWidPx25: Float = area.widPx;
                        var flag19: Bool;
                        if (value163 >= diff - area.widPx * 0.5) {
                            var value167: Float;
                            if (area.relativeTo == null) {
                                value167 = area.x;
                            } else {
                                var areaRelativeTo99: Entity = area.relativeTo;
                                var cx36: Int = areaRelativeTo99.cx;
                                var cx37: Float = areaRelativeTo99.cx;
                                var xr19: Float = areaRelativeTo99.xr;
                                var value168: Float = (cx37 + areaRelativeTo99.xr) * 24.0;
                                var areaRelativeTo100: Entity = area.relativeTo;
                                value167 = value168 + area.x * area.relativeTo.dir;
                            }
                            var fCx7: Int = f.cx;
                            var fCx8: Float = f.cx;
                            var fXr4: Float = f.xr;
                            var value169: Float = (fCx8 + f.xr) * 24.0;
                            var fRadius4: Float = f.radius;
                            var value170: Float = value169 + f.radius;
                            var areaWidPx26: Float = area.widPx;
                            flag19 = value167 < value170 + area.widPx * 0.5;
                        } else {
                            flag19 = false;
                        }
                        var flag20: Bool;
                        if (flag19) {
                            var value171: Float;
                            if (area.relativeTo == null) {
                                value171 = area.y;
                            } else {
                                var areaRelativeTo101: Entity = area.relativeTo;
                                if (area.relativeTo.affects[0].length > 0) {
                                    var areaRelativeTo102: Entity = area.relativeTo;
                                    var cy66: Int = areaRelativeTo102.cy;
                                    var cy67: Float = areaRelativeTo102.cy;
                                    var yr34: Float = areaRelativeTo102.yr;
                                    var value172: Float = (cy67 + areaRelativeTo102.yr) * 24.0;
                                    var areaRelativeTo103: Entity = area.relativeTo;
                                    value171 = value172 - area.relativeTo.hei * 0.5 + area.y;
                                } else {
                                    var areaRelativeTo104: Entity = area.relativeTo;
                                    var cy68: Int = areaRelativeTo104.cy;
                                    var cy69: Float = areaRelativeTo104.cy;
                                    var yr35: Float = areaRelativeTo104.yr;
                                    var value173: Float = (cy69 + areaRelativeTo104.yr) * 24.0;
                                    var hei18: Float = areaRelativeTo104.hei;
                                    value171 = value173 - areaRelativeTo104.hei * 0.5 + area.y;
                                }
                            }
                            var fCy5: Int = f.cy;
                            var fCy6: Float = f.cy;
                            var fYr3: Float = f.yr;
                            var value174: Float = (fCy6 + f.yr) * 24.0;
                            var fHei5: Float = f.hei;
                            var value175: Float = value174 - f.hei * 0.5;
                            var fHei6: Float = f.hei;
                            var value176: Float = value175 - f.hei * 0.5;
                            var areaHeiPx9: Float = area.heiPx;
                            flag20 = value171 >= value176 - area.heiPx * 0.5;
                        } else {
                            flag20 = false;
                        }
                        if (flag20) {
                            var value177: Float;
                            if (area.relativeTo == null) {
                                value177 = area.y;
                            } else {
                                var areaRelativeTo105: Entity = area.relativeTo;
                                if (area.relativeTo.affects[0].length > 0) {
                                    var areaRelativeTo106: Entity = area.relativeTo;
                                    var cy70: Int = areaRelativeTo106.cy;
                                    var cy71: Float = areaRelativeTo106.cy;
                                    var yr36: Float = areaRelativeTo106.yr;
                                    var value178: Float = (cy71 + areaRelativeTo106.yr) * 24.0;
                                    var areaRelativeTo107: Entity = area.relativeTo;
                                    value177 = value178 - area.relativeTo.hei * 0.5 + area.y;
                                } else {
                                    var areaRelativeTo108: Entity = area.relativeTo;
                                    var cy72: Int = areaRelativeTo108.cy;
                                    var cy73: Float = areaRelativeTo108.cy;
                                    var yr37: Float = areaRelativeTo108.yr;
                                    var value179: Float = (cy73 + areaRelativeTo108.yr) * 24.0;
                                    var hei19: Float = areaRelativeTo108.hei;
                                    value177 = value179 - areaRelativeTo108.hei * 0.5 + area.y;
                                }
                            }
                            var fCy7: Int = f.cy;
                            var fCy8: Float = f.cy;
                            var fYr4: Float = f.yr;
                            var value180: Float = (fCy8 + f.yr) * 24.0;
                            var fHei7: Float = f.hei;
                            var value181: Float = value180 - f.hei * 0.5;
                            var fHei8: Float = f.hei;
                            var value182: Float = value181 + f.hei * 0.5;
                            var areaHeiPx10: Float = area.heiPx;
                            flag16 = value177 < value182 + area.heiPx * 0.5;
                        } else {
                            flag16 = false;
                        }
                    }
                } else {
                    if (area.isCircle) {
                        var value183: Float;
                        if (area.relativeTo == null) {
                            value183 = area.x;
                        } else {
                            var areaRelativeTo109: Entity = area.relativeTo;
                            var cx38: Int = areaRelativeTo109.cx;
                            var cx39: Float = areaRelativeTo109.cx;
                            var xr20: Float = areaRelativeTo109.xr;
                            var value184: Float = cx39 + areaRelativeTo109.xr;
                            var areaRelativeTo110: Entity = area.relativeTo;
                            value183 = value184 * 24.0 + area.x * area.relativeTo.dir;
                        }
                        var value185: Float;
                        if (area.relativeTo == null) {
                            value185 = area.y;
                        } else {
                            var areaRelativeTo111: Entity = area.relativeTo;
                            if (area.relativeTo.affects[0].length > 0) {
                                var areaRelativeTo112: Entity = area.relativeTo;
                                var cy74: Int = areaRelativeTo112.cy;
                                var cy75: Float = areaRelativeTo112.cy;
                                var yr38: Float = areaRelativeTo112.yr;
                                var value186: Float = cy75 + areaRelativeTo112.yr;
                                var areaRelativeTo113: Entity = area.relativeTo;
                                value185 = value186 * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                            } else {
                                var areaRelativeTo114: Entity = area.relativeTo;
                                var cy76: Int = areaRelativeTo114.cy;
                                var cy77: Float = areaRelativeTo114.cy;
                                var yr39: Float = areaRelativeTo114.yr;
                                var value187: Float = cy77 + areaRelativeTo114.yr;
                                var hei20: Float = areaRelativeTo114.hei;
                                value185 = value187 * 24.0 - areaRelativeTo114.hei * 0.5 + area.y;
                            }
                        }
                        var fCx9: Int = f.cx;
                        var fCx10: Float = f.cx;
                        var fXr5: Float = f.xr;
                        var value188: Float = (fCx10 + f.xr) * 24.0;
                        var fCy9: Int = f.cy;
                        var fCy10: Float = f.cy;
                        var fYr5: Float = f.yr;
                        var value189: Float = (fCy10 + f.yr) * 24.0;
                        var fHei9: Float = f.hei;
                        var value190: Float = value189 - f.hei * 0.5;
                        var areaWidPx27: Float = area.widPx;
                        var value191: Float = area.widPx / 24.0 * 24.0 * 0.5;
                        var fRadius5: Float = f.radius;
                        var value192: Float = value191 + f.radius;
                        var areaWidPx28: Float = area.widPx;
                        var wid: Float = area.widPx / 24.0;
                        var fRadius6: Float = f.radius;
                        flag16 = (value183 - value188) * (value183 - value188) + (value185 - value190) * (value185 - value190) <= value192 * (wid * 24.0 * 0.5 + f.radius);
                    } else {
                        var value194: Float;
                        if (area.relativeTo == null) {
                            value194 = area.x;
                        } else {
                            var areaRelativeTo115: Entity = area.relativeTo;
                            var cx40: Int = areaRelativeTo115.cx;
                            var cx41: Float = areaRelativeTo115.cx;
                            var xr21: Float = areaRelativeTo115.xr;
                            var value195: Float = cx41 + areaRelativeTo115.xr;
                            var areaRelativeTo116: Entity = area.relativeTo;
                            value194 = value195 * 24.0 + area.x * area.relativeTo.dir;
                        }
                        var fCx11: Int = f.cx;
                        var fCx12: Float = f.cx;
                        var fXr6: Float = f.xr;
                        var value196: Float = (fCx12 + f.xr) * 24.0;
                        var areaWidPx29: Float = area.widPx;
                        var value197: Float = value194 - area.widPx * 0.5;
                        var fRadius7: Float = f.radius;
                        var flag21: Bool;
                        if (value196 >= value197 - f.radius * 0.75) {
                            var value198: Float;
                            if (area.relativeTo == null) {
                                value198 = area.x;
                            } else {
                                var areaRelativeTo117: Entity = area.relativeTo;
                                var cx42: Int = areaRelativeTo117.cx;
                                var cx43: Float = areaRelativeTo117.cx;
                                var xr22: Float = areaRelativeTo117.xr;
                                var value199: Float = cx43 + areaRelativeTo117.xr;
                                var areaRelativeTo118: Entity = area.relativeTo;
                                value198 = value199 * 24.0 + area.x * area.relativeTo.dir;
                            }
                            var fCx13: Int = f.cx;
                            var fCx14: Float = f.cx;
                            var fXr7: Float = f.xr;
                            var value200: Float = fCx14 + f.xr;
                            var areaWidPx30: Float = area.widPx;
                            var value201: Float = value198 + area.widPx * 0.5;
                            var fRadius8: Float = f.radius;
                            flag21 = value200 * 24.0 < value201 + f.radius * 0.75;
                        } else {
                            flag21 = false;
                        }
                        var flag22: Bool;
                        if (flag21) {
                            var value202: Float;
                            if (area.relativeTo == null) {
                                value202 = area.y;
                            } else {
                                var areaRelativeTo119: Entity = area.relativeTo;
                                if (area.relativeTo.affects[0].length > 0) {
                                    var areaRelativeTo120: Entity = area.relativeTo;
                                    var cy78: Int = areaRelativeTo120.cy;
                                    var cy79: Float = areaRelativeTo120.cy;
                                    var yr40: Float = areaRelativeTo120.yr;
                                    var value203: Float = cy79 + areaRelativeTo120.yr;
                                    var areaRelativeTo121: Entity = area.relativeTo;
                                    value202 = value203 * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                } else {
                                    var areaRelativeTo122: Entity = area.relativeTo;
                                    var cy80: Int = areaRelativeTo122.cy;
                                    var cy81: Float = areaRelativeTo122.cy;
                                    var yr41: Float = areaRelativeTo122.yr;
                                    var value204: Float = cy81 + areaRelativeTo122.yr;
                                    var hei21: Float = areaRelativeTo122.hei;
                                    value202 = value204 * 24.0 - areaRelativeTo122.hei * 0.5 + area.y;
                                }
                            }
                            var fCy11: Int = f.cy;
                            var fCy12: Float = f.cy;
                            var fYr6: Float = f.yr;
                            var value205: Float = (fCy12 + f.yr) * 24.0;
                            var fHei10: Float = f.hei;
                            var value206: Float = value205 - f.hei * 0.5;
                            var areaHeiPx11: Float = area.heiPx;
                            var value207: Float = value202 - area.heiPx * 0.5;
                            var fRadius9: Float = f.radius;
                            flag22 = value206 >= value207 - f.radius * 0.75;
                        } else {
                            flag22 = false;
                        }
                        if (flag22) {
                            var value208: Float;
                            if (area.relativeTo == null) {
                                value208 = area.y;
                            } else {
                                var areaRelativeTo123: Entity = area.relativeTo;
                                if (area.relativeTo.affects[0].length > 0) {
                                    var areaRelativeTo124: Entity = area.relativeTo;
                                    var cy82: Int = areaRelativeTo124.cy;
                                    var cy83: Float = areaRelativeTo124.cy;
                                    var yr42: Float = areaRelativeTo124.yr;
                                    var value209: Float = cy83 + areaRelativeTo124.yr;
                                    var areaRelativeTo125: Entity = area.relativeTo;
                                    value208 = value209 * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                } else {
                                    var areaRelativeTo126: Entity = area.relativeTo;
                                    var cy84: Int = areaRelativeTo126.cy;
                                    var cy85: Float = areaRelativeTo126.cy;
                                    var yr43: Float = areaRelativeTo126.yr;
                                    var value210: Float = cy85 + areaRelativeTo126.yr;
                                    var hei22: Float = areaRelativeTo126.hei;
                                    value208 = value210 * 24.0 - areaRelativeTo126.hei * 0.5 + area.y;
                                }
                            }
                            var fCy13: Int = f.cy;
                            var fCy14: Float = f.cy;
                            var fYr7: Float = f.yr;
                            var value211: Float = (fCy14 + f.yr) * 24.0;
                            var fHei11: Float = f.hei;
                            var value212: Float = value211 - f.hei * 0.5;
                            var areaHeiPx12: Float = area.heiPx;
                            var value213: Float = value208 + area.heiPx * 0.5;
                            var fRadius10: Float = f.radius;
                            flag16 = value212 < value213 + f.radius * 0.75;
                        } else {
                            flag16 = false;
                        }
                    }
                }
            } else {
                flag16 = false;
            }
            if (flag16 && this.owner.isOpponent(f)) {
                var owner: en.Hero;
                owner = this.owner;
                f.hitByHero(this.owner);
                this.activateCrits();
            }
        }
    }

    public override function hitFromWeapon(e: Entity, _cycle: Int = -1): Void {
        super.hitFromWeapon(e, _cycle);
        var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
        atk.setTag(2, this.owner.cd.has("parryBladeCrit" + this.item.permanentId));
        tool.atk.AttackUtils.hit(atk, e);
        if (atk.isSuccess()) {
            e.bump(this.owner.dir * cast(super.get_curSkillInf().props.duration, Float), 0.0, null);
        }
    }

    public function activateCrits(): Void {
        var ownerCd: tool.Cooldown = this.owner.cd;
        var n: Int = 1453326336 | (this.item.permanentId & 2097151);
        ownerCd._setF(n, cast(this.itemInf.props.duration, Float) * this.owner.cd.baseFps, false);
        super.setCritFeedback(this.itemInf.props.duration);
    }
}
