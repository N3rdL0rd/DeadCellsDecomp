// This file has been completely decompiled.
package en.ltrap;

import level.LevelMap;
import level.LevelTypes.SpotFlags;
import level.Room;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpritePivot;
import libs.misc.Bresenham;

class Lava extends en.LevelTrap {
    public static function moveNeighbourLavaDownTo(map: LevelMap, lavas: Array<{ var e: en.ltrap.Lava; var rect: tool.CRect; }>, ref: tool.CRect): Void {
        for (l in lavas) {
            var var12: Bool;
            if (l.rect != ref && l.rect.cy < ref.cy) {
                var lRect: tool.CRect;
                lRect = l.rect;
                var12 = ref.cx >= lRect.cx - (ref.wid - 1) && lRect.cx + lRect.wid - 1 >= ref.cx && ref.cy >= lRect.cy - (ref.hei - 1) && lRect.cy + lRect.hei - 1 >= ref.cy;
            } else {
                var12 = false;
            }
            if (var12) {
                var old: Int;
                old = l.rect.cy;
                var room: Room;
                room = map.getRoomAt(l.rect.cx + 1, l.rect.cy);
                var var54: Int;
                var54 = room.y + room.hei - 4;
                var refCy: Int;
                refCy = ref.cy;
                var lRect2: tool.CRect;
                lRect2 = l.rect;
                var var57: Int;
                if (var54 < refCy) {
                    var57 = var54;
                } else {
                    var57 = refCy;
                }
                lRect2.cy = var57;
                var lRect3: tool.CRect;
                lRect3 = l.rect;
                lRect3.hei -= l.rect.cy - old;
                en.ltrap.Lava.moveNeighbourLavaDownTo(map, lavas, l.rect);
            }
        }
    }
    public static function adjustLavaBounds(map: LevelMap, lavas: Array<{ var e: en.ltrap.Lava; var rect: tool.CRect; }>): Void {
        var var4: ((Dynamic, Dynamic) -> Int);
        if (((a, b) -> -Reflect.compare(a.rect.cy, b.rect.cy)) == null) {
            var4 = null;
        } else {
            var4 = (a, b) -> -Reflect.compare(a.rect.cy, b.rect.cy);
        }
        lavas.sort(var4);
        for (a in lavas) {
            var touchesLava: Bool;
            touchesLava = false;
            var b: { var e: en.ltrap.Lava; var rect: tool.CRect; } = null;
            for (b_it in lavas) {
                b = b_it;
                var var17: Bool;
                if (a != b) {
                    var aRect: tool.CRect;
                    aRect = a.rect;
                    var bRect: tool.CRect;
                    bRect = b.rect;
                    var17 = bRect.cx >= aRect.cx - (bRect.wid - 1) && aRect.cx + aRect.wid - 1 >= bRect.cx && bRect.cy >= aRect.cy - (bRect.hei - 1) && aRect.cy + aRect.hei - 1 >= bRect.cy;
                } else {
                    var17 = false;
                }
                if (var17) {
                    touchesLava = true;
                    break;
                }
            }
            if (!touchesLava) {
                var originCy: Int;
                originCy = a.rect.cy;
                var aRect2: tool.CRect;
                aRect2 = a.rect;
                var rectCy: Int;
                rectCy = a.rect.cy;
                aRect2.cy = rectCy + a.rect.hei - 1;
                a.rect.hei = 1;
                while (true) {
                    var var108: Bool;
                    if (originCy < a.rect.cy) {
                        var var69: Int;
                        var69 = a.rect.cx - 1;
                        var var73: Int;
                        var73 = a.rect.cy - 1;
                        if (!(var69 < 0 || var69 >= map.wid || var73 < 0 || var73 >= map.hei || map.collisions[var69 + var73 * map.wid] & 1 != 0)) {
                            var rectCx: Int;
                            rectCx = a.rect.cx;
                            var var93: Int;
                            var93 = a.rect.cy - 1;
                            var108 = rectCx < 0 || rectCx >= map.wid || var93 < 0 || var93 >= map.hei || map.collisions[rectCx + var93 * map.wid] & 1 != 0;
                        } else {
                            var108 = true;
                        }
                    } else {
                        var108 = false;
                    }
                    var var25: Bool;
                    if (var108) {
                        var var113: Int;
                        var113 = a.rect.cx + a.rect.wid;
                        var var117: Int;
                        var117 = a.rect.cy - 1;
                        if (!(var113 < 0 || var113 >= map.wid || var117 < 0 || var117 >= map.hei || map.collisions[var113 + var117 * map.wid] & 1 != 0)) {
                            var var141: Int;
                            var141 = a.rect.cx + a.rect.wid - 1;
                            var var145: Int;
                            var145 = a.rect.cy - 1;
                            var25 = var141 < 0 || var141 >= map.wid || var145 < 0 || var145 >= map.hei || map.collisions[var141 + var145 * map.wid] & 1 != 0;
                        } else {
                            var25 = true;
                        }
                    } else {
                        var25 = false;
                    }
                    if (!var25) {
                        break;
                    }
                    var aRect3: tool.CRect;
                    aRect3 = a.rect;
                    aRect3.cy--;
                    var aRect4: tool.CRect;
                    aRect4 = a.rect;
                    aRect4.hei++;
                }
            }
            for (b in lavas) {
                var var199: Bool;
                if (a != b) {
                    var aRect5: tool.CRect;
                    aRect5 = a.rect;
                    var bRect2: tool.CRect;
                    bRect2 = b.rect;
                    var199 = bRect2.cx >= aRect5.cx - (bRect2.wid - 1) && aRect5.cx + aRect5.wid - 1 >= bRect2.cx && bRect2.cy >= aRect5.cy - (bRect2.hei - 1) && aRect5.cy + aRect5.hei - 1 >= bRect2.cy;
                } else {
                    var199 = false;
                }
                if (var199) {
                    en.ltrap.Lava.moveNeighbourLavaDownTo(map, lavas, a.rect);
                }
            }
        }
    }

