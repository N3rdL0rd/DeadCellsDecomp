// This file has been completely decompiled.
package en.inter;

import level.LevelMap;
import level.LevelTypes.SpotFlags;
import level.Room;
import ui.HUD;
import ui.LightTip;
import libs.data.GetText;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
import ui.Text;
class CellShrine extends en.Interactive {
    public static var __eclids: Array<Int> = [27191, 47977, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.inter.CellShrine);

    public var floatCpt: Float;
    public var landed: Bool;
    public var dr: Float;
    public var rspd: Float;
    public var dxAfterFloat: Null<Float>;
    public var dyAfterFloat: Null<Float>;
    public var cells: Int;
    public var spouting: Bool;
    public var glows: Array<HSprite>;
    public var cellIcons: Array<{ var e: HSprite; var off: Float; }>;

    public function new(lvl: pr.Level, x: Int, y: Int) {
        this.dr = 0.0;
        this.landed = false;
        super(lvl, x, y);
        this.xr = 0.5;
        this.floatCpt = 0.0;
        this.hei = 72.0;
        this.spouting = false;
        this.radius = 24.0;
        super.disableAllPhysics();
        this.rspd = (0.04 + Math.random() * 0.04) * (Std.random(2) * 2 - 1);
        this.activationPriority = 1.0;
        this.cells = 0;
    }

    public function setContent(n: Int): Void {
        this.cells = n;
        this.initCellIcons();
    }

    public function initCellIcons(): Void {
        var eE: HSprite;
        var var14: Null<Int>;
        var var16: Null<Float>;
        var var17: Null<Float>;
        var e1: HSprite;
        var e1Pivot: SpritePivot;
        var var71: Dynamic;
        if (this.cellIcons != null) {
            for (e in this.cellIcons) {
                eE = e.e;
                if (eE != null && eE.parent != null) {
                    eE.parent.removeChild(eE);
                }
            }
        }
        this.cellIcons = ([] : Array<{ var e: HSprite; var off: Float; }>);
        var cells2: Int = this.cells;
        var var47: Int = (cells2 > 9 ? 9 : cells2);
        for (i in 0...var47) {
            var14 = 0;
            var16 = 0.5;
            var17 = 0.5;
            if (var17 == null) {
                var17 = 0.0;
            }
            if (var16 == null) {
                var16 = 0.0;
            }
            if (var14 == null) {
                var14 = 0;
            }
            e1 = new HSprite(Assets.gameElements, "cell", var14, null);
            if (null != null) {
                null.addChild(e1);
            }
            e1Pivot = e1.pivot;
            e1Pivot.centerFactorX = cast(var16, Float);
            e1Pivot.centerFactorY = cast(var17, Float);
            e1Pivot.usingFactor = true;
            e1Pivot.isUndefined = false;
            if (null != null) {
                e1.smooth = null;
            }
            this._level.scroller.addChildAt(e1, Const.DP_ROOM_MAIN);
            e1.alpha = 0.7 + Math.random() * 0.20000000000000007;
            this.cellIcons.push(cast { e: e1, off: Math.random() });
            if (i % 2 == 0) {
                e1.blendMode = h2d.BlendMode.Add;
            }
        }
        this._level.scroller.over(this.spr);
        if (this.pText != null) {
            var pText2: Text = this.pText;
            var langT: GetText = Lang.t;
            if (this.cells > 0) {
                var71 = this.cells;
            } else {
                var71 = "";
            }
            pText2.set_text(langT.untranslated(var71));
        }
    }

