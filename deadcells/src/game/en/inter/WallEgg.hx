// This file has been completely decompiled.
package en.inter;

import level.LevelMap;
import level.LevelTypes.Mob as Pkg_level_LevelTypes_Mob;
import level.LevelTypes.SpotFlags;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
import libs.misc.Bresenham;
import light.LightedLayers;

enum __ClosureCtx_10810 {
    Ctx(arg0: Array<Dynamic>, arg1: haxe.ds.IntMap<Dynamic>, arg2: en.inter.WallEgg);
}

class WallEgg extends en.Interactive {
    public static var HATCH_DURATION: Float = 0.7;
    public static var __eclids: Array<Int> = [35915, 47977, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.inter.WallEgg);

    public var links: Array<HSprite>;
    public var gibs: Array<{ var e: HSprite; var sy: Float; }>;
    public var veins: Array<HSprite>;
    public var core2: HSprite;
    public var mobData: Pkg_level_LevelTypes_Mob;

    public function new(l: pr.Level, cx: Int, cy: Int, m: Pkg_level_LevelTypes_Mob) {
        super(l, cx, cy);
        this.mobData = m;
        this.hei = 26.400000000000002;
        this.radius = this.hei * 0.5;
        this.hasGravity = false;
        super.set_targetable(false);
        var dh: tool.DecisionHelper<h2d.col.IPoint> = new tool.DecisionHelper<h2d.col.IPoint>((cast Bresenham.getDisc(cx, cy, 9) : Array<h2d.col.IPoint>));
        dh.keepOnly(function(element1) {
            var var165: Bool;
            if (!(((this._level == null ? null : this._level.map)).hasColl(element1.x, element1.y))) {
                var var34: Bool;
                if (!(((this._level == null ? null : this._level.map)).hasColl((element1.x - 1), element1.y))) {
                    var34 = ((this._level == null ? null : this._level.map)).hasColl((element1.x + 1), element1.y);
                } else {
                    var34 = true;
                }
                var var37: Bool;
                if (!var34) {
                    var37 = ((this._level == null ? null : this._level.map)).hasColl(element1.x, (element1.y - 1));
                } else {
                    var37 = true;
                }
                if (!var37) {
                    var165 = ((this._level == null ? null : this._level.map)).hasColl(element1.x, (element1.y + 1));
                } else {
                    var165 = true;
                }
            } else {
                var165 = false;
            }
            return var165;
        });
        for (e in (cast pr.Level.inlineL41(this._level.entitiesByClass, 35915) : Array<en.inter.WallEgg>)) {
            if (e != this) {
                dh.remove(function(element2) return element2.x == e.cx && element2.y == e.cy);
            }
        }
        dh.remove(function(element3) {
            var y5: Int = element3.y;
            return ((this._level == null ? null : this._level.map)).getGroundY(element3.x, y5) - y5 > 7;
        });
        dh.score(function(element4) {
            var var258: LevelMap = (this._level == null ? null : this._level.map);
            var x5: Int = element4.x;
            var y6: Int = element4.y;
            var var264: Int;
            if (this._level == null) {
                var264 = -1;
            } else {
                var var266: LevelMap = (this._level == null ? null : this._level.map);
                var cx2: Int = this.cx;
                var cy2: Int = this.cy;
                var264 = ((cx2 >= 0 && cx2 < var266.wid && cy2 >= 0 && cy2 < var266.hei ? var266.cellToRoom[cx2 + cy2 * var266.wid] : -1));
            }
            return ((x5 >= 0 && x5 < var258.wid && y6 >= 0 && y6 < var258.hei ? var258.cellToRoom[x5 + y6 * var258.wid] : -1)) != var264 ? -10.0 : 0.0;
        });
        dh.score(function(element5) return this.sightCheckCase(element5.x, element5.y, (null : Null<Int>)) ? 10.0 : 0.0);
        dh.score(function(element6) {
            return ((this._level == null ? null : this._level.map)).hasColl(element6.x, (element6.y + 1)) ? 2.0 : 0.0;
        });
        dh.score(function(element7) {
            var var481: Float;
            if (((this._level == null ? null : this._level.map)).hasColl((element7.x - 1), element7.y)) {
                var var420: LevelMap = (this._level == null ? null : this._level.map);
                var var424: Int = element7.x - 1;
                var y8: Int = element7.y;
                var var479: Bool;
                if (var424 >= 0 && var424 < var420.wid && y8 >= 0 && y8 < var420.hei) {
                    if (var420.collisions[var424 + y8 * var420.wid] & 8 != 0) {
                        if (var420.hasColl(var424, y8 + 1)) {
                            var479 = ({ var probeY: Int = y8 - 1; var424 >= 0 && var424 < var420.wid && probeY >= 0 && probeY < var420.hei && var420.collisions[var424 + probeY * var420.wid] & 512 != 0; });
                        } else {
                            var479 = true;
                        }
                    } else {
                        var479 = false;
                    }
                } else {
                    var479 = false;
                }
                var481 = (!var479 ? 6.0 : 4.0);
            } else {
                var481 = 0.0;
            }
            return var481;
        });
        dh.score(function(element8) {
            var var592: Float;
            if (((this._level == null ? null : this._level.map)).hasColl((element8.x + 1), element8.y)) {
                var var531: LevelMap = (this._level == null ? null : this._level.map);
                var var535: Int = element8.x + 1;
                var y10: Int = element8.y;
                var var590: Bool;
                if (var535 >= 0 && var535 < var531.wid && y10 >= 0 && y10 < var531.hei) {
                    if (var531.collisions[var535 + y10 * var531.wid] & 8 != 0) {
                        if (var531.hasColl(var535, y10 + 1)) {
                            var590 = ({ var probeY: Int = y10 - 1; var535 >= 0 && var535 < var531.wid && probeY >= 0 && probeY < var531.hei && var531.collisions[var535 + probeY * var531.wid] & 512 != 0; });
                        } else {
                            var590 = true;
                        }
                    } else {
                        var590 = false;
                    }
                } else {
                    var590 = false;
                }
                var592 = (!var590 ? 6.0 : 4.0);
            } else {
                var592 = 0.0;
            }
            return var592;
        });
        dh.score(function(element9) {
            var var703: Float;
            if (((this._level == null ? null : this._level.map)).hasColl(element9.x, (element9.y - 1))) {
                var var642: LevelMap = (this._level == null ? null : this._level.map);
                var x8: Int = element9.x;
                var var647: Int = element9.y - 1;
                var var701: Bool;
                if (x8 >= 0 && x8 < var642.wid && var647 >= 0 && var647 < var642.hei) {
                    if (var642.collisions[x8 + var647 * var642.wid] & 8 != 0) {
                        if (var642.hasColl(x8, var647 + 1)) {
                            var701 = ({ var probeY: Int = var647 - 1; x8 >= 0 && x8 < var642.wid && probeY >= 0 && probeY < var642.hei && var642.collisions[x8 + probeY * var642.wid] & 512 != 0; });
                        } else {
                            var701 = true;
                        }
                    } else {
                        var701 = false;
                    }
                } else {
                    var701 = false;
                }
                var703 = (!var701 ? 6.0 : 4.0);
            } else {
                var703 = 0.0;
            }
            return var703;
        });
        dh.score(function(element10) {
            var var731: Float = this.cx + this.xr;
            var var737: Float = this.cy + this.yr - 0.020833333333333332 * this.hei;
            var var741: Float = element10.x + 0.5;
            var var744: Float = element10.y + 0.5;
            return -Math.sqrt((var731 - var741) * (var731 - var741) + (var737 - var744) * (var737 - var744)) / 5.0;
        });
        var pt: h2d.col.IPoint = dh.getBest();
        if (pt != null) {
            super.setPosCase(pt.x, pt.y, null, null);
        }
    }

