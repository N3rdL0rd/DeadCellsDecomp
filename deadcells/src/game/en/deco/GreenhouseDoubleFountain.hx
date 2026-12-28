// This file has been completely decompiled.
package en.deco;

import level.LevelMap;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpritePivot;
class GreenhouseDoubleFountain extends en.Deco {
    public static var __eclids: Array<Int> = [1779, 56110, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.deco.GreenhouseDoubleFountain);

    public var waterfalls: Array<{ var cont: h2d.Object<Dynamic>; var hei: Float; var spec: HSprite; var speed: Float; var water: h2d.Bitmap; var wid: Float; var x: Float; var y: Float; }>;
    public var lines: Array<Array<Int>>;

    public function new(lvl: pr.Level, x: Int, y: Int) {
        this.lines = [[20, 189, 109]];
        super(lvl, x, y);
        super.setPosCase(x, y, 0.8, 1.0);
        this.hei = 144.0;
        this.radius = 60.0;
        this.waterfalls = ([] : Array<{ var cont: h2d.Object<Dynamic>; var hei: Float; var spec: HSprite; var speed: Float; var water: h2d.Bitmap; var wid: Float; var x: Float; var y: Float; }>);
        this.onScreenPadding = 480;
        var la: level.LevelAudio = this._level.lAudio;
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        la.addAmbientPoint((cast loader.loadCache("sfx/env/garden_fountain.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 0.6);
    }

    public override function initGfx(): Void {
        super.initGfx();
        var slib2: SpriteLib = this._level.slib;
        var var4: Int = Const.DP_ROOM_MAIN_BACK;
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        super.initSprite(slib2, "fountainSmall", 0.5, 1.0, var4, null, null, ImageExtender.toNormalMap((cast loader.loadCache("atlas/greenhouse_n.png", hxd.res.Image) : hxd.res.Image)));
        this.spr.blendMode = h2d.BlendMode.None;
        this._level.lDisp.applyLayerConf(this.spr, "MainProps");
        this.initWaterfall(38.0, 48.0, 76.0, 110.0, 3.0 + Math.random() * 2.0);
        this.initWaterfall(145.0, 155.0, 76.0, 110.0, 3.0 + Math.random() * 2.0);
    }

    public function initWaterfall(xmin: Float, xmax: Float, ymin: Float, ymax: Float, speed: Float): Void {
        var tileWater: h2d.Tile = (cast hxd.Res.get_loader().loadCache("pipeFrontWater.png", hxd.res.Image) : hxd.res.Image).toTile().clone();
        var wid: Float = xmax - xmin;
        var cont: h2d.Object<Dynamic> = new h2d.Object<Dynamic>(null);
        var bitmap: h2d.Bitmap = new h2d.Bitmap(tileWater, cont);
        var var19: Null<Float> = 0.5;
        var var20: Null<Float> = 0.0;
        if (var20 == null) {
            var20 = 0.0;
        }
        if (var19 == null) {
            var19 = 0.0;
        }
        var hSprite: libs.heaps.slib.HSprite = new libs.heaps.slib.HSprite(Assets.fx, "flatWaterSpec", 0, null);
        if (null != null) {
            null.addChild(hSprite);
        }
        var pivot2: libs.heaps.slib.SpritePivot = hSprite.pivot;
        pivot2.centerFactorX = cast(var19, Float);
        pivot2.centerFactorY = cast(var20, Float);
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        if (null != null) {
            hSprite.smooth = null;
        }
        var w: { var cont: h2d.Object<Dynamic>; var hei: Float; var spec: libs.heaps.slib.HSprite; var speed: Float; var water: h2d.Bitmap; var wid: Float; var x: Float; var y: Float; } = { wid: wid, hei: ymax - ymin, x: xmin, y: ymin, speed: speed, cont: cont, water: bitmap, spec: hSprite };
        var var87: Float;
        if (this.spr != null) {
            var87 = this.spr.x;
        } else {
            var87 = (this.cx + this.xr) * 24.0;
        }
        var pivotCenterFactorX: Float = this.spr.pivot.centerFactorX;
        var spr2: libs.heaps.slib.HSprite = this.spr;
        var var45: h2d.col.IPoint;
        if (!spr2.destroyed && spr2.lib != null && spr2.groupName != null && spr2.frameData != null) {
            var frameData2: libs.heaps.slib.FrameData = spr2.frameData;
            spr2.rawTile.setPosition(frameData2.x, frameData2.y);
            spr2.rawTile.setSize(frameData2.wid, frameData2.hei);
            var realX2: Float = frameData2.realX;
            var realY2: Float = frameData2.realY;
            var realWid2: Float = frameData2.realWid;
            var realHei2: Float = frameData2.realHei;
            var45 = new h2d.col.IPoint();
            var pivot3: libs.heaps.slib.SpritePivot = spr2.pivot;
            if (!pivot3.isUndefined && !pivot3.usingFactor) {
                var45.x = -Std.int(spr2.pivot.coordX + realX2);
                var45.y = -Std.int(spr2.pivot.coordY + realY2);
            } else {
                var pivot4: libs.heaps.slib.SpritePivot;
                pivot4 = spr2.pivot;
                if (!pivot4.isUndefined && pivot4.usingFactor) {
                    var45.x = -Std.int(realWid2 * spr2.pivot.centerFactorX + realX2);
                    var45.y = -Std.int(realHei2 * spr2.pivot.centerFactorY + realY2);
                }
            }
        } else {
            var rawTileWidth: Float = spr2.rawTile.width;
            var rawTileHeight: Float = spr2.rawTile.height;
            var45 = new h2d.col.IPoint();
            var pivot5: libs.heaps.slib.SpritePivot = spr2.pivot;
            if (!pivot5.isUndefined && !pivot5.usingFactor) {
                var45.x = -Std.int(spr2.pivot.coordX);
                var45.y = -Std.int(spr2.pivot.coordY);
            } else {
                var pivot6: libs.heaps.slib.SpritePivot;
                pivot6 = spr2.pivot;
                if (!pivot6.isUndefined && pivot6.usingFactor) {
                    var45.x = -Std.int(rawTileWidth * spr2.pivot.centerFactorX);
                    var45.y = -Std.int(rawTileHeight * spr2.pivot.centerFactorY);
                }
            }
        }
        spr2.rawTile.dx = var45.x;
        spr2.rawTile.dy = var45.y;
        var baseX: Float = var87 - pivotCenterFactorX * spr2.rawTile.width;
        var var163: Float;
        if (this.spr != null) {
            var163 = this.spr.y;
        } else {
            var163 = (this.cy + this.yr) * 24.0;
        }
        var pivotCenterFactorY: Float = this.spr.pivot.centerFactorY;
        var spr3: libs.heaps.slib.HSprite = this.spr;
        var var191: h2d.col.IPoint;
        if (!spr3.destroyed && spr3.lib != null && spr3.groupName != null && spr3.frameData != null) {
            var frameData3: libs.heaps.slib.FrameData = spr3.frameData;
            spr3.rawTile.setPosition(frameData3.x, frameData3.y);
            spr3.rawTile.setSize(frameData3.wid, frameData3.hei);
            var realX3: Float = frameData3.realX;
            var realY3: Float = frameData3.realY;
            var realWid4: Float = frameData3.realWid;
            var realHei4: Float = frameData3.realHei;
            var191 = new h2d.col.IPoint();
            var pivot7: libs.heaps.slib.SpritePivot = spr3.pivot;
            if (!pivot7.isUndefined && !pivot7.usingFactor) {
                var191.x = -Std.int(spr3.pivot.coordX + realX3);
                var191.y = -Std.int(spr3.pivot.coordY + realY3);
            } else {
                var pivot8: libs.heaps.slib.SpritePivot;
                pivot8 = spr3.pivot;
                if (!pivot8.isUndefined && pivot8.usingFactor) {
                    var191.x = -Std.int(realWid4 * spr3.pivot.centerFactorX + realX3);
                    var191.y = -Std.int(realHei4 * spr3.pivot.centerFactorY + realY3);
                }
            }
        } else {
            var rawTileWidth2: Float = spr3.rawTile.width;
            var rawTileHeight2: Float = spr3.rawTile.height;
            var191 = new h2d.col.IPoint();
            var pivot9: libs.heaps.slib.SpritePivot = spr3.pivot;
            if (!pivot9.isUndefined && !pivot9.usingFactor) {
                var191.x = -Std.int(spr3.pivot.coordX);
                var191.y = -Std.int(spr3.pivot.coordY);
            } else {
                var pivot10: libs.heaps.slib.SpritePivot;
                pivot10 = spr3.pivot;
                if (!pivot10.isUndefined && pivot10.usingFactor) {
                    var191.x = -Std.int(rawTileWidth2 * spr3.pivot.centerFactorX);
                    var191.y = -Std.int(rawTileHeight2 * spr3.pivot.centerFactorY);
                }
            }
        }
        spr3.rawTile.dx = var191.x;
        spr3.rawTile.dy = var191.y;
        var baseY: Float = var163 - pivotCenterFactorY * spr3.rawTile.height;
        var var56: level.LevelMap;
        if (this._level == null) {
            var56 = null;
        } else {
            var56 = this._level.map;
        }
        var color: Int = var56.biome.water;
        var posX: Float = baseX + w.x;
        var posY: Float = baseY + w.y;
        var wCont: h2d.Object<Dynamic> = w.cont;
        wCont.posChanged = true;
        wCont.x = posX;
        wCont.posChanged = true;
        wCont.y = posY;
        this._level.scroller.addChildAt(w.cont, Const.DP_ROOM_MAIN_BACK);
        tileWater.setSize(tileWater.width, Math.ceil(w.hei));
        w.water.set_tileWrap(true);
        var wWater: h2d.Bitmap = w.water;
        wWater.posChanged = true;
        wWater.scaleX = w.wid / tileWater.width;
        var var269: Float = 0.5 + Math.random() * 0.19999999999999996;
        w.water.alpha = var269;
        var waterColor: h3d.Vector = w.water.color;
        var var272: pr.Level = this._level;
        var var277: Int = Std.int(255.0) << 24 | color;
        waterColor.x = (var277 >> 16 & 255) / 255.0;
        waterColor.y = (var277 >> 8 & 255) / 255.0;
        waterColor.z = (var277 & 255) / 255.0;
        waterColor.w = (var277 >>> 24) / 255.0;
        this._level.lDisp.applyLayerConf(w.water, "MainProps", true);
        w.spec.get_anim().play("flatWaterSpec").loop(null);
        w.spec.get_anim().genSpeed = 0.2;
        var wSpec2: libs.heaps.slib.HSprite = w.spec;
        wSpec2.posChanged = true;
        wSpec2.x = w.cont.x + w.wid / 2.0;
        wSpec2.posChanged = true;
        wSpec2.y = w.cont.y;
        var wSpec3: libs.heaps.slib.HSprite = w.spec;
        var var324: Float = w.wid * 1.1;
        var wSpec: libs.heaps.slib.HSprite = w.spec;
        var var342: h2d.col.IPoint;
        if (!wSpec.destroyed && wSpec.lib != null && wSpec.groupName != null && wSpec.frameData != null) {
            var frameData4: libs.heaps.slib.FrameData = wSpec.frameData;
            wSpec.rawTile.setPosition(frameData4.x, frameData4.y);
            wSpec.rawTile.setSize(frameData4.wid, frameData4.hei);
            var realX4: Float = frameData4.realX;
            var realY4: Float = frameData4.realY;
            var realWid3: Float = frameData4.realWid;
            var realHei3: Float = frameData4.realHei;
            var342 = new h2d.col.IPoint();
            var pivot11: libs.heaps.slib.SpritePivot = wSpec.pivot;
            if (!pivot11.isUndefined && !pivot11.usingFactor) {
                var342.x = -Std.int(wSpec.pivot.coordX + realX4);
                var342.y = -Std.int(wSpec.pivot.coordY + realY4);
            } else {
                var pivot12: libs.heaps.slib.SpritePivot;
                pivot12 = wSpec.pivot;
                if (!pivot12.isUndefined && pivot12.usingFactor) {
                    var342.x = -Std.int(realWid3 * wSpec.pivot.centerFactorX + realX4);
                    var342.y = -Std.int(realHei3 * wSpec.pivot.centerFactorY + realY4);
                }
            }
        } else {
            var rawTileWidth3: Float = wSpec.rawTile.width;
            var rawTileHeight3: Float = wSpec.rawTile.height;
            var342 = new h2d.col.IPoint();
            var pivot13: libs.heaps.slib.SpritePivot = wSpec.pivot;
            if (!pivot13.isUndefined && !pivot13.usingFactor) {
                var342.x = -Std.int(wSpec.pivot.coordX);
                var342.y = -Std.int(wSpec.pivot.coordY);
            } else {
                var pivot14: libs.heaps.slib.SpritePivot;
                pivot14 = wSpec.pivot;
                if (!pivot14.isUndefined && pivot14.usingFactor) {
                    var342.x = -Std.int(rawTileWidth3 * wSpec.pivot.centerFactorX);
                    var342.y = -Std.int(rawTileHeight3 * wSpec.pivot.centerFactorY);
                }
            }
        }
        wSpec.rawTile.dx = var342.x;
        wSpec.rawTile.dy = var342.y;
        wSpec3.posChanged = true;
        wSpec3.scaleX = var324 / wSpec.rawTile.width;
        var specColor: h3d.Vector = w.spec.color;
        var var414: Null<Float> = 1.0;
        if (var414 == null) {
            var414 = 1.0;
        }
        var var422: Int = Std.int(cast(var414, Float) * 255.0) << 24 | color;
        specColor.x = (var422 >> 16 & 255) / 255.0;
        specColor.y = (var422 >> 8 & 255) / 255.0;
        specColor.z = (var422 & 255) / 255.0;
        specColor.w = (var422 >>> 24) / 255.0;
        this._level.scroller.addChildAt(w.spec, Const.DP_ROOM_MAIN_BACK);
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
        var var2: Float = (this.spr != null ? this.spr.x : (this.cx + this.xr) * 24.0);
        var pivotCenterFactorX: Float = this.spr.pivot.centerFactorX;
        var spr2: HSprite = this.spr;
        var var18: h2d.col.IPoint;
        if (!spr2.destroyed && spr2.lib != null && spr2.groupName != null && spr2.frameData != null) {
            var frameData2: FrameData = spr2.frameData;
            spr2.rawTile.setPosition(frameData2.x, frameData2.y);
            spr2.rawTile.setSize(frameData2.wid, frameData2.hei);
            var realX2: Float = frameData2.realX;
            var realY2: Float = frameData2.realY;
            var realWid2: Float = frameData2.realWid;
            var realHei2: Float = frameData2.realHei;
            var18 = new h2d.col.IPoint();
            var pivot1 = spr2.pivot;
            if (!pivot1.isUndefined && !pivot1.usingFactor) {
                var18.x = -Std.int(spr2.pivot.coordX + realX2);
                var18.y = -Std.int(spr2.pivot.coordY + realY2);
            } else {
                var pivot2 = spr2.pivot;
                if (!pivot2.isUndefined && pivot2.usingFactor) {
                    var18.x = -Std.int(realWid2 * spr2.pivot.centerFactorX + realX2);
                    var18.y = -Std.int(realHei2 * spr2.pivot.centerFactorY + realY2);
                }
            }
        } else {
            var rawTileWidth: Float = spr2.rawTile.width;
            var rawTileHeight: Float = spr2.rawTile.height;
            var18 = new h2d.col.IPoint();
            var pivot3 = spr2.pivot;
            if (!pivot3.isUndefined && !pivot3.usingFactor) {
                var18.x = -Std.int(spr2.pivot.coordX);
                var18.y = -Std.int(spr2.pivot.coordY);
            } else {
                var pivot4 = spr2.pivot;
                if (!pivot4.isUndefined && pivot4.usingFactor) {
                    var18.x = -Std.int(rawTileWidth * spr2.pivot.centerFactorX);
                    var18.y = -Std.int(rawTileHeight * spr2.pivot.centerFactorY);
                }
            }
        }
        spr2.rawTile.dx = var18.x;
        spr2.rawTile.dy = var18.y;
        var baseX: Float = var2 - pivotCenterFactorX * spr2.rawTile.width;
        var var132: Float = (this.spr != null ? this.spr.y : (this.cy + this.yr) * 24.0);
        var pivotCenterFactorY: Float = this.spr.pivot.centerFactorY;
        var spr3: HSprite = this.spr;
        var var161: h2d.col.IPoint;
        if (!spr3.destroyed && spr3.lib != null && spr3.groupName != null && spr3.frameData != null) {
            var frameData3: FrameData = spr3.frameData;
            spr3.rawTile.setPosition(frameData3.x, frameData3.y);
            spr3.rawTile.setSize(frameData3.wid, frameData3.hei);
            var realX3: Float = frameData3.realX;
            var realY3: Float = frameData3.realY;
            var realWid3: Float = frameData3.realWid;
            var realHei3: Float = frameData3.realHei;
            var161 = new h2d.col.IPoint();
            var pivot5 = spr3.pivot;
            if (!pivot5.isUndefined && !pivot5.usingFactor) {
                var161.x = -Std.int(spr3.pivot.coordX + realX3);
                var161.y = -Std.int(spr3.pivot.coordY + realY3);
            } else {
                var pivot6 = spr3.pivot;
                if (!pivot6.isUndefined && pivot6.usingFactor) {
                    var161.x = -Std.int(realWid3 * spr3.pivot.centerFactorX + realX3);
                    var161.y = -Std.int(realHei3 * spr3.pivot.centerFactorY + realY3);
                }
            }
        } else {
            var rawTileWidth2: Float = spr3.rawTile.width;
            var rawTileHeight2: Float = spr3.rawTile.height;
            var161 = new h2d.col.IPoint();
            var pivot7 = spr3.pivot;
            if (!pivot7.isUndefined && !pivot7.usingFactor) {
                var161.x = -Std.int(spr3.pivot.coordX);
                var161.y = -Std.int(spr3.pivot.coordY);
            } else {
                var pivot8 = spr3.pivot;
                if (!pivot8.isUndefined && pivot8.usingFactor) {
                    var161.x = -Std.int(rawTileWidth2 * spr3.pivot.centerFactorX);
                    var161.y = -Std.int(rawTileHeight2 * spr3.pivot.centerFactorY);
                }
            }
        }
        spr3.rawTile.dx = var161.x;
        spr3.rawTile.dy = var161.y;
        var baseY: Float = var132 - pivotCenterFactorY * spr3.rawTile.height;
        var w: { var cont: h2d.Object<Dynamic>; var hei: Float; var spec: HSprite; var speed: Float; var water: h2d.Bitmap; var wid: Float; var x: Float; var y: Float; } = null;
        for (w_it in this.waterfalls) {
            w = w_it;
            var var34: pr.Game;
            var34 = pr.Game.ME;
            var ftime2: Float;
            ftime2 = var34.ftime;
            w.water.tile.setPosition(0, Std.int(var34.ftime * -w.speed));
        }
        if (!this.cd._hasSetF(411041792, 0.15 * this.cd.baseFps, false)) {
            for (l in this.lines) {
                this._level.fx.waterFoutainSurface(baseX + l[0], baseX + l[1], baseY + l[2], true);
            }
            for (w in this.waterfalls) {
                var widFx: Float;
                widFx = 15.0;
                var nb: Int;
                nb = Math.ceil(w.wid / widFx);
                for (j in 0...nb) {
                    x = baseX + w.x + j * (w.wid / nb);
                    this._level.fx.waterSmallHit(x, baseY + w.y + w.hei + 1.0, true);
                }
            }
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.deco.GreenhouseDoubleFountain.__eclids;
    }

    public override function getCLID(): Int {
        return en.deco.GreenhouseDoubleFountain.__clid;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.lines = [[20, 189, 109]];
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
    }
}
