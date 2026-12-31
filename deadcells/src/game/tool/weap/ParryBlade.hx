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
        var var32: Float = ownerDir * propsBump;
        if (owner2.life > 0 && !owner2.destroyed) {
            var var35: Int = (var32 > 0.0 ? 1 : -1);
            var var43: Float = 0.5 + (owner2.dx + owner2.bdx + (var32 < 0.0 ? -var32 : var32)) * 5.0;
            var var45: Float;
            if (owner2.get_pf() == null) {
                var45 = 0.0;
            } else {
                var var49: Float;
                var49 = owner2.cx + owner2.xr;
                var var51: Int;
                if (var35 == -1) {
                    var51 = owner2.get_pf().left;
                } else {
                    var pf: Platform;
                    pf = owner2.get_pf();
                    var51 = pf.left + pf.wid - 1 + 1;
                }
                var var58: Float;
                var58 = var49 - var51;
                var45 = (var58 < 0.0 ? -var58 : var58);
            }
            if (var43 < var45) {
                (cast owner2 : Entity).bump(var32, 0.0, true);
            }
        }
        this.owner._level.viewport.bumpDir(this.owner.dir, this.itemInf.props.bump);
        var anyHit: Bool = false;
        var owner3: en.Hero = this.owner;
        var e: tool.Team.TeamIterator;
        if (owner3._team == null) {
            e = null;
        } else {
            var var67: tool.Team = owner3._team;
            e = var67.opponentsIterator.reset(var67);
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
                var var45: Bool;
                if (e.life > 0 && !e.destroyed) {
                    if (e.useRectHitbox) {
                        if (area.isCircle) {
                            var var18: Float;
                            if (area.relativeTo == null) {
                                var18 = area.x;
                            } else {
                                var areaRelativeTo2: Entity;
                                areaRelativeTo2 = area.relativeTo;
                                var cx2: Int;
                                cx2 = areaRelativeTo2.cx;
                                var cx3: Float;
                                cx3 = areaRelativeTo2.cx;
                                var xr2: Float;
                                xr2 = areaRelativeTo2.xr;
                                var var54: Float;
                                var54 = (cx3 + areaRelativeTo2.xr) * 24.0;
                                var areaRelativeTo: Entity;
                                areaRelativeTo = area.relativeTo;
                                var18 = var54 + area.x * area.relativeTo.dir;
                            }
                            var eCx: Int;
                            eCx = e.cx;
                            var eCx2: Float;
                            eCx2 = e.cx;
                            var eXr: Float;
                            eXr = e.xr;
                            var var63: Float;
                            var63 = (eCx2 + e.xr) * 24.0;
                            var eRadius: Float;
                            eRadius = e.radius;
                            var var65: Float;
                            var65 = var63 - e.radius;
                            var areaWidPx: Float;
                            areaWidPx = area.widPx;
                            var var23: Bool;
                            if (var18 >= var65 - area.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                var var76: Float;
                                if (area.relativeTo == null) {
                                    var76 = area.x;
                                } else {
                                    var areaRelativeTo3: Entity;
                                    areaRelativeTo3 = area.relativeTo;
                                    var cx4: Int;
                                    cx4 = areaRelativeTo3.cx;
                                    var cx5: Float;
                                    cx5 = areaRelativeTo3.cx;
                                    var xr3: Float;
                                    xr3 = areaRelativeTo3.xr;
                                    var var83: Float;
                                    var83 = (cx5 + areaRelativeTo3.xr) * 24.0;
                                    var areaRelativeTo4: Entity;
                                    areaRelativeTo4 = area.relativeTo;
                                    var76 = var83 + area.x * area.relativeTo.dir;
                                }
                                var eCx3: Int;
                                eCx3 = e.cx;
                                var eCx4: Float;
                                eCx4 = e.cx;
                                var eXr2: Float;
                                eXr2 = e.xr;
                                var var94: Float;
                                var94 = (eCx4 + e.xr) * 24.0;
                                var eRadius2: Float;
                                eRadius2 = e.radius;
                                var var96: Float;
                                var96 = var94 + e.radius;
                                var areaWidPx2: Float;
                                areaWidPx2 = area.widPx;
                                var23 = var76 < var96 + area.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                var23 = false;
                            }
                            var var25: Bool;
                            if (var23) {
                                var var107: Float;
                                if (area.relativeTo == null) {
                                    var107 = area.y;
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
                                        var var122: Float;
                                        var122 = (cy3 + areaRelativeTo6.yr) * 24.0;
                                        var areaRelativeTo7: Entity;
                                        areaRelativeTo7 = area.relativeTo;
                                        var107 = var122 - area.relativeTo.hei * 0.5 + area.y;
                                    } else {
                                        var areaRelativeTo8: Entity;
                                        areaRelativeTo8 = area.relativeTo;
                                        var cy4: Int;
                                        cy4 = areaRelativeTo8.cy;
                                        var cy5: Float;
                                        cy5 = areaRelativeTo8.cy;
                                        var yr3: Float;
                                        yr3 = areaRelativeTo8.yr;
                                        var var135: Float;
                                        var135 = (cy5 + areaRelativeTo8.yr) * 24.0;
                                        var hei2: Float;
                                        hei2 = areaRelativeTo8.hei;
                                        var107 = var135 - areaRelativeTo8.hei * 0.5 + area.y;
                                    }
                                }
                                var eCy: Int;
                                eCy = e.cy;
                                var eCy2: Float;
                                eCy2 = e.cy;
                                var eYr: Float;
                                eYr = e.yr;
                                var var146: Float;
                                var146 = (eCy2 + e.yr) * 24.0;
                                var eHei: Float;
                                eHei = e.hei;
                                var var150: Float;
                                var150 = var146 - e.hei * 0.5;
                                var eHei2: Float;
                                eHei2 = e.hei;
                                var var154: Float;
                                var154 = var150 - e.hei * 0.5;
                                var areaWidPx3: Float;
                                areaWidPx3 = area.widPx;
                                var25 = var107 >= var154 - area.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                var25 = false;
                            }
                            if (var25) {
                                var var166: Float;
                                if (area.relativeTo == null) {
                                    var166 = area.y;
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
                                        var var182: Float;
                                        var182 = (cy7 + areaRelativeTo10.yr) * 24.0;
                                        var areaRelativeTo11: Entity;
                                        areaRelativeTo11 = area.relativeTo;
                                        var166 = var182 - area.relativeTo.hei * 0.5 + area.y;
                                    } else {
                                        var areaRelativeTo12: Entity;
                                        areaRelativeTo12 = area.relativeTo;
                                        var cy8: Int;
                                        cy8 = areaRelativeTo12.cy;
                                        var cy9: Float;
                                        cy9 = areaRelativeTo12.cy;
                                        var yr5: Float;
                                        yr5 = areaRelativeTo12.yr;
                                        var var195: Float;
                                        var195 = (cy9 + areaRelativeTo12.yr) * 24.0;
                                        var hei3: Float;
                                        hei3 = areaRelativeTo12.hei;
                                        var166 = var195 - areaRelativeTo12.hei * 0.5 + area.y;
                                    }
                                }
                                var eCy3: Int;
                                eCy3 = e.cy;
                                var eCy4: Float;
                                eCy4 = e.cy;
                                var eYr2: Float;
                                eYr2 = e.yr;
                                var var206: Float;
                                var206 = (eCy4 + e.yr) * 24.0;
                                var eHei3: Float;
                                eHei3 = e.hei;
                                var var210: Float;
                                var210 = var206 - e.hei * 0.5;
                                var eHei4: Float;
                                eHei4 = e.hei;
                                var var214: Float;
                                var214 = var210 + e.hei * 0.5;
                                var areaWidPx4: Float;
                                areaWidPx4 = area.widPx;
                                var45 = var166 < var214 + area.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                var45 = false;
                            }
                        } else {
                            var var228: Float;
                            if (area.relativeTo == null) {
                                var228 = area.x;
                            } else {
                                var areaRelativeTo13: Entity;
                                areaRelativeTo13 = area.relativeTo;
                                var cx6: Int;
                                cx6 = areaRelativeTo13.cx;
                                var cx7: Float;
                                cx7 = areaRelativeTo13.cx;
                                var xr4: Float;
                                xr4 = areaRelativeTo13.xr;
                                var var235: Float;
                                var235 = (cx7 + areaRelativeTo13.xr) * 24.0;
                                var areaRelativeTo14: Entity;
                                areaRelativeTo14 = area.relativeTo;
                                var228 = var235 + area.x * area.relativeTo.dir;
                            }
                            var eCx5: Int;
                            eCx5 = e.cx;
                            var eCx6: Float;
                            eCx6 = e.cx;
                            var eXr3: Float;
                            eXr3 = e.xr;
                            var var246: Float;
                            var246 = (eCx6 + e.xr) * 24.0;
                            var eRadius3: Float;
                            eRadius3 = e.radius;
                            var var248: Float;
                            var248 = var246 - e.radius;
                            var areaWidPx5: Float;
                            areaWidPx5 = area.widPx;
                            var var279: Bool;
                            if (var228 >= var248 - area.widPx * 0.5) {
                                var var254: Float;
                                if (area.relativeTo == null) {
                                    var254 = area.x;
                                } else {
                                    var areaRelativeTo15: Entity;
                                    areaRelativeTo15 = area.relativeTo;
                                    var cx8: Int;
                                    cx8 = areaRelativeTo15.cx;
                                    var cx9: Float;
                                    cx9 = areaRelativeTo15.cx;
                                    var xr5: Float;
                                    xr5 = areaRelativeTo15.xr;
                                    var var261: Float;
                                    var261 = (cx9 + areaRelativeTo15.xr) * 24.0;
                                    var areaRelativeTo16: Entity;
                                    areaRelativeTo16 = area.relativeTo;
                                    var254 = var261 + area.x * area.relativeTo.dir;
                                }
                                var eCx7: Int;
                                eCx7 = e.cx;
                                var eCx8: Float;
                                eCx8 = e.cx;
                                var eXr4: Float;
                                eXr4 = e.xr;
                                var var272: Float;
                                var272 = (eCx8 + e.xr) * 24.0;
                                var eRadius4: Float;
                                eRadius4 = e.radius;
                                var var274: Float;
                                var274 = var272 + e.radius;
                                var areaWidPx6: Float;
                                areaWidPx6 = area.widPx;
                                var279 = var254 < var274 + area.widPx * 0.5;
                            } else {
                                var279 = false;
                            }
                            var var334: Bool;
                            if (var279) {
                                var var281: Float;
                                if (area.relativeTo == null) {
                                    var281 = area.y;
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
                                        var var297: Float;
                                        var297 = (cy11 + areaRelativeTo18.yr) * 24.0;
                                        var areaRelativeTo19: Entity;
                                        areaRelativeTo19 = area.relativeTo;
                                        var281 = var297 - area.relativeTo.hei * 0.5 + area.y;
                                    } else {
                                        var areaRelativeTo20: Entity;
                                        areaRelativeTo20 = area.relativeTo;
                                        var cy12: Int;
                                        cy12 = areaRelativeTo20.cy;
                                        var cy13: Float;
                                        cy13 = areaRelativeTo20.cy;
                                        var yr7: Float;
                                        yr7 = areaRelativeTo20.yr;
                                        var var310: Float;
                                        var310 = (cy13 + areaRelativeTo20.yr) * 24.0;
                                        var hei4: Float;
                                        hei4 = areaRelativeTo20.hei;
                                        var281 = var310 - areaRelativeTo20.hei * 0.5 + area.y;
                                    }
                                }
                                var eCy5: Int;
                                eCy5 = e.cy;
                                var eCy6: Float;
                                eCy6 = e.cy;
                                var eYr3: Float;
                                eYr3 = e.yr;
                                var var321: Float;
                                var321 = (eCy6 + e.yr) * 24.0;
                                var eHei5: Float;
                                eHei5 = e.hei;
                                var var325: Float;
                                var325 = var321 - e.hei * 0.5;
                                var eHei6: Float;
                                eHei6 = e.hei;
                                var var329: Float;
                                var329 = var325 - e.hei * 0.5;
                                var areaHeiPx: Float;
                                areaHeiPx = area.heiPx;
                                var334 = var281 >= var329 - area.heiPx * 0.5;
                            } else {
                                var334 = false;
                            }
                            if (var334) {
                                var var336: Float;
                                if (area.relativeTo == null) {
                                    var336 = area.y;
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
                                        var var352: Float;
                                        var352 = (cy15 + areaRelativeTo22.yr) * 24.0;
                                        var areaRelativeTo23: Entity;
                                        areaRelativeTo23 = area.relativeTo;
                                        var336 = var352 - area.relativeTo.hei * 0.5 + area.y;
                                    } else {
                                        var areaRelativeTo24: Entity;
                                        areaRelativeTo24 = area.relativeTo;
                                        var cy16: Int;
                                        cy16 = areaRelativeTo24.cy;
                                        var cy17: Float;
                                        cy17 = areaRelativeTo24.cy;
                                        var yr9: Float;
                                        yr9 = areaRelativeTo24.yr;
                                        var var365: Float;
                                        var365 = (cy17 + areaRelativeTo24.yr) * 24.0;
                                        var hei5: Float;
                                        hei5 = areaRelativeTo24.hei;
                                        var336 = var365 - areaRelativeTo24.hei * 0.5 + area.y;
                                    }
                                }
                                var eCy7: Int;
                                eCy7 = e.cy;
                                var eCy8: Float;
                                eCy8 = e.cy;
                                var eYr4: Float;
                                eYr4 = e.yr;
                                var var376: Float;
                                var376 = (eCy8 + e.yr) * 24.0;
                                var eHei7: Float;
                                eHei7 = e.hei;
                                var var380: Float;
                                var380 = var376 - e.hei * 0.5;
                                var eHei8: Float;
                                eHei8 = e.hei;
                                var var384: Float;
                                var384 = var380 + e.hei * 0.5;
                                var areaHeiPx2: Float;
                                areaHeiPx2 = area.heiPx;
                                var45 = var336 < var384 + area.heiPx * 0.5;
                            } else {
                                var45 = false;
                            }
                        }
                    } else {
                        if (area.isCircle) {
                            var var17: Float;
                            if (area.relativeTo == null) {
                                var17 = area.x;
                            } else {
                                var areaRelativeTo25: Entity;
                                areaRelativeTo25 = area.relativeTo;
                                var cx10: Int;
                                cx10 = areaRelativeTo25.cx;
                                var cx11: Float;
                                cx11 = areaRelativeTo25.cx;
                                var xr6: Float;
                                xr6 = areaRelativeTo25.xr;
                                var var398: Float;
                                var398 = cx11 + areaRelativeTo25.xr;
                                var areaRelativeTo26: Entity;
                                areaRelativeTo26 = area.relativeTo;
                                var17 = var398 * 24.0 + area.x * area.relativeTo.dir;
                            }
                            var var409: Float;
                            if (area.relativeTo == null) {
                                var409 = area.y;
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
                                    var var423: Float;
                                    var423 = cy19 + areaRelativeTo28.yr;
                                    var areaRelativeTo29: Entity;
                                    areaRelativeTo29 = area.relativeTo;
                                    var409 = var423 * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                } else {
                                    var areaRelativeTo30: Entity;
                                    areaRelativeTo30 = area.relativeTo;
                                    var cy20: Int;
                                    cy20 = areaRelativeTo30.cy;
                                    var cy21: Float;
                                    cy21 = areaRelativeTo30.cy;
                                    var yr11: Float;
                                    yr11 = areaRelativeTo30.yr;
                                    var var437: Float;
                                    var437 = cy21 + areaRelativeTo30.yr;
                                    var hei6: Float;
                                    hei6 = areaRelativeTo30.hei;
                                    var409 = var437 * 24.0 - areaRelativeTo30.hei * 0.5 + area.y;
                                }
                            }
                            var eCx9: Int;
                            eCx9 = e.cx;
                            var eCx10: Float;
                            eCx10 = e.cx;
                            var eXr5: Float;
                            eXr5 = e.xr;
                            var var451: Float;
                            var451 = (eCx10 + e.xr) * 24.0;
                            var eCy9: Int;
                            eCy9 = e.cy;
                            var eCy10: Float;
                            eCy10 = e.cy;
                            var eYr5: Float;
                            eYr5 = e.yr;
                            var var457: Float;
                            var457 = (eCy10 + e.yr) * 24.0;
                            var eHei9: Float;
                            eHei9 = e.hei;
                            var var461: Float;
                            var461 = var457 - e.hei * 0.5;
                            var areaWidPx7: Float;
                            areaWidPx7 = area.widPx;
                            var var474: Float;
                            var474 = area.widPx / 24.0 * 24.0 * 0.5;
                            var eRadius5: Float;
                            eRadius5 = e.radius;
                            var var476: Float;
                            var476 = var474 + e.radius;
                            var areaWidPx8: Float;
                            areaWidPx8 = area.widPx;
                            var var478: Float;
                            var478 = area.widPx / 24.0;
                            var eRadius6: Float;
                            eRadius6 = e.radius;
                            var45 = (var17 - var451) * (var17 - var451) + (var409 - var461) * (var409 - var461) <= var476 * (var478 * 24.0 * 0.5 + e.radius);
                        } else {
                            var var489: Float;
                            if (area.relativeTo == null) {
                                var489 = area.x;
                            } else {
                                var areaRelativeTo31: Entity;
                                areaRelativeTo31 = area.relativeTo;
                                var cx12: Int;
                                cx12 = areaRelativeTo31.cx;
                                var cx13: Float;
                                cx13 = areaRelativeTo31.cx;
                                var xr7: Float;
                                xr7 = areaRelativeTo31.xr;
                                var var494: Float;
                                var494 = cx13 + areaRelativeTo31.xr;
                                var areaRelativeTo32: Entity;
                                areaRelativeTo32 = area.relativeTo;
                                var489 = var494 * 24.0 + area.x * area.relativeTo.dir;
                            }
                            var eCx11: Int;
                            eCx11 = e.cx;
                            var eCx12: Float;
                            eCx12 = e.cx;
                            var eXr6: Float;
                            eXr6 = e.xr;
                            var var508: Float;
                            var508 = (eCx12 + e.xr) * 24.0;
                            var areaWidPx9: Float;
                            areaWidPx9 = area.widPx;
                            var var512: Float;
                            var512 = var489 - area.widPx * 0.5;
                            var eRadius7: Float;
                            eRadius7 = e.radius;
                            var var547: Bool;
                            if (var508 >= var512 - e.radius * 0.75) {
                                var var519: Float;
                                if (area.relativeTo == null) {
                                    var519 = area.x;
                                } else {
                                    var areaRelativeTo33: Entity;
                                    areaRelativeTo33 = area.relativeTo;
                                    var cx14: Int;
                                    cx14 = areaRelativeTo33.cx;
                                    var cx15: Float;
                                    cx15 = areaRelativeTo33.cx;
                                    var xr8: Float;
                                    xr8 = areaRelativeTo33.xr;
                                    var var524: Float;
                                    var524 = cx15 + areaRelativeTo33.xr;
                                    var areaRelativeTo34: Entity;
                                    areaRelativeTo34 = area.relativeTo;
                                    var519 = var524 * 24.0 + area.x * area.relativeTo.dir;
                                }
                                var eCx13: Int;
                                eCx13 = e.cx;
                                var eCx14: Float;
                                eCx14 = e.cx;
                                var eXr7: Float;
                                eXr7 = e.xr;
                                var var536: Float;
                                var536 = eCx14 + e.xr;
                                var areaWidPx10: Float;
                                areaWidPx10 = area.widPx;
                                var var542: Float;
                                var542 = var519 + area.widPx * 0.5;
                                var eRadius8: Float;
                                eRadius8 = e.radius;
                                var547 = var536 * 24.0 < var542 + e.radius * 0.75;
                            } else {
                                var547 = false;
                            }
                            var var605: Bool;
                            if (var547) {
                                var var550: Float;
                                if (area.relativeTo == null) {
                                    var550 = area.y;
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
                                        var var564: Float;
                                        var564 = cy23 + areaRelativeTo36.yr;
                                        var areaRelativeTo37: Entity;
                                        areaRelativeTo37 = area.relativeTo;
                                        var550 = var564 * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                    } else {
                                        var areaRelativeTo38: Entity;
                                        areaRelativeTo38 = area.relativeTo;
                                        var cy24: Int;
                                        cy24 = areaRelativeTo38.cy;
                                        var cy25: Float;
                                        cy25 = areaRelativeTo38.cy;
                                        var yr13: Float;
                                        yr13 = areaRelativeTo38.yr;
                                        var var578: Float;
                                        var578 = cy25 + areaRelativeTo38.yr;
                                        var hei7: Float;
                                        hei7 = areaRelativeTo38.hei;
                                        var550 = var578 * 24.0 - areaRelativeTo38.hei * 0.5 + area.y;
                                    }
                                }
                                var eCy11: Int;
                                eCy11 = e.cy;
                                var eCy12: Float;
                                eCy12 = e.cy;
                                var eYr6: Float;
                                eYr6 = e.yr;
                                var var592: Float;
                                var592 = (eCy12 + e.yr) * 24.0;
                                var eHei10: Float;
                                eHei10 = e.hei;
                                var var596: Float;
                                var596 = var592 - e.hei * 0.5;
                                var areaHeiPx3: Float;
                                areaHeiPx3 = area.heiPx;
                                var var600: Float;
                                var600 = var550 - area.heiPx * 0.5;
                                var eRadius9: Float;
                                eRadius9 = e.radius;
                                var605 = var596 >= var600 - e.radius * 0.75;
                            } else {
                                var605 = false;
                            }
                            if (var605) {
                                var var608: Float;
                                if (area.relativeTo == null) {
                                    var608 = area.y;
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
                                        var var622: Float;
                                        var622 = cy27 + areaRelativeTo40.yr;
                                        var areaRelativeTo41: Entity;
                                        areaRelativeTo41 = area.relativeTo;
                                        var608 = var622 * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                    } else {
                                        var areaRelativeTo42: Entity;
                                        areaRelativeTo42 = area.relativeTo;
                                        var cy28: Int;
                                        cy28 = areaRelativeTo42.cy;
                                        var cy29: Float;
                                        cy29 = areaRelativeTo42.cy;
                                        var yr15: Float;
                                        yr15 = areaRelativeTo42.yr;
                                        var var636: Float;
                                        var636 = cy29 + areaRelativeTo42.yr;
                                        var hei8: Float;
                                        hei8 = areaRelativeTo42.hei;
                                        var608 = var636 * 24.0 - areaRelativeTo42.hei * 0.5 + area.y;
                                    }
                                }
                                var eCy13: Int;
                                eCy13 = e.cy;
                                var eCy14: Float;
                                eCy14 = e.cy;
                                var eYr7: Float;
                                eYr7 = e.yr;
                                var var650: Float;
                                var650 = (eCy14 + e.yr) * 24.0;
                                var eHei11: Float;
                                eHei11 = e.hei;
                                var var654: Float;
                                var654 = var650 - e.hei * 0.5;
                                var areaHeiPx4: Float;
                                areaHeiPx4 = area.heiPx;
                                var var658: Float;
                                var658 = var608 + area.heiPx * 0.5;
                                var eRadius10: Float;
                                eRadius10 = e.radius;
                                var45 = var654 < var658 + e.radius * 0.75;
                            } else {
                                var45 = false;
                            }
                        }
                    }
                } else {
                    var45 = false;
                }
                var var682: Bool;
                if (var45) {
                    var item2: tool.InventItem;
                    item2 = this.item;
                    var itemKind: tool.InventItemKind;
                    itemKind = this.item.kind;
                    var var31: String;
                    switch (itemKind) {
                        case Weapon(enumParam1987):
                            var31 = enumParam1987;
                        case Active(enumParam1988):
                            var31 = enumParam1988;
                        case Talisman(enumParam1989):
                            var31 = enumParam1989;
                        case BagItem(enumParam1990):
                            var31 = enumParam1990;
                        case __D_Passive:
                            var31 = null;
                        case Consumable(enumParam1991):
                            var31 = enumParam1991;
                        case PreciousLoot(enumParam1992):
                            var31 = enumParam1992;
                        case Meta(enumParam1993):
                            var31 = enumParam1993;
                        case Perk(enumParam1994):
                            var31 = enumParam1994;
                        case Skin(enumParam1995):
                            var31 = enumParam1995;
                        case Head(enumParam1996):
                            var31 = enumParam1996;
                        case Aspect(enumParam1997):
                            var31 = enumParam1997;
                        case BossRushStatueUnlock(enumParam1998):
                            var31 = enumParam1998;
                    }
                    var682 = var31 == "Shovel" || !this.owner.cd.fastCheck.exists(362807296);
                } else {
                    var682 = false;
                }
                if (var682 && Std.is(e.parent, en.Mob)) {
                    this.activateCrits();
                }
            }
        }
        super.doAreaEffect(area);
        for (b in (cast pr.Level.inlineL41(this.owner._level.entitiesByClass, 1428) : Array<en.Bullet>)) {
            var var701: Bool;
            if (!b.noCounterBullet) {
                if (b.life > 0 && !b.destroyed) {
                    if (b.useRectHitbox) {
                        if (area.isCircle) {
                            var var705: Float;
                            if (area.relativeTo == null) {
                                var705 = area.x;
                            } else {
                                var areaRelativeTo43: Entity;
                                areaRelativeTo43 = area.relativeTo;
                                var cx16: Int;
                                cx16 = areaRelativeTo43.cx;
                                var cx17: Float;
                                cx17 = areaRelativeTo43.cx;
                                var xr9: Float;
                                xr9 = areaRelativeTo43.xr;
                                var var712: Float;
                                var712 = (cx17 + areaRelativeTo43.xr) * 24.0;
                                var areaRelativeTo44: Entity;
                                areaRelativeTo44 = area.relativeTo;
                                var705 = var712 + area.x * area.relativeTo.dir;
                            }
                            var bCx: Int;
                            bCx = b.cx;
                            var bCx2: Float;
                            bCx2 = b.cx;
                            var bXr: Float;
                            bXr = b.xr;
                            var var723: Float;
                            var723 = (bCx2 + b.xr) * 24.0;
                            var bRadius: Float;
                            bRadius = b.radius;
                            var var725: Float;
                            var725 = var723 - b.radius;
                            var areaWidPx11: Float;
                            areaWidPx11 = area.widPx;
                            var var768: Bool;
                            if (var705 >= var725 - area.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                var var737: Float;
                                if (area.relativeTo == null) {
                                    var737 = area.x;
                                } else {
                                    var areaRelativeTo45: Entity;
                                    areaRelativeTo45 = area.relativeTo;
                                    var cx18: Int;
                                    cx18 = areaRelativeTo45.cx;
                                    var cx19: Float;
                                    cx19 = areaRelativeTo45.cx;
                                    var xr10: Float;
                                    xr10 = areaRelativeTo45.xr;
                                    var var744: Float;
                                    var744 = (cx19 + areaRelativeTo45.xr) * 24.0;
                                    var areaRelativeTo46: Entity;
                                    areaRelativeTo46 = area.relativeTo;
                                    var737 = var744 + area.x * area.relativeTo.dir;
                                }
                                var bCx3: Int;
                                bCx3 = b.cx;
                                var bCx4: Float;
                                bCx4 = b.cx;
                                var bXr2: Float;
                                bXr2 = b.xr;
                                var var755: Float;
                                var755 = (bCx4 + b.xr) * 24.0;
                                var bRadius2: Float;
                                bRadius2 = b.radius;
                                var var757: Float;
                                var757 = var755 + b.radius;
                                var areaWidPx12: Float;
                                areaWidPx12 = area.widPx;
                                var768 = var737 < var757 + area.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                var768 = false;
                            }
                            var var829: Bool;
                            if (var768) {
                                var var770: Float;
                                if (area.relativeTo == null) {
                                    var770 = area.y;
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
                                        var var786: Float;
                                        var786 = (cy31 + areaRelativeTo48.yr) * 24.0;
                                        var areaRelativeTo49: Entity;
                                        areaRelativeTo49 = area.relativeTo;
                                        var770 = var786 - area.relativeTo.hei * 0.5 + area.y;
                                    } else {
                                        var areaRelativeTo50: Entity;
                                        areaRelativeTo50 = area.relativeTo;
                                        var cy32: Int;
                                        cy32 = areaRelativeTo50.cy;
                                        var cy33: Float;
                                        cy33 = areaRelativeTo50.cy;
                                        var yr17: Float;
                                        yr17 = areaRelativeTo50.yr;
                                        var var799: Float;
                                        var799 = (cy33 + areaRelativeTo50.yr) * 24.0;
                                        var hei9: Float;
                                        hei9 = areaRelativeTo50.hei;
                                        var770 = var799 - areaRelativeTo50.hei * 0.5 + area.y;
                                    }
                                }
                                var bCy: Int;
                                bCy = b.cy;
                                var bCy2: Float;
                                bCy2 = b.cy;
                                var bYr: Float;
                                bYr = b.yr;
                                var var810: Float;
                                var810 = (bCy2 + b.yr) * 24.0;
                                var bHei: Float;
                                bHei = b.hei;
                                var var814: Float;
                                var814 = var810 - b.hei * 0.5;
                                var bHei2: Float;
                                bHei2 = b.hei;
                                var var818: Float;
                                var818 = var814 - b.hei * 0.5;
                                var areaWidPx13: Float;
                                areaWidPx13 = area.widPx;
                                var829 = var770 >= var818 - area.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                var829 = false;
                            }
                            if (var829) {
                                var var831: Float;
                                if (area.relativeTo == null) {
                                    var831 = area.y;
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
                                        var var847: Float;
                                        var847 = (cy35 + areaRelativeTo52.yr) * 24.0;
                                        var areaRelativeTo53: Entity;
                                        areaRelativeTo53 = area.relativeTo;
                                        var831 = var847 - area.relativeTo.hei * 0.5 + area.y;
                                    } else {
                                        var areaRelativeTo54: Entity;
                                        areaRelativeTo54 = area.relativeTo;
                                        var cy36: Int;
                                        cy36 = areaRelativeTo54.cy;
                                        var cy37: Float;
                                        cy37 = areaRelativeTo54.cy;
                                        var yr19: Float;
                                        yr19 = areaRelativeTo54.yr;
                                        var var860: Float;
                                        var860 = (cy37 + areaRelativeTo54.yr) * 24.0;
                                        var hei10: Float;
                                        hei10 = areaRelativeTo54.hei;
                                        var831 = var860 - areaRelativeTo54.hei * 0.5 + area.y;
                                    }
                                }
                                var bCy3: Int;
                                bCy3 = b.cy;
                                var bCy4: Float;
                                bCy4 = b.cy;
                                var bYr2: Float;
                                bYr2 = b.yr;
                                var var871: Float;
                                var871 = (bCy4 + b.yr) * 24.0;
                                var bHei3: Float;
                                bHei3 = b.hei;
                                var var875: Float;
                                var875 = var871 - b.hei * 0.5;
                                var bHei4: Float;
                                bHei4 = b.hei;
                                var var879: Float;
                                var879 = var875 + b.hei * 0.5;
                                var areaWidPx14: Float;
                                areaWidPx14 = area.widPx;
                                var701 = var831 < var879 + area.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                var701 = false;
                            }
                        } else {
                            var var893: Float;
                            if (area.relativeTo == null) {
                                var893 = area.x;
                            } else {
                                var areaRelativeTo55: Entity;
                                areaRelativeTo55 = area.relativeTo;
                                var cx20: Int;
                                cx20 = areaRelativeTo55.cx;
                                var cx21: Float;
                                cx21 = areaRelativeTo55.cx;
                                var xr11: Float;
                                xr11 = areaRelativeTo55.xr;
                                var var900: Float;
                                var900 = (cx21 + areaRelativeTo55.xr) * 24.0;
                                var areaRelativeTo56: Entity;
                                areaRelativeTo56 = area.relativeTo;
                                var893 = var900 + area.x * area.relativeTo.dir;
                            }
                            var bCx5: Int;
                            bCx5 = b.cx;
                            var bCx6: Float;
                            bCx6 = b.cx;
                            var bXr3: Float;
                            bXr3 = b.xr;
                            var var911: Float;
                            var911 = (bCx6 + b.xr) * 24.0;
                            var bRadius3: Float;
                            bRadius3 = b.radius;
                            var var913: Float;
                            var913 = var911 - b.radius;
                            var areaWidPx15: Float;
                            areaWidPx15 = area.widPx;
                            var var944: Bool;
                            if (var893 >= var913 - area.widPx * 0.5) {
                                var var919: Float;
                                if (area.relativeTo == null) {
                                    var919 = area.x;
                                } else {
                                    var areaRelativeTo57: Entity;
                                    areaRelativeTo57 = area.relativeTo;
                                    var cx22: Int;
                                    cx22 = areaRelativeTo57.cx;
                                    var cx23: Float;
                                    cx23 = areaRelativeTo57.cx;
                                    var xr12: Float;
                                    xr12 = areaRelativeTo57.xr;
                                    var var926: Float;
                                    var926 = (cx23 + areaRelativeTo57.xr) * 24.0;
                                    var areaRelativeTo58: Entity;
                                    areaRelativeTo58 = area.relativeTo;
                                    var919 = var926 + area.x * area.relativeTo.dir;
                                }
                                var bCx7: Int;
                                bCx7 = b.cx;
                                var bCx8: Float;
                                bCx8 = b.cx;
                                var bXr4: Float;
                                bXr4 = b.xr;
                                var var937: Float;
                                var937 = (bCx8 + b.xr) * 24.0;
                                var bRadius4: Float;
                                bRadius4 = b.radius;
                                var var939: Float;
                                var939 = var937 + b.radius;
                                var areaWidPx16: Float;
                                areaWidPx16 = area.widPx;
                                var944 = var919 < var939 + area.widPx * 0.5;
                            } else {
                                var944 = false;
                            }
                            var var999: Bool;
                            if (var944) {
                                var var946: Float;
                                if (area.relativeTo == null) {
                                    var946 = area.y;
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
                                        var var962: Float;
                                        var962 = (cy39 + areaRelativeTo60.yr) * 24.0;
                                        var areaRelativeTo61: Entity;
                                        areaRelativeTo61 = area.relativeTo;
                                        var946 = var962 - area.relativeTo.hei * 0.5 + area.y;
                                    } else {
                                        var areaRelativeTo62: Entity;
                                        areaRelativeTo62 = area.relativeTo;
                                        var cy40: Int;
                                        cy40 = areaRelativeTo62.cy;
                                        var cy41: Float;
                                        cy41 = areaRelativeTo62.cy;
                                        var yr21: Float;
                                        yr21 = areaRelativeTo62.yr;
                                        var var975: Float;
                                        var975 = (cy41 + areaRelativeTo62.yr) * 24.0;
                                        var hei11: Float;
                                        hei11 = areaRelativeTo62.hei;
                                        var946 = var975 - areaRelativeTo62.hei * 0.5 + area.y;
                                    }
                                }
                                var bCy5: Int;
                                bCy5 = b.cy;
                                var bCy6: Float;
                                bCy6 = b.cy;
                                var bYr3: Float;
                                bYr3 = b.yr;
                                var var986: Float;
                                var986 = (bCy6 + b.yr) * 24.0;
                                var bHei5: Float;
                                bHei5 = b.hei;
                                var var990: Float;
                                var990 = var986 - b.hei * 0.5;
                                var bHei6: Float;
                                bHei6 = b.hei;
                                var var994: Float;
                                var994 = var990 - b.hei * 0.5;
                                var areaHeiPx5: Float;
                                areaHeiPx5 = area.heiPx;
                                var999 = var946 >= var994 - area.heiPx * 0.5;
                            } else {
                                var999 = false;
                            }
                            if (var999) {
                                var var1001: Float;
                                if (area.relativeTo == null) {
                                    var1001 = area.y;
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
                                        var var1017: Float;
                                        var1017 = (cy43 + areaRelativeTo64.yr) * 24.0;
                                        var areaRelativeTo65: Entity;
                                        areaRelativeTo65 = area.relativeTo;
                                        var1001 = var1017 - area.relativeTo.hei * 0.5 + area.y;
                                    } else {
                                        var areaRelativeTo66: Entity;
                                        areaRelativeTo66 = area.relativeTo;
                                        var cy44: Int;
                                        cy44 = areaRelativeTo66.cy;
                                        var cy45: Float;
                                        cy45 = areaRelativeTo66.cy;
                                        var yr23: Float;
                                        yr23 = areaRelativeTo66.yr;
                                        var var1030: Float;
                                        var1030 = (cy45 + areaRelativeTo66.yr) * 24.0;
                                        var hei12: Float;
                                        hei12 = areaRelativeTo66.hei;
                                        var1001 = var1030 - areaRelativeTo66.hei * 0.5 + area.y;
                                    }
                                }
                                var bCy7: Int;
                                bCy7 = b.cy;
                                var bCy8: Float;
                                bCy8 = b.cy;
                                var bYr4: Float;
                                bYr4 = b.yr;
                                var var1041: Float;
                                var1041 = (bCy8 + b.yr) * 24.0;
                                var bHei7: Float;
                                bHei7 = b.hei;
                                var var1045: Float;
                                var1045 = var1041 - b.hei * 0.5;
                                var bHei8: Float;
                                bHei8 = b.hei;
                                var var1049: Float;
                                var1049 = var1045 + b.hei * 0.5;
                                var areaHeiPx6: Float;
                                areaHeiPx6 = area.heiPx;
                                var701 = var1001 < var1049 + area.heiPx * 0.5;
                            } else {
                                var701 = false;
                            }
                        }
                    } else {
                        if (area.isCircle) {
                            var var1059: Float;
                            if (area.relativeTo == null) {
                                var1059 = area.x;
                            } else {
                                var areaRelativeTo67: Entity;
                                areaRelativeTo67 = area.relativeTo;
                                var cx24: Int;
                                cx24 = areaRelativeTo67.cx;
                                var cx25: Float;
                                cx25 = areaRelativeTo67.cx;
                                var xr13: Float;
                                xr13 = areaRelativeTo67.xr;
                                var var1064: Float;
                                var1064 = cx25 + areaRelativeTo67.xr;
                                var areaRelativeTo68: Entity;
                                areaRelativeTo68 = area.relativeTo;
                                var1059 = var1064 * 24.0 + area.x * area.relativeTo.dir;
                            }
                            var var1075: Float;
                            if (area.relativeTo == null) {
                                var1075 = area.y;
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
                                    var var1089: Float;
                                    var1089 = cy47 + areaRelativeTo70.yr;
                                    var areaRelativeTo71: Entity;
                                    areaRelativeTo71 = area.relativeTo;
                                    var1075 = var1089 * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                } else {
                                    var areaRelativeTo72: Entity;
                                    areaRelativeTo72 = area.relativeTo;
                                    var cy48: Int;
                                    cy48 = areaRelativeTo72.cy;
                                    var cy49: Float;
                                    cy49 = areaRelativeTo72.cy;
                                    var yr25: Float;
                                    yr25 = areaRelativeTo72.yr;
                                    var var1103: Float;
                                    var1103 = cy49 + areaRelativeTo72.yr;
                                    var hei13: Float;
                                    hei13 = areaRelativeTo72.hei;
                                    var1075 = var1103 * 24.0 - areaRelativeTo72.hei * 0.5 + area.y;
                                }
                            }
                            var bCx9: Int;
                            bCx9 = b.cx;
                            var bCx10: Float;
                            bCx10 = b.cx;
                            var bXr5: Float;
                            bXr5 = b.xr;
                            var var1117: Float;
                            var1117 = (bCx10 + b.xr) * 24.0;
                            var bCy9: Int;
                            bCy9 = b.cy;
                            var bCy10: Float;
                            bCy10 = b.cy;
                            var bYr5: Float;
                            bYr5 = b.yr;
                            var var1123: Float;
                            var1123 = (bCy10 + b.yr) * 24.0;
                            var bHei9: Float;
                            bHei9 = b.hei;
                            var var1127: Float;
                            var1127 = var1123 - b.hei * 0.5;
                            var areaWidPx17: Float;
                            areaWidPx17 = area.widPx;
                            var var1141: Float;
                            var1141 = area.widPx / 24.0 * 24.0 * 0.5;
                            var bRadius5: Float;
                            bRadius5 = b.radius;
                            var var1143: Float;
                            var1143 = var1141 + b.radius;
                            var areaWidPx18: Float;
                            areaWidPx18 = area.widPx;
                            var var1146: Float;
                            var1146 = area.widPx / 24.0;
                            var bRadius6: Float;
                            bRadius6 = b.radius;
                            var701 = (var1059 - var1117) * (var1059 - var1117) + (var1075 - var1127) * (var1075 - var1127) <= var1143 * (var1146 * 24.0 * 0.5 + b.radius);
                        } else {
                            var var1157: Float;
                            if (area.relativeTo == null) {
                                var1157 = area.x;
                            } else {
                                var areaRelativeTo73: Entity;
                                areaRelativeTo73 = area.relativeTo;
                                var cx26: Int;
                                cx26 = areaRelativeTo73.cx;
                                var cx27: Float;
                                cx27 = areaRelativeTo73.cx;
                                var xr14: Float;
                                xr14 = areaRelativeTo73.xr;
                                var var1162: Float;
                                var1162 = cx27 + areaRelativeTo73.xr;
                                var areaRelativeTo74: Entity;
                                areaRelativeTo74 = area.relativeTo;
                                var1157 = var1162 * 24.0 + area.x * area.relativeTo.dir;
                            }
                            var bCx11: Int;
                            bCx11 = b.cx;
                            var bCx12: Float;
                            bCx12 = b.cx;
                            var bXr6: Float;
                            bXr6 = b.xr;
                            var var1176: Float;
                            var1176 = (bCx12 + b.xr) * 24.0;
                            var areaWidPx19: Float;
                            areaWidPx19 = area.widPx;
                            var var1180: Float;
                            var1180 = var1157 - area.widPx * 0.5;
                            var bRadius7: Float;
                            bRadius7 = b.radius;
                            var var1215: Bool;
                            if (var1176 >= var1180 - b.radius * 0.75) {
                                var var1187: Float;
                                if (area.relativeTo == null) {
                                    var1187 = area.x;
                                } else {
                                    var areaRelativeTo75: Entity;
                                    areaRelativeTo75 = area.relativeTo;
                                    var cx28: Int;
                                    cx28 = areaRelativeTo75.cx;
                                    var cx29: Float;
                                    cx29 = areaRelativeTo75.cx;
                                    var xr15: Float;
                                    xr15 = areaRelativeTo75.xr;
                                    var var1192: Float;
                                    var1192 = cx29 + areaRelativeTo75.xr;
                                    var areaRelativeTo76: Entity;
                                    areaRelativeTo76 = area.relativeTo;
                                    var1187 = var1192 * 24.0 + area.x * area.relativeTo.dir;
                                }
                                var bCx13: Int;
                                bCx13 = b.cx;
                                var bCx14: Float;
                                bCx14 = b.cx;
                                var bXr7: Float;
                                bXr7 = b.xr;
                                var var1204: Float;
                                var1204 = bCx14 + b.xr;
                                var areaWidPx20: Float;
                                areaWidPx20 = area.widPx;
                                var var1210: Float;
                                var1210 = var1187 + area.widPx * 0.5;
                                var bRadius8: Float;
                                bRadius8 = b.radius;
                                var1215 = var1204 * 24.0 < var1210 + b.radius * 0.75;
                            } else {
                                var1215 = false;
                            }
                            var var1273: Bool;
                            if (var1215) {
                                var var1218: Float;
                                if (area.relativeTo == null) {
                                    var1218 = area.y;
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
                                        var var1232: Float;
                                        var1232 = cy51 + areaRelativeTo78.yr;
                                        var areaRelativeTo79: Entity;
                                        areaRelativeTo79 = area.relativeTo;
                                        var1218 = var1232 * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                    } else {
                                        var areaRelativeTo80: Entity;
                                        areaRelativeTo80 = area.relativeTo;
                                        var cy52: Int;
                                        cy52 = areaRelativeTo80.cy;
                                        var cy53: Float;
                                        cy53 = areaRelativeTo80.cy;
                                        var yr27: Float;
                                        yr27 = areaRelativeTo80.yr;
                                        var var1246: Float;
                                        var1246 = cy53 + areaRelativeTo80.yr;
                                        var hei14: Float;
                                        hei14 = areaRelativeTo80.hei;
                                        var1218 = var1246 * 24.0 - areaRelativeTo80.hei * 0.5 + area.y;
                                    }
                                }
                                var bCy11: Int;
                                bCy11 = b.cy;
                                var bCy12: Float;
                                bCy12 = b.cy;
                                var bYr6: Float;
                                bYr6 = b.yr;
                                var var1260: Float;
                                var1260 = (bCy12 + b.yr) * 24.0;
                                var bHei10: Float;
                                bHei10 = b.hei;
                                var var1264: Float;
                                var1264 = var1260 - b.hei * 0.5;
                                var areaHeiPx7: Float;
                                areaHeiPx7 = area.heiPx;
                                var var1268: Float;
                                var1268 = var1218 - area.heiPx * 0.5;
                                var bRadius9: Float;
                                bRadius9 = b.radius;
                                var1273 = var1264 >= var1268 - b.radius * 0.75;
                            } else {
                                var1273 = false;
                            }
                            if (var1273) {
                                var var1276: Float;
                                if (area.relativeTo == null) {
                                    var1276 = area.y;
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
                                        var var1290: Float;
                                        var1290 = cy55 + areaRelativeTo82.yr;
                                        var areaRelativeTo83: Entity;
                                        areaRelativeTo83 = area.relativeTo;
                                        var1276 = var1290 * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                    } else {
                                        var areaRelativeTo84: Entity;
                                        areaRelativeTo84 = area.relativeTo;
                                        var cy56: Int;
                                        cy56 = areaRelativeTo84.cy;
                                        var cy57: Float;
                                        cy57 = areaRelativeTo84.cy;
                                        var yr29: Float;
                                        yr29 = areaRelativeTo84.yr;
                                        var var1304: Float;
                                        var1304 = cy57 + areaRelativeTo84.yr;
                                        var hei15: Float;
                                        hei15 = areaRelativeTo84.hei;
                                        var1276 = var1304 * 24.0 - areaRelativeTo84.hei * 0.5 + area.y;
                                    }
                                }
                                var bCy13: Int;
                                bCy13 = b.cy;
                                var bCy14: Float;
                                bCy14 = b.cy;
                                var bYr7: Float;
                                bYr7 = b.yr;
                                var var1318: Float;
                                var1318 = (bCy14 + b.yr) * 24.0;
                                var bHei11: Float;
                                bHei11 = b.hei;
                                var var1322: Float;
                                var1322 = var1318 - b.hei * 0.5;
                                var areaHeiPx8: Float;
                                areaHeiPx8 = area.heiPx;
                                var var1326: Float;
                                var1326 = var1276 + area.heiPx * 0.5;
                                var bRadius10: Float;
                                bRadius10 = b.radius;
                                var701 = var1322 < var1326 + b.radius * 0.75;
                            } else {
                                var701 = false;
                            }
                        }
                    }
                } else {
                    var701 = false;
                }
            } else {
                var701 = false;
            }
            if (var701 && this.owner.isOpponent(b)) {
                super.areaCounterBullet(b);
                this.activateCrits();
            }
        }
        for (f in (cast pr.Level.inlineL41(this.owner._level.entitiesByClass, 940) : Array<en.bu.Flail>)) {
            var var1351: Bool;
            if (f.life > 0 && !f.destroyed) {
                if (f.useRectHitbox) {
                    if (area.isCircle) {
                        var var1355: Float;
                        if (area.relativeTo == null) {
                            var1355 = area.x;
                        } else {
                            var areaRelativeTo85: Entity;
                            areaRelativeTo85 = area.relativeTo;
                            var cx30: Int;
                            cx30 = areaRelativeTo85.cx;
                            var cx31: Float;
                            cx31 = areaRelativeTo85.cx;
                            var xr16: Float;
                            xr16 = areaRelativeTo85.xr;
                            var var1362: Float;
                            var1362 = (cx31 + areaRelativeTo85.xr) * 24.0;
                            var areaRelativeTo86: Entity;
                            areaRelativeTo86 = area.relativeTo;
                            var1355 = var1362 + area.x * area.relativeTo.dir;
                        }
                        var fCx: Int;
                        fCx = f.cx;
                        var fCx2: Float;
                        fCx2 = f.cx;
                        var fXr: Float;
                        fXr = f.xr;
                        var var1373: Float;
                        var1373 = (fCx2 + f.xr) * 24.0;
                        var fRadius: Float;
                        fRadius = f.radius;
                        var var1375: Float;
                        var1375 = var1373 - f.radius;
                        var areaWidPx21: Float;
                        areaWidPx21 = area.widPx;
                        var var1418: Bool;
                        if (var1355 >= var1375 - area.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                            var var1387: Float;
                            if (area.relativeTo == null) {
                                var1387 = area.x;
                            } else {
                                var areaRelativeTo87: Entity;
                                areaRelativeTo87 = area.relativeTo;
                                var cx32: Int;
                                cx32 = areaRelativeTo87.cx;
                                var cx33: Float;
                                cx33 = areaRelativeTo87.cx;
                                var xr17: Float;
                                xr17 = areaRelativeTo87.xr;
                                var var1394: Float;
                                var1394 = (cx33 + areaRelativeTo87.xr) * 24.0;
                                var areaRelativeTo88: Entity;
                                areaRelativeTo88 = area.relativeTo;
                                var1387 = var1394 + area.x * area.relativeTo.dir;
                            }
                            var fCx3: Int;
                            fCx3 = f.cx;
                            var fCx4: Float;
                            fCx4 = f.cx;
                            var fXr2: Float;
                            fXr2 = f.xr;
                            var var1405: Float;
                            var1405 = (fCx4 + f.xr) * 24.0;
                            var fRadius2: Float;
                            fRadius2 = f.radius;
                            var var1407: Float;
                            var1407 = var1405 + f.radius;
                            var areaWidPx22: Float;
                            areaWidPx22 = area.widPx;
                            var1418 = var1387 < var1407 + area.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            var1418 = false;
                        }
                        var var1479: Bool;
                        if (var1418) {
                            var var1420: Float;
                            if (area.relativeTo == null) {
                                var1420 = area.y;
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
                                    var var1436: Float;
                                    var1436 = (cy59 + areaRelativeTo90.yr) * 24.0;
                                    var areaRelativeTo91: Entity;
                                    areaRelativeTo91 = area.relativeTo;
                                    var1420 = var1436 - area.relativeTo.hei * 0.5 + area.y;
                                } else {
                                    var areaRelativeTo92: Entity;
                                    areaRelativeTo92 = area.relativeTo;
                                    var cy60: Int;
                                    cy60 = areaRelativeTo92.cy;
                                    var cy61: Float;
                                    cy61 = areaRelativeTo92.cy;
                                    var yr31: Float;
                                    yr31 = areaRelativeTo92.yr;
                                    var var1449: Float;
                                    var1449 = (cy61 + areaRelativeTo92.yr) * 24.0;
                                    var hei16: Float;
                                    hei16 = areaRelativeTo92.hei;
                                    var1420 = var1449 - areaRelativeTo92.hei * 0.5 + area.y;
                                }
                            }
                            var fCy: Int;
                            fCy = f.cy;
                            var fCy2: Float;
                            fCy2 = f.cy;
                            var fYr: Float;
                            fYr = f.yr;
                            var var1460: Float;
                            var1460 = (fCy2 + f.yr) * 24.0;
                            var fHei: Float;
                            fHei = f.hei;
                            var var1464: Float;
                            var1464 = var1460 - f.hei * 0.5;
                            var fHei2: Float;
                            fHei2 = f.hei;
                            var var1468: Float;
                            var1468 = var1464 - f.hei * 0.5;
                            var areaWidPx23: Float;
                            areaWidPx23 = area.widPx;
                            var1479 = var1420 >= var1468 - area.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            var1479 = false;
                        }
                        if (var1479) {
                            var var1481: Float;
                            if (area.relativeTo == null) {
                                var1481 = area.y;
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
                                    var var1497: Float;
                                    var1497 = (cy63 + areaRelativeTo94.yr) * 24.0;
                                    var areaRelativeTo95: Entity;
                                    areaRelativeTo95 = area.relativeTo;
                                    var1481 = var1497 - area.relativeTo.hei * 0.5 + area.y;
                                } else {
                                    var areaRelativeTo96: Entity;
                                    areaRelativeTo96 = area.relativeTo;
                                    var cy64: Int;
                                    cy64 = areaRelativeTo96.cy;
                                    var cy65: Float;
                                    cy65 = areaRelativeTo96.cy;
                                    var yr33: Float;
                                    yr33 = areaRelativeTo96.yr;
                                    var var1510: Float;
                                    var1510 = (cy65 + areaRelativeTo96.yr) * 24.0;
                                    var hei17: Float;
                                    hei17 = areaRelativeTo96.hei;
                                    var1481 = var1510 - areaRelativeTo96.hei * 0.5 + area.y;
                                }
                            }
                            var fCy3: Int;
                            fCy3 = f.cy;
                            var fCy4: Float;
                            fCy4 = f.cy;
                            var fYr2: Float;
                            fYr2 = f.yr;
                            var var1521: Float;
                            var1521 = (fCy4 + f.yr) * 24.0;
                            var fHei3: Float;
                            fHei3 = f.hei;
                            var var1525: Float;
                            var1525 = var1521 - f.hei * 0.5;
                            var fHei4: Float;
                            fHei4 = f.hei;
                            var var1529: Float;
                            var1529 = var1525 + f.hei * 0.5;
                            var areaWidPx24: Float;
                            areaWidPx24 = area.widPx;
                            var1351 = var1481 < var1529 + area.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            var1351 = false;
                        }
                    } else {
                        var var1543: Float;
                        if (area.relativeTo == null) {
                            var1543 = area.x;
                        } else {
                            var areaRelativeTo97: Entity;
                            areaRelativeTo97 = area.relativeTo;
                            var cx34: Int;
                            cx34 = areaRelativeTo97.cx;
                            var cx35: Float;
                            cx35 = areaRelativeTo97.cx;
                            var xr18: Float;
                            xr18 = areaRelativeTo97.xr;
                            var var1550: Float;
                            var1550 = (cx35 + areaRelativeTo97.xr) * 24.0;
                            var areaRelativeTo98: Entity;
                            areaRelativeTo98 = area.relativeTo;
                            var1543 = var1550 + area.x * area.relativeTo.dir;
                        }
                        var fCx5: Int;
                        fCx5 = f.cx;
                        var fCx6: Float;
                        fCx6 = f.cx;
                        var fXr3: Float;
                        fXr3 = f.xr;
                        var var1561: Float;
                        var1561 = (fCx6 + f.xr) * 24.0;
                        var fRadius3: Float;
                        fRadius3 = f.radius;
                        var var1563: Float;
                        var1563 = var1561 - f.radius;
                        var areaWidPx25: Float;
                        areaWidPx25 = area.widPx;
                        var var1594: Bool;
                        if (var1543 >= var1563 - area.widPx * 0.5) {
                            var var1569: Float;
                            if (area.relativeTo == null) {
                                var1569 = area.x;
                            } else {
                                var areaRelativeTo99: Entity;
                                areaRelativeTo99 = area.relativeTo;
                                var cx36: Int;
                                cx36 = areaRelativeTo99.cx;
                                var cx37: Float;
                                cx37 = areaRelativeTo99.cx;
                                var xr19: Float;
                                xr19 = areaRelativeTo99.xr;
                                var var1576: Float;
                                var1576 = (cx37 + areaRelativeTo99.xr) * 24.0;
                                var areaRelativeTo100: Entity;
                                areaRelativeTo100 = area.relativeTo;
                                var1569 = var1576 + area.x * area.relativeTo.dir;
                            }
                            var fCx7: Int;
                            fCx7 = f.cx;
                            var fCx8: Float;
                            fCx8 = f.cx;
                            var fXr4: Float;
                            fXr4 = f.xr;
                            var var1587: Float;
                            var1587 = (fCx8 + f.xr) * 24.0;
                            var fRadius4: Float;
                            fRadius4 = f.radius;
                            var var1589: Float;
                            var1589 = var1587 + f.radius;
                            var areaWidPx26: Float;
                            areaWidPx26 = area.widPx;
                            var1594 = var1569 < var1589 + area.widPx * 0.5;
                        } else {
                            var1594 = false;
                        }
                        var var1649: Bool;
                        if (var1594) {
                            var var1596: Float;
                            if (area.relativeTo == null) {
                                var1596 = area.y;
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
                                    var var1612: Float;
                                    var1612 = (cy67 + areaRelativeTo102.yr) * 24.0;
                                    var areaRelativeTo103: Entity;
                                    areaRelativeTo103 = area.relativeTo;
                                    var1596 = var1612 - area.relativeTo.hei * 0.5 + area.y;
                                } else {
                                    var areaRelativeTo104: Entity;
                                    areaRelativeTo104 = area.relativeTo;
                                    var cy68: Int;
                                    cy68 = areaRelativeTo104.cy;
                                    var cy69: Float;
                                    cy69 = areaRelativeTo104.cy;
                                    var yr35: Float;
                                    yr35 = areaRelativeTo104.yr;
                                    var var1625: Float;
                                    var1625 = (cy69 + areaRelativeTo104.yr) * 24.0;
                                    var hei18: Float;
                                    hei18 = areaRelativeTo104.hei;
                                    var1596 = var1625 - areaRelativeTo104.hei * 0.5 + area.y;
                                }
                            }
                            var fCy5: Int;
                            fCy5 = f.cy;
                            var fCy6: Float;
                            fCy6 = f.cy;
                            var fYr3: Float;
                            fYr3 = f.yr;
                            var var1636: Float;
                            var1636 = (fCy6 + f.yr) * 24.0;
                            var fHei5: Float;
                            fHei5 = f.hei;
                            var var1640: Float;
                            var1640 = var1636 - f.hei * 0.5;
                            var fHei6: Float;
                            fHei6 = f.hei;
                            var var1644: Float;
                            var1644 = var1640 - f.hei * 0.5;
                            var areaHeiPx9: Float;
                            areaHeiPx9 = area.heiPx;
                            var1649 = var1596 >= var1644 - area.heiPx * 0.5;
                        } else {
                            var1649 = false;
                        }
                        if (var1649) {
                            var var1651: Float;
                            if (area.relativeTo == null) {
                                var1651 = area.y;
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
                                    var var1667: Float;
                                    var1667 = (cy71 + areaRelativeTo106.yr) * 24.0;
                                    var areaRelativeTo107: Entity;
                                    areaRelativeTo107 = area.relativeTo;
                                    var1651 = var1667 - area.relativeTo.hei * 0.5 + area.y;
                                } else {
                                    var areaRelativeTo108: Entity;
                                    areaRelativeTo108 = area.relativeTo;
                                    var cy72: Int;
                                    cy72 = areaRelativeTo108.cy;
                                    var cy73: Float;
                                    cy73 = areaRelativeTo108.cy;
                                    var yr37: Float;
                                    yr37 = areaRelativeTo108.yr;
                                    var var1680: Float;
                                    var1680 = (cy73 + areaRelativeTo108.yr) * 24.0;
                                    var hei19: Float;
                                    hei19 = areaRelativeTo108.hei;
                                    var1651 = var1680 - areaRelativeTo108.hei * 0.5 + area.y;
                                }
                            }
                            var fCy7: Int;
                            fCy7 = f.cy;
                            var fCy8: Float;
                            fCy8 = f.cy;
                            var fYr4: Float;
                            fYr4 = f.yr;
                            var var1691: Float;
                            var1691 = (fCy8 + f.yr) * 24.0;
                            var fHei7: Float;
                            fHei7 = f.hei;
                            var var1695: Float;
                            var1695 = var1691 - f.hei * 0.5;
                            var fHei8: Float;
                            fHei8 = f.hei;
                            var var1699: Float;
                            var1699 = var1695 + f.hei * 0.5;
                            var areaHeiPx10: Float;
                            areaHeiPx10 = area.heiPx;
                            var1351 = var1651 < var1699 + area.heiPx * 0.5;
                        } else {
                            var1351 = false;
                        }
                    }
                } else {
                    if (area.isCircle) {
                        var var1709: Float;
                        if (area.relativeTo == null) {
                            var1709 = area.x;
                        } else {
                            var areaRelativeTo109: Entity;
                            areaRelativeTo109 = area.relativeTo;
                            var cx38: Int;
                            cx38 = areaRelativeTo109.cx;
                            var cx39: Float;
                            cx39 = areaRelativeTo109.cx;
                            var xr20: Float;
                            xr20 = areaRelativeTo109.xr;
                            var var1714: Float;
                            var1714 = cx39 + areaRelativeTo109.xr;
                            var areaRelativeTo110: Entity;
                            areaRelativeTo110 = area.relativeTo;
                            var1709 = var1714 * 24.0 + area.x * area.relativeTo.dir;
                        }
                        var var1725: Float;
                        if (area.relativeTo == null) {
                            var1725 = area.y;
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
                                var var1739: Float;
                                var1739 = cy75 + areaRelativeTo112.yr;
                                var areaRelativeTo113: Entity;
                                areaRelativeTo113 = area.relativeTo;
                                var1725 = var1739 * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                            } else {
                                var areaRelativeTo114: Entity;
                                areaRelativeTo114 = area.relativeTo;
                                var cy76: Int;
                                cy76 = areaRelativeTo114.cy;
                                var cy77: Float;
                                cy77 = areaRelativeTo114.cy;
                                var yr39: Float;
                                yr39 = areaRelativeTo114.yr;
                                var var1753: Float;
                                var1753 = cy77 + areaRelativeTo114.yr;
                                var hei20: Float;
                                hei20 = areaRelativeTo114.hei;
                                var1725 = var1753 * 24.0 - areaRelativeTo114.hei * 0.5 + area.y;
                            }
                        }
                        var fCx9: Int;
                        fCx9 = f.cx;
                        var fCx10: Float;
                        fCx10 = f.cx;
                        var fXr5: Float;
                        fXr5 = f.xr;
                        var var1767: Float;
                        var1767 = (fCx10 + f.xr) * 24.0;
                        var fCy9: Int;
                        fCy9 = f.cy;
                        var fCy10: Float;
                        fCy10 = f.cy;
                        var fYr5: Float;
                        fYr5 = f.yr;
                        var var1773: Float;
                        var1773 = (fCy10 + f.yr) * 24.0;
                        var fHei9: Float;
                        fHei9 = f.hei;
                        var var1777: Float;
                        var1777 = var1773 - f.hei * 0.5;
                        var areaWidPx27: Float;
                        areaWidPx27 = area.widPx;
                        var var1791: Float;
                        var1791 = area.widPx / 24.0 * 24.0 * 0.5;
                        var fRadius5: Float;
                        fRadius5 = f.radius;
                        var var1793: Float;
                        var1793 = var1791 + f.radius;
                        var areaWidPx28: Float;
                        areaWidPx28 = area.widPx;
                        var var1796: Float;
                        var1796 = area.widPx / 24.0;
                        var fRadius6: Float;
                        fRadius6 = f.radius;
                        var1351 = (var1709 - var1767) * (var1709 - var1767) + (var1725 - var1777) * (var1725 - var1777) <= var1793 * (var1796 * 24.0 * 0.5 + f.radius);
                    } else {
                        var var1807: Float;
                        if (area.relativeTo == null) {
                            var1807 = area.x;
                        } else {
                            var areaRelativeTo115: Entity;
                            areaRelativeTo115 = area.relativeTo;
                            var cx40: Int;
                            cx40 = areaRelativeTo115.cx;
                            var cx41: Float;
                            cx41 = areaRelativeTo115.cx;
                            var xr21: Float;
                            xr21 = areaRelativeTo115.xr;
                            var var1812: Float;
                            var1812 = cx41 + areaRelativeTo115.xr;
                            var areaRelativeTo116: Entity;
                            areaRelativeTo116 = area.relativeTo;
                            var1807 = var1812 * 24.0 + area.x * area.relativeTo.dir;
                        }
                        var fCx11: Int;
                        fCx11 = f.cx;
                        var fCx12: Float;
                        fCx12 = f.cx;
                        var fXr6: Float;
                        fXr6 = f.xr;
                        var var1826: Float;
                        var1826 = (fCx12 + f.xr) * 24.0;
                        var areaWidPx29: Float;
                        areaWidPx29 = area.widPx;
                        var var1830: Float;
                        var1830 = var1807 - area.widPx * 0.5;
                        var fRadius7: Float;
                        fRadius7 = f.radius;
                        var var1865: Bool;
                        if (var1826 >= var1830 - f.radius * 0.75) {
                            var var1837: Float;
                            if (area.relativeTo == null) {
                                var1837 = area.x;
                            } else {
                                var areaRelativeTo117: Entity;
                                areaRelativeTo117 = area.relativeTo;
                                var cx42: Int;
                                cx42 = areaRelativeTo117.cx;
                                var cx43: Float;
                                cx43 = areaRelativeTo117.cx;
                                var xr22: Float;
                                xr22 = areaRelativeTo117.xr;
                                var var1842: Float;
                                var1842 = cx43 + areaRelativeTo117.xr;
                                var areaRelativeTo118: Entity;
                                areaRelativeTo118 = area.relativeTo;
                                var1837 = var1842 * 24.0 + area.x * area.relativeTo.dir;
                            }
                            var fCx13: Int;
                            fCx13 = f.cx;
                            var fCx14: Float;
                            fCx14 = f.cx;
                            var fXr7: Float;
                            fXr7 = f.xr;
                            var var1854: Float;
                            var1854 = fCx14 + f.xr;
                            var areaWidPx30: Float;
                            areaWidPx30 = area.widPx;
                            var var1860: Float;
                            var1860 = var1837 + area.widPx * 0.5;
                            var fRadius8: Float;
                            fRadius8 = f.radius;
                            var1865 = var1854 * 24.0 < var1860 + f.radius * 0.75;
                        } else {
                            var1865 = false;
                        }
                        var var1923: Bool;
                        if (var1865) {
                            var var1868: Float;
                            if (area.relativeTo == null) {
                                var1868 = area.y;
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
                                    var var1882: Float;
                                    var1882 = cy79 + areaRelativeTo120.yr;
                                    var areaRelativeTo121: Entity;
                                    areaRelativeTo121 = area.relativeTo;
                                    var1868 = var1882 * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                } else {
                                    var areaRelativeTo122: Entity;
                                    areaRelativeTo122 = area.relativeTo;
                                    var cy80: Int;
                                    cy80 = areaRelativeTo122.cy;
                                    var cy81: Float;
                                    cy81 = areaRelativeTo122.cy;
                                    var yr41: Float;
                                    yr41 = areaRelativeTo122.yr;
                                    var var1896: Float;
                                    var1896 = cy81 + areaRelativeTo122.yr;
                                    var hei21: Float;
                                    hei21 = areaRelativeTo122.hei;
                                    var1868 = var1896 * 24.0 - areaRelativeTo122.hei * 0.5 + area.y;
                                }
                            }
                            var fCy11: Int;
                            fCy11 = f.cy;
                            var fCy12: Float;
                            fCy12 = f.cy;
                            var fYr6: Float;
                            fYr6 = f.yr;
                            var var1910: Float;
                            var1910 = (fCy12 + f.yr) * 24.0;
                            var fHei10: Float;
                            fHei10 = f.hei;
                            var var1914: Float;
                            var1914 = var1910 - f.hei * 0.5;
                            var areaHeiPx11: Float;
                            areaHeiPx11 = area.heiPx;
                            var var1918: Float;
                            var1918 = var1868 - area.heiPx * 0.5;
                            var fRadius9: Float;
                            fRadius9 = f.radius;
                            var1923 = var1914 >= var1918 - f.radius * 0.75;
                        } else {
                            var1923 = false;
                        }
                        if (var1923) {
                            var var1926: Float;
                            if (area.relativeTo == null) {
                                var1926 = area.y;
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
                                    var var1940: Float;
                                    var1940 = cy83 + areaRelativeTo124.yr;
                                    var areaRelativeTo125: Entity;
                                    areaRelativeTo125 = area.relativeTo;
                                    var1926 = var1940 * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                } else {
                                    var areaRelativeTo126: Entity;
                                    areaRelativeTo126 = area.relativeTo;
                                    var cy84: Int;
                                    cy84 = areaRelativeTo126.cy;
                                    var cy85: Float;
                                    cy85 = areaRelativeTo126.cy;
                                    var yr43: Float;
                                    yr43 = areaRelativeTo126.yr;
                                    var var1954: Float;
                                    var1954 = cy85 + areaRelativeTo126.yr;
                                    var hei22: Float;
                                    hei22 = areaRelativeTo126.hei;
                                    var1926 = var1954 * 24.0 - areaRelativeTo126.hei * 0.5 + area.y;
                                }
                            }
                            var fCy13: Int;
                            fCy13 = f.cy;
                            var fCy14: Float;
                            fCy14 = f.cy;
                            var fYr7: Float;
                            fYr7 = f.yr;
                            var var1968: Float;
                            var1968 = (fCy14 + f.yr) * 24.0;
                            var fHei11: Float;
                            fHei11 = f.hei;
                            var var1972: Float;
                            var1972 = var1968 - f.hei * 0.5;
                            var areaHeiPx12: Float;
                            areaHeiPx12 = area.heiPx;
                            var var1976: Float;
                            var1976 = var1926 + area.heiPx * 0.5;
                            var fRadius10: Float;
                            fRadius10 = f.radius;
                            var1351 = var1972 < var1976 + f.radius * 0.75;
                        } else {
                            var1351 = false;
                        }
                    }
                }
            } else {
                var1351 = false;
            }
            if (var1351 && this.owner.isOpponent(f)) {
                var owner2: en.Hero;
                owner2 = this.owner;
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
        var var22: Int = 1453326336 | (this.item.permanentId & 2097151);
        ownerCd._setF(var22, cast(this.itemInf.props.duration, Float) * this.owner.cd.baseFps, false);
        super.setCritFeedback(this.itemInf.props.duration);
    }
}
