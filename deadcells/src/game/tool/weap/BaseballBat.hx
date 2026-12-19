// This file has been completely decompiled.
package tool.weap;

import level.LevelMap;
import level.LevelTypes.SpotFlags;
import level.Platform;

class BaseballBat extends tool.Cooldown.Weapon {
    public var legStun: Float;
    public var legRadius: Float;

    public function new(o: en.Hero, i: tool.InventItem) {
        super(o, i);
        this.legStun = cast((cast Data.affix.byId.get("GraphicViolence") : { var allowStacking: Bool; @:optional var bonusItem: Array<Dynamic>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<Dynamic>; @:optional var forbiddenItem: Array<Dynamic>; @:optional var forbiddenTags: Array<Dynamic>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<Dynamic>; var sortPriority: Int; @:optional var synergy: Array<Dynamic>; }).props.duration, Float);
        this.legRadius = cast((cast Data.affix.byId.get("GraphicViolence") : { var allowStacking: Bool; @:optional var bonusItem: Array<Dynamic>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<Dynamic>; @:optional var forbiddenItem: Array<Dynamic>; @:optional var forbiddenTags: Array<Dynamic>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<Dynamic>; var sortPriority: Int; @:optional var synergy: Array<Dynamic>; }).props.radius, Float);
    }