    public override function initGfx(): Void {
        super.initGfx();
        var c: Int = 5725240;
        super.initSprite(Assets.gameElements, (this.mobData == null ? "wallEggOpen" : "wallEgg"), 0.5, 0.5, Const.DP_FOREGROUND, null, null, null);
        this.spr.blendMode = h2d.BlendMode.None;
        this._level.lDisp.applyLayerConf(this.spr, "MainFrontWalls");
        var spr2: HSprite = this.spr;
        var var100: Float = Math.random() * 6.28;
        spr2.posChanged = true;
        spr2.rotation = var100;
        super.colorize(c, null);
        var assetsGameElements2: SpriteLib = Assets.gameElements;
        var var105: String = (this.mobData == null ? "wallEggOpen" : "wallEgg");
        if (var105 == null || 0 < 0 || !assetsGameElements2.groups.exists(var105) || (assetsGameElements2.groups.get(var105) : LibGroup).frames.length <= 0) {
            throw "Unknown group " + var105;
        }
        var var110: LibGroup = (var105 == null ? assetsGameElements2.currentGroup : assetsGameElements2.groups.get(var105));
        var var114: Null<Int> = (null == null ? Std.random : null)(var110.frames.length);
        if (var114 == null) {
            var114 = 0;
        }
        var hSprite: HSprite = new HSprite(assetsGameElements2, var105, var114);
        if (null != null) {
            null.addChild(hSprite);
        }
        var pivot2: SpritePivot = hSprite.pivot;
        pivot2.centerFactorX = 0.0;
        pivot2.centerFactorY = 0.0;
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        if (null != null) {
            hSprite.smooth = null;
        }
        this.core2 = hSprite;
        var core2Pivot: SpritePivot = this.core2.pivot;
        core2Pivot.centerFactorX = 0.5;
        core2Pivot.centerFactorY = 0.5;
        core2Pivot.usingFactor = true;
        core2Pivot.isUndefined = false;
        this._level.scroller.addChildAt(this.core2, Const.DP_FOREGROUND);
        this.core2.blendMode = h2d.BlendMode.None;
        var core22: HSprite = this.core2;
        var var143: Float = this.spr.rotation + (1.57 + Math.random() * 1.57) * (Std.random(2) * 2 - 1);
        core22.posChanged = true;
        core22.rotation = var143;
        this._level.lDisp.applyLayerConf(this.core2, "MainFrontWalls");
        var core2Color: h3d.Vector = this.core2.color;
        var var153: Null<Float> = 1.0;
        if (var153 == null) {
            var153 = 1.0;
        }
        var var161: Int = Std.int(cast(var153, Float) * 255.0) << 24 | c;
        core2Color.x = (var161 >> 16 & 255) / 255.0;
        core2Color.y = (var161 >> 8 & 255) / 255.0;
        core2Color.z = (var161 & 255) / 255.0;
        core2Color.w = (var161 >>> 24) / 255.0;
        this.links = ([] : Array<HSprite>);
        var pts: Array<tool.CPoint> = ([] : Array<tool.CPoint>);
        var marks: haxe.ds.IntMap<Dynamic> = new haxe.ds.IntMap<Dynamic>();
        var var51: Int = 4;
        Bresenham.iterateDisc(this.cx, this.cy, 4, (__lam0: Int, __lam1: Int) -> __anon_25022(__ClosureCtx_10810.Ctx(pts, marks, this), __lam0, __lam1));
        var dh: tool.DecisionHelper<Dynamic> = new tool.DecisionHelper((cast pts : Array<Dynamic>));
        var var49: Int = dh.elementsCount;
        var var61: Int;
        var var60: Int;
        var var69: Int;
        var var71: Int;
        var var67: Int;
        for (var51 in 0...var49) {
            var dhAll: Array<tool.DecisionHelper.DecisionElement<Dynamic>>;
            dhAll = cast dh.all;
            var61 = dhAll.length;
            if (!dhAll[var51].out) {
                var dhAll2: Array<tool.DecisionHelper.DecisionElement<Dynamic>>;
                dhAll2 = cast dh.all;
                var var185: tool.DecisionHelper.DecisionElement<Dynamic>;
                var185 = dh.all[var51];
                var item3: Dynamic;
                item3 = var185.item;
                var item2: tool.CPoint;
                item2 = var185.item;
                var var64: LevelMap = (this._level == null ? null : this._level.map);
                var60 = item2.cx;
                var61 = item2.cy;
                var var72: Bool;
                if (var60 >= 0 && var60 < var64.wid && var61 >= 0 && var61 < var64.hei) {
                    var69 = var64.wid;
                    if (var64.collisions[var60 + var61 * var69] & 8 != 0) {
                        var var193: Int;
                        var193 = var61 + 1;
                        var var196: Bool;
                        if (var60 >= 0 && var60 < var64.wid && var193 >= 0 && var193 < var64.hei) {
                            var71 = var64.wid;
                            var67 = var60 + var193 * var71;
                            var67 = var64.collisions[var67];
                            var67 = var67 & 1;
                            var196 = var67 != 0;
                        } else {
                            var196 = true;
                        }
                        if (var196) {
                            var67 = var61 - 1;
                            if (var60 >= 0 && var60 < var64.wid && var67 >= 0 && var67 < var64.hei) {
                                var69 = var60 + var67 * var64.wid;
                                var69 = var64.collisions[var69];
                                var69 = var69 & 512;
                                var72 = var69 != 0;
                            } else {
                                var72 = false;
                            }
                        } else {
                            var72 = true;
                        }
                    } else {
                        var72 = false;
                    }
                } else {
                    var72 = false;
                }
                var dhAll3: Array<tool.DecisionHelper.DecisionElement<Dynamic>>;
                dhAll3 = cast dh.all;
                var var200: tool.DecisionHelper.DecisionElement<Dynamic>;
                var200 = dh.all[var51];
                var200.score += (var72 ? -2.0 : 0.0);
            }
        }
        var49 = dh.elementsCount;
        for (var51 in 0...var49) {
            var dhAll4: Array<tool.DecisionHelper.DecisionElement<Dynamic>>;
            dhAll4 = cast dh.all;
            if (!dh.all[var51].out) {
                var dhAll5: Array<tool.DecisionHelper.DecisionElement<Dynamic>>;
                dhAll5 = cast dh.all;
                var var213: tool.DecisionHelper.DecisionElement<Dynamic>;
                var213 = dh.all[var51];
                var item4: Dynamic;
                item4 = var213.item;
                var item5: tool.CPoint;
                item5 = var213.item;
                var60 = this.cx;
                var xr2: Float;
                xr2 = this.xr;
                var var220: Float;
                var220 = var60 + this.xr;
                var60 = this.cy;
                var yr2: Float;
                yr2 = this.yr;
                var var223: Float;
                var223 = var60 + this.yr;
                var hei2: Float;
                hei2 = this.hei;
                var var227: Float;
                var227 = var223 - 0.020833333333333332 * this.hei;
                var60 = item5.cx;
                var var230: Float;
                var230 = var60 + 0.5;
                var60 = item5.cy;
                var var232: Float;
                var232 = var60 + 0.5;
                var dhAll6: Array<tool.DecisionHelper.DecisionElement<Dynamic>>;
                dhAll6 = cast dh.all;
                var var234: tool.DecisionHelper.DecisionElement<Dynamic>;
                var234 = dh.all[var51];
                var234.score += -Math.sqrt((var220 - var230) * (var220 - var230) + (var227 - var232) * (var227 - var232));
            }
        }
        var49 = dh.elementsCount;
        for (var51 in 0...var49) {
            var dhAll7: Array<tool.DecisionHelper.DecisionElement<Dynamic>>;
            dhAll7 = cast dh.all;
            if (!dh.all[var51].out) {
                var dhAll8: Array<tool.DecisionHelper.DecisionElement<Dynamic>>;
                dhAll8 = cast dh.all;
                var var252: tool.DecisionHelper.DecisionElement<Dynamic>;
                var252 = dh.all[var51];
                var score2: Float;
                score2 = var252.score;
                var dhAll9: Array<tool.DecisionHelper.DecisionElement<Dynamic>>;
                dhAll9 = cast dh.all;
                var var79: tool.DecisionHelper.DecisionElement<Dynamic>;
                var79 = dh.all[var51];
                var item6: Dynamic;
                item6 = var79.item;
                var252.score = score2 + ((var79.item : tool.CPoint).cy < this.cy ? 0.5 : 0.0);
            }
        }
        var i: Int = 0;
        var e: HSprite;
        while (i < 5) {
            i++;
            var best: Dynamic = dh.getBest();
            var pt: tool.CPoint;
            pt = best;
            if (pt != null) {
                var51 = pt.cx;
                var var268: Float = (var51 + 0.5) * 24.0;
                var random2: Float = Math.random();
                var51 = Std.random(2);
                var51 *= 2;
                var51 -= 1;
                var tx: Float = var268 + random2 * 12.0 * var51;
                var51 = pt.cy;
                var var278: Float = (var51 + 0.5) * 24.0;
                var random3: Float = Math.random();
                var51 = Std.random(2);
                var51 *= 2;
                var51 -= 1;
                var ty: Float = var278 + random3 * 12.0 * var51;
                var60 = dh.elementsCount;
                for (var61 in 0...var60) {
                    var dhAll10: Array<tool.DecisionHelper.DecisionElement<Dynamic>>;
                    dhAll10 = cast dh.all;
                    var67 = dhAll10.length;
                    if (!dhAll10[var61].out) {
                        var dhAll11: Array<tool.DecisionHelper.DecisionElement<Dynamic>>;
                        dhAll11 = cast dh.all;
                        var var290: tool.DecisionHelper.DecisionElement<Dynamic>;
                        var290 = dh.all[var61];
                        var item7: Dynamic;
                        item7 = var290.item;
                        if (var290.item == pt) {
                            var dhAll12: Array<tool.DecisionHelper.DecisionElement<Dynamic>>;
                            dhAll12 = cast dh.all;
                            dh.all[var61].out = true;
                        }
                    }
                }
                var assetsGameElements: SpriteLib = Assets.gameElements;
                if (0 < 0 || !assetsGameElements.groups.exists("eggLink") || (assetsGameElements.groups.get("eggLink") : LibGroup).frames.length <= 0) {
                    throw "Unknown group " + "eggLink";
                }
                var var81: ((Int) -> Int) = (null == null ? Std.random : null);
                var groups2: haxe.ds.StringMap<LibGroup> = assetsGameElements.groups;
                var get2: Dynamic = assetsGameElements.groups.get("eggLink");
                var var314: LibGroup = get2;
                var frames2: Array<FrameData> = cast var314.frames;
                var60 = var314.frames.length;
                var60 = var81(var314.frames.length);
                var var316: Null<Int> = var60;
                if (var316 == null) {
                    var316 = 0;
                }
                e = new HSprite(assetsGameElements, "eggLink", var316);
                if (null != null) {
                    null.addChild(e);
                }
                var ePivot3: SpritePivot = e.pivot;
                ePivot3.centerFactorX = 0.0;
                ePivot3.centerFactorY = 0.0;
                ePivot3.usingFactor = true;
                ePivot3.isUndefined = false;
                if (null != null) {
                    e.smooth = null;
                }
                var var324: pr.Level = this._level;
                var scroller2: LightedLayers = this._level.scroller;
                var61 = Const.DP_FOREGROUND;
                scroller2.addChildAt(e, var61);
                var var327: h2d.BlendMode = h2d.BlendMode.None;
                e.blendMode = var327;
                var var328: pr.Level = this._level;
                this._level.lDisp.applyLayerConf(e, "MainFrontWalls");
                var ePivot4: SpritePivot = e.pivot;
                ePivot4.centerFactorX = 0.05;
                ePivot4.centerFactorY = 0.5;
                ePivot4.usingFactor = true;
                ePivot4.isUndefined = false;
                var61 = this.cx;
                var xr3: Float = this.xr;
                var var342: Float = (var61 + this.xr) * 24.0;
                var random4: Float = Math.random();
                var61 = Std.random(2);
                var61 *= 2;
                var61 -= 1;
                var var350: Float = var342 + random4 * 6.0 * var61;
                var61 = this.cy;
                var yr3: Float = this.yr;
                var var355: Float = (var61 + this.yr) * 24.0;
                var hei3: Float = this.hei;
                var var359: Float = var355 - this.hei * 0.5;
                var random5: Float = Math.random();
                var61 = Std.random(2);
                var61 *= 2;
                var61 -= 1;
                e.posChanged = true;
                e.x = var350;
                e.posChanged = true;
                e.y = var359 + random5 * 5.0 * var61;
                var eY: Float = e.y;
                var var371: Float = ty - e.y;
                var eX: Float = e.x;
                var var374: Float = Math.atan2(var371, tx - e.x);
                e.posChanged = true;
                e.rotation = var374;
                var eX2: Float = e.x;
                var eY2: Float = e.y;
                var var385: Float = Math.sqrt((eX2 - tx) * (eX2 - tx) + (eY2 - ty) * (eY2 - ty));
                var var86: h2d.col.IPoint;
                if (!e.destroyed && e.lib != null && e.groupName != null && e.frameData != null) {
                    var eFrameData: FrameData;
                    eFrameData = e.frameData;
                    var61 = eFrameData.x;
                    var y2: Int;
                    y2 = eFrameData.y;
                    e.rawTile.setPosition(var61, eFrameData.y);
                    var61 = eFrameData.wid;
                    var hei4: Int;
                    hei4 = eFrameData.hei;
                    e.rawTile.setSize(var61, eFrameData.hei);
                    var61 = eFrameData.realX;
                    var var392: Float;
                    var392 = var61;
                    var61 = eFrameData.realY;
                    var var393: Float;
                    var393 = var61;
                    var61 = eFrameData.realWid;
                    var var394: Float;
                    var394 = var61;
                    var61 = eFrameData.realHei;
                    var var78: Float;
                    var78 = var61;
                    var86 = new h2d.col.IPoint();
                    if (!e.pivot.isUndefined && !e.pivot.usingFactor) {
                        var ePivot: SpritePivot;
                        ePivot = e.pivot;
                        var61 = Std.int(e.pivot.coordX + var392);
                        var61 = -var61;
                        var86.x = var61;
                        var ePivot5: SpritePivot;
                        ePivot5 = e.pivot;
                        var61 = Std.int(e.pivot.coordY + var393);
                        var61 = -var61;
                        var86.y = var61;
                    } else {
                        if (!e.pivot.isUndefined && e.pivot.usingFactor) {
                            var ePivot2: SpritePivot;
                            ePivot2 = e.pivot;
                            var61 = Std.int(var394 * e.pivot.centerFactorX + var392);
                            var61 = -var61;
                            var86.x = var61;
                            var ePivot6: SpritePivot;
                            ePivot6 = e.pivot;
                            var61 = Std.int(var78 * e.pivot.centerFactorY + var393);
                            var61 = -var61;
                            var86.y = var61;
                        }
                    }
                } else {
                    var eRawTile: h2d.Tile;
                    eRawTile = e.rawTile;
                    var61 = e.rawTile.width;
                    var var412: Float;
                    var412 = var61;
                    var eRawTile2: h2d.Tile;
                    eRawTile2 = e.rawTile;
                    var61 = e.rawTile.height;
                    var var414: Float;
                    var414 = var61;
                    var86 = new h2d.col.IPoint();
                    if (!e.pivot.isUndefined && !e.pivot.usingFactor) {
                        var ePivot7: SpritePivot;
                        ePivot7 = e.pivot;
                        var61 = Std.int(e.pivot.coordX);
                        var61 = -var61;
                        var86.x = var61;
                        var ePivot8: SpritePivot;
                        ePivot8 = e.pivot;
                        var61 = Std.int(e.pivot.coordY);
                        var61 = -var61;
                        var86.y = var61;
                    } else {
                        if (!e.pivot.isUndefined && e.pivot.usingFactor) {
                            var ePivot9: SpritePivot;
                            ePivot9 = e.pivot;
                            var61 = Std.int(var412 * e.pivot.centerFactorX);
                            var61 = -var61;
                            var86.x = var61;
                            var ePivot10: SpritePivot;
                            ePivot10 = e.pivot;
                            var61 = Std.int(var414 * e.pivot.centerFactorY);
                            var61 = -var61;
                            var86.y = var61;
                        }
                    }
                }
                var eRawTile3: h2d.Tile = e.rawTile;
                var61 = var86.x;
                eRawTile3.dx = var61;
                var eRawTile4: h2d.Tile = e.rawTile;
                var61 = var86.y;
                eRawTile4.dy = var61;
                e.posChanged = true;
                var eRawTile5: h2d.Tile = e.rawTile;
                var61 = e.rawTile.width;
                e.scaleX = var385 / var61;
                var eColor: h3d.Vector = e.color;
                var var441: Null<Float> = 1.0;
                if (var441 == null) {
                    var441 = 1.0;
                }
                var61 = Std.int(cast(var441, Float) * 255.0);
                var61 = var61 << 24;
                var61 = var61 | c;
                eColor.x = (var61 >> 16 & 255) / 255.0;
                eColor.y = (var61 >> 8 & 255) / 255.0;
                eColor.z = (var61 & 255) / 255.0;
                eColor.w = (var61 >>> 24) / 255.0;
                var61 = this.links.push(e);
            }
        }
        this._level.scroller.over(this.core2);
        this._level.scroller.over(this.spr);
        this.veins = ([] : Array<HSprite>);
        var assetsGameElements3: SpriteLib = Assets.gameElements;
        if (0 < 0 || !assetsGameElements3.groups.exists("wallEggVein") || (assetsGameElements3.groups.get("wallEggVein") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "wallEggVein";
        }
        var var493: ((Int) -> Int) = (null == null ? Std.random : null);
        var49 = (assetsGameElements3.groups.get("wallEggVein") : LibGroup).frames.length;
        var49 = var493(var49);
        var var499: Null<Int> = var49;
        if (var499 == null) {
            var499 = 0;
        }
        e = new HSprite(assetsGameElements3, "wallEggVein", var499);
        if (null != null) {
            null.addChild(e);
        }
        var ePivot11: SpritePivot = e.pivot;
        ePivot11.centerFactorX = 0.0;
        ePivot11.centerFactorY = 0.0;
        ePivot11.usingFactor = true;
        ePivot11.isUndefined = false;
        if (null != null) {
            e.smooth = null;
        }
        this.veins.push(e);
        var ePivot12: SpritePivot = e.pivot;
        ePivot12.centerFactorX = 0.5;
        ePivot12.centerFactorY = 0.5;
        ePivot12.usingFactor = true;
        ePivot12.isUndefined = false;
        var eColor2: h3d.Vector = e.color;
        var var518: Null<Float> = 1.0;
        if (var518 == null) {
            var518 = 1.0;
        }
        var51 = Std.int(cast(var518, Float) * 255.0) << 24 | 14100572;
        eColor2.x = (var51 >> 16 & 255) / 255.0;
        eColor2.y = (var51 >> 8 & 255) / 255.0;
        eColor2.z = (var51 & 255) / 255.0;
        eColor2.w = (var51 >>> 24) / 255.0;
        var var552: Float = (this.cx + this.xr) * 24.0 + Math.random() * 4.0 * (Std.random(2) * 2 - 1);
        var var567: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5 + Math.random() * 4.0 * (Std.random(2) * 2 - 1);
        e.posChanged = true;
        e.x = var552;
        e.posChanged = true;
        e.y = var567;
        var var572: Float = Math.random() * 6.28;
        e.posChanged = true;
        e.rotation = var572;
        var var580: Float = (0.8 + Math.random() * 0.30000000000000004) * (Std.random(2) * 2 - 1);
        e.posChanged = true;
        e.scaleX = var580;
        var var588: Float = (0.8 + Math.random() * 0.30000000000000004) * (Std.random(2) * 2 - 1);
        e.posChanged = true;
        e.scaleY = var588;
        e.alpha = 0.3 + Math.random() * 0.3;
        this._level.scroller.addChildAt(e, Const.DP_FOREGROUND);
        var assetsGameElements4: SpriteLib = Assets.gameElements;
        if (0 < 0 || !assetsGameElements4.groups.exists("wallEggVein") || (assetsGameElements4.groups.get("wallEggVein") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "wallEggVein";
        }
        var var614: ((Int) -> Int) = (null == null ? Std.random : null);
        var51 = (assetsGameElements4.groups.get("wallEggVein") : LibGroup).frames.length;
        var51 = var614(var51);
        var var620: Null<Int> = var51;
        if (var620 == null) {
            var620 = 0;
        }
        var e1: HSprite = new HSprite(assetsGameElements4, "wallEggVein", var620);
        if (null != null) {
            null.addChild(e1);
        }
        var e1Pivot: SpritePivot = e1.pivot;
        e1Pivot.centerFactorX = 0.0;
        e1Pivot.centerFactorY = 0.0;
        e1Pivot.usingFactor = true;
        e1Pivot.isUndefined = false;
        if (null != null) {
            e1.smooth = null;
        }
        this.veins.push(e1);
        var e1Pivot2: SpritePivot = e1.pivot;
        e1Pivot2.centerFactorX = 0.5;
        e1Pivot2.centerFactorY = 0.5;
        e1Pivot2.usingFactor = true;
        e1Pivot2.isUndefined = false;
        var e1Color: h3d.Vector = e1.color;
        var var639: Null<Float> = 1.0;
        if (var639 == null) {
            var639 = 1.0;
        }
        var61 = Std.int(cast(var639, Float) * 255.0) << 24 | 14100572;
        e1Color.x = (var61 >> 16 & 255) / 255.0;
        e1Color.y = (var61 >> 8 & 255) / 255.0;
        e1Color.z = (var61 & 255) / 255.0;
        e1Color.w = (var61 >>> 24) / 255.0;
        var var677: Float = (this.cx + this.xr) * 24.0 + Math.random() * 4.0 * (Std.random(2) * 2 - 1);
        var var694: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5 + Math.random() * 4.0 * (Std.random(2) * 2 - 1);
        e1.posChanged = true;
        e1.x = var677;
        e1.posChanged = true;
        e1.y = var694;
        var var699: Float = Math.random() * 6.28;
        e1.posChanged = true;
        e1.rotation = var699;
        var var709: Float = (0.8 + Math.random() * 0.30000000000000004) * (Std.random(2) * 2 - 1);
        e1.posChanged = true;
        e1.scaleX = var709;
        var var719: Float = (0.8 + Math.random() * 0.30000000000000004) * (Std.random(2) * 2 - 1);
        e1.posChanged = true;
        e1.scaleY = var719;
        e1.alpha = 0.3 + Math.random() * 0.3;
        this._level.scroller.addChildAt(e1, Const.DP_FOREGROUND);
        var assetsGameElements5: SpriteLib = Assets.gameElements;
        if (0 < 0 || !assetsGameElements5.groups.exists("wallEggVein") || (assetsGameElements5.groups.get("wallEggVein") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "wallEggVein";
        }
        var var746: ((Int) -> Int) = (null == null ? Std.random : null);
        var61 = (assetsGameElements5.groups.get("wallEggVein") : LibGroup).frames.length;
        var61 = var746(var61);
        var var752: Null<Int> = var61;
        if (var752 == null) {
            var752 = 0;
        }
        var e11: HSprite = new HSprite(assetsGameElements5, "wallEggVein", var752);
        if (null != null) {
            null.addChild(e11);
        }
        var e11Pivot: SpritePivot = e11.pivot;
        e11Pivot.centerFactorX = 0.0;
        e11Pivot.centerFactorY = 0.0;
        e11Pivot.usingFactor = true;
        e11Pivot.isUndefined = false;
        if (null != null) {
            e11.smooth = null;
        }
        this.veins.push(e11);
        var e11Pivot2: SpritePivot = e11.pivot;
        e11Pivot2.centerFactorX = 0.5;
        e11Pivot2.centerFactorY = 0.5;
        e11Pivot2.usingFactor = true;
        e11Pivot2.isUndefined = false;
        var e11Color: h3d.Vector = e11.color;
        var var772: Null<Float> = 1.0;
        if (var772 == null) {
            var772 = 1.0;
        }
        var var780: Int = Std.int(cast(var772, Float) * 255.0) << 24 | 14100572;
        e11Color.x = (var780 >> 16 & 255) / 255.0;
        e11Color.y = (var780 >> 8 & 255) / 255.0;
        e11Color.z = (var780 & 255) / 255.0;
        e11Color.w = (var780 >>> 24) / 255.0;
        var var808: Float = (this.cx + this.xr) * 24.0 + Math.random() * 4.0 * (Std.random(2) * 2 - 1);
        var var828: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5 + Math.random() * 4.0 * (Std.random(2) * 2 - 1);
        e11.posChanged = true;
        e11.x = var808;
        e11.posChanged = true;
        e11.y = var828;
        var var833: Float = Math.random() * 6.28;
        e11.posChanged = true;
        e11.rotation = var833;
        var var845: Float = (0.8 + Math.random() * 0.30000000000000004) * (Std.random(2) * 2 - 1);
        e11.posChanged = true;
        e11.scaleX = var845;
        var var857: Float = (0.8 + Math.random() * 0.30000000000000004) * (Std.random(2) * 2 - 1);
        e11.posChanged = true;
        e11.scaleY = var857;
        e11.alpha = 0.3 + Math.random() * 0.3;
        this._level.scroller.addChildAt(e11, Const.DP_FOREGROUND);
        this.gibs = ([] : Array<{ var e: HSprite; var sy: Float; }>);
        var n: Int = 3;
        var assetsGameElements6: SpriteLib = Assets.gameElements;
        if (0 < 0 || !assetsGameElements6.groups.exists("wallEggGib") || (assetsGameElements6.groups.get("wallEggGib") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "wallEggGib";
        }
        var var888: ((Int) -> Int) = (null == null ? Std.random : null);
        var67 = (assetsGameElements6.groups.get("wallEggGib") : LibGroup).frames.length;
        var67 = var888(var67);
        var var894: Null<Int> = var67;
        if (var894 == null) {
            var894 = 0;
        }
        e = new HSprite(assetsGameElements6, "wallEggGib", var894);
        if (null != null) {
            null.addChild(e);
        }
        var ePivot13: SpritePivot = e.pivot;
        ePivot13.centerFactorX = 0.0;
        ePivot13.centerFactorY = 0.0;
        ePivot13.usingFactor = true;
        ePivot13.isUndefined = false;
        if (null != null) {
            e.smooth = null;
        }
        e.blendMode = h2d.BlendMode.None;
        this._level.lDisp.applyLayerConf(e, "MainFrontWalls");
        var ePivot14: SpritePivot = e.pivot;
        ePivot14.centerFactorX = 0.5;
        ePivot14.centerFactorY = 0.1;
        ePivot14.usingFactor = true;
        ePivot14.isUndefined = false;
        var var932: Float = (this.cx + this.xr) * 24.0 - 6.0 + Math.random() * 2.0 * (Std.random(2) * 2 - 1) + 0.0 / (n - 1);
        e.posChanged = true;
        e.x = var932;
        var var942: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
        var var945: Float = Math.random() * 6.0;
        e.posChanged = true;
        e.y = var942 + var945;
        var var952: Float = (0.8 + Math.random()) * (Std.random(2) * 2 - 1);
        e.posChanged = true;
        e.scaleX = var952;
        e.set_visible(false);
        var eColor3: h3d.Vector = e.color;
        var var958: Null<Float> = 1.0;
        if (var958 == null) {
            var958 = 1.0;
        }
        var69 = Std.int(cast(var958, Float) * 255.0) << 24 | c;
        eColor3.x = (var69 >> 16 & 255) / 255.0;
        eColor3.y = (var69 >> 8 & 255) / 255.0;
        eColor3.z = (var69 & 255) / 255.0;
        eColor3.w = (var69 >>> 24) / 255.0;
        this._level.scroller.addChildAt(e, Const.DP_FOREGROUND);
        this.gibs.push({ sy: 0.8 + Math.random() * 0.8, e: e });
        var assetsGameElements7: SpriteLib = Assets.gameElements;
        if (0 < 0 || !assetsGameElements7.groups.exists("wallEggGib") || (assetsGameElements7.groups.get("wallEggGib") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "wallEggGib";
        }
        var var1007: ((Int) -> Int) = (null == null ? Std.random : null);
        var69 = (assetsGameElements7.groups.get("wallEggGib") : LibGroup).frames.length;
        var69 = var1007(var69);
        var var1013: Null<Int> = var69;
        if (var1013 == null) {
            var1013 = 0;
        }
        e1 = new HSprite(assetsGameElements7, "wallEggGib", var1013);
        if (null != null) {
            null.addChild(e1);
        }
        var e1Pivot3: SpritePivot = e1.pivot;
        e1Pivot3.centerFactorX = 0.0;
        e1Pivot3.centerFactorY = 0.0;
        e1Pivot3.usingFactor = true;
        e1Pivot3.isUndefined = false;
        if (null != null) {
            e1.smooth = null;
        }
        e1.blendMode = h2d.BlendMode.None;
        this._level.lDisp.applyLayerConf(e1, "MainFrontWalls");
        var e1Pivot4: SpritePivot = e1.pivot;
        e1Pivot4.centerFactorX = 0.5;
        e1Pivot4.centerFactorY = 0.1;
        e1Pivot4.usingFactor = true;
        e1Pivot4.isUndefined = false;
        var var1054: Float = (this.cx + this.xr) * 24.0 - 6.0 + Math.random() * 2.0 * (Std.random(2) * 2 - 1) + 12.0 / (n - 1);
        e1.posChanged = true;
        e1.x = var1054;
        var var1064: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
        var var1067: Float = Math.random() * 6.0;
        e1.posChanged = true;
        e1.y = var1064 + var1067;
        var var1076: Float = (0.8 + Math.random()) * (Std.random(2) * 2 - 1);
        e1.posChanged = true;
        e1.scaleX = var1076;
        e1.set_visible(false);
        var e1Color2: h3d.Vector = e1.color;
        var var1082: Null<Float> = 1.0;
        if (var1082 == null) {
            var1082 = 1.0;
        }
        var71 = Std.int(cast(var1082, Float) * 255.0) << 24 | c;
        e1Color2.x = (var71 >> 16 & 255) / 255.0;
        e1Color2.y = (var71 >> 8 & 255) / 255.0;
        e1Color2.z = (var71 & 255) / 255.0;
        e1Color2.w = (var71 >>> 24) / 255.0;
        this._level.scroller.addChildAt(e1, Const.DP_FOREGROUND);
        this.gibs.push({ sy: 0.8 + Math.random() * 0.8, e: e1 });
        var assetsGameElements8: SpriteLib = Assets.gameElements;
        if (0 < 0 || !assetsGameElements8.groups.exists("wallEggGib") || (assetsGameElements8.groups.get("wallEggGib") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "wallEggGib";
        }
        var var1139: ((Int) -> Int) = (null == null ? Std.random : null);
        var71 = (assetsGameElements8.groups.get("wallEggGib") : LibGroup).frames.length;
        var71 = var1139(var71);
        var var1145: Null<Int> = var71;
        if (var1145 == null) {
            var1145 = 0;
        }
        e11 = new HSprite(assetsGameElements8, "wallEggGib", var1145);
        if (null != null) {
            null.addChild(e11);
        }
        var e11Pivot3: SpritePivot = e11.pivot;
        e11Pivot3.centerFactorX = 0.0;
        e11Pivot3.centerFactorY = 0.0;
        e11Pivot3.usingFactor = true;
        e11Pivot3.isUndefined = false;
        if (null != null) {
            e11.smooth = null;
        }
        e11.blendMode = h2d.BlendMode.None;
        this._level.lDisp.applyLayerConf(e11, "MainFrontWalls");
        var e11Pivot4: SpritePivot = e11.pivot;
        e11Pivot4.centerFactorX = 0.5;
        e11Pivot4.centerFactorY = 0.1;
        e11Pivot4.usingFactor = true;
        e11Pivot4.isUndefined = false;
        var var1192: Float = (this.cx + this.xr) * 24.0 - 6.0 + Math.random() * 2.0 * (Std.random(2) * 2 - 1) + 24.0 / (n - 1);
        e11.posChanged = true;
        e11.x = var1192;
        var var1203: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
        var var1206: Float = Math.random() * 6.0;
        e11.posChanged = true;
        e11.y = var1203 + var1206;
        var var1219: Float = (0.8 + Math.random()) * (Std.random(2) * 2 - 1);
        e11.posChanged = true;
        e11.scaleX = var1219;
        e11.set_visible(false);
        var e11Color2: h3d.Vector = e11.color;
        var var1225: Null<Float> = 1.0;
        if (var1225 == null) {
            var1225 = 1.0;
        }
        var var1234: Int = Std.int(cast(var1225, Float) * 255.0) << 24 | c;
        e11Color2.x = (var1234 >> 16 & 255) / 255.0;
        e11Color2.y = (var1234 >> 8 & 255) / 255.0;
        e11Color2.z = (var1234 & 255) / 255.0;
        e11Color2.w = (var1234 >>> 24) / 255.0;
        this._level.scroller.addChildAt(e11, Const.DP_FOREGROUND);
        this.gibs.push({ sy: 0.8 + Math.random() * 0.8, e: e11 });
    }

    public override function setDepth(layer: Int): Void {
        var e: HSprite = null;
        for (e_it in this.links) {
            e = e_it;
            this._level.scroller.addChildAt(e, layer);
        }
        for (e1 in this.gibs) {
            this._level.scroller.addChildAt(e1.e, layer);
        }
        this._level.scroller.addChildAt(this.core2, layer);
        super.setDepth(layer);
        for (e in this.veins) {
            this._level.scroller.addChildAt(e, layer);
        }
    }

    public override function dispose(): Void {
        super.dispose();
        var core22: HSprite = this.core2;
        if (core22 != null && core22.parent != null) {
            core22.parent.removeChild(core22);
        }
        var e1: HSprite = null;
        for (e1_it in this.veins) {
            e1 = e1_it;
            if (e1 != null && e1.parent != null) {
                e1.parent.removeChild(e1);
            }
        }
        for (e1 in this.links) {
            if (e1 != null && e1.parent != null) {
                e1.parent.removeChild(e1);
            }
        }
        for (e in this.gibs) {
            var eE: HSprite;
            eE = e.e;
            if (eE != null && eE.parent != null) {
                eE.parent.removeChild(eE);
            }
        }
        this.veins = null;
        this.links = null;
        this.gibs = null;
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        if (this.mobData != null) {
            var spd: Float = (this.cd.fastCheck.exists(870318080) ? 3.0 : 0.5);
            var spr2: HSprite = this.spr;
            var var41: Float = spr2.scaleX + 0.05 * Math.cos(this.__uid + pr.Game.ME.ftime * 0.17 * spd);
            spr2.posChanged = true;
            spr2.scaleX = var41;
            var spr3: HSprite = this.spr;
            var var57: Float = spr3.scaleY + 0.05 * Math.sin(this.__uid + pr.Game.ME.ftime * 0.12 * spd);
            spr3.posChanged = true;
            spr3.scaleY = var57;
            var core22: HSprite = this.core2;
            var var73: Float = 1.0 + 0.05 * Math.cos(this.__uid + pr.Game.ME.ftime * 0.11 * spd);
            core22.posChanged = true;
            core22.scaleX = var73;
            var core23: HSprite = this.core2;
            var var89: Float = 1.0 + 0.05 * Math.sin(this.__uid + pr.Game.ME.ftime * 0.09 * spd);
            core23.posChanged = true;
            core23.scaleY = var89;
            var spr4: HSprite = this.spr;
            var x2: Float = spr4.x;
            var var108: Float = (this.cd.fastCheck.exists(870318080) && this.cd._getRatio(870318080) <= 0.5 ? Math.random() * (Std.random(2) * 2 - 1) : 0.0);
            spr4.posChanged = true;
            spr4.x = x2 + var108;
            var spr5: HSprite = this.spr;
            var y2: Float = spr5.y;
            var var129: Float = (this.cd.fastCheck.exists(870318080) && this.cd._getRatio(870318080) <= 0.5 ? Math.random() * (Std.random(2) * 2 - 1) : 0.0);
            spr5.posChanged = true;
            spr5.y = y2 + var129;
        }
        var spr6: HSprite = this.spr;
        spr6.posChanged = true;
        spr6.y -= this.hei * 0.5;
        var core24: HSprite = this.core2;
        core24.posChanged = true;
        var var141: Float = (this.spr != null ? this.spr.x : (this.cx + this.xr) * 24.0);
        core24.x = var141;
        core24.posChanged = true;
        var var150: Float = (this.spr != null ? this.spr.y : (this.cy + this.yr) * 24.0);
        core24.y = var150;
        var e1: HSprite;
        for (e1_it in this.veins) {
            e1 = e1_it;
            if (this.mobData == null) {
                e1.set_visible(false);
            } else {
                var var173: Float;
                var173 = e1.rotation + Math.random() * 0.02 * (Std.random(2) * 2 - 1);
                e1.posChanged = true;
                e1.rotation = var173;
            }
        }
        var i: Int = 0;
        for (e1 in this.links) {
            var var183: Float;
            var183 = this.__uid;
            var var185: pr.Game;
            var185 = pr.Game.ME;
            var var194: Float;
            var194 = Math.cos(var183 + var185.ftime * 0.1 + i * 2);
            e1.posChanged = true;
            e1.scaleY = 1.0 + 0.1 * var194;
            i++;
        }
        i = 0;
        for (e in this.gibs) {
            var eE: HSprite;
            eE = e.e;
            var eSy: Float;
            eSy = e.sy;
            var var207: Float;
            var207 = this.__uid;
            var var209: pr.Game;
            var209 = pr.Game.ME;
            var var218: Float;
            var218 = Math.cos(var207 + var209.ftime * 0.03 + i * 2);
            eE.posChanged = true;
            eE.scaleY = eSy + 0.1 * var218;
            e.e.set_visible(this.mobData == null);
            i++;
        }
        var rate1: tool.Cooldown = this.cd;
        if (this.mobData == null && !this.cd._hasSetF(872415232, (0.3 + Math.random() * 2.7) * rate1.baseFps, false)) {
            this._level.fx.gibDrop((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null);
        }
        var rate2: tool.Cooldown = this.cd;
        if (this.mobData != null && !this.cd._hasSetF(872415232, (2.0 + Math.random() * 3.0) * rate2.baseFps, false)) {
            this._level.fx.gibDrop((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null);
        }
    }

    public function hatch(): Void {
        if (this.mobData == null) {
            return;
        }
        for (e in (cast pr.Level.inlineL41(this._level.entitiesByClass, 35915) : Array<en.inter.WallEgg>)) {
            var var16: Float;
            var var23: Bool;
            if (e != this && e.mobData == null && !e.cd.fastCheck.exists(870318080)) {
                var var15: Float = (e == null ? 99999.0 : Math.sqrt((e == null ? 99999.0 : {
                    var ratio: Float = 0.020833333333333332;
                    var var122: Float = (this.cx + this.xr) - (e.cx + e.xr);
                    var var128: Float = (this.cy + this.yr) - ratio * this.hei - ((e.cy + e.yr) - ratio * e.hei);
                    var122 * var122 + var128 * var128;
                })));
                var23 = var15 <= 8.0;
            } else {
                var23 = false;
            }
            var var170: Bool;
            if (var23) {
                var var25: Bool;
                var rtFlag0:Bool = false;
                var rtLimit0:Null<Int> = null;
                var rtOwner0:Entity = this;
                if (Std.is(e, en.inter.Door) || Std.is(e, en.active.EtheralDoorSocle)) {
                    var var24: LevelMap;
                    var24 = (this._level == null ? null : this._level.map);
                    var cx2: Int;
                    cx2 = e.cx;
                    var cy2: Int;
                    cy2 = e.cy;
                    var25 = var24.hasColl(cx2, cy2);
                } else {
                    var25 = false;
                }
                if (var25) {
                    var170 = super.sightCheckCase(e.cx - 1, e.cy, (null : Null<Int>)) || super.sightCheckCase(e.cx + 1, e.cy, (null : Null<Int>));
                } else {
                    var var161: Int;
                    var161 = Std.int((this.cx + this.xr) * 24.0 / 24.0);
                    var var169: Int;
                    var169 = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
                    var var178: Int;
                    var178 = Std.int((e.cx + e.xr) * 24.0 / 24.0);
                    var var191: Int;
                    var191 = Std.int(((e.cy + e.yr) * 24.0 - e.hei * 0.5) / 24.0);
                    if (rtLimit0 != null) {
                        var var192: Int;
                        var192 = var161;
                        var var35: Int;
                        var35 = var169;
                        var var36: Int;
                        var36 = var178;
                        var var37: Int;
                        var37 = var191;
                        var var194: LevelMap;
                        var194 = ((this : Entity)._level == null ? null : (this : Entity)._level.map);
                        var var28: LevelMap;
                        var var43: Bool;
                        if (!(var161 >= 0 && var161 < var194.wid && var169 >= 0 && var169 < var194.hei) || var194.hasColl(var161, var169) && var194.collisions[var161 + var169 * var194.wid] & 4 == 0) {
                            if (rtFlag0) {
                                var28 = ((this : Entity)._level == null ? null : (this : Entity)._level.map);
                                if (var161 >= 0 && var161 < var28.wid && var169 >= 0 && var169 < var28.hei) {
                                    if (var28.collisions[var161 + var169 * var28.wid] & 8 != 0) {
                                        if (var28.hasColl(var161, var169 + 1)) {
                                            var rtIndex = var169 - 1;
                                            var43 = var161 >= 0 && var161 < var28.wid && rtIndex >= 0 && rtIndex < var28.hei && var28.collisions[var161 + (rtIndex) * var28.wid] & 512 != 0;
                                        } else {
                                            var43 = true;
                                        }
                                    } else {
                                        var43 = false;
                                    }
                                } else {
                                    var43 = false;
                                }
                            } else {
                                var43 = false;
                            }
                        } else {
                            var43 = true;
                        }
                        var var46: Bool;
                        if (!var43) {
                            var var280: LevelMap;
                            var280 = ((this : Entity)._level == null ? null : (this : Entity)._level.map);
                            var var282: Int;
                            var282 = cast(rtLimit0, Int);
                            var var285: Int;
                            var285 = var161 + var169 * var280.wid;
                            if (var285 >= var280.fastSpots.length) {
                                var46 = false;
                            } else {
                                var var47: SpotFlags;
                                var47 = var280.fastSpots[var285];
                                if (var47 != null && (var282 > 31 ? var47.high : var47.low) & 1 << var282 != 0) { var46 = true; } else { var46 = false; }
                            }
                        } else {
                            var46 = true;
                        }
                        var var406: Bool;
                        if (var46) {
                            var var296: LevelMap;
                            var296 = ((this : Entity)._level == null ? null : (this : Entity)._level.map);
                            var var41: LevelMap;
                            var var50: Bool;
                            if (!(var178 >= 0 && var178 < var296.wid && var191 >= 0 && var191 < var296.hei) || var296.hasColl(var178, var191) && var296.collisions[var178 + var191 * var296.wid] & 4 == 0) {
                                if (rtFlag0) {
                                    var41 = ((this : Entity)._level == null ? null : (this : Entity)._level.map);
                                    if (var178 >= 0 && var178 < var41.wid && var191 >= 0 && var191 < var41.hei) {
                                        if (var41.collisions[var178 + var191 * var41.wid] & 8 != 0) {
                                            if (var41.hasColl(var178, var191 + 1)) {
                                                var rtIndex = var191 - 1;
                                                var50 = var178 >= 0 && var178 < var41.wid && rtIndex >= 0 && rtIndex < var41.hei && var41.collisions[var178 + (rtIndex) * var41.wid] & 512 != 0;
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
                            var var51: Bool;
                            if (!var50) {
                                var var387: LevelMap;
                                var387 = ((this : Entity)._level == null ? null : (this : Entity)._level.map);
                                var var389: Int;
                                var389 = cast(rtLimit0, Int);
                                var var392: Int;
                                var392 = var178 + var191 * var387.wid;
                                if (var392 >= var387.fastSpots.length) {
                                    var51 = false;
                                } else {
                                    var var397: SpotFlags;
                                    var397 = var387.fastSpots[var392];
                                    if (var397 != null && (var389 > 31 ? var397.high : var397.low) & 1 << var389 != 0) { var51 = true; } else { var51 = false; }
                                }
                            } else {
                                var51 = true;
                            }
                            var406 = !var51;
                        } else {
                            var406 = true;
                        }
                        if (var406) {
                            var170 = false;
                        } else {
                            var var409: Int;
                            var409 = var191 - var169;
                            var var410: Int;
                            var410 = var178 - var161;
                            var var412: Int;
                            var412 = (var409 < 0 ? -var409 : var409);
                            var var414: Int;
                            var414 = (var410 < 0 ? -var410 : var410);
                            var var415: Bool;
                            var415 = var412 > var414;
                            if (var415) {
                                var192 = var169;
                                var35 = var161;
                                var36 = var191;
                                var37 = var178;
                            }
                            if (var36 < var192) {
                                var var416: Int;
                                var416 = var192;
                                var192 = var36;
                                var36 = var416;
                                var var417: Int;
                                var417 = var35;
                                var35 = var37;
                                var37 = var417;
                            }
                            var var418: Int;
                            var418 = var36 - var192;
                            var var419: Int;
                            var419 = var37 - var35;
                            var var421: Int;
                            var var421T: Int = (var419 < 0 ? -var419 : var419);
                            var421 = Math.floor(var421T);
                            var var425: Int;
                            var425 = Math.floor(var418 / 2.0);
                            var var55: Int;
                            var55 = var35;
                            var var56: Int;
                            var56 = (var35 < var37 ? 1 : -1);
                            var var426: Bool;
                            var426 = true;
                            if (var415) {
                                for (var427 in var192...var36 + 1) {
                                    var var429: LevelMap;
                                    var429 = (rtOwner0._level == null ? null : rtOwner0._level.map);
                                    var var462: LevelMap;
                                    var var64: Bool;
                                    if (!(var55 >= 0 && var55 < var429.wid && var427 >= 0 && var427 < var429.hei) || (var55 >= 0 && var55 < var429.wid && var427 >= 0 && var427 < var429.hei ? var429.collisions[var55 + var427 * var429.wid] & 1 != 0 : true) && var429.collisions[var55 + var427 * var429.wid] & 4 == 0) {
                                        if (rtFlag0) {
                                            var462 = (rtOwner0._level == null ? null : rtOwner0._level.map);
                                            if (var55 >= 0 && var55 < var462.wid && var427 >= 0 && var427 < var462.hei) {
                                                if (var462.collisions[var55 + var427 * var462.wid] & 8 != 0) {
                                                    if (var462.hasColl(var55, var427 + 1)) {
                                                        var rtIndex = var427 - 1;
                                                        var64 = var55 >= 0 && var55 < var462.wid && rtIndex >= 0 && rtIndex < var462.hei && var462.collisions[var55 + (rtIndex) * var462.wid] & 512 != 0;
                                                    } else {
                                                        var64 = true;
                                                    }
                                                } else {
                                                    var64 = false;
                                                }
                                            } else {
                                                var64 = false;
                                            }
                                        } else {
                                            var64 = false;
                                        }
                                    } else {
                                        var64 = true;
                                    }
                                    var var66: Bool;
                                    if (!var64) {
                                        var var516: LevelMap;
                                        var516 = (rtOwner0._level == null ? null : rtOwner0._level.map);
                                        var var518: Int;
                                        var518 = cast(rtLimit0, Int);
                                        var wid4: Int;
                                        var var521: Int;
                                        var521 = var55 + var427 * var516.wid;
                                        if (var521 >= var516.fastSpots.length) {
                                            var66 = false;
                                        } else {
                                            var var526: SpotFlags;
                                            var526 = var516.fastSpots[var521];
                                            if (var526 != null && (var518 > 31 ? var526.high : var526.low) & 1 << var518 != 0) { var66 = true; } else { var66 = false; }
                                        }
                                    } else {
                                        var66 = true;
                                    }
                                    if (!var66) {
                                        var426 = false;
                                        break;
                                    }
                                    var425 -= var421;
                                    if (var425 < 0) {
                                        var55 += var56;
                                        var425 += var418;
                                    }
                                }
                            } else {
                                for (var543 in var192...var36 + 1) {
                                    var var545: LevelMap;
                                    var545 = (rtOwner0._level == null ? null : rtOwner0._level.map);
                                    var var581: LevelMap;
                                    var var636: Bool;
                                    if (!(var543 >= 0 && var543 < var545.wid && var55 >= 0 && var55 < var545.hei) || (var543 >= 0 && var543 < var545.wid && var55 >= 0 && var55 < var545.hei ? var545.collisions[var543 + var55 * var545.wid] & 1 != 0 : true) && var545.collisions[var543 + var55 * var545.wid] & 4 == 0) {
                                        if (rtFlag0) {
                                            var581 = (rtOwner0._level == null ? null : rtOwner0._level.map);
                                            if (var543 >= 0 && var543 < var581.wid && var55 >= 0 && var55 < var581.hei) {
                                                if (var581.collisions[var543 + var55 * var581.wid] & 8 != 0) {
                                                    if (var581.hasColl(var543, var55 + 1)) {
                                                        var rtIndex = var55 - 1;
                                                        var636 = var543 >= 0 && var543 < var581.wid && rtIndex >= 0 && rtIndex < var581.hei && var581.collisions[var543 + (rtIndex) * var581.wid] & 512 != 0;
                                                    } else {
                                                        var636 = true;
                                                    }
                                                } else {
                                                    var636 = false;
                                                }
                                            } else {
                                                var636 = false;
                                            }
                                        } else {
                                            var636 = false;
                                        }
                                    } else {
                                        var636 = true;
                                    }
                                    var var646: Bool;
                                    if (!var636) {
                                        var var638: LevelMap;
                                        var638 = (rtOwner0._level == null ? null : rtOwner0._level.map);
                                        var var640: Int;
                                        var640 = cast(rtLimit0, Int);
                                        var wid7: Int;
                                        var var643: Int;
                                        var643 = var543 + var55 * var638.wid;
                                        if (var643 >= var638.fastSpots.length) {
                                            var646 = false;
                                        } else {
                                            var var649: SpotFlags;
                                            var649 = var638.fastSpots[var643];
                                            if (var649 != null && (var640 > 31 ? var649.high : var649.low) & 1 << var640 != 0) { var646 = true; } else { var646 = false; }
                                        }
                                    } else {
                                        var646 = true;
                                    }
                                    if (!var646) {
                                        var426 = false;
                                        break;
                                    }
                                    var425 -= var421;
                                    if (var425 < 0) {
                                        var55 += var56;
                                        var425 += var418;
                                    }
                                }
                            }
                            var170 = var426;
                        }
                    } else {
                        var var663: Int;
                        var663 = var161;
                        var var664: Int;
                        var664 = var169;
                        var var665: Int;
                        var665 = var178;
                        var var666: Int;
                        var666 = var191;
                        var var67: ((Int, Int) -> Bool);
                        var67 = (rtFlag0 ? this.isPositionEmptyWithoutOneWay : this.isPositionEmpty);
                        if (!(var67(var161, var169) && var67(var178, var191))) {
                            var170 = false;
                        } else {
                            var var670: Int;
                            var670 = var191 - var169;
                            var var671: Int;
                            var671 = var178 - var161;
                            var var673: Int;
                            var673 = (var670 < 0 ? -var670 : var670);
                            var var675: Int;
                            var675 = (var671 < 0 ? -var671 : var671);
                            var var676: Bool;
                            var676 = var673 > var675;
                            if (var676) {
                                var663 = var169;
                                var664 = var161;
                                var665 = var191;
                                var666 = var178;
                            }
                            if (var665 < var663) {
                                var var677: Int;
                                var677 = var663;
                                var663 = var665;
                                var665 = var677;
                                var var678: Int;
                                var678 = var664;
                                var664 = var666;
                                var666 = var678;
                            }
                            var var679: Int;
                            var679 = var665 - var663;
                            var var680: Int;
                            var680 = var666 - var664;
                            var var684: Int;
                            var var684T: Int = (var680 < 0 ? -var680 : var680);
                            var684 = Math.floor(var684T);
                            var var688: Int;
                            var688 = Math.floor(var679 / 2.0);
                            var var689: Int;
                            var689 = var664;
                            var var690: Int;
                            var690 = (var664 < var666 ? 1 : -1);
                            var var691: Bool;
                            var691 = true;
                            if (var676) {
                                for (var695 in var663...var665 + 1) {
                                    if (!var67(var689, var695)) {
                                        var691 = false;
                                        break;
                                    }
                                    var688 -= var684;
                                    if (var688 < 0) {
                                        var689 += var690;
                                        var688 += var679;
                                    }
                                }
                            } else {
                                for (var705 in var663...var665 + 1) {
                                    if (!var67(var705, var689)) {
                                        var691 = false;
                                        break;
                                    }
                                    var688 -= var684;
                                    if (var688 < 0) {
                                        var689 += var690;
                                        var688 += var679;
                                    }
                                }
                            }
                            var170 = var691;
                        }
                    }
                }
            } else {
                var170 = false;
            }
            if (var170) {
                var cdRecv = e.cd; var cdFps = e.cd;
                cdRecv._setF(870318080, en.inter.WallEgg.HATCH_DURATION * 2.0 * (0.8 + Math.random() * 0.3999999999999999) * cdFps.baseFps, false);
            }
        }
        this.setDepth(Const.DP_ROOM_BACK);
        this._level.fx.gibExplosion((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5);
        var rtPaired28934Obj = this._level.lAudio;
        var rtPaired28934Loader = hxd.Res.get_loader();
        rtPaired28934Obj.playEventAt((cast rtPaired28934Loader.loadCache("sfx/enm/egg_break.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
        var e1: en.Mob = this._level.attachMob(this.mobData);
        e1.setPosCase(this.cx, this.cy, null, null);
        e1.dx = Math.random() * 0.2 * (Std.random(2) * 2 - 1);
        e1.dy = -0.1 + Math.random() * 0.4;
        e1.setNemesisTarget(this._level.game.hero);
        e1.lockAiS(0.1 + Math.random() * 0.19999999999999998);
        e1.setAffectS(63, 99999.0);
        for (i in 0...this.mobData.carriedInfection) {
            e1.setAffectS(115, 99999.0, cast 0, null);
        }
        {
            var spr2: HSprite = this.spr;
            var rtLib:SpriteLib = null;
            var rtRandom = Std.random;
            var lib2: SpriteLib = spr2.lib;
            var rtFrame = 0;
            if (rtFrame < 0 || !lib2.groups.exists("wallEggOpen") || (lib2.groups.get("wallEggOpen") : LibGroup).frames.length <= rtFrame) {
                throw "Unknown group " + "wallEggOpen";
            }
            spr2.set(rtLib, "wallEggOpen", ((rtRandom == null ? Std.random : rtRandom)((lib2.groups.get("wallEggOpen") : LibGroup).frames.length)));
        }
        {
            var core22: HSprite = this.core2;
            var rtLib:SpriteLib = null;
            var rtRandom = Std.random;
            var lib5: SpriteLib = core22.lib;
            var rtFrame = 0;
            if (rtFrame < 0 || !lib5.groups.exists("wallEggOpen") || (lib5.groups.get("wallEggOpen") : LibGroup).frames.length <= rtFrame) {
                throw "Unknown group " + "wallEggOpen";
            }
            core22.set(rtLib, "wallEggOpen", ((rtRandom == null ? Std.random : rtRandom)((lib5.groups.get("wallEggOpen") : LibGroup).frames.length)));
        }
        this.mobData = null;
    }

    public override function onCooldownEnd(k: String, idx: Int): Void {
        super.onCooldownEnd(k, idx);
        if (k == "delayedHatch") {
            this.hatch();
        }
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        if (this.mobData != null && this.isOnScreen && !this.cd.fastCheck.exists(870318080)) {
            for (e in (cast pr.Level.inlineL41(this._level.entitiesByClass, 60929) : Array<en.Hero>)) {
                var var15: Float;
                if (e == null) {
                    var15 = 99999.0;
                } else {
                    var var78: Float;
                    if (e == null) {
                        var78 = 99999.0;
                    } else {
                        var cx3: Int;
                        cx3 = this.cx;
                        var cx2: Float;
                        cx2 = this.cx;
                        var xr2: Float;
                        xr2 = this.xr;
                        var var81: Float;
                        var81 = cx2 + this.xr;
                        var eCx: Int;
                        eCx = e.cx;
                        var eCx2: Float;
                        eCx2 = e.cx;
                        var eXr: Float;
                        eXr = e.xr;
                        var var85: Float;
                        var85 = var81 - (eCx2 + e.xr);
                        var cy2: Int;
                        cy2 = this.cy;
                        var cy3: Float;
                        cy3 = this.cy;
                        var yr2: Float;
                        yr2 = this.yr;
                        var var89: Float;
                        var89 = cy3 + this.yr;
                        var hei2: Float;
                        hei2 = this.hei;
                        var var91: Float;
                        var91 = var89 - 0.020833333333333332 * this.hei;
                        var eCy: Int;
                        eCy = e.cy;
                        var eCy2: Float;
                        eCy2 = e.cy;
                        var eYr: Float;
                        eYr = e.yr;
                        var var95: Float;
                        var95 = eCy2 + e.yr;
                        var eHei: Float;
                        eHei = e.hei;
                        var var98: Float;
                        var98 = var91 - (var95 - 0.020833333333333332 * e.hei);
                        var78 = var85 * var85 + var98 * var98;
                    }
                    var15 = Math.sqrt(var78);
                }
                var var133: Bool;
                if (var15 <= 10.0) {
                    var var29: Bool;
                    var tr0Var165: LevelMap;
                    var tr0Var27: LevelMap;
                    var tr0Var251: LevelMap;
                    var tr0Var267: LevelMap;
                    var tr0Var40: LevelMap;
                    var tr0Var358: LevelMap;
                    var tr0Var390: Int;
                    var tr0Var651: Int;
                    var tr0RtFlag0:Bool = false;
                    var tr0RtLimit0:Null<Int> = null;
                    var tr0RtOwner0:Entity = this;
                    var tr0Var24: Bool;
                    if (Std.is(e, en.inter.Door) || Std.is(e, en.active.EtheralDoorSocle)) {
                        var tr0Var22: LevelMap = (this._level == null ? null : this._level.map);
                        var tr0HCx: Int = e.cx;
                        var tr0HCy: Int = e.cy;
                        tr0Var24 = tr0Var22.hasColl(tr0HCx, tr0HCy);
                    } else {
                        tr0Var24 = false;
                    }
                    if (tr0Var24) {
                        var133 = super.sightCheckCase(e.cx - 1, e.cy, (null : Null<Int>)) || super.sightCheckCase(e.cx + 1, e.cy, (null : Null<Int>));
                    } else {
                        var tr0Var132: Int = Std.int((this.cx + this.xr) * 24.0 / 24.0);
                        var tr0Var140: Int = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
                        var tr0Var149: Int = Std.int((e.cx + e.xr) * 24.0 / 24.0);
                        var tr0Var162: Int = Std.int(((e.cy + e.yr) * 24.0 - e.hei * 0.5) / 24.0);
                        if (tr0RtLimit0 != null) {
                            var tr0Var163: Int = tr0Var132;
                            var tr0Var34: Int = tr0Var140;
                            var tr0Var35: Int = tr0Var149;
                            var tr0Var36: Int = tr0Var162;
                            if ((this : Entity)._level == null) {
                                tr0Var165 = null;
                            } else {
                                tr0Var165 = (this : Entity)._level.map;
                            }
                            var tr0Var42: Bool;
                            if (!(tr0Var132 >= 0 && tr0Var132 < tr0Var165.wid && tr0Var140 >= 0 && tr0Var140 < tr0Var165.hei) || tr0Var165.hasColl(tr0Var132, tr0Var140) && tr0Var165.collisions[tr0Var132 + tr0Var140 * tr0Var165.wid] & 4 == 0) {
                                if (tr0RtFlag0) {
                                    if ((this : Entity)._level == null) {
                                        tr0Var27 = null;
                                    } else {
                                        tr0Var27 = (this : Entity)._level.map;
                                    }
                                    if (tr0Var132 >= 0 && tr0Var132 < tr0Var27.wid && tr0Var140 >= 0 && tr0Var140 < tr0Var27.hei) {
                                        if (tr0Var27.collisions[tr0Var132 + tr0Var140 * tr0Var27.wid] & 8 != 0) {
                                            if (tr0Var27.hasColl(tr0Var132, tr0Var140 + 1)) {
                                                var tr0RtIndex = tr0Var140 - 1;
                                                tr0Var42 = tr0Var132 >= 0 && tr0Var132 < tr0Var27.wid && tr0RtIndex >= 0 && tr0RtIndex < tr0Var27.hei && tr0Var27.collisions[tr0Var132 + (tr0RtIndex) * tr0Var27.wid] & 512 != 0;
                                            } else {
                                                tr0Var42 = true;
                                            }
                                        } else {
                                            tr0Var42 = false;
                                        }
                                    } else {
                                        tr0Var42 = false;
                                    }
                                } else {
                                    tr0Var42 = false;
                                }
                            } else {
                                tr0Var42 = true;
                            }
                            var tr0Var45: Bool;
                            if (!tr0Var42) {
                                if ((this : Entity)._level == null) {
                                    tr0Var251 = null;
                                } else {
                                    tr0Var251 = (this : Entity)._level.map;
                                }
                                var tr0Var253: Int = cast(tr0RtLimit0, Int);
                                var tr0Var256: Int = tr0Var132 + tr0Var140 * tr0Var251.wid;
                                if (tr0Var256 >= tr0Var251.fastSpots.length) {
                                    tr0Var45 = false;
                                } else {
                                    var tr0Var46: SpotFlags = tr0Var251.fastSpots[tr0Var256];
                                    if (tr0Var46 != null && (tr0Var253 > 31 ? tr0Var46.high : tr0Var46.low) & 1 << tr0Var253 != 0) { tr0Var45 = true; } else { tr0Var45 = false; }
                                }
                            } else {
                                tr0Var45 = true;
                            }
                            var tr0Var377: Bool;
                            if (tr0Var45) {
                                if ((this : Entity)._level == null) {
                                    tr0Var267 = null;
                                } else {
                                    tr0Var267 = (this : Entity)._level.map;
                                }
                                var tr0Var49: Bool;
                                if (!(tr0Var149 >= 0 && tr0Var149 < tr0Var267.wid && tr0Var162 >= 0 && tr0Var162 < tr0Var267.hei) || tr0Var267.hasColl(tr0Var149, tr0Var162) && tr0Var267.collisions[tr0Var149 + tr0Var162 * tr0Var267.wid] & 4 == 0) {
                                    if (tr0RtFlag0) {
                                        if ((this : Entity)._level == null) {
                                            tr0Var40 = null;
                                        } else {
                                            tr0Var40 = (this : Entity)._level.map;
                                        }
                                        if (tr0Var149 >= 0 && tr0Var149 < tr0Var40.wid && tr0Var162 >= 0 && tr0Var162 < tr0Var40.hei) {
                                            if (tr0Var40.collisions[tr0Var149 + tr0Var162 * tr0Var40.wid] & 8 != 0) {
                                                if (tr0Var40.hasColl(tr0Var149, tr0Var162 + 1)) {
                                                    var tr0RtIndex = tr0Var162 - 1;
                                                    tr0Var49 = tr0Var149 >= 0 && tr0Var149 < tr0Var40.wid && tr0RtIndex >= 0 && tr0RtIndex < tr0Var40.hei && tr0Var40.collisions[tr0Var149 + (tr0RtIndex) * tr0Var40.wid] & 512 != 0;
                                                } else {
                                                    tr0Var49 = true;
                                                }
                                            } else {
                                                tr0Var49 = false;
                                            }
                                        } else {
                                            tr0Var49 = false;
                                        }
                                    } else {
                                        tr0Var49 = false;
                                    }
                                } else {
                                    tr0Var49 = true;
                                }
                                var tr0Var50: Bool;
                                if (!tr0Var49) {
                                    if ((this : Entity)._level == null) {
                                        tr0Var358 = null;
                                    } else {
                                        tr0Var358 = (this : Entity)._level.map;
                                    }
                                    var tr0Var360: Int = cast(tr0RtLimit0, Int);
                                    var tr0Var363: Int = tr0Var149 + tr0Var162 * tr0Var358.wid;
                                    if (tr0Var363 >= tr0Var358.fastSpots.length) {
                                        tr0Var50 = false;
                                    } else {
                                        var tr0Var368: SpotFlags = tr0Var358.fastSpots[tr0Var363];
                                        if (tr0Var368 != null && (tr0Var360 > 31 ? tr0Var368.high : tr0Var368.low) & 1 << tr0Var360 != 0) { tr0Var50 = true; } else { tr0Var50 = false; }
                                    }
                                } else {
                                    tr0Var50 = true;
                                }
                                tr0Var377 = !tr0Var50;
                            } else {
                                tr0Var377 = true;
                            }
                            if (tr0Var377) {
                                var133 = false;
                            } else {
                                var tr0Var380: Int = tr0Var162 - tr0Var140;
                                var tr0Var381: Int = tr0Var149 - tr0Var132;
                                var tr0Var383: Int = (tr0Var380 < 0 ? -tr0Var380 : tr0Var380);
                                var tr0Var385: Int = (tr0Var381 < 0 ? -tr0Var381 : tr0Var381);
                                var tr0Var386: Bool = tr0Var383 > tr0Var385;
                                if (tr0Var386) {
                                    tr0Var163 = tr0Var140;
                                    tr0Var34 = tr0Var132;
                                    tr0Var35 = tr0Var162;
                                    tr0Var36 = tr0Var149;
                                }
                                if (tr0Var35 < tr0Var163) {
                                    var tr0Var387: Int = tr0Var163;
                                    tr0Var163 = tr0Var35;
                                    tr0Var35 = tr0Var387;
                                    var tr0Var388: Int = tr0Var34;
                                    tr0Var34 = tr0Var36;
                                    tr0Var36 = tr0Var388;
                                }
                                var tr0Var389: Int = tr0Var35 - tr0Var163;
                                var tr0Var390: Int = tr0Var36 - tr0Var34;
                                var tr0Var392T: Int = (tr0Var390 < 0 ? -tr0Var390 : tr0Var390);
                                var tr0Var392: Int = Math.floor(tr0Var392T);
                                var tr0Var396: Int = Math.floor(tr0Var389 / 2.0);
                                var tr0Var54: Int = tr0Var34;
                                var tr0Var55: Int = (tr0Var34 < tr0Var36 ? 1 : -1);
                                var tr0Var397: Bool = true;
                                if (tr0Var386) {
                                    for (tr0Var398 in tr0Var163...(tr0Var35 + 1)) {
                                        var tr0Var400: LevelMap = (tr0RtOwner0._level == null ? null : tr0RtOwner0._level.map);
                                        var tr0Var63: Bool;
                                        if (!(tr0Var54 >= 0 && tr0Var54 < tr0Var400.wid && tr0Var398 >= 0 && tr0Var398 < tr0Var400.hei) || (tr0Var54 >= 0 && tr0Var54 < tr0Var400.wid && tr0Var398 >= 0 && tr0Var398 < tr0Var400.hei ? tr0Var400.collisions[tr0Var54 + tr0Var398 * tr0Var400.wid] & 1 != 0 : true) && tr0Var400.collisions[tr0Var54 + tr0Var398 * tr0Var400.wid] & 4 == 0) {
                                            if (tr0RtFlag0) {
                                                var tr0Var433: LevelMap = (tr0RtOwner0._level == null ? null : tr0RtOwner0._level.map);
                                                if (tr0Var54 >= 0 && tr0Var54 < tr0Var433.wid && tr0Var398 >= 0 && tr0Var398 < tr0Var433.hei) {
                                                    if (tr0Var433.collisions[tr0Var54 + tr0Var398 * tr0Var433.wid] & 8 != 0) {
                                                        if (tr0Var433.hasColl(tr0Var54, tr0Var398 + 1)) {
                                                            var tr0RtIndex = tr0Var398 - 1;
                                                            tr0Var63 = tr0Var54 >= 0 && tr0Var54 < tr0Var433.wid && tr0RtIndex >= 0 && tr0RtIndex < tr0Var433.hei && tr0Var433.collisions[tr0Var54 + (tr0RtIndex) * tr0Var433.wid] & 512 != 0;
                                                        } else {
                                                            tr0Var63 = true;
                                                        }
                                                    } else {
                                                        tr0Var63 = false;
                                                    }
                                                } else {
                                                    tr0Var63 = false;
                                                }
                                            } else {
                                                tr0Var63 = false;
                                            }
                                        } else {
                                            tr0Var63 = true;
                                        }
                                        var tr0Var65: Bool;
                                        if (!tr0Var63) {
                                            var tr0Var487: LevelMap = (tr0RtOwner0._level == null ? null : tr0RtOwner0._level.map);
                                            var tr0Var489: Int = cast(tr0RtLimit0, Int);
                                            var tr0Var492: Int = tr0Var54 + tr0Var398 * tr0Var487.wid;
                                            if (tr0Var492 >= tr0Var487.fastSpots.length) {
                                                tr0Var65 = false;
                                            } else {
                                                var tr0Var497: SpotFlags = tr0Var487.fastSpots[tr0Var492];
                                                if (tr0Var497 != null && (tr0Var489 > 31 ? tr0Var497.high : tr0Var497.low) & 1 << tr0Var489 != 0) { tr0Var65 = true; } else { tr0Var65 = false; }
                                            }
                                        } else {
                                            tr0Var65 = true;
                                        }
                                        if (!tr0Var65) {
                                            tr0Var397 = false;
                                            break;
                                        }
                                        tr0Var396 -= tr0Var392;
                                        if (tr0Var396 < 0) {
                                            tr0Var54 += tr0Var55;
                                            tr0Var396 += tr0Var389;
                                        }
                                    }
                                } else {
                                    for (tr0Var514 in tr0Var163...(tr0Var35 + 1)) {
                                        var tr0Var516: LevelMap = (tr0RtOwner0._level == null ? null : tr0RtOwner0._level.map);
                                        var tr0Var607: Bool;
                                        if (!(tr0Var514 >= 0 && tr0Var514 < tr0Var516.wid && tr0Var54 >= 0 && tr0Var54 < tr0Var516.hei) || (tr0Var514 >= 0 && tr0Var514 < tr0Var516.wid && tr0Var54 >= 0 && tr0Var54 < tr0Var516.hei ? tr0Var516.collisions[tr0Var514 + tr0Var54 * tr0Var516.wid] & 1 != 0 : true) && tr0Var516.collisions[tr0Var514 + tr0Var54 * tr0Var516.wid] & 4 == 0) {
                                            if (tr0RtFlag0) {
                                                var tr0Var552: LevelMap = (tr0RtOwner0._level == null ? null : tr0RtOwner0._level.map);
                                                if (tr0Var514 >= 0 && tr0Var514 < tr0Var552.wid && tr0Var54 >= 0 && tr0Var54 < tr0Var552.hei) {
                                                    if (tr0Var552.collisions[tr0Var514 + tr0Var54 * tr0Var552.wid] & 8 != 0) {
                                                        if (tr0Var552.hasColl(tr0Var514, tr0Var54 + 1)) {
                                                            var tr0RtIndex = tr0Var54 - 1;
                                                            tr0Var607 = tr0Var514 >= 0 && tr0Var514 < tr0Var552.wid && tr0RtIndex >= 0 && tr0RtIndex < tr0Var552.hei && tr0Var552.collisions[tr0Var514 + (tr0RtIndex) * tr0Var552.wid] & 512 != 0;
                                                        } else {
                                                            tr0Var607 = true;
                                                        }
                                                    } else {
                                                        tr0Var607 = false;
                                                    }
                                                } else {
                                                    tr0Var607 = false;
                                                }
                                            } else {
                                                tr0Var607 = false;
                                            }
                                        } else {
                                            tr0Var607 = true;
                                        }
                                        var tr0Var617: Bool;
                                        if (!tr0Var607) {
                                            var tr0Var609: LevelMap = (tr0RtOwner0._level == null ? null : tr0RtOwner0._level.map);
                                            var tr0Var611: Int = cast(tr0RtLimit0, Int);
                                            var tr0Var614: Int = tr0Var514 + tr0Var54 * tr0Var609.wid;
                                            if (tr0Var614 >= tr0Var609.fastSpots.length) {
                                                tr0Var617 = false;
                                            } else {
                                                var tr0Var620: SpotFlags = tr0Var609.fastSpots[tr0Var614];
                                                if (tr0Var620 != null && (tr0Var611 > 31 ? tr0Var620.high : tr0Var620.low) & 1 << tr0Var611 != 0) { tr0Var617 = true; } else { tr0Var617 = false; }
                                            }
                                        } else {
                                            tr0Var617 = true;
                                        }
                                        if (!tr0Var617) {
                                            tr0Var397 = false;
                                            break;
                                        }
                                        tr0Var396 -= tr0Var392;
                                        if (tr0Var396 < 0) {
                                            tr0Var54 += tr0Var55;
                                            tr0Var396 += tr0Var389;
                                        }
                                    }
                                }
                                var133 = tr0Var397;
                            }
                        } else {
                            var tr0Var634: Int = tr0Var132;
                            var tr0Var635: Int = tr0Var140;
                            var tr0Var636: Int = tr0Var149;
                            var tr0Var637: Int = tr0Var162;
                            var tr0Var66: ((Int, Int) -> Bool) = (tr0RtFlag0 ? this.isPositionEmptyWithoutOneWay : this.isPositionEmpty);
                            if (!(tr0Var66(tr0Var132, tr0Var140) && tr0Var66(tr0Var149, tr0Var162))) {
                                var133 = false;
                            } else {
                                var tr0Var641: Int = tr0Var162 - tr0Var140;
                                var tr0Var642: Int = tr0Var149 - tr0Var132;
                                var tr0Var644: Int = (tr0Var641 < 0 ? -tr0Var641 : tr0Var641);
                                var tr0Var646: Int = (tr0Var642 < 0 ? -tr0Var642 : tr0Var642);
                                var tr0Var647: Bool = tr0Var644 > tr0Var646;
                                if (tr0Var647) {
                                    tr0Var634 = tr0Var140;
                                    tr0Var635 = tr0Var132;
                                    tr0Var636 = tr0Var162;
                                    tr0Var637 = tr0Var149;
                                }
                                if (tr0Var636 < tr0Var634) {
                                    var tr0Var648: Int = tr0Var634;
                                    tr0Var634 = tr0Var636;
                                    tr0Var636 = tr0Var648;
                                    var tr0Var649: Int = tr0Var635;
                                    tr0Var635 = tr0Var637;
                                    tr0Var637 = tr0Var649;
                                }
                                var tr0Var650: Int = tr0Var636 - tr0Var634;
                                var tr0Var651: Int = tr0Var637 - tr0Var635;
                                var tr0Var655T: Int = (tr0Var651 < 0 ? -tr0Var651 : tr0Var651);
                                var tr0Var655: Int = Math.floor(tr0Var655T);
                                var tr0Var659: Int = Math.floor(tr0Var650 / 2.0);
                                var tr0Var660: Int = tr0Var635;
                                var tr0Var661: Int = (tr0Var635 < tr0Var637 ? 1 : -1);
                                var tr0Var662: Bool = true;
                                if (tr0Var647) {
                                    for (tr0Var666 in tr0Var634...(tr0Var636 + 1)) {
                                        if (!tr0Var66(tr0Var660, tr0Var666)) {
                                            tr0Var662 = false;
                                            break;
                                        }
                                        tr0Var659 -= tr0Var655;
                                        if (tr0Var659 < 0) {
                                            tr0Var660 += tr0Var661;
                                            tr0Var659 += tr0Var650;
                                        }
                                    }
                                } else {
                                    for (tr0Var676 in tr0Var634...(tr0Var636 + 1)) {
                                        if (!tr0Var66(tr0Var676, tr0Var660)) {
                                            tr0Var662 = false;
                                            break;
                                        }
                                        tr0Var659 -= tr0Var655;
                                        if (tr0Var659 < 0) {
                                            tr0Var660 += tr0Var661;
                                            tr0Var659 += tr0Var650;
                                        }
                                    }
                                }
                                var133 = tr0Var662;
                            }
                        }
                    }
                } else {
                    var133 = false;
                }
                if (var133) {
                    var cd3: tool.Cooldown;
                    cd3 = this.cd;
                    var cd2: tool.Cooldown;
                    cd2 = this.cd;
                    var var708: Float;
                    var708 = en.inter.WallEgg.HATCH_DURATION * (0.6 + Math.random() * 0.9);
                    var baseFps2: Float;
                    baseFps2 = cd2.baseFps;
                    cd3._setF(870318080, var708 * cd2.baseFps, false);
                    break;
                }
            }
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.WallEgg.__eclids;
    }

    public override function getCLID(): Int {
        return en.inter.WallEgg.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        __ctx.addKnownRef(this.mobData);
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("mobData");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PSerializable("level.Mob"));
        schema.isFinal = hxbit.Serializer.isClassFinal(en.inter.WallEgg.__clid);
        return schema;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        this.mobData = (cast __ctx.getRef(Pkg_level_LevelTypes_Mob, Pkg_level_LevelTypes_Mob.__clid) : Pkg_level_LevelTypes_Mob);
    }

    public static function __anon_25022(pts: __ClosureCtx_10810, marks: Int, this_: Int): Void {
        var var4: LevelMap = ((switch (pts) { case __ClosureCtx_10810.Ctx(_, _, __param): __param; })._level == null ? null : (switch (pts) { case __ClosureCtx_10810.Ctx(_, _, __param): __param; })._level.map);
        var var38: Bool;
        if (var4.hasColl(marks, this_)) {
            if ((switch (pts) { case __ClosureCtx_10810.Ctx(_, _, __param): __param; })._level != null) {
                var map2: LevelMap;
                map2 = (switch (pts) { case __ClosureCtx_10810.Ctx(_, _, __param): __param; })._level.map;
            }
            var coordId2: Int = Const.coordId(marks, this_);
            var38 = !(switch (pts) { case __ClosureCtx_10810.Ctx(_, __param, _): __param; }).exists(coordId2);
        } else {
            var38 = false;
        }
        if (var38) {
            if ((switch (pts) { case __ClosureCtx_10810.Ctx(_, _, __param): __param; })._level != null) {
                var map3: LevelMap;
                map3 = (switch (pts) { case __ClosureCtx_10810.Ctx(_, _, __param): __param; })._level.map;
            }
            var coordId3: Int = Const.coordId(marks, this_);
            (switch (pts) { case __ClosureCtx_10810.Ctx(_, __param, _): __param; }).set(coordId3, true);
            (switch (pts) { case __ClosureCtx_10810.Ctx(__param, _, _): __param; }).push(new tool.CPoint(marks, this_));
        }
    }
}
