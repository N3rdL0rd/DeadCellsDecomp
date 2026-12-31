// This file has been completely decompiled.
package en.deco;

import level.LevelMap;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpritePivot;

class GreenhouseFountainBig extends en.Deco {
    public static var __eclids: Array<Int> = [37148, 56110, 38538];

    public var waterfalls: Array<{ var cont: h2d.Object; var hei: Float; var spec: HSprite; var speed: Float; var water: h2d.Bitmap; var wid: Float; var x: Float; var y: Float; }>;
    public var lines: Array<Array<Int>> = [[78, 209, 32], [58, 229, 120], [25, 262, 237]];

    public function new(lvl: pr.Level, x: Int, y: Int) {
        super(lvl, x, y);
        super.setPosCase(x, y, 0.5, 0.0);
        this.hei = 336.0;
        this.radius = 144.0;
        this.waterfalls = ([] : Array<{ var cont: h2d.Object; var hei: Float; var spec: HSprite; var speed: Float; var water: h2d.Bitmap; var wid: Float; var x: Float; var y: Float; }>);
        this.onScreenPadding = 480;
        var la: level.LevelAudio = this._level.lAudio;
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        la.addAmbientPoint((cast loader.loadCache("sfx/env/garden_fountain.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 0.4);
    }

    public override function initGfx(): Void {
        super.initGfx();
        var slib: SpriteLib = this._level.slib;
        var dpRoomBackDeco: Int = Const.DP_ROOM_BACK_DECO;
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        super.initSprite(slib, "fountainBig", 0.5, 1.0, dpRoomBackDeco, null, null, ImageExtender.toNormalMap((cast loader.loadCache("atlas/greenhouse_n.png", hxd.res.Image) : hxd.res.Image)));
        this.spr.blendMode = h2d.BlendMode.None;
        this._level.lDisp.applyLayerConf(this.spr, "MainBackProps");
        this.initWaterfall(78.0, 189.0, 32.0, 120.0, 20.0, 50.0);
        this.initWaterfall(58.0, 209.0, 120.0, 237.0, 60.0, 80.0);
    }

    public function initWaterfall(xmin: Float, xmax: Float, ymin: Float, ymax: Float, widmin: Float, widmax: Float): Void {
        var tileWater: h2d.Tile = (cast hxd.Res.get_loader().loadCache("pipeFrontWater.png", hxd.res.Image) : hxd.res.Image).toTile().clone();
        var wid: Float = widmin + Math.random() * (widmax - widmin);
        var cont: h2d.Object = new h2d.Object(null);
        var value: Float = xmin + Math.random() * (xmax - wid - xmin);
        var value2: Float = 3.0 + Math.random() * 2.0;
        var bitmap: h2d.Bitmap = new h2d.Bitmap(tileWater, cont);
        var centerFactorX: Null<Float> = 0.5;
        var centerFactorY: Null<Float> = 0.0;
        if (centerFactorY == null) {
            centerFactorY = 0.0;
        }
        if (centerFactorX == null) {
            centerFactorX = 0.0;
        }
        var hSprite: libs.heaps.slib.HSprite = new libs.heaps.slib.HSprite(Assets.fx, "flatWaterSpec", 0, null);
        if (null != null) {
            null.addChild(hSprite);
        }
        var pivot2: libs.heaps.slib.SpritePivot = hSprite.pivot;
        pivot2.centerFactorX = cast(centerFactorX, Float);
        pivot2.centerFactorY = cast(centerFactorY, Float);
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        if (null != null) {
            hSprite.smooth = null;
        }
        var w: { var cont: h2d.Object; var hei: Float; var spec: libs.heaps.slib.HSprite; var speed: Float; var water: h2d.Bitmap; var wid: Float; var x: Float; var y: Float; } = { wid: wid, hei: ymax - ymin, x: value, y: ymin, speed: value2, cont: cont, water: bitmap, spec: hSprite };
        var value3: Float;
        if (this.spr != null) {
            value3 = this.spr.x;
        } else {
            value3 = (this.cx + this.xr) * 24.0;
        }
        var spr2: libs.heaps.slib.HSprite = this.spr;
        var iPoint: h2d.col.IPoint;
        if (!spr2.destroyed && spr2.lib != null && spr2.groupName != null && spr2.frameData != null) {
            var frameData2: libs.heaps.slib.FrameData = spr2.frameData;
            spr2.rawTile.setPosition(frameData2.x, frameData2.y);
            spr2.rawTile.setSize(frameData2.wid, frameData2.hei);
            var realX2: Float = frameData2.realX;
            var realY2: Float = frameData2.realY;
            var realWid2: Float = frameData2.realWid;
            var realHei2: Float = frameData2.realHei;
            iPoint = new h2d.col.IPoint();
            var pivot3: libs.heaps.slib.SpritePivot = spr2.pivot;
            if (!pivot3.isUndefined && !pivot3.usingFactor) {
                iPoint.x = -Std.int(spr2.pivot.coordX + realX2);
                iPoint.y = -Std.int(spr2.pivot.coordY + realY2);
            } else {
                var pivot4: libs.heaps.slib.SpritePivot;
                pivot4 = spr2.pivot;
                if (!pivot4.isUndefined && pivot4.usingFactor) {
                    iPoint.x = -Std.int(realWid2 * spr2.pivot.centerFactorX + realX2);
                    iPoint.y = -Std.int(realHei2 * spr2.pivot.centerFactorY + realY2);
                }
            }
        } else {
            var rawTileWidth: Float = spr2.rawTile.width;
            var rawTileHeight: Float = spr2.rawTile.height;
            iPoint = new h2d.col.IPoint();
            var pivot5: libs.heaps.slib.SpritePivot = spr2.pivot;
            if (!pivot5.isUndefined && !pivot5.usingFactor) {
                iPoint.x = -Std.int(spr2.pivot.coordX);
                iPoint.y = -Std.int(spr2.pivot.coordY);
            } else {
                var pivot6: libs.heaps.slib.SpritePivot;
                pivot6 = spr2.pivot;
                if (!pivot6.isUndefined && pivot6.usingFactor) {
                    iPoint.x = -Std.int(rawTileWidth * spr2.pivot.centerFactorX);
                    iPoint.y = -Std.int(rawTileHeight * spr2.pivot.centerFactorY);
                }
            }
        }
        spr2.rawTile.dx = iPoint.x;
        spr2.rawTile.dy = iPoint.y;
        var baseX: Float = value3 - 0.5 * spr2.rawTile.width;
        var value4: Float;
        if (this.spr != null) {
            value4 = this.spr.y;
        } else {
            value4 = (this.cy + this.yr) * 24.0;
        }
        var pivotCenterFactorY: Float = this.spr.pivot.centerFactorY;
        var spr3: libs.heaps.slib.HSprite = this.spr;
        var iPoint2: h2d.col.IPoint;
        if (!spr3.destroyed && spr3.lib != null && spr3.groupName != null && spr3.frameData != null) {
            var frameData3: libs.heaps.slib.FrameData = spr3.frameData;
            spr3.rawTile.setPosition(frameData3.x, frameData3.y);
            spr3.rawTile.setSize(frameData3.wid, frameData3.hei);
            var realX3: Float = frameData3.realX;
            var realY3: Float = frameData3.realY;
            var realWid4: Float = frameData3.realWid;
            var realHei4: Float = frameData3.realHei;
            iPoint2 = new h2d.col.IPoint();
            var pivot7: libs.heaps.slib.SpritePivot = spr3.pivot;
            if (!pivot7.isUndefined && !pivot7.usingFactor) {
                iPoint2.x = -Std.int(spr3.pivot.coordX + realX3);
                iPoint2.y = -Std.int(spr3.pivot.coordY + realY3);
            } else {
                var pivot8: libs.heaps.slib.SpritePivot;
                pivot8 = spr3.pivot;
                if (!pivot8.isUndefined && pivot8.usingFactor) {
                    iPoint2.x = -Std.int(realWid4 * spr3.pivot.centerFactorX + realX3);
                    iPoint2.y = -Std.int(realHei4 * spr3.pivot.centerFactorY + realY3);
                }
            }
        } else {
            var rawTileWidth2: Float = spr3.rawTile.width;
            var rawTileHeight2: Float = spr3.rawTile.height;
            iPoint2 = new h2d.col.IPoint();
            var pivot9: libs.heaps.slib.SpritePivot = spr3.pivot;
            if (!pivot9.isUndefined && !pivot9.usingFactor) {
                iPoint2.x = -Std.int(spr3.pivot.coordX);
                iPoint2.y = -Std.int(spr3.pivot.coordY);
            } else {
                var pivot10: libs.heaps.slib.SpritePivot;
                pivot10 = spr3.pivot;
                if (!pivot10.isUndefined && pivot10.usingFactor) {
                    iPoint2.x = -Std.int(rawTileWidth2 * spr3.pivot.centerFactorX);
                    iPoint2.y = -Std.int(rawTileHeight2 * spr3.pivot.centerFactorY);
                }
            }
        }
        spr3.rawTile.dx = iPoint2.x;
        spr3.rawTile.dy = iPoint2.y;
        var baseY: Float = value4 - pivotCenterFactorY * spr3.rawTile.height;
        var levelMap: level.LevelMap;
        if (this._level == null) {
            levelMap = null;
        } else {
            levelMap = this._level.map;
        }
        var color: Int = levelMap.biome.water;
        var posX: Float = baseX + w.x;
        var posY: Float = baseY + w.y;
        var wCont: h2d.Object = w.cont;
        wCont.x = posX;
        wCont.y = posY;
        this._level.scroller.addChildAt(w.cont, Const.DP_ROOM_BACK_DECO);
        tileWater.setSize(tileWater.width, Math.ceil(w.hei));
        w.water.set_tileWrap(true);
        var wWater: h2d.Bitmap = w.water;
        wWater.scaleX = w.wid / tileWater.width;
        var alpha: Float = 0.5 + Math.random() * 0.19999999999999996;
        w.water.alpha = alpha;
        var waterColor: h3d.Vector = w.water.color;
        var level2: pr.Level = this._level;
        var n: Int = Std.int(255.0) << 24 | color;
        waterColor.x = (n >> 16 & 255) / 255.0;
        waterColor.y = (n >> 8 & 255) / 255.0;
        waterColor.z = (n & 255) / 255.0;
        waterColor.w = (n >>> 24) / 255.0;
        this._level.lDisp.applyLayerConf(w.water, "MainBackProps", true);
        w.spec.get_anim().play("flatWaterSpec").loop(null);
        w.spec.get_anim().genSpeed = 0.2;
        var wSpec2: libs.heaps.slib.HSprite = w.spec;
        wSpec2.x = w.cont.x + w.wid / 2.0;
        wSpec2.y = w.cont.y;
        var wSpec3: libs.heaps.slib.HSprite = w.spec;
        var value5: Float = w.wid * 1.1;
        var wSpec: libs.heaps.slib.HSprite = w.spec;
        var iPoint3: h2d.col.IPoint;
        if (!wSpec.destroyed && wSpec.lib != null && wSpec.groupName != null && wSpec.frameData != null) {
            var frameData4: libs.heaps.slib.FrameData = wSpec.frameData;
            wSpec.rawTile.setPosition(frameData4.x, frameData4.y);
            wSpec.rawTile.setSize(frameData4.wid, frameData4.hei);
            var realX4: Float = frameData4.realX;
            var realY4: Float = frameData4.realY;
            var realWid3: Float = frameData4.realWid;
            var realHei3: Float = frameData4.realHei;
            iPoint3 = new h2d.col.IPoint();
            var pivot11: libs.heaps.slib.SpritePivot = wSpec.pivot;
            if (!pivot11.isUndefined && !pivot11.usingFactor) {
                iPoint3.x = -Std.int(wSpec.pivot.coordX + realX4);
                iPoint3.y = -Std.int(wSpec.pivot.coordY + realY4);
            } else {
                var pivot12: libs.heaps.slib.SpritePivot;
                pivot12 = wSpec.pivot;
                if (!pivot12.isUndefined && pivot12.usingFactor) {
                    iPoint3.x = -Std.int(realWid3 * wSpec.pivot.centerFactorX + realX4);
                    iPoint3.y = -Std.int(realHei3 * wSpec.pivot.centerFactorY + realY4);
                }
            }
        } else {
            var rawTileWidth3: Float = wSpec.rawTile.width;
            var rawTileHeight3: Float = wSpec.rawTile.height;
            iPoint3 = new h2d.col.IPoint();
            var pivot13: libs.heaps.slib.SpritePivot = wSpec.pivot;
            if (!pivot13.isUndefined && !pivot13.usingFactor) {
                iPoint3.x = -Std.int(wSpec.pivot.coordX);
                iPoint3.y = -Std.int(wSpec.pivot.coordY);
            } else {
                var pivot14: libs.heaps.slib.SpritePivot;
                pivot14 = wSpec.pivot;
                if (!pivot14.isUndefined && pivot14.usingFactor) {
                    iPoint3.x = -Std.int(rawTileWidth3 * wSpec.pivot.centerFactorX);
                    iPoint3.y = -Std.int(rawTileHeight3 * wSpec.pivot.centerFactorY);
                }
            }
        }
        wSpec.rawTile.dx = iPoint3.x;
        wSpec.rawTile.dy = iPoint3.y;
        wSpec3.scaleX = value5 / wSpec.rawTile.width;
        var specColor: h3d.Vector = w.spec.color;
        var value6: Null<Float> = 1.0;
        if (value6 == null) {
            value6 = 1.0;
        }
        var n2: Int = Std.int(cast(value6, Float) * 255.0) << 24 | color;
        specColor.x = (n2 >> 16 & 255) / 255.0;
        specColor.y = (n2 >> 8 & 255) / 255.0;
        specColor.z = (n2 & 255) / 255.0;
        specColor.w = (n2 >>> 24) / 255.0;
        this._level.scroller.addChildAt(w.spec, Const.DP_ROOM_BACK_DECO);
        this.waterfalls.push(w);
    }

    public override function onOutOfGameChange(): Void {
        super.onOutOfGameChange();
        for (w in this.waterfalls) {
            if (w.spec != null) {
                w.spec.set_visible(!this.isOutOfGame && this.visible);
            }
            if (w.water != null) {
                w.water.set_visible(!this.isOutOfGame && this.visible);
            }
            if (w.cont != null) {
                w.cont.set_visible(!this.isOutOfGame && this.visible);
            }
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        var x: Float;
        var value: Float = (this.spr != null ? this.spr.x : (this.cx + this.xr) * 24.0);
        var pivotCenterFactorX: Float = this.spr.pivot.centerFactorX;
        var spr2: HSprite = this.spr;
        var iPoint: h2d.col.IPoint;
        if (!spr2.destroyed && spr2.lib != null && spr2.groupName != null && spr2.frameData != null) {
            var frameData2: FrameData = spr2.frameData;
            spr2.rawTile.setPosition(frameData2.x, frameData2.y);
            spr2.rawTile.setSize(frameData2.wid, frameData2.hei);
            var realX2: Float = frameData2.realX;
            var realY2: Float = frameData2.realY;
            var realWid2: Float = frameData2.realWid;
            var realHei2: Float = frameData2.realHei;
            iPoint = new h2d.col.IPoint();
            var pivot1 = spr2.pivot;
            if (!pivot1.isUndefined && !pivot1.usingFactor) {
                iPoint.x = -Std.int(spr2.pivot.coordX + realX2);
                iPoint.y = -Std.int(spr2.pivot.coordY + realY2);
            } else {
                var pivot2 = spr2.pivot;
                if (!pivot2.isUndefined && pivot2.usingFactor) {
                    iPoint.x = -Std.int(realWid2 * spr2.pivot.centerFactorX + realX2);
                    iPoint.y = -Std.int(realHei2 * spr2.pivot.centerFactorY + realY2);
                }
            }
        } else {
            var rawTileWidth: Float = spr2.rawTile.width;
            var rawTileHeight: Float = spr2.rawTile.height;
            iPoint = new h2d.col.IPoint();
            var pivot3 = spr2.pivot;
            if (!pivot3.isUndefined && !pivot3.usingFactor) {
                iPoint.x = -Std.int(spr2.pivot.coordX);
                iPoint.y = -Std.int(spr2.pivot.coordY);
            } else {
                var pivot4 = spr2.pivot;
                if (!pivot4.isUndefined && pivot4.usingFactor) {
                    iPoint.x = -Std.int(rawTileWidth * spr2.pivot.centerFactorX);
                    iPoint.y = -Std.int(rawTileHeight * spr2.pivot.centerFactorY);
                }
            }
        }
        spr2.rawTile.dx = iPoint.x;
        spr2.rawTile.dy = iPoint.y;
        var baseX: Float = value - pivotCenterFactorX * spr2.rawTile.width;
        var value2: Float = (this.spr != null ? this.spr.y : (this.cy + this.yr) * 24.0);
        var pivotCenterFactorY: Float = this.spr.pivot.centerFactorY;
        var spr3: HSprite = this.spr;
        var iPoint2: h2d.col.IPoint;
        if (!spr3.destroyed && spr3.lib != null && spr3.groupName != null && spr3.frameData != null) {
            var frameData3: FrameData = spr3.frameData;
            spr3.rawTile.setPosition(frameData3.x, frameData3.y);
            spr3.rawTile.setSize(frameData3.wid, frameData3.hei);
            var realX3: Float = frameData3.realX;
            var realY3: Float = frameData3.realY;
            var realWid3: Float = frameData3.realWid;
            var realHei3: Float = frameData3.realHei;
            iPoint2 = new h2d.col.IPoint();
            var pivot5 = spr3.pivot;
            if (!pivot5.isUndefined && !pivot5.usingFactor) {
                iPoint2.x = -Std.int(spr3.pivot.coordX + realX3);
                iPoint2.y = -Std.int(spr3.pivot.coordY + realY3);
            } else {
                var pivot6 = spr3.pivot;
                if (!pivot6.isUndefined && pivot6.usingFactor) {
                    iPoint2.x = -Std.int(realWid3 * spr3.pivot.centerFactorX + realX3);
                    iPoint2.y = -Std.int(realHei3 * spr3.pivot.centerFactorY + realY3);
                }
            }
        } else {
            var rawTileWidth2: Float = spr3.rawTile.width;
            var rawTileHeight2: Float = spr3.rawTile.height;
            iPoint2 = new h2d.col.IPoint();
            var pivot7 = spr3.pivot;
            if (!pivot7.isUndefined && !pivot7.usingFactor) {
                iPoint2.x = -Std.int(spr3.pivot.coordX);
                iPoint2.y = -Std.int(spr3.pivot.coordY);
            } else {
                var pivot8 = spr3.pivot;
                if (!pivot8.isUndefined && pivot8.usingFactor) {
                    iPoint2.x = -Std.int(rawTileWidth2 * spr3.pivot.centerFactorX);
                    iPoint2.y = -Std.int(rawTileHeight2 * spr3.pivot.centerFactorY);
                }
            }
        }
        spr3.rawTile.dx = iPoint2.x;
        spr3.rawTile.dy = iPoint2.y;
        var baseY: Float = value2 - pivotCenterFactorY * spr3.rawTile.height;
        var w: { var cont: h2d.Object; var hei: Float; var spec: HSprite; var speed: Float; var water: h2d.Bitmap; var wid: Float; var x: Float; var y: Float; } = null;
        for (w_it in this.waterfalls) {
            w = w_it;
            var me: pr.Game;
            me = pr.Game.ME;
            var ftime: Float;
            ftime = me.ftime;
            w.water.tile.setPosition(0, Std.int(me.ftime * -w.speed));
        }
        if (!this.cd._hasSetF(411041792, 0.15 * this.cd.baseFps, false)) {
            for (l in this.lines) {
                this._level.fx.waterFoutainSurface(baseX + l[0], baseX + l[1] - 20.0, baseY + l[2], true);
            }
            for (w in this.waterfalls) {
                var widFx: Float;
                widFx = 15.0;
                var nb: Int;
                nb = Math.ceil(w.wid / widFx);
                for (j in 0...nb) {
                    x = baseX + w.x + j * (w.wid / nb);
                    this._level.fx.waterSmallHit(x, baseY + w.y + w.hei, true);
                }
            }
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.deco.GreenhouseFountainBig.__eclids;
    }
}