    public var cwid: Int;
    public var chei: Int;
    public var surface: HSprite;

    public function new(lvl: pr.Level, x: Int, y: Int, w: Int, h: Int) {
        super(lvl, x, y);
        this.xr = 0.0;
        this.yr = 0.2;
        this.radius = 14.399999999999999;
        this.hei = 24.0;
        super.disableAllPhysics();
        this.cwid = w;
        this.chei = h;
        this.onScreenPadding = 50;
        super.setAffectS(73, 99999.0);
    }

    public static var __eclids: Array<Int> = [5471, 41441, 38538];

    public static var __clid: Int = hxbit.Serializer.registerClass(en.ltrap.Lava);

    public override function canBeHit(): Bool {
        return false;
    }

    public function finalizeBounds(x: Int, y: Int, w: Int, h: Int): Void {
        this.cx = x;
        this.cy = y;
        this.cwid = w;
        this.chei = h;
        var var17: Int = this.cx + this.cwid;
        for (x2 in this.cx...var17) {
            var var18: Int;
            var18 = this.cy + this.chei;
            for (y2 in this.cy...var18) {
                var var13: LevelMap;
                if (this._level == null) {
                    var13 = null;
                } else {
                    var13 = this._level.map;
                }
                var13.addSpot(23, x2, y2);
            }
        }
    }

