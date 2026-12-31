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

    @:s public var floatCpt: Float;
    @:s public var landed: Bool = false;
    @:s public var dr: Float = 0.0;
    @:s public var rspd: Float;
    @:s public var dxAfterFloat: Null<Float>;
    @:s public var dyAfterFloat: Null<Float>;
    @:s public var cells: Int;
    @:s public var spouting: Bool;
    public var glows: Array<HSprite>;
    public var cellIcons: Array<{ var e: HSprite; var off: Float; }>;

    public function new(lvl: pr.Level, x: Int, y: Int) {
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
        if (this.cellIcons != null) {
            for (e in this.cellIcons) {
                var eE: HSprite;
                eE = e.e;
                if (eE != null && eE.parent != null) {
                    eE.parent.removeChild(eE);
                }
            }
        }
        this.cellIcons = ([] : Array<{ var e: HSprite; var off: Float; }>);
        for (i in 0...(this.cells > 9 ? 9 : this.cells)) {
            var var14: Null<Int>;
            var14 = 0;
            var var16: Null<Float>;
            var16 = 0.5;
            var var17: Null<Float>;
            var17 = 0.5;
            var parent: h2d.Object = null;
            var smooth: Null<Bool> = null;
            if (var17 == null) {
                var17 = 0.0;
            }
            if (var16 == null) {
                var16 = 0.0;
            }
            if (var14 == null) {
                var14 = 0;
            }
            var e1: HSprite;
            e1 = new HSprite(Assets.gameElements, "cell", var14);
            if (parent != null) {
                parent.addChild(e1);
            }
            var e1Pivot: SpritePivot;
            e1Pivot = e1.pivot;
            e1Pivot.centerFactorX = cast(var16, Float);
            e1Pivot.centerFactorY = cast(var17, Float);
            e1Pivot.usingFactor = true;
            e1Pivot.isUndefined = false;
            if (smooth != null) {
                e1.smooth = smooth;
            }
            this._level.scroller.addChildAt(e1, Const.DP_ROOM_MAIN);
            e1.alpha = 0.7 + Math.random() * 0.20000000000000007;
            this.cellIcons.push({ e: e1, off: Math.random() });
            if (i % 2 == 0) {
                e1.blendMode = h2d.BlendMode.Add;
            }
        }
        this._level.scroller.over(this.spr);
        if (this.pText != null) {
            this.pText.set_text(Lang.t.untranslated(this.cells > 0 ? this.cells : ""));
        }
    }

    public override function initGfx(): Void {
        var __dcNp: Null<h2d.Object> = null;
        var __dcNs: Null<Bool> = null;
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
        var e: HSprite = new HSprite(Assets.gameElements, "steleGlow", var45);
        if (__dcNp != null) {
            __dcNp.addChild(e);
        }
        var ePivot: SpritePivot = e.pivot;
        ePivot.centerFactorX = cast(var47, Float);
        ePivot.centerFactorY = cast(var49, Float);
        ePivot.usingFactor = true;
        ePivot.isUndefined = false;
        if (__dcNs != null) {
            e.smooth = __dcNs;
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
        e.x = (this.cx + this.xr) * 24.0;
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
        var e1: HSprite = new HSprite(Assets.gameElements, "steleGlow", var95);
        if (__dcNp != null) {
            __dcNp.addChild(e1);
        }
        var e1Pivot: SpritePivot = e1.pivot;
        e1Pivot.centerFactorX = cast(var97, Float);
        e1Pivot.centerFactorY = cast(var99, Float);
        e1Pivot.usingFactor = true;
        e1Pivot.isUndefined = false;
        if (__dcNs != null) {
            e1.smooth = __dcNs;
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
        e1.x = (this.cx + this.xr) * 24.0;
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
        var e11: HSprite = new HSprite(Assets.gameElements, "steleGlow", var162);
        if (__dcNp != null) {
            __dcNp.addChild(e11);
        }
        var e11Pivot: SpritePivot = e11.pivot;
        e11Pivot.centerFactorX = cast(var164, Float);
        e11Pivot.centerFactorY = cast(var166, Float);
        e11Pivot.usingFactor = true;
        e11Pivot.isUndefined = false;
        if (__dcNs != null) {
            e11.smooth = __dcNs;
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
        e11.x = (this.cx + this.xr) * 24.0;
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
        e = new HSprite(Assets.gameElements, "steleGlow", var237);
        if (__dcNp != null) {
            __dcNp.addChild(e);
        }
        var ePivot2: SpritePivot = e.pivot;
        ePivot2.centerFactorX = cast(var239, Float);
        ePivot2.centerFactorY = cast(var241, Float);
        ePivot2.usingFactor = true;
        ePivot2.isUndefined = false;
        if (__dcNs != null) {
            e.smooth = __dcNs;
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
        e.x = (this.cx + this.xr) * 24.0;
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
        super.dispose();
        for (e in this.glows) {
            if (e != null && e.parent != null) {
                e.parent.removeChild(e);
            }
        }
        this.glows = null;
        for (e1 in this.cellIcons) {
            var e1E: HSprite;
            e1E = e1.e;
            if (e1E != null && e1E.parent != null) {
                e1E.parent.removeChild(e1E);
            }
        }
        this.cellIcons = null;
    }

    public override function canBeActivated(by: en.Hero): Bool {
        var var19: Bool;
        if (super.canBeActivated(by) && !this.spouting && this.cells > 0) {
            if (this._level != null && (this._level == null ? null : this._level.map) != null) {
                var groundMap2: LevelMap = (this._level == null ? null : this._level.map);
                var groundX: Int = this.cx;
                var groundY: Int = this.cy + 1;
                if (!(groundMap2.hasColl(groundX, groundY) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0)) {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        var slopeMap: LevelMap = (this._level == null ? null : this._level.map);
                        var slopeX: Int = this.cx;
                        var slopeY: Int = this.cy;
                        var19 = slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0;
                    } else {
                        var19 = false;
                    }
                } else {
                    var19 = true;
                }
            } else {
                var19 = false;
            }
        } else {
            var19 = false;
        }
        var var25: Bool;
        if (var19) {
            if (by._level != null && (by._level == null ? null : by._level.map) != null) {
                var groundMap: LevelMap = (by._level == null ? null : by._level.map);
                var groundX: Int = by.cx;
                var groundY: Int = by.cy + 1;
                if (!(groundMap.hasColl(groundX, groundY) && by.yr >= (by._level == null ? null : by._level.map).getGroundYr(by.cx, by.cy, by.xr, by.yr) && by.dy == 0.0)) {
                    if (!by.ignoreSlopes && Math.abs(by.dy) < 0.1) {
                        var slopeMap: LevelMap = (by._level == null ? null : by._level.map);
                        var slopeX: Int = by.cx;
                        var slopeY: Int = by.cy;
                        var25 = slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0;
                    } else {
                        var25 = false;
                    }
                } else {
                    var25 = true;
                }
            } else {
                var25 = false;
            }
        } else {
            var25 = false;
        }
        var var185: LevelMap;
        if (var25 && by.cy == this.cy) {
            if (this._level == null) {
                var185 = null;
            } else {
                var185 = this._level.map;
            }
            var cx3: Int = this.cx;
            var cy2: Int = this.cy;
            if (!(var185.hasColl(cx3, cy2))) {
                var var206: Bool = false;
                var var26: Null<Int> = null;
                var var27: Entity = by;
                var var31: Bool;
                if (Std.is(this, en.inter.Door) || Std.is(this, en.active.EtheralDoorSocle)) {
                    var var209: LevelMap;
                    if (by._level == null) {
                        var209 = null;
                    } else {
                        var209 = by._level.map;
                    }
                    var cx4: Int;
                    cx4 = this.cx;
                    var cy3: Int;
                    cy3 = this.cy;
                    var31 = var209.hasColl(cx4, cy3);
                } else {
                    var31 = false;
                }
                if (var31) {
                    if (!by.sightCheckCase(this.cx - 1, this.cy, (null : Null<Int>))) {
                        return by.sightCheckCase(this.cx + 1, this.cy, (null : Null<Int>));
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
                    var var284: LevelMap;
                    if (by._level == null) {
                        var284 = null;
                    } else {
                        var284 = by._level.map;
                    }
                    var var21: LevelMap;
                    var var47: Bool;
                    if (!(var250 >= 0 && var250 < var284.wid && var261 >= 0 && var261 < var284.hei) || var284.hasColl(var250, var261) && var284.collisions[var250 + var261 * var284.wid] & 4 == 0) {
                        if (var206) {
                            if (by._level == null) {
                                var21 = null;
                            } else {
                                var21 = by._level.map;
                            }
                            if (var250 >= 0 && var250 < var21.wid && var261 >= 0 && var261 < var21.hei) {
                                if (var21.collisions[var250 + var261 * var21.wid] & 8 != 0) {
                                    if (var21.hasColl(var250, var261 + 1)) {
                                        var rtIndex = var261 - 1;
                                        var47 = var250 >= 0 && var250 < var21.wid && rtIndex >= 0 && rtIndex < var21.hei && var21.collisions[var250 + (rtIndex) * var21.wid] & 512 != 0;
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
                    var var50: Bool;
                    if (!var47) {
                        var var370: LevelMap;
                        if (by._level == null) {
                            var370 = null;
                        } else {
                            var370 = by._level.map;
                        }
                        var var372: Int;
                        var372 = cast(var26, Int);
                        var var375: Int;
                        var375 = var250 + var261 * var370.wid;
                        if (var375 >= var370.fastSpots.length) {
                            var50 = false;
                        } else {
                            var var51: SpotFlags;
                            var51 = var370.fastSpots[var375];
                            if (var51 != null && (var372 > 31 ? var51.high : var51.low) & 1 << var372 != 0) { var50 = true; } else { var50 = false; }
                        }
                    } else {
                        var50 = true;
                    }
                    var var496: Bool;
                    if (var50) {
                        var var386: LevelMap;
                        if (by._level == null) {
                            var386 = null;
                        } else {
                            var386 = by._level.map;
                        }
                        var var45: LevelMap;
                        var var53: Bool;
                        if (!(var270 >= 0 && var270 < var386.wid && var281 >= 0 && var281 < var386.hei) || var386.hasColl(var270, var281) && var386.collisions[var270 + var281 * var386.wid] & 4 == 0) {
                            if (var206) {
                                if (by._level == null) {
                                    var45 = null;
                                } else {
                                    var45 = by._level.map;
                                }
                                if (var270 >= 0 && var270 < var45.wid && var281 >= 0 && var281 < var45.hei) {
                                    if (var45.collisions[var270 + var281 * var45.wid] & 8 != 0) {
                                        if (var45.hasColl(var270, var281 + 1)) {
                                            var rtIndex = var281 - 1;
                                            var53 = var270 >= 0 && var270 < var45.wid && rtIndex >= 0 && rtIndex < var45.hei && var45.collisions[var270 + (rtIndex) * var45.wid] & 512 != 0;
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
                        var var54: Bool;
                        if (!var53) {
                            var var477: LevelMap;
                            if (by._level == null) {
                                var477 = null;
                            } else {
                                var477 = by._level.map;
                            }
                            var var479: Int;
                            var479 = cast(var26, Int);
                            var var482: Int;
                            var482 = var270 + var281 * var477.wid;
                            if (var482 >= var477.fastSpots.length) {
                                var54 = false;
                            } else {
                                var var487: SpotFlags;
                                var487 = var477.fastSpots[var482];
                                if (var487 != null && (var479 > 31 ? var487.high : var487.low) & 1 << var479 != 0) { var54 = true; } else { var54 = false; }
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
                    if (var505) {
                        var282 = var261;
                        var39 = var250;
                        var40 = var281;
                        var41 = var270;
                    }
                    if (var40 < var282) {
                        var var506: Int;
                        var506 = var282;
                        var282 = var40;
                        var40 = var506;
                        var var507: Int;
                        var507 = var39;
                        var39 = var41;
                        var41 = var507;
                    }
                    var var508: Int = var40 - var282;
                    var var509: Int = var41 - var39;
                    var var511T: Int = (var509 < 0 ? -var509 : var509);
                    var var511: Int = Math.floor(var511T);
                    var var515: Int = Math.floor(var508 / 2.0);
                    var var58: Int = var39;
                    var var59: Int = (var39 < var41 ? 1 : -1);
                    var var516: Bool = true;
                    if (var505) {
                        for (var517 in var282...(var40 + 1)) {
                            var var519: LevelMap;
                            if (var27._level == null) {
                                var519 = null;
                            } else {
                                var519 = var27._level.map;
                            }
                            var var552: LevelMap;
                            var var67: Bool;
                            if (!(var58 >= 0 && var58 < var519.wid && var517 >= 0 && var517 < var519.hei) || (var58 >= 0 && var58 < var519.wid && var517 >= 0 && var517 < var519.hei ? var519.collisions[var58 + var517 * var519.wid] & 1 != 0 : true) && var519.collisions[var58 + var517 * var519.wid] & 4 == 0) {
                                if (var206) {
                                    if (var27._level == null) {
                                        var552 = null;
                                    } else {
                                        var552 = var27._level.map;
                                    }
                                    if (var58 >= 0 && var58 < var552.wid && var517 >= 0 && var517 < var552.hei) {
                                        if (var552.collisions[var58 + var517 * var552.wid] & 8 != 0) {
                                            if (var552.hasColl(var58, var517 + 1)) {
                                                var rtIndex = var517 - 1;
                                                var67 = var58 >= 0 && var58 < var552.wid && rtIndex >= 0 && rtIndex < var552.hei && var552.collisions[var58 + (rtIndex) * var552.wid] & 512 != 0;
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
                            var var69: Bool;
                            if (!var67) {
                                var var606: LevelMap;
                                if (var27._level == null) {
                                    var606 = null;
                                } else {
                                    var606 = var27._level.map;
                                }
                                var var608: Int;
                                var608 = cast(var26, Int);
                                var var611: Int;
                                var611 = var58 + var517 * var606.wid;
                                if (var611 >= var606.fastSpots.length) {
                                    var69 = false;
                                } else {
                                    var var616: SpotFlags;
                                    var616 = var606.fastSpots[var611];
                                    if (var616 != null && (var608 > 31 ? var616.high : var616.low) & 1 << var608 != 0) { var69 = true; } else { var69 = false; }
                                }
                            } else {
                                var69 = true;
                            }
                            if (!var69) {
                                var516 = false;
                                break;
                            }
                            var var626: Int;
                            var626 = var515 - var511;
                            var515 = var626;
                            if (var626 < 0) {
                                var58 += var59;
                                var515 += var508;
                            }
                        }
                    } else {
                        for (var633 in var282...(var40 + 1)) {
                            var var635: LevelMap;
                            if (var27._level == null) {
                                var635 = null;
                            } else {
                                var635 = var27._level.map;
                            }
                            var var671: LevelMap;
                            var var726: Bool;
                            if (!(var633 >= 0 && var633 < var635.wid && var58 >= 0 && var58 < var635.hei) || (var633 >= 0 && var633 < var635.wid && var58 >= 0 && var58 < var635.hei ? var635.collisions[var633 + var58 * var635.wid] & 1 != 0 : true) && var635.collisions[var633 + var58 * var635.wid] & 4 == 0) {
                                if (var206) {
                                    if (var27._level == null) {
                                        var671 = null;
                                    } else {
                                        var671 = var27._level.map;
                                    }
                                    if (var633 >= 0 && var633 < var671.wid && var58 >= 0 && var58 < var671.hei) {
                                        if (var671.collisions[var633 + var58 * var671.wid] & 8 != 0) {
                                            if (var671.hasColl(var633, var58 + 1)) {
                                                var rtIndex = var58 - 1;
                                                var726 = var633 >= 0 && var633 < var671.wid && rtIndex >= 0 && rtIndex < var671.hei && var671.collisions[var633 + (rtIndex) * var671.wid] & 512 != 0;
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
                            var var736: Bool;
                            if (!var726) {
                                var var728: LevelMap;
                                if (var27._level == null) {
                                    var728 = null;
                                } else {
                                    var728 = var27._level.map;
                                }
                                var var730: Int;
                                var730 = cast(var26, Int);
                                var var733: Int;
                                var733 = var633 + var58 * var728.wid;
                                if (var733 >= var728.fastSpots.length) {
                                    var736 = false;
                                } else {
                                    var var739: SpotFlags;
                                    var739 = var728.fastSpots[var733];
                                    if (var739 != null && (var730 > 31 ? var739.high : var739.low) & 1 << var730 != 0) { var736 = true; } else { var736 = false; }
                                }
                            } else {
                                var736 = true;
                            }
                            if (!var736) {
                                var516 = false;
                                break;
                            }
                            var var749: Int;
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
                var var70: ((Int, Int) -> Bool) = (var206 ? by.isPositionEmptyWithoutOneWay : by.isPositionEmpty);
                var var761: Int;
                var var763: Int;
                if (!(var70(var250, var261) && var70(var270, var281))) {
                    return false;
                } else {
                    var var760: Int = var281 - var261;
                    var761 = var270 - var250;
                    var763 = (var760 < 0 ? -var760 : var760);
                }
                var var765: Int = (var761 < 0 ? -var761 : var761);
                var var766: Bool = var763 > var765;
                if (var766) {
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
                var var774T: Int = (var770 < 0 ? -var770 : var770);
                var var774: Int = Math.floor(var774T);
                var var778: Int = Math.floor(var769 / 2.0);
                var var779: Int = var754;
                var var780: Int = (var754 < var756 ? 1 : -1);
                var var781: Bool = true;
                if (var766) {
                    for (var785 in var753...(var755 + 1)) {
                        if (!var70(var779, var785)) {
                            var781 = false;
                            break;
                        }
                        var var788: Int;
                        var788 = var778 - var774;
                        var778 = var788;
                        if (var788 < 0) {
                            var779 += var780;
                            var778 += var769;
                        }
                    }
                } else {
                    for (var795 in var753...(var755 + 1)) {
                        if (!var70(var795, var779)) {
                            var781 = false;
                            break;
                        }
                        var var798: Int;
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
            return true;
        }
        return false;
    }

    public override function onActivate(by: en.Hero, lp: Bool): Void {
        super.onActivate(by, lp);
        this._level.fx.brokenGlass((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5);
        var audioRecv = this._level.lAudio;
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        audioRecv.playEvent((cast loader.loadCache("sfx/inter/pick_scroll_breakglass.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null);
        var cd2: tool.Cooldown = this.cd;
        cd2._setF(1004535808, 0.4 * this.cd.baseFps, false);
        var spr2: HSprite = this.spr;
                spr2.set(null, "steleCellBroken");
        this.spouting = true;
        HUD.ME.minimap.stopTracking(this);
        super.removeAllLights(false);
        if (this._level.slm != null) {
            for (var54 in (cast this._level.slm.lvl.entitiesByClass.get(45184) : Array<en.inter.Portal>)) {
                var var55: Room;
                if (var54._level == null) {
                    var55 = null;
                } else {
                    var var56: LevelMap = (var54._level == null ? null : var54._level.map);
                    var55 = var56.getRoomAt(var54.cx, var54.cy);
                }
                if (var55.rType == "Entrance") {
                    var54.close();
                }
            }
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        if (this.cells > 0 && (this.cachedLights == null || this.cachedLights.length == 0)) {
            super.createConfLight("CellShrine");
        }
        this.floatCpt += super.get_tmod();
        var cellIconsLength: Int = this.cellIcons.length;
        var e: HSprite;
        for (i in 0...cellIconsLength) {
            e = this.cellIcons[i].e;
            var off: Float;
            off = this.cellIcons[i].off;
            var r: Float;
            r = off * 2.0 + pr.Game.ME.ftime * (0.06 + 0.06 * off);
            var var46: Float = (this.spr != null ? this.spr.x : (this.cx + this.xr) * 24.0);
            var var51: Float;
            var51 = Math.cos(r);
            e.x = var46 + var51 * 5.0;
            e.y = (this.spr != null ? this.spr.y : (this.cy + this.yr) * 24.0) - 33.599999999999994 - 16.799999999999997 * i / this.cellIcons.length;
            var var81: Float;
            var81 = (0.3 + 0.3 * off) * (0.8 + 0.2 * Math.sin(r));
            e.scaleX = var81;
            e.scaleY = var81;
        }
        var glowsLength: Int = this.glows.length;
        for (i in 0...glowsLength) {
            e = this.glows[i];
            if (this.cells > 0) {
                var var110: Float;
                var110 = 0.7 + 0.2 * Math.sin(6.28 * i / this.glows.length + pr.Game.ME.ftime * 0.03);
                e.scaleX = var110;
            } else {
                e.scaleX *= 0.96;
            }
        }
        if (this.cachedLights != null && this.cachedLights.length > 0) {
            var var125: Float = Math.sin(pr.Game.ME.ftime * 0.02);
            this.cachedLights[0].offY = 3.0 * var125;
            var var137: tool.EntityLight = this.cachedLights[0];
            var var149: Float = 0.6 + 0.05 * Math.sin(pr.Game.ME.ftime * 0.06);
            var137.invalidateDebug = true;
            var137.l.shader.decayStart = var149;
        }
    }

    public override function fixedUpdate(): Void {
        var n: Int;
        var genericCell: en.loot.GenericCell;
        var e: en.loot.GenericCell;
        var var96: Array<en.Hero>;
        var h: en.Hero;
        var e1: { var e: HSprite; var off: Float; };
        var e1E: HSprite;
        super.fixedUpdate();
        if (!this.cd.fastCheck.exists(1004535808) && this.spouting && this.cells > 0) {
            var cd2: tool.Cooldown = this.cd;
            cd2._setF(1004535808, 0.1 * this.cd.baseFps, false);
            var cells2: Int = this.cells;
            var var61: Int = (this.cells >= 10 ? 3 : (this.cells >= 5 ? 2 : 1));
            if (cells2 < var61) {
                n = cells2;
            } else {
                n = var61;
            }
            for (i in 0...n) {
                genericCell = new en.loot.GenericCell(this._level, this.cx, this.cy - 1, false, 0.8 + Math.random() * 0.19999999999999996, null);
                genericCell.init();
                e = genericCell;
                genericCell.dx = (0.2 + Math.random() * 0.39999999999999997) * (Std.random(2) * 2 - 1);
                genericCell.dy = -(0.6 + Math.random() * 0.6);
                genericCell.lockFor(0.2 + Math.random() * 0.09999999999999998);
                var96 = pr.Level.inlineL41(this._level.entitiesByClass, 60929);
                if (var96.length > 0) {
                    h = var96[0];
                    e.allocateTo(h);
                }
                this.cells--;
            }
            this.pText.set_text(Lang.t.untranslated(this.cells > 0 ? this.cells : ""));
            while (this.cells < this.cellIcons.length) {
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
}