    public override function initGfx(): Void {
        super.initGfx();
        this.initCellIcons();
        super.initSprite(Assets.gameElements, "steleCell", 0.5, cast 1, Const.DP_ROOM_MAIN, null, null, null);
        this.glows = ([] : Array<HSprite>);
        var var45: Null<Int> = 0;
        var var47: Null<Float> = 0.5;
        var var49: Null<Float> = cast 1;
        if (var49 == null) {
            var49 = 0.0;
        }
        if (var47 == null) {
            var47 = 0.0;
        }
        if (var45 == null) {
            var45 = 0;
        }
        var e: HSprite = new HSprite(Assets.gameElements, "steleGlow", var45, null);
        if (null != null) {
            null.addChild(e);
        }
        var ePivot: SpritePivot = e.pivot;
        ePivot.centerFactorX = cast(var47, Float);
        ePivot.centerFactorY = cast(var49, Float);
        ePivot.usingFactor = true;
        ePivot.isUndefined = false;
        if (null != null) {
            e.smooth = null;
        }
        this._level.scroller.addChildAt(e, Const.DP_ROOM_MAIN);
        e.blendMode = h2d.BlendMode.Add;
        e.alpha = 0.2;
        var eColor: h3d.Vector = e.color;
        var var64: Null<Float> = 1.0;
        if (var64 == null) {
            var64 = 1.0;
        }
        var var26: Int = Std.int(cast(var64, Float) * 255.0) << 24 | 969457;
        eColor.x = (var26 >> 16 & 255) / 255.0;
        eColor.y = (var26 >> 8 & 255) / 255.0;
        eColor.z = (var26 & 255) / 255.0;
        eColor.w = (var26 >>> 24) / 255.0;
        e.posChanged = true;
        e.x = (this.cx + this.xr) * 24.0;
        e.posChanged = true;
        e.y = (this.cy + this.yr) * 24.0 - 23.0;
        this.glows.push(e);
        var var95: Null<Int> = 0;
        var var97: Null<Float> = 0.5;
        var var99: Null<Float> = cast 1;
        if (var99 == null) {
            var99 = 0.0;
        }
        if (var97 == null) {
            var97 = 0.0;
        }
        if (var95 == null) {
            var95 = 0;
        }
        var e1: HSprite = new HSprite(Assets.gameElements, "steleGlow", var95, null);
        if (null != null) {
            null.addChild(e1);
        }
        var e1Pivot: SpritePivot = e1.pivot;
        e1Pivot.centerFactorX = cast(var97, Float);
        e1Pivot.centerFactorY = cast(var99, Float);
        e1Pivot.usingFactor = true;
        e1Pivot.isUndefined = false;
        if (null != null) {
            e1.smooth = null;
        }
        this._level.scroller.addChildAt(e1, Const.DP_ROOM_MAIN);
        e1.blendMode = h2d.BlendMode.Add;
        e1.alpha = 0.2;
        var e1Color: h3d.Vector = e1.color;
        var var124: Null<Float> = 1.0;
        if (var124 == null) {
            var124 = 1.0;
        }
        var var31: Int = Std.int(cast(var124, Float) * 255.0) << 24 | 969457;
        e1Color.x = (var31 >> 16 & 255) / 255.0;
        e1Color.y = (var31 >> 8 & 255) / 255.0;
        e1Color.z = (var31 & 255) / 255.0;
        e1Color.w = (var31 >>> 24) / 255.0;
        e1.posChanged = true;
        e1.x = (this.cx + this.xr) * 24.0;
        e1.posChanged = true;
        e1.y = (this.cy + this.yr) * 24.0 - 23.0;
        this.glows.push(e1);
        var var162: Null<Int> = 0;
        var var164: Null<Float> = 0.5;
        var var166: Null<Float> = cast 1;
        if (var166 == null) {
            var166 = 0.0;
        }
        if (var164 == null) {
            var164 = 0.0;
        }
        if (var162 == null) {
            var162 = 0;
        }
        var e11: HSprite = new HSprite(Assets.gameElements, "steleGlow", var162, null);
        if (null != null) {
            null.addChild(e11);
        }
        var e11Pivot: SpritePivot = e11.pivot;
        e11Pivot.centerFactorX = cast(var164, Float);
        e11Pivot.centerFactorY = cast(var166, Float);
        e11Pivot.usingFactor = true;
        e11Pivot.isUndefined = false;
        if (null != null) {
            e11.smooth = null;
        }
        this._level.scroller.addChildAt(e11, Const.DP_ROOM_MAIN);
        e11.blendMode = h2d.BlendMode.Add;
        e11.alpha = 0.2;
        var e11Color: h3d.Vector = e11.color;
        var var191: Null<Float> = 1.0;
        if (var191 == null) {
            var191 = 1.0;
        }
        var var32: Int = Std.int(cast(var191, Float) * 255.0) << 24 | 969457;
        e11Color.x = (var32 >> 16 & 255) / 255.0;
        e11Color.y = (var32 >> 8 & 255) / 255.0;
        e11Color.z = (var32 & 255) / 255.0;
        e11Color.w = (var32 >>> 24) / 255.0;
        e11.posChanged = true;
        e11.x = (this.cx + this.xr) * 24.0;
        e11.posChanged = true;
        e11.y = (this.cy + this.yr) * 24.0 - 23.0;
        this.glows.push(e11);
        var var237: Null<Int> = 0;
        var var239: Null<Float> = 0.5;
        var var241: Null<Float> = cast 1;
        if (var241 == null) {
            var241 = 0.0;
        }
        if (var239 == null) {
            var239 = 0.0;
        }
        if (var237 == null) {
            var237 = 0;
        }
        e = new HSprite(Assets.gameElements, "steleGlow", var237, null);
        if (null != null) {
            null.addChild(e);
        }
        var ePivot2: SpritePivot = e.pivot;
        ePivot2.centerFactorX = cast(var239, Float);
        ePivot2.centerFactorY = cast(var241, Float);
        ePivot2.usingFactor = true;
        ePivot2.isUndefined = false;
        if (null != null) {
            e.smooth = null;
        }
        this._level.scroller.addChildAt(e, Const.DP_ROOM_MAIN);
        e.blendMode = h2d.BlendMode.Add;
        e.alpha = 0.2;
        var eColor2: h3d.Vector = e.color;
        var var267: Null<Float> = 1.0;
        if (var267 == null) {
            var267 = 1.0;
        }
        var var277: Int = Std.int(cast(var267, Float) * 255.0) << 24 | 969457;
        eColor2.x = (var277 >> 16 & 255) / 255.0;
        eColor2.y = (var277 >> 8 & 255) / 255.0;
        eColor2.z = (var277 & 255) / 255.0;
        eColor2.w = (var277 >>> 24) / 255.0;
        e.posChanged = true;
        e.x = (this.cx + this.xr) * 24.0;
        e.posChanged = true;
        e.y = (this.cy + this.yr) * 24.0 - 23.0;
        this.glows.push(e);
        super.setPermanentLightTip(Lang.t.untranslated(this.cells), Text.COLORS.get("CE"), Direction.Up);
    }

    public override function onFocus(): Void {
        super.onFocus();
        var e: LightTip = super.createLightTip(null);
        e.addActivate(GetText.inlineL113(Lang.t, "Ouvrir", null), null, null);
    }

    public override function dispose(): Void {
        var e1E: HSprite;
        super.dispose();
        for (e in this.glows) {
            if (e != null && e.parent != null) {
                e.parent.removeChild(e);
            }
        }
        this.glows = null;
        for (e1 in this.cellIcons) {
            e1E = e1.e;
            if (e1E != null && e1E.parent != null) {
                e1E.parent.removeChild(e1E);
            }
        }
        this.cellIcons = null;
    }