    public override function bump(dx: Float, dy: Float, ignoreResist: Null<Bool> = false): Void {
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.initSprite(Assets.gameElements, "lavaBg", cast 0, cast 0, Const.DP_ROOM_BACK, null, null, null);
        var var14: LevelMap;
        if (this._level == null) {
            var14 = null;
        } else {
            var14 = this._level.map;
        }
        var var41: Null<Int>;
        if (var14 != null) {
            var var34: LevelMap;
            if (this._level == null) {
                var34 = null;
            } else {
                var34 = this._level.map;
            }
            if (var34.biome != null) {
                var var37: LevelMap;
                if (this._level == null) {
                    var37 = null;
                } else {
                    var37 = this._level.map;
                }
                if (var37.biome.lavaBg == null) {
                    var41 = 9115141;
                } else {
                    var var43: LevelMap;
                    if (this._level == null) {
                        var43 = null;
                    } else {
                        var43 = this._level.map;
                    }
                    var41 = var43.biome.lavaBg;
                }
            } else {
                var41 = 9115141;
            }
        } else {
            var41 = 9115141;
        }
        var sprColor: h3d.Vector = this.spr.color;
        var var47: Null<Float> = 1.0;
        if (var47 == null) {
            var47 = 1.0;
        }
        var var5: Int = Std.int(cast(var47, Float) * 255.0) << 24 | cast(var41, Int);
        sprColor.x = (var5 >> 16 & 255) / 255.0;
        sprColor.y = (var5 >> 8 & 255) / 255.0;
        sprColor.z = (var5 & 255) / 255.0;
        sprColor.w = (var5 >>> 24) / 255.0;
        var hSprite: HSprite = new HSprite(Assets.gameElements, "lavaSurface", 0, null);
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
        this.surface = hSprite;
        this._level.scroller.addChildAt(this.surface, Const.DP_ROOM_BACK);
        var var88: LevelMap;
        if (this._level == null) {
            var88 = null;
        } else {
            var88 = this._level.map;
        }
        var var100: Null<Int>;
        if (var88 != null) {
            var var91: LevelMap;
            if (this._level == null) {
                var91 = null;
            } else {
                var91 = this._level.map;
            }
            if (var91.biome != null) {
                var var95: LevelMap;
                if (this._level == null) {
                    var95 = null;
                } else {
                    var95 = this._level.map;
                }
                if (var95.biome.lavaBg == null) {
                    var100 = 16567075;
                } else {
                    var var102: LevelMap;
                    if (this._level == null) {
                        var102 = null;
                    } else {
                        var102 = this._level.map;
                    }
                    var100 = var102.biome.lavaSurface;
                }
            } else {
                var100 = 16567075;
            }
        } else {
            var100 = 16567075;
        }
        var surfaceColor: h3d.Vector = this.surface.color;
        var var108: Null<Float> = 1.0;
        if (var108 == null) {
            var108 = 1.0;
        }
        var var118: Int = Std.int(cast(var108, Float) * 255.0) << 24 | cast(var100, Int);
        surfaceColor.x = (var118 >> 16 & 255) / 255.0;
        surfaceColor.y = (var118 >> 8 & 255) / 255.0;
        surfaceColor.z = (var118 & 255) / 255.0;
        surfaceColor.w = (var118 >>> 24) / 255.0;
        this.surface.blendMode = h2d.BlendMode.Add;
    }

