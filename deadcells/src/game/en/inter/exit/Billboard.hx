// This file has been completely decompiled.
package en.inter.exit;

import cine.ExitLevelWalk;
import level.LevelMap;
import libs.heaps.slib.SpriteLib;
import libs.heaps.slib.HSpriteBE;
import libs.heaps.slib.HSpriteBatch;
import libs.heaps.slib.SpritePivot;

class Billboard extends en.inter.Exit {
    @:generated public static var __eclids: Array<Int> = [44673, 52268, 47977, 38538];

    public var lanternA: HSpriteBE;
    public var lanternB: HSpriteBE;

    public function new(lvl: pr.Level, x: Int, y: Int, destLevel: String, orientation: Null<Int>) {
        super(lvl, x, y, destLevel, null, null);
        this.hei = 120.0;
        if (orientation != null) {
            var dir: Int = (cast(orientation, Int) >= 0 ? 1 : -1);
            if (this.onDirChange != null && this.dir != dir) {
                this.onDirChange(dir);
            }
            @:bypassAccessor this.dir = dir;
        }
    }

    public override function initGfx(): Void {
        super.initGfx();
        var layer: Int = Const.DP_ROOM_WALLS;
        if (Main.ME.options.backgroundDarkenerShow && Main.ME.options.backgroundDarkenerAlpha > 0.0) {
            layer = Const.DP_ROOM_BACK;
        }
        super.initSprite(this._level.slib, "exitBillboard", 0.5, cast 1, layer, true, 0.85, this._level.norm);
        this.spr.blendMode = h2d.BlendMode.None;
        this.addLanternFx();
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
            var mixedRed: Float = red + ((destColor3 >>> 16 : UInt) - red) * ratio;
            gadd.r = Std.int((mixedRed > 0.0 ? mixedRed + 0.5 : (mixedRed < 0.0 ? mixedRed - 0.5 : 0.0))) / 255.0;
            var green: Float = ((16777215 >>> 8 & 255) : UInt);
            var mixedGreen: Float = green + ((destColor3 >>> 8 & 255 : UInt) - green) * ratio;
            gadd.g = Std.int((mixedGreen > 0.0 ? mixedGreen + 0.5 : (mixedGreen < 0.0 ? mixedGreen - 0.5 : 0.0))) / 255.0;
            var blue: Float = ((16777215 & 255) : UInt);
            var mixedBlue: Float = blue + ((destColor3 & 255 : UInt) - blue) * ratio;
            gadd.b = Std.int((mixedBlue > 0.0 ? mixedBlue + 0.5 : (mixedBlue < 0.0 ? mixedBlue - 0.5 : 0.0))) / 255.0;
            gadd.a = 1.0;
        }
    }

    public function addLanternFx(): Void {
        var assetsFx: SpriteLib = Assets.fx;
        var lDispSbAddProps: HSpriteBatch = this._level.lDisp.sbAddProps;
        var n: Null<Int> = 0;
        var centerFactorX: Null<Float> = 0.5;
        var centerFactorY: Null<Float> = 0.5;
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
        var hSpriteBE: HSpriteBE = new HSpriteBE(lDispSbAddProps, assetsFx, "lanternFxA", n);
        var pivot2: SpritePivot = hSpriteBE.pivot;
        pivot2.centerFactorX = cast(centerFactorX, Float);
        pivot2.centerFactorY = cast(centerFactorY, Float);
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        hSpriteBE.updateTile();
        this.lanternA = hSpriteBE;
        this.lanternA.a = 0.5;
        var assetsFx2: SpriteLib = Assets.fx;
        var lDispSbAddProps2: HSpriteBatch = this._level.lDisp.sbAddProps;
        var n2: Null<Int> = 0;
        var centerFactorX2: Null<Float> = 0.5;
        var centerFactorY2: Null<Float> = 0.5;
        if (centerFactorY2 == null) {
            centerFactorY2 = 0.0;
        }
        if (centerFactorX2 == null) {
            centerFactorX2 = 0.0;
        }
        if (n2 == null) {
            n2 = 0;
        }
        if (lDispSbAddProps2.tile.isDisposed() && assetsFx2.pages.length == 1) {
            lDispSbAddProps2.tile.setTexture(assetsFx2.pages[0].innerTex);
        }
        var hSpriteBE2: HSpriteBE = new HSpriteBE(lDispSbAddProps2, assetsFx2, "lanternFxB", n2);
        var pivot3: SpritePivot = hSpriteBE2.pivot;
        pivot3.centerFactorX = cast(centerFactorX2, Float);
        pivot3.centerFactorY = cast(centerFactorY2, Float);
        pivot3.usingFactor = true;
        pivot3.isUndefined = false;
        hSpriteBE2.updateTile();
        this.lanternB = hSpriteBE2;
        this.lanternB.a = 0.5;
    }

    public override function onApplyOptions(): Void {
        super.onApplyOptions();
        this.disposeGfx();
        this.initGfx();
    }

    public override function disposeGfx(): Void {
        super.disposeGfx();
        if (this.lanternA != null) {
            this.lanternA.remove();
            this.lanternA = null;
        }
        if (this.lanternB != null) {
            this.lanternB.remove();
            this.lanternB = null;
        }
    }

    public override function onOutOfGameChange(): Void {
        super.onOutOfGameChange();
        if (this.lanternA != null) {
            this.lanternA.visible = !this.isOutOfGame && this.visible;
        }
        if (this.lanternB != null) {
            this.lanternB.visible = !this.isOutOfGame && this.visible;
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        if (this.lanternA != null && this.lanternB != null) {
            var px: Float = this.spr.x + 49.0;
            var py: Float = this.spr.y - 72.0;
            var lanternA2: HSpriteBE = this.lanternA;
            lanternA2.x = px;
            lanternA2.y = py;
            var glow = this.lanternA;
            glow.a = 0.25 + Math.cos(pr.Game.ME.ftime * 0.005) * 0.2;
            var lanternB2: HSpriteBE = this.lanternB;
            lanternB2.x = px;
            lanternB2.y = py;
            var halo = this.lanternB;
            halo.a = 0.2 + this.lanternA.a * 0.12 + Math.random() * 0.15;
        }
    }

    public override function dispose(): Void {
        super.dispose();
        if (this.lanternA != null) {
            this.lanternA.remove();
            this.lanternA = null;
        }
        if (this.lanternB != null) {
            this.lanternB.remove();
            this.lanternB = null;
        }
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
        return en.inter.exit.Billboard.__eclids;
    }
}