    public override function canBeActivated(by: en.Hero): Bool {
        var var6: LevelMap;
        var var75: LevelMap;
        var cx2: Int;
        var var79: Int;
        var yr2: Float;
        var var9: LevelMap;
        var groundYr: Float;
        var var19: Bool;
        var var102: LevelMap;
        var var104: Int;
        var var105: Int;
        var var122: LevelMap;
        var var125: LevelMap;
        var byCx: Int;
        var var130: Int;
        var byYr: Float;
        var var150: LevelMap;
        var groundYr2: Float;
        var var25: Bool;
        var var162: LevelMap;
        var var164: Int;
        var var165: Int;
        var var185: LevelMap;
        var var206: Bool;
        var var26: Null<Int>;
        var var27: Entity;
        var var31: Bool;
        var var209: LevelMap;
        var cx4: Int;
        var cy3: Int;
        var var284: LevelMap;
        var var21: LevelMap;
        var var47: Bool;
        var var370: LevelMap;
        var var372: Int;
        var var375: Int;
        var var50: Bool;
        var var51: SpotFlags;
        var var380: Int;
        var var386: LevelMap;
        var var45: LevelMap;
        var var53: Bool;
        var var477: LevelMap;
        var var479: Int;
        var var482: Int;
        var var54: Bool;
        var var487: SpotFlags;
        var var491: Int;
        var var496: Bool;
        var var506: Int;
        var var507: Int;
        var var61: Int;
        var var519: LevelMap;
        var wid2: Int;
        var var538: Bool;
        var wid3: Int;
        var var552: LevelMap;
        var var67: Bool;
        var var606: LevelMap;
        var var608: Int;
        var wid4: Int;
        var var611: Int;
        var var69: Bool;
        var var616: SpotFlags;
        var var620: Int;
        var var626: Int;
        var var632: Int;
        var var635: LevelMap;
        var wid5: Int;
        var var657: Bool;
        var wid6: Int;
        var var671: LevelMap;
        var var726: Bool;
        var var728: LevelMap;
        var var730: Int;
        var wid7: Int;
        var var733: Int;
        var var736: Bool;
        var var739: SpotFlags;
        var var743: Int;
        var var749: Int;
        var var70: ((Int, Int) -> Bool);
        var var761: Int;
        var var763: Int;
        var var788: Int;
        var var798: Int;
        if (super.canBeActivated(by) && !this.spouting && this.cells > 0) {
            if (this._level != null) {
                if (this._level == null) {
                    var6 = null;
                } else {
                    var6 = this._level.map;
                }
                if (var6 != null) {
                    if (this._level == null) {
                        var75 = null;
                    } else {
                        var75 = this._level.map;
                    }
                    cx2 = this.cx;
                    var79 = this.cy + 1;
                    if (cx2 < 0 || cx2 >= var75.wid || var79 < 0 || var79 >= var75.hei || var75.collisions[cx2 + var79 * var75.wid] & 1 != 0) {
                        yr2 = this.yr;
                        if (this._level == null) {
                            var9 = null;
                        } else {
                            var9 = this._level.map;
                        }
                        groundYr = var9.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                        if (yr2 >= groundYr && this.dy == 0.0) {
                            var19 = true;
                        } else {
                            if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                                if (this._level == null) {
                                    var102 = null;
                                } else {
                                    var102 = this._level.map;
                                }
                                var104 = this.cx;
                                var105 = this.cy;
                                var19 = var104 >= 0 && var104 < var102.wid && var105 >= 0 && var105 < var102.hei && var102.collisions[var104 + var105 * var102.wid] & 512 != 0;
                            } else {
                                var19 = false;
                            }
                        }
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            if (this._level == null) {
                                var102 = null;
                            } else {
                                var102 = this._level.map;
                            }
                            var104 = this.cx;
                            var105 = this.cy;
                            var19 = var104 >= 0 && var104 < var102.wid && var105 >= 0 && var105 < var102.hei && var102.collisions[var104 + var105 * var102.wid] & 512 != 0;
                        } else {
                            var19 = false;
                        }
                    }
                } else {
                    var19 = false;
                }
            } else {
                var19 = false;
            }
        } else {
            var19 = false;
        }
        if (var19) {
            if (by._level != null) {
                if (by._level == null) {
                    var122 = null;
                } else {
                    var122 = by._level.map;
                }
                if (var122 != null) {
                    if (by._level == null) {
                        var125 = null;
                    } else {
                        var125 = by._level.map;
                    }
                    byCx = by.cx;
                    var130 = by.cy + 1;
                    if (byCx < 0 || byCx >= var125.wid || var130 < 0 || var130 >= var125.hei || var125.collisions[byCx + var130 * var125.wid] & 1 != 0) {
                        byYr = by.yr;
                        if (by._level == null) {
                            var150 = null;
                        } else {
                            var150 = by._level.map;
                        }
                        groundYr2 = var150.getGroundYr(by.cx, by.cy, by.xr, by.yr);
                        if (byYr >= groundYr2 && by.dy == 0.0) {
                            var25 = true;
                        } else {
                            if (!by.ignoreSlopes && Math.abs(by.dy) < 0.1) {
                                if (by._level == null) {
                                    var162 = null;
                                } else {
                                    var162 = by._level.map;
                                }
                                var164 = by.cx;
                                var165 = by.cy;
                                var25 = var164 >= 0 && var164 < var162.wid && var165 >= 0 && var165 < var162.hei && var162.collisions[var164 + var165 * var162.wid] & 512 != 0;
                            } else {
                                var25 = false;
                            }
                        }
                    } else {
                        if (!by.ignoreSlopes && Math.abs(by.dy) < 0.1) {
                            if (by._level == null) {
                                var162 = null;
                            } else {
                                var162 = by._level.map;
                            }
                            var164 = by.cx;
                            var165 = by.cy;
                            var25 = var164 >= 0 && var164 < var162.wid && var165 >= 0 && var165 < var162.hei && var162.collisions[var164 + var165 * var162.wid] & 512 != 0;
                        } else {
                            var25 = false;
                        }
                    }
                } else {
                    var25 = false;
                }
            } else {
                var25 = false;
            }
        } else {
            var25 = false;
        }
        if (var25 && by.cy == this.cy) {
            if (this._level == null) {
                var185 = null;
            } else {
                var185 = this._level.map;
            }
        } else {
            return false;
        }
        var cx3: Int = this.cx;
        var cy2: Int = this.cy;
        if (!(cx3 < 0 || cx3 >= var185.wid || cy2 < 0 || cy2 >= var185.hei || var185.collisions[cx3 + cy2 * var185.wid] & 1 != 0)) {
            var206 = false;
            var26 = null;
            var27 = by;
            if (!Std.is(this, en.inter.Door) && !Std.is(this, en.active.EtheralDoorSocle)) {
                var31 = false;
            } else {
                if (by._level == null) {
                    var209 = null;
                } else {
                    var209 = by._level.map;
                }
                cx4 = this.cx;
                cy3 = this.cy;
                var31 = cx4 < 0 || cx4 >= var209.wid || cy3 < 0 || cy3 >= var209.hei || var209.collisions[cx4 + cy3 * var209.wid] & 1 != 0;
            }
        } else {
            return true;
        }
        if (var31) {
            if (!by.sightCheckCase(this.cx - 1, this.cy, false, null)) {
                return by.sightCheckCase(this.cx + 1, this.cy, false, null);
            }
            return true;
        }
        var var250: Int = Std.int((by.cx + by.xr) * 24.0 / 24.0);
        var var261: Int = Std.int(((by.cy + by.yr) * 24.0 - by.hei * 0.5) / 24.0);
        var var270: Int = Std.int((this.cx + this.xr) * 24.0 / 24.0);
        var var281: Int = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
        if (var26 != null) {
            var var282: Int = var250;
            var var39: Int = var261;
            var var40: Int = var270;
            var var41: Int = var281;
            if (by._level == null) {
                var284 = null;
            } else {
                var284 = by._level.map;
            }
            if (var250 >= 0 && var250 < var284.wid && var261 >= 0 && var261 < var284.hei) {
                if (var250 < 0 || var250 >= var284.wid || var261 < 0 || var261 >= var284.hei || var284.collisions[var250 + var261 * var284.wid] & 1 != 0 && var284.collisions[var250 + var261 * var284.wid] & 4 == 0) {
                    if (var206) {
                        if (by._level == null) {
                            var21 = null;
                        } else {
                            var21 = by._level.map;
                        }
                        if (var250 >= 0 && var250 < var21.wid && var261 >= 0 && var261 < var21.hei) {
                            if (var21.collisions[var250 + var261 * var21.wid] & 8 != 0) {
                                if (var250 < 0 || var250 >= var21.wid || var261 + 1 < 0 || var261 + 1 >= var21.hei || var21.collisions[var250 + (var261 + 1) * var21.wid] & 1 != 0) {
                                    var47 = var250 >= 0 && var250 < var21.wid && var261 - 1 >= 0 && var261 - 1 < var21.hei && var21.collisions[var250 + (var261 - 1) * var21.wid] & 512 != 0;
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
                if (var206) {
                    if (by._level == null) {
                        var21 = null;
                    } else {
                        var21 = by._level.map;
                    }
                    if (var250 >= 0 && var250 < var21.wid && var261 >= 0 && var261 < var21.hei) {
                        if (var21.collisions[var250 + var261 * var21.wid] & 8 != 0) {
                            if (var250 < 0 || var250 >= var21.wid || var261 + 1 < 0 || var261 + 1 >= var21.hei || var21.collisions[var250 + (var261 + 1) * var21.wid] & 1 != 0) {
                                var47 = var250 >= 0 && var250 < var21.wid && var261 - 1 >= 0 && var261 - 1 < var21.hei && var21.collisions[var250 + (var261 - 1) * var21.wid] & 512 != 0;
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
            if (!var47) {
                if (by._level == null) {
                    var370 = null;
                } else {
                    var370 = by._level.map;
                }
                var372 = cast(var26, Int);
                var375 = var250 + var261 * var370.wid;
                if (var375 >= var370.fastSpots.length) {
                    var50 = false;
                } else {
                    var51 = var370.fastSpots[var375];
                    if (var51 != null) {
                        if (var372 > 31) {
                            var380 = var51.high;
                        } else {
                            var380 = var51.low;
                        }
                        var50 = var380 & 1 << var372 != 0;
                    } else {
                        var50 = false;
                    }
                }
            } else {
                var50 = true;
            }
            if (var50) {
                if (by._level == null) {
                    var386 = null;
                } else {
                    var386 = by._level.map;
                }
                if (var270 >= 0 && var270 < var386.wid && var281 >= 0 && var281 < var386.hei) {
                    if (var270 < 0 || var270 >= var386.wid || var281 < 0 || var281 >= var386.hei || var386.collisions[var270 + var281 * var386.wid] & 1 != 0 && var386.collisions[var270 + var281 * var386.wid] & 4 == 0) {
                        if (var206) {
                            if (by._level == null) {
                                var45 = null;
                            } else {
                                var45 = by._level.map;
                            }
                            if (var270 >= 0 && var270 < var45.wid && var281 >= 0 && var281 < var45.hei) {
                                if (var45.collisions[var270 + var281 * var45.wid] & 8 != 0) {
                                    if (var270 < 0 || var270 >= var45.wid || var281 + 1 < 0 || var281 + 1 >= var45.hei || var45.collisions[var270 + (var281 + 1) * var45.wid] & 1 != 0) {
                                        var53 = var270 >= 0 && var270 < var45.wid && var281 - 1 >= 0 && var281 - 1 < var45.hei && var45.collisions[var270 + (var281 - 1) * var45.wid] & 512 != 0;
                                    } else {
                                        var53 = true;
                                    }
                                } else {
                                    var53 = false;
                                }
                            } else {
                                var53 = false;
                            }
                        } else {
                            var53 = false;
                        }
                    } else {
                        var53 = true;
                    }
                } else {
                    if (var206) {
                        if (by._level == null) {
                            var45 = null;
                        } else {
                            var45 = by._level.map;
                        }
                        if (var270 >= 0 && var270 < var45.wid && var281 >= 0 && var281 < var45.hei) {
                            if (var45.collisions[var270 + var281 * var45.wid] & 8 != 0) {
                                if (var270 < 0 || var270 >= var45.wid || var281 + 1 < 0 || var281 + 1 >= var45.hei || var45.collisions[var270 + (var281 + 1) * var45.wid] & 1 != 0) {
                                    var53 = var270 >= 0 && var270 < var45.wid && var281 - 1 >= 0 && var281 - 1 < var45.hei && var45.collisions[var270 + (var281 - 1) * var45.wid] & 512 != 0;
                                } else {
                                    var53 = true;
                                }
                            } else {
                                var53 = false;
                            }
                        } else {
                            var53 = false;
                        }
                    } else {
                        var53 = false;
                    }
                }
                if (!var53) {
                    if (by._level == null) {
                        var477 = null;
                    } else {
                        var477 = by._level.map;
                    }
                    var479 = cast(var26, Int);
                    var482 = var270 + var281 * var477.wid;
                    if (var482 >= var477.fastSpots.length) {
                        var54 = false;
                    } else {
                        var487 = var477.fastSpots[var482];
                        if (var487 != null) {
                            if (var479 > 31) {
                                var491 = var487.high;
                            } else {
                                var491 = var487.low;
                            }
                            var54 = var491 & 1 << var479 != 0;
                        } else {
                            var54 = false;
                        }
                    }
                } else {
                    var54 = true;
                }
                var496 = !var54;
            } else {
                var496 = true;
            }
            if (var496) {
                return false;
            }
            var var499: Int = var281 - var261;
            var var500: Int = var270 - var250;
            var var502: Int = (var499 < 0 ? -var499 : var499);
            var var504: Int = (var500 < 0 ? -var500 : var500);
            var var505: Bool = var502 > var504;
            if (var502 > var504) {
                var282 = var261;
                var39 = var250;
                var40 = var281;
                var41 = var270;
            }
            if (var40 < var282) {
                var506 = var282;
                var282 = var40;
                var40 = var506;
                var507 = var39;
                var39 = var41;
                var41 = var507;
            }
            var var508: Int = var40 - var282;
            var var509: Int = var41 - var39;
            var var511: Int = Math.floor((var41 - var39 < 0 ? -var509 : var509));
            var var515: Int = Math.floor(var508 / 2.0);
            var var58: Int = var39;
            var var59: Int = (var39 < var41 ? 1 : -1);
            var var516: Bool = true;
            if (var505) {
                var61 = var40 + 1;
                for (var517 in var282...var61) {
                    if (var27._level == null) {
                        var519 = null;
                    } else {
                        var519 = var27._level.map;
                    }
                    if (var58 >= 0 && var58 < var519.wid && var517 >= 0 && var517 < var519.hei) {
                        if (var58 >= 0 && var58 < var519.wid && var517 >= 0 && var517 < var519.hei) {
                            wid2 = var519.wid;
                            var538 = var519.collisions[var58 + var517 * var519.wid] & 1 != 0;
                        } else {
                            var538 = true;
                        }
                        if (var538) {
                            wid3 = var519.wid;
                            if (var519.collisions[var58 + var517 * var519.wid] & 4 == 0) {
                                if (var206) {
                                    if (var27._level == null) {
                                        var552 = null;
                                    } else {
                                        var552 = var27._level.map;
                                    }
                                    if (var58 >= 0 && var58 < var552.wid && var517 >= 0 && var517 < var552.hei) {
                                        if (var552.collisions[var58 + var517 * var552.wid] & 8 != 0) {
                                            if (var58 < 0 || var58 >= var552.wid || var517 + 1 < 0 || var517 + 1 >= var552.hei || var552.collisions[var58 + (var517 + 1) * var552.wid] & 1 != 0) {
                                                var67 = var58 >= 0 && var58 < var552.wid && var517 - 1 >= 0 && var517 - 1 < var552.hei && var552.collisions[var58 + (var517 - 1) * var552.wid] & 512 != 0;
                                            } else {
                                                var67 = true;
                                            }
                                        } else {
                                            var67 = false;
                                        }
                                    } else {
                                        var67 = false;
                                    }
                                } else {
                                    var67 = false;
                                }
                            } else {
                                var67 = true;
                            }
                        } else {
                            var67 = true;
                        }
                    } else {
                        if (var206) {
                            if (var27._level == null) {
                                var552 = null;
                            } else {
                                var552 = var27._level.map;
                            }
                            if (var58 >= 0 && var58 < var552.wid && var517 >= 0 && var517 < var552.hei) {
                                if (var552.collisions[var58 + var517 * var552.wid] & 8 != 0) {
                                    if (var58 < 0 || var58 >= var552.wid || var517 + 1 < 0 || var517 + 1 >= var552.hei || var552.collisions[var58 + (var517 + 1) * var552.wid] & 1 != 0) {
                                        var67 = var58 >= 0 && var58 < var552.wid && var517 - 1 >= 0 && var517 - 1 < var552.hei && var552.collisions[var58 + (var517 - 1) * var552.wid] & 512 != 0;
                                    } else {
                                        var67 = true;
                                    }
                                } else {
                                    var67 = false;
                                }
                            } else {
                                var67 = false;
                            }
                        } else {
                            var67 = false;
                        }
                    }
                    if (!var67) {
                        if (var27._level == null) {
                            var606 = null;
                        } else {
                            var606 = var27._level.map;
                        }
                        var608 = cast(var26, Int);
                        wid4 = var606.wid;
                        var611 = var58 + var517 * var606.wid;
                        if (var611 >= var606.fastSpots.length) {
                            var69 = false;
                        } else {
                            var616 = var606.fastSpots[var611];
                            if (var616 != null) {
                                if (var608 > 31) {
                                    var620 = var616.high;
                                } else {
                                    var620 = var616.low;
                                }
                                var69 = var620 & 1 << var608 != 0;
                            } else {
                                var69 = false;
                            }
                        }
                    } else {
                        var69 = true;
                    }
                    if (!var69) {
                        var516 = false;
                        break;
                    }
                    var626 = var515 - var511;
                    var515 = var626;
                    if (var626 < 0) {
                        var58 += var59;
                        var515 += var508;
                    }
                }
            } else {
                var632 = var40 + 1;
                for (var633 in var282...var632) {
                    if (var27._level == null) {
                        var635 = null;
                    } else {
                        var635 = var27._level.map;
                    }
                    if (var633 >= 0 && var633 < var635.wid && var58 >= 0 && var58 < var635.hei) {
                        if (var633 >= 0 && var633 < var635.wid && var58 >= 0 && var58 < var635.hei) {
                            wid5 = var635.wid;
                            var657 = var635.collisions[var633 + var58 * var635.wid] & 1 != 0;
                        } else {
                            var657 = true;
                        }
                        if (var657) {
                            wid6 = var635.wid;
                            if (var635.collisions[var633 + var58 * var635.wid] & 4 == 0) {
                                if (var206) {
                                    if (var27._level == null) {
                                        var671 = null;
                                    } else {
                                        var671 = var27._level.map;
                                    }
                                    if (var633 >= 0 && var633 < var671.wid && var58 >= 0 && var58 < var671.hei) {
                                        if (var671.collisions[var633 + var58 * var671.wid] & 8 != 0) {
                                            if (var633 < 0 || var633 >= var671.wid || var58 + 1 < 0 || var58 + 1 >= var671.hei || var671.collisions[var633 + (var58 + 1) * var671.wid] & 1 != 0) {
                                                var726 = var633 >= 0 && var633 < var671.wid && var58 - 1 >= 0 && var58 - 1 < var671.hei && var671.collisions[var633 + (var58 - 1) * var671.wid] & 512 != 0;
                                            } else {
                                                var726 = true;
                                            }
                                        } else {
                                            var726 = false;
                                        }
                                    } else {
                                        var726 = false;
                                    }
                                } else {
                                    var726 = false;
                                }
                            } else {
                                var726 = true;
                            }
                        } else {
                            var726 = true;
                        }
                    } else {
                        if (var206) {
                            if (var27._level == null) {
                                var671 = null;
                            } else {
                                var671 = var27._level.map;
                            }
                            if (var633 >= 0 && var633 < var671.wid && var58 >= 0 && var58 < var671.hei) {
                                if (var671.collisions[var633 + var58 * var671.wid] & 8 != 0) {
                                    if (var633 < 0 || var633 >= var671.wid || var58 + 1 < 0 || var58 + 1 >= var671.hei || var671.collisions[var633 + (var58 + 1) * var671.wid] & 1 != 0) {
                                        var726 = var633 >= 0 && var633 < var671.wid && var58 - 1 >= 0 && var58 - 1 < var671.hei && var671.collisions[var633 + (var58 - 1) * var671.wid] & 512 != 0;
                                    } else {
                                        var726 = true;
                                    }
                                } else {
                                    var726 = false;
                                }
                            } else {
                                var726 = false;
                            }
                        } else {
                            var726 = false;
                        }
                    }
                    if (!var726) {
                        if (var27._level == null) {
                            var728 = null;
                        } else {
                            var728 = var27._level.map;
                        }
                        var730 = cast(var26, Int);
                        wid7 = var728.wid;
                        var733 = var633 + var58 * var728.wid;
                        if (var733 >= var728.fastSpots.length) {
                            var736 = false;
                        } else {
                            var739 = var728.fastSpots[var733];
                            if (var739 != null) {
                                if (var730 > 31) {
                                    var743 = var739.high;
                                } else {
                                    var743 = var739.low;
                                }
                                var736 = var743 & 1 << var730 != 0;
                            } else {
                                var736 = false;
                            }
                        }
                    } else {
                        var736 = true;
                    }
                    if (!var736) {
                        var516 = false;
                        break;
                    }
                    var749 = var515 - var511;
                    var515 = var749;
                    if (var749 < 0) {
                        var58 += var59;
                        var515 += var508;
                    }
                }
            }
            return var516;
        }
        var var753: Int = var250;
        var var754: Int = var261;
        var var755: Int = var270;
        var var756: Int = var281;
        if (var206) {
            var70 = by.isPositionEmptyWithoutOneWay;
        } else {
            var70 = by.isPositionEmpty;
        }
        if (var70(var250, var261) && var70(var270, var281)) {
            var var760: Int = var281 - var261;
            var761 = var270 - var250;
            var763 = (var760 < 0 ? -var760 : var760);
        } else {
            return false;
        }
        var var765: Int = (var761 < 0 ? -var761 : var761);
        var var766: Bool = var763 > var765;
        if (var763 > var765) {
            var753 = var261;
            var754 = var250;
            var755 = var281;
            var756 = var270;
        }
        if (var755 < var753) {
            var var767: Int = var753;
            var753 = var755;
            var755 = var767;
            var var768: Int = var754;
            var754 = var756;
            var756 = var768;
        }
        var var769: Int = var755 - var753;
        var var770: Int = var756 - var754;
        var var774: Int = Math.floor((var756 - var754 < 0 ? -var770 : var770));
        var var778: Int = Math.floor(var769 / 2.0);
        var var779: Int = var754;
        var var780: Int = (var754 < var756 ? 1 : -1);
        var var781: Bool = true;
        if (var766) {
            var var784: Int = var755 + 1;
            for (var785 in var753...var784) {
                if (!var70(var779, var785)) {
                    var781 = false;
                    break;
                }
                var788 = var778 - var774;
                var778 = var788;
                if (var788 < 0) {
                    var779 += var780;
                    var778 += var769;
                }
            }
        } else {
            var var794: Int = var755 + 1;
            for (var795 in var753...var794) {
                if (!var70(var795, var779)) {
                    var781 = false;
                    break;
                }
                var798 = var778 - var774;
                var778 = var798;
                if (var798 < 0) {
                    var779 += var780;
                    var778 += var769;
                }
            }
        }
        return var781;
    }

    public override function onActivate(by: en.Hero, lp: Bool): Void {
        var cdInst: tool.Cooldown.CdInst;
        var pivot2: SpritePivot;
        var var36: LibGroup;
        var var117: LibGroup;
        var var41: FrameData;
        var var55: Room;
        var var56: LevelMap;
        super.onActivate(by, lp);
        this._level.fx.brokenGlass((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5);
        this._level.lAudio.playEvent((cast hxd.Res.get_loader().loadCache("sfx/inter/pick_scroll_breakglass.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null);
        var cd2: tool.Cooldown = this.cd;
        var var77: Float = Math.ffloor(0.4 * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(1004535808);
        if (get2 == null || var77 >= get2.frames || !false) {
            if (var77 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var77;
                } else {
                    cdInst = new tool.Cooldown.CdInst(1004535808, var77);
                    cd2.fastCheck.set(1004535808, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
        var spr2: HSprite = this.spr;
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
                pivot2 = spr2.pivot;
                pivot2.centerFactorX = spr2.lib.defaultCenterX;
                pivot2.centerFactorY = spr2.lib.defaultCenterY;
                pivot2.usingFactor = true;
                pivot2.isUndefined = false;
            }
        }
        if (spr2.groupName != "steleCellBroken") {
            spr2.groupName = "steleCellBroken";
        }
        if (!spr2.destroyed && spr2.lib != null && spr2.groupName != null) {
            var lib3: SpriteLib = spr2.lib;
            var groupName2: String = spr2.groupName;
            if (groupName2 == null) {
                var36 = lib3.currentGroup;
            } else {
                var36 = lib3.groups.get(groupName2);
            }
            spr2.group = var36;
            var lib2: SpriteLib = spr2.lib;
            var groupName3: String = spr2.groupName;
            if (groupName3 == null) {
                var117 = lib2.currentGroup;
            } else {
                var117 = lib2.groups.get(groupName3);
            }
            if (var117 == null) {
                var41 = null;
            } else {
                var41 = var117.frames[0];
            }
            spr2.frameData = var41;
            if (spr2.frameData == null) {
                throw 'Unknown frame: ${spr2.groupName}(${0})';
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
            spr2.setFrame(0);
        } else {
            spr2.setEmptyTexture();
        }
        this.spouting = true;
        HUD.ME.minimap.stopTracking(this);
        super.removeAllLights(false);
        if (this._level.slm != null) {
            for (var54 in (cast this._level.slm.lvl.entitiesByClass.get(45184) : Array<en.inter.Portal>)) {
                if (var54._level == null) {
                    var55 = null;
                } else {
                    if (var54._level == null) {
                        var56 = null;
                    } else {
                        var56 = var54._level.map;
                    }
                    var55 = var56.getRoomAt(var54.cx, var54.cy);
                }
                if (var55.rType == "Entrance") {
                    var54.close();
                }
            }
        }
    }

    public override function postUpdate(): Void {
        var e: HSprite;
        var off: Float;
        var r: Float;
        var var46: Float;
        var var51: Float;
        var var57: Float;
        var var81: Float;
        var var110: Float;
        super.postUpdate();
        if (this.cells > 0 && (this.cachedLights == null || this.cachedLights.length == 0)) {
            super.createConfLight("CellShrine");
        }
        this.floatCpt += super.get_tmod();
        var cellIconsLength: Int = this.cellIcons.length;
        for (i in 0...cellIconsLength) {
            e = this.cellIcons[i].e;
            off = this.cellIcons[i].off;
            r = off * 2.0 + pr.Game.ME.ftime * (0.06 + 0.06 * off);
            if (this.spr != null) {
                var46 = this.spr.x;
            } else {
                var46 = (this.cx + this.xr) * 24.0;
            }
            var51 = Math.cos(r);
            e.posChanged = true;
            e.x = var46 + var51 * 5.0;
            e.posChanged = true;
            if (this.spr != null) {
                var57 = this.spr.y;
            } else {
                var57 = (this.cy + this.yr) * 24.0;
            }
            e.y = var57 - 33.599999999999994 - 16.799999999999997 * i / this.cellIcons.length;
            var81 = (0.3 + 0.3 * off) * (0.8 + 0.2 * Math.sin(r));
            e.posChanged = true;
            e.scaleX = var81;
            e.posChanged = true;
            e.scaleY = var81;
        }
        var glowsLength: Int = this.glows.length;
        for (i in 0...glowsLength) {
            e = this.glows[i];
            if (this.cells > 0) {
                var110 = 0.7 + 0.2 * Math.sin(6.28 * i / this.glows.length + pr.Game.ME.ftime * 0.03);
                e.posChanged = true;
                e.scaleX = var110;
            } else {
                e.posChanged = true;
                e.scaleX *= 0.96;
            }
        }
        if (this.cachedLights != null && this.cachedLights.length > 0) {
            var var125: Float = Math.sin(pr.Game.ME.ftime * 0.02);
            this.cachedLights[0].offY = 3.0 * var125;
            var var137: tool.EntityLight = this.cachedLights[0];
            var var149: Float = 0.6 + 0.05 * Math.sin(pr.Game.ME.ftime * 0.06);
            var137.invalidateDebug = true;
            var137.l.shader.decayStart__ = var149;
        }
    }

    public override function fixedUpdate(): Void {
        var cdInst: tool.Cooldown.CdInst;
        var n: Int;
        var genericCell: en.loot.GenericCell;
        var e: en.loot.GenericCell;
        var var96: Array<en.Hero>;
        var h: en.Hero;
        var var105: Dynamic;
        var e1: { var e: HSprite; var off: Float; };
        var e1E: HSprite;
        super.fixedUpdate();
        if (!this.cd.fastCheck.exists(1004535808) && this.spouting && this.cells > 0) {
            var cd2: tool.Cooldown = this.cd;
            var var46: Float = Math.ffloor(0.1 * this.cd.baseFps * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(1004535808);
            if (get2 == null || var46 >= get2.frames || !false) {
                if (var46 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        cd2.cdList.remove(get2);
                        get2.frames = 0.0;
                        cd2.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var46;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(1004535808, var46);
                        cd2.fastCheck.set(1004535808, cdInst);
                        cd2.cdList.push(cdInst);
                    }
                }
            }
            var cells2: Int = this.cells;
            var var61: Int = (this.cells >= 10 ? 3 : (this.cells >= 5 ? 2 : 1));
            if (cells2 < var61) {
                n = cells2;
            } else {
                n = var61;
            }
            var i: Int = 0;
            while (i < n) {
                i++;
                genericCell = new en.loot.GenericCell(this._level, this.cx, this.cy - 1, false, 0.8 + Math.random() * 0.19999999999999996, null);
                genericCell.init();
                e = genericCell;
                e.dx = (0.2 + Math.random() * 0.39999999999999997) * (Std.random(2) * 2 - 1);
                e.dy = -(0.6 + Math.random() * 0.6);
                e.lockFor(0.2 + Math.random() * 0.09999999999999998);
                var96 = pr.Level.inlineL41(this._level.entitiesByClass, 60929);
                if (var96.length > 0) {
                    h = var96[0];
                    e.allocateTo(h);
                }
                this.cells--;
            }
            var pText2: Text = this.pText;
            var langT: GetText = Lang.t;
            if (this.cells > 0) {
                var105 = this.cells;
            } else {
                var105 = "";
            }
            pText2.set_text(langT.untranslated(var105));
            while (true) {
                if (this.cells >= this.cellIcons.length) {
                    break;
                }
                e1 = this.cellIcons.splice(0, 1)[0];
                e1E = e1.e;
                if (e1E != null && e1E.parent != null) {
                    e1E.parent.removeChild(e1E);
                }
            }
            if (this.cells <= 0) {
                super.removeAllLights(false);
            }
        }
        this.permanentLT.offY = 6.0 * this._level.scroller.scaleY;
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.CellShrine.__eclids;
    }

    public override function getCLID(): Int {
        return en.inter.CellShrine.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        var bytesAlignBuffer4: hl.Bytes;
        var bytesAlignBuffer5: hl.Bytes;
        super.serialize(__ctx);
        var floatCpt2: Float = this.floatCpt;
        var out2: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out2.size) < (@:privateAccess out2.pos) + 4) {
            (@:privateAccess out2.__expand(0));
        }
        if ((@:privateAccess out2.pos) & 3 == 0) {
            (@:privateAccess out2.b).setF32((@:privateAccess out2.pos), floatCpt2);
        } else {
            var bytesAlignBuffer: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer.setF32(0, floatCpt2);
            ((@:privateAccess out2.b)).blit((@:privateAccess out2.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out2.pos += 4;
        var var33: Int = (this.landed ? 1 : 0);
        var out3: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out3.pos) == (@:privateAccess out3.size)) {
            (@:privateAccess out3.__expand(0));
        }
        var b2: hl.Bytes = (@:privateAccess out3.b);
        var pos2: Int = (@:privateAccess out3.pos);
        @:privateAccess out3.pos = pos2 + 1;
        b2[pos2] = var33;
        var dr2: Float = this.dr;
        var out4: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out4.size) < (@:privateAccess out4.pos) + 4) {
            (@:privateAccess out4.__expand(0));
        }
        if ((@:privateAccess out4.pos) & 3 == 0) {
            (@:privateAccess out4.b).setF32((@:privateAccess out4.pos), dr2);
        } else {
            var bytesAlignBuffer2: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer2.setF32(0, dr2);
            ((@:privateAccess out4.b)).blit((@:privateAccess out4.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out4.pos += 4;
        var rspd2: Float = this.rspd;
        var out5: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out5.size) < (@:privateAccess out5.pos) + 4) {
            (@:privateAccess out5.__expand(0));
        }
        if ((@:privateAccess out5.pos) & 3 == 0) {
            (@:privateAccess out5.b).setF32((@:privateAccess out5.pos), rspd2);
        } else {
            var bytesAlignBuffer3: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer3.setF32(0, rspd2);
            ((@:privateAccess out5.b)).blit((@:privateAccess out5.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out5.pos += 4;
        if (this.dxAfterFloat == null) {
            var out6: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out6.pos) == (@:privateAccess out6.size)) {
                (@:privateAccess out6.__expand(0));
            }
            var b3: hl.Bytes = (@:privateAccess out6.b);
            var pos3: Int = (@:privateAccess out6.pos);
            @:privateAccess out6.pos = pos3 + 1;
            b3[pos3] = 0;
        } else {
            var out7: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out7.pos) == (@:privateAccess out7.size)) {
                (@:privateAccess out7.__expand(0));
            }
            var b4: hl.Bytes = (@:privateAccess out7.b);
            var pos4: Int = (@:privateAccess out7.pos);
            @:privateAccess out7.pos = pos4 + 1;
            b4[pos4] = 1;
            var dxAfterFloat2: Float = cast(this.dxAfterFloat, Float);
            var out8: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out8.size) < (@:privateAccess out8.pos) + 4) {
                (@:privateAccess out8.__expand(0));
            }
            if ((@:privateAccess out8.pos) & 3 == 0) {
                (@:privateAccess out8.b).setF32((@:privateAccess out8.pos), dxAfterFloat2);
            } else {
                bytesAlignBuffer4 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                bytesAlignBuffer4.setF32(0, dxAfterFloat2);
                ((@:privateAccess out8.b)).blit((@:privateAccess out8.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
            }
            @:privateAccess out8.pos += 4;
        }
        if (this.dyAfterFloat == null) {
            var out9: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out9.pos) == (@:privateAccess out9.size)) {
                (@:privateAccess out9.__expand(0));
            }
            var b5: hl.Bytes = (@:privateAccess out9.b);
            var pos5: Int = (@:privateAccess out9.pos);
            @:privateAccess out9.pos = pos5 + 1;
            b5[pos5] = 0;
        } else {
            var out10: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out10.pos) == (@:privateAccess out10.size)) {
                (@:privateAccess out10.__expand(0));
            }
            var b6: hl.Bytes = (@:privateAccess out10.b);
            var pos6: Int = (@:privateAccess out10.pos);
            @:privateAccess out10.pos = pos6 + 1;
            b6[pos6] = 1;
            var dyAfterFloat2: Float = cast(this.dyAfterFloat, Float);
            var out11: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out11.size) < (@:privateAccess out11.pos) + 4) {
                (@:privateAccess out11.__expand(0));
            }
            if ((@:privateAccess out11.pos) & 3 == 0) {
                (@:privateAccess out11.b).setF32((@:privateAccess out11.pos), dyAfterFloat2);
            } else {
                bytesAlignBuffer5 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                bytesAlignBuffer5.setF32(0, dyAfterFloat2);
                ((@:privateAccess out11.b)).blit((@:privateAccess out11.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
            }
            @:privateAccess out11.pos += 4;
        }
        var cells2: Int = this.cells;
        if (cells2 >= 0 && cells2 < 128) {
            var out12: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out12.pos) == (@:privateAccess out12.size)) {
                (@:privateAccess out12.__expand(0));
            }
            var b7: hl.Bytes = (@:privateAccess out12.b);
            var pos7: Int = (@:privateAccess out12.pos);
            @:privateAccess out12.pos = pos7 + 1;
            b7[pos7] = cells2;
        } else {
            var out13: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out13.pos) == (@:privateAccess out13.size)) {
                (@:privateAccess out13.__expand(0));
            }
            var b8: hl.Bytes = (@:privateAccess out13.b);
            var pos8: Int = (@:privateAccess out13.pos);
            @:privateAccess out13.pos = pos8 + 1;
            b8[pos8] = 128;
            var out14: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out14.size) < (@:privateAccess out14.pos) + 4) {
                (@:privateAccess out14.__expand(0));
            }
            (@:privateAccess out14.b).setI32((@:privateAccess out14.pos), cells2);
            @:privateAccess out14.pos += 4;
        }
        var var220: Int = (this.spouting ? 1 : 0);
        var out15: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out15.pos) == (@:privateAccess out15.size)) {
            (@:privateAccess out15.__expand(0));
        }
        var b9: hl.Bytes = (@:privateAccess out15.b);
        var pos9: Int = (@:privateAccess out15.pos);
        @:privateAccess out15.pos = pos9 + 1;
        b9[pos9] = var220;
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("floatCpt");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("landed");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("dr");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("rspd");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("dxAfterFloat");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PNull((hxbit.PropTypeDesc.PFloat : Dynamic)));
        schema.fieldsNames.push("dyAfterFloat");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PNull((hxbit.PropTypeDesc.PFloat : Dynamic)));
        schema.fieldsNames.push("cells");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("spouting");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.isFinal = hxbit.Serializer.isClassFinal(en.inter.CellShrine.__clid);
        return schema;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.landed = false;
        this.dr = 0.0;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        var float: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.floatCpt = float;
        var input2: haxe.io.Bytes = __ctx.input;
        var inPos2: Int = __ctx.inPos;
        __ctx.inPos = inPos2 + 1;
        this.landed = input2.get(inPos2) != 0;
        var float2: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.dr = float2;
        var float3: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.rspd = float3;
        var input3: haxe.io.Bytes = __ctx.input;
        var inPos3: Int = __ctx.inPos;
        var var33: Int = inPos3;
        __ctx.inPos = inPos3 + 1;
        if (input3.get(inPos3) == 0) {
            this.dxAfterFloat = null;
        } else {
            var float4: Float = __ctx.input.getFloat(__ctx.inPos);
            __ctx.inPos += 4;
            this.dxAfterFloat = float4;
        }
        var input4: haxe.io.Bytes = __ctx.input;
        var inPos4: Int = __ctx.inPos;
        var var45: Int = inPos4;
        __ctx.inPos = inPos4 + 1;
        if (input4.get(inPos4) == 0) {
            this.dyAfterFloat = null;
        } else {
            var float5: Float = __ctx.input.getFloat(__ctx.inPos);
            __ctx.inPos += 4;
            this.dyAfterFloat = float5;
        }
        var input5: haxe.io.Bytes = __ctx.input;
        var inPos5: Int = __ctx.inPos;
        var var59: Int = inPos5;
        __ctx.inPos = inPos5 + 1;
        var var61: Int = input5.get(inPos5);
        if (var61 == 128) {
            var61 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.cells = var61;
        var input6: haxe.io.Bytes = __ctx.input;
        var inPos6: Int = __ctx.inPos;
        __ctx.inPos = inPos6 + 1;
        this.spouting = input6.get(inPos6) != 0;
    }
}