    public override function dispose(): Void {
        super.dispose();
        var surface2: HSprite = this.surface;
        if (surface2 != null && surface2.parent != null) {
            surface2.parent.removeChild(surface2);
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        var spr2: HSprite = this.spr;
        var var39: Int = this.cwid * 24;
        var spr3: HSprite = this.spr;
        var var17: h2d.col.IPoint;
        if (!spr3.destroyed && spr3.lib != null && spr3.groupName != null && spr3.frameData != null) {
            var frameData2: FrameData = spr3.frameData;
            spr3.rawTile.setPosition(frameData2.x, frameData2.y);
            spr3.rawTile.setSize(frameData2.wid, frameData2.hei);
            var realX2: Float = frameData2.realX;
            var realY2: Float = frameData2.realY;
            var realWid2: Float = frameData2.realWid;
            var realHei2: Float = frameData2.realHei;
            var17 = new h2d.col.IPoint();
            if (!spr3.pivot.isUndefined && !spr3.pivot.usingFactor) {
                var17.x = -Std.int(spr3.pivot.coordX + realX2);
                var17.y = -Std.int(spr3.pivot.coordY + realY2);
            } else {
                if (!spr3.pivot.isUndefined && spr3.pivot.usingFactor) {
                    var17.x = -Std.int(realWid2 * spr3.pivot.centerFactorX + realX2);
                    var17.y = -Std.int(realHei2 * spr3.pivot.centerFactorY + realY2);
                }
            }
        } else {
            var rawTileWidth: Float = spr3.rawTile.width;
            var rawTileHeight: Float = spr3.rawTile.height;
            var17 = new h2d.col.IPoint();
            if (!spr3.pivot.isUndefined && !spr3.pivot.usingFactor) {
                var17.x = -Std.int(spr3.pivot.coordX);
                var17.y = -Std.int(spr3.pivot.coordY);
            } else {
                if (!spr3.pivot.isUndefined && spr3.pivot.usingFactor) {
                    var17.x = -Std.int(rawTileWidth * spr3.pivot.centerFactorX);
                    var17.y = -Std.int(rawTileHeight * spr3.pivot.centerFactorY);
                }
            }
        }
        spr3.rawTile.dx = var17.x;
        spr3.rawTile.dy = var17.y;
        spr2.posChanged = true;
        spr2.scaleX = var39 / spr3.rawTile.width;
        var spr4: HSprite = this.spr;
        var var118: Int = this.chei * 24 - 5;
        var spr5: HSprite = this.spr;
        var var139: h2d.col.IPoint;
        if (!spr5.destroyed && spr5.lib != null && spr5.groupName != null && spr5.frameData != null) {
            var frameData3: FrameData = spr5.frameData;
            spr5.rawTile.setPosition(frameData3.x, frameData3.y);
            spr5.rawTile.setSize(frameData3.wid, frameData3.hei);
            var realX3: Float = frameData3.realX;
            var realY3: Float = frameData3.realY;
            var realWid3: Float = frameData3.realWid;
            var realHei3: Float = frameData3.realHei;
            var139 = new h2d.col.IPoint();
            if (!spr5.pivot.isUndefined && !spr5.pivot.usingFactor) {
                var139.x = -Std.int(spr5.pivot.coordX + realX3);
                var139.y = -Std.int(spr5.pivot.coordY + realY3);
            } else {
                if (!spr5.pivot.isUndefined && spr5.pivot.usingFactor) {
                    var139.x = -Std.int(realWid3 * spr5.pivot.centerFactorX + realX3);
                    var139.y = -Std.int(realHei3 * spr5.pivot.centerFactorY + realY3);
                }
            }
        } else {
            var rawTileWidth2: Float = spr5.rawTile.width;
            var rawTileHeight2: Float = spr5.rawTile.height;
            var139 = new h2d.col.IPoint();
            if (!spr5.pivot.isUndefined && !spr5.pivot.usingFactor) {
                var139.x = -Std.int(spr5.pivot.coordX);
                var139.y = -Std.int(spr5.pivot.coordY);
            } else {
                if (!spr5.pivot.isUndefined && spr5.pivot.usingFactor) {
                    var139.x = -Std.int(rawTileWidth2 * spr5.pivot.centerFactorX);
                    var139.y = -Std.int(rawTileHeight2 * spr5.pivot.centerFactorY);
                }
            }
        }
        spr5.rawTile.dx = var139.x;
        spr5.rawTile.dy = var139.y;
        spr4.posChanged = true;
        spr4.scaleY = var118 / spr5.rawTile.height;
        var surface2: HSprite = this.surface;
        surface2.posChanged = true;
        var var215: Float;
        if (this.spr != null) {
            var215 = this.spr.x;
        } else {
            var215 = (this.cx + this.xr) * 24.0;
        }
        surface2.x = var215;
        surface2.posChanged = true;
        var var224: Float;
        if (this.spr != null) {
            var224 = this.spr.y;
        } else {
            var224 = (this.cy + this.yr) * 24.0;
        }
        surface2.y = var224;
        var surface3: HSprite = this.surface;
        var var233: Int = this.cwid * 24;
        var surface4: HSprite = this.surface;
        var var254: h2d.col.IPoint;
        if (!surface4.destroyed && surface4.lib != null && surface4.groupName != null && surface4.frameData != null) {
            var frameData4: FrameData = surface4.frameData;
            surface4.rawTile.setPosition(frameData4.x, frameData4.y);
            surface4.rawTile.setSize(frameData4.wid, frameData4.hei);
            var realX4: Float = frameData4.realX;
            var realY4: Float = frameData4.realY;
            var realWid4: Float = frameData4.realWid;
            var realHei4: Float = frameData4.realHei;
            var254 = new h2d.col.IPoint();
            if (!surface4.pivot.isUndefined && !surface4.pivot.usingFactor) {
                var254.x = -Std.int(surface4.pivot.coordX + realX4);
                var254.y = -Std.int(surface4.pivot.coordY + realY4);
            } else {
                if (!surface4.pivot.isUndefined && surface4.pivot.usingFactor) {
                    var254.x = -Std.int(realWid4 * surface4.pivot.centerFactorX + realX4);
                    var254.y = -Std.int(realHei4 * surface4.pivot.centerFactorY + realY4);
                }
            }
        } else {
            var rawTileWidth3: Float = surface4.rawTile.width;
            var rawTileHeight3: Float = surface4.rawTile.height;
            var254 = new h2d.col.IPoint();
            if (!surface4.pivot.isUndefined && !surface4.pivot.usingFactor) {
                var254.x = -Std.int(surface4.pivot.coordX);
                var254.y = -Std.int(surface4.pivot.coordY);
            } else {
                if (!surface4.pivot.isUndefined && surface4.pivot.usingFactor) {
                    var254.x = -Std.int(rawTileWidth3 * surface4.pivot.centerFactorX);
                    var254.y = -Std.int(rawTileHeight3 * surface4.pivot.centerFactorY);
                }
            }
        }
        surface4.rawTile.dx = var254.x;
        surface4.rawTile.dy = var254.y;
        surface3.posChanged = true;
        surface3.scaleX = var233 / surface4.rawTile.width;
        if (!this.cd._hasSetF(968884224, 0.1 * this.cd.baseFps, false)) {
            var fx2: Fx = this._level.fx;
            var var354: Float;
            if (this.spr != null) {
                var354 = this.spr.x;
            } else {
                var354 = (this.cx + this.xr) * 24.0;
            }
            var var362: Float;
            if (this.spr != null) {
                var362 = this.spr.y;
            } else {
                var362 = (this.cy + this.yr) * 24.0;
            }
            var var371: Float = this.cwid * 24;
            var var375: Float = this.chei * 24;
            var var37: LevelMap;
            if (this._level == null) {
                var37 = null;
            } else {
                var37 = this._level.map;
            }
            var var386: Null<Int>;
            if (var37 != null) {
                var var379: LevelMap;
                if (this._level == null) {
                    var379 = null;
                } else {
                    var379 = this._level.map;
                }
                if (var379.biome != null) {
                    var var382: LevelMap;
                    if (this._level == null) {
                        var382 = null;
                    } else {
                        var382 = this._level.map;
                    }
                    if (var382.biome.lavaBg == null) {
                        var386 = 16567075;
                    } else {
                        var var388: LevelMap;
                        if (this._level == null) {
                            var388 = null;
                        } else {
                            var388 = this._level.map;
                        }
                        var386 = var388.biome.lavaSurface;
                    }
                } else {
                    var386 = 16567075;
                }
            } else {
                var386 = 16567075;
            }
            var var391: Int = cast(var386, Int);
            var var393: LevelMap;
            if (this._level == null) {
                var393 = null;
            } else {
                var393 = this._level.map;
            }
            var var405: Null<Int>;
            if (var393 != null) {
                var var396: LevelMap;
                if (this._level == null) {
                    var396 = null;
                } else {
                    var396 = this._level.map;
                }
                if (var396.biome != null) {
                    var var400: LevelMap;
                    if (this._level == null) {
                        var400 = null;
                    } else {
                        var400 = this._level.map;
                    }
                    if (var400.biome.lavaBg == null) {
                        var405 = 9115141;
                    } else {
                        var var407: LevelMap;
                        if (this._level == null) {
                            var407 = null;
                        } else {
                            var407 = this._level.map;
                        }
                        var405 = var407.biome.lavaBg;
                    }
                } else {
                    var405 = 9115141;
                }
            } else {
                var405 = 9115141;
            }
            fx2.lava(var354, var362, var371, var375, var391, cast(var405, Int));
        }
    }

    public override function _isOnScreen(): Bool {
        if (pr.Game.ME.curLevel == this._level) {
            if (this._level.viewport != null) {
                var viewport2: Viewport;
                viewport2 = this._level.viewport;
                var var20: Float;
                var20 = (this.cx + this.xr) * 24.0;
                var var28: Float;
                var28 = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
                var onScreenPadding2: Int;
                onScreenPadding2 = this.onScreenPadding;
                if (!(viewport2.x + (viewport2.wid >> 1) + onScreenPadding2 < var20) && !(var20 + this.cwid * 24 < viewport2.x - (viewport2.wid >> 1) - onScreenPadding2)) {
                    if (!(viewport2.y + (viewport2.hei >> 1) + onScreenPadding2 < var28) && !(var28 + this.chei * 24 < viewport2.y - (viewport2.hei >> 1) - onScreenPadding2)) {
                        return true;
                    }
                    return false;
                }
                return false;
            }
            return false;
        } else {
            return false;
        }
    }

    public function getRespawnPoint(e: Entity): { var x: Int; var y: Int; } {
        var ref: tool.CPoint = e.lastStablePt.clone();
        var var8: Float = ref.cy - this.cy;
        if ((var8 < 0.0 ? -var8 : var8) <= 2.0) {
            while (true) {
                var var12: LevelMap;
                if (this._level == null) {
                    var12 = null;
                } else {
                    var12 = this._level.map;
                }
                var refCx: Int;
                refCx = ref.cx;
                var var50: Int;
                var50 = ref.cy - 1;
                if (refCx < 0 || refCx >= var12.wid || var50 < 0 || var50 >= var12.hei || var12.collisions[refCx + var50 * var12.wid] & 1 != 0) {
                    break;
                }
                ref.cy--;
            }
        }
        var dh: tool.DecisionHelper = new tool.DecisionHelper((cast Bresenham.getDisc(ref.cx, ref.cy, 10) : Array<Dynamic>));
        var dhElementsCount: Int = dh.elementsCount;
        for (var71 in 0...dhElementsCount) {
            var var149: Bool;
            if (!dh.all[var71].out) {
                var item2: h2d.col.IPoint;
                item2 = dh.all[var71].item;
                var var27: Bool;
                if (item2.y < this.cy) {
                    var var84: LevelMap;
                    if (this._level == null) {
                        var84 = null;
                    } else {
                        var84 = this._level.map;
                    }
                    var x3: Int;
                    x3 = item2.x;
                    var var88: Int;
                    var88 = item2.y + 1;
                    var27 = x3 < 0 || x3 >= var84.wid || var88 < 0 || var88 >= var84.hei || var84.collisions[x3 + var88 * var84.wid] & 1 != 0;
                } else {
                    var27 = false;
                }
                var var124: Bool;
                if (var27) {
                    var var104: LevelMap;
                    if (this._level == null) {
                        var104 = null;
                    } else {
                        var104 = this._level.map;
                    }
                    var x4: Int;
                    x4 = item2.x;
                    var y3: Int;
                    y3 = item2.y;
                    var124 = !(x4 < 0 || x4 >= var104.wid || y3 < 0 || y3 >= var104.hei || var104.collisions[x4 + y3 * var104.wid] & 1 != 0);
                } else {
                    var124 = false;
                }
                var var146: Bool;
                if (var124) {
                    var var126: LevelMap;
                    if (this._level == null) {
                        var126 = null;
                    } else {
                        var126 = this._level.map;
                    }
                    var var133: Int;
                    var133 = item2.x + item2.y * var126.wid;
                    var var31: Bool;
                    if (var133 >= var126.fastSpots.length) {
                        var31 = false;
                    } else {
                        var var32: SpotFlags;
                        var32 = var126.fastSpots[var133];
                        if (var32 != null) {
                            var var141: Int;
                            if (31 < 27) {
                                var141 = var32.high;
                            } else {
                                var141 = var32.low;
                            }
                            var31 = var141 & 1 << 27 != 0;
                        } else {
                            var31 = false;
                        }
                    }
                    var146 = !var31;
                } else {
                    var146 = false;
                }
                var149 = !var146;
            } else {
                var149 = false;
            }
            if (var149) {
                dh.all[var71].out = true;
            }
        }
        var dhElementsCount2: Int = dh.elementsCount;
        for (var159 in 0...dhElementsCount2) {
            if (!dh.all[var159].out) {
                if ((dh.all[var159].item : h2d.col.IPoint).y == this.cy - 1) {
                    dh.all[var159].out = true;
                }
            }
        }
        var dhElementsCount3: Int = dh.elementsCount;
        for (var185 in 0...dhElementsCount3) {
            if (!dh.all[var185].out) {
                var var194: tool.DecisionHelper.DecisionElement;
                var194 = dh.all[var185];
                var score2: Float;
                score2 = var194.score;
                var item3: h2d.col.IPoint;
                item3 = dh.all[var185].item;
                var x2: Null<Float>;
                x2 = (item3.x : Float);
                var y2: Null<Float>;
                y2 = (item3.y : Float);
                var var217: Float;
                if (null != null) {
                    var refCx2: Float;
                    refCx2 = ref.cx;
                    var refCy: Float;
                    refCy = ref.cy;
                    var cx2: Float;
                    cx2 = null.cx;
                    var cy2: Float;
                    cy2 = null.cy;
                    var217 = Math.sqrt((refCx2 - cx2) * (refCx2 - cx2) + (refCy - cy2) * (refCy - cy2));
                } else {
                    var refCx3: Float;
                    refCx3 = ref.cx;
                    var refCy2: Float;
                    refCy2 = ref.cy;
                    var var222: Float;
                    var222 = cast(x2, Float);
                    var var223: Float;
                    var223 = cast(y2, Float);
                    var217 = Math.sqrt((refCx3 - var222) * (refCx3 - var222) + (refCy2 - var223) * (refCy2 - var223));
                }
                var194.score = score2 + -var217 * 0.3;
            }
        }
        var dhElementsCount4: Int = dh.elementsCount;
        for (var237 in 0...dhElementsCount4) {
            if (!dh.all[var237].out) {
                var item4: h2d.col.IPoint;
                item4 = dh.all[var237].item;
                var var254: Float;
                var254 = e.cx + e.xr;
                var var262: Float;
                var262 = e.cy + e.yr - 0.020833333333333332 * e.hei;
                var var266: Float;
                var266 = item4.x + 0.5;
                var var270: Float;
                var270 = item4.y + 0.5;
                var var273: tool.DecisionHelper.DecisionElement;
                var273 = dh.all[var237];
                var273.score += -Math.sqrt((var254 - var266) * (var254 - var266) + (var262 - var270) * (var262 - var270)) * 0.1;
            }
        }
        return cast dh.getBest();
    }

    public override function fixedUpdate(): Void {
        var e1: en.Hero;
        var a: tool.atk.AttackData;
        var pollo: pow.PolloPower;
        var r: Float;
        var to: { var x: Int; var y: Int; };
        var from: tool.FPoint;
        var e1LastStablePt: tool.CPoint;
        super.cancelVelocities();
        super.fixedUpdate();
        if (!this.isOutOfGame) {
            for (e in (cast pr.Level.inlineL41(this._level.entitiesByClass, 38538) : Array<Entity>)) {
                if (e != this && e.life > 0 && !e.destroyed) {
                    if (e.affects[73].length > 0 || e.cx < this.cx || e.cx >= this.cx + this.cwid || e.cy < this.cy || e.cy >= this.cy + this.chei) {
                        continue;
                    }
                    if (Std.is(e, en.Hero)) {
                        e1 = (cast e : en.Hero);
                        a = tool.atk.AttackUtils.createFromMob(this, cast 30, null);
                        a.addTag(19);
                        a.addTag(8);
                        a.addTag(7);
                        a.addTag(9);
                        if (e1.cd.fastCheck.exists(354418688)) {
                            pollo = (pr.Level.inlineL41(this._level.entitiesByClass, 40423) : Array<Dynamic>)[0];
                            if (pollo != null) {
                                tool.atk.AttackUtils.hit(a, pollo);
                            }
                        } else {
                            tool.atk.AttackUtils.hit(a, e1);
                        }
                        if (a.isSuccess()) {
                            e1.cancelMainSkills(null);
                            e1.stopClimbing();
                        }
                    }
                    e.cancelVelocities();
                    r = (!Std.is(e, en.Mob) && !Std.is(e, en.Hero) ? 0.1 : 1.0);
                    this._level.fx.disintegrate(e, 54015, r);
                    this._level.fx.lavaHeavyHit((e.cx + e.xr) * 24.0, (this.cy + this.yr) * 24.0);
                    if (!Std.is(e, en.Hero) && !Std.is(e, pow.PolloPower) || e.life <= 0 || e.destroyed) {
                        if (!Std.is(e, en.loot.Blueprint) && !Std.is(e, en.inter.ItemDrop)) {
                            if (Std.is(e, en.gr.Pokebomb)) {
                                this.resolveTerarriaSkin();
                                e.kill();
                            } else {
                                e.kill();
                            }
                        } else {
                            this.resolveTerarriaSkin();
                            to = this.getRespawnPoint(e);
                            if (to != null) {
                                e.setPosCase(to.x, to.y, null, null);
                            } else {
                                e.setPosCase(e.lastStablePt.cx, e.lastStablePt.cy, null, null);
                            }
                            e.bump(0.0, -0.2, null);
                            this._level.fx.lootSpawn(e, 1.0, 1, 16552707);
                        }
                    } else {
                        if (Std.is(e, en.Hero)) {
                            e1 = (cast e : en.Hero);
                        } else {
                            e1 = (cast e : pow.PolloPower).pHero;
                        }
                        from = new tool.FPoint((e1.cx + e1.xr) * 24.0, (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5);
                        to = this.getRespawnPoint(e1);
                        if (to != null) {
                            e1LastStablePt = e1.lastStablePt;
                            e1LastStablePt.cx = to.x;
                            e1LastStablePt.cy = to.y;
                        }
                        e1.respawnOnLastStable(false, 2.0);
                        this._level.fx.entityTeleport(from.x, from.y, (e1.cx + e1.xr) * 24.0, (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5, 16711680);
                        this._level.fx.heroRespawnArrival((e1.cx + e1.xr) * 24.0 + e1.dir * 5, (e1.cy + e1.yr) * 24.0, 13796397);
                    }
                    var audioRecv = this._level.lAudio;
                    var loader: hxd.res.Loader = hxd.Res.get_loader();
                    audioRecv.playEventAt((cast loader.loadCache("sfx/active/active_grenade_fire.wav", hxd.res.Sound) : hxd.res.Sound), (e.cx + e.xr) * 24.0, (e.cy + e.yr) * 24.0 - e.hei * 0.5, 0.33, null, null);
                }
            }
        }
    }

    public function resolveTerarriaSkin(): Void {
        if (!this._level.game.user.itemMeta.hasRevealedItem("Terraria") && !this._level.game.hero.hasBlueprint("Terraria")) {
            this._level.game.user.itemMeta.unlockItem("Terraria");
            this._level.game.log.blueprint("Terraria", "Enigma", true, false);
            this._level.viewport.shakeS(0.4, 0.4, 0.4);
            var gameHero2: en.Hero = this._level.game.hero;
            var gameHero: en.Hero = this._level.game.hero;
            this._level.fx.dust((gameHero2.cy + gameHero2.yr) * 24.0 - gameHero2.hei * 0.5, (gameHero.cy + gameHero.yr) * 24.0 - gameHero.hei * 0.5, 48.0, 60, 16777215);
            var var21: Null<Float> = 0.3;
            var var22: Null<Float> = cast 1;
            if (var22 == null) {
                var22 = 0.1;
            }
            if (var21 == null) {
                var21 = 0.35;
            }
            this._level.fx.customMask(16777215, cast(var21, Float), 0.04, cast(var22, Float), cast(var22, Float) * 1.5, null);
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.ltrap.Lava.__eclids;
    }

    public override function getCLID(): Int {
        return en.ltrap.Lava.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        var cwid2: Int = this.cwid;
        if (cwid2 >= 0 && cwid2 < 128) {
            var out2: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
                (@:privateAccess out2.__expand(0));
            }
            var b2: hl.Bytes = (@:privateAccess out2.b);
            var pos2: Int = (@:privateAccess out2.pos);
            @:privateAccess out2.pos = pos2 + 1;
            b2[pos2] = cwid2;
        } else {
            var out3: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out3.pos) == (@:privateAccess out3.size)) {
                (@:privateAccess out3.__expand(0));
            }
            var b3: hl.Bytes = (@:privateAccess out3.b);
            var pos3: Int = (@:privateAccess out3.pos);
            @:privateAccess out3.pos = pos3 + 1;
            b3[pos3] = 128;
            var out4: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out4.size) < (@:privateAccess out4.pos) + 4) {
                (@:privateAccess out4.__expand(0));
            }
            (@:privateAccess out4.b).setI32((@:privateAccess out4.pos), cwid2);
            @:privateAccess out4.pos += 4;
        }
        var chei2: Int = this.chei;
        if (chei2 >= 0 && chei2 < 128) {
            var out5: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out5.pos) == (@:privateAccess out5.size)) {
                (@:privateAccess out5.__expand(0));
            }
            var b4: hl.Bytes = (@:privateAccess out5.b);
            var pos4: Int = (@:privateAccess out5.pos);
            @:privateAccess out5.pos = pos4 + 1;
            b4[pos4] = chei2;
        } else {
            var out6: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out6.pos) == (@:privateAccess out6.size)) {
                (@:privateAccess out6.__expand(0));
            }
            var b5: hl.Bytes = (@:privateAccess out6.b);
            var pos5: Int = (@:privateAccess out6.pos);
            @:privateAccess out6.pos = pos5 + 1;
            b5[pos5] = 128;
            var out7: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out7.size) < (@:privateAccess out7.pos) + 4) {
                (@:privateAccess out7.__expand(0));
            }
            (@:privateAccess out7.b).setI32((@:privateAccess out7.pos), chei2);
            @:privateAccess out7.pos += 4;
        }
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("cwid");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("chei");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.isFinal = hxbit.Serializer.isClassFinal(en.ltrap.Lava.__clid);
        return schema;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        var var9: Int = __ctx.input.get(__ctx.inPos++);
        if (var9 == 128) {
            var9 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.cwid = var9;
        var var20: Int = __ctx.input.get(__ctx.inPos++);
        if (var20 == 128) {
            var20 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.chei = var20;
    }
}