    public override function onBeforeCurSkillPrepare(): Void {
        super.onBeforeCurSkillPrepare();
        var owner2: en.Hero = this.owner;
        var e: tool.Team.TeamIterator;
        if (owner2._team == null) {
            e = null;
        } else {
            var var72: tool.Team = owner2._team;
            e = var72.opponentsIterator.reset(var72);
        }
        while (e.hasNext()) {
            var e1: Entity = e.next();
            var owner3: en.Hero = this.owner;
            var e1CanBeHitBy: Bool = e1.canBeHitBy(this.owner);
            var var80: Bool;
            if (e1CanBeHitBy) {
                var var10: tool.Area;
                if (this.areas != null) {
                    var10 = this.areas[super.get_cycle()];
                } else {
                    var10 = null;
                }
                if (e1.life > 0 && !e1.destroyed) {
                    if (e1.useRectHitbox) {
                        if (var10.isCircle) {
                            var var18: Float;
                            if (var10.relativeTo == null) {
                                var18 = var10.x;
                            } else {
                                var relativeTo3: Entity;
                                relativeTo3 = var10.relativeTo;
                                var cx2: Int;
                                cx2 = relativeTo3.cx;
                                var cx3: Float;
                                cx3 = relativeTo3.cx;
                                var xr2: Float;
                                xr2 = relativeTo3.xr;
                                var var88: Float;
                                var88 = (cx3 + relativeTo3.xr) * 24.0;
                                var relativeTo2: Entity;
                                relativeTo2 = var10.relativeTo;
                                var18 = var88 + var10.x * var10.relativeTo.dir;
                            }
                            var e1Cx: Int;
                            e1Cx = e1.cx;
                            var e1Cx2: Float;
                            e1Cx2 = e1.cx;
                            var e1Xr: Float;
                            e1Xr = e1.xr;
                            var var97: Float;
                            var97 = (e1Cx2 + e1.xr) * 24.0;
                            var e1Radius: Float;
                            e1Radius = e1.radius;
                            var var99: Float;
                            var99 = var97 - e1.radius;
                            var widPx2: Float;
                            widPx2 = var10.widPx;
                            var var23: Bool;
                            if (var18 >= var99 - var10.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                var var110: Float;
                                if (var10.relativeTo == null) {
                                    var110 = var10.x;
                                } else {
                                    var relativeTo4: Entity;
                                    relativeTo4 = var10.relativeTo;
                                    var cx4: Int;
                                    cx4 = relativeTo4.cx;
                                    var cx5: Float;
                                    cx5 = relativeTo4.cx;
                                    var xr3: Float;
                                    xr3 = relativeTo4.xr;
                                    var var117: Float;
                                    var117 = (cx5 + relativeTo4.xr) * 24.0;
                                    var relativeTo5: Entity;
                                    relativeTo5 = var10.relativeTo;
                                    var110 = var117 + var10.x * var10.relativeTo.dir;
                                }
                                var e1Cx3: Int;
                                e1Cx3 = e1.cx;
                                var e1Cx4: Float;
                                e1Cx4 = e1.cx;
                                var e1Xr2: Float;
                                e1Xr2 = e1.xr;
                                var var128: Float;
                                var128 = (e1Cx4 + e1.xr) * 24.0;
                                var e1Radius2: Float;
                                e1Radius2 = e1.radius;
                                var var130: Float;
                                var130 = var128 + e1.radius;
                                var widPx3: Float;
                                widPx3 = var10.widPx;
                                var23 = var110 < var130 + var10.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                var23 = false;
                            }
                            var var25: Bool;
                            if (var23) {
                                var var141: Float;
                                if (var10.relativeTo == null) {
                                    var141 = var10.y;
                                } else {
                                    var relativeTo6: Entity;
                                    relativeTo6 = var10.relativeTo;
                                    if (var10.relativeTo.affects[0].length > 0) {
                                        var relativeTo7: Entity;
                                        relativeTo7 = var10.relativeTo;
                                        var cy2: Int;
                                        cy2 = relativeTo7.cy;
                                        var cy3: Float;
                                        cy3 = relativeTo7.cy;
                                        var yr2: Float;
                                        yr2 = relativeTo7.yr;
                                        var var157: Float;
                                        var157 = (cy3 + relativeTo7.yr) * 24.0;
                                        var relativeTo8: Entity;
                                        relativeTo8 = var10.relativeTo;
                                        var141 = var157 - var10.relativeTo.hei * 0.5 + var10.y;
                                    } else {
                                        var relativeTo9: Entity;
                                        relativeTo9 = var10.relativeTo;
                                        var cy4: Int;
                                        cy4 = relativeTo9.cy;
                                        var cy5: Float;
                                        cy5 = relativeTo9.cy;
                                        var yr3: Float;
                                        yr3 = relativeTo9.yr;
                                        var var170: Float;
                                        var170 = (cy5 + relativeTo9.yr) * 24.0;
                                        var hei2: Float;
                                        hei2 = relativeTo9.hei;
                                        var141 = var170 - relativeTo9.hei * 0.5 + var10.y;
                                    }
                                }
                                var e1Cy: Int;
                                e1Cy = e1.cy;
                                var e1Cy2: Float;
                                e1Cy2 = e1.cy;
                                var e1Yr: Float;
                                e1Yr = e1.yr;
                                var var181: Float;
                                var181 = (e1Cy2 + e1.yr) * 24.0;
                                var e1Hei: Float;
                                e1Hei = e1.hei;
                                var var185: Float;
                                var185 = var181 - e1.hei * 0.5;
                                var e1Hei2: Float;
                                e1Hei2 = e1.hei;
                                var var189: Float;
                                var189 = var185 - e1.hei * 0.5;
                                var widPx4: Float;
                                widPx4 = var10.widPx;
                                var25 = var141 >= var189 - var10.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                var25 = false;
                            }
                            if (var25) {
                                var var201: Float;
                                if (var10.relativeTo == null) {
                                    var201 = var10.y;
                                } else {
                                    var relativeTo10: Entity;
                                    relativeTo10 = var10.relativeTo;
                                    if (var10.relativeTo.affects[0].length > 0) {
                                        var relativeTo11: Entity;
                                        relativeTo11 = var10.relativeTo;
                                        var cy6: Int;
                                        cy6 = relativeTo11.cy;
                                        var cy7: Float;
                                        cy7 = relativeTo11.cy;
                                        var yr4: Float;
                                        yr4 = relativeTo11.yr;
                                        var var217: Float;
                                        var217 = (cy7 + relativeTo11.yr) * 24.0;
                                        var relativeTo12: Entity;
                                        relativeTo12 = var10.relativeTo;
                                        var201 = var217 - var10.relativeTo.hei * 0.5 + var10.y;
                                    } else {
                                        var relativeTo13: Entity;
                                        relativeTo13 = var10.relativeTo;
                                        var cy8: Int;
                                        cy8 = relativeTo13.cy;
                                        var cy9: Float;
                                        cy9 = relativeTo13.cy;
                                        var yr5: Float;
                                        yr5 = relativeTo13.yr;
                                        var var230: Float;
                                        var230 = (cy9 + relativeTo13.yr) * 24.0;
                                        var hei3: Float;
                                        hei3 = relativeTo13.hei;
                                        var201 = var230 - relativeTo13.hei * 0.5 + var10.y;
                                    }
                                }
                                var e1Cy3: Int;
                                e1Cy3 = e1.cy;
                                var e1Cy4: Float;
                                e1Cy4 = e1.cy;
                                var e1Yr2: Float;
                                e1Yr2 = e1.yr;
                                var var241: Float;
                                var241 = (e1Cy4 + e1.yr) * 24.0;
                                var e1Hei3: Float;
                                e1Hei3 = e1.hei;
                                var var245: Float;
                                var245 = var241 - e1.hei * 0.5;
                                var e1Hei4: Float;
                                e1Hei4 = e1.hei;
                                var var249: Float;
                                var249 = var245 + e1.hei * 0.5;
                                var widPx5: Float;
                                widPx5 = var10.widPx;
                                var80 = var201 < var249 + var10.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                var80 = false;
                            }
                        } else {
                            var var263: Float;
                            if (var10.relativeTo == null) {
                                var263 = var10.x;
                            } else {
                                var relativeTo14: Entity;
                                relativeTo14 = var10.relativeTo;
                                var cx6: Int;
                                cx6 = relativeTo14.cx;
                                var cx7: Float;
                                cx7 = relativeTo14.cx;
                                var xr4: Float;
                                xr4 = relativeTo14.xr;
                                var var270: Float;
                                var270 = (cx7 + relativeTo14.xr) * 24.0;
                                var relativeTo15: Entity;
                                relativeTo15 = var10.relativeTo;
                                var263 = var270 + var10.x * var10.relativeTo.dir;
                            }
                            var e1Cx5: Int;
                            e1Cx5 = e1.cx;
                            var e1Cx6: Float;
                            e1Cx6 = e1.cx;
                            var e1Xr3: Float;
                            e1Xr3 = e1.xr;
                            var var281: Float;
                            var281 = (e1Cx6 + e1.xr) * 24.0;
                            var e1Radius3: Float;
                            e1Radius3 = e1.radius;
                            var var283: Float;
                            var283 = var281 - e1.radius;
                            var widPx6: Float;
                            widPx6 = var10.widPx;
                            var var314: Bool;
                            if (var263 >= var283 - var10.widPx * 0.5) {
                                var var289: Float;
                                if (var10.relativeTo == null) {
                                    var289 = var10.x;
                                } else {
                                    var relativeTo16: Entity;
                                    relativeTo16 = var10.relativeTo;
                                    var cx8: Int;
                                    cx8 = relativeTo16.cx;
                                    var cx9: Float;
                                    cx9 = relativeTo16.cx;
                                    var xr5: Float;
                                    xr5 = relativeTo16.xr;
                                    var var296: Float;
                                    var296 = (cx9 + relativeTo16.xr) * 24.0;
                                    var relativeTo17: Entity;
                                    relativeTo17 = var10.relativeTo;
                                    var289 = var296 + var10.x * var10.relativeTo.dir;
                                }
                                var e1Cx7: Int;
                                e1Cx7 = e1.cx;
                                var e1Cx8: Float;
                                e1Cx8 = e1.cx;
                                var e1Xr4: Float;
                                e1Xr4 = e1.xr;
                                var var307: Float;
                                var307 = (e1Cx8 + e1.xr) * 24.0;
                                var e1Radius4: Float;
                                e1Radius4 = e1.radius;
                                var var309: Float;
                                var309 = var307 + e1.radius;
                                var widPx7: Float;
                                widPx7 = var10.widPx;
                                var314 = var289 < var309 + var10.widPx * 0.5;
                            } else {
                                var314 = false;
                            }
                            var var369: Bool;
                            if (var314) {
                                var var316: Float;
                                if (var10.relativeTo == null) {
                                    var316 = var10.y;
                                } else {
                                    var relativeTo18: Entity;
                                    relativeTo18 = var10.relativeTo;
                                    if (var10.relativeTo.affects[0].length > 0) {
                                        var relativeTo19: Entity;
                                        relativeTo19 = var10.relativeTo;
                                        var cy10: Int;
                                        cy10 = relativeTo19.cy;
                                        var cy11: Float;
                                        cy11 = relativeTo19.cy;
                                        var yr6: Float;
                                        yr6 = relativeTo19.yr;
                                        var var332: Float;
                                        var332 = (cy11 + relativeTo19.yr) * 24.0;
                                        var relativeTo20: Entity;
                                        relativeTo20 = var10.relativeTo;
                                        var316 = var332 - var10.relativeTo.hei * 0.5 + var10.y;
                                    } else {
                                        var relativeTo21: Entity;
                                        relativeTo21 = var10.relativeTo;
                                        var cy12: Int;
                                        cy12 = relativeTo21.cy;
                                        var cy13: Float;
                                        cy13 = relativeTo21.cy;
                                        var yr7: Float;
                                        yr7 = relativeTo21.yr;
                                        var var345: Float;
                                        var345 = (cy13 + relativeTo21.yr) * 24.0;
                                        var hei4: Float;
                                        hei4 = relativeTo21.hei;
                                        var316 = var345 - relativeTo21.hei * 0.5 + var10.y;
                                    }
                                }
                                var e1Cy5: Int;
                                e1Cy5 = e1.cy;
                                var e1Cy6: Float;
                                e1Cy6 = e1.cy;
                                var e1Yr3: Float;
                                e1Yr3 = e1.yr;
                                var var356: Float;
                                var356 = (e1Cy6 + e1.yr) * 24.0;
                                var e1Hei5: Float;
                                e1Hei5 = e1.hei;
                                var var360: Float;
                                var360 = var356 - e1.hei * 0.5;
                                var e1Hei6: Float;
                                e1Hei6 = e1.hei;
                                var var364: Float;
                                var364 = var360 - e1.hei * 0.5;
                                var heiPx2: Float;
                                heiPx2 = var10.heiPx;
                                var369 = var316 >= var364 - var10.heiPx * 0.5;
                            } else {
                                var369 = false;
                            }
                            if (var369) {
                                var var371: Float;
                                if (var10.relativeTo == null) {
                                    var371 = var10.y;
                                } else {
                                    var relativeTo22: Entity;
                                    relativeTo22 = var10.relativeTo;
                                    if (var10.relativeTo.affects[0].length > 0) {
                                        var relativeTo23: Entity;
                                        relativeTo23 = var10.relativeTo;
                                        var cy14: Int;
                                        cy14 = relativeTo23.cy;
                                        var cy15: Float;
                                        cy15 = relativeTo23.cy;
                                        var yr8: Float;
                                        yr8 = relativeTo23.yr;
                                        var var387: Float;
                                        var387 = (cy15 + relativeTo23.yr) * 24.0;
                                        var relativeTo24: Entity;
                                        relativeTo24 = var10.relativeTo;
                                        var371 = var387 - var10.relativeTo.hei * 0.5 + var10.y;
                                    } else {
                                        var relativeTo25: Entity;
                                        relativeTo25 = var10.relativeTo;
                                        var cy16: Int;
                                        cy16 = relativeTo25.cy;
                                        var cy17: Float;
                                        cy17 = relativeTo25.cy;
                                        var yr9: Float;
                                        yr9 = relativeTo25.yr;
                                        var var400: Float;
                                        var400 = (cy17 + relativeTo25.yr) * 24.0;
                                        var hei5: Float;
                                        hei5 = relativeTo25.hei;
                                        var371 = var400 - relativeTo25.hei * 0.5 + var10.y;
                                    }
                                }
                                var e1Cy7: Int;
                                e1Cy7 = e1.cy;
                                var e1Cy8: Float;
                                e1Cy8 = e1.cy;
                                var e1Yr4: Float;
                                e1Yr4 = e1.yr;
                                var var411: Float;
                                var411 = (e1Cy8 + e1.yr) * 24.0;
                                var e1Hei7: Float;
                                e1Hei7 = e1.hei;
                                var var415: Float;
                                var415 = var411 - e1.hei * 0.5;
                                var e1Hei8: Float;
                                e1Hei8 = e1.hei;
                                var var419: Float;
                                var419 = var415 + e1.hei * 0.5;
                                var heiPx3: Float;
                                heiPx3 = var10.heiPx;
                                var80 = var371 < var419 + var10.heiPx * 0.5;
                            } else {
                                var80 = false;
                            }
                        }
                    } else {
                        if (var10.isCircle) {
                            var var17: Float;
                            if (var10.relativeTo == null) {
                                var17 = var10.x;
                            } else {
                                var relativeTo26: Entity;
                                relativeTo26 = var10.relativeTo;
                                var cx10: Int;
                                cx10 = relativeTo26.cx;
                                var cx11: Float;
                                cx11 = relativeTo26.cx;
                                var xr6: Float;
                                xr6 = relativeTo26.xr;
                                var var433: Float;
                                var433 = cx11 + relativeTo26.xr;
                                var relativeTo27: Entity;
                                relativeTo27 = var10.relativeTo;
                                var17 = var433 * 24.0 + var10.x * var10.relativeTo.dir;
                            }
                            var var444: Float;
                            if (var10.relativeTo == null) {
                                var444 = var10.y;
                            } else {
                                var relativeTo28: Entity;
                                relativeTo28 = var10.relativeTo;
                                if (var10.relativeTo.affects[0].length > 0) {
                                    var relativeTo29: Entity;
                                    relativeTo29 = var10.relativeTo;
                                    var cy18: Int;
                                    cy18 = relativeTo29.cy;
                                    var cy19: Float;
                                    cy19 = relativeTo29.cy;
                                    var yr10: Float;
                                    yr10 = relativeTo29.yr;
                                    var var458: Float;
                                    var458 = cy19 + relativeTo29.yr;
                                    var relativeTo30: Entity;
                                    relativeTo30 = var10.relativeTo;
                                    var444 = var458 * 24.0 - var10.relativeTo.hei * 0.5 + var10.y;
                                } else {
                                    var relativeTo31: Entity;
                                    relativeTo31 = var10.relativeTo;
                                    var cy20: Int;
                                    cy20 = relativeTo31.cy;
                                    var cy21: Float;
                                    cy21 = relativeTo31.cy;
                                    var yr11: Float;
                                    yr11 = relativeTo31.yr;
                                    var var472: Float;
                                    var472 = cy21 + relativeTo31.yr;
                                    var hei6: Float;
                                    hei6 = relativeTo31.hei;
                                    var444 = var472 * 24.0 - relativeTo31.hei * 0.5 + var10.y;
                                }
                            }
                            var e1Cx9: Int;
                            e1Cx9 = e1.cx;
                            var e1Cx10: Float;
                            e1Cx10 = e1.cx;
                            var e1Xr5: Float;
                            e1Xr5 = e1.xr;
                            var var486: Float;
                            var486 = (e1Cx10 + e1.xr) * 24.0;
                            var e1Cy9: Int;
                            e1Cy9 = e1.cy;
                            var e1Cy10: Float;
                            e1Cy10 = e1.cy;
                            var e1Yr5: Float;
                            e1Yr5 = e1.yr;
                            var var492: Float;
                            var492 = (e1Cy10 + e1.yr) * 24.0;
                            var e1Hei9: Float;
                            e1Hei9 = e1.hei;
                            var var496: Float;
                            var496 = var492 - e1.hei * 0.5;
                            var widPx8: Float;
                            widPx8 = var10.widPx;
                            var var509: Float;
                            var509 = var10.widPx / 24.0 * 24.0 * 0.5;
                            var e1Radius5: Float;
                            e1Radius5 = e1.radius;
                            var var511: Float;
                            var511 = var509 + e1.radius;
                            var widPx9: Float;
                            widPx9 = var10.widPx;
                            var var513: Float;
                            var513 = var10.widPx / 24.0;
                            var e1Radius6: Float;
                            e1Radius6 = e1.radius;
                            var80 = (var17 - var486) * (var17 - var486) + (var444 - var496) * (var444 - var496) <= var511 * (var513 * 24.0 * 0.5 + e1.radius);
                        } else {
                            var var524: Float;
                            if (var10.relativeTo == null) {
                                var524 = var10.x;
                            } else {
                                var relativeTo32: Entity;
                                relativeTo32 = var10.relativeTo;
                                var cx12: Int;
                                cx12 = relativeTo32.cx;
                                var cx13: Float;
                                cx13 = relativeTo32.cx;
                                var xr7: Float;
                                xr7 = relativeTo32.xr;
                                var var529: Float;
                                var529 = cx13 + relativeTo32.xr;
                                var relativeTo33: Entity;
                                relativeTo33 = var10.relativeTo;
                                var524 = var529 * 24.0 + var10.x * var10.relativeTo.dir;
                            }
                            var e1Cx11: Int;
                            e1Cx11 = e1.cx;
                            var e1Cx12: Float;
                            e1Cx12 = e1.cx;
                            var e1Xr6: Float;
                            e1Xr6 = e1.xr;
                            var var543: Float;
                            var543 = (e1Cx12 + e1.xr) * 24.0;
                            var widPx10: Float;
                            widPx10 = var10.widPx;
                            var var547: Float;
                            var547 = var524 - var10.widPx * 0.5;
                            var e1Radius7: Float;
                            e1Radius7 = e1.radius;
                            var var582: Bool;
                            if (var543 >= var547 - e1.radius * 0.75) {
                                var var554: Float;
                                if (var10.relativeTo == null) {
                                    var554 = var10.x;
                                } else {
                                    var relativeTo34: Entity;
                                    relativeTo34 = var10.relativeTo;
                                    var cx14: Int;
                                    cx14 = relativeTo34.cx;
                                    var cx15: Float;
                                    cx15 = relativeTo34.cx;
                                    var xr8: Float;
                                    xr8 = relativeTo34.xr;
                                    var var559: Float;
                                    var559 = cx15 + relativeTo34.xr;
                                    var relativeTo35: Entity;
                                    relativeTo35 = var10.relativeTo;
                                    var554 = var559 * 24.0 + var10.x * var10.relativeTo.dir;
                                }
                                var e1Cx13: Int;
                                e1Cx13 = e1.cx;
                                var e1Cx14: Float;
                                e1Cx14 = e1.cx;
                                var e1Xr7: Float;
                                e1Xr7 = e1.xr;
                                var var571: Float;
                                var571 = e1Cx14 + e1.xr;
                                var widPx11: Float;
                                widPx11 = var10.widPx;
                                var var577: Float;
                                var577 = var554 + var10.widPx * 0.5;
                                var e1Radius8: Float;
                                e1Radius8 = e1.radius;
                                var582 = var571 * 24.0 < var577 + e1.radius * 0.75;
                            } else {
                                var582 = false;
                            }
                            var var640: Bool;
                            if (var582) {
                                var var585: Float;
                                if (var10.relativeTo == null) {
                                    var585 = var10.y;
                                } else {
                                    var relativeTo36: Entity;
                                    relativeTo36 = var10.relativeTo;
                                    if (var10.relativeTo.affects[0].length > 0) {
                                        var relativeTo37: Entity;
                                        relativeTo37 = var10.relativeTo;
                                        var cy22: Int;
                                        cy22 = relativeTo37.cy;
                                        var cy23: Float;
                                        cy23 = relativeTo37.cy;
                                        var yr12: Float;
                                        yr12 = relativeTo37.yr;
                                        var var599: Float;
                                        var599 = cy23 + relativeTo37.yr;
                                        var relativeTo38: Entity;
                                        relativeTo38 = var10.relativeTo;
                                        var585 = var599 * 24.0 - var10.relativeTo.hei * 0.5 + var10.y;
                                    } else {
                                        var relativeTo39: Entity;
                                        relativeTo39 = var10.relativeTo;
                                        var cy24: Int;
                                        cy24 = relativeTo39.cy;
                                        var cy25: Float;
                                        cy25 = relativeTo39.cy;
                                        var yr13: Float;
                                        yr13 = relativeTo39.yr;
                                        var var613: Float;
                                        var613 = cy25 + relativeTo39.yr;
                                        var hei7: Float;
                                        hei7 = relativeTo39.hei;
                                        var585 = var613 * 24.0 - relativeTo39.hei * 0.5 + var10.y;
                                    }
                                }
                                var e1Cy11: Int;
                                e1Cy11 = e1.cy;
                                var e1Cy12: Float;
                                e1Cy12 = e1.cy;
                                var e1Yr6: Float;
                                e1Yr6 = e1.yr;
                                var var627: Float;
                                var627 = (e1Cy12 + e1.yr) * 24.0;
                                var e1Hei10: Float;
                                e1Hei10 = e1.hei;
                                var var631: Float;
                                var631 = var627 - e1.hei * 0.5;
                                var heiPx4: Float;
                                heiPx4 = var10.heiPx;
                                var var635: Float;
                                var635 = var585 - var10.heiPx * 0.5;
                                var e1Radius9: Float;
                                e1Radius9 = e1.radius;
                                var640 = var631 >= var635 - e1.radius * 0.75;
                            } else {
                                var640 = false;
                            }
                            if (var640) {
                                var var643: Float;
                                if (var10.relativeTo == null) {
                                    var643 = var10.y;
                                } else {
                                    var relativeTo40: Entity;
                                    relativeTo40 = var10.relativeTo;
                                    if (var10.relativeTo.affects[0].length > 0) {
                                        var relativeTo41: Entity;
                                        relativeTo41 = var10.relativeTo;
                                        var cy26: Int;
                                        cy26 = relativeTo41.cy;
                                        var cy27: Float;
                                        cy27 = relativeTo41.cy;
                                        var yr14: Float;
                                        yr14 = relativeTo41.yr;
                                        var var657: Float;
                                        var657 = cy27 + relativeTo41.yr;
                                        var relativeTo42: Entity;
                                        relativeTo42 = var10.relativeTo;
                                        var643 = var657 * 24.0 - var10.relativeTo.hei * 0.5 + var10.y;
                                    } else {
                                        var relativeTo43: Entity;
                                        relativeTo43 = var10.relativeTo;
                                        var cy28: Int;
                                        cy28 = relativeTo43.cy;
                                        var cy29: Float;
                                        cy29 = relativeTo43.cy;
                                        var yr15: Float;
                                        yr15 = relativeTo43.yr;
                                        var var671: Float;
                                        var671 = cy29 + relativeTo43.yr;
                                        var hei8: Float;
                                        hei8 = relativeTo43.hei;
                                        var643 = var671 * 24.0 - relativeTo43.hei * 0.5 + var10.y;
                                    }
                                }
                                var e1Cy13: Int;
                                e1Cy13 = e1.cy;
                                var e1Cy14: Float;
                                e1Cy14 = e1.cy;
                                var e1Yr7: Float;
                                e1Yr7 = e1.yr;
                                var var685: Float;
                                var685 = (e1Cy14 + e1.yr) * 24.0;
                                var e1Hei11: Float;
                                e1Hei11 = e1.hei;
                                var var689: Float;
                                var689 = var685 - e1.hei * 0.5;
                                var heiPx5: Float;
                                heiPx5 = var10.heiPx;
                                var var693: Float;
                                var693 = var643 + var10.heiPx * 0.5;
                                var e1Radius10: Float;
                                e1Radius10 = e1.radius;
                                var80 = var689 < var693 + e1.radius * 0.75;
                            } else {
                                var80 = false;
                            }
                        }
                    }
                } else {
                    var80 = false;
                }
            } else {
                var80 = false;
            }
            var var733: Bool;
            if (var80) {
                var owner4: en.Hero = this.owner;
                var is2: Bool = Std.is(e1, en.inter.Door);
                var var720: Bool;
                if (!is2 && !Std.is(e1, en.active.EtheralDoorSocle)) {
                    var720 = false;
                } else {
                    var var31: LevelMap;
                    if (owner4._level == null) {
                        var31 = null;
                    } else {
                        var31 = owner4._level.map;
                    }
                    var e1Cx15: Int;
                    e1Cx15 = e1.cx;
                    var e1Cy15: Int;
                    e1Cy15 = e1.cy;
                    if (e1Cx15 >= 0 && e1Cx15 < var31.wid && e1Cy15 >= 0 && e1Cy15 < var31.hei) {
                        var wid2: Int;
                        wid2 = var31.wid;
                        var720 = var31.collisions[e1Cx15 + e1Cy15 * var31.wid] & 1 != 0;
                    } else {
                        var720 = true;
                    }
                }
                if (var720) {
                    var e1Cx16: Int;
                    e1Cx16 = e1.cx;
                    var var723: Int;
                    var723 = e1.cx - 1;
                    var e1Cy16: Int;
                    e1Cy16 = e1.cy;
                    var733 = owner4.sightCheckCase(var723, e1.cy, false, null) || owner4.sightCheckCase(e1.cx + 1, e1.cy, false, null);
                } else {
                    var cx16: Int;
                    cx16 = owner4.cx;
                    var cx17: Float;
                    cx17 = owner4.cx;
                    var xr9: Float;
                    xr9 = owner4.xr;
                    var var742: Int;
                    var742 = Std.int((cx17 + owner4.xr) * 24.0 / 24.0);
                    var cy30: Int;
                    cy30 = owner4.cy;
                    var cy31: Float;
                    cy31 = owner4.cy;
                    var yr16: Float;
                    yr16 = owner4.yr;
                    var var748: Float;
                    var748 = (cy31 + owner4.yr) * 24.0;
                    var hei9: Float;
                    hei9 = owner4.hei;
                    var var755: Int;
                    var755 = Std.int((var748 - owner4.hei * 0.5) / 24.0);
                    var e1Cx17: Int;
                    e1Cx17 = e1.cx;
                    var e1Cx18: Float;
                    e1Cx18 = e1.cx;
                    var e1Xr8: Float;
                    e1Xr8 = e1.xr;
                    var var764: Int;
                    var764 = Std.int((e1Cx18 + e1.xr) * 24.0 / 24.0);
                    var e1Cy17: Int;
                    e1Cy17 = e1.cy;
                    var e1Cy18: Float;
                    e1Cy18 = e1.cy;
                    var e1Yr8: Float;
                    e1Yr8 = e1.yr;
                    var var770: Float;
                    var770 = (e1Cy18 + e1.yr) * 24.0;
                    var e1Hei12: Float;
                    e1Hei12 = e1.hei;
                    var var777: Int;
                    var777 = Std.int((var770 - e1.hei * 0.5) / 24.0);
                    if (null != null) {
                        var var778: Int;
                        var778 = var742;
                        var var42: Int;
                        var42 = var755;
                        var var43: Int;
                        var43 = var764;
                        var var44: Int;
                        var44 = var777;
                        var var780: LevelMap;
                        if (owner4._level == null) {
                            var780 = null;
                        } else {
                            var780 = owner4._level.map;
                        }
                        var var35: LevelMap;
                        var var818: Array<Int>;
                        var var819: Int;
                        var var821: Int;
                        var var823: Int;
                        var var50: Bool;
                        if (var742 >= 0 && var742 < var780.wid && var755 >= 0 && var755 < var780.hei) {
                            var var799: Bool;
                            if (var742 >= 0 && var742 < var780.wid && var755 >= 0 && var755 < var780.hei) {
                                var wid3: Int;
                                wid3 = var780.wid;
                                var799 = var780.collisions[var742 + var755 * var780.wid] & 1 != 0;
                            } else {
                                var799 = true;
                            }
                            if (var799) {
                                var wid5: Int;
                                wid5 = var780.wid;
                                if (var780.collisions[var742 + var755 * var780.wid] & 4 == 0) {
                                    if (false) {
                                        if (owner4._level == null) {
                                            var35 = null;
                                        } else {
                                            var35 = owner4._level.map;
                                        }
                                        if (var742 >= 0 && var742 < var35.wid && var755 >= 0 && var755 < var35.hei) {
                                            var818 = var35.collisions;
                                            var819 = var35.wid;
                                            var821 = var742 + var755 * var819;
                                            var823 = var818[var821];
                                            if (var823 & 8 != 0) {
                                                if (var742 < 0 || var742 >= var35.wid || var755 + 1 < 0 || var755 + 1 >= var35.hei || var35.collisions[var742 + (var755 + 1) * var35.wid] & 1 != 0) {
                                                    var50 = var742 >= 0 && var742 < var35.wid && var755 - 1 >= 0 && var755 - 1 < var35.hei && var35.collisions[var742 + (var755 - 1) * var35.wid] & 512 != 0;
                                                } else {
                                                    var50 = true;
                                                }
                                            } else {
                                                var50 = false;
                                            }
                                        } else {
                                            var50 = false;
                                        }
                                    } else {
                                        var50 = false;
                                    }
                                } else {
                                    var50 = true;
                                }
                            } else {
                                var50 = true;
                            }
                        } else {
                            if (false) {
                                if (owner4._level == null) {
                                    var35 = null;
                                } else {
                                    var35 = owner4._level.map;
                                }
                                if (var742 >= 0 && var742 < var35.wid && var755 >= 0 && var755 < var35.hei) {
                                    var818 = var35.collisions;
                                    var819 = var35.wid;
                                    var821 = var742 + var755 * var819;
                                    var823 = var818[var821];
                                    if (var823 & 8 != 0) {
                                        if (var742 < 0 || var742 >= var35.wid || var755 + 1 < 0 || var755 + 1 >= var35.hei || var35.collisions[var742 + (var755 + 1) * var35.wid] & 1 != 0) {
                                            var50 = var742 >= 0 && var742 < var35.wid && var755 - 1 >= 0 && var755 - 1 < var35.hei && var35.collisions[var742 + (var755 - 1) * var35.wid] & 512 != 0;
                                        } else {
                                            var50 = true;
                                        }
                                    } else {
                                        var50 = false;
                                    }
                                } else {
                                    var50 = false;
                                }
                            } else {
                                var50 = false;
                            }
                        }
                        var var52: Bool;
                        if (!var50) {
                            var var866: LevelMap;
                            if (owner4._level == null) {
                                var866 = null;
                            } else {
                                var866 = owner4._level.map;
                            }
                            var var868: Int;
                            var868 = cast(null, Int);
                            var wid6: Int;
                            wid6 = var866.wid;
                            var var871: Int;
                            var871 = var742 + var755 * var866.wid;
                            if (var871 >= var866.fastSpots.length) {
                                var52 = false;
                            } else {
                                var fastSpots2: Array<SpotFlags>;
                                fastSpots2 = cast var866.fastSpots;
                                var var53: SpotFlags;
                                var53 = var866.fastSpots[var871];
                                if (var53 != null) {
                                    var var879: Int;
                                    if (var868 > 31) {
                                        var879 = var53.high;
                                    } else {
                                        var879 = var53.low;
                                    }
                                    var52 = var879 & 1 << var868 != 0;
                                } else {
                                    var52 = false;
                                }
                            }
                        } else {
                            var52 = true;
                        }
                        var var995: Bool;
                        if (var52) {
                            var var885: LevelMap;
                            if (owner4._level == null) {
                                var885 = null;
                            } else {
                                var885 = owner4._level.map;
                            }
                            var var48: LevelMap;
                            var var926: Array<Int>;
                            var var927: Int;
                            var var929: Int;
                            var var931: Int;
                            var var54: Bool;
                            if (var764 >= 0 && var764 < var885.wid && var777 >= 0 && var777 < var885.hei) {
                                var var907: Bool;
                                if (var764 >= 0 && var764 < var885.wid && var777 >= 0 && var777 < var885.hei) {
                                    var wid7: Int;
                                    wid7 = var885.wid;
                                    var907 = var885.collisions[var764 + var777 * var885.wid] & 1 != 0;
                                } else {
                                    var907 = true;
                                }
                                if (var907) {
                                    var wid8: Int;
                                    wid8 = var885.wid;
                                    if (var885.collisions[var764 + var777 * var885.wid] & 4 == 0) {
                                        if (false) {
                                            if (owner4._level == null) {
                                                var48 = null;
                                            } else {
                                                var48 = owner4._level.map;
                                            }
                                            if (var764 >= 0 && var764 < var48.wid && var777 >= 0 && var777 < var48.hei) {
                                                var926 = var48.collisions;
                                                var927 = var48.wid;
                                                var929 = var764 + var777 * var927;
                                                var931 = var926[var929];
                                                if (var931 & 8 != 0) {
                                                    if (var764 < 0 || var764 >= var48.wid || var777 + 1 < 0 || var777 + 1 >= var48.hei || var48.collisions[var764 + (var777 + 1) * var48.wid] & 1 != 0) {
                                                        var54 = var764 >= 0 && var764 < var48.wid && var777 - 1 >= 0 && var777 - 1 < var48.hei && var48.collisions[var764 + (var777 - 1) * var48.wid] & 512 != 0;
                                                    } else {
                                                        var54 = true;
                                                    }
                                                } else {
                                                    var54 = false;
                                                }
                                            } else {
                                                var54 = false;
                                            }
                                        } else {
                                            var54 = false;
                                        }
                                    } else {
                                        var54 = true;
                                    }
                                } else {
                                    var54 = true;
                                }
                            } else {
                                if (false) {
                                    if (owner4._level == null) {
                                        var48 = null;
                                    } else {
                                        var48 = owner4._level.map;
                                    }
                                    if (var764 >= 0 && var764 < var48.wid && var777 >= 0 && var777 < var48.hei) {
                                        var926 = var48.collisions;
                                        var927 = var48.wid;
                                        var929 = var764 + var777 * var927;
                                        var931 = var926[var929];
                                        if (var931 & 8 != 0) {
                                            if (var764 < 0 || var764 >= var48.wid || var777 + 1 < 0 || var777 + 1 >= var48.hei || var48.collisions[var764 + (var777 + 1) * var48.wid] & 1 != 0) {
                                                var54 = var764 >= 0 && var764 < var48.wid && var777 - 1 >= 0 && var777 - 1 < var48.hei && var48.collisions[var764 + (var777 - 1) * var48.wid] & 512 != 0;
                                            } else {
                                                var54 = true;
                                            }
                                        } else {
                                            var54 = false;
                                        }
                                    } else {
                                        var54 = false;
                                    }
                                } else {
                                    var54 = false;
                                }
                            }
                            var var55: Bool;
                            if (!var54) {
                                var var976: LevelMap;
                                if (owner4._level == null) {
                                    var976 = null;
                                } else {
                                    var976 = owner4._level.map;
                                }
                                var var978: Int;
                                var978 = cast(null, Int);
                                var wid9: Int;
                                wid9 = var976.wid;
                                var var981: Int;
                                var981 = var764 + var777 * var976.wid;
                                if (var981 >= var976.fastSpots.length) {
                                    var55 = false;
                                } else {
                                    var fastSpots3: Array<SpotFlags>;
                                    fastSpots3 = cast var976.fastSpots;
                                    var var986: SpotFlags;
                                    var986 = var976.fastSpots[var981];
                                    if (var986 != null) {
                                        var var990: Int;
                                        if (var978 > 31) {
                                            var990 = var986.high;
                                        } else {
                                            var990 = var986.low;
                                        }
                                        var55 = var990 & 1 << var978 != 0;
                                    } else {
                                        var55 = false;
                                    }
                                }
                            } else {
                                var55 = true;
                            }
                            var995 = !var55;
                        } else {
                            var995 = true;
                        }
                        if (var995) {
                            var733 = false;
                        } else {
                            var var998: Int;
                            var998 = var777 - var755;
                            var var999: Int;
                            var999 = var764 - var742;
                            var var1001: Int;
                            var1001 = (var998 < 0 ? -var998 : var998);
                            var var1003: Int;
                            var1003 = (var999 < 0 ? -var999 : var999);
                            var var1004: Bool;
                            var1004 = var1001 > var1003;
                            if (var1001 > var1003) {
                                var778 = var755;
                                var42 = var742;
                                var43 = var777;
                                var44 = var764;
                            }
                            if (var43 < var778) {
                                var var1005: Int;
                                var1005 = var778;
                                var778 = var43;
                                var43 = var1005;
                                var var1006: Int;
                                var1006 = var42;
                                var42 = var44;
                                var44 = var1006;
                            }
                            var var1007: Int;
                            var1007 = var43 - var778;
                            var var1008: Int;
                            var1008 = var44 - var42;
                            var var1010: Int;
                            var1010 = Math.floor((var44 - var42 < 0 ? -var1008 : var1008));
                            var var1014: Int;
                            var1014 = Math.floor(var1007 / 2.0);
                            var var59: Int;
                            var59 = var42;
                            var var60: Int;
                            var60 = (var42 < var44 ? 1 : -1);
                            var var1015: Bool;
                            var1015 = true;
                            if (var1004) {
                                var var62: Int;
                                var62 = var43 + 1;
                                for (var1016 in var778...var62) {
                                    var var1018: LevelMap;
                                    if (owner4._level == null) {
                                        var1018 = null;
                                    } else {
                                        var1018 = owner4._level.map;
                                    }
                                    var var1051: LevelMap;
                                    var var1057: Array<Int>;
                                    var var1058: Int;
                                    var var1060: Int;
                                    var var1062: Int;
                                    var var68: Bool;
                                    if (var59 >= 0 && var59 < var1018.wid && var1016 >= 0 && var1016 < var1018.hei) {
                                        var var1037: Bool;
                                        if (var59 >= 0 && var59 < var1018.wid && var1016 >= 0 && var1016 < var1018.hei) {
                                            var wid4: Int;
                                            wid4 = var1018.wid;
                                            var1037 = var1018.collisions[var59 + var1016 * var1018.wid] & 1 != 0;
                                        } else {
                                            var1037 = true;
                                        }
                                        if (var1037) {
                                            var wid10: Int;
                                            wid10 = var1018.wid;
                                            if (var1018.collisions[var59 + var1016 * var1018.wid] & 4 == 0) {
                                                if (false) {
                                                    if (owner4._level == null) {
                                                        var1051 = null;
                                                    } else {
                                                        var1051 = owner4._level.map;
                                                    }
                                                    if (var59 >= 0 && var59 < var1051.wid && var1016 >= 0 && var1016 < var1051.hei) {
                                                        var1057 = var1051.collisions;
                                                        var1058 = var1051.wid;
                                                        var1060 = var59 + var1016 * var1058;
                                                        var1062 = var1057[var1060];
                                                        if (var1062 & 8 != 0) {
                                                            if (var59 < 0 || var59 >= var1051.wid || var1016 + 1 < 0 || var1016 + 1 >= var1051.hei || var1051.collisions[var59 + (var1016 + 1) * var1051.wid] & 1 != 0) {
                                                                var68 = var59 >= 0 && var59 < var1051.wid && var1016 - 1 >= 0 && var1016 - 1 < var1051.hei && var1051.collisions[var59 + (var1016 - 1) * var1051.wid] & 512 != 0;
                                                            } else {
                                                                var68 = true;
                                                            }
                                                        } else {
                                                            var68 = false;
                                                        }
                                                    } else {
                                                        var68 = false;
                                                    }
                                                } else {
                                                    var68 = false;
                                                }
                                            } else {
                                                var68 = true;
                                            }
                                        } else {
                                            var68 = true;
                                        }
                                    } else {
                                        if (false) {
                                            if (owner4._level == null) {
                                                var1051 = null;
                                            } else {
                                                var1051 = owner4._level.map;
                                            }
                                            if (var59 >= 0 && var59 < var1051.wid && var1016 >= 0 && var1016 < var1051.hei) {
                                                var1057 = var1051.collisions;
                                                var1058 = var1051.wid;
                                                var1060 = var59 + var1016 * var1058;
                                                var1062 = var1057[var1060];
                                                if (var1062 & 8 != 0) {
                                                    if (var59 < 0 || var59 >= var1051.wid || var1016 + 1 < 0 || var1016 + 1 >= var1051.hei || var1051.collisions[var59 + (var1016 + 1) * var1051.wid] & 1 != 0) {
                                                        var68 = var59 >= 0 && var59 < var1051.wid && var1016 - 1 >= 0 && var1016 - 1 < var1051.hei && var1051.collisions[var59 + (var1016 - 1) * var1051.wid] & 512 != 0;
                                                    } else {
                                                        var68 = true;
                                                    }
                                                } else {
                                                    var68 = false;
                                                }
                                            } else {
                                                var68 = false;
                                            }
                                        } else {
                                            var68 = false;
                                        }
                                    }
                                    var var70: Bool;
                                    if (!var68) {
                                        var var1105: LevelMap;
                                        if (owner4._level == null) {
                                            var1105 = null;
                                        } else {
                                            var1105 = owner4._level.map;
                                        }
                                        var var1107: Int;
                                        var1107 = cast(null, Int);
                                        var wid11: Int;
                                        wid11 = var1105.wid;
                                        var var1110: Int;
                                        var1110 = var59 + var1016 * var1105.wid;
                                        if (var1110 >= var1105.fastSpots.length) {
                                            var70 = false;
                                        } else {
                                            var fastSpots4: Array<SpotFlags>;
                                            fastSpots4 = cast var1105.fastSpots;
                                            var var1115: SpotFlags;
                                            var1115 = var1105.fastSpots[var1110];
                                            if (var1115 != null) {
                                                var var1119: Int;
                                                if (var1107 > 31) {
                                                    var1119 = var1115.high;
                                                } else {
                                                    var1119 = var1115.low;
                                                }
                                                var70 = var1119 & 1 << var1107 != 0;
                                            } else {
                                                var70 = false;
                                            }
                                        }
                                    } else {
                                        var70 = true;
                                    }
                                    if (!var70) {
                                        var1015 = false;
                                        break;
                                    }
                                    var var1125: Int;
                                    var1125 = var1014 - var1010;
                                    var1014 = var1125;
                                    if (var1125 < 0) {
                                        var59 += var60;
                                        var1014 += var1007;
                                    }
                                }
                            } else {
                                var var1131: Int;
                                var1131 = var43 + 1;
                                for (var1132 in var778...var1131) {
                                    var var1134: LevelMap;
                                    if (owner4._level == null) {
                                        var1134 = null;
                                    } else {
                                        var1134 = owner4._level.map;
                                    }
                                    var var1170: LevelMap;
                                    var var1176: Array<Int>;
                                    var var1177: Int;
                                    var var1179: Int;
                                    var var1181: Int;
                                    var var1225: Bool;
                                    if (var1132 >= 0 && var1132 < var1134.wid && var59 >= 0 && var59 < var1134.hei) {
                                        var var1156: Bool;
                                        if (var1132 >= 0 && var1132 < var1134.wid && var59 >= 0 && var59 < var1134.hei) {
                                            var wid12: Int;
                                            wid12 = var1134.wid;
                                            var1156 = var1134.collisions[var1132 + var59 * var1134.wid] & 1 != 0;
                                        } else {
                                            var1156 = true;
                                        }
                                        if (var1156) {
                                            var wid13: Int;
                                            wid13 = var1134.wid;
                                            if (var1134.collisions[var1132 + var59 * var1134.wid] & 4 == 0) {
                                                if (false) {
                                                    if (owner4._level == null) {
                                                        var1170 = null;
                                                    } else {
                                                        var1170 = owner4._level.map;
                                                    }
                                                    if (var1132 >= 0 && var1132 < var1170.wid && var59 >= 0 && var59 < var1170.hei) {
                                                        var1176 = var1170.collisions;
                                                        var1177 = var1170.wid;
                                                        var1179 = var1132 + var59 * var1177;
                                                        var1181 = var1176[var1179];
                                                        if (var1181 & 8 != 0) {
                                                            if (var1132 < 0 || var1132 >= var1170.wid || var59 + 1 < 0 || var59 + 1 >= var1170.hei || var1170.collisions[var1132 + (var59 + 1) * var1170.wid] & 1 != 0) {
                                                                var1225 = var1132 >= 0 && var1132 < var1170.wid && var59 - 1 >= 0 && var59 - 1 < var1170.hei && var1170.collisions[var1132 + (var59 - 1) * var1170.wid] & 512 != 0;
                                                            } else {
                                                                var1225 = true;
                                                            }
                                                        } else {
                                                            var1225 = false;
                                                        }
                                                    } else {
                                                        var1225 = false;
                                                    }
                                                } else {
                                                    var1225 = false;
                                                }
                                            } else {
                                                var1225 = true;
                                            }
                                        } else {
                                            var1225 = true;
                                        }
                                    } else {
                                        if (false) {
                                            if (owner4._level == null) {
                                                var1170 = null;
                                            } else {
                                                var1170 = owner4._level.map;
                                            }
                                            if (var1132 >= 0 && var1132 < var1170.wid && var59 >= 0 && var59 < var1170.hei) {
                                                var1176 = var1170.collisions;
                                                var1177 = var1170.wid;
                                                var1179 = var1132 + var59 * var1177;
                                                var1181 = var1176[var1179];
                                                if (var1181 & 8 != 0) {
                                                    if (var1132 < 0 || var1132 >= var1170.wid || var59 + 1 < 0 || var59 + 1 >= var1170.hei || var1170.collisions[var1132 + (var59 + 1) * var1170.wid] & 1 != 0) {
                                                        var1225 = var1132 >= 0 && var1132 < var1170.wid && var59 - 1 >= 0 && var59 - 1 < var1170.hei && var1170.collisions[var1132 + (var59 - 1) * var1170.wid] & 512 != 0;
                                                    } else {
                                                        var1225 = true;
                                                    }
                                                } else {
                                                    var1225 = false;
                                                }
                                            } else {
                                                var1225 = false;
                                            }
                                        } else {
                                            var1225 = false;
                                        }
                                    }
                                    var var1235: Bool;
                                    if (!var1225) {
                                        var var1227: LevelMap;
                                        if (owner4._level == null) {
                                            var1227 = null;
                                        } else {
                                            var1227 = owner4._level.map;
                                        }
                                        var var1229: Int;
                                        var1229 = cast(null, Int);
                                        var wid14: Int;
                                        wid14 = var1227.wid;
                                        var var1232: Int;
                                        var1232 = var1132 + var59 * var1227.wid;
                                        if (var1232 >= var1227.fastSpots.length) {
                                            var1235 = false;
                                        } else {
                                            var fastSpots5: Array<SpotFlags>;
                                            fastSpots5 = cast var1227.fastSpots;
                                            var var1238: SpotFlags;
                                            var1238 = var1227.fastSpots[var1232];
                                            if (var1238 != null) {
                                                var var1242: Int;
                                                if (var1229 > 31) {
                                                    var1242 = var1238.high;
                                                } else {
                                                    var1242 = var1238.low;
                                                }
                                                var1235 = var1242 & 1 << var1229 != 0;
                                            } else {
                                                var1235 = false;
                                            }
                                        }
                                    } else {
                                        var1235 = true;
                                    }
                                    if (!var1235) {
                                        var1015 = false;
                                        break;
                                    }
                                    var var1248: Int;
                                    var1248 = var1014 - var1010;
                                    var1014 = var1248;
                                    if (var1248 < 0) {
                                        var59 += var60;
                                        var1014 += var1007;
                                    }
                                }
                            }
                            var733 = var1015;
                        }
                    } else {
                        var var1252: Int;
                        var1252 = var742;
                        var var1253: Int;
                        var1253 = var755;
                        var var1254: Int;
                        var1254 = var764;
                        var var1255: Int;
                        var1255 = var777;
                        var var71: ((Int, Int) -> Bool);
                        if (false) {
                            var71 = owner4.isPositionEmptyWithoutOneWay;
                        } else {
                            var71 = owner4.isPositionEmpty;
                        }
                        if (var71(var742, var755) && var71(var764, var777)) {
                            var var1259: Int;
                            var1259 = var777 - var755;
                            var var1260: Int;
                            var1260 = var764 - var742;
                            var var1262: Int;
                            var1262 = (var1259 < 0 ? -var1259 : var1259);
                            var var1264: Int;
                            var1264 = (var1260 < 0 ? -var1260 : var1260);
                            var var1265: Bool;
                            var1265 = var1262 > var1264;
                            if (var1262 > var1264) {
                                var1252 = var755;
                                var1253 = var742;
                                var1254 = var777;
                                var1255 = var764;
                            }
                            if (var1254 < var1252) {
                                var var1266: Int;
                                var1266 = var1252;
                                var1252 = var1254;
                                var1254 = var1266;
                                var var1267: Int;
                                var1267 = var1253;
                                var1253 = var1255;
                                var1255 = var1267;
                            }
                            var var1268: Int;
                            var1268 = var1254 - var1252;
                            var var1269: Int;
                            var1269 = var1255 - var1253;
                            var var1273: Int;
                            var1273 = Math.floor((var1255 - var1253 < 0 ? -var1269 : var1269));
                            var var1277: Int;
                            var1277 = Math.floor(var1268 / 2.0);
                            var var1278: Int;
                            var1278 = var1253;
                            var var1279: Int;
                            var1279 = (var1253 < var1255 ? 1 : -1);
                            var var1280: Bool;
                            var1280 = true;
                            if (var1265) {
                                var var1283: Int;
                                var1283 = var1254 + 1;
                                for (var1284 in var1252...var1283) {
                                    var var1285: Bool;
                                    var1285 = var71(var1278, var1284);
                                    if (!var1285) {
                                        var1280 = false;
                                        break;
                                    }
                                    var var1287: Int;
                                    var1287 = var1277 - var1273;
                                    var1277 = var1287;
                                    if (var1287 < 0) {
                                        var1278 += var1279;
                                        var1277 += var1268;
                                    }
                                }
                            } else {
                                var var1293: Int;
                                var1293 = var1254 + 1;
                                for (var1294 in var1252...var1293) {
                                    var var1295: Bool;
                                    var1295 = var71(var1294, var1278);
                                    if (!var1295) {
                                        var1280 = false;
                                        break;
                                    }
                                    var var1297: Int;
                                    var1297 = var1277 - var1273;
                                    var1277 = var1297;
                                    if (var1297 < 0) {
                                        var1278 += var1279;
                                        var1277 += var1268;
                                    }
                                }
                            }
                            var733 = var1280;
                        } else {
                            var733 = false;
                        }
                    }
                }
            } else {
                var733 = false;
            }
            if (var733) {
                var e1Affects: Array<Dynamic> = e1.affects;
                if (e1.affects[8].length <= 0) {
                    var e1Affects2: Array<Dynamic>;
                    e1Affects2 = e1.affects;
                    if (e1.affects[15].length <= 0) {
                        continue;
                    }
                }
                var skills2: Array<Dynamic> = this.skills;
                super.set_cycle(this.skills.length - 1);
            }
        }
    }

