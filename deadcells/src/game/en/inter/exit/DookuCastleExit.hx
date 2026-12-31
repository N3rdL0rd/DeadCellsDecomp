// This file has been completely decompiled.
package en.inter.exit;

import cine.ExitLevelWalk;
import level.LevelMap;
import libs.heaps.slib.SpriteLib;
import libs.heaps.slib.HSpriteBE;
import libs.heaps.slib.HSpriteBatch;
import libs.heaps.slib.SpritePivot;

class DookuCastleExit extends en.inter.Exit {
    @:generated public static var __eclids: Array<Int> = [57465, 52268, 47977, 38538];

    public var tipOffX: Float = 0.0;
    public var tipOffY: Float = 0.0;

    public function new(lvl: pr.Level, x: Int, y: Int, destLevel: String) {
        super(lvl, x, y, destLevel, null, null);
        this.tipOffX = -12.0;
        this.tipOffY = -48.0;
        this.hei = 120.0;
    }

    public override function get_globalUiX(): Float {
        var value: Float = (this.spr != null ? this.spr.x : (this.cx + this.xr) * 24.0);
        return (value + this.tipOffX) * this._level.scroller.scaleX + this._level.scroller.x;
    }

    public override function get_globalUiY(): Float {
        var value: Float = (this.spr != null ? this.spr.y : (this.cy + this.yr) * 24.0);
        return (value + this.tipOffY) * this._level.scroller.scaleY + this._level.scroller.y;
    }

    public override function initGfx(): Void {
        super.initGfx();
        var layer: Int = Const.DP_ROOM_WALLS;
        if (Main.ME.options.backgroundDarkenerShow && Main.ME.options.backgroundDarkenerAlpha > 0.0) {
            layer = Const.DP_ROOM_BACK;
        }
        super.initSprite(this._level.slib, "exitBillboard", 0.5, cast 1, layer, true, 0.85, this._level.norm);
        this.spr.blendMode = h2d.BlendMode.None;
        var light: tool.EntityLight = super.createConfLight("Exit");
        if (this.destColor != null) {
            var destColor2: Int = cast(this.destColor, Int);
            light.invalidateDebug = true;
            light.l.setColor(destColor2);
            var assetsFx: SpriteLib = Assets.fx;
            var lDispSbAddProps: HSpriteBatch = this._level.lDisp.sbAddProps;
            var n: Null<Int> = 0;
            var centerFactorX: Null<Float> = (this.dir > 0 ? cast 1 : cast 0);
            var centerFactorY: Null<Float> = 1.0;
            if (centerFactorY == null) {
                centerFactorY = 0.0;
            }
            if (centerFactorX == null) {
                centerFactorX = 0.0;
            }
            if (n == null) {
                n = 0;
            }
            if (lDispSbAddProps.tile.isDisposed() && assetsFx.pages.length == 1) {
                lDispSbAddProps.tile.setTexture(assetsFx.pages[0].innerTex);
            }
            var gadd: HSpriteBE = new HSpriteBE(lDispSbAddProps, assetsFx, "exitGroundGlow", n);
            var gaddPivot: SpritePivot = gadd.pivot;
            gaddPivot.centerFactorX = cast(centerFactorX, Float);
            gaddPivot.centerFactorY = cast(centerFactorY, Float);
            gaddPivot.usingFactor = true;
            gaddPivot.isUndefined = false;
            gadd.updateTile();
            gadd.scaleX = this.dir;
            var px: Int = (this.dir > 0 ? this._level.map.viewportRect.xMax * 24 : this._level.map.viewportRect.xMin * 24);
            gadd.x = px;
            gadd.y = (this.cy + this.yr) * 24.0;
            var destColor3: Int = cast(this.destColor, Int);
            var ratio: Float = 1.0;
            var red: Float = (16777215 >>> 16 : UInt);
            var mixedRed: Float = red + (((destColor3 >>> 16 : UInt) : Float) - red) * ratio;
            gadd.r = Std.int((mixedRed > 0.0 ? mixedRed + 0.5 : (mixedRed < 0.0 ? mixedRed - 0.5 : 0.0))) / 255.0;
            var green: Float = (16777215 >>> 8 & 255 : UInt);
            var mixedGreen: Float = green + ((((destColor3 >>> 8 & 255 : UInt) : Float)) - green) * ratio;
            gadd.g = Std.int((mixedGreen > 0.0 ? mixedGreen + 0.5 : (mixedGreen < 0.0 ? mixedGreen - 0.5 : 0.0))) / 255.0;
            var blue: Float = (16777215 & 255 : UInt);
            var mixedBlue: Float = blue + ((((destColor3 & 255 : UInt) : Float)) - blue) * ratio;
            gadd.b = Std.int((mixedBlue > 0.0 ? mixedBlue + 0.5 : (mixedBlue < 0.0 ? mixedBlue - 0.5 : 0.0))) / 255.0;
            gadd.a = 1.0;
        }
    }

    public override function onApplyOptions(): Void {
        super.onApplyOptions();
        super.disposeGfx();
        this.initGfx();
    }

    public override function canBeActivated(by: en.Hero): Bool {
        var flag: Bool;
        if (by._level != null) {
            var levelMap: LevelMap = (by._level == null ? null : by._level.map);
            if (levelMap != null) {
                var levelMap2: LevelMap = (by._level == null ? null : by._level.map);
                var byCx: Int;
                byCx = by.cx;
                var belowByCy: Int;
                belowByCy = by.cy + 1;
                var levelMap3: LevelMap;
                var cx: Int;
                var cy: Int;
                if ((byCx >= 0 && byCx < levelMap2.wid && belowByCy >= 0 && belowByCy < levelMap2.hei ? levelMap2.collisions[byCx + belowByCy * levelMap2.wid] & 1 != 0 : true) && by.yr >= (by._level == null ? null : by._level.map).getGroundYr(by.cx, by.cy, by.xr, by.yr) && by.dy == 0.0) {
                    flag = true;
                } else {
                    if (!by.ignoreSlopes && Math.abs(by.dy) < 0.1) {
                        if (by._level == null) {
                            levelMap3 = null;
                        } else {
                            levelMap3 = by._level.map;
                        }
                        cx = by.cx;
                        cy = by.cy;
                        flag = cx >= 0 && cx < levelMap3.wid && cy >= 0 && cy < levelMap3.hei && levelMap3.collisions[cx + cy * levelMap3.wid] & 512 != 0;
                    } else {
                        flag = false;
                    }
                }
            } else {
                flag = false;
            }
        } else {
            flag = false;
        }
        if (flag) {
            return super.canBeActivated(by);
        }
        return false;
    }

    public override function startExitCinematic(hero: en.Hero): Void {
        new ExitLevelWalk(this._level.game, hero, this, this.destLevel);
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.exit.DookuCastleExit.__eclids;
    }
}
