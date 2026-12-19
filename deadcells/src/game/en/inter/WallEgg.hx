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
        var dh: tool.DecisionHelper = new tool.DecisionHelper((cast Bresenham.getDisc(cx, cy, 9) : Array<Dynamic>));
        var dhElementsCount: Int = dh.elementsCount;
        for (var55 in 0...dhElementsCount) {
            var var168: Bool;
            if (!dh.all[var55].out) {
                var item2: h2d.col.IPoint;
                item2 = dh.all[var55].item;
                var var23: LevelMap;
                if (this._level == null) {
                    var23 = null;
                } else {
                    var23 = this._level.map;
                }
                var x2: Int;
                x2 = item2.x;
                var y2: Int;
                y2 = item2.y;
                var var165: Bool;
                if (!(x2 < 0 || x2 >= var23.wid || y2 < 0 || y2 >= var23.hei || var23.collisions[x2 + y2 * var23.wid] & 1 != 0)) {
                    var var27: LevelMap;
                    if (this._level == null) {
                        var27 = null;
                    } else {
                        var27 = this._level.map;
                    }
                    var var82: Int;
                    var82 = item2.x - 1;
                    var y3: Int;
                    y3 = item2.y;
                    var var34: Bool;
                    if (!(var82 < 0 || var82 >= var27.wid || y3 < 0 || y3 >= var27.hei || var27.collisions[var82 + y3 * var27.wid] & 1 != 0)) {
                        var var32: LevelMap;
                        if (this._level == null) {
                            var32 = null;
                        } else {
                            var32 = this._level.map;
                        }
                        var var103: Int;
                        var103 = item2.x + 1;
                        var y4: Int;
                        y4 = item2.y;
                        var34 = var103 < 0 || var103 >= var32.wid || y4 < 0 || y4 >= var32.hei || var32.collisions[var103 + y4 * var32.wid] & 1 != 0;
                    } else {
                        var34 = true;
                    }
                    var var37: Bool;
                    if (!var34) {
                        var var120: LevelMap;
                        if (this._level == null) {
                            var120 = null;
                        } else {
                            var120 = this._level.map;
                        }
                        var x3: Int;
                        x3 = item2.x;
                        var var125: Int;
                        var125 = item2.y - 1;
                        var37 = x3 < 0 || x3 >= var120.wid || var125 < 0 || var125 >= var120.hei || var120.collisions[x3 + var125 * var120.wid] & 1 != 0;
                    } else {
                        var37 = true;
                    }
                    if (!var37) {
                        var var143: LevelMap;
                        if (this._level == null) {
                            var143 = null;
                        } else {
                            var143 = this._level.map;
                        }
                        var x4: Int;
                        x4 = item2.x;
                        var var148: Int;
                        var148 = item2.y + 1;
                        var165 = x4 < 0 || x4 >= var143.wid || var148 < 0 || var148 >= var143.hei || var143.collisions[x4 + var148 * var143.wid] & 1 != 0;
                    } else {
                        var165 = true;
                    }
                } else {
                    var165 = false;
                }
                var168 = !var165;
            } else {
                var168 = false;
            }
            if (var168) {
                dh.all[var55].out = true;
            }
        }
        for (e in (cast pr.Level.inlineL41(this._level.entitiesByClass, 35915) : Array<en.inter.WallEgg>)) {
            if (e != this) {
                var dhElementsCount2: Int;
                dhElementsCount2 = dh.elementsCount;
                for (var186 in 0...dhElementsCount2) {
                    var var203: Bool;
                    if (!dh.all[var186].out) {
                        var item3: h2d.col.IPoint;
                        item3 = dh.all[var186].item;
                        var203 = item3.x == e.cx && item3.y == e.cy;
                    } else {
                        var203 = false;
                    }
                    if (var203) {
                        dh.all[var186].out = true;
                    }
                }
            }
        }
        var dhElementsCount3: Int = dh.elementsCount;
        for (var212 in 0...dhElementsCount3) {
            var var234: Bool;
            if (!dh.all[var212].out) {
                var item4: h2d.col.IPoint;
                item4 = dh.all[var212].item;
                var y5: Int;
                y5 = item4.y;
                var var228: LevelMap;
                if (this._level == null) {
                    var228 = null;
                } else {
                    var228 = this._level.map;
                }
                var234 = var228.getGroundY(item4.x, y5) - y5 > 7;
            } else {
                var234 = false;
            }
            if (var234) {
                dh.all[var212].out = true;
            }
        }
        var dhElementsCount4: Int = dh.elementsCount;
        for (var243 in 0...dhElementsCount4) {
            if (!dh.all[var243].out) {
                var item5: h2d.col.IPoint;
                item5 = dh.all[var243].item;
                var var258: LevelMap;
                if (this._level == null) {
                    var258 = null;
                } else {
                    var258 = this._level.map;
                }
                var x5: Int;
                x5 = item5.x;
                var y6: Int;
                y6 = item5.y;
                var var264: Int;
                if (this._level == null) {
                    var264 = -1;
                } else {
                    var var266: LevelMap;
                    if (this._level == null) {
                        var266 = null;
                    } else {
                        var266 = this._level.map;
                    }
                    var cx2: Int;
                    cx2 = this.cx;
                    var cy2: Int;
                    cy2 = this.cy;
                    var var279: Int;
                    if (cx2 >= 0 && cx2 < var266.wid && cy2 >= 0 && cy2 < var266.hei) {
                        var279 = var266.cellToRoom[cx2 + cy2 * var266.wid];
                    } else {
                        var279 = -1;
                    }
                    var264 = var279;
                }
                var var285: tool.DecisionHelper.DecisionElement;
                var285 = dh.all[var243];
                var score2: Float;
                score2 = var285.score;
                var var298: Int;
                if (x5 >= 0 && x5 < var258.wid && y6 >= 0 && y6 < var258.hei) {
                    var298 = var258.cellToRoom[x5 + y6 * var258.wid];
                } else {
                    var298 = -1;
                }
                var285.score = score2 + (var298 != var264 ? -10.0 : 0.0);
            }
        }
        var dhElementsCount5: Int = dh.elementsCount;
        for (var306 in 0...dhElementsCount5) {
            if (!dh.all[var306].out) {
                var item6: h2d.col.IPoint;
                item6 = dh.all[var306].item;
                var var322: tool.DecisionHelper.DecisionElement;
                var322 = dh.all[var306];
                var322.score += (super.sightCheckCase(item6.x, item6.y, false, null) ? 10.0 : 0.0);
            }
        }
        var dhElementsCount6: Int = dh.elementsCount;
        for (var333 in 0...dhElementsCount6) {
            if (!dh.all[var333].out) {
                var item7: h2d.col.IPoint;
                item7 = dh.all[var333].item;
                var var348: LevelMap;
                if (this._level == null) {
                    var348 = null;
                } else {
                    var348 = this._level.map;
                }
                var x6: Int;
                x6 = item7.x;
                var var353: Int;
                var353 = item7.y + 1;
                var var356: tool.DecisionHelper.DecisionElement;
                var356 = dh.all[var333];
                var356.score += (x6 < 0 || x6 >= var348.wid || var353 < 0 || var353 >= var348.hei || var348.collisions[x6 + var353 * var348.wid] & 1 != 0 ? 2.0 : 0.0);
            }
        }
        var dhElementsCount7: Int = dh.elementsCount;
        for (var381 in 0...dhElementsCount7) {
            if (!dh.all[var381].out) {
                var item8: h2d.col.IPoint;
                item8 = dh.all[var381].item;
                var var396: LevelMap;
                if (this._level == null) {
                    var396 = null;
                } else {
                    var396 = this._level.map;
                }
                var var400: Int;
                var400 = item8.x - 1;
                var y7: Int;
                y7 = item8.y;
                var var481: Float;
                if (var400 < 0 || var400 >= var396.wid || y7 < 0 || y7 >= var396.hei || var396.collisions[var400 + y7 * var396.wid] & 1 != 0) {
                    var var420: LevelMap;
                    if (this._level == null) {
                        var420 = null;
                    } else {
                        var420 = this._level.map;
                    }
                    var var424: Int;
                    var424 = item8.x - 1;
                    var y8: Int;
                    y8 = item8.y;
                    var var479: Bool;
                    if (var424 >= 0 && var424 < var420.wid && y8 >= 0 && y8 < var420.hei) {
                        if (var420.collisions[var424 + y8 * var420.wid] & 8 != 0) {
                            if (var424 < 0 || var424 >= var420.wid || y8 + 1 < 0 || y8 + 1 >= var420.hei || var420.collisions[var424 + (y8 + 1) * var420.wid] & 1 != 0) {
                                var479 = var424 >= 0 && var424 < var420.wid && y8 - 1 >= 0 && y8 - 1 < var420.hei && var420.collisions[var424 + (y8 - 1) * var420.wid] & 512 != 0;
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
                var var485: tool.DecisionHelper.DecisionElement;
                var485 = dh.all[var381];
                var485.score += var481;
            }
        }
        var dhElementsCount8: Int = dh.elementsCount;
        for (var492 in 0...dhElementsCount8) {
            if (!dh.all[var492].out) {
                var item9: h2d.col.IPoint;
                item9 = dh.all[var492].item;
                var var507: LevelMap;
                if (this._level == null) {
                    var507 = null;
                } else {
                    var507 = this._level.map;
                }
                var var511: Int;
                var511 = item9.x + 1;
                var y9: Int;
                y9 = item9.y;
                var var592: Float;
                if (var511 < 0 || var511 >= var507.wid || y9 < 0 || y9 >= var507.hei || var507.collisions[var511 + y9 * var507.wid] & 1 != 0) {
                    var var531: LevelMap;
                    if (this._level == null) {
                        var531 = null;
                    } else {
                        var531 = this._level.map;
                    }
                    var var535: Int;
                    var535 = item9.x + 1;
                    var y10: Int;
                    y10 = item9.y;
                    var var590: Bool;
                    if (var535 >= 0 && var535 < var531.wid && y10 >= 0 && y10 < var531.hei) {
                        if (var531.collisions[var535 + y10 * var531.wid] & 8 != 0) {
                            if (var535 < 0 || var535 >= var531.wid || y10 + 1 < 0 || y10 + 1 >= var531.hei || var531.collisions[var535 + (y10 + 1) * var531.wid] & 1 != 0) {
                                var590 = var535 >= 0 && var535 < var531.wid && y10 - 1 >= 0 && y10 - 1 < var531.hei && var531.collisions[var535 + (y10 - 1) * var531.wid] & 512 != 0;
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
                var var596: tool.DecisionHelper.DecisionElement;
                var596 = dh.all[var492];
                var596.score += var592;
            }
        }
        var dhElementsCount9: Int = dh.elementsCount;
        for (var603 in 0...dhElementsCount9) {
            if (!dh.all[var603].out) {
                var item10: h2d.col.IPoint;
                item10 = dh.all[var603].item;
                var var618: LevelMap;
                if (this._level == null) {
                    var618 = null;
                } else {
                    var618 = this._level.map;
                }
                var x7: Int;
                x7 = item10.x;
                var var623: Int;
                var623 = item10.y - 1;
                var var703: Float;
                if (x7 < 0 || x7 >= var618.wid || var623 < 0 || var623 >= var618.hei || var618.collisions[x7 + var623 * var618.wid] & 1 != 0) {
                    var var642: LevelMap;
                    if (this._level == null) {
                        var642 = null;
                    } else {
                        var642 = this._level.map;
                    }
                    var x8: Int;
                    x8 = item10.x;
                    var var647: Int;
                    var647 = item10.y - 1;
                    var var701: Bool;
                    if (x8 >= 0 && x8 < var642.wid && var647 >= 0 && var647 < var642.hei) {
                        if (var642.collisions[x8 + var647 * var642.wid] & 8 != 0) {
                            if (x8 < 0 || x8 >= var642.wid || var647 + 1 < 0 || var647 + 1 >= var642.hei || var642.collisions[x8 + (var647 + 1) * var642.wid] & 1 != 0) {
                                var701 = x8 >= 0 && x8 < var642.wid && var647 - 1 >= 0 && var647 - 1 < var642.hei && var642.collisions[x8 + (var647 - 1) * var642.wid] & 512 != 0;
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
                var var707: tool.DecisionHelper.DecisionElement;
                var707 = dh.all[var603];
                var707.score += var703;
            }
        }
        var dhElementsCount10: Int = dh.elementsCount;
        for (var714 in 0...dhElementsCount10) {
            if (!dh.all[var714].out) {
                var item11: h2d.col.IPoint;
                item11 = dh.all[var714].item;
                var var731: Float;
                var731 = this.cx + this.xr;
                var var737: Float;
                var737 = this.cy + this.yr - 0.020833333333333332 * this.hei;
                var var741: Float;
                var741 = item11.x + 0.5;
                var var744: Float;
                var744 = item11.y + 0.5;
                var var747: tool.DecisionHelper.DecisionElement;
                var747 = dh.all[var714];
                var747.score += -Math.sqrt((var731 - var741) * (var731 - var741) + (var737 - var744) * (var737 - var744)) / 5.0;
            }
        }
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
        var var110: LibGroup;
        if (var105 == null) {
            var110 = assetsGameElements2.currentGroup;
        } else {
            var110 = assetsGameElements2.groups.get(var105);
        }
        var var114: Null<Int> = (null == null ? Std.random : null)(var110.frames.length);
        if (var114 == null) {
            var114 = 0;
        }
        var hSprite: HSprite = new HSprite(assetsGameElements2, var105, var114, null);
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
        var dh: tool.DecisionHelper = new tool.DecisionHelper((cast pts : Array<Dynamic>));
        var var49: Int = dh.elementsCount;
        var var61: Int;
        var var60: Int;
        var var69: Int;
        var var71: Int;
        var var67: Int;
        for (var51 in 0...var49) {
            var dhAll: Array<tool.DecisionHelper.DecisionElement>;
            dhAll = cast dh.all;
            var61 = dhAll.length;
            if (!dhAll[var51].out) {
                var dhAll2: Array<tool.DecisionHelper.DecisionElement>;
                dhAll2 = cast dh.all;
                var var185: tool.DecisionHelper.DecisionElement;
                var185 = dh.all[var51];
                var item3: Dynamic;
                item3 = var185.item;
                var item2: tool.CPoint;
                item2 = var185.item;
                var var64: LevelMap;
                if (this._level == null) {
                    var64 = null;
                } else {
                    var64 = this._level.map;
                }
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
                var dhAll3: Array<tool.DecisionHelper.DecisionElement>;
                dhAll3 = cast dh.all;
                var var200: tool.DecisionHelper.DecisionElement;
                var200 = dh.all[var51];
                var200.score += (var72 ? -2.0 : 0.0);
            }
        }
        var49 = dh.elementsCount;
        for (var51 in 0...var49) {
            var dhAll4: Array<tool.DecisionHelper.DecisionElement>;
            dhAll4 = cast dh.all;
            if (!dh.all[var51].out) {
                var dhAll5: Array<tool.DecisionHelper.DecisionElement>;
                dhAll5 = cast dh.all;
                var var213: tool.DecisionHelper.DecisionElement;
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
                var dhAll6: Array<tool.DecisionHelper.DecisionElement>;
                dhAll6 = cast dh.all;
                var var234: tool.DecisionHelper.DecisionElement;
                var234 = dh.all[var51];
                var234.score += -Math.sqrt((var220 - var230) * (var220 - var230) + (var227 - var232) * (var227 - var232));
            }
        }
        var49 = dh.elementsCount;
        for (var51 in 0...var49) {
            var dhAll7: Array<tool.DecisionHelper.DecisionElement>;
            dhAll7 = cast dh.all;
            if (!dh.all[var51].out) {
                var dhAll8: Array<tool.DecisionHelper.DecisionElement>;
                dhAll8 = cast dh.all;
                var var252: tool.DecisionHelper.DecisionElement;
                var252 = dh.all[var51];
                var score2: Float;
                score2 = var252.score;
                var dhAll9: Array<tool.DecisionHelper.DecisionElement>;
                dhAll9 = cast dh.all;
                var var79: tool.DecisionHelper.DecisionElement;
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
                    var dhAll10: Array<tool.DecisionHelper.DecisionElement>;
                    dhAll10 = cast dh.all;
                    var67 = dhAll10.length;
                    if (!dhAll10[var61].out) {
                        var dhAll11: Array<tool.DecisionHelper.DecisionElement>;
                        dhAll11 = cast dh.all;
                        var var290: tool.DecisionHelper.DecisionElement;
                        var290 = dh.all[var61];
                        var item7: Dynamic;
                        item7 = var290.item;
                        if (var290.item == pt) {
                            var dhAll12: Array<tool.DecisionHelper.DecisionElement>;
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
                e = new HSprite(assetsGameElements, "eggLink", var316, null);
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
        e = new HSprite(assetsGameElements3, "wallEggVein", var499, null);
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
        var e1: HSprite = new HSprite(assetsGameElements4, "wallEggVein", var620, null);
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
        var e11: HSprite = new HSprite(assetsGameElements5, "wallEggVein", var752, null);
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
        e = new HSprite(assetsGameElements6, "wallEggGib", var894, null);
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
        this.gibs.push(cast { sy: 0.8 + Math.random() * 0.8, e: e });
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
        e1 = new HSprite(assetsGameElements7, "wallEggGib", var1013, null);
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
        this.gibs.push(cast { sy: 0.8 + Math.random() * 0.8, e: e1 });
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
        e11 = new HSprite(assetsGameElements8, "wallEggGib", var1145, null);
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
        this.gibs.push(cast { sy: 0.8 + Math.random() * 0.8, e: e11 });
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
            var var108: Float;
            if (this.cd.fastCheck.exists(870318080) && this.cd._getRatio(870318080) <= 0.5) {
                var108 = Math.random() * (Std.random(2) * 2 - 1);
            } else {
                var108 = 0.0;
            }
            spr4.posChanged = true;
            spr4.x = x2 + var108;
            var spr5: HSprite = this.spr;
            var y2: Float = spr5.y;
            var var129: Float;
            if (this.cd.fastCheck.exists(870318080) && this.cd._getRatio(870318080) <= 0.5) {
                var129 = Math.random() * (Std.random(2) * 2 - 1);
            } else {
                var129 = 0.0;
            }
            spr5.posChanged = true;
            spr5.y = y2 + var129;
        }
        var spr6: HSprite = this.spr;
        spr6.posChanged = true;
        spr6.y -= this.hei * 0.5;
        var core24: HSprite = this.core2;
        core24.posChanged = true;
        var var141: Float;
        if (this.spr != null) {
            var141 = this.spr.x;
        } else {
            var141 = (this.cx + this.xr) * 24.0;
        }
        core24.x = var141;
        core24.posChanged = true;
        var var150: Float;
        if (this.spr != null) {
            var150 = this.spr.y;
        } else {
            var150 = (this.cy + this.yr) * 24.0;
        }
        core24.y = var150;
        var e1: HSprite = null;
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
            var ftime2: Float;
            ftime2 = var185.ftime;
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
            var ftime3: Float;
            ftime3 = var209.ftime;
            var var218: Float;
            var218 = Math.cos(var207 + var209.ftime * 0.03 + i * 2);
            eE.posChanged = true;
            eE.scaleY = eSy + 0.1 * var218;
            e.e.set_visible(this.mobData == null);
            i++;
        }
        if (this.mobData == null && !this.cd._hasSetF(872415232, (0.3 + Math.random() * 2.7) * this.cd.baseFps, false)) {
            this._level.fx.gibDrop((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null);
        }
        if (this.mobData != null && !this.cd._hasSetF(872415232, (2.0 + Math.random() * 3.0) * this.cd.baseFps, false)) {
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
                var var15: Float;
                if (e == null) {
                    var16 = 99999.0;
                    var15 = 99999.0;
                } else {
                    if (e == null) {
                        var16 = 99999.0;
                    } else {
                        var cx3: Int;
                        cx3 = this.cx;
                        var cx2: Float;
                        cx2 = this.cx;
                        var xr2: Float;
                        xr2 = this.xr;
                        var var118: Float;
                        var118 = cx2 + this.xr;
                        var eCx: Int;
                        eCx = e.cx;
                        var eCx2: Float;
                        eCx2 = e.cx;
                        var eXr: Float;
                        eXr = e.xr;
                        var var122: Float;
                        var122 = var118 - (eCx2 + e.xr);
                        var cy2: Int;
                        cy2 = this.cy;
                        var cy3: Float;
                        cy3 = this.cy;
                        var yr2: Float;
                        yr2 = this.yr;
                        var var126: Float;
                        var126 = cy3 + this.yr;
                        var hei2: Float;
                        hei2 = this.hei;
                        var var128: Float;
                        var128 = var126 - 0.020833333333333332 * this.hei;
                        var eCy: Int;
                        eCy = e.cy;
                        var eCy2: Float;
                        eCy2 = e.cy;
                        var eYr: Float;
                        eYr = e.yr;
                        var var132: Float;
                        var132 = eCy2 + e.yr;
                        var eHei: Float;
                        eHei = e.hei;
                        var var134: Float;
                        var134 = var132 - 0.020833333333333332 * e.hei;
                        var16 = var122 * var122 + (var128 - var134) * (var128 - var134);
                    }
                    var15 = Math.sqrt(var16);
                }
                var23 = var15 <= 8.0;
            } else {
                var23 = false;
            }
            var var170: Bool;
            if (var23) {
                var is2: Bool;
                is2 = Std.is(e, en.inter.Door);
                var var30: Bool;
                if (!is2 && !Std.is(e, en.active.EtheralDoorSocle)) {
                    var30 = false;
                } else {
                    var var29: LevelMap;
                    if (this._level == null) {
                        var29 = null;
                    } else {
                        var29 = this._level.map;
                    }
                    var eCx3: Int;
                    eCx3 = e.cx;
                    var eCy3: Int;
                    eCy3 = e.cy;
                    if (eCx3 >= 0 && eCx3 < var29.wid && eCy3 >= 0 && eCy3 < var29.hei) {
                        var wid2: Int;
                        wid2 = var29.wid;
                        var30 = var29.collisions[eCx3 + eCy3 * var29.wid] & 1 != 0;
                    } else {
                        var30 = true;
                    }
                }
                if (var30) {
                    var eCx4: Int;
                    eCx4 = e.cx;
                    var var160: Int;
                    var160 = e.cx - 1;
                    var eCy4: Int;
                    eCy4 = e.cy;
                    var170 = super.sightCheckCase(var160, e.cy, false, null) || super.sightCheckCase(e.cx + 1, e.cy, false, null);
                } else {
                    var cx4: Int;
                    cx4 = this.cx;
                    var cx5: Float;
                    cx5 = this.cx;
                    var16 = this.xr;
                    var var176: Int;
                    var176 = Std.int((cx5 + var16) * 24.0 / 24.0);
                    var cy4: Int;
                    cy4 = this.cy;
                    var16 = this.cy;
                    var yr3: Float;
                    yr3 = this.yr;
                    var16 += this.yr;
                    var16 *= 24.0;
                    var hei3: Float;
                    hei3 = this.hei;
                    var16 -= this.hei * 0.5;
                    var16 /= 24.0;
                    var var184: Int;
                    var184 = Std.int(var16);
                    var eCx5: Int;
                    eCx5 = e.cx;
                    var eCx6: Float;
                    eCx6 = e.cx;
                    var eXr2: Float;
                    eXr2 = e.xr;
                    var var193: Int;
                    var193 = Std.int((eCx6 + e.xr) * 24.0 / 24.0);
                    var eCy5: Int;
                    eCy5 = e.cy;
                    var eCy6: Float;
                    eCy6 = e.cy;
                    var eYr2: Float;
                    eYr2 = e.yr;
                    var var199: Float;
                    var199 = (eCy6 + e.yr) * 24.0;
                    var eHei2: Float;
                    eHei2 = e.hei;
                    var var206: Int;
                    var206 = Std.int((var199 - e.hei * 0.5) / 24.0);
                    if (null != null) {
                        var var207: Int;
                        var207 = var176;
                        var var40: Int;
                        var40 = var184;
                        var var41: Int;
                        var41 = var193;
                        var var42: Int;
                        var42 = var206;
                        var var209: LevelMap;
                        if (this._level == null) {
                            var209 = null;
                        } else {
                            var209 = this._level.map;
                        }
                        var var33: LevelMap;
                        var var247: Array<Int>;
                        var var248: Int;
                        var var250: Int;
                        var var252: Int;
                        var var48: Bool;
                        if (var176 >= 0 && var176 < var209.wid && var184 >= 0 && var184 < var209.hei) {
                            var var228: Bool;
                            if (var176 >= 0 && var176 < var209.wid && var184 >= 0 && var184 < var209.hei) {
                                var wid3: Int;
                                wid3 = var209.wid;
                                var228 = var209.collisions[var176 + var184 * var209.wid] & 1 != 0;
                            } else {
                                var228 = true;
                            }
                            if (var228) {
                                var wid5: Int;
                                wid5 = var209.wid;
                                if (var209.collisions[var176 + var184 * var209.wid] & 4 == 0) {
                                    if (false) {
                                        if (this._level == null) {
                                            var33 = null;
                                        } else {
                                            var33 = this._level.map;
                                        }
                                        if (var176 >= 0 && var176 < var33.wid && var184 >= 0 && var184 < var33.hei) {
                                            var247 = var33.collisions;
                                            var248 = var33.wid;
                                            var250 = var176 + var184 * var248;
                                            var252 = var247[var250];
                                            if (var252 & 8 != 0) {
                                                if (var176 < 0 || var176 >= var33.wid || var184 + 1 < 0 || var184 + 1 >= var33.hei || var33.collisions[var176 + (var184 + 1) * var33.wid] & 1 != 0) {
                                                    var48 = var176 >= 0 && var176 < var33.wid && var184 - 1 >= 0 && var184 - 1 < var33.hei && var33.collisions[var176 + (var184 - 1) * var33.wid] & 512 != 0;
                                                } else {
                                                    var48 = true;
                                                }
                                            } else {
                                                var48 = false;
                                            }
                                        } else {
                                            var48 = false;
                                        }
                                    } else {
                                        var48 = false;
                                    }
                                } else {
                                    var48 = true;
                                }
                            } else {
                                var48 = true;
                            }
                        } else {
                            if (false) {
                                if (this._level == null) {
                                    var33 = null;
                                } else {
                                    var33 = this._level.map;
                                }
                                if (var176 >= 0 && var176 < var33.wid && var184 >= 0 && var184 < var33.hei) {
                                    var247 = var33.collisions;
                                    var248 = var33.wid;
                                    var250 = var176 + var184 * var248;
                                    var252 = var247[var250];
                                    if (var252 & 8 != 0) {
                                        if (var176 < 0 || var176 >= var33.wid || var184 + 1 < 0 || var184 + 1 >= var33.hei || var33.collisions[var176 + (var184 + 1) * var33.wid] & 1 != 0) {
                                            var48 = var176 >= 0 && var176 < var33.wid && var184 - 1 >= 0 && var184 - 1 < var33.hei && var33.collisions[var176 + (var184 - 1) * var33.wid] & 512 != 0;
                                        } else {
                                            var48 = true;
                                        }
                                    } else {
                                        var48 = false;
                                    }
                                } else {
                                    var48 = false;
                                }
                            } else {
                                var48 = false;
                            }
                        }
                        var var50: Bool;
                        if (!var48) {
                            var var295: LevelMap;
                            if (this._level == null) {
                                var295 = null;
                            } else {
                                var295 = this._level.map;
                            }
                            var var297: Int;
                            var297 = cast(null, Int);
                            var wid6: Int;
                            wid6 = var295.wid;
                            var var300: Int;
                            var300 = var176 + var184 * var295.wid;
                            if (var300 >= var295.fastSpots.length) {
                                var50 = false;
                            } else {
                                var fastSpots2: Array<SpotFlags>;
                                fastSpots2 = cast var295.fastSpots;
                                var var51: SpotFlags;
                                var51 = var295.fastSpots[var300];
                                if (var51 != null) {
                                    var var307: Int;
                                    if (var297 > 31) {
                                        var307 = var51.high;
                                    } else {
                                        var307 = var51.low;
                                    }
                                    var50 = var307 & 1 << var297 != 0;
                                } else {
                                    var50 = false;
                                }
                            }
                        } else {
                            var50 = true;
                        }
                        var var423: Bool;
                        if (var50) {
                            var var313: LevelMap;
                            if (this._level == null) {
                                var313 = null;
                            } else {
                                var313 = this._level.map;
                            }
                            var var46: LevelMap;
                            var var354: Array<Int>;
                            var var355: Int;
                            var var357: Int;
                            var var359: Int;
                            var var52: Bool;
                            if (var193 >= 0 && var193 < var313.wid && var206 >= 0 && var206 < var313.hei) {
                                var var335: Bool;
                                if (var193 >= 0 && var193 < var313.wid && var206 >= 0 && var206 < var313.hei) {
                                    var wid7: Int;
                                    wid7 = var313.wid;
                                    var335 = var313.collisions[var193 + var206 * var313.wid] & 1 != 0;
                                } else {
                                    var335 = true;
                                }
                                if (var335) {
                                    var wid8: Int;
                                    wid8 = var313.wid;
                                    if (var313.collisions[var193 + var206 * var313.wid] & 4 == 0) {
                                        if (false) {
                                            if (this._level == null) {
                                                var46 = null;
                                            } else {
                                                var46 = this._level.map;
                                            }
                                            if (var193 >= 0 && var193 < var46.wid && var206 >= 0 && var206 < var46.hei) {
                                                var354 = var46.collisions;
                                                var355 = var46.wid;
                                                var357 = var193 + var206 * var355;
                                                var359 = var354[var357];
                                                if (var359 & 8 != 0) {
                                                    if (var193 < 0 || var193 >= var46.wid || var206 + 1 < 0 || var206 + 1 >= var46.hei || var46.collisions[var193 + (var206 + 1) * var46.wid] & 1 != 0) {
                                                        var52 = var193 >= 0 && var193 < var46.wid && var206 - 1 >= 0 && var206 - 1 < var46.hei && var46.collisions[var193 + (var206 - 1) * var46.wid] & 512 != 0;
                                                    } else {
                                                        var52 = true;
                                                    }
                                                } else {
                                                    var52 = false;
                                                }
                                            } else {
                                                var52 = false;
                                            }
                                        } else {
                                            var52 = false;
                                        }
                                    } else {
                                        var52 = true;
                                    }
                                } else {
                                    var52 = true;
                                }
                            } else {
                                if (false) {
                                    if (this._level == null) {
                                        var46 = null;
                                    } else {
                                        var46 = this._level.map;
                                    }
                                    if (var193 >= 0 && var193 < var46.wid && var206 >= 0 && var206 < var46.hei) {
                                        var354 = var46.collisions;
                                        var355 = var46.wid;
                                        var357 = var193 + var206 * var355;
                                        var359 = var354[var357];
                                        if (var359 & 8 != 0) {
                                            if (var193 < 0 || var193 >= var46.wid || var206 + 1 < 0 || var206 + 1 >= var46.hei || var46.collisions[var193 + (var206 + 1) * var46.wid] & 1 != 0) {
                                                var52 = var193 >= 0 && var193 < var46.wid && var206 - 1 >= 0 && var206 - 1 < var46.hei && var46.collisions[var193 + (var206 - 1) * var46.wid] & 512 != 0;
                                            } else {
                                                var52 = true;
                                            }
                                        } else {
                                            var52 = false;
                                        }
                                    } else {
                                        var52 = false;
                                    }
                                } else {
                                    var52 = false;
                                }
                            }
                            var var53: Bool;
                            if (!var52) {
                                var var404: LevelMap;
                                if (this._level == null) {
                                    var404 = null;
                                } else {
                                    var404 = this._level.map;
                                }
                                var var406: Int;
                                var406 = cast(null, Int);
                                var wid9: Int;
                                wid9 = var404.wid;
                                var var409: Int;
                                var409 = var193 + var206 * var404.wid;
                                if (var409 >= var404.fastSpots.length) {
                                    var53 = false;
                                } else {
                                    var fastSpots3: Array<SpotFlags>;
                                    fastSpots3 = cast var404.fastSpots;
                                    var var414: SpotFlags;
                                    var414 = var404.fastSpots[var409];
                                    if (var414 != null) {
                                        var var418: Int;
                                        if (var406 > 31) {
                                            var418 = var414.high;
                                        } else {
                                            var418 = var414.low;
                                        }
                                        var53 = var418 & 1 << var406 != 0;
                                    } else {
                                        var53 = false;
                                    }
                                }
                            } else {
                                var53 = true;
                            }
                            var423 = !var53;
                        } else {
                            var423 = true;
                        }
                        if (var423) {
                            var170 = false;
                        } else {
                            var var426: Int;
                            var426 = var206 - var184;
                            var var427: Int;
                            var427 = var193 - var176;
                            var var429: Int;
                            var429 = (var426 < 0 ? -var426 : var426);
                            var var431: Int;
                            var431 = (var427 < 0 ? -var427 : var427);
                            var var432: Bool;
                            var432 = var429 > var431;
                            if (var429 > var431) {
                                var207 = var184;
                                var40 = var176;
                                var41 = var206;
                                var42 = var193;
                            }
                            if (var41 < var207) {
                                var var433: Int;
                                var433 = var207;
                                var207 = var41;
                                var41 = var433;
                                var var434: Int;
                                var434 = var40;
                                var40 = var42;
                                var42 = var434;
                            }
                            var var435: Int;
                            var435 = var41 - var207;
                            var var436: Int;
                            var436 = var42 - var40;
                            var var438: Int;
                            var438 = Math.floor((var42 - var40 < 0 ? -var436 : var436));
                            var var442: Int;
                            var442 = Math.floor(var435 / 2.0);
                            var var57: Int;
                            var57 = var40;
                            var var58: Int;
                            var58 = (var40 < var42 ? 1 : -1);
                            var var443: Bool;
                            var443 = true;
                            if (var432) {
                                var var60: Int;
                                var60 = var41 + 1;
                                for (var444 in var207...var60) {
                                    var var446: LevelMap;
                                    if (this._level == null) {
                                        var446 = null;
                                    } else {
                                        var446 = this._level.map;
                                    }
                                    var var479: LevelMap;
                                    var var485: Array<Int>;
                                    var var486: Int;
                                    var var488: Int;
                                    var var490: Int;
                                    var var66: Bool;
                                    if (var57 >= 0 && var57 < var446.wid && var444 >= 0 && var444 < var446.hei) {
                                        var var465: Bool;
                                        if (var57 >= 0 && var57 < var446.wid && var444 >= 0 && var444 < var446.hei) {
                                            var wid4: Int;
                                            wid4 = var446.wid;
                                            var465 = var446.collisions[var57 + var444 * var446.wid] & 1 != 0;
                                        } else {
                                            var465 = true;
                                        }
                                        if (var465) {
                                            var wid10: Int;
                                            wid10 = var446.wid;
                                            if (var446.collisions[var57 + var444 * var446.wid] & 4 == 0) {
                                                if (false) {
                                                    if (this._level == null) {
                                                        var479 = null;
                                                    } else {
                                                        var479 = this._level.map;
                                                    }
                                                    if (var57 >= 0 && var57 < var479.wid && var444 >= 0 && var444 < var479.hei) {
                                                        var485 = var479.collisions;
                                                        var486 = var479.wid;
                                                        var488 = var57 + var444 * var486;
                                                        var490 = var485[var488];
                                                        if (var490 & 8 != 0) {
                                                            if (var57 < 0 || var57 >= var479.wid || var444 + 1 < 0 || var444 + 1 >= var479.hei || var479.collisions[var57 + (var444 + 1) * var479.wid] & 1 != 0) {
                                                                var66 = var57 >= 0 && var57 < var479.wid && var444 - 1 >= 0 && var444 - 1 < var479.hei && var479.collisions[var57 + (var444 - 1) * var479.wid] & 512 != 0;
                                                            } else {
                                                                var66 = true;
                                                            }
                                                        } else {
                                                            var66 = false;
                                                        }
                                                    } else {
                                                        var66 = false;
                                                    }
                                                } else {
                                                    var66 = false;
                                                }
                                            } else {
                                                var66 = true;
                                            }
                                        } else {
                                            var66 = true;
                                        }
                                    } else {
                                        if (false) {
                                            if (this._level == null) {
                                                var479 = null;
                                            } else {
                                                var479 = this._level.map;
                                            }
                                            if (var57 >= 0 && var57 < var479.wid && var444 >= 0 && var444 < var479.hei) {
                                                var485 = var479.collisions;
                                                var486 = var479.wid;
                                                var488 = var57 + var444 * var486;
                                                var490 = var485[var488];
                                                if (var490 & 8 != 0) {
                                                    if (var57 < 0 || var57 >= var479.wid || var444 + 1 < 0 || var444 + 1 >= var479.hei || var479.collisions[var57 + (var444 + 1) * var479.wid] & 1 != 0) {
                                                        var66 = var57 >= 0 && var57 < var479.wid && var444 - 1 >= 0 && var444 - 1 < var479.hei && var479.collisions[var57 + (var444 - 1) * var479.wid] & 512 != 0;
                                                    } else {
                                                        var66 = true;
                                                    }
                                                } else {
                                                    var66 = false;
                                                }
                                            } else {
                                                var66 = false;
                                            }
                                        } else {
                                            var66 = false;
                                        }
                                    }
                                    var var68: Bool;
                                    if (!var66) {
                                        var var533: LevelMap;
                                        if (this._level == null) {
                                            var533 = null;
                                        } else {
                                            var533 = this._level.map;
                                        }
                                        var var535: Int;
                                        var535 = cast(null, Int);
                                        var wid11: Int;
                                        wid11 = var533.wid;
                                        var var538: Int;
                                        var538 = var57 + var444 * var533.wid;
                                        if (var538 >= var533.fastSpots.length) {
                                            var68 = false;
                                        } else {
                                            var fastSpots4: Array<SpotFlags>;
                                            fastSpots4 = cast var533.fastSpots;
                                            var var543: SpotFlags;
                                            var543 = var533.fastSpots[var538];
                                            if (var543 != null) {
                                                var var547: Int;
                                                if (var535 > 31) {
                                                    var547 = var543.high;
                                                } else {
                                                    var547 = var543.low;
                                                }
                                                var68 = var547 & 1 << var535 != 0;
                                            } else {
                                                var68 = false;
                                            }
                                        }
                                    } else {
                                        var68 = true;
                                    }
                                    if (!var68) {
                                        var443 = false;
                                        break;
                                    }
                                    var var553: Int;
                                    var553 = var442 - var438;
                                    var442 = var553;
                                    if (var553 < 0) {
                                        var57 += var58;
                                        var442 += var435;
                                    }
                                }
                            } else {
                                var var559: Int;
                                var559 = var41 + 1;
                                for (var560 in var207...var559) {
                                    var var562: LevelMap;
                                    if (this._level == null) {
                                        var562 = null;
                                    } else {
                                        var562 = this._level.map;
                                    }
                                    var var598: LevelMap;
                                    var var604: Array<Int>;
                                    var var605: Int;
                                    var var607: Int;
                                    var var609: Int;
                                    var var653: Bool;
                                    if (var560 >= 0 && var560 < var562.wid && var57 >= 0 && var57 < var562.hei) {
                                        var var584: Bool;
                                        if (var560 >= 0 && var560 < var562.wid && var57 >= 0 && var57 < var562.hei) {
                                            var wid12: Int;
                                            wid12 = var562.wid;
                                            var584 = var562.collisions[var560 + var57 * var562.wid] & 1 != 0;
                                        } else {
                                            var584 = true;
                                        }
                                        if (var584) {
                                            var wid13: Int;
                                            wid13 = var562.wid;
                                            if (var562.collisions[var560 + var57 * var562.wid] & 4 == 0) {
                                                if (false) {
                                                    if (this._level == null) {
                                                        var598 = null;
                                                    } else {
                                                        var598 = this._level.map;
                                                    }
                                                    if (var560 >= 0 && var560 < var598.wid && var57 >= 0 && var57 < var598.hei) {
                                                        var604 = var598.collisions;
                                                        var605 = var598.wid;
                                                        var607 = var560 + var57 * var605;
                                                        var609 = var604[var607];
                                                        if (var609 & 8 != 0) {
                                                            if (var560 < 0 || var560 >= var598.wid || var57 + 1 < 0 || var57 + 1 >= var598.hei || var598.collisions[var560 + (var57 + 1) * var598.wid] & 1 != 0) {
                                                                var653 = var560 >= 0 && var560 < var598.wid && var57 - 1 >= 0 && var57 - 1 < var598.hei && var598.collisions[var560 + (var57 - 1) * var598.wid] & 512 != 0;
                                                            } else {
                                                                var653 = true;
                                                            }
                                                        } else {
                                                            var653 = false;
                                                        }
                                                    } else {
                                                        var653 = false;
                                                    }
                                                } else {
                                                    var653 = false;
                                                }
                                            } else {
                                                var653 = true;
                                            }
                                        } else {
                                            var653 = true;
                                        }
                                    } else {
                                        if (false) {
                                            if (this._level == null) {
                                                var598 = null;
                                            } else {
                                                var598 = this._level.map;
                                            }
                                            if (var560 >= 0 && var560 < var598.wid && var57 >= 0 && var57 < var598.hei) {
                                                var604 = var598.collisions;
                                                var605 = var598.wid;
                                                var607 = var560 + var57 * var605;
                                                var609 = var604[var607];
                                                if (var609 & 8 != 0) {
                                                    if (var560 < 0 || var560 >= var598.wid || var57 + 1 < 0 || var57 + 1 >= var598.hei || var598.collisions[var560 + (var57 + 1) * var598.wid] & 1 != 0) {
                                                        var653 = var560 >= 0 && var560 < var598.wid && var57 - 1 >= 0 && var57 - 1 < var598.hei && var598.collisions[var560 + (var57 - 1) * var598.wid] & 512 != 0;
                                                    } else {
                                                        var653 = true;
                                                    }
                                                } else {
                                                    var653 = false;
                                                }
                                            } else {
                                                var653 = false;
                                            }
                                        } else {
                                            var653 = false;
                                        }
                                    }
                                    var var663: Bool;
                                    if (!var653) {
                                        var var655: LevelMap;
                                        if (this._level == null) {
                                            var655 = null;
                                        } else {
                                            var655 = this._level.map;
                                        }
                                        var var657: Int;
                                        var657 = cast(null, Int);
                                        var wid14: Int;
                                        wid14 = var655.wid;
                                        var var660: Int;
                                        var660 = var560 + var57 * var655.wid;
                                        if (var660 >= var655.fastSpots.length) {
                                            var663 = false;
                                        } else {
                                            var fastSpots5: Array<SpotFlags>;
                                            fastSpots5 = cast var655.fastSpots;
                                            var var666: SpotFlags;
                                            var666 = var655.fastSpots[var660];
                                            if (var666 != null) {
                                                var var670: Int;
                                                if (var657 > 31) {
                                                    var670 = var666.high;
                                                } else {
                                                    var670 = var666.low;
                                                }
                                                var663 = var670 & 1 << var657 != 0;
                                            } else {
                                                var663 = false;
                                            }
                                        }
                                    } else {
                                        var663 = true;
                                    }
                                    if (!var663) {
                                        var443 = false;
                                        break;
                                    }
                                    var var676: Int;
                                    var676 = var442 - var438;
                                    var442 = var676;
                                    if (var676 < 0) {
                                        var57 += var58;
                                        var442 += var435;
                                    }
                                }
                            }
                            var170 = var443;
                        }
                    } else {
                        var var680: Int;
                        var680 = var176;
                        var var681: Int;
                        var681 = var184;
                        var var682: Int;
                        var682 = var193;
                        var var683: Int;
                        var683 = var206;
                        var var69: ((Int, Int) -> Bool);
                        if (false) {
                            var69 = this.isPositionEmptyWithoutOneWay;
                        } else {
                            var69 = this.isPositionEmpty;
                        }
                        if (var69(var176, var184) && var69(var193, var206)) {
                            var var687: Int;
                            var687 = var206 - var184;
                            var var688: Int;
                            var688 = var193 - var176;
                            var var690: Int;
                            var690 = (var687 < 0 ? -var687 : var687);
                            var var692: Int;
                            var692 = (var688 < 0 ? -var688 : var688);
                            var var693: Bool;
                            var693 = var690 > var692;
                            if (var690 > var692) {
                                var680 = var184;
                                var681 = var176;
                                var682 = var206;
                                var683 = var193;
                            }
                            if (var682 < var680) {
                                var var694: Int;
                                var694 = var680;
                                var680 = var682;
                                var682 = var694;
                                var var695: Int;
                                var695 = var681;
                                var681 = var683;
                                var683 = var695;
                            }
                            var var696: Int;
                            var696 = var682 - var680;
                            var var697: Int;
                            var697 = var683 - var681;
                            var var701: Int;
                            var701 = Math.floor((var683 - var681 < 0 ? -var697 : var697));
                            var var705: Int;
                            var705 = Math.floor(var696 / 2.0);
                            var var706: Int;
                            var706 = var681;
                            var var707: Int;
                            var707 = (var681 < var683 ? 1 : -1);
                            var var708: Bool;
                            var708 = true;
                            if (var693) {
                                var var711: Int;
                                var711 = var682 + 1;
                                for (var712 in var680...var711) {
                                    var var713: Bool;
                                    var713 = var69(var706, var712);
                                    if (!var713) {
                                        var708 = false;
                                        break;
                                    }
                                    var var715: Int;
                                    var715 = var705 - var701;
                                    var705 = var715;
                                    if (var715 < 0) {
                                        var706 += var707;
                                        var705 += var696;
                                    }
                                }
                            } else {
                                var var721: Int;
                                var721 = var682 + 1;
                                for (var722 in var680...var721) {
                                    var var723: Bool;
                                    var723 = var69(var722, var706);
                                    if (!var723) {
                                        var708 = false;
                                        break;
                                    }
                                    var var725: Int;
                                    var725 = var705 - var701;
                                    var705 = var725;
                                    if (var725 < 0) {
                                        var706 += var707;
                                        var705 += var696;
                                    }
                                }
                            }
                            var170 = var708;
                        } else {
                            var170 = false;
                        }
                    }
                }
            } else {
                var170 = false;
            }
            if (var170) {
                var eCd2: tool.Cooldown;
                eCd2 = e.cd;
                var eCd: tool.Cooldown;
                eCd = e.cd;
                var var732: Float;
                var732 = en.inter.WallEgg.HATCH_DURATION * 2.0;
                var random2: Float;
                random2 = Math.random();
                var var736: Float;
                var736 = var732 * (0.8 + random2 * 0.3999999999999999);
                var16 = eCd.baseFps;
                var16 = Math.ffloor(var736 * eCd.baseFps * 1000.0);
                var16 /= 1000.0;
                var fastCheck2: haxe.ds.IntMap<Dynamic>;
                fastCheck2 = eCd2.fastCheck;
                var get2: Dynamic;
                get2 = eCd2.fastCheck.get(870318080);
                var var72: tool.Cooldown.CdInst;
                var72 = get2;
                if (var72 != null && var16 < var72.frames && false) {
                    continue;
                }
                if (var16 <= 0.0 && var72 != null) {
                    if (var72 != null) {
                        var cdList2: Array<tool.Cooldown.CdInst>;
                        cdList2 = cast eCd2.cdList;
                        eCd2.cdList.remove(var72);
                        var16 = 0.0;
                        var72.frames = 0.0;
                        eCd2.fastCheck.remove(var72.k);
                    }
                } else {
                    if (var72 != null) {
                        var72.frames = var16;
                    } else {
                        var cdInst: tool.Cooldown.CdInst;
                        cdInst = new tool.Cooldown.CdInst(870318080, var16);
                        var fastCheck3: haxe.ds.IntMap<Dynamic>;
                        fastCheck3 = eCd2.fastCheck;
                        eCd2.fastCheck.set(870318080, cdInst);
                        eCd2.cdList.push(cdInst);
                    }
                }
            }
        }
        this.setDepth(Const.DP_ROOM_BACK);
        this._level.fx.gibExplosion((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5);
        var audioRecv = this._level.lAudio;
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        audioRecv.playEventAt((cast loader.loadCache("sfx/enm/egg_break.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
        var e1: en.Mob = this._level.attachMob(this.mobData);
        e1.setPosCase(this.cx, this.cy, null, null);
        e1.dx = Math.random() * 0.2 * (Std.random(2) * 2 - 1);
        e1.dy = -0.1 + Math.random() * 0.4;
        e1.setNemesisTarget(this._level.game.hero);
        e1.lockAiS(0.1 + Math.random() * 0.19999999999999998);
        e1.setAffectS(63, 99999.0);
        var i: Int = 0;
        var mobDataCarriedInfection: Int = this.mobData.carriedInfection;
        while (i < mobDataCarriedInfection) {
            i++;
            e1.setAffectS(115, 99999.0, cast 0, null);
        }
        var spr2: HSprite = this.spr;
        var lib2: SpriteLib = spr2.lib;
        if (0 < 0 || !lib2.groups.exists("wallEggOpen") || (lib2.groups.get("wallEggOpen") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "wallEggOpen";
        }
        var var828: Int = (Std.random == null ? Std.random : Std.random)((lib2.groups.get("wallEggOpen") : LibGroup).frames.length);
        if (null != null) {
            if (null.pages == null || null.pages.length == 0) {
                throw "sprite sheet has no backing texture, please generate one";
            }
            if (spr2.allocated && spr2.lib != null) {
                spr2.lib.removeChild(spr2);
            }
            spr2.lib = null;
            if (spr2.allocated) {
                spr2.lib.addChild(spr2);
            }
            if (spr2.pivot.isUndefined) {
                var pivot2: SpritePivot;
                pivot2 = spr2.pivot;
                pivot2.centerFactorX = spr2.lib.defaultCenterX;
                pivot2.centerFactorY = spr2.lib.defaultCenterY;
                pivot2.usingFactor = true;
                pivot2.isUndefined = false;
            }
        }
        if (spr2.groupName != "wallEggOpen") {
            spr2.groupName = "wallEggOpen";
        }
        if (!spr2.destroyed && spr2.lib != null && spr2.groupName != null) {
            var lib4: SpriteLib = spr2.lib;
            var groupName2: String = spr2.groupName;
            var var855: LibGroup;
            if (groupName2 == null) {
                var855 = lib4.currentGroup;
            } else {
                var855 = lib4.groups.get(groupName2);
            }
            spr2.group = var855;
            var lib3: SpriteLib = spr2.lib;
            var groupName3: String = spr2.groupName;
            var var859: LibGroup;
            if (groupName3 == null) {
                var859 = lib3.currentGroup;
            } else {
                var859 = lib3.groups.get(groupName3);
            }
            var var104: FrameData;
            if (var859 == null) {
                var104 = null;
            } else {
                var104 = var859.frames[var828];
            }
            spr2.frameData = var104;
            if (spr2.frameData == null) {
                throw 'Unknown frame: ${spr2.groupName}($var828)';
            }
            if (spr2.rawTile == null) {
                spr2.rawTile = spr2.lib.pages[spr2.frameData.page].clone();
            } else {
                spr2.rawTile.setTexture(spr2.lib.pages[spr2.frameData.page].innerTex);
            }
            if (spr2.lastPage != spr2.frameData.page && spr2.onPageChange != null) {
                spr2.onPageChange();
            }
            spr2.lastPage = spr2.frameData.page;
            spr2.setFrame(var828);
        } else {
            spr2.setEmptyTexture();
        }
        var core22: HSprite = this.core2;
        var lib5: SpriteLib = core22.lib;
        if (0 < 0 || !lib5.groups.exists("wallEggOpen") || (lib5.groups.get("wallEggOpen") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "wallEggOpen";
        }
        var var923: Int = (Std.random == null ? Std.random : Std.random)((lib5.groups.get("wallEggOpen") : LibGroup).frames.length);
        if (null != null) {
            if (null.pages == null || null.pages.length == 0) {
                throw "sprite sheet has no backing texture, please generate one";
            }
            if (core22.allocated && core22.lib != null) {
                core22.lib.removeChild(core22);
            }
            core22.lib = null;
            if (core22.allocated) {
                core22.lib.addChild(core22);
            }
            if (core22.pivot.isUndefined) {
                var pivot3: SpritePivot;
                pivot3 = core22.pivot;
                pivot3.centerFactorX = core22.lib.defaultCenterX;
                pivot3.centerFactorY = core22.lib.defaultCenterY;
                pivot3.usingFactor = true;
                pivot3.isUndefined = false;
            }
        }
        if (core22.groupName != "wallEggOpen") {
            core22.groupName = "wallEggOpen";
        }
        if (!core22.destroyed && core22.lib != null && core22.groupName != null) {
            var lib6: SpriteLib = core22.lib;
            var groupName4: String = core22.groupName;
            var var953: LibGroup;
            if (groupName4 == null) {
                var953 = lib6.currentGroup;
            } else {
                var953 = lib6.groups.get(groupName4);
            }
            core22.group = var953;
            var lib7: SpriteLib = core22.lib;
            var groupName5: String = core22.groupName;
            var var958: LibGroup;
            if (groupName5 == null) {
                var958 = lib7.currentGroup;
            } else {
                var958 = lib7.groups.get(groupName5);
            }
            var var961: FrameData;
            if (var958 == null) {
                var961 = null;
            } else {
                var961 = var958.frames[var923];
            }
            core22.frameData = var961;
            if (core22.frameData == null) {
                throw 'Unknown frame: ${core22.groupName}($var923)';
            }
            if (core22.rawTile == null) {
                core22.rawTile = core22.lib.pages[core22.frameData.page].clone();
            } else {
                core22.rawTile.setTexture(core22.lib.pages[core22.frameData.page].innerTex);
            }
            if (core22.lastPage != core22.frameData.page && core22.onPageChange != null) {
                core22.onPageChange();
            }
            core22.lastPage = core22.frameData.page;
            core22.setFrame(var923);
        } else {
            core22.setEmptyTexture();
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
                    if (!Std.is(e, en.inter.Door) && !Std.is(e, en.active.EtheralDoorSocle)) {
                        var29 = false;
                    } else {
                        var var28: LevelMap;
                        if (this._level == null) {
                            var28 = null;
                        } else {
                            var28 = this._level.map;
                        }
                        var eCx3: Int;
                        eCx3 = e.cx;
                        var eCy3: Int;
                        eCy3 = e.cy;
                        if (eCx3 >= 0 && eCx3 < var28.wid && eCy3 >= 0 && eCy3 < var28.hei) {
                            var wid2: Int;
                            wid2 = var28.wid;
                            var29 = var28.collisions[eCx3 + eCy3 * var28.wid] & 1 != 0;
                        } else {
                            var29 = true;
                        }
                    }
                    if (var29) {
                        var eCx4: Int;
                        eCx4 = e.cx;
                        var var123: Int;
                        var123 = e.cx - 1;
                        var eCy4: Int;
                        eCy4 = e.cy;
                        var133 = super.sightCheckCase(var123, e.cy, false, null) || super.sightCheckCase(e.cx + 1, e.cy, false, null);
                    } else {
                        var cx4: Int;
                        cx4 = this.cx;
                        var cx5: Float;
                        cx5 = this.cx;
                        var xr3: Float;
                        xr3 = this.xr;
                        var var142: Int;
                        var142 = Std.int((cx5 + this.xr) * 24.0 / 24.0);
                        var cy4: Int;
                        cy4 = this.cy;
                        var cy5: Float;
                        cy5 = this.cy;
                        var yr3: Float;
                        yr3 = this.yr;
                        var var148: Float;
                        var148 = (cy5 + this.yr) * 24.0;
                        var hei3: Float;
                        hei3 = this.hei;
                        var var155: Int;
                        var155 = Std.int((var148 - this.hei * 0.5) / 24.0);
                        var eCx5: Int;
                        eCx5 = e.cx;
                        var eCx6: Float;
                        eCx6 = e.cx;
                        var eXr2: Float;
                        eXr2 = e.xr;
                        var var164: Int;
                        var164 = Std.int((eCx6 + e.xr) * 24.0 / 24.0);
                        var eCy5: Int;
                        eCy5 = e.cy;
                        var eCy6: Float;
                        eCy6 = e.cy;
                        var eYr2: Float;
                        eYr2 = e.yr;
                        var var170: Float;
                        var170 = (eCy6 + e.yr) * 24.0;
                        var eHei2: Float;
                        eHei2 = e.hei;
                        var var177: Int;
                        var177 = Std.int((var170 - e.hei * 0.5) / 24.0);
                        if (null != null) {
                            var var178: Int;
                            var178 = var142;
                            var var39: Int;
                            var39 = var155;
                            var var40: Int;
                            var40 = var164;
                            var var41: Int;
                            var41 = var177;
                            var var180: LevelMap;
                            if (this._level == null) {
                                var180 = null;
                            } else {
                                var180 = this._level.map;
                            }
                            var var32: LevelMap;
                            var var47: Bool;
                            if (var142 >= 0 && var142 < var180.wid && var155 >= 0 && var155 < var180.hei) {
                                var var199: Bool;
                                if (var142 >= 0 && var142 < var180.wid && var155 >= 0 && var155 < var180.hei) {
                                    var wid3: Int;
                                    wid3 = var180.wid;
                                    var199 = var180.collisions[var142 + var155 * var180.wid] & 1 != 0;
                                } else {
                                    var199 = true;
                                }
                                if (var199) {
                                    var wid5: Int;
                                    wid5 = var180.wid;
                                    if (var180.collisions[var142 + var155 * var180.wid] & 4 == 0) {
                                        if (false) {
                                            if (this._level == null) {
                                                var32 = null;
                                            } else {
                                                var32 = this._level.map;
                                            }
                                            if (var142 >= 0 && var142 < var32.wid && var155 >= 0 && var155 < var32.hei) {
                                                if (var32.collisions[var142 + var155 * var32.wid] & 8 != 0) {
                                                    if (var142 < 0 || var142 >= var32.wid || var155 + 1 < 0 || var155 + 1 >= var32.hei || var32.collisions[var142 + (var155 + 1) * var32.wid] & 1 != 0) {
                                                        var47 = var142 >= 0 && var142 < var32.wid && var155 - 1 >= 0 && var155 - 1 < var32.hei && var32.collisions[var142 + (var155 - 1) * var32.wid] & 512 != 0;
                                                    } else {
                                                        var47 = true;
                                                    }
                                                } else {
                                                    var47 = false;
                                                }
                                            } else {
                                                var47 = false;
                                            }
                                        } else {
                                            var47 = false;
                                        }
                                    } else {
                                        var47 = true;
                                    }
                                } else {
                                    var47 = true;
                                }
                            } else {
                                if (false) {
                                    if (this._level == null) {
                                        var32 = null;
                                    } else {
                                        var32 = this._level.map;
                                    }
                                    if (var142 >= 0 && var142 < var32.wid && var155 >= 0 && var155 < var32.hei) {
                                        if (var32.collisions[var142 + var155 * var32.wid] & 8 != 0) {
                                            if (var142 < 0 || var142 >= var32.wid || var155 + 1 < 0 || var155 + 1 >= var32.hei || var32.collisions[var142 + (var155 + 1) * var32.wid] & 1 != 0) {
                                                var47 = var142 >= 0 && var142 < var32.wid && var155 - 1 >= 0 && var155 - 1 < var32.hei && var32.collisions[var142 + (var155 - 1) * var32.wid] & 512 != 0;
                                            } else {
                                                var47 = true;
                                            }
                                        } else {
                                            var47 = false;
                                        }
                                    } else {
                                        var47 = false;
                                    }
                                } else {
                                    var47 = false;
                                }
                            }
                            var var49: Bool;
                            if (!var47) {
                                var var266: LevelMap;
                                if (this._level == null) {
                                    var266 = null;
                                } else {
                                    var266 = this._level.map;
                                }
                                var var268: Int;
                                var268 = cast(null, Int);
                                var wid6: Int;
                                wid6 = var266.wid;
                                var var271: Int;
                                var271 = var142 + var155 * var266.wid;
                                if (var271 >= var266.fastSpots.length) {
                                    var49 = false;
                                } else {
                                    var var50: SpotFlags;
                                    var50 = var266.fastSpots[var271];
                                    if (var50 != null) {
                                        var var278: Int;
                                        if (var268 > 31) {
                                            var278 = var50.high;
                                        } else {
                                            var278 = var50.low;
                                        }
                                        var49 = var278 & 1 << var268 != 0;
                                    } else {
                                        var49 = false;
                                    }
                                }
                            } else {
                                var49 = true;
                            }
                            var var394: Bool;
                            if (var49) {
                                var var284: LevelMap;
                                if (this._level == null) {
                                    var284 = null;
                                } else {
                                    var284 = this._level.map;
                                }
                                var var45: LevelMap;
                                var var51: Bool;
                                if (var164 >= 0 && var164 < var284.wid && var177 >= 0 && var177 < var284.hei) {
                                    var var306: Bool;
                                    if (var164 >= 0 && var164 < var284.wid && var177 >= 0 && var177 < var284.hei) {
                                        var wid7: Int;
                                        wid7 = var284.wid;
                                        var306 = var284.collisions[var164 + var177 * var284.wid] & 1 != 0;
                                    } else {
                                        var306 = true;
                                    }
                                    if (var306) {
                                        var wid8: Int;
                                        wid8 = var284.wid;
                                        if (var284.collisions[var164 + var177 * var284.wid] & 4 == 0) {
                                            if (false) {
                                                if (this._level == null) {
                                                    var45 = null;
                                                } else {
                                                    var45 = this._level.map;
                                                }
                                                if (var164 >= 0 && var164 < var45.wid && var177 >= 0 && var177 < var45.hei) {
                                                    if (var45.collisions[var164 + var177 * var45.wid] & 8 != 0) {
                                                        if (var164 < 0 || var164 >= var45.wid || var177 + 1 < 0 || var177 + 1 >= var45.hei || var45.collisions[var164 + (var177 + 1) * var45.wid] & 1 != 0) {
                                                            var51 = var164 >= 0 && var164 < var45.wid && var177 - 1 >= 0 && var177 - 1 < var45.hei && var45.collisions[var164 + (var177 - 1) * var45.wid] & 512 != 0;
                                                        } else {
                                                            var51 = true;
                                                        }
                                                    } else {
                                                        var51 = false;
                                                    }
                                                } else {
                                                    var51 = false;
                                                }
                                            } else {
                                                var51 = false;
                                            }
                                        } else {
                                            var51 = true;
                                        }
                                    } else {
                                        var51 = true;
                                    }
                                } else {
                                    if (false) {
                                        if (this._level == null) {
                                            var45 = null;
                                        } else {
                                            var45 = this._level.map;
                                        }
                                        if (var164 >= 0 && var164 < var45.wid && var177 >= 0 && var177 < var45.hei) {
                                            if (var45.collisions[var164 + var177 * var45.wid] & 8 != 0) {
                                                if (var164 < 0 || var164 >= var45.wid || var177 + 1 < 0 || var177 + 1 >= var45.hei || var45.collisions[var164 + (var177 + 1) * var45.wid] & 1 != 0) {
                                                    var51 = var164 >= 0 && var164 < var45.wid && var177 - 1 >= 0 && var177 - 1 < var45.hei && var45.collisions[var164 + (var177 - 1) * var45.wid] & 512 != 0;
                                                } else {
                                                    var51 = true;
                                                }
                                            } else {
                                                var51 = false;
                                            }
                                        } else {
                                            var51 = false;
                                        }
                                    } else {
                                        var51 = false;
                                    }
                                }
                                var var52: Bool;
                                if (!var51) {
                                    var var375: LevelMap;
                                    if (this._level == null) {
                                        var375 = null;
                                    } else {
                                        var375 = this._level.map;
                                    }
                                    var var377: Int;
                                    var377 = cast(null, Int);
                                    var wid9: Int;
                                    wid9 = var375.wid;
                                    var var380: Int;
                                    var380 = var164 + var177 * var375.wid;
                                    if (var380 >= var375.fastSpots.length) {
                                        var52 = false;
                                    } else {
                                        var var385: SpotFlags;
                                        var385 = var375.fastSpots[var380];
                                        if (var385 != null) {
                                            var var389: Int;
                                            if (var377 > 31) {
                                                var389 = var385.high;
                                            } else {
                                                var389 = var385.low;
                                            }
                                            var52 = var389 & 1 << var377 != 0;
                                        } else {
                                            var52 = false;
                                        }
                                    }
                                } else {
                                    var52 = true;
                                }
                                var394 = !var52;
                            } else {
                                var394 = true;
                            }
                            if (var394) {
                                var133 = false;
                            } else {
                                var var397: Int;
                                var397 = var177 - var155;
                                var var398: Int;
                                var398 = var164 - var142;
                                var var400: Int;
                                var400 = (var397 < 0 ? -var397 : var397);
                                var var402: Int;
                                var402 = (var398 < 0 ? -var398 : var398);
                                var var403: Bool;
                                var403 = var400 > var402;
                                if (var400 > var402) {
                                    var178 = var155;
                                    var39 = var142;
                                    var40 = var177;
                                    var41 = var164;
                                }
                                if (var40 < var178) {
                                    var var404: Int;
                                    var404 = var178;
                                    var178 = var40;
                                    var40 = var404;
                                    var var405: Int;
                                    var405 = var39;
                                    var39 = var41;
                                    var41 = var405;
                                }
                                var var406: Int;
                                var406 = var40 - var178;
                                var var407: Int;
                                var407 = var41 - var39;
                                var var409: Int;
                                var409 = Math.floor((var41 - var39 < 0 ? -var407 : var407));
                                var var413: Int;
                                var413 = Math.floor(var406 / 2.0);
                                var var56: Int;
                                var56 = var39;
                                var var57: Int;
                                var57 = (var39 < var41 ? 1 : -1);
                                var var414: Bool;
                                var414 = true;
                                if (var403) {
                                    var var59: Int;
                                    var59 = var40 + 1;
                                    for (var415 in var178...var59) {
                                        var var417: LevelMap;
                                        if (this._level == null) {
                                            var417 = null;
                                        } else {
                                            var417 = this._level.map;
                                        }
                                        var var450: LevelMap;
                                        var var65: Bool;
                                        if (var56 >= 0 && var56 < var417.wid && var415 >= 0 && var415 < var417.hei) {
                                            var var436: Bool;
                                            if (var56 >= 0 && var56 < var417.wid && var415 >= 0 && var415 < var417.hei) {
                                                var wid4: Int;
                                                wid4 = var417.wid;
                                                var436 = var417.collisions[var56 + var415 * var417.wid] & 1 != 0;
                                            } else {
                                                var436 = true;
                                            }
                                            if (var436) {
                                                var wid10: Int;
                                                wid10 = var417.wid;
                                                if (var417.collisions[var56 + var415 * var417.wid] & 4 == 0) {
                                                    if (false) {
                                                        if (this._level == null) {
                                                            var450 = null;
                                                        } else {
                                                            var450 = this._level.map;
                                                        }
                                                        if (var56 >= 0 && var56 < var450.wid && var415 >= 0 && var415 < var450.hei) {
                                                            if (var450.collisions[var56 + var415 * var450.wid] & 8 != 0) {
                                                                if (var56 < 0 || var56 >= var450.wid || var415 + 1 < 0 || var415 + 1 >= var450.hei || var450.collisions[var56 + (var415 + 1) * var450.wid] & 1 != 0) {
                                                                    var65 = var56 >= 0 && var56 < var450.wid && var415 - 1 >= 0 && var415 - 1 < var450.hei && var450.collisions[var56 + (var415 - 1) * var450.wid] & 512 != 0;
                                                                } else {
                                                                    var65 = true;
                                                                }
                                                            } else {
                                                                var65 = false;
                                                            }
                                                        } else {
                                                            var65 = false;
                                                        }
                                                    } else {
                                                        var65 = false;
                                                    }
                                                } else {
                                                    var65 = true;
                                                }
                                            } else {
                                                var65 = true;
                                            }
                                        } else {
                                            if (false) {
                                                if (this._level == null) {
                                                    var450 = null;
                                                } else {
                                                    var450 = this._level.map;
                                                }
                                                if (var56 >= 0 && var56 < var450.wid && var415 >= 0 && var415 < var450.hei) {
                                                    if (var450.collisions[var56 + var415 * var450.wid] & 8 != 0) {
                                                        if (var56 < 0 || var56 >= var450.wid || var415 + 1 < 0 || var415 + 1 >= var450.hei || var450.collisions[var56 + (var415 + 1) * var450.wid] & 1 != 0) {
                                                            var65 = var56 >= 0 && var56 < var450.wid && var415 - 1 >= 0 && var415 - 1 < var450.hei && var450.collisions[var56 + (var415 - 1) * var450.wid] & 512 != 0;
                                                        } else {
                                                            var65 = true;
                                                        }
                                                    } else {
                                                        var65 = false;
                                                    }
                                                } else {
                                                    var65 = false;
                                                }
                                            } else {
                                                var65 = false;
                                            }
                                        }
                                        var var67: Bool;
                                        if (!var65) {
                                            var var504: LevelMap;
                                            if (this._level == null) {
                                                var504 = null;
                                            } else {
                                                var504 = this._level.map;
                                            }
                                            var var506: Int;
                                            var506 = cast(null, Int);
                                            var wid11: Int;
                                            wid11 = var504.wid;
                                            var var509: Int;
                                            var509 = var56 + var415 * var504.wid;
                                            if (var509 >= var504.fastSpots.length) {
                                                var67 = false;
                                            } else {
                                                var var514: SpotFlags;
                                                var514 = var504.fastSpots[var509];
                                                if (var514 != null) {
                                                    var var518: Int;
                                                    if (var506 > 31) {
                                                        var518 = var514.high;
                                                    } else {
                                                        var518 = var514.low;
                                                    }
                                                    var67 = var518 & 1 << var506 != 0;
                                                } else {
                                                    var67 = false;
                                                }
                                            }
                                        } else {
                                            var67 = true;
                                        }
                                        if (!var67) {
                                            var414 = false;
                                            break;
                                        }
                                        var var524: Int;
                                        var524 = var413 - var409;
                                        var413 = var524;
                                        if (var524 < 0) {
                                            var56 += var57;
                                            var413 += var406;
                                        }
                                    }
                                } else {
                                    var var530: Int;
                                    var530 = var40 + 1;
                                    for (var531 in var178...var530) {
                                        var var533: LevelMap;
                                        if (this._level == null) {
                                            var533 = null;
                                        } else {
                                            var533 = this._level.map;
                                        }
                                        var var569: LevelMap;
                                        var var624: Bool;
                                        if (var531 >= 0 && var531 < var533.wid && var56 >= 0 && var56 < var533.hei) {
                                            var var555: Bool;
                                            if (var531 >= 0 && var531 < var533.wid && var56 >= 0 && var56 < var533.hei) {
                                                var wid12: Int;
                                                wid12 = var533.wid;
                                                var555 = var533.collisions[var531 + var56 * var533.wid] & 1 != 0;
                                            } else {
                                                var555 = true;
                                            }
                                            if (var555) {
                                                var wid13: Int;
                                                wid13 = var533.wid;
                                                if (var533.collisions[var531 + var56 * var533.wid] & 4 == 0) {
                                                    if (false) {
                                                        if (this._level == null) {
                                                            var569 = null;
                                                        } else {
                                                            var569 = this._level.map;
                                                        }
                                                        if (var531 >= 0 && var531 < var569.wid && var56 >= 0 && var56 < var569.hei) {
                                                            if (var569.collisions[var531 + var56 * var569.wid] & 8 != 0) {
                                                                if (var531 < 0 || var531 >= var569.wid || var56 + 1 < 0 || var56 + 1 >= var569.hei || var569.collisions[var531 + (var56 + 1) * var569.wid] & 1 != 0) {
                                                                    var624 = var531 >= 0 && var531 < var569.wid && var56 - 1 >= 0 && var56 - 1 < var569.hei && var569.collisions[var531 + (var56 - 1) * var569.wid] & 512 != 0;
                                                                } else {
                                                                    var624 = true;
                                                                }
                                                            } else {
                                                                var624 = false;
                                                            }
                                                        } else {
                                                            var624 = false;
                                                        }
                                                    } else {
                                                        var624 = false;
                                                    }
                                                } else {
                                                    var624 = true;
                                                }
                                            } else {
                                                var624 = true;
                                            }
                                        } else {
                                            if (false) {
                                                if (this._level == null) {
                                                    var569 = null;
                                                } else {
                                                    var569 = this._level.map;
                                                }
                                                if (var531 >= 0 && var531 < var569.wid && var56 >= 0 && var56 < var569.hei) {
                                                    if (var569.collisions[var531 + var56 * var569.wid] & 8 != 0) {
                                                        if (var531 < 0 || var531 >= var569.wid || var56 + 1 < 0 || var56 + 1 >= var569.hei || var569.collisions[var531 + (var56 + 1) * var569.wid] & 1 != 0) {
                                                            var624 = var531 >= 0 && var531 < var569.wid && var56 - 1 >= 0 && var56 - 1 < var569.hei && var569.collisions[var531 + (var56 - 1) * var569.wid] & 512 != 0;
                                                        } else {
                                                            var624 = true;
                                                        }
                                                    } else {
                                                        var624 = false;
                                                    }
                                                } else {
                                                    var624 = false;
                                                }
                                            } else {
                                                var624 = false;
                                            }
                                        }
                                        var var634: Bool;
                                        if (!var624) {
                                            var var626: LevelMap;
                                            if (this._level == null) {
                                                var626 = null;
                                            } else {
                                                var626 = this._level.map;
                                            }
                                            var var628: Int;
                                            var628 = cast(null, Int);
                                            var wid14: Int;
                                            wid14 = var626.wid;
                                            var var631: Int;
                                            var631 = var531 + var56 * var626.wid;
                                            if (var631 >= var626.fastSpots.length) {
                                                var634 = false;
                                            } else {
                                                var var637: SpotFlags;
                                                var637 = var626.fastSpots[var631];
                                                if (var637 != null) {
                                                    var var641: Int;
                                                    if (var628 > 31) {
                                                        var641 = var637.high;
                                                    } else {
                                                        var641 = var637.low;
                                                    }
                                                    var634 = var641 & 1 << var628 != 0;
                                                } else {
                                                    var634 = false;
                                                }
                                            }
                                        } else {
                                            var634 = true;
                                        }
                                        if (!var634) {
                                            var414 = false;
                                            break;
                                        }
                                        var var647: Int;
                                        var647 = var413 - var409;
                                        var413 = var647;
                                        if (var647 < 0) {
                                            var56 += var57;
                                            var413 += var406;
                                        }
                                    }
                                }
                                var133 = var414;
                            }
                        } else {
                            var var651: Int;
                            var651 = var142;
                            var var652: Int;
                            var652 = var155;
                            var var653: Int;
                            var653 = var164;
                            var var654: Int;
                            var654 = var177;
                            var var68: ((Int, Int) -> Bool);
                            if (false) {
                                var68 = this.isPositionEmptyWithoutOneWay;
                            } else {
                                var68 = this.isPositionEmpty;
                            }
                            if (var68(var142, var155) && var68(var164, var177)) {
                                var var658: Int;
                                var658 = var177 - var155;
                                var var659: Int;
                                var659 = var164 - var142;
                                var var661: Int;
                                var661 = (var658 < 0 ? -var658 : var658);
                                var var663: Int;
                                var663 = (var659 < 0 ? -var659 : var659);
                                var var664: Bool;
                                var664 = var661 > var663;
                                if (var661 > var663) {
                                    var651 = var155;
                                    var652 = var142;
                                    var653 = var177;
                                    var654 = var164;
                                }
                                if (var653 < var651) {
                                    var var665: Int;
                                    var665 = var651;
                                    var651 = var653;
                                    var653 = var665;
                                    var var666: Int;
                                    var666 = var652;
                                    var652 = var654;
                                    var654 = var666;
                                }
                                var var667: Int;
                                var667 = var653 - var651;
                                var var668: Int;
                                var668 = var654 - var652;
                                var var672: Int;
                                var672 = Math.floor((var654 - var652 < 0 ? -var668 : var668));
                                var var676: Int;
                                var676 = Math.floor(var667 / 2.0);
                                var var677: Int;
                                var677 = var652;
                                var var678: Int;
                                var678 = (var652 < var654 ? 1 : -1);
                                var var679: Bool;
                                var679 = true;
                                if (var664) {
                                    var var682: Int;
                                    var682 = var653 + 1;
                                    for (var683 in var651...var682) {
                                        if (!var68(var677, var683)) {
                                            var679 = false;
                                            break;
                                        }
                                        var var686: Int;
                                        var686 = var676 - var672;
                                        var676 = var686;
                                        if (var686 < 0) {
                                            var677 += var678;
                                            var676 += var667;
                                        }
                                    }
                                } else {
                                    var var692: Int;
                                    var692 = var653 + 1;
                                    for (var693 in var651...var692) {
                                        if (!var68(var693, var677)) {
                                            var679 = false;
                                            break;
                                        }
                                        var var696: Int;
                                        var696 = var676 - var672;
                                        var676 = var696;
                                        if (var696 < 0) {
                                            var677 += var678;
                                            var676 += var667;
                                        }
                                    }
                                }
                                var133 = var679;
                            } else {
                                var133 = false;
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
        var var4: LevelMap;
        if ((switch (pts) { case __ClosureCtx_10810.Ctx(_, _, __param): __param; })._level == null) {
            var4 = null;
        } else {
            var4 = (switch (pts) { case __ClosureCtx_10810.Ctx(_, _, __param): __param; })._level.map;
        }
        var var38: Bool;
        if (marks < 0 || marks >= var4.wid || this_ < 0 || this_ >= var4.hei || var4.collisions[marks + this_ * var4.wid] & 1 != 0) {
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