    public override function incrementCycle(): Void {
        var var4: Float;
        var cycle: Float = super.get_cycle();
        if (this.skills == null) {
            var4 = 0.0;
        } else {
            var4 = this.skills.length - 2;
        }
        if (cycle >= var4) {
            super.set_cycle(0);
        } else {
            super.set_cycle(super.get_cycle() + 1);
        }
    }

    public override function onExecute(): Bool {
        super.onExecute();
        this.owner._level.viewport.bumpDir(this.owner.dir, 0.5);
        var owner2: en.Hero = this.owner;
        var var45: Float = cast(super.get_curSkillInf().props.bump, Float) * this.owner.dir;
        if (owner2.life > 0 && !owner2.destroyed) {
            var var48: Int = (var45 > 0.0 ? 1 : -1);
            var var56: Float = 0.5 + (owner2.dx + owner2.bdx + (var45 < 0.0 ? -var45 : var45)) * 5.0;
            var var58: Float;
            if (owner2.get_pf() == null) {
                var58 = 0.0;
            } else {
                var var62: Float;
                var62 = owner2.cx + owner2.xr;
                var var64: Int;
                if (var48 == -1) {
                    var64 = owner2.get_pf().left;
                } else {
                    var pf: Platform;
                    pf = owner2.get_pf();
                    var64 = pf.left + pf.wid - 1 + 1;
                }
                var var71: Float;
                var71 = var62 - var64;
                var58 = (var71 < 0.0 ? -var71 : var71);
            }
            if (var56 < var58) {
                owner2.bump(var45, 0.0, true);
            }
        }
        var anyHit: Bool = false;
        var owner3: en.Hero = this.owner;
        var e: tool.Team.TeamIterator;
        if (owner3._team == null) {
            e = null;
        } else {
            var var76: tool.Team = owner3._team;
            e = var76.opponentsIterator.reset(var76);
        }
        while (e.hasNext()) {
            var e1: Entity;
            e1 = e.next();
            if (super.canHit(e1, null)) {
                this.hitFromWeapon(e1);
                anyHit = true;
            }
        }
        var var81: Float;
        if (this.skills == null) {
            var81 = 0.0;
        } else {
            var81 = this.skills.length - 2;
        }
        if (var81 == super.get_cycle()) {
            var owner4: en.Hero = this.owner;
            var var93: tool.Area;
            if (this.areas != null) {
                var93 = this.areas[super.get_cycle()];
            } else {
                var93 = null;
            }
            owner4.tryToKickGrenades(var93, this.item, (0.85 + Math.random() * 0.29999999999999993) * cast(this.itemInf.props.speed, Float), this.owner.getRelevantTierFor(this.item), null, () -> this.owner._level.lAudio.playEvent((cast hxd.Res.get_loader().loadCache("sfx/weapon/weapon_bumphield_block.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null));
        }
        return anyHit;
    }

    public override function hitFromWeapon(e: Entity, _cycle: Int = -1): Void {
        super.hitFromWeapon(e, _cycle);
        var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
        var shouldCrit: Bool;
        if (!super.isLastCycle()) {
            shouldCrit = e.affects[8].length > 0 || e.affects[15].length > 0;
        } else {
            shouldCrit = true;
        }
        atk.setTag(2, shouldCrit);
        tool.atk.AttackUtils.hit(atk, e);
        var var15: Float;
        if (this.skills == null) {
            var15 = 0.0;
        } else {
            var15 = this.skills.length - 2;
        }
        if (var15 == super.get_cycle()) {
            var owner2: en.Hero = this.owner;
            var var58: Int;
            if (e == null) {
                var58 = owner2.dir;
            } else {
                var58 = ((e.cx + e.xr) * 24.0 < (owner2.cx + owner2.xr) * 24.0 ? -1 : 1);
            }
            var propsScale: Float = cast(super.get_curSkillInf().props.scale, Float);
            e.bump(var58 * propsScale, 0.0, null);
        }
        if (shouldCrit && atk.isSuccess() && Std.is(e, en.Mob)) {
            if ((e.life <= 0 || e.destroyed) && this.item.hasAffix("GraphicViolence")) {
                if ((cast e : en.Mob).disableDeathSplatter == false) {
                    var i: Int;
                    i = 0;
                    var var83: Int;
                    var83 = 2 + Std.random(3);
                    while (i < var83) {
                        i++;
                        Splatter.singleHeavy(e);
                    }
                    Splatter.explosion(e);
                }
                this.owner._level.fx.radiusExplosion((e.cx + e.xr) * 24.0, (e.cy + e.yr) * 24.0 - e.hei * 0.5, this.legRadius, 4849664, 0.9);
                for (mob in (cast pr.Level.inlineL41(this.owner._level.entitiesByClass, 32068) : Array<en.Mob>)) {
                    var owner3: en.Hero;
                    owner3 = this.owner;
                    var var114: Float;
                    if (owner3 == null) {
                        var114 = 99999.0;
                    } else {
                        var var116: Float;
                        if (owner3 == null) {
                            var116 = 99999.0;
                        } else {
                            var var123: Float;
                            var123 = mob.cx + mob.xr - (owner3.cx + owner3.xr);
                            var var136: Float;
                            var136 = mob.cy + mob.yr - 0.020833333333333332 * mob.hei - (owner3.cy + owner3.yr - 0.020833333333333332 * owner3.hei);
                            var116 = var123 * var123 + var136 * var136;
                        }
                        var114 = Math.sqrt(var116);
                    }
                    if (var114 < this.legRadius && mob.canBeHitBy(this.owner) && this.owner._team != mob._team) {
                        mob.setAffectS(8, this.legStun);
                    }
                }
            }
            if ((cast e : en.Mob).disableDeathSplatter == false) {
                Splatter.singleHeavy(e);
                Splatter.explosion(e);
            }
        }
    }
}
