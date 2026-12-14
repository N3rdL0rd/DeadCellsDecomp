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
        var e: tool.Team.TeamIterator;
        var var10: tool.Area;
        var var18: Float;
        var relativeTo3: Entity;
        var cx2: Int;
        var cx3: Float;
        var xr2: Float;
        var var88: Float;
        var relativeTo2: Entity;
        var e1Cx: Int;
        var e1Cx2: Float;
        var e1Xr: Float;
        var var97: Float;
        var e1Radius: Float;
        var var99: Float;
        var widPx2: Float;
        var var110: Float;
        var relativeTo4: Entity;
        var cx4: Int;
        var cx5: Float;
        var xr3: Float;
        var var117: Float;
        var relativeTo5: Entity;
        var e1Cx3: Int;
        var e1Cx4: Float;
        var e1Xr2: Float;
        var var128: Float;
        var e1Radius2: Float;
        var var130: Float;
        var widPx3: Float;
        var var23: Bool;
        var var141: Float;
        var relativeTo6: Entity;
        var relativeTo7: Entity;
        var cy2: Int;
        var cy3: Float;
        var yr2: Float;
        var var157: Float;
        var relativeTo8: Entity;
        var relativeTo9: Entity;
        var cy4: Int;
        var cy5: Float;
        var yr3: Float;
        var var170: Float;
        var hei2: Float;
        var e1Cy: Int;
        var e1Cy2: Float;
        var e1Yr: Float;
        var var181: Float;
        var e1Hei: Float;
        var var185: Float;
        var e1Hei2: Float;
        var var189: Float;
        var widPx4: Float;
        var var25: Bool;
        var var201: Float;
        var relativeTo10: Entity;
        var relativeTo11: Entity;
        var cy6: Int;
        var cy7: Float;
        var yr4: Float;
        var var217: Float;
        var relativeTo12: Entity;
        var relativeTo13: Entity;
        var cy8: Int;
        var cy9: Float;
        var yr5: Float;
        var var230: Float;
        var hei3: Float;
        var e1Cy3: Int;
        var e1Cy4: Float;
        var e1Yr2: Float;
        var var241: Float;
        var e1Hei3: Float;
        var var245: Float;
        var e1Hei4: Float;
        var var249: Float;
        var widPx5: Float;
        var var80: Bool;
        var var263: Float;
        var relativeTo14: Entity;
        var cx6: Int;
        var cx7: Float;
        var xr4: Float;
        var var270: Float;
        var relativeTo15: Entity;
        var e1Cx5: Int;
        var e1Cx6: Float;
        var e1Xr3: Float;
        var var281: Float;
        var e1Radius3: Float;
        var var283: Float;
        var widPx6: Float;
        var var289: Float;
        var relativeTo16: Entity;
        var cx8: Int;
        var cx9: Float;
        var xr5: Float;
        var var296: Float;
        var relativeTo17: Entity;
        var e1Cx7: Int;
        var e1Cx8: Float;
        var e1Xr4: Float;
        var var307: Float;
        var e1Radius4: Float;
        var var309: Float;
        var widPx7: Float;
        var var314: Bool;
        var var316: Float;
        var relativeTo18: Entity;
        var relativeTo19: Entity;
        var cy10: Int;
        var cy11: Float;
        var yr6: Float;
        var var332: Float;
        var relativeTo20: Entity;
        var relativeTo21: Entity;
        var cy12: Int;
        var cy13: Float;
        var yr7: Float;
        var var345: Float;
        var hei4: Float;
        var e1Cy5: Int;
        var e1Cy6: Float;
        var e1Yr3: Float;
        var var356: Float;
        var e1Hei5: Float;
        var var360: Float;
        var e1Hei6: Float;
        var var364: Float;
        var heiPx2: Float;
        var var369: Bool;
        var var371: Float;
        var relativeTo22: Entity;
        var relativeTo23: Entity;
        var cy14: Int;
        var cy15: Float;
        var yr8: Float;
        var var387: Float;
        var relativeTo24: Entity;
        var relativeTo25: Entity;
        var cy16: Int;
        var cy17: Float;
        var yr9: Float;
        var var400: Float;
        var hei5: Float;
        var e1Cy7: Int;
        var e1Cy8: Float;
        var e1Yr4: Float;
        var var411: Float;
        var e1Hei7: Float;
        var var415: Float;
        var e1Hei8: Float;
        var var419: Float;
        var heiPx3: Float;
        var var17: Float;
        var relativeTo26: Entity;
        var cx10: Int;
        var cx11: Float;
        var xr6: Float;
        var var433: Float;
        var relativeTo27: Entity;
        var var444: Float;
        var relativeTo28: Entity;
        var relativeTo29: Entity;
        var cy18: Int;
        var cy19: Float;
        var yr10: Float;
        var var458: Float;
        var relativeTo30: Entity;
        var relativeTo31: Entity;
        var cy20: Int;
        var cy21: Float;
        var yr11: Float;
        var var472: Float;
        var hei6: Float;
        var e1Cx9: Int;
        var e1Cx10: Float;
        var e1Xr5: Float;
        var var486: Float;
        var e1Cy9: Int;
        var e1Cy10: Float;
        var e1Yr5: Float;
        var var492: Float;
        var e1Hei9: Float;
        var var496: Float;
        var widPx8: Float;
        var var509: Float;
        var e1Radius5: Float;
        var var511: Float;
        var widPx9: Float;
        var var513: Float;
        var e1Radius6: Float;
        var var524: Float;
        var relativeTo32: Entity;
        var cx12: Int;
        var cx13: Float;
        var xr7: Float;
        var var529: Float;
        var relativeTo33: Entity;
        var e1Cx11: Int;
        var e1Cx12: Float;
        var e1Xr6: Float;
        var var543: Float;
        var widPx10: Float;
        var var547: Float;
        var e1Radius7: Float;
        var var554: Float;
        var relativeTo34: Entity;
        var cx14: Int;
        var cx15: Float;
        var xr8: Float;
        var var559: Float;
        var relativeTo35: Entity;
        var e1Cx13: Int;
        var e1Cx14: Float;
        var e1Xr7: Float;
        var var571: Float;
        var widPx11: Float;
        var var577: Float;
        var e1Radius8: Float;
        var var582: Bool;
        var var585: Float;
        var relativeTo36: Entity;
        var relativeTo37: Entity;
        var cy22: Int;
        var cy23: Float;
        var yr12: Float;
        var var599: Float;
        var relativeTo38: Entity;
        var relativeTo39: Entity;
        var cy24: Int;
        var cy25: Float;
        var yr13: Float;
        var var613: Float;
        var hei7: Float;
        var e1Cy11: Int;
        var e1Cy12: Float;
        var e1Yr6: Float;
        var var627: Float;
        var e1Hei10: Float;
        var var631: Float;
        var heiPx4: Float;
        var var635: Float;
        var e1Radius9: Float;
        var var640: Bool;
        var var643: Float;
        var relativeTo40: Entity;
        var relativeTo41: Entity;
        var cy26: Int;
        var cy27: Float;
        var yr14: Float;
        var var657: Float;
        var relativeTo42: Entity;
        var relativeTo43: Entity;
        var cy28: Int;
        var cy29: Float;
        var yr15: Float;
        var var671: Float;
        var hei8: Float;
        var e1Cy13: Int;
        var e1Cy14: Float;
        var e1Yr7: Float;
        var var685: Float;
        var e1Hei11: Float;
        var var689: Float;
        var heiPx5: Float;
        var var693: Float;
        var e1Radius10: Float;
        var var720: Bool;
        var var31: LevelMap;
        var e1Cx15: Int;
        var e1Cy15: Int;
        var wid2: Int;
        var e1Cx16: Int;
        var var723: Int;
        var e1Cy16: Int;
        var var733: Bool;
        var cx16: Int;
        var cx17: Float;
        var xr9: Float;
        var var742: Int;
        var cy30: Int;
        var cy31: Float;
        var yr16: Float;
        var var748: Float;
        var hei9: Float;
        var var755: Int;
        var e1Cx17: Int;
        var e1Cx18: Float;
        var e1Xr8: Float;
        var var764: Int;
        var e1Cy17: Int;
        var e1Cy18: Float;
        var e1Yr8: Float;
        var var770: Float;
        var e1Hei12: Float;
        var var777: Int;
        var var778: Int;
        var var42: Int;
        var var43: Int;
        var var44: Int;
        var var780: LevelMap;
        var wid3: Int;
        var var799: Bool;
        var wid5: Int;
        var var35: LevelMap;
        var var818: Array<Int>;
        var var819: Int;
        var var821: Int;
        var var823: Int;
        var var50: Bool;
        var var866: LevelMap;
        var var868: Int;
        var wid6: Int;
        var var871: Int;
        var var52: Bool;
        var fastSpots2: Array<SpotFlags>;
        var var53: SpotFlags;
        var var879: Int;
        var var885: LevelMap;
        var wid7: Int;
        var var907: Bool;
        var wid8: Int;
        var var48: LevelMap;
        var var926: Array<Int>;
        var var927: Int;
        var var929: Int;
        var var931: Int;
        var var54: Bool;
        var var976: LevelMap;
        var var978: Int;
        var wid9: Int;
        var var981: Int;
        var var55: Bool;
        var fastSpots3: Array<SpotFlags>;
        var var986: SpotFlags;
        var var990: Int;
        var var995: Bool;
        var var998: Int;
        var var999: Int;
        var var1001: Int;
        var var1003: Int;
        var var1004: Bool;
        var var1005: Int;
        var var1006: Int;
        var var1007: Int;
        var var1008: Int;
        var var1010: Int;
        var var1014: Int;
        var var59: Int;
        var var60: Int;
        var var1015: Bool;
        var var62: Int;
        var var1018: LevelMap;
        var wid4: Int;
        var var1037: Bool;
        var wid10: Int;
        var var1051: LevelMap;
        var var1057: Array<Int>;
        var var1058: Int;
        var var1060: Int;
        var var1062: Int;
        var var68: Bool;
        var var1105: LevelMap;
        var var1107: Int;
        var wid11: Int;
        var var1110: Int;
        var var70: Bool;
        var fastSpots4: Array<SpotFlags>;
        var var1115: SpotFlags;
        var var1119: Int;
        var var1125: Int;
        var var1131: Int;
        var var1134: LevelMap;
        var wid12: Int;
        var var1156: Bool;
        var wid13: Int;
        var var1170: LevelMap;
        var var1176: Array<Int>;
        var var1177: Int;
        var var1179: Int;
        var var1181: Int;
        var var1225: Bool;
        var var1227: LevelMap;
        var var1229: Int;
        var wid14: Int;
        var var1232: Int;
        var var1235: Bool;
        var fastSpots5: Array<SpotFlags>;
        var var1238: SpotFlags;
        var var1242: Int;
        var var1248: Int;
        var var1252: Int;
        var var1253: Int;
        var var1254: Int;
        var var1255: Int;
        var var71: ((Int, Int) -> Bool);
        var var1259: Int;
        var var1260: Int;
        var var1262: Int;
        var var1264: Int;
        var var1265: Bool;
        var var1266: Int;
        var var1267: Int;
        var var1268: Int;
        var var1269: Int;
        var var1273: Int;
        var var1277: Int;
        var var1278: Int;
        var var1279: Int;
        var var1280: Bool;
        var var1283: Int;
        var var1285: Bool;
        var var1287: Int;
        var var1293: Int;
        var var1295: Bool;
        var var1297: Int;
        var e1Affects2: Array<Dynamic>;
        super.onBeforeCurSkillPrepare();
        var owner2: en.Hero = this.owner;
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
            if (e1CanBeHitBy) {
                if (this.areas != null) {
                    var10 = this.areas[super.get_cycle()];
                } else {
                    var10 = null;
                }
                if (e1.life > 0 && !e1.destroyed) {
                    if (e1.useRectHitbox) {
                        if (var10.isCircle) {
                            if (var10.relativeTo == null) {
                                var18 = var10.x;
                            } else {
                                relativeTo3 = var10.relativeTo;
                                cx2 = relativeTo3.cx;
                                cx3 = relativeTo3.cx;
                                xr2 = relativeTo3.xr;
                                var88 = (cx3 + relativeTo3.xr) * 24.0;
                                relativeTo2 = var10.relativeTo;
                                var18 = var88 + var10.x * var10.relativeTo.dir;
                            }
                            e1Cx = e1.cx;
                            e1Cx2 = e1.cx;
                            e1Xr = e1.xr;
                            var97 = (e1Cx2 + e1.xr) * 24.0;
                            e1Radius = e1.radius;
                            var99 = var97 - e1.radius;
                            widPx2 = var10.widPx;
                            if (var18 >= var99 - var10.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                if (var10.relativeTo == null) {
                                    var110 = var10.x;
                                } else {
                                    relativeTo4 = var10.relativeTo;
                                    cx4 = relativeTo4.cx;
                                    cx5 = relativeTo4.cx;
                                    xr3 = relativeTo4.xr;
                                    var117 = (cx5 + relativeTo4.xr) * 24.0;
                                    relativeTo5 = var10.relativeTo;
                                    var110 = var117 + var10.x * var10.relativeTo.dir;
                                }
                                e1Cx3 = e1.cx;
                                e1Cx4 = e1.cx;
                                e1Xr2 = e1.xr;
                                var128 = (e1Cx4 + e1.xr) * 24.0;
                                e1Radius2 = e1.radius;
                                var130 = var128 + e1.radius;
                                widPx3 = var10.widPx;
                                var23 = var110 < var130 + var10.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                var23 = false;
                            }
                            if (var23) {
                                if (var10.relativeTo == null) {
                                    var141 = var10.y;
                                } else {
                                    relativeTo6 = var10.relativeTo;
                                    if (var10.relativeTo.affects[0].length > 0) {
                                        relativeTo7 = var10.relativeTo;
                                        cy2 = relativeTo7.cy;
                                        cy3 = relativeTo7.cy;
                                        yr2 = relativeTo7.yr;
                                        var157 = (cy3 + relativeTo7.yr) * 24.0;
                                        relativeTo8 = var10.relativeTo;
                                        var141 = var157 - var10.relativeTo.hei * 0.5 + var10.y;
                                    } else {
                                        relativeTo9 = var10.relativeTo;
                                        cy4 = relativeTo9.cy;
                                        cy5 = relativeTo9.cy;
                                        yr3 = relativeTo9.yr;
                                        var170 = (cy5 + relativeTo9.yr) * 24.0;
                                        hei2 = relativeTo9.hei;
                                        var141 = var170 - relativeTo9.hei * 0.5 + var10.y;
                                    }
                                }
                                e1Cy = e1.cy;
                                e1Cy2 = e1.cy;
                                e1Yr = e1.yr;
                                var181 = (e1Cy2 + e1.yr) * 24.0;
                                e1Hei = e1.hei;
                                var185 = var181 - e1.hei * 0.5;
                                e1Hei2 = e1.hei;
                                var189 = var185 - e1.hei * 0.5;
                                widPx4 = var10.widPx;
                                var25 = var141 >= var189 - var10.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                var25 = false;
                            }
                            if (var25) {
                                if (var10.relativeTo == null) {
                                    var201 = var10.y;
                                } else {
                                    relativeTo10 = var10.relativeTo;
                                    if (var10.relativeTo.affects[0].length > 0) {
                                        relativeTo11 = var10.relativeTo;
                                        cy6 = relativeTo11.cy;
                                        cy7 = relativeTo11.cy;
                                        yr4 = relativeTo11.yr;
                                        var217 = (cy7 + relativeTo11.yr) * 24.0;
                                        relativeTo12 = var10.relativeTo;
                                        var201 = var217 - var10.relativeTo.hei * 0.5 + var10.y;
                                    } else {
                                        relativeTo13 = var10.relativeTo;
                                        cy8 = relativeTo13.cy;
                                        cy9 = relativeTo13.cy;
                                        yr5 = relativeTo13.yr;
                                        var230 = (cy9 + relativeTo13.yr) * 24.0;
                                        hei3 = relativeTo13.hei;
                                        var201 = var230 - relativeTo13.hei * 0.5 + var10.y;
                                    }
                                }
                                e1Cy3 = e1.cy;
                                e1Cy4 = e1.cy;
                                e1Yr2 = e1.yr;
                                var241 = (e1Cy4 + e1.yr) * 24.0;
                                e1Hei3 = e1.hei;
                                var245 = var241 - e1.hei * 0.5;
                                e1Hei4 = e1.hei;
                                var249 = var245 + e1.hei * 0.5;
                                widPx5 = var10.widPx;
                                var80 = var201 < var249 + var10.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                var80 = false;
                            }
                        } else {
                            if (var10.relativeTo == null) {
                                var263 = var10.x;
                            } else {
                                relativeTo14 = var10.relativeTo;
                                cx6 = relativeTo14.cx;
                                cx7 = relativeTo14.cx;
                                xr4 = relativeTo14.xr;
                                var270 = (cx7 + relativeTo14.xr) * 24.0;
                                relativeTo15 = var10.relativeTo;
                                var263 = var270 + var10.x * var10.relativeTo.dir;
                            }
                            e1Cx5 = e1.cx;
                            e1Cx6 = e1.cx;
                            e1Xr3 = e1.xr;
                            var281 = (e1Cx6 + e1.xr) * 24.0;
                            e1Radius3 = e1.radius;
                            var283 = var281 - e1.radius;
                            widPx6 = var10.widPx;
                            if (var263 >= var283 - var10.widPx * 0.5) {
                                if (var10.relativeTo == null) {
                                    var289 = var10.x;
                                } else {
                                    relativeTo16 = var10.relativeTo;
                                    cx8 = relativeTo16.cx;
                                    cx9 = relativeTo16.cx;
                                    xr5 = relativeTo16.xr;
                                    var296 = (cx9 + relativeTo16.xr) * 24.0;
                                    relativeTo17 = var10.relativeTo;
                                    var289 = var296 + var10.x * var10.relativeTo.dir;
                                }
                                e1Cx7 = e1.cx;
                                e1Cx8 = e1.cx;
                                e1Xr4 = e1.xr;
                                var307 = (e1Cx8 + e1.xr) * 24.0;
                                e1Radius4 = e1.radius;
                                var309 = var307 + e1.radius;
                                widPx7 = var10.widPx;
                                var314 = var289 < var309 + var10.widPx * 0.5;
                            } else {
                                var314 = false;
                            }
                            if (var314) {
                                if (var10.relativeTo == null) {
                                    var316 = var10.y;
                                } else {
                                    relativeTo18 = var10.relativeTo;
                                    if (var10.relativeTo.affects[0].length > 0) {
                                        relativeTo19 = var10.relativeTo;
                                        cy10 = relativeTo19.cy;
                                        cy11 = relativeTo19.cy;
                                        yr6 = relativeTo19.yr;
                                        var332 = (cy11 + relativeTo19.yr) * 24.0;
                                        relativeTo20 = var10.relativeTo;
                                        var316 = var332 - var10.relativeTo.hei * 0.5 + var10.y;
                                    } else {
                                        relativeTo21 = var10.relativeTo;
                                        cy12 = relativeTo21.cy;
                                        cy13 = relativeTo21.cy;
                                        yr7 = relativeTo21.yr;
                                        var345 = (cy13 + relativeTo21.yr) * 24.0;
                                        hei4 = relativeTo21.hei;
                                        var316 = var345 - relativeTo21.hei * 0.5 + var10.y;
                                    }
                                }
                                e1Cy5 = e1.cy;
                                e1Cy6 = e1.cy;
                                e1Yr3 = e1.yr;
                                var356 = (e1Cy6 + e1.yr) * 24.0;
                                e1Hei5 = e1.hei;
                                var360 = var356 - e1.hei * 0.5;
                                e1Hei6 = e1.hei;
                                var364 = var360 - e1.hei * 0.5;
                                heiPx2 = var10.heiPx;
                                var369 = var316 >= var364 - var10.heiPx * 0.5;
                            } else {
                                var369 = false;
                            }
                            if (var369) {
                                if (var10.relativeTo == null) {
                                    var371 = var10.y;
                                } else {
                                    relativeTo22 = var10.relativeTo;
                                    if (var10.relativeTo.affects[0].length > 0) {
                                        relativeTo23 = var10.relativeTo;
                                        cy14 = relativeTo23.cy;
                                        cy15 = relativeTo23.cy;
                                        yr8 = relativeTo23.yr;
                                        var387 = (cy15 + relativeTo23.yr) * 24.0;
                                        relativeTo24 = var10.relativeTo;
                                        var371 = var387 - var10.relativeTo.hei * 0.5 + var10.y;
                                    } else {
                                        relativeTo25 = var10.relativeTo;
                                        cy16 = relativeTo25.cy;
                                        cy17 = relativeTo25.cy;
                                        yr9 = relativeTo25.yr;
                                        var400 = (cy17 + relativeTo25.yr) * 24.0;
                                        hei5 = relativeTo25.hei;
                                        var371 = var400 - relativeTo25.hei * 0.5 + var10.y;
                                    }
                                }
                                e1Cy7 = e1.cy;
                                e1Cy8 = e1.cy;
                                e1Yr4 = e1.yr;
                                var411 = (e1Cy8 + e1.yr) * 24.0;
                                e1Hei7 = e1.hei;
                                var415 = var411 - e1.hei * 0.5;
                                e1Hei8 = e1.hei;
                                var419 = var415 + e1.hei * 0.5;
                                heiPx3 = var10.heiPx;
                                var80 = var371 < var419 + var10.heiPx * 0.5;
                            } else {
                                var80 = false;
                            }
                        }
                    } else {
                        if (var10.isCircle) {
                            if (var10.relativeTo == null) {
                                var17 = var10.x;
                            } else {
                                relativeTo26 = var10.relativeTo;
                                cx10 = relativeTo26.cx;
                                cx11 = relativeTo26.cx;
                                xr6 = relativeTo26.xr;
                                var433 = cx11 + relativeTo26.xr;
                                relativeTo27 = var10.relativeTo;
                                var17 = var433 * 24.0 + var10.x * var10.relativeTo.dir;
                            }
                            if (var10.relativeTo == null) {
                                var444 = var10.y;
                            } else {
                                relativeTo28 = var10.relativeTo;
                                if (var10.relativeTo.affects[0].length > 0) {
                                    relativeTo29 = var10.relativeTo;
                                    cy18 = relativeTo29.cy;
                                    cy19 = relativeTo29.cy;
                                    yr10 = relativeTo29.yr;
                                    var458 = cy19 + relativeTo29.yr;
                                    relativeTo30 = var10.relativeTo;
                                    var444 = var458 * 24.0 - var10.relativeTo.hei * 0.5 + var10.y;
                                } else {
                                    relativeTo31 = var10.relativeTo;
                                    cy20 = relativeTo31.cy;
                                    cy21 = relativeTo31.cy;
                                    yr11 = relativeTo31.yr;
                                    var472 = cy21 + relativeTo31.yr;
                                    hei6 = relativeTo31.hei;
                                    var444 = var472 * 24.0 - relativeTo31.hei * 0.5 + var10.y;
                                }
                            }
                            e1Cx9 = e1.cx;
                            e1Cx10 = e1.cx;
                            e1Xr5 = e1.xr;
                            var486 = (e1Cx10 + e1.xr) * 24.0;
                            e1Cy9 = e1.cy;
                            e1Cy10 = e1.cy;
                            e1Yr5 = e1.yr;
                            var492 = (e1Cy10 + e1.yr) * 24.0;
                            e1Hei9 = e1.hei;
                            var496 = var492 - e1.hei * 0.5;
                            widPx8 = var10.widPx;
                            var509 = var10.widPx / 24.0 * 24.0 * 0.5;
                            e1Radius5 = e1.radius;
                            var511 = var509 + e1.radius;
                            widPx9 = var10.widPx;
                            var513 = var10.widPx / 24.0;
                            e1Radius6 = e1.radius;
                            var80 = (var17 - var486) * (var17 - var486) + (var444 - var496) * (var444 - var496) <= var511 * (var513 * 24.0 * 0.5 + e1.radius);
                        } else {
                            if (var10.relativeTo == null) {
                                var524 = var10.x;
                            } else {
                                relativeTo32 = var10.relativeTo;
                                cx12 = relativeTo32.cx;
                                cx13 = relativeTo32.cx;
                                xr7 = relativeTo32.xr;
                                var529 = cx13 + relativeTo32.xr;
                                relativeTo33 = var10.relativeTo;
                                var524 = var529 * 24.0 + var10.x * var10.relativeTo.dir;
                            }
                            e1Cx11 = e1.cx;
                            e1Cx12 = e1.cx;
                            e1Xr6 = e1.xr;
                            var543 = (e1Cx12 + e1.xr) * 24.0;
                            widPx10 = var10.widPx;
                            var547 = var524 - var10.widPx * 0.5;
                            e1Radius7 = e1.radius;
                            if (var543 >= var547 - e1.radius * 0.75) {
                                if (var10.relativeTo == null) {
                                    var554 = var10.x;
                                } else {
                                    relativeTo34 = var10.relativeTo;
                                    cx14 = relativeTo34.cx;
                                    cx15 = relativeTo34.cx;
                                    xr8 = relativeTo34.xr;
                                    var559 = cx15 + relativeTo34.xr;
                                    relativeTo35 = var10.relativeTo;
                                    var554 = var559 * 24.0 + var10.x * var10.relativeTo.dir;
                                }
                                e1Cx13 = e1.cx;
                                e1Cx14 = e1.cx;
                                e1Xr7 = e1.xr;
                                var571 = e1Cx14 + e1.xr;
                                widPx11 = var10.widPx;
                                var577 = var554 + var10.widPx * 0.5;
                                e1Radius8 = e1.radius;
                                var582 = var571 * 24.0 < var577 + e1.radius * 0.75;
                            } else {
                                var582 = false;
                            }
                            if (var582) {
                                if (var10.relativeTo == null) {
                                    var585 = var10.y;
                                } else {
                                    relativeTo36 = var10.relativeTo;
                                    if (var10.relativeTo.affects[0].length > 0) {
                                        relativeTo37 = var10.relativeTo;
                                        cy22 = relativeTo37.cy;
                                        cy23 = relativeTo37.cy;
                                        yr12 = relativeTo37.yr;
                                        var599 = cy23 + relativeTo37.yr;
                                        relativeTo38 = var10.relativeTo;
                                        var585 = var599 * 24.0 - var10.relativeTo.hei * 0.5 + var10.y;
                                    } else {
                                        relativeTo39 = var10.relativeTo;
                                        cy24 = relativeTo39.cy;
                                        cy25 = relativeTo39.cy;
                                        yr13 = relativeTo39.yr;
                                        var613 = cy25 + relativeTo39.yr;
                                        hei7 = relativeTo39.hei;
                                        var585 = var613 * 24.0 - relativeTo39.hei * 0.5 + var10.y;
                                    }
                                }
                                e1Cy11 = e1.cy;
                                e1Cy12 = e1.cy;
                                e1Yr6 = e1.yr;
                                var627 = (e1Cy12 + e1.yr) * 24.0;
                                e1Hei10 = e1.hei;
                                var631 = var627 - e1.hei * 0.5;
                                heiPx4 = var10.heiPx;
                                var635 = var585 - var10.heiPx * 0.5;
                                e1Radius9 = e1.radius;
                                var640 = var631 >= var635 - e1.radius * 0.75;
                            } else {
                                var640 = false;
                            }
                            if (var640) {
                                if (var10.relativeTo == null) {
                                    var643 = var10.y;
                                } else {
                                    relativeTo40 = var10.relativeTo;
                                    if (var10.relativeTo.affects[0].length > 0) {
                                        relativeTo41 = var10.relativeTo;
                                        cy26 = relativeTo41.cy;
                                        cy27 = relativeTo41.cy;
                                        yr14 = relativeTo41.yr;
                                        var657 = cy27 + relativeTo41.yr;
                                        relativeTo42 = var10.relativeTo;
                                        var643 = var657 * 24.0 - var10.relativeTo.hei * 0.5 + var10.y;
                                    } else {
                                        relativeTo43 = var10.relativeTo;
                                        cy28 = relativeTo43.cy;
                                        cy29 = relativeTo43.cy;
                                        yr15 = relativeTo43.yr;
                                        var671 = cy29 + relativeTo43.yr;
                                        hei8 = relativeTo43.hei;
                                        var643 = var671 * 24.0 - relativeTo43.hei * 0.5 + var10.y;
                                    }
                                }
                                e1Cy13 = e1.cy;
                                e1Cy14 = e1.cy;
                                e1Yr7 = e1.yr;
                                var685 = (e1Cy14 + e1.yr) * 24.0;
                                e1Hei11 = e1.hei;
                                var689 = var685 - e1.hei * 0.5;
                                heiPx5 = var10.heiPx;
                                var693 = var643 + var10.heiPx * 0.5;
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
            if (var80) {
                var owner4: en.Hero = this.owner;
                var is2: Bool = Std.is(e1, en.inter.Door);
                if (!is2 && !Std.is(e1, en.active.EtheralDoorSocle)) {
                    var720 = false;
                } else {
                    if (owner4._level == null) {
                        var31 = null;
                    } else {
                        var31 = owner4._level.map;
                    }
                    e1Cx15 = e1.cx;
                    e1Cy15 = e1.cy;
                    if (e1Cx15 >= 0 && e1Cx15 < var31.wid && e1Cy15 >= 0 && e1Cy15 < var31.hei) {
                        wid2 = var31.wid;
                        var720 = var31.collisions[e1Cx15 + e1Cy15 * var31.wid] & 1 != 0;
                    } else {
                        var720 = true;
                    }
                }
                if (var720) {
                    e1Cx16 = e1.cx;
                    var723 = e1.cx - 1;
                    e1Cy16 = e1.cy;
                    var733 = owner4.sightCheckCase(var723, e1.cy, false, null) || owner4.sightCheckCase(e1.cx + 1, e1.cy, false, null);
                } else {
                    cx16 = owner4.cx;
                    cx17 = owner4.cx;
                    xr9 = owner4.xr;
                    var742 = Std.int((cx17 + owner4.xr) * 24.0 / 24.0);
                    cy30 = owner4.cy;
                    cy31 = owner4.cy;
                    yr16 = owner4.yr;
                    var748 = (cy31 + owner4.yr) * 24.0;
                    hei9 = owner4.hei;
                    var755 = Std.int((var748 - owner4.hei * 0.5) / 24.0);
                    e1Cx17 = e1.cx;
                    e1Cx18 = e1.cx;
                    e1Xr8 = e1.xr;
                    var764 = Std.int((e1Cx18 + e1.xr) * 24.0 / 24.0);
                    e1Cy17 = e1.cy;
                    e1Cy18 = e1.cy;
                    e1Yr8 = e1.yr;
                    var770 = (e1Cy18 + e1.yr) * 24.0;
                    e1Hei12 = e1.hei;
                    var777 = Std.int((var770 - e1.hei * 0.5) / 24.0);
                    if (null != null) {
                        var778 = var742;
                        var42 = var755;
                        var43 = var764;
                        var44 = var777;
                        if (owner4._level == null) {
                            var780 = null;
                        } else {
                            var780 = owner4._level.map;
                        }
                        if (var742 >= 0 && var742 < var780.wid && var755 >= 0 && var755 < var780.hei) {
                            if (var742 >= 0 && var742 < var780.wid && var755 >= 0 && var755 < var780.hei) {
                                wid3 = var780.wid;
                                var799 = var780.collisions[var742 + var755 * var780.wid] & 1 != 0;
                            } else {
                                var799 = true;
                            }
                            if (var799) {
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
                        if (!var50) {
                            if (owner4._level == null) {
                                var866 = null;
                            } else {
                                var866 = owner4._level.map;
                            }
                            var868 = cast(null, Int);
                            wid6 = var866.wid;
                            var871 = var742 + var755 * var866.wid;
                            if (var871 >= var866.fastSpots.length) {
                                var52 = false;
                            } else {
                                fastSpots2 = cast var866.fastSpots;
                                var53 = var866.fastSpots[var871];
                                if (var53 != null) {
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
                        if (var52) {
                            if (owner4._level == null) {
                                var885 = null;
                            } else {
                                var885 = owner4._level.map;
                            }
                            if (var764 >= 0 && var764 < var885.wid && var777 >= 0 && var777 < var885.hei) {
                                if (var764 >= 0 && var764 < var885.wid && var777 >= 0 && var777 < var885.hei) {
                                    wid7 = var885.wid;
                                    var907 = var885.collisions[var764 + var777 * var885.wid] & 1 != 0;
                                } else {
                                    var907 = true;
                                }
                                if (var907) {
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
                            if (!var54) {
                                if (owner4._level == null) {
                                    var976 = null;
                                } else {
                                    var976 = owner4._level.map;
                                }
                                var978 = cast(null, Int);
                                wid9 = var976.wid;
                                var981 = var764 + var777 * var976.wid;
                                if (var981 >= var976.fastSpots.length) {
                                    var55 = false;
                                } else {
                                    fastSpots3 = cast var976.fastSpots;
                                    var986 = var976.fastSpots[var981];
                                    if (var986 != null) {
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
                            var998 = var777 - var755;
                            var999 = var764 - var742;
                            var1001 = (var998 < 0 ? -var998 : var998);
                            var1003 = (var999 < 0 ? -var999 : var999);
                            var1004 = var1001 > var1003;
                            if (var1001 > var1003) {
                                var778 = var755;
                                var42 = var742;
                                var43 = var777;
                                var44 = var764;
                            }
                            if (var43 < var778) {
                                var1005 = var778;
                                var778 = var43;
                                var43 = var1005;
                                var1006 = var42;
                                var42 = var44;
                                var44 = var1006;
                            }
                            var1007 = var43 - var778;
                            var1008 = var44 - var42;
                            var1010 = Math.floor((var44 - var42 < 0 ? -var1008 : var1008));
                            var1014 = Math.floor(var1007 / 2.0);
                            var59 = var42;
                            var60 = (var42 < var44 ? 1 : -1);
                            var1015 = true;
                            if (var1004) {
                                var62 = var43 + 1;
                                for (var1016 in var778...var62) {
                                    if (owner4._level == null) {
                                        var1018 = null;
                                    } else {
                                        var1018 = owner4._level.map;
                                    }
                                    if (var59 >= 0 && var59 < var1018.wid && var1016 >= 0 && var1016 < var1018.hei) {
                                        if (var59 >= 0 && var59 < var1018.wid && var1016 >= 0 && var1016 < var1018.hei) {
                                            wid4 = var1018.wid;
                                            var1037 = var1018.collisions[var59 + var1016 * var1018.wid] & 1 != 0;
                                        } else {
                                            var1037 = true;
                                        }
                                        if (var1037) {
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
                                    if (!var68) {
                                        if (owner4._level == null) {
                                            var1105 = null;
                                        } else {
                                            var1105 = owner4._level.map;
                                        }
                                        var1107 = cast(null, Int);
                                        wid11 = var1105.wid;
                                        var1110 = var59 + var1016 * var1105.wid;
                                        if (var1110 >= var1105.fastSpots.length) {
                                            var70 = false;
                                        } else {
                                            fastSpots4 = cast var1105.fastSpots;
                                            var1115 = var1105.fastSpots[var1110];
                                            if (var1115 != null) {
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
                                    var1125 = var1014 - var1010;
                                    var1014 = var1125;
                                    if (var1125 < 0) {
                                        var59 += var60;
                                        var1014 += var1007;
                                    }
                                }
                            } else {
                                var1131 = var43 + 1;
                                for (var1132 in var778...var1131) {
                                    if (owner4._level == null) {
                                        var1134 = null;
                                    } else {
                                        var1134 = owner4._level.map;
                                    }
                                    if (var1132 >= 0 && var1132 < var1134.wid && var59 >= 0 && var59 < var1134.hei) {
                                        if (var1132 >= 0 && var1132 < var1134.wid && var59 >= 0 && var59 < var1134.hei) {
                                            wid12 = var1134.wid;
                                            var1156 = var1134.collisions[var1132 + var59 * var1134.wid] & 1 != 0;
                                        } else {
                                            var1156 = true;
                                        }
                                        if (var1156) {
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
                                    if (!var1225) {
                                        if (owner4._level == null) {
                                            var1227 = null;
                                        } else {
                                            var1227 = owner4._level.map;
                                        }
                                        var1229 = cast(null, Int);
                                        wid14 = var1227.wid;
                                        var1232 = var1132 + var59 * var1227.wid;
                                        if (var1232 >= var1227.fastSpots.length) {
                                            var1235 = false;
                                        } else {
                                            fastSpots5 = cast var1227.fastSpots;
                                            var1238 = var1227.fastSpots[var1232];
                                            if (var1238 != null) {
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
                        var1252 = var742;
                        var1253 = var755;
                        var1254 = var764;
                        var1255 = var777;
                        if (false) {
                            var71 = owner4.isPositionEmptyWithoutOneWay;
                        } else {
                            var71 = owner4.isPositionEmpty;
                        }
                        if (var71(var742, var755) && var71(var764, var777)) {
                            var1259 = var777 - var755;
                            var1260 = var764 - var742;
                            var1262 = (var1259 < 0 ? -var1259 : var1259);
                            var1264 = (var1260 < 0 ? -var1260 : var1260);
                            var1265 = var1262 > var1264;
                            if (var1262 > var1264) {
                                var1252 = var755;
                                var1253 = var742;
                                var1254 = var777;
                                var1255 = var764;
                            }
                            if (var1254 < var1252) {
                                var1266 = var1252;
                                var1252 = var1254;
                                var1254 = var1266;
                                var1267 = var1253;
                                var1253 = var1255;
                                var1255 = var1267;
                            }
                            var1268 = var1254 - var1252;
                            var1269 = var1255 - var1253;
                            var1273 = Math.floor((var1255 - var1253 < 0 ? -var1269 : var1269));
                            var1277 = Math.floor(var1268 / 2.0);
                            var1278 = var1253;
                            var1279 = (var1253 < var1255 ? 1 : -1);
                            var1280 = true;
                            if (var1265) {
                                var1283 = var1254 + 1;
                                for (var1284 in var1252...var1283) {
                                    var1285 = var71(var1278, var1284);
                                    if (!var1285) {
                                        var1280 = false;
                                        break;
                                    }
                                    var1287 = var1277 - var1273;
                                    var1277 = var1287;
                                    if (var1287 < 0) {
                                        var1278 += var1279;
                                        var1277 += var1268;
                                    }
                                }
                            } else {
                                var1293 = var1254 + 1;
                                for (var1294 in var1252...var1293) {
                                    var1295 = var71(var1294, var1278);
                                    if (!var1295) {
                                        var1280 = false;
                                        break;
                                    }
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
        var var58: Float;
        var var62: Float;
        var var64: Int;
        var pf: Platform;
        var var71: Float;
        var e: tool.Team.TeamIterator;
        var e1: Entity;
        var var81: Float;
        var var93: tool.Area;
        super.onExecute();
        this.owner._level.viewport.bumpDir(this.owner.dir, 0.5);
        var owner2: en.Hero = this.owner;
        var var45: Float = cast(super.get_curSkillInf().props.bump, Float) * this.owner.dir;
        if (owner2.life > 0 && !owner2.destroyed) {
            var var48: Int = (var45 > 0.0 ? 1 : -1);
            var var56: Float = 0.5 + (owner2.dx + owner2.bdx + (var45 < 0.0 ? -var45 : var45)) * 5.0;
            if (owner2.get_pf() == null) {
                var58 = 0.0;
            } else {
                var62 = owner2.cx + owner2.xr;
                if (var48 == -1) {
                    var64 = owner2.get_pf().left;
                } else {
                    pf = owner2.get_pf();
                    var64 = pf.left + pf.wid - 1 + 1;
                }
                var71 = var62 - var64;
                var58 = (var71 < 0.0 ? -var71 : var71);
            }
            if (var56 < var58) {
                owner2.bump(var45, 0.0, true);
            }
        }
        var anyHit: Bool = false;
        var owner3: en.Hero = this.owner;
        if (owner3._team == null) {
            e = null;
        } else {
            var var76: tool.Team = owner3._team;
            e = var76.opponentsIterator.reset(var76);
        }
        while (e.hasNext()) {
            e1 = e.next();
            if (super.canHit(e1, null)) {
                this.hitFromWeapon(e1);
                anyHit = true;
            }
        }
        if (this.skills == null) {
            var81 = 0.0;
        } else {
            var81 = this.skills.length - 2;
        }
        if (var81 == super.get_cycle()) {
            var owner4: en.Hero = this.owner;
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
        var shouldCrit: Bool;
        var var15: Float;
        var var58: Int;
        var i: Int;
        var var83: Int;
        var owner3: en.Hero;
        var var114: Float;
        var var116: Float;
        var var123: Float;
        var var136: Float;
        super.hitFromWeapon(e, _cycle);
        var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
        if (!super.isLastCycle()) {
            shouldCrit = e.affects[8].length > 0 || e.affects[15].length > 0;
        } else {
            shouldCrit = true;
        }
        atk.setTag(2, shouldCrit);
        tool.atk.AttackUtils.hit(atk, e);
        if (this.skills == null) {
            var15 = 0.0;
        } else {
            var15 = this.skills.length - 2;
        }
        if (var15 == super.get_cycle()) {
            var owner2: en.Hero = this.owner;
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
                    i = 0;
                    var83 = 2 + Std.random(3);
                    while (i < var83) {
                        i++;
                        Splatter.singleHeavy(e);
                    }
                    Splatter.explosion(e);
                }
                this.owner._level.fx.radiusExplosion((e.cx + e.xr) * 24.0, (e.cy + e.yr) * 24.0 - e.hei * 0.5, this.legRadius, 4849664, 0.9);
                for (mob in (cast pr.Level.inlineL41(this.owner._level.entitiesByClass, 32068) : Array<en.Mob>)) {
                    owner3 = this.owner;
                    if (owner3 == null) {
                        var114 = 99999.0;
                    } else {
                        if (owner3 == null) {
                            var116 = 99999.0;
                        } else {
                            var123 = mob.cx + mob.xr - (owner3.cx + owner3.xr);
                            var136 = mob.cy + mob.yr - 0.020833333333333332 * mob.hei - (owner3.cy + owner3.yr - 0.020833333333333332 * owner3.hei);
                            var116 = var123 * var123 + var136 * var136;
                        }
                        var114 = Math.sqrt(var116);
                    }
                    if (var114 < this.legRadius && mob.canBeHitBy(this.owner) && this.owner._team != mob._team) {
                        mob.setAffectS(8, this.legStun, 0.0, null);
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
