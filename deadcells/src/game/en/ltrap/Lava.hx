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
    public static var __eclids: Array<Int> = [5471, 41441, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.ltrap.Lava);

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
        super.setAffectS(73, 99999.0, 0.0, null);
    }

    public static function adjustLavaBounds(map: LevelMap, lavas: Array<{ var e: en.ltrap.Lava; var rect: tool.CRect; }>): Void {
        var var4: ((Dynamic, Dynamic) -> Int);
        var touchesLava: Bool;
        var aRect: tool.CRect;
        var bRect: tool.CRect;
        var var17: Bool;
        var originCy: Int;
        var aRect2: tool.CRect;
        var rectCy: Int;
        var var69: Int;
        var var73: Int;
        var rectCx: Int;
        var var93: Int;
        var var108: Bool;
        var var113: Int;
        var var117: Int;
        var var141: Int;
        var var145: Int;
        var var25: Bool;
        var aRect3: tool.CRect;
        var aRect4: tool.CRect;
        var aRect5: tool.CRect;
        var bRect2: tool.CRect;
        var var199: Bool;
        if (((a, b) -> -Reflect.compare(a.rect.cy, b.rect.cy)) == null) {
            var4 = null;
        } else {
            var4 = (a, b) -> -Reflect.compare(a.rect.cy, b.rect.cy);
        }
        lavas.sort(var4);
        for (a in lavas) {
            touchesLava = false;
            var b: { var e: en.ltrap.Lava; var rect: tool.CRect; } = null;
            for (b_it in lavas) {
                b = b_it;
                if (a != b) {
                    aRect = a.rect;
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
                originCy = a.rect.cy;
                aRect2 = a.rect;
                rectCy = a.rect.cy;
                aRect2.cy = rectCy + a.rect.hei - 1;
                a.rect.hei = 1;
                while (true) {
                    if (originCy < a.rect.cy) {
                        var69 = a.rect.cx - 1;
                        var73 = a.rect.cy - 1;
                        if (!(var69 < 0 || var69 >= map.wid || var73 < 0 || var73 >= map.hei || map.collisions[var69 + var73 * map.wid] & 1 != 0)) {
                            rectCx = a.rect.cx;
                            var93 = a.rect.cy - 1;
                            var108 = rectCx < 0 || rectCx >= map.wid || var93 < 0 || var93 >= map.hei || map.collisions[rectCx + var93 * map.wid] & 1 != 0;
                        } else {
                            var108 = true;
                        }
                    } else {
                        var108 = false;
                    }
                    if (var108) {
                        var113 = a.rect.cx + a.rect.wid;
                        var117 = a.rect.cy - 1;
                        if (!(var113 < 0 || var113 >= map.wid || var117 < 0 || var117 >= map.hei || map.collisions[var113 + var117 * map.wid] & 1 != 0)) {
                            var141 = a.rect.cx + a.rect.wid - 1;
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
                    aRect3 = a.rect;
                    aRect3.cy--;
                    aRect4 = a.rect;
                    aRect4.hei++;
                }
            }
            for (b in lavas) {
                if (a != b) {
                    aRect5 = a.rect;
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

    public static function moveNeighbourLavaDownTo(map: LevelMap, lavas: Array<{ var e: en.ltrap.Lava; var rect: tool.CRect; }>, ref: tool.CRect): Void {
        var lRect: tool.CRect;
        var var12: Bool;
        var old: Int;
        var room: Room;
        var var54: Int;
        var refCy: Int;
        var lRect2: tool.CRect;
        var var57: Int;
        var lRect3: tool.CRect;
        for (l in lavas) {
            if (l.rect != ref && l.rect.cy < ref.cy) {
                lRect = l.rect;
                var12 = ref.cx >= lRect.cx - (ref.wid - 1) && lRect.cx + lRect.wid - 1 >= ref.cx && ref.cy >= lRect.cy - (ref.hei - 1) && lRect.cy + lRect.hei - 1 >= ref.cy;
            } else {
                var12 = false;
            }
            if (var12) {
                old = l.rect.cy;
                room = map.getRoomAt(l.rect.cx + 1, l.rect.cy);
                var54 = room.y + room.hei - 4;
                refCy = ref.cy;
                lRect2 = l.rect;
                if (var54 < refCy) {
                    var57 = var54;
                } else {
                    var57 = refCy;
                }
                lRect2.cy = var57;
                lRect3 = l.rect;
                lRect3.hei -= l.rect.cy - old;
                en.ltrap.Lava.moveNeighbourLavaDownTo(map, lavas, l.rect);
            }
        }
    }

    public override function canBeHit(): Bool {
        return false;
    }

    public function finalizeBounds(x: Int, y: Int, w: Int, h: Int): Void {
        var var18: Int;
        var var13: LevelMap;
        this.cx = x;
        this.cy = y;
        this.cwid = w;
        this.chei = h;
        var var17: Int = this.cx + this.cwid;
        for (x2 in this.cx...var17) {
            var18 = this.cy + this.chei;
            for (y2 in this.cy...var18) {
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
        var var14: LevelMap;
        var var34: LevelMap;
        var var37: LevelMap;
        var var41: Null<Int>;
        var var43: LevelMap;
        var var88: LevelMap;
        var var91: LevelMap;
        var var95: LevelMap;
        var var100: Null<Int>;
        var var102: LevelMap;
        super.initGfx();
        super.initSprite(Assets.gameElements, "lavaBg", cast 0, cast 0, Const.DP_ROOM_BACK, null, null, null);
        if (this._level == null) {
            var14 = null;
        } else {
            var14 = this._level.map;
        }
        if (var14 != null) {
            if (this._level == null) {
                var34 = null;
            } else {
                var34 = this._level.map;
            }
            if (var34.biome != null) {
                if (this._level == null) {
                    var37 = null;
                } else {
                    var37 = this._level.map;
                }
                if (var37.biome.lavaBg == null) {
                    var41 = 9115141;
                } else {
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
        if (this._level == null) {
            var88 = null;
        } else {
            var88 = this._level.map;
        }
        if (var88 != null) {
            if (this._level == null) {
                var91 = null;
            } else {
                var91 = this._level.map;
            }
            if (var91.biome != null) {
                if (this._level == null) {
                    var95 = null;
                } else {
                    var95 = this._level.map;
                }
                if (var95.biome.lavaBg == null) {
                    var100 = 16567075;
                } else {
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
        var var17: h2d.col.IPoint;
        var var139: h2d.col.IPoint;
        var var215: Float;
        var var224: Float;
        var var254: h2d.col.IPoint;
        var var29: Bool;
        var cdInst: tool.Cooldown.CdInst;
        var var354: Float;
        var var362: Float;
        var var37: LevelMap;
        var var379: LevelMap;
        var var382: LevelMap;
        var var386: Null<Int>;
        var var388: LevelMap;
        var var393: LevelMap;
        var var396: LevelMap;
        var var400: LevelMap;
        var var405: Null<Int>;
        var var407: LevelMap;
        super.postUpdate();
        var spr2: HSprite = this.spr;
        var var39: Int = this.cwid * 24;
        var spr3: HSprite = this.spr;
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
        if (this.spr != null) {
            var215 = this.spr.x;
        } else {
            var215 = (this.cx + this.xr) * 24.0;
        }
        surface2.x = var215;
        surface2.posChanged = true;
        if (this.spr != null) {
            var224 = this.spr.y;
        } else {
            var224 = (this.cy + this.yr) * 24.0;
        }
        surface2.y = var224;
        var surface3: HSprite = this.surface;
        var var233: Int = this.cwid * 24;
        var surface4: HSprite = this.surface;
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
        var cd2: tool.Cooldown = this.cd;
        var var329: Float = 0.1 * this.cd.baseFps;
        if (cd2.fastCheck.exists(968884224)) {
            var29 = true;
        } else {
            var var336: Float = Math.ffloor(var329 * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(968884224);
            if (get2 == null || var336 >= get2.frames || !false) {
                if (var336 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        cd2.cdList.remove(get2);
                        get2.frames = 0.0;
                        cd2.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var336;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(968884224, var336);
                        cd2.fastCheck.set(968884224, cdInst);
                        cd2.cdList.push(cdInst);
                    }
                }
            }
            var29 = false;
        }
        if (!var29) {
            var fx2: Fx = this._level.fx;
            if (this.spr != null) {
                var354 = this.spr.x;
            } else {
                var354 = (this.cx + this.xr) * 24.0;
            }
            if (this.spr != null) {
                var362 = this.spr.y;
            } else {
                var362 = (this.cy + this.yr) * 24.0;
            }
            var var371: Float = this.cwid * 24;
            var var375: Float = this.chei * 24;
            if (this._level == null) {
                var37 = null;
            } else {
                var37 = this._level.map;
            }
            if (var37 != null) {
                if (this._level == null) {
                    var379 = null;
                } else {
                    var379 = this._level.map;
                }
                if (var379.biome != null) {
                    if (this._level == null) {
                        var382 = null;
                    } else {
                        var382 = this._level.map;
                    }
                    if (var382.biome.lavaBg == null) {
                        var386 = 16567075;
                    } else {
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
            if (this._level == null) {
                var393 = null;
            } else {
                var393 = this._level.map;
            }
            if (var393 != null) {
                if (this._level == null) {
                    var396 = null;
                } else {
                    var396 = this._level.map;
                }
                if (var396.biome != null) {
                    if (this._level == null) {
                        var400 = null;
                    } else {
                        var400 = this._level.map;
                    }
                    if (var400.biome.lavaBg == null) {
                        var405 = 9115141;
                    } else {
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
        var viewport2: Viewport;
        var var20: Float;
        var var28: Float;
        var onScreenPadding2: Int;
        if (pr.Game.ME.curLevel == this._level) {
            if (this._level.viewport != null) {
                viewport2 = this._level.viewport;
                var20 = (this.cx + this.xr) * 24.0;
                var28 = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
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
        var var12: LevelMap;
        var refCx: Int;
        var var50: Int;
        var item2: h2d.col.IPoint;
        var var84: LevelMap;
        var x3: Int;
        var var88: Int;
        var var27: Bool;
        var var104: LevelMap;
        var x4: Int;
        var y3: Int;
        var var124: Bool;
        var var126: LevelMap;
        var var133: Int;
        var var31: Bool;
        var var32: SpotFlags;
        var var141: Int;
        var var146: Bool;
        var var149: Bool;
        var var194: tool.DecisionHelper.DecisionElement;
        var score2: Float;
        var item3: h2d.col.IPoint;
        var x2: Null<Float>;
        var y2: Null<Float>;
        var refCx2: Float;
        var refCy: Float;
        var cx2: Float;
        var cy2: Float;
        var var217: Float;
        var refCx3: Float;
        var refCy2: Float;
        var var222: Float;
        var var223: Float;
        var item4: h2d.col.IPoint;
        var var254: Float;
        var var262: Float;
        var var266: Float;
        var var270: Float;
        var var273: tool.DecisionHelper.DecisionElement;
        var ref: tool.CPoint = e.lastStablePt.clone();
        var var8: Float = ref.cy - this.cy;
        if ((var8 < 0.0 ? -var8 : var8) <= 2.0) {
            while (true) {
                if (this._level == null) {
                    var12 = null;
                } else {
                    var12 = this._level.map;
                }
                refCx = ref.cx;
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
            if (!dh.all[var71].out) {
                item2 = dh.all[var71].item;
                if (item2.y < this.cy) {
                    if (this._level == null) {
                        var84 = null;
                    } else {
                        var84 = this._level.map;
                    }
                    x3 = item2.x;
                    var88 = item2.y + 1;
                    var27 = x3 < 0 || x3 >= var84.wid || var88 < 0 || var88 >= var84.hei || var84.collisions[x3 + var88 * var84.wid] & 1 != 0;
                } else {
                    var27 = false;
                }
                if (var27) {
                    if (this._level == null) {
                        var104 = null;
                    } else {
                        var104 = this._level.map;
                    }
                    x4 = item2.x;
                    y3 = item2.y;
                    var124 = !(x4 < 0 || x4 >= var104.wid || y3 < 0 || y3 >= var104.hei || var104.collisions[x4 + y3 * var104.wid] & 1 != 0);
                } else {
                    var124 = false;
                }
                if (var124) {
                    if (this._level == null) {
                        var126 = null;
                    } else {
                        var126 = this._level.map;
                    }
                    var133 = item2.x + item2.y * var126.wid;
                    if (var133 >= var126.fastSpots.length) {
                        var31 = false;
                    } else {
                        var32 = var126.fastSpots[var133];
                        if (var32 != null) {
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
                var194 = dh.all[var185];
                score2 = var194.score;
                item3 = dh.all[var185].item;
                x2 = (item3.x : Float);
                y2 = (item3.y : Float);
                if (null != null) {
                    refCx2 = ref.cx;
                    refCy = ref.cy;
                    cx2 = null.cx;
                    cy2 = null.cy;
                    var217 = Math.sqrt((refCx2 - cx2) * (refCx2 - cx2) + (refCy - cy2) * (refCy - cy2));
                } else {
                    refCx3 = ref.cx;
                    refCy2 = ref.cy;
                    var222 = cast(x2, Float);
                    var223 = cast(y2, Float);
                    var217 = Math.sqrt((refCx3 - var222) * (refCx3 - var222) + (refCy2 - var223) * (refCy2 - var223));
                }
                var194.score = score2 + -var217 * 0.3;
            }
        }
        var dhElementsCount4: Int = dh.elementsCount;
        for (var237 in 0...dhElementsCount4) {
            if (!dh.all[var237].out) {
                item4 = dh.all[var237].item;
                var254 = e.cx + e.xr;
                var262 = e.cy + e.yr - 0.020833333333333332 * e.hei;
                var266 = item4.x + 0.5;
                var270 = item4.y + 0.5;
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
                    this._level.lAudio.playEventAt((cast hxd.Res.get_loader().loadCache("sfx/active/active_grenade_fire.wav", hxd.res.Sound) : hxd.res.Sound), (e.cx + e.xr) * 24.0, (e.cy + e.yr) * 24.0 - e.hei * 0.5, 0.33, null, null);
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
        var input2: haxe.io.Bytes = __ctx.input;
        var inPos2: Int = __ctx.inPos;
        var var5: Int = inPos2;
        __ctx.inPos = inPos2 + 1;
        var var9: Int = input2.get(inPos2);
        if (var9 == 128) {
            var9 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.cwid = var9;
        var input3: haxe.io.Bytes = __ctx.input;
        var inPos3: Int = __ctx.inPos;
        var var18: Int = inPos3;
        __ctx.inPos = inPos3 + 1;
        var var20: Int = input3.get(inPos3);
        if (var20 == 128) {
            var20 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.chei = var20;
    }
}
