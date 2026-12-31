// This file has been completely decompiled.
package en.inter;

import level.LevelMap;
import level.LevelTypes.SpotFlags;
import level.Room;
import ui.HUD;
import ui.LightTip;
import libs.data.GetText;
import libs.heaps.slib.SpriteLib;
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
            var n: Null<Int>;
            n = 0;
            var centerFactorX: Null<Float>;
            centerFactorX = 0.5;
            var centerFactorY: Null<Float>;
            centerFactorY = 0.5;
            var parent: h2d.Object = null;
            var smooth: Null<Bool> = null;
            if (centerFactorY == null) {
                centerFactorY = 0.0;
            }
            if (centerFactorX == null) {
                centerFactorX = 0.0;
            }
            if (n == null) {
                n = 0;
            }
            var e1: HSprite;
            e1 = new HSprite(Assets.gameElements, "cell", n);
            if (parent != null) {
                parent.addChild(e1);
            }
            var e1Pivot: SpritePivot;
            e1Pivot = e1.pivot;
            e1Pivot.centerFactorX = cast(centerFactorX, Float);
            e1Pivot.centerFactorY = cast(centerFactorY, Float);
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
        var n: Null<Int> = 0;
        var centerFactorX: Null<Float> = 0.5;
        var centerFactorY: Null<Float> = cast 1;
        if (centerFactorY == null) {
            centerFactorY = 0.0;
        }
        if (centerFactorX == null) {
            centerFactorX = 0.0;
        }
        if (n == null) {
            n = 0;
        }
        var e: HSprite = new HSprite(Assets.gameElements, "steleGlow", n);
        if (__dcNp != null) {
            __dcNp.addChild(e);
        }
        var ePivot: SpritePivot = e.pivot;
        ePivot.centerFactorX = cast(centerFactorX, Float);
        ePivot.centerFactorY = cast(centerFactorY, Float);
        ePivot.usingFactor = true;
        ePivot.isUndefined = false;
        if (__dcNs != null) {
            e.smooth = __dcNs;
        }
        this._level.scroller.addChildAt(e, Const.DP_ROOM_MAIN);
        e.blendMode = h2d.BlendMode.Add;
        e.alpha = 0.2;
        var eColor: h3d.Vector = e.color;
        var value: Null<Float> = 1.0;
        if (value == null) {
            value = 1.0;
        }
        var color: Int = Std.int(cast(value, Float) * 255.0) << 24 | 969457;
        eColor.x = (color >> 16 & 255) / 255.0;
        eColor.y = (color >> 8 & 255) / 255.0;
        eColor.z = (color & 255) / 255.0;
        eColor.w = (color >>> 24) / 255.0;
        e.x = (this.cx + this.xr) * 24.0;
        e.y = (this.cy + this.yr) * 24.0 - 23.0;
        this.glows.push(e);
        var n3: Null<Int> = 0;
        var centerFactorX2: Null<Float> = 0.5;
        var centerFactorY2: Null<Float> = cast 1;
        if (centerFactorY2 == null) {
            centerFactorY2 = 0.0;
        }
        if (centerFactorX2 == null) {
            centerFactorX2 = 0.0;
        }
        if (n3 == null) {
            n3 = 0;
        }
        var e1: HSprite = new HSprite(Assets.gameElements, "steleGlow", n3);
        if (__dcNp != null) {
            __dcNp.addChild(e1);
        }
        var e1Pivot: SpritePivot = e1.pivot;
        e1Pivot.centerFactorX = cast(centerFactorX2, Float);
        e1Pivot.centerFactorY = cast(centerFactorY2, Float);
        e1Pivot.usingFactor = true;
        e1Pivot.isUndefined = false;
        if (__dcNs != null) {
            e1.smooth = __dcNs;
        }
        this._level.scroller.addChildAt(e1, Const.DP_ROOM_MAIN);
        e1.blendMode = h2d.BlendMode.Add;
        e1.alpha = 0.2;
        var e1Color: h3d.Vector = e1.color;
        var value2: Null<Float> = 1.0;
        if (value2 == null) {
            value2 = 1.0;
        }
        var color2: Int = Std.int(cast(value2, Float) * 255.0) << 24 | 969457;
        e1Color.x = (color2 >> 16 & 255) / 255.0;
        e1Color.y = (color2 >> 8 & 255) / 255.0;
        e1Color.z = (color2 & 255) / 255.0;
        e1Color.w = (color2 >>> 24) / 255.0;
        e1.x = (this.cx + this.xr) * 24.0;
        e1.y = (this.cy + this.yr) * 24.0 - 23.0;
        this.glows.push(e1);
        var n5: Null<Int> = 0;
        var centerFactorX3: Null<Float> = 0.5;
        var centerFactorY3: Null<Float> = cast 1;
        if (centerFactorY3 == null) {
            centerFactorY3 = 0.0;
        }
        if (centerFactorX3 == null) {
            centerFactorX3 = 0.0;
        }
        if (n5 == null) {
            n5 = 0;
        }
        var e11: HSprite = new HSprite(Assets.gameElements, "steleGlow", n5);
        if (__dcNp != null) {
            __dcNp.addChild(e11);
        }
        var e11Pivot: SpritePivot = e11.pivot;
        e11Pivot.centerFactorX = cast(centerFactorX3, Float);
        e11Pivot.centerFactorY = cast(centerFactorY3, Float);
        e11Pivot.usingFactor = true;
        e11Pivot.isUndefined = false;
        if (__dcNs != null) {
            e11.smooth = __dcNs;
        }
        this._level.scroller.addChildAt(e11, Const.DP_ROOM_MAIN);
        e11.blendMode = h2d.BlendMode.Add;
        e11.alpha = 0.2;
        var e11Color: h3d.Vector = e11.color;
        var value3: Null<Float> = 1.0;
        if (value3 == null) {
            value3 = 1.0;
        }
        var color3: Int = Std.int(cast(value3, Float) * 255.0) << 24 | 969457;
        e11Color.x = (color3 >> 16 & 255) / 255.0;
        e11Color.y = (color3 >> 8 & 255) / 255.0;
        e11Color.z = (color3 & 255) / 255.0;
        e11Color.w = (color3 >>> 24) / 255.0;
        e11.x = (this.cx + this.xr) * 24.0;
        e11.y = (this.cy + this.yr) * 24.0 - 23.0;
        this.glows.push(e11);
        var n7: Null<Int> = 0;
        var centerFactorX4: Null<Float> = 0.5;
        var centerFactorY4: Null<Float> = cast 1;
        if (centerFactorY4 == null) {
            centerFactorY4 = 0.0;
        }
        if (centerFactorX4 == null) {
            centerFactorX4 = 0.0;
        }
        if (n7 == null) {
            n7 = 0;
        }
        e = new HSprite(Assets.gameElements, "steleGlow", n7);
        if (__dcNp != null) {
            __dcNp.addChild(e);
        }
        var ePivot2: SpritePivot = e.pivot;
        ePivot2.centerFactorX = cast(centerFactorX4, Float);
        ePivot2.centerFactorY = cast(centerFactorY4, Float);
        ePivot2.usingFactor = true;
        ePivot2.isUndefined = false;
        if (__dcNs != null) {
            e.smooth = __dcNs;
        }
        this._level.scroller.addChildAt(e, Const.DP_ROOM_MAIN);
        e.blendMode = h2d.BlendMode.Add;
        e.alpha = 0.2;
        var eColor2: h3d.Vector = e.color;
        var value4: Null<Float> = 1.0;
        if (value4 == null) {
            value4 = 1.0;
        }
        var color4: Int = Std.int(cast(value4, Float) * 255.0) << 24 | 969457;
        eColor2.x = (color4 >> 16 & 255) / 255.0;
        eColor2.y = (color4 >> 8 & 255) / 255.0;
        eColor2.z = (color4 & 255) / 255.0;
        eColor2.w = (color4 >>> 24) / 255.0;
        e.x = (this.cx + this.xr) * 24.0;
        e.y = (this.cy + this.yr) * 24.0 - 23.0;
        this.glows.push(e);
        super.setPermanentLightTip(Lang.t.untranslated(this.cells), Text.COLORS.get("CE"), Direction.Up);
    }

    public override function onFocus(): Void {
        super.onFocus();
        var e: LightTip = super.createLightTip(null);
        e.addActivate(Lang.t.get("Ouvrir",null), null, null);
    }

    public override function dispose(): Void {
        super.dispose();
        for (e in this.glows) {
            if (e != null && e.parent != null) {
                e.parent.removeChild(e);
            }
        }
        this.glows = null;
        for (e in this.cellIcons) {
            var e1E: HSprite;
            e1E = e.e;
            if (e1E != null && e1E.parent != null) {
                e1E.parent.removeChild(e1E);
            }
        }
        this.cellIcons = null;
    }

    public override function canBeActivated(by: en.Hero): Bool {
        var flag: Bool;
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
                        flag = slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0;
                    } else {
                        flag = false;
                    }
                } else {
                    flag = true;
                }
            } else {
                flag = false;
            }
        } else {
            flag = false;
        }
        var flag2: Bool;
        if (flag) {
            if (by._level != null && (by._level == null ? null : by._level.map) != null) {
                var groundMap: LevelMap = (by._level == null ? null : by._level.map);
                var groundX: Int = by.cx;
                var groundY: Int = by.cy + 1;
                if (!(groundMap.hasColl(groundX, groundY) && by.yr >= (by._level == null ? null : by._level.map).getGroundYr(by.cx, by.cy, by.xr, by.yr) && by.dy == 0.0)) {
                    if (!by.ignoreSlopes && Math.abs(by.dy) < 0.1) {
                        var slopeMap: LevelMap = (by._level == null ? null : by._level.map);
                        var slopeX: Int = by.cx;
                        var slopeY: Int = by.cy;
                        flag2 = slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0;
                    } else {
                        flag2 = false;
                    }
                } else {
                    flag2 = true;
                }
            } else {
                flag2 = false;
            }
        } else {
            flag2 = false;
        }
        var levelMap: LevelMap;
        if (flag2 && by.cy == this.cy) {
            if (this._level == null) {
                levelMap = null;
            } else {
                levelMap = this._level.map;
            }
            var cx3: Int = this.cx;
            var cy2: Int = this.cy;
            if (!(levelMap.hasColl(cx3, cy2))) {
                var flag3: Bool = false;
                var n: Null<Int> = null;
                var by2: Entity = by;
                var hasColl: Bool;
                if (Std.is(this, en.inter.Door) || Std.is(this, en.active.EtheralDoorSocle)) {
                    var levelMap2: LevelMap;
                    if (by._level == null) {
                        levelMap2 = null;
                    } else {
                        levelMap2 = by._level.map;
                    }
                    var cx4: Int;
                    cx4 = this.cx;
                    var cy3: Int;
                    cy3 = this.cy;
                    hasColl = levelMap2.hasColl(cx4, cy3);
                } else {
                    hasColl = false;
                }
                if (hasColl) {
                    if (!by.sightCheckCase(this.cx - 1, this.cy, (null : Null<Int>))) {
                        return by.sightCheckCase(this.cx + 1, this.cy, (null : Null<Int>));
                    }
                    return true;
                }
                var byCx: Int = Std.int((by.cx + by.xr) * 24.0 / 24.0);
                var byCenterCy: Int = Std.int(((by.cy + by.yr) * 24.0 - by.hei * 0.5) / 24.0);
                var cx: Int = Std.int((this.cx + this.xr) * 24.0 / 24.0);
                var centerCy: Int = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
                if (n != null) {
                    var n6: Int = byCx;
                    var n7: Int = byCenterCy;
                    var n8: Int = cx;
                    var n9: Int = centerCy;
                    var levelMap3: LevelMap;
                    if (by._level == null) {
                        levelMap3 = null;
                    } else {
                        levelMap3 = by._level.map;
                    }
                    var levelMap4: LevelMap;
                    var flag4: Bool;
                    if (!(byCx >= 0 && byCx < levelMap3.wid && byCenterCy >= 0 && byCenterCy < levelMap3.hei) || levelMap3.hasColl(byCx, byCenterCy) && levelMap3.collisions[byCx + byCenterCy * levelMap3.wid] & 4 == 0) {
                        if (flag3) {
                            if (by._level == null) {
                                levelMap4 = null;
                            } else {
                                levelMap4 = by._level.map;
                            }
                            if (byCx >= 0 && byCx < levelMap4.wid && byCenterCy >= 0 && byCenterCy < levelMap4.hei) {
                                if (levelMap4.collisions[byCx + byCenterCy * levelMap4.wid] & 8 != 0) {
                                    if (levelMap4.hasColl(byCx, byCenterCy + 1)) {
                                        var rtIndex = byCenterCy - 1;
                                        flag4 = byCx >= 0 && byCx < levelMap4.wid && rtIndex >= 0 && rtIndex < levelMap4.hei && levelMap4.collisions[byCx + (rtIndex) * levelMap4.wid] & 512 != 0;
                                    } else {
                                        flag4 = true;
                                    }
                                } else {
                                    flag4 = false;
                                }
                            } else {
                                flag4 = false;
                            }
                        } else {
                            flag4 = false;
                        }
                    } else {
                        flag4 = true;
                    }
                    var flag5: Bool;
                    if (!flag4) {
                        var levelMap5: LevelMap;
                        if (by._level == null) {
                            levelMap5 = null;
                        } else {
                            levelMap5 = by._level.map;
                        }
                        var n10: Int;
                        n10 = cast(n, Int);
                        var cellIdx: Int;
                        cellIdx = byCx + byCenterCy * levelMap5.wid;
                        if (cellIdx >= levelMap5.fastSpots.length) {
                            flag5 = false;
                        } else {
                            var fastSpot: SpotFlags;
                            fastSpot = levelMap5.fastSpots[cellIdx];
                            if (fastSpot != null && (n10 > 31 ? fastSpot.high : fastSpot.low) & 1 << n10 != 0) { flag5 = true; } else { flag5 = false; }
                        }
                    } else {
                        flag5 = true;
                    }
                    var flag6: Bool;
                    if (flag5) {
                        var levelMap6: LevelMap;
                        if (by._level == null) {
                            levelMap6 = null;
                        } else {
                            levelMap6 = by._level.map;
                        }
                        var levelMap7: LevelMap;
                        var flag7: Bool;
                        if (!(cx >= 0 && cx < levelMap6.wid && centerCy >= 0 && centerCy < levelMap6.hei) || levelMap6.hasColl(cx, centerCy) && levelMap6.collisions[cx + centerCy * levelMap6.wid] & 4 == 0) {
                            if (flag3) {
                                if (by._level == null) {
                                    levelMap7 = null;
                                } else {
                                    levelMap7 = by._level.map;
                                }
                                if (cx >= 0 && cx < levelMap7.wid && centerCy >= 0 && centerCy < levelMap7.hei) {
                                    if (levelMap7.collisions[cx + centerCy * levelMap7.wid] & 8 != 0) {
                                        if (levelMap7.hasColl(cx, centerCy + 1)) {
                                            var rtIndex = centerCy - 1;
                                            flag7 = cx >= 0 && cx < levelMap7.wid && rtIndex >= 0 && rtIndex < levelMap7.hei && levelMap7.collisions[cx + (rtIndex) * levelMap7.wid] & 512 != 0;
                                        } else {
                                            flag7 = true;
                                        }
                                    } else {
                                        flag7 = false;
                                    }
                                } else {
                                    flag7 = false;
                                }
                            } else {
                                flag7 = false;
                            }
                        } else {
                            flag7 = true;
                        }
                        var flag8: Bool;
                        if (!flag7) {
                            var levelMap8: LevelMap;
                            if (by._level == null) {
                                levelMap8 = null;
                            } else {
                                levelMap8 = by._level.map;
                            }
                            var n12: Int;
                            n12 = cast(n, Int);
                            var cellIdx: Int;
                            cellIdx = cx + centerCy * levelMap8.wid;
                            if (cellIdx >= levelMap8.fastSpots.length) {
                                flag8 = false;
                            } else {
                                var fastSpot2: SpotFlags;
                                fastSpot2 = levelMap8.fastSpots[cellIdx];
                                if (fastSpot2 != null && (n12 > 31 ? fastSpot2.high : fastSpot2.low) & 1 << n12 != 0) { flag8 = true; } else { flag8 = false; }
                            }
                        } else {
                            flag8 = true;
                        }
                        flag6 = !flag8;
                    } else {
                        flag6 = true;
                    }
                    if (flag6) {
                        return false;
                    }
                    var diff: Int = centerCy - byCenterCy;
                    var diff2: Int = cx - byCx;
                    var absDiff: Int = (diff < 0 ? -diff : diff);
                    var absDiff2: Int = (diff2 < 0 ? -diff2 : diff2);
                    var flag9: Bool = absDiff > absDiff2;
                    if (flag9) {
                        n6 = byCenterCy;
                        n7 = byCx;
                        n8 = centerCy;
                        n9 = cx;
                    }
                    if (n8 < n6) {
                        var n18: Int;
                        n18 = n6;
                        n6 = n8;
                        n8 = n18;
                        var n19: Int;
                        n19 = n7;
                        n7 = n9;
                        n9 = n19;
                    }
                    var diff3: Int = n8 - n6;
                    var diff4: Int = n9 - n7;
                    var absDiff3: Int = (diff4 < 0 ? -diff4 : diff4);
                    var absDiff4: Int = Math.floor(absDiff3);
                    var n24: Int = Math.floor(diff3 / 2.0);
                    var n25: Int = n7;
                    var n26: Int = (n7 < n9 ? 1 : -1);
                    var result: Bool = true;
                    if (flag9) {
                        for (i in n6...(n8 + 1)) {
                            var levelMap9: LevelMap;
                            if (by2._level == null) {
                                levelMap9 = null;
                            } else {
                                levelMap9 = by2._level.map;
                            }
                            var levelMap10: LevelMap;
                            var flag10: Bool;
                            if (!(n25 >= 0 && n25 < levelMap9.wid && i >= 0 && i < levelMap9.hei) || (n25 >= 0 && n25 < levelMap9.wid && i >= 0 && i < levelMap9.hei ? levelMap9.collisions[n25 + i * levelMap9.wid] & 1 != 0 : true) && levelMap9.collisions[n25 + i * levelMap9.wid] & 4 == 0) {
                                if (flag3) {
                                    if (by2._level == null) {
                                        levelMap10 = null;
                                    } else {
                                        levelMap10 = by2._level.map;
                                    }
                                    if (n25 >= 0 && n25 < levelMap10.wid && i >= 0 && i < levelMap10.hei) {
                                        if (levelMap10.collisions[n25 + i * levelMap10.wid] & 8 != 0) {
                                            if (levelMap10.hasColl(n25, i + 1)) {
                                                var rtIndex = i - 1;
                                                flag10 = n25 >= 0 && n25 < levelMap10.wid && rtIndex >= 0 && rtIndex < levelMap10.hei && levelMap10.collisions[n25 + (rtIndex) * levelMap10.wid] & 512 != 0;
                                            } else {
                                                flag10 = true;
                                            }
                                        } else {
                                            flag10 = false;
                                        }
                                    } else {
                                        flag10 = false;
                                    }
                                } else {
                                    flag10 = false;
                                }
                            } else {
                                flag10 = true;
                            }
                            var flag11: Bool;
                            if (!flag10) {
                                var levelMap11: LevelMap;
                                if (by2._level == null) {
                                    levelMap11 = null;
                                } else {
                                    levelMap11 = by2._level.map;
                                }
                                var n27: Int;
                                n27 = cast(n, Int);
                                var cellIdx: Int;
                                cellIdx = n25 + i * levelMap11.wid;
                                if (cellIdx >= levelMap11.fastSpots.length) {
                                    flag11 = false;
                                } else {
                                    var fastSpot3: SpotFlags;
                                    fastSpot3 = levelMap11.fastSpots[cellIdx];
                                    if (fastSpot3 != null && (n27 > 31 ? fastSpot3.high : fastSpot3.low) & 1 << n27 != 0) { flag11 = true; } else { flag11 = false; }
                                }
                            } else {
                                flag11 = true;
                            }
                            if (!flag11) {
                                result = false;
                                break;
                            }
                            var diff: Int;
                            diff = n24 - absDiff4;
                            n24 = diff;
                            if (diff < 0) {
                                n25 += n26;
                                n24 += diff3;
                            }
                        }
                    } else {
                        for (i2 in n6...(n8 + 1)) {
                            var levelMap12: LevelMap;
                            if (by2._level == null) {
                                levelMap12 = null;
                            } else {
                                levelMap12 = by2._level.map;
                            }
                            var levelMap13: LevelMap;
                            var flag12: Bool;
                            if (!(i2 >= 0 && i2 < levelMap12.wid && n25 >= 0 && n25 < levelMap12.hei) || (i2 >= 0 && i2 < levelMap12.wid && n25 >= 0 && n25 < levelMap12.hei ? levelMap12.collisions[i2 + n25 * levelMap12.wid] & 1 != 0 : true) && levelMap12.collisions[i2 + n25 * levelMap12.wid] & 4 == 0) {
                                if (flag3) {
                                    if (by2._level == null) {
                                        levelMap13 = null;
                                    } else {
                                        levelMap13 = by2._level.map;
                                    }
                                    if (i2 >= 0 && i2 < levelMap13.wid && n25 >= 0 && n25 < levelMap13.hei) {
                                        if (levelMap13.collisions[i2 + n25 * levelMap13.wid] & 8 != 0) {
                                            if (levelMap13.hasColl(i2, n25 + 1)) {
                                                var rtIndex = n25 - 1;
                                                flag12 = i2 >= 0 && i2 < levelMap13.wid && rtIndex >= 0 && rtIndex < levelMap13.hei && levelMap13.collisions[i2 + (rtIndex) * levelMap13.wid] & 512 != 0;
                                            } else {
                                                flag12 = true;
                                            }
                                        } else {
                                            flag12 = false;
                                        }
                                    } else {
                                        flag12 = false;
                                    }
                                } else {
                                    flag12 = false;
                                }
                            } else {
                                flag12 = true;
                            }
                            var flag13: Bool;
                            if (!flag12) {
                                var levelMap14: LevelMap;
                                if (by2._level == null) {
                                    levelMap14 = null;
                                } else {
                                    levelMap14 = by2._level.map;
                                }
                                var n30: Int;
                                n30 = cast(n, Int);
                                var cellIdx: Int;
                                cellIdx = i2 + n25 * levelMap14.wid;
                                if (cellIdx >= levelMap14.fastSpots.length) {
                                    flag13 = false;
                                } else {
                                    var fastSpot4: SpotFlags;
                                    fastSpot4 = levelMap14.fastSpots[cellIdx];
                                    if (fastSpot4 != null && (n30 > 31 ? fastSpot4.high : fastSpot4.low) & 1 << n30 != 0) { flag13 = true; } else { flag13 = false; }
                                }
                            } else {
                                flag13 = true;
                            }
                            if (!flag13) {
                                result = false;
                                break;
                            }
                            var diff: Int;
                            diff = n24 - absDiff4;
                            n24 = diff;
                            if (diff < 0) {
                                n25 += n26;
                                n24 += diff3;
                            }
                        }
                    }
                    return result;
                }
                var n33: Int = byCx;
                var n34: Int = byCenterCy;
                var n35: Int = cx;
                var n36: Int = centerCy;
                var isPositionEmptyWithoutOneWay: ((Int, Int) -> Bool) = (flag3 ? by.isPositionEmptyWithoutOneWay : by.isPositionEmpty);
                var diff: Int;
                var absDiff4: Int;
                if (!(isPositionEmptyWithoutOneWay(byCx, byCenterCy) && isPositionEmptyWithoutOneWay(cx, centerCy))) {
                    return false;
                } else {
                    var diff2: Int = centerCy - byCenterCy;
                    diff = cx - byCx;
                    absDiff4 = (diff2 < 0 ? -diff2 : diff2);
                }
                var absDiff: Int = (diff < 0 ? -diff : diff);
                var flag14: Bool = absDiff4 > absDiff;
                if (flag14) {
                    n33 = byCenterCy;
                    n34 = byCx;
                    n35 = centerCy;
                    n36 = cx;
                }
                if (n35 < n33) {
                    var n41: Int = n33;
                    n33 = n35;
                    n35 = n41;
                    var n42: Int = n34;
                    n34 = n36;
                    n36 = n42;
                }
                var diff2: Int = n35 - n33;
                var diff3: Int = n36 - n34;
                var absDiff2: Int = (diff3 < 0 ? -diff3 : diff3);
                var absDiff3: Int = Math.floor(absDiff2);
                var n47: Int = Math.floor(diff2 / 2.0);
                var n48: Int = n34;
                var n49: Int = (n34 < n36 ? 1 : -1);
                var result2: Bool = true;
                if (flag14) {
                    for (i3 in n33...(n35 + 1)) {
                        if (!isPositionEmptyWithoutOneWay(n48, i3)) {
                            result2 = false;
                            break;
                        }
                        var diff: Int;
                        diff = n47 - absDiff3;
                        n47 = diff;
                        if (diff < 0) {
                            n48 += n49;
                            n47 += diff2;
                        }
                    }
                } else {
                    for (i4 in n33...(n35 + 1)) {
                        if (!isPositionEmptyWithoutOneWay(i4, n48)) {
                            result2 = false;
                            break;
                        }
                        var diff: Int;
                        diff = n47 - absDiff3;
                        n47 = diff;
                        if (diff < 0) {
                            n48 += n49;
                            n47 += diff2;
                        }
                    }
                }
                return result2;
            }
            return true;
        }
        return false;
    }

    public override function onActivate(by: en.Hero, lp: Bool): Void {
        super.onActivate(by, lp);
        this._level.fx.brokenGlass((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5);
        this._level.lAudio.playEvent(hxd.Res.sfx.inter.pick_scroll_breakglass, null, null, null);
        var cd2: tool.Cooldown = this.cd;
        cd2.setF("spout", 0.4 * this.cd.baseFps, false);
        var spr: HSprite = this.spr;
                spr.set(null, "steleCellBroken");
        this.spouting = true;
        HUD.ME.minimap.stopTracking(this);
        super.removeAllLights(false);
        if (this._level.slm != null) {
            for (entitiesByCla in (cast this._level.slm.lvl.entitiesByClass.get(45184) : Array<en.inter.Portal>)) {
                var roomAt: Room;
                if (entitiesByCla._level == null) {
                    roomAt = null;
                } else {
                    var levelMap: LevelMap = (entitiesByCla._level == null ? null : entitiesByCla._level.map);
                    roomAt = levelMap.getRoomAt(entitiesByCla.cx, entitiesByCla.cy);
                }
                if (roomAt.rType == "Entrance") {
                    entitiesByCla.close();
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
            var value: Float = (this.spr != null ? this.spr.x : (this.cx + this.xr) * 24.0);
            var cosVal: Float;
            cosVal = Math.cos(r);
            e.x = value + cosVal * 5.0;
            e.y = (this.spr != null ? this.spr.y : (this.cy + this.yr) * 24.0) - 33.599999999999994 - 16.799999999999997 * i / this.cellIcons.length;
            var scaleX: Float;
            scaleX = (0.3 + 0.3 * off) * (0.8 + 0.2 * Math.sin(r));
            e.scaleX = scaleX;
            e.scaleY = scaleX;
        }
        var glowsLength: Int = this.glows.length;
        for (i in 0...glowsLength) {
            e = this.glows[i];
            if (this.cells > 0) {
                var scaleX2: Float;
                scaleX2 = 0.7 + 0.2 * Math.sin(6.28 * i / this.glows.length + pr.Game.ME.ftime * 0.03);
                e.scaleX = scaleX2;
            } else {
                e.scaleX *= 0.96;
            }
        }
        if (this.cachedLights != null && this.cachedLights.length > 0) {
            var sinVal: Float = Math.sin(pr.Game.ME.ftime * 0.02);
            this.cachedLights[0].offY = 3.0 * sinVal;
            var cachedLight: tool.EntityLight = this.cachedLights[0];
            var decayStart: Float = 0.6 + 0.05 * Math.sin(pr.Game.ME.ftime * 0.06);
            cachedLight.invalidateDebug = true;
            cachedLight.l.shader.decayStart = decayStart;
        }
    }

    public override function fixedUpdate(): Void {
        var n: Int;
        var genericCell: en.loot.GenericCell;
        var e: en.loot.GenericCell;
        var heros: Array<en.Hero>;
        var h: en.Hero;
        var e2: { var e: HSprite; var off: Float; };
        var e1E: HSprite;
        super.fixedUpdate();
        if (!this.cd.has("spout") && this.spouting && this.cells > 0) {
            var cd2: tool.Cooldown = this.cd;
            cd2.setF("spout", 0.1 * this.cd.baseFps, false);
            var cells: Int = this.cells;
            var n2: Int = (this.cells >= 10 ? 3 : (this.cells >= 5 ? 2 : 1));
            if (cells < n2) {
                n = cells;
            } else {
                n = n2;
            }
            for (i in 0...n) {
                genericCell = new en.loot.GenericCell(this._level, this.cx, this.cy - 1, false, 0.8 + Math.random() * 0.19999999999999996, null);
                genericCell.init();
                e = genericCell;
                genericCell.dx = (0.2 + Math.random() * 0.39999999999999997) * (Std.random(2) * 2 - 1);
                genericCell.dy = -(0.6 + Math.random() * 0.6);
                genericCell.lockFor(0.2 + Math.random() * 0.09999999999999998);
                heros = (cast this._level.entitiesByClass.get(60929));
                if (heros.length > 0) {
                    h = heros[0];
                    e.allocateTo(h);
                }
                this.cells--;
            }
            this.pText.set_text(Lang.t.untranslated(this.cells > 0 ? this.cells : ""));
            while (this.cells < this.cellIcons.length) {
                e2 = this.cellIcons.splice(0, 1)[0];
                e1E = e2.e;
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
