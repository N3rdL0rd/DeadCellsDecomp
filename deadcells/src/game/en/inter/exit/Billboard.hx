// This file has been completely decompiled.
package en.inter.exit;

import cine.ExitLevelWalk;
import level.LevelMap;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSpriteBE;
import libs.heaps.slib.HSpriteBatch;
import libs.heaps.slib.SpritePivot;

class Billboard extends en.inter.Exit {
    public static var __clid: Int = hxbit.Serializer.registerClass(en.inter.exit.Billboard);
    public static var __eclids: Array<Int> = [44673, 52268, 47977, 38538];

    public var lanternA: HSpriteBE;
    public var lanternB: HSpriteBE;

    public function new(lvl: pr.Level, x: Int, y: Int, destLevel: String, orientation: Null<Int>) {
        super(lvl, x, y, destLevel, null, null);
        this.hei = 120.0;
        if (orientation != null) {
            var var13: Int = (cast(orientation, Int) >= 0 ? 1 : -1);
            if (this.onDirChange != null && this.dir != var13) {
                this.onDirChange(var13);
            }
            this.dir = var13;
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

    public function addLanternFx(): Void {
        var assetsFx: SpriteLib = Assets.fx;
        var lDispSbAddProps: HSpriteBatch = this._level.lDisp.sbAddProps;
        var var8: Null<Int> = 0;
        var var10: Null<Float> = 0.5;
        var var11: Null<Float> = 0.5;
        if (var11 == null) {
            var11 = 0.0;
        }
        if (var10 == null) {
            var10 = 0.0;
        }
        if (var8 == null) {
            var8 = 0;
        }
        if (lDispSbAddProps.tile.isDisposed() && assetsFx.pages.length == 1) {
            lDispSbAddProps.tile.setTexture(assetsFx.pages[0].innerTex);
        }
        var hSpriteBE: HSpriteBE = new HSpriteBE(lDispSbAddProps, assetsFx, "lanternFxA", var8);
        var pivot2: SpritePivot = hSpriteBE.pivot;
        pivot2.centerFactorX = cast(var10, Float);
        pivot2.centerFactorY = cast(var11, Float);
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        hSpriteBE.updateTile();
        this.lanternA = hSpriteBE;
        this.lanternA.a = 0.5;
        var assetsFx2: SpriteLib = Assets.fx;
        var lDispSbAddProps2: HSpriteBatch = this._level.lDisp.sbAddProps;
        var var54: Null<Int> = 0;
        var var56: Null<Float> = 0.5;
        var var29: Null<Float> = 0.5;
        if (var29 == null) {
            var29 = 0.0;
        }
        if (var56 == null) {
            var56 = 0.0;
        }
        if (var54 == null) {
            var54 = 0;
        }
        if (lDispSbAddProps2.tile.isDisposed() && assetsFx2.pages.length == 1) {
            lDispSbAddProps2.tile.setTexture(assetsFx2.pages[0].innerTex);
        }
        var hSpriteBE2: HSpriteBE = new HSpriteBE(lDispSbAddProps2, assetsFx2, "lanternFxB", var54);
        var pivot3: SpritePivot = hSpriteBE2.pivot;
        pivot3.centerFactorX = cast(var56, Float);
        pivot3.centerFactorY = cast(var29, Float);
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
        return en.inter.exit.Billboard.__clid;
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.exit.Billboard.__eclids;
    }
}
