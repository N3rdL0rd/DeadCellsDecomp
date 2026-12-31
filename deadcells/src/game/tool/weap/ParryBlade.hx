// This file has been completely decompiled.
package tool.weap;

import level.Platform;
import tool.Cooldown.Weapon;
import en.Active;

class ParryBlade extends tool.Cooldown.Weapon {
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
            var value3: Float;
            if (owner2.get_pf() == null) {
                value3 = 0.0;
            } else {
                var value4: Float;
                value4 = owner2.cx + owner2.xr;
                var left: Int;
                if (n == -1) {
                    left = owner2.get_pf().left;
                } else {
                    var pf: Platform;
                    pf = owner2.get_pf();
                    left = pf.left + pf.wid - 1 + 1;
                }
                var value5: Float;
                value5 = value4 - left;
                value3 = (value5 < 0.0 ? -value5 : value5);
            }
            if (value2 < value3) {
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
            var e1: Entity;
            e1 = e.next();
            if (super.canHit(e1, null)) {
                this.hitFromWeapon(e1);
                anyHit = true;
            }
        }
        return anyHit;
    }

    public override function doAreaEffect(area: tool.Area): Void {
        for (e in (cast pr.Level.inlineL41(this.owner._level.entitiesByClass, 27931) : Array<en.Grenade>)) {
            if (e.parent != null && e.life > 0 && !e.destroyed) {
                var flag: Bool;
                if (e.life > 0 && !e.destroyed) {
                    if (e.useRectHitbox) {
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
                            var eCx: Int;
                            eCx = e.cx;
                            var eCx2: Float;
                            eCx2 = e.cx;
                            var eXr: Float;
                            eXr = e.xr;
                            var value3: Float;
                            value3 = (eCx2 + e.xr) * 24.0;
                            var eRadius: Float;
                            eRadius = e.radius;
                            var value4: Float;
                            value4 = value3 - e.radius;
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
                                var eCx3: Int;
                                eCx3 = e.cx;
                                var eCx4: Float;
                                eCx4 = e.cx;
                                var eXr2: Float;
                                eXr2 = e.xr;
                                var value7: Float;
                                value7 = (eCx4 + e.xr) * 24.0;
                                var eRadius2: Float;
                                eRadius2 = e.radius;
                                var value8: Float;
                                value8 = value7 + e.radius;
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
                                var eCy: Int;
                                eCy = e.cy;
                                var eCy2: Float;
                                eCy2 = e.cy;
                                var eYr: Float;
                                eYr = e.yr;
                                var value12: Float;
                                value12 = (eCy2 + e.yr) * 24.0;
                                var eHei: Float;
                                eHei = e.hei;
                                var value13: Float;
                                value13 = value12 - e.hei * 0.5;
                                var eHei2: Float;
                                eHei2 = e.hei;
                                var value14: Float;
                                value14 = value13 - e.hei * 0.5;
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
                                var eCy3: Int;
                                eCy3 = e.cy;
                                var eCy4: Float;
                                eCy4 = e.cy;
                                var eYr2: Float;
                                eYr2 = e.yr;
                                var value18: Float;
                                value18 = (eCy4 + e.yr) * 24.0;
                                var eHei3: Float;
                                eHei3 = e.hei;
                                var value19: Float;
                                value19 = value18 - e.hei * 0.5;
                                var eHei4: Float;
                                eHei4 = e.hei;
                                var value20: Float;
                                value20 = value19 + e.hei * 0.5;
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
                            var eCx5: Int;
                            eCx5 = e.cx;
                            var eCx6: Float;
                            eCx6 = e.cx;
                            var eXr3: Float;
                            eXr3 = e.xr;
                            var value23: Float;
                            value23 = (eCx6 + e.xr) * 24.0;
                            var eRadius3: Float;
                            eRadius3 = e.radius;
                            var value24: Float;
                            value24 = value23 - e.radius;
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
                                var eCx7: Int;
                                eCx7 = e.cx;
                                var eCx8: Float;
                                eCx8 = e.cx;
                                var eXr4: Float;
                                eXr4 = e.xr;
                                var value27: Float;
                                value27 = (eCx8 + e.xr) * 24.0;
                                var eRadius4: Float;
                                eRadius4 = e.radius;
                                var value28: Float;
                                value28 = value27 + e.radius;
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
                                var eCy5: Int;
                                eCy5 = e.cy;
                                var eCy6: Float;
                                eCy6 = e.cy;
                                var eYr3: Float;
                                eYr3 = e.yr;
                                var value32: Float;
                                value32 = (eCy6 + e.yr) * 24.0;
                                var eHei5: Float;
                                eHei5 = e.hei;
                                var value33: Float;
                                value33 = value32 - e.hei * 0.5;
                                var eHei6: Float;
                                eHei6 = e.hei;
                                var value34: Float;
                                value34 = value33 - e.hei * 0.5;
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
                                var eCy7: Int;
                                eCy7 = e.cy;
                                var eCy8: Float;
                                eCy8 = e.cy;
                                var eYr4: Float;
                                eYr4 = e.yr;
                                var value38: Float;
                                value38 = (eCy8 + e.yr) * 24.0;
                                var eHei7: Float;
                                eHei7 = e.hei;
                                var value39: Float;
                                value39 = value38 - e.hei * 0.5;
                                var eHei8: Float;
                                eHei8 = e.hei;
                                var value40: Float;
                                value40 = value39 + e.hei * 0.5;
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
                            var eCx9: Int;
                            eCx9 = e.cx;
                            var eCx10: Float;
                            eCx10 = e.cx;
                            var eXr5: Float;
                            eXr5 = e.xr;
                            var value46: Float;
                            value46 = (eCx10 + e.xr) * 24.0;
                            var eCy9: Int;
                            eCy9 = e.cy;
                            var eCy10: Float;
                            eCy10 = e.cy;
                            var eYr5: Float;
                            eYr5 = e.yr;
                            var value47: Float;
                            value47 = (eCy10 + e.yr) * 24.0;
                            var eHei9: Float;
                            eHei9 = e.hei;
                            var value48: Float;
                            value48 = value47 - e.hei * 0.5;
                            var areaWidPx7: Float;
                            areaWidPx7 = area.widPx;
                            var value49: Float;
                            value49 = area.widPx / 24.0 * 24.0 * 0.5;
                            var eRadius5: Float;
                            eRadius5 = e.radius;
                            var value50: Float;
                            value50 = value49 + e.radius;
                            var areaWidPx8: Float;
                            areaWidPx8 = area.widPx;
                            var value51: Float;
                            value51 = area.widPx / 24.0;
                            var eRadius6: Float;
                            eRadius6 = e.radius;
                            flag = (value41 - value46) * (value41 - value46) + (value43 - value48) * (value43 - value48) <= value50 * (value51 * 24.0 * 0.5 + e.radius);
                        } else {
                            var value52: Float;
                            if (area.relativeTo == null) {
                                value52 = area.x;
                            } else {
                                var areaRelativeTo31: Entity;
                                areaRelativeTo31 = area.relativeTo;
                                var cx12: Int;
                                cx12 = areaRelativeTo31.cx;
                                var cx13: Float;
                                cx13 = areaRelativeTo31.cx;
                                var xr7: Float;
                                xr7 = areaRelativeTo31.xr;
                                var value53: Float;
                                value53 = cx13 + areaRelativeTo31.xr;
                                var areaRelativeTo32: Entity;
                                areaRelativeTo32 = area.relativeTo;
                                value52 = value53 * 24.0 + area.x * area.relativeTo.dir;
                            }
                            var eCx11: Int;
                            eCx11 = e.cx;
                            var eCx12: Float;
                            eCx12 = e.cx;
                            var eXr6: Float;
                            eXr6 = e.xr;
                            var value54: Float;
                            value54 = (eCx12 + e.xr) * 24.0;
                            var areaWidPx9: Float;
                            areaWidPx9 = area.widPx;
                            var value55: Float;
                            value55 = value52 - area.widPx * 0.5;
                            var eRadius7: Float;
                            eRadius7 = e.radius;
                            var flag6: Bool;
                            if (value54 >= value55 - e.radius * 0.75) {
                                var value56: Float;
                                if (area.relativeTo == null) {
                                    value56 = area.x;
                                } else {
                                    var areaRelativeTo33: Entity;
                                    areaRelativeTo33 = area.relativeTo;
                                    var cx14: Int;
                                    cx14 = areaRelativeTo33.cx;
                                    var cx15: Float;
                                    cx15 = areaRelativeTo33.cx;
                                    var xr8: Float;
                                    xr8 = areaRelativeTo33.xr;
                                    var value57: Float;
                                    value57 = cx15 + areaRelativeTo33.xr;
                                    var areaRelativeTo34: Entity;
                                    areaRelativeTo34 = area.relativeTo;
                                    value56 = value57 * 24.0 + area.x * area.relativeTo.dir;
                                }
                                var eCx13: Int;
                                eCx13 = e.cx;
                                var eCx14: Float;
                                eCx14 = e.cx;
                                var eXr7: Float;
                                eXr7 = e.xr;
                                var value58: Float;
                                value58 = eCx14 + e.xr;
                                var areaWidPx10: Float;
                                areaWidPx10 = area.widPx;
                                var value59: Float;
                                value59 = value56 + area.widPx * 0.5;
                                var eRadius8: Float;
                                eRadius8 = e.radius;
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
                                        var value61: Float;
                                        value61 = cy23 + areaRelativeTo36.yr;
                                        var areaRelativeTo37: Entity;
                                        areaRelativeTo37 = area.relativeTo;
                                        value60 = value61 * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                    } else {
                                        var areaRelativeTo38: Entity;
                                        areaRelativeTo38 = area.relativeTo;
                                        var cy24: Int;
                                        cy24 = areaRelativeTo38.cy;
                                        var cy25: Float;
                                        cy25 = areaRelativeTo38.cy;
                                        var yr13: Float;
                                        yr13 = areaRelativeTo38.yr;
                                        var value62: Float;
                                        value62 = cy25 + areaRelativeTo38.yr;
                                        var hei7: Float;
                                        hei7 = areaRelativeTo38.hei;
                                        value60 = value62 * 24.0 - areaRelativeTo38.hei * 0.5 + area.y;
                                    }
                                }
                                var eCy11: Int;
                                eCy11 = e.cy;
                                var eCy12: Float;
                                eCy12 = e.cy;
                                var eYr6: Float;
                                eYr6 = e.yr;
                                var value63: Float;
                                value63 = (eCy12 + e.yr) * 24.0;
                                var eHei10: Float;
                                eHei10 = e.hei;
                                var value64: Float;
                                value64 = value63 - e.hei * 0.5;
                                var areaHeiPx3: Float;
                                areaHeiPx3 = area.heiPx;
                                var value65: Float;
                                value65 = value60 - area.heiPx * 0.5;
                                var eRadius9: Float;
                                eRadius9 = e.radius;
                                flag7 = value64 >= value65 - e.radius * 0.75;
                            } else {
                                flag7 = false;
                            }
                            if (flag7) {
                                var value66: Float;
                                if (area.relativeTo == null) {
                                    value66 = area.y;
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
                                        var value67: Float;
                                        value67 = cy27 + areaRelativeTo40.yr;
                                        var areaRelativeTo41: Entity;
                                        areaRelativeTo41 = area.relativeTo;
                                        value66 = value67 * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                    } else {
                                        var areaRelativeTo42: Entity;
                                        areaRelativeTo42 = area.relativeTo;
                                        var cy28: Int;
                                        cy28 = areaRelativeTo42.cy;
                                        var cy29: Float;
                                        cy29 = areaRelativeTo42.cy;
                                        var yr15: Float;
                                        yr15 = areaRelativeTo42.yr;
                                        var value68: Float;
                                        value68 = cy29 + areaRelativeTo42.yr;
                                        var hei8: Float;
                                        hei8 = areaRelativeTo42.hei;
                                        value66 = value68 * 24.0 - areaRelativeTo42.hei * 0.5 + area.y;
                                    }
                                }
                                var eCy13: Int;
                                eCy13 = e.cy;
                                var eCy14: Float;
                                eCy14 = e.cy;
                                var eYr7: Float;
                                eYr7 = e.yr;
                                var value69: Float;
                                value69 = (eCy14 + e.yr) * 24.0;
                                var eHei11: Float;
                                eHei11 = e.hei;
                                var value70: Float;
                                value70 = value69 - e.hei * 0.5;
                                var areaHeiPx4: Float;
                                areaHeiPx4 = area.heiPx;
                                var value71: Float;
                                value71 = value66 + area.heiPx * 0.5;
                                var eRadius10: Float;
                                eRadius10 = e.radius;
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
                    var itemKind: tool.InventItemKind;
                    itemKind = this.item.kind;
                    var enumParam: String;
                    switch (itemKind) {
                        case Weapon(enumParam1987):
                            enumParam = enumParam1987;
                        case Active(enumParam1988):
                            enumParam = enumParam1988;
                        case Talisman(enumParam1989):
                            enumParam = enumParam1989;
                        case BagItem(enumParam1990):
                            enumParam = enumParam1990;
                        case __D_Passive:
                            enumParam = null;
                        case Consumable(enumParam1991):
                            enumParam = enumParam1991;
                        case PreciousLoot(enumParam1992):
                            enumParam = enumParam1992;
                        case Meta(enumParam1993):
                            enumParam = enumParam1993;
                        case Perk(enumParam1994):
                            enumParam = enumParam1994;
                        case Skin(enumParam1995):
                            enumParam = enumParam1995;
                        case Head(enumParam1996):
                            enumParam = enumParam1996;
                        case Aspect(enumParam1997):
                            enumParam = enumParam1997;
                        case BossRushStatueUnlock(enumParam1998):
                            enumParam = enumParam1998;
                    }
                    flag8 = enumParam == "Shovel" || !this.owner.cd.fastCheck.exists(362807296);
                } else {
                    flag8 = false;
                }
                if (flag8 && Std.is(e.parent, en.Mob)) {
                    this.activateCrits();
                }
            }
        }
        super.doAreaEffect(area);
        for (b in (cast pr.Level.inlineL41(this.owner._level.entitiesByClass, 1428) : Array<en.Bullet>)) {
            var flag9: Bool;
            if (!b.noCounterBullet) {
                if (b.life > 0 && !b.destroyed) {
                    if (b.useRectHitbox) {
                        if (area.isCircle) {
                            var value72: Float;
                            if (area.relativeTo == null) {
                                value72 = area.x;
                            } else {
                                var areaRelativeTo43: Entity;
                                areaRelativeTo43 = area.relativeTo;
                                var cx16: Int;
                                cx16 = areaRelativeTo43.cx;
                                var cx17: Float;
                                cx17 = areaRelativeTo43.cx;
                                var xr9: Float;
                                xr9 = areaRelativeTo43.xr;
                                var value73: Float;
                                value73 = (cx17 + areaRelativeTo43.xr) * 24.0;
                                var areaRelativeTo44: Entity;
                                areaRelativeTo44 = area.relativeTo;
                                value72 = value73 + area.x * area.relativeTo.dir;
                            }
                            var bCx: Int;
                            bCx = b.cx;
                            var bCx2: Float;
                            bCx2 = b.cx;
                            var bXr: Float;
                            bXr = b.xr;
                            var value74: Float;
                            value74 = (bCx2 + b.xr) * 24.0;
                            var bRadius: Float;
                            bRadius = b.radius;
                            var value75: Float;
                            value75 = value74 - b.radius;
                            var areaWidPx11: Float;
                            areaWidPx11 = area.widPx;
                            var flag10: Bool;
                            if (value72 >= value75 - area.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                var value76: Float;
                                if (area.relativeTo == null) {
                                    value76 = area.x;
                                } else {
                                    var areaRelativeTo45: Entity;
                                    areaRelativeTo45 = area.relativeTo;
                                    var cx18: Int;
                                    cx18 = areaRelativeTo45.cx;
                                    var cx19: Float;
                                    cx19 = areaRelativeTo45.cx;
                                    var xr10: Float;
                                    xr10 = areaRelativeTo45.xr;
                                    var value77: Float;
                                    value77 = (cx19 + areaRelativeTo45.xr) * 24.0;
                                    var areaRelativeTo46: Entity;
                                    areaRelativeTo46 = area.relativeTo;
                                    value76 = value77 + area.x * area.relativeTo.dir;
                                }
                                var bCx3: Int;
                                bCx3 = b.cx;
                                var bCx4: Float;
                                bCx4 = b.cx;
                                var bXr2: Float;
                                bXr2 = b.xr;
                                var value78: Float;
                                value78 = (bCx4 + b.xr) * 24.0;
                                var bRadius2: Float;
                                bRadius2 = b.radius;
                                var value79: Float;
                                value79 = value78 + b.radius;
                                var areaWidPx12: Float;
                                areaWidPx12 = area.widPx;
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
                                    var areaRelativeTo47: Entity;
                                    areaRelativeTo47 = area.relativeTo;
                                    if (area.relativeTo.affects[0].length > 0) {
                                        var areaRelativeTo48: Entity;
                                        areaRelativeTo48 = area.relativeTo;
                                        var cy30: Int;
                                        cy30 = areaRelativeTo48.cy;
                                        var cy31: Float;
                                        cy31 = areaRelativeTo48.cy;
                                        var yr16: Float;
                                        yr16 = areaRelativeTo48.yr;
                                        var value81: Float;
                                        value81 = (cy31 + areaRelativeTo48.yr) * 24.0;
                                        var areaRelativeTo49: Entity;
                                        areaRelativeTo49 = area.relativeTo;
                                        value80 = value81 - area.relativeTo.hei * 0.5 + area.y;
                                    } else {
                                        var areaRelativeTo50: Entity;
                                        areaRelativeTo50 = area.relativeTo;
                                        var cy32: Int;
                                        cy32 = areaRelativeTo50.cy;
                                        var cy33: Float;
                                        cy33 = areaRelativeTo50.cy;
                                        var yr17: Float;
                                        yr17 = areaRelativeTo50.yr;
                                        var value82: Float;
                                        value82 = (cy33 + areaRelativeTo50.yr) * 24.0;
                                        var hei9: Float;
                                        hei9 = areaRelativeTo50.hei;
                                        value80 = value82 - areaRelativeTo50.hei * 0.5 + area.y;
                                    }
                                }
                                var bCy: Int;
                                bCy = b.cy;
                                var bCy2: Float;
                                bCy2 = b.cy;
                                var bYr: Float;
                                bYr = b.yr;
                                var value83: Float;
                                value83 = (bCy2 + b.yr) * 24.0;
                                var bHei: Float;
                                bHei = b.hei;
                                var value84: Float;
                                value84 = value83 - b.hei * 0.5;
                                var bHei2: Float;
                                bHei2 = b.hei;
                                var value85: Float;
                                value85 = value84 - b.hei * 0.5;
                                var areaWidPx13: Float;
                                areaWidPx13 = area.widPx;
                                flag11 = value80 >= value85 - area.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                flag11 = false;
                            }
                            if (flag11) {
                                var value86: Float;
                                if (area.relativeTo == null) {
                                    value86 = area.y;
                                } else {
                                    var areaRelativeTo51: Entity;
                                    areaRelativeTo51 = area.relativeTo;
                                    if (area.relativeTo.affects[0].length > 0) {
                                        var areaRelativeTo52: Entity;
                                        areaRelativeTo52 = area.relativeTo;
                                        var cy34: Int;
                                        cy34 = areaRelativeTo52.cy;
                                        var cy35: Float;
                                        cy35 = areaRelativeTo52.cy;
                                        var yr18: Float;
                                        yr18 = areaRelativeTo52.yr;
                                        var value87: Float;
                                        value87 = (cy35 + areaRelativeTo52.yr) * 24.0;
                                        var areaRelativeTo53: Entity;
                                        areaRelativeTo53 = area.relativeTo;
                                        value86 = value87 - area.relativeTo.hei * 0.5 + area.y;
                                    } else {
                                        var areaRelativeTo54: Entity;
                                        areaRelativeTo54 = area.relativeTo;
                                        var cy36: Int;
                                        cy36 = areaRelativeTo54.cy;
                                        var cy37: Float;
                                        cy37 = areaRelativeTo54.cy;
                                        var yr19: Float;
                                        yr19 = areaRelativeTo54.yr;
                                        var value88: Float;
                                        value88 = (cy37 + areaRelativeTo54.yr) * 24.0;
                                        var hei10: Float;
                                        hei10 = areaRelativeTo54.hei;
                                        value86 = value88 - areaRelativeTo54.hei * 0.5 + area.y;
                                    }
                                }
                                var bCy3: Int;
                                bCy3 = b.cy;
                                var bCy4: Float;
                                bCy4 = b.cy;
                                var bYr2: Float;
                                bYr2 = b.yr;
                                var value89: Float;
                                value89 = (bCy4 + b.yr) * 24.0;
                                var bHei3: Float;
                                bHei3 = b.hei;
                                var value90: Float;
                                value90 = value89 - b.hei * 0.5;
                                var bHei4: Float;
                                bHei4 = b.hei;
                                var value91: Float;
                                value91 = value90 + b.hei * 0.5;
                                var areaWidPx14: Float;
                                areaWidPx14 = area.widPx;
                                flag9 = value86 < value91 + area.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                flag9 = false;
                            }
                        } else {
                            var value92: Float;
                            if (area.relativeTo == null) {
                                value92 = area.x;
                            } else {
                                var areaRelativeTo55: Entity;
                                areaRelativeTo55 = area.relativeTo;
                                var cx20: Int;
                                cx20 = areaRelativeTo55.cx;
                                var cx21: Float;
                                cx21 = areaRelativeTo55.cx;
                                var xr11: Float;
                                xr11 = areaRelativeTo55.xr;
                                var value93: Float;
                                value93 = (cx21 + areaRelativeTo55.xr) * 24.0;
                                var areaRelativeTo56: Entity;
                                areaRelativeTo56 = area.relativeTo;
                                value92 = value93 + area.x * area.relativeTo.dir;
                            }
                            var bCx5: Int;
                            bCx5 = b.cx;
                            var bCx6: Float;
                            bCx6 = b.cx;
                            var bXr3: Float;
                            bXr3 = b.xr;
                            var value94: Float;
                            value94 = (bCx6 + b.xr) * 24.0;
                            var bRadius3: Float;
                            bRadius3 = b.radius;
                            var value95: Float;
                            value95 = value94 - b.radius;
                            var areaWidPx15: Float;
                            areaWidPx15 = area.widPx;
                            var flag12: Bool;
                            if (value92 >= value95 - area.widPx * 0.5) {
                                var value96: Float;
                                if (area.relativeTo == null) {
                                    value96 = area.x;
                                } else {
                                    var areaRelativeTo57: Entity;
                                    areaRelativeTo57 = area.relativeTo;
                                    var cx22: Int;
                                    cx22 = areaRelativeTo57.cx;
                                    var cx23: Float;
                                    cx23 = areaRelativeTo57.cx;
                                    var xr12: Float;
                                    xr12 = areaRelativeTo57.xr;
                                    var value97: Float;
                                    value97 = (cx23 + areaRelativeTo57.xr) * 24.0;
                                    var areaRelativeTo58: Entity;
                                    areaRelativeTo58 = area.relativeTo;
                                    value96 = value97 + area.x * area.relativeTo.dir;
                                }
                                var bCx7: Int;
                                bCx7 = b.cx;
                                var bCx8: Float;
                                bCx8 = b.cx;
                                var bXr4: Float;
                                bXr4 = b.xr;
                                var value98: Float;
                                value98 = (bCx8 + b.xr) * 24.0;
                                var bRadius4: Float;
                                bRadius4 = b.radius;
                                var value99: Float;
                                value99 = value98 + b.radius;
                                var areaWidPx16: Float;
                                areaWidPx16 = area.widPx;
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
                                    var areaRelativeTo59: Entity;
                                    areaRelativeTo59 = area.relativeTo;
                                    if (area.relativeTo.affects[0].length > 0) {
                                        var areaRelativeTo60: Entity;
                                        areaRelativeTo60 = area.relativeTo;
                                        var cy38: Int;
                                        cy38 = areaRelativeTo60.cy;
                                        var cy39: Float;
                                        cy39 = areaRelativeTo60.cy;
                                        var yr20: Float;
                                        yr20 = areaRelativeTo60.yr;
                                        var value101: Float;
                                        value101 = (cy39 + areaRelativeTo60.yr) * 24.0;
                                        var areaRelativeTo61: Entity;
                                        areaRelativeTo61 = area.relativeTo;
                                        value100 = value101 - area.relativeTo.hei * 0.5 + area.y;
                                    } else {
                                        var areaRelativeTo62: Entity;
                                        areaRelativeTo62 = area.relativeTo;
                                        var cy40: Int;
                                        cy40 = areaRelativeTo62.cy;
                                        var cy41: Float;
                                        cy41 = areaRelativeTo62.cy;
                                        var yr21: Float;
                                        yr21 = areaRelativeTo62.yr;
                                        var value102: Float;
                                        value102 = (cy41 + areaRelativeTo62.yr) * 24.0;
                                        var hei11: Float;
                                        hei11 = areaRelativeTo62.hei;
                                        value100 = value102 - areaRelativeTo62.hei * 0.5 + area.y;
                                    }
                                }
                                var bCy5: Int;
                                bCy5 = b.cy;
                                var bCy6: Float;
                                bCy6 = b.cy;
                                var bYr3: Float;
                                bYr3 = b.yr;
                                var value103: Float;
                                value103 = (bCy6 + b.yr) * 24.0;
                                var bHei5: Float;
                                bHei5 = b.hei;
                                var value104: Float;
                                value104 = value103 - b.hei * 0.5;
                                var bHei6: Float;
                                bHei6 = b.hei;
                                var value105: Float;
                                value105 = value104 - b.hei * 0.5;
                                var areaHeiPx5: Float;
                                areaHeiPx5 = area.heiPx;
                                flag13 = value100 >= value105 - area.heiPx * 0.5;
                            } else {
                                flag13 = false;
                            }
                            if (flag13) {
                                var value106: Float;
                                if (area.relativeTo == null) {
                                    value106 = area.y;
                                } else {
                                    var areaRelativeTo63: Entity;
                                    areaRelativeTo63 = area.relativeTo;
                                    if (area.relativeTo.affects[0].length > 0) {
                                        var areaRelativeTo64: Entity;
                                        areaRelativeTo64 = area.relativeTo;
                                        var cy42: Int;
                                        cy42 = areaRelativeTo64.cy;
                                        var cy43: Float;
                                        cy43 = areaRelativeTo64.cy;
                                        var yr22: Float;
                                        yr22 = areaRelativeTo64.yr;
                                        var value107: Float;
                                        value107 = (cy43 + areaRelativeTo64.yr) * 24.0;
                                        var areaRelativeTo65: Entity;
                                        areaRelativeTo65 = area.relativeTo;
                                        value106 = value107 - area.relativeTo.hei * 0.5 + area.y;
                                    } else {
                                        var areaRelativeTo66: Entity;
                                        areaRelativeTo66 = area.relativeTo;
                                        var cy44: Int;
                                        cy44 = areaRelativeTo66.cy;
                                        var cy45: Float;
                                        cy45 = areaRelativeTo66.cy;
                                        var yr23: Float;
                                        yr23 = areaRelativeTo66.yr;
                                        var value108: Float;
                                        value108 = (cy45 + areaRelativeTo66.yr) * 24.0;
                                        var hei12: Float;
                                        hei12 = areaRelativeTo66.hei;
                                        value106 = value108 - areaRelativeTo66.hei * 0.5 + area.y;
                                    }
                                }
                                var bCy7: Int;
                                bCy7 = b.cy;
                                var bCy8: Float;
                                bCy8 = b.cy;
                                var bYr4: Float;
                                bYr4 = b.yr;
                                var value109: Float;
                                value109 = (bCy8 + b.yr) * 24.0;
                                var bHei7: Float;
                                bHei7 = b.hei;
                                var value110: Float;
                                value110 = value109 - b.hei * 0.5;
                                var bHei8: Float;
                                bHei8 = b.hei;
                                var value111: Float;
                                value111 = value110 + b.hei * 0.5;
                                var areaHeiPx6: Float;
                                areaHeiPx6 = area.heiPx;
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
                                var areaRelativeTo67: Entity;
                                areaRelativeTo67 = area.relativeTo;
                                var cx24: Int;
                                cx24 = areaRelativeTo67.cx;
                                var cx25: Float;
                                cx25 = areaRelativeTo67.cx;
                                var xr13: Float;
                                xr13 = areaRelativeTo67.xr;
                                var value113: Float;
                                value113 = cx25 + areaRelativeTo67.xr;
                                var areaRelativeTo68: Entity;
                                areaRelativeTo68 = area.relativeTo;
                                value112 = value113 * 24.0 + area.x * area.relativeTo.dir;
                            }
                            var value114: Float;
                            if (area.relativeTo == null) {
                                value114 = area.y;
                            } else {
                                var areaRelativeTo69: Entity;
                                areaRelativeTo69 = area.relativeTo;
                                if (area.relativeTo.affects[0].length > 0) {
                                    var areaRelativeTo70: Entity;
                                    areaRelativeTo70 = area.relativeTo;
                                    var cy46: Int;
                                    cy46 = areaRelativeTo70.cy;
                                    var cy47: Float;
                                    cy47 = areaRelativeTo70.cy;
                                    var yr24: Float;
                                    yr24 = areaRelativeTo70.yr;
                                    var value115: Float;
                                    value115 = cy47 + areaRelativeTo70.yr;
                                    var areaRelativeTo71: Entity;
                                    areaRelativeTo71 = area.relativeTo;
                                    value114 = value115 * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                } else {
                                    var areaRelativeTo72: Entity;
                                    areaRelativeTo72 = area.relativeTo;
                                    var cy48: Int;
                                    cy48 = areaRelativeTo72.cy;
                                    var cy49: Float;
                                    cy49 = areaRelativeTo72.cy;
                                    var yr25: Float;
                                    yr25 = areaRelativeTo72.yr;
                                    var value116: Float;
                                    value116 = cy49 + areaRelativeTo72.yr;
                                    var hei13: Float;
                                    hei13 = areaRelativeTo72.hei;
                                    value114 = value116 * 24.0 - areaRelativeTo72.hei * 0.5 + area.y;
                                }
                            }
                            var bCx9: Int;
                            bCx9 = b.cx;
                            var bCx10: Float;
                            bCx10 = b.cx;
                            var bXr5: Float;
                            bXr5 = b.xr;
                            var value117: Float;
                            value117 = (bCx10 + b.xr) * 24.0;
                            var bCy9: Int;
                            bCy9 = b.cy;
                            var bCy10: Float;
                            bCy10 = b.cy;
                            var bYr5: Float;
                            bYr5 = b.yr;
                            var value118: Float;
                            value118 = (bCy10 + b.yr) * 24.0;
                            var bHei9: Float;
                            bHei9 = b.hei;
                            var value119: Float;
                            value119 = value118 - b.hei * 0.5;
                            var areaWidPx17: Float;
                            areaWidPx17 = area.widPx;
                            var value120: Float;
                            value120 = area.widPx / 24.0 * 24.0 * 0.5;
                            var bRadius5: Float;
                            bRadius5 = b.radius;
                            var value121: Float;
                            value121 = value120 + b.radius;
                            var areaWidPx18: Float;
                            areaWidPx18 = area.widPx;
                            var value122: Float;
                            value122 = area.widPx / 24.0;
                            var bRadius6: Float;
                            bRadius6 = b.radius;
                            flag9 = (value112 - value117) * (value112 - value117) + (value114 - value119) * (value114 - value119) <= value121 * (value122 * 24.0 * 0.5 + b.radius);
                        } else {
                            var value123: Float;
                            if (area.relativeTo == null) {
                                value123 = area.x;
                            } else {
                                var areaRelativeTo73: Entity;
                                areaRelativeTo73 = area.relativeTo;
                                var cx26: Int;
                                cx26 = areaRelativeTo73.cx;
                                var cx27: Float;
                                cx27 = areaRelativeTo73.cx;
                                var xr14: Float;
                                xr14 = areaRelativeTo73.xr;
                                var value124: Float;
                                value124 = cx27 + areaRelativeTo73.xr;
                                var areaRelativeTo74: Entity;
                                areaRelativeTo74 = area.relativeTo;
                                value123 = value124 * 24.0 + area.x * area.relativeTo.dir;
                            }
                            var bCx11: Int;
                            bCx11 = b.cx;
                            var bCx12: Float;
                            bCx12 = b.cx;
                            var bXr6: Float;
                            bXr6 = b.xr;
                            var value125: Float;
                            value125 = (bCx12 + b.xr) * 24.0;
                            var areaWidPx19: Float;
                            areaWidPx19 = area.widPx;
                            var value126: Float;
                            value126 = value123 - area.widPx * 0.5;
                            var bRadius7: Float;
                            bRadius7 = b.radius;
                            var flag14: Bool;
                            if (value125 >= value126 - b.radius * 0.75) {
                                var value127: Float;
                                if (area.relativeTo == null) {
                                    value127 = area.x;
                                } else {
                                    var areaRelativeTo75: Entity;
                                    areaRelativeTo75 = area.relativeTo;
                                    var cx28: Int;
                                    cx28 = areaRelativeTo75.cx;
                                    var cx29: Float;
                                    cx29 = areaRelativeTo75.cx;
                                    var xr15: Float;
                                    xr15 = areaRelativeTo75.xr;
                                    var value128: Float;
                                    value128 = cx29 + areaRelativeTo75.xr;
                                    var areaRelativeTo76: Entity;
                                    areaRelativeTo76 = area.relativeTo;
                                    value127 = value128 * 24.0 + area.x * area.relativeTo.dir;
                                }
                                var bCx13: Int;
                                bCx13 = b.cx;
                                var bCx14: Float;
                                bCx14 = b.cx;
                                var bXr7: Float;
                                bXr7 = b.xr;
                                var value129: Float;
                                value129 = bCx14 + b.xr;
                                var areaWidPx20: Float;
                                areaWidPx20 = area.widPx;
                                var value130: Float;
                                value130 = value127 + area.widPx * 0.5;
                                var bRadius8: Float;
                                bRadius8 = b.radius;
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
                                    var areaRelativeTo77: Entity;
                                    areaRelativeTo77 = area.relativeTo;
                                    if (area.relativeTo.affects[0].length > 0) {
                                        var areaRelativeTo78: Entity;
                                        areaRelativeTo78 = area.relativeTo;
                                        var cy50: Int;
                                        cy50 = areaRelativeTo78.cy;
                                        var cy51: Float;
                                        cy51 = areaRelativeTo78.cy;
                                        var yr26: Float;
                                        yr26 = areaRelativeTo78.yr;
                                        var value132: Float;
                                        value132 = cy51 + areaRelativeTo78.yr;
                                        var areaRelativeTo79: Entity;
                                        areaRelativeTo79 = area.relativeTo;
                                        value131 = value132 * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                    } else {
                                        var areaRelativeTo80: Entity;
                                        areaRelativeTo80 = area.relativeTo;
                                        var cy52: Int;
                                        cy52 = areaRelativeTo80.cy;
                                        var cy53: Float;
                                        cy53 = areaRelativeTo80.cy;
                                        var yr27: Float;
                                        yr27 = areaRelativeTo80.yr;
                                        var value133: Float;
                                        value133 = cy53 + areaRelativeTo80.yr;
                                        var hei14: Float;
                                        hei14 = areaRelativeTo80.hei;
                                        value131 = value133 * 24.0 - areaRelativeTo80.hei * 0.5 + area.y;
                                    }
                                }
                                var bCy11: Int;
                                bCy11 = b.cy;
                                var bCy12: Float;
                                bCy12 = b.cy;
                                var bYr6: Float;
                                bYr6 = b.yr;
                                var value134: Float;
                                value134 = (bCy12 + b.yr) * 24.0;
                                var bHei10: Float;
                                bHei10 = b.hei;
                                var value135: Float;
                                value135 = value134 - b.hei * 0.5;
                                var areaHeiPx7: Float;
                                areaHeiPx7 = area.heiPx;
                                var value136: Float;
                                value136 = value131 - area.heiPx * 0.5;
                                var bRadius9: Float;
                                bRadius9 = b.radius;
                                flag15 = value135 >= value136 - b.radius * 0.75;
                            } else {
                                flag15 = false;
                            }
                            if (flag15) {
                                var value137: Float;
                                if (area.relativeTo == null) {
                                    value137 = area.y;
                                } else {
                                    var areaRelativeTo81: Entity;
                                    areaRelativeTo81 = area.relativeTo;
                                    if (area.relativeTo.affects[0].length > 0) {
                                        var areaRelativeTo82: Entity;
                                        areaRelativeTo82 = area.relativeTo;
                                        var cy54: Int;
                                        cy54 = areaRelativeTo82.cy;
                                        var cy55: Float;
                                        cy55 = areaRelativeTo82.cy;
                                        var yr28: Float;
                                        yr28 = areaRelativeTo82.yr;
                                        var value138: Float;
                                        value138 = cy55 + areaRelativeTo82.yr;
                                        var areaRelativeTo83: Entity;
                                        areaRelativeTo83 = area.relativeTo;
                                        value137 = value138 * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                    } else {
                                        var areaRelativeTo84: Entity;
                                        areaRelativeTo84 = area.relativeTo;
                                        var cy56: Int;
                                        cy56 = areaRelativeTo84.cy;
                                        var cy57: Float;
                                        cy57 = areaRelativeTo84.cy;
                                        var yr29: Float;
                                        yr29 = areaRelativeTo84.yr;
                                        var value139: Float;
                                        value139 = cy57 + areaRelativeTo84.yr;
                                        var hei15: Float;
                                        hei15 = areaRelativeTo84.hei;
                                        value137 = value139 * 24.0 - areaRelativeTo84.hei * 0.5 + area.y;
                                    }
                                }
                                var bCy13: Int;
                                bCy13 = b.cy;
                                var bCy14: Float;
                                bCy14 = b.cy;
                                var bYr7: Float;
                                bYr7 = b.yr;
                                var value140: Float;
                                value140 = (bCy14 + b.yr) * 24.0;
                                var bHei11: Float;
                                bHei11 = b.hei;
                                var value141: Float;
                                value141 = value140 - b.hei * 0.5;
                                var areaHeiPx8: Float;
                                areaHeiPx8 = area.heiPx;
                                var value142: Float;
                                value142 = value137 + area.heiPx * 0.5;
                                var bRadius10: Float;
                                bRadius10 = b.radius;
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
        for (f in (cast pr.Level.inlineL41(this.owner._level.entitiesByClass, 940) : Array<en.bu.Flail>)) {
            var flag16: Bool;
            if (f.life > 0 && !f.destroyed) {
                if (f.useRectHitbox) {
                    if (area.isCircle) {
                        var value143: Float;
                        if (area.relativeTo == null) {
                            value143 = area.x;
                        } else {
                            var areaRelativeTo85: Entity;
                            areaRelativeTo85 = area.relativeTo;
                            var cx30: Int;
                            cx30 = areaRelativeTo85.cx;
                            var cx31: Float;
                            cx31 = areaRelativeTo85.cx;
                            var xr16: Float;
                            xr16 = areaRelativeTo85.xr;
                            var value144: Float;
                            value144 = (cx31 + areaRelativeTo85.xr) * 24.0;
                            var areaRelativeTo86: Entity;
                            areaRelativeTo86 = area.relativeTo;
                            value143 = value144 + area.x * area.relativeTo.dir;
                        }
                        var fCx: Int;
                        fCx = f.cx;
                        var fCx2: Float;
                        fCx2 = f.cx;
                        var fXr: Float;
                        fXr = f.xr;
                        var value145: Float;
                        value145 = (fCx2 + f.xr) * 24.0;
                        var fRadius: Float;
                        fRadius = f.radius;
                        var value146: Float;
                        value146 = value145 - f.radius;
                        var areaWidPx21: Float;
                        areaWidPx21 = area.widPx;
                        var flag17: Bool;
                        if (value143 >= value146 - area.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                            var value147: Float;
                            if (area.relativeTo == null) {
                                value147 = area.x;
                            } else {
                                var areaRelativeTo87: Entity;
                                areaRelativeTo87 = area.relativeTo;
                                var cx32: Int;
                                cx32 = areaRelativeTo87.cx;
                                var cx33: Float;
                                cx33 = areaRelativeTo87.cx;
                                var xr17: Float;
                                xr17 = areaRelativeTo87.xr;
                                var value148: Float;
                                value148 = (cx33 + areaRelativeTo87.xr) * 24.0;
                                var areaRelativeTo88: Entity;
                                areaRelativeTo88 = area.relativeTo;
                                value147 = value148 + area.x * area.relativeTo.dir;
                            }
                            var fCx3: Int;
                            fCx3 = f.cx;
                            var fCx4: Float;
                            fCx4 = f.cx;
                            var fXr2: Float;
                            fXr2 = f.xr;
                            var value149: Float;
                            value149 = (fCx4 + f.xr) * 24.0;
                            var fRadius2: Float;
                            fRadius2 = f.radius;
                            var value150: Float;
                            value150 = value149 + f.radius;
                            var areaWidPx22: Float;
                            areaWidPx22 = area.widPx;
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
                                var areaRelativeTo89: Entity;
                                areaRelativeTo89 = area.relativeTo;
                                if (area.relativeTo.affects[0].length > 0) {
                                    var areaRelativeTo90: Entity;
                                    areaRelativeTo90 = area.relativeTo;
                                    var cy58: Int;
                                    cy58 = areaRelativeTo90.cy;
                                    var cy59: Float;
                                    cy59 = areaRelativeTo90.cy;
                                    var yr30: Float;
                                    yr30 = areaRelativeTo90.yr;
                                    var value152: Float;
                                    value152 = (cy59 + areaRelativeTo90.yr) * 24.0;
                                    var areaRelativeTo91: Entity;
                                    areaRelativeTo91 = area.relativeTo;
                                    value151 = value152 - area.relativeTo.hei * 0.5 + area.y;
                                } else {
                                    var areaRelativeTo92: Entity;
                                    areaRelativeTo92 = area.relativeTo;
                                    var cy60: Int;
                                    cy60 = areaRelativeTo92.cy;
                                    var cy61: Float;
                                    cy61 = areaRelativeTo92.cy;
                                    var yr31: Float;
                                    yr31 = areaRelativeTo92.yr;
                                    var value153: Float;
                                    value153 = (cy61 + areaRelativeTo92.yr) * 24.0;
                                    var hei16: Float;
                                    hei16 = areaRelativeTo92.hei;
                                    value151 = value153 - areaRelativeTo92.hei * 0.5 + area.y;
                                }
                            }
                            var fCy: Int;
                            fCy = f.cy;
                            var fCy2: Float;
                            fCy2 = f.cy;
                            var fYr: Float;
                            fYr = f.yr;
                            var value154: Float;
                            value154 = (fCy2 + f.yr) * 24.0;
                            var fHei: Float;
                            fHei = f.hei;
                            var value155: Float;
                            value155 = value154 - f.hei * 0.5;
                            var fHei2: Float;
                            fHei2 = f.hei;
                            var value156: Float;
                            value156 = value155 - f.hei * 0.5;
                            var areaWidPx23: Float;
                            areaWidPx23 = area.widPx;
                            flag18 = value151 >= value156 - area.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            flag18 = false;
                        }
                        if (flag18) {
                            var value157: Float;
                            if (area.relativeTo == null) {
                                value157 = area.y;
                            } else {
                                var areaRelativeTo93: Entity;
                                areaRelativeTo93 = area.relativeTo;
                                if (area.relativeTo.affects[0].length > 0) {
                                    var areaRelativeTo94: Entity;
                                    areaRelativeTo94 = area.relativeTo;
                                    var cy62: Int;
                                    cy62 = areaRelativeTo94.cy;
                                    var cy63: Float;
                                    cy63 = areaRelativeTo94.cy;
                                    var yr32: Float;
                                    yr32 = areaRelativeTo94.yr;
                                    var value158: Float;
                                    value158 = (cy63 + areaRelativeTo94.yr) * 24.0;
                                    var areaRelativeTo95: Entity;
                                    areaRelativeTo95 = area.relativeTo;
                                    value157 = value158 - area.relativeTo.hei * 0.5 + area.y;
                                } else {
                                    var areaRelativeTo96: Entity;
                                    areaRelativeTo96 = area.relativeTo;
                                    var cy64: Int;
                                    cy64 = areaRelativeTo96.cy;
                                    var cy65: Float;
                                    cy65 = areaRelativeTo96.cy;
                                    var yr33: Float;
                                    yr33 = areaRelativeTo96.yr;
                                    var value159: Float;
                                    value159 = (cy65 + areaRelativeTo96.yr) * 24.0;
                                    var hei17: Float;
                                    hei17 = areaRelativeTo96.hei;
                                    value157 = value159 - areaRelativeTo96.hei * 0.5 + area.y;
                                }
                            }
                            var fCy3: Int;
                            fCy3 = f.cy;
                            var fCy4: Float;
                            fCy4 = f.cy;
                            var fYr2: Float;
                            fYr2 = f.yr;
                            var value160: Float;
                            value160 = (fCy4 + f.yr) * 24.0;
                            var fHei3: Float;
                            fHei3 = f.hei;
                            var value161: Float;
                            value161 = value160 - f.hei * 0.5;
                            var fHei4: Float;
                            fHei4 = f.hei;
                            var value162: Float;
                            value162 = value161 + f.hei * 0.5;
                            var areaWidPx24: Float;
                            areaWidPx24 = area.widPx;
                            flag16 = value157 < value162 + area.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            flag16 = false;
                        }
                    } else {
                        var value163: Float;
                        if (area.relativeTo == null) {
                            value163 = area.x;
                        } else {
                            var areaRelativeTo97: Entity;
                            areaRelativeTo97 = area.relativeTo;
                            var cx34: Int;
                            cx34 = areaRelativeTo97.cx;
                            var cx35: Float;
                            cx35 = areaRelativeTo97.cx;
                            var xr18: Float;
                            xr18 = areaRelativeTo97.xr;
                            var value164: Float;
                            value164 = (cx35 + areaRelativeTo97.xr) * 24.0;
                            var areaRelativeTo98: Entity;
                            areaRelativeTo98 = area.relativeTo;
                            value163 = value164 + area.x * area.relativeTo.dir;
                        }
                        var fCx5: Int;
                        fCx5 = f.cx;
                        var fCx6: Float;
                        fCx6 = f.cx;
                        var fXr3: Float;
                        fXr3 = f.xr;
                        var value165: Float;
                        value165 = (fCx6 + f.xr) * 24.0;
                        var fRadius3: Float;
                        fRadius3 = f.radius;
                        var value166: Float;
                        value166 = value165 - f.radius;
                        var areaWidPx25: Float;
                        areaWidPx25 = area.widPx;
                        var flag19: Bool;
                        if (value163 >= value166 - area.widPx * 0.5) {
                            var value167: Float;
                            if (area.relativeTo == null) {
                                value167 = area.x;
                            } else {
                                var areaRelativeTo99: Entity;
                                areaRelativeTo99 = area.relativeTo;
                                var cx36: Int;
                                cx36 = areaRelativeTo99.cx;
                                var cx37: Float;
                                cx37 = areaRelativeTo99.cx;
                                var xr19: Float;
                                xr19 = areaRelativeTo99.xr;
                                var value168: Float;
                                value168 = (cx37 + areaRelativeTo99.xr) * 24.0;
                                var areaRelativeTo100: Entity;
                                areaRelativeTo100 = area.relativeTo;
                                value167 = value168 + area.x * area.relativeTo.dir;
                            }
                            var fCx7: Int;
                            fCx7 = f.cx;
                            var fCx8: Float;
                            fCx8 = f.cx;
                            var fXr4: Float;
                            fXr4 = f.xr;
                            var value169: Float;
                            value169 = (fCx8 + f.xr) * 24.0;
                            var fRadius4: Float;
                            fRadius4 = f.radius;
                            var value170: Float;
                            value170 = value169 + f.radius;
                            var areaWidPx26: Float;
                            areaWidPx26 = area.widPx;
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
                                var areaRelativeTo101: Entity;
                                areaRelativeTo101 = area.relativeTo;
                                if (area.relativeTo.affects[0].length > 0) {
                                    var areaRelativeTo102: Entity;
                                    areaRelativeTo102 = area.relativeTo;
                                    var cy66: Int;
                                    cy66 = areaRelativeTo102.cy;
                                    var cy67: Float;
                                    cy67 = areaRelativeTo102.cy;
                                    var yr34: Float;
                                    yr34 = areaRelativeTo102.yr;
                                    var value172: Float;
                                    value172 = (cy67 + areaRelativeTo102.yr) * 24.0;
                                    var areaRelativeTo103: Entity;
                                    areaRelativeTo103 = area.relativeTo;
                                    value171 = value172 - area.relativeTo.hei * 0.5 + area.y;
                                } else {
                                    var areaRelativeTo104: Entity;
                                    areaRelativeTo104 = area.relativeTo;
                                    var cy68: Int;
                                    cy68 = areaRelativeTo104.cy;
                                    var cy69: Float;
                                    cy69 = areaRelativeTo104.cy;
                                    var yr35: Float;
                                    yr35 = areaRelativeTo104.yr;
                                    var value173: Float;
                                    value173 = (cy69 + areaRelativeTo104.yr) * 24.0;
                                    var hei18: Float;
                                    hei18 = areaRelativeTo104.hei;
                                    value171 = value173 - areaRelativeTo104.hei * 0.5 + area.y;
                                }
                            }
                            var fCy5: Int;
                            fCy5 = f.cy;
                            var fCy6: Float;
                            fCy6 = f.cy;
                            var fYr3: Float;
                            fYr3 = f.yr;
                            var value174: Float;
                            value174 = (fCy6 + f.yr) * 24.0;
                            var fHei5: Float;
                            fHei5 = f.hei;
                            var value175: Float;
                            value175 = value174 - f.hei * 0.5;
                            var fHei6: Float;
                            fHei6 = f.hei;
                            var value176: Float;
                            value176 = value175 - f.hei * 0.5;
                            var areaHeiPx9: Float;
                            areaHeiPx9 = area.heiPx;
                            flag20 = value171 >= value176 - area.heiPx * 0.5;
                        } else {
                            flag20 = false;
                        }
                        if (flag20) {
                            var value177: Float;
                            if (area.relativeTo == null) {
                                value177 = area.y;
                            } else {
                                var areaRelativeTo105: Entity;
                                areaRelativeTo105 = area.relativeTo;
                                if (area.relativeTo.affects[0].length > 0) {
                                    var areaRelativeTo106: Entity;
                                    areaRelativeTo106 = area.relativeTo;
                                    var cy70: Int;
                                    cy70 = areaRelativeTo106.cy;
                                    var cy71: Float;
                                    cy71 = areaRelativeTo106.cy;
                                    var yr36: Float;
                                    yr36 = areaRelativeTo106.yr;
                                    var value178: Float;
                                    value178 = (cy71 + areaRelativeTo106.yr) * 24.0;
                                    var areaRelativeTo107: Entity;
                                    areaRelativeTo107 = area.relativeTo;
                                    value177 = value178 - area.relativeTo.hei * 0.5 + area.y;
                                } else {
                                    var areaRelativeTo108: Entity;
                                    areaRelativeTo108 = area.relativeTo;
                                    var cy72: Int;
                                    cy72 = areaRelativeTo108.cy;
                                    var cy73: Float;
                                    cy73 = areaRelativeTo108.cy;
                                    var yr37: Float;
                                    yr37 = areaRelativeTo108.yr;
                                    var value179: Float;
                                    value179 = (cy73 + areaRelativeTo108.yr) * 24.0;
                                    var hei19: Float;
                                    hei19 = areaRelativeTo108.hei;
                                    value177 = value179 - areaRelativeTo108.hei * 0.5 + area.y;
                                }
                            }
                            var fCy7: Int;
                            fCy7 = f.cy;
                            var fCy8: Float;
                            fCy8 = f.cy;
                            var fYr4: Float;
                            fYr4 = f.yr;
                            var value180: Float;
                            value180 = (fCy8 + f.yr) * 24.0;
                            var fHei7: Float;
                            fHei7 = f.hei;
                            var value181: Float;
                            value181 = value180 - f.hei * 0.5;
                            var fHei8: Float;
                            fHei8 = f.hei;
                            var value182: Float;
                            value182 = value181 + f.hei * 0.5;
                            var areaHeiPx10: Float;
                            areaHeiPx10 = area.heiPx;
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
                            var areaRelativeTo109: Entity;
                            areaRelativeTo109 = area.relativeTo;
                            var cx38: Int;
                            cx38 = areaRelativeTo109.cx;
                            var cx39: Float;
                            cx39 = areaRelativeTo109.cx;
                            var xr20: Float;
                            xr20 = areaRelativeTo109.xr;
                            var value184: Float;
                            value184 = cx39 + areaRelativeTo109.xr;
                            var areaRelativeTo110: Entity;
                            areaRelativeTo110 = area.relativeTo;
                            value183 = value184 * 24.0 + area.x * area.relativeTo.dir;
                        }
                        var value185: Float;
                        if (area.relativeTo == null) {
                            value185 = area.y;
                        } else {
                            var areaRelativeTo111: Entity;
                            areaRelativeTo111 = area.relativeTo;
                            if (area.relativeTo.affects[0].length > 0) {
                                var areaRelativeTo112: Entity;
                                areaRelativeTo112 = area.relativeTo;
                                var cy74: Int;
                                cy74 = areaRelativeTo112.cy;
                                var cy75: Float;
                                cy75 = areaRelativeTo112.cy;
                                var yr38: Float;
                                yr38 = areaRelativeTo112.yr;
                                var value186: Float;
                                value186 = cy75 + areaRelativeTo112.yr;
                                var areaRelativeTo113: Entity;
                                areaRelativeTo113 = area.relativeTo;
                                value185 = value186 * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                            } else {
                                var areaRelativeTo114: Entity;
                                areaRelativeTo114 = area.relativeTo;
                                var cy76: Int;
                                cy76 = areaRelativeTo114.cy;
                                var cy77: Float;
                                cy77 = areaRelativeTo114.cy;
                                var yr39: Float;
                                yr39 = areaRelativeTo114.yr;
                                var value187: Float;
                                value187 = cy77 + areaRelativeTo114.yr;
                                var hei20: Float;
                                hei20 = areaRelativeTo114.hei;
                                value185 = value187 * 24.0 - areaRelativeTo114.hei * 0.5 + area.y;
                            }
                        }
                        var fCx9: Int;
                        fCx9 = f.cx;
                        var fCx10: Float;
                        fCx10 = f.cx;
                        var fXr5: Float;
                        fXr5 = f.xr;
                        var value188: Float;
                        value188 = (fCx10 + f.xr) * 24.0;
                        var fCy9: Int;
                        fCy9 = f.cy;
                        var fCy10: Float;
                        fCy10 = f.cy;
                        var fYr5: Float;
                        fYr5 = f.yr;
                        var value189: Float;
                        value189 = (fCy10 + f.yr) * 24.0;
                        var fHei9: Float;
                        fHei9 = f.hei;
                        var value190: Float;
                        value190 = value189 - f.hei * 0.5;
                        var areaWidPx27: Float;
                        areaWidPx27 = area.widPx;
                        var value191: Float;
                        value191 = area.widPx / 24.0 * 24.0 * 0.5;
                        var fRadius5: Float;
                        fRadius5 = f.radius;
                        var value192: Float;
                        value192 = value191 + f.radius;
                        var areaWidPx28: Float;
                        areaWidPx28 = area.widPx;
                        var value193: Float;
                        value193 = area.widPx / 24.0;
                        var fRadius6: Float;
                        fRadius6 = f.radius;
                        flag16 = (value183 - value188) * (value183 - value188) + (value185 - value190) * (value185 - value190) <= value192 * (value193 * 24.0 * 0.5 + f.radius);
                    } else {
                        var value194: Float;
                        if (area.relativeTo == null) {
                            value194 = area.x;
                        } else {
                            var areaRelativeTo115: Entity;
                            areaRelativeTo115 = area.relativeTo;
                            var cx40: Int;
                            cx40 = areaRelativeTo115.cx;
                            var cx41: Float;
                            cx41 = areaRelativeTo115.cx;
                            var xr21: Float;
                            xr21 = areaRelativeTo115.xr;
                            var value195: Float;
                            value195 = cx41 + areaRelativeTo115.xr;
                            var areaRelativeTo116: Entity;
                            areaRelativeTo116 = area.relativeTo;
                            value194 = value195 * 24.0 + area.x * area.relativeTo.dir;
                        }
                        var fCx11: Int;
                        fCx11 = f.cx;
                        var fCx12: Float;
                        fCx12 = f.cx;
                        var fXr6: Float;
                        fXr6 = f.xr;
                        var value196: Float;
                        value196 = (fCx12 + f.xr) * 24.0;
                        var areaWidPx29: Float;
                        areaWidPx29 = area.widPx;
                        var value197: Float;
                        value197 = value194 - area.widPx * 0.5;
                        var fRadius7: Float;
                        fRadius7 = f.radius;
                        var flag21: Bool;
                        if (value196 >= value197 - f.radius * 0.75) {
                            var value198: Float;
                            if (area.relativeTo == null) {
                                value198 = area.x;
                            } else {
                                var areaRelativeTo117: Entity;
                                areaRelativeTo117 = area.relativeTo;
                                var cx42: Int;
                                cx42 = areaRelativeTo117.cx;
                                var cx43: Float;
                                cx43 = areaRelativeTo117.cx;
                                var xr22: Float;
                                xr22 = areaRelativeTo117.xr;
                                var value199: Float;
                                value199 = cx43 + areaRelativeTo117.xr;
                                var areaRelativeTo118: Entity;
                                areaRelativeTo118 = area.relativeTo;
                                value198 = value199 * 24.0 + area.x * area.relativeTo.dir;
                            }
                            var fCx13: Int;
                            fCx13 = f.cx;
                            var fCx14: Float;
                            fCx14 = f.cx;
                            var fXr7: Float;
                            fXr7 = f.xr;
                            var value200: Float;
                            value200 = fCx14 + f.xr;
                            var areaWidPx30: Float;
                            areaWidPx30 = area.widPx;
                            var value201: Float;
                            value201 = value198 + area.widPx * 0.5;
                            var fRadius8: Float;
                            fRadius8 = f.radius;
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
                                var areaRelativeTo119: Entity;
                                areaRelativeTo119 = area.relativeTo;
                                if (area.relativeTo.affects[0].length > 0) {
                                    var areaRelativeTo120: Entity;
                                    areaRelativeTo120 = area.relativeTo;
                                    var cy78: Int;
                                    cy78 = areaRelativeTo120.cy;
                                    var cy79: Float;
                                    cy79 = areaRelativeTo120.cy;
                                    var yr40: Float;
                                    yr40 = areaRelativeTo120.yr;
                                    var value203: Float;
                                    value203 = cy79 + areaRelativeTo120.yr;
                                    var areaRelativeTo121: Entity;
                                    areaRelativeTo121 = area.relativeTo;
                                    value202 = value203 * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                } else {
                                    var areaRelativeTo122: Entity;
                                    areaRelativeTo122 = area.relativeTo;
                                    var cy80: Int;
                                    cy80 = areaRelativeTo122.cy;
                                    var cy81: Float;
                                    cy81 = areaRelativeTo122.cy;
                                    var yr41: Float;
                                    yr41 = areaRelativeTo122.yr;
                                    var value204: Float;
                                    value204 = cy81 + areaRelativeTo122.yr;
                                    var hei21: Float;
                                    hei21 = areaRelativeTo122.hei;
                                    value202 = value204 * 24.0 - areaRelativeTo122.hei * 0.5 + area.y;
                                }
                            }
                            var fCy11: Int;
                            fCy11 = f.cy;
                            var fCy12: Float;
                            fCy12 = f.cy;
                            var fYr6: Float;
                            fYr6 = f.yr;
                            var value205: Float;
                            value205 = (fCy12 + f.yr) * 24.0;
                            var fHei10: Float;
                            fHei10 = f.hei;
                            var value206: Float;
                            value206 = value205 - f.hei * 0.5;
                            var areaHeiPx11: Float;
                            areaHeiPx11 = area.heiPx;
                            var value207: Float;
                            value207 = value202 - area.heiPx * 0.5;
                            var fRadius9: Float;
                            fRadius9 = f.radius;
                            flag22 = value206 >= value207 - f.radius * 0.75;
                        } else {
                            flag22 = false;
                        }
                        if (flag22) {
                            var value208: Float;
                            if (area.relativeTo == null) {
                                value208 = area.y;
                            } else {
                                var areaRelativeTo123: Entity;
                                areaRelativeTo123 = area.relativeTo;
                                if (area.relativeTo.affects[0].length > 0) {
                                    var areaRelativeTo124: Entity;
                                    areaRelativeTo124 = area.relativeTo;
                                    var cy82: Int;
                                    cy82 = areaRelativeTo124.cy;
                                    var cy83: Float;
                                    cy83 = areaRelativeTo124.cy;
                                    var yr42: Float;
                                    yr42 = areaRelativeTo124.yr;
                                    var value209: Float;
                                    value209 = cy83 + areaRelativeTo124.yr;
                                    var areaRelativeTo125: Entity;
                                    areaRelativeTo125 = area.relativeTo;
                                    value208 = value209 * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                } else {
                                    var areaRelativeTo126: Entity;
                                    areaRelativeTo126 = area.relativeTo;
                                    var cy84: Int;
                                    cy84 = areaRelativeTo126.cy;
                                    var cy85: Float;
                                    cy85 = areaRelativeTo126.cy;
                                    var yr43: Float;
                                    yr43 = areaRelativeTo126.yr;
                                    var value210: Float;
                                    value210 = cy85 + areaRelativeTo126.yr;
                                    var hei22: Float;
                                    hei22 = areaRelativeTo126.hei;
                                    value208 = value210 * 24.0 - areaRelativeTo126.hei * 0.5 + area.y;
                                }
                            }
                            var fCy13: Int;
                            fCy13 = f.cy;
                            var fCy14: Float;
                            fCy14 = f.cy;
                            var fYr7: Float;
                            fYr7 = f.yr;
                            var value211: Float;
                            value211 = (fCy14 + f.yr) * 24.0;
                            var fHei11: Float;
                            fHei11 = f.hei;
                            var value212: Float;
                            value212 = value211 - f.hei * 0.5;
                            var areaHeiPx12: Float;
                            areaHeiPx12 = area.heiPx;
                            var value213: Float;
                            value213 = value208 + area.heiPx * 0.5;
                            var fRadius10: Float;
                            fRadius10 = f.radius;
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
        atk.setTag(2, this.owner.cd.fastCheck.exists(1453326336 | (this.item.permanentId & 2097151)));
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
