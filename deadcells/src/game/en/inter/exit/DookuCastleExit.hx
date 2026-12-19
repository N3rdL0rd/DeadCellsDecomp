// This file has been completely decompiled.
package en.inter.exit;

import cine.ExitLevelWalk;
import level.LevelMap;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSpriteBE;
import libs.heaps.slib.HSpriteBatch;
import libs.heaps.slib.SpritePivot;

class DookuCastleExit extends en.inter.Exit {
    public static var __clid: Int = hxbit.Serializer.registerClass(en.inter.exit.DookuCastleExit);
    public static var __eclids: Array<Int> = [57465, 52268, 47977, 38538];

    public var tipOffX: Float;
    public var tipOffY: Float;

    public function new(lvl: pr.Level, x: Int, y: Int, destLevel: String) {
        this.tipOffY = 0.0;
        this.tipOffX = 0.0;
        super(lvl, x, y, destLevel, null, null);
        this.tipOffX = -12.0;
        this.tipOffY = -48.0;
        this.hei = 120.0;
    }

    public override function get_globalUiX(): Float {
        var var1: Float;
        if (this.spr != null) {
            var1 = this.spr.x;
        } else {
            var1 = (this.cx + this.xr) * 24.0;
        }
        return (var1 + this.tipOffX) * this._level.scroller.scaleX + this._level.scroller.x;
    }

    public override function get_globalUiY(): Float {
        var var1: Float;
        if (this.spr != null) {
            var1 = this.spr.y;
        } else {
            var1 = (this.cy + this.yr) * 24.0;
        }
        return (var1 + this.tipOffY) * this._level.scroller.scaleY + this._level.scroller.y;
    }

    public override function initGfx(): Void {
        super.initGfx();
        var layer: Int = Const.DP_ROOM_WALLS;
        if (Main.ME.options.backgroundDarkenerShow && Main.ME.options.backgroundDarkenerAlpha > 0.0) {
            layer = Const.DP_ROOM_BACK;
        }
        super.initSprite(this._level.slib, "exitBillboard", 0.5, cast 1, layer, true, 0.85, this._level.norm);
        this.spr.blendMode = h2d.BlendMode.None;
        var light_: tool.EntityLight = super.createConfLight("Exit");
        if (this.destColor != null) {
            var destColor2: Int = cast(this.destColor, Int);
            light_.invalidateDebug = true;
            light_.l.setColor(destColor2);
            var assetsFx: SpriteLib = Assets.fx;
            var lDispSbAddProps: HSpriteBatch = this._level.lDisp.sbAddProps;
            var var67: Null<Int> = 0;
            var var71: Null<Float>;
            if (this.dir > 0) {
                var71 = cast 1;
            } else {
                var71 = cast 0;
            }
            var var75: Null<Float> = 1.0;
            if (var75 == null) {
                var75 = 0.0;
            }
            if (var71 == null) {
                var71 = 0.0;
            }
            if (var67 == null) {
                var67 = 0;
            }
            if (lDispSbAddProps.tile.isDisposed() && assetsFx.pages.length == 1) {
                lDispSbAddProps.tile.setTexture(assetsFx.pages[0].innerTex);
            }
            var gadd: HSpriteBE = new HSpriteBE(lDispSbAddProps, assetsFx, "exitGroundGlow", var67);
            var gaddPivot: SpritePivot = gadd.pivot;
            gaddPivot.centerFactorX = cast(var71, Float);
            gaddPivot.centerFactorY = cast(var75, Float);
            gaddPivot.usingFactor = true;
            gaddPivot.isUndefined = false;
            gadd.updateTile();
            gadd.scaleX = this.dir;
            var px: Int;
            if (this.dir > 0) {
                px = this._level.map.viewportRect.xMax * 24;
            } else {
                px = this._level.map.viewportRect.xMin * 24;
            }
            gadd.x = px;
            gadd.y = (this.cy + this.yr) * 24.0;
            var destColor3: Int = cast(this.destColor, Int);
            var var117: Float = 16777215 >>> 16;
            var var42: Float = var117 + ((destColor3 >>> 16) - var117) * 1.0;
            gadd.r = Std.int((var42 > 0.0 ? var42 + 0.5 : (var42 < 0.0 ? var42 - 0.5 : 0.0))) / 255.0;
            var var135: Float = 16777215 >>> 8 & 255;
            var var142: Float = var135 + ((destColor3 >>> 8 & 255) - var135) * 1.0;
            gadd.g = Std.int((var142 > 0.0 ? var142 + 0.5 : (var142 < 0.0 ? var142 - 0.5 : 0.0))) / 255.0;
            var var154: Float = 16777215 & 255;
            var var159: Float = var154 + ((destColor3 & 255) - var154) * 1.0;
            gadd.b = Std.int((var159 > 0.0 ? var159 + 0.5 : (var159 < 0.0 ? var159 - 0.5 : 0.0))) / 255.0;
            gadd.a = 1.0;
        }
    }

    public override function onApplyOptions(): Void {
        super.onApplyOptions();
        super.disposeGfx();
        this.initGfx();
    }

    public override function canBeActivated(by: en.Hero): Bool {
        var var19: Bool;
        if (by._level != null) {
            var var3: LevelMap;
            if (by._level == null) {
                var3 = null;
            } else {
                var3 = by._level.map;
            }
            if (var3 != null) {
                var var25: LevelMap;
                if (by._level == null) {
                    var25 = null;
                } else {
                    var25 = by._level.map;
                }
                var byCx: Int;
                byCx = by.cx;
                var var27: Int;
                var27 = by.cy + 1;
                var var50: LevelMap;
                var var52: Int;
                var var53: Int;
                if (byCx < 0 || byCx >= var25.wid || var27 < 0 || var27 >= var25.hei || var25.collisions[byCx + var27 * var25.wid] & 1 != 0) {
                    var byYr: Float;
                    byYr = by.yr;
                    var var9: LevelMap;
                    if (by._level == null) {
                        var9 = null;
                    } else {
                        var9 = by._level.map;
                    }
                    var groundYr: Float;
                    groundYr = var9.getGroundYr(by.cx, by.cy, by.xr, by.yr);
                    if (byYr >= groundYr && by.dy == 0.0) {
                        var19 = true;
                    } else {
                        if (!by.ignoreSlopes && Math.abs(by.dy) < 0.1) {
                            if (by._level == null) {
                                var50 = null;
                            } else {
                                var50 = by._level.map;
                            }
                            var52 = by.cx;
                            var53 = by.cy;
                            var19 = var52 >= 0 && var52 < var50.wid && var53 >= 0 && var53 < var50.hei && var50.collisions[var52 + var53 * var50.wid] & 512 != 0;
                        } else {
                            var19 = false;
                        }
                    }
                } else {
                    if (!by.ignoreSlopes && Math.abs(by.dy) < 0.1) {
                        if (by._level == null) {
                            var50 = null;
                        } else {
                            var50 = by._level.map;
                        }
                        var52 = by.cx;
                        var53 = by.cy;
                        var19 = var52 >= 0 && var52 < var50.wid && var53 >= 0 && var53 < var50.hei && var50.collisions[var52 + var53 * var50.wid] & 512 != 0;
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
        if (var19) {
            return super.canBeActivated(by);
        }
        return false;
    }

    public override function startExitCinematic(hero: en.Hero): Void {
        new ExitLevelWalk(this._level.game, hero, this, this.destLevel);
    }

    public override function getCLID(): Int {
        return en.inter.exit.DookuCastleExit.__clid;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.tipOffX = 0.0;
        this.tipOffY = 0.0;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.exit.DookuCastleExit.__eclids;
    }
}
