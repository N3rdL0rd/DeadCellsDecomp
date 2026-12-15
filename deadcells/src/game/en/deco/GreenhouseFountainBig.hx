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
    public static var __clid: Int = hxbit.Serializer.registerClass(en.deco.GreenhouseFountainBig);

    public var waterfalls: Array<{ var cont: h2d.Object<Dynamic>; var hei: Float; var spec: HSprite; var speed: Float; var water: h2d.Bitmap; var wid: Float; var x: Float; var y: Float; }>;
    public var lines: Array<Array<Int>>;

    public function new(lvl: pr.Level, x: Int, y: Int) {
        this.lines = [[78, 209, 32], [58, 229, 120], [25, 262, 237]];
        super(lvl, x, y);
        super.setPosCase(x, y, 0.5, 0.0);
        this.hei = 336.0;
        this.radius = 144.0;
        this.waterfalls = ([] : Array<{ var cont: h2d.Object<Dynamic>; var hei: Float; var spec: HSprite; var speed: Float; var water: h2d.Bitmap; var wid: Float; var x: Float; var y: Float; }>);
        this.onScreenPadding = 480;
        var la: level.LevelAudio = this._level.lAudio;
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        la.addAmbientPoint((cast loader.loadCache("sfx/env/garden_fountain.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 0.4);
    }

    public override function initGfx(): Void {
        super.initGfx();
        var slib2: SpriteLib = this._level.slib;
        var var4: Int = Const.DP_ROOM_BACK_DECO;
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        super.initSprite(slib2, "fountainBig", 0.5, 1.0, var4, null, null, ImageExtender.toNormalMap((cast loader.loadCache("atlas/greenhouse_n.png", hxd.res.Image) : hxd.res.Image)));
        this.spr.blendMode = h2d.BlendMode.None;
        this._level.lDisp.applyLayerConf(this.spr, "MainBackProps");
        this.initWaterfall(78.0, 189.0, 32.0, 120.0, 20.0, 50.0);
        this.initWaterfall(58.0, 209.0, 120.0, 237.0, 60.0, 80.0);
    }

    public function initWaterfall(xmin: Float, xmax: Float, ymin: Float, ymax: Float, widmin: Float, widmax: Float): Void {
        var var99: Float;
        var var48: h2d.col.IPoint;
        var var175: Float;
        var var203: h2d.col.IPoint;
        var var59: LevelMap;
        var var354: h2d.col.IPoint;
        var tileWater: h2d.Tile = (cast hxd.Res.get_loader().loadCache("pipeFrontWater.png", hxd.res.Image) : hxd.res.Image).toTile().clone();
        var wid: Float = widmin + Math.random() * (widmax - widmin);
        var cont: h2d.Object<Dynamic> = new h2d.Object<Dynamic>(null);
        var var83: Float = xmin + Math.random() * (xmax - wid - xmin);
        var var87: Float = 3.0 + Math.random() * 2.0;
        var bitmap: h2d.Bitmap = new h2d.Bitmap(tileWater, cont);
        var var24: Null<Float> = 0.5;
        var var25: Null<Float> = 0.0;
        if (var25 == null) {
            var25 = 0.0;
        }
        if (var24 == null) {
            var24 = 0.0;
        }
        var hSprite: HSprite = new HSprite(Assets.fx, "flatWaterSpec", 0, null);
        if (null != null) {
            null.addChild(hSprite);
        }
        var pivot2: SpritePivot = hSprite.pivot;
        pivot2.centerFactorX = cast(var24, Float);
        pivot2.centerFactorY = cast(var25, Float);
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        if (null != null) {
            hSprite.smooth = null;
        }
        var w: { var cont: h2d.Object<Dynamic>; var hei: Float; var spec: HSprite; var speed: Float; var water: h2d.Bitmap; var wid: Float; var x: Float; var y: Float; } = { wid: wid, hei: ymax - ymin, x: var83, y: ymin, speed: var87, cont: cont, water: bitmap, spec: hSprite };
        if (this.spr != null) {
            var99 = this.spr.x;
        } else {
            var99 = (this.cx + this.xr) * 24.0;
        }
        var spr2: HSprite = this.spr;
        if (!spr2.destroyed && spr2.lib != null && spr2.groupName != null && spr2.frameData != null) {
            var frameData2: FrameData = spr2.frameData;
            spr2.rawTile.setPosition(frameData2.x, frameData2.y);
            spr2.rawTile.setSize(frameData2.wid, frameData2.hei);
            var realX2: Float = frameData2.realX;
            var realY2: Float = frameData2.realY;
            var realWid2: Float = frameData2.realWid;
            var realHei2: Float = frameData2.realHei;
            var48 = new h2d.col.IPoint();
            var pivot3: SpritePivot = spr2.pivot;
            if (!pivot3.isUndefined && !pivot3.usingFactor) {
                var48.x = -Std.int(spr2.pivot.coordX + realX2);
                var48.y = -Std.int(spr2.pivot.coordY + realY2);
            } else {
                if (!spr2.pivot.isUndefined && spr2.pivot.usingFactor) {
                    var48.x = -Std.int(realWid2 * spr2.pivot.centerFactorX + realX2);
                    var48.y = -Std.int(realHei2 * spr2.pivot.centerFactorY + realY2);
                }
            }
        } else {
            var rawTileWidth: Float = spr2.rawTile.width;
            var rawTileHeight: Float = spr2.rawTile.height;
            var48 = new h2d.col.IPoint();
            var pivot4: SpritePivot = spr2.pivot;
            if (!pivot4.isUndefined && !pivot4.usingFactor) {
                var48.x = -Std.int(spr2.pivot.coordX);
                var48.y = -Std.int(spr2.pivot.coordY);
            } else {
                if (!spr2.pivot.isUndefined && spr2.pivot.usingFactor) {
                    var48.x = -Std.int(rawTileWidth * spr2.pivot.centerFactorX);
                    var48.y = -Std.int(rawTileHeight * spr2.pivot.centerFactorY);
                }
            }
        }
        spr2.rawTile.dx = var48.x;
        spr2.rawTile.dy = var48.y;
        var baseX: Float = var99 - 0.5 * spr2.rawTile.width;
        if (this.spr != null) {
            var175 = this.spr.y;
        } else {
            var175 = (this.cy + this.yr) * 24.0;
        }
        var pivotCenterFactorY: Float = this.spr.pivot.centerFactorY;
        var spr3: HSprite = this.spr;
        if (!spr3.destroyed && spr3.lib != null && spr3.groupName != null && spr3.frameData != null) {
            var frameData3: FrameData = spr3.frameData;
            spr3.rawTile.setPosition(frameData3.x, frameData3.y);
            spr3.rawTile.setSize(frameData3.wid, frameData3.hei);
            var realX3: Float = frameData3.realX;
            var realY3: Float = frameData3.realY;
            var realWid4: Float = frameData3.realWid;
            var realHei4: Float = frameData3.realHei;
            var203 = new h2d.col.IPoint();
            var pivot5: SpritePivot = spr3.pivot;
            if (!pivot5.isUndefined && !pivot5.usingFactor) {
                var203.x = -Std.int(spr3.pivot.coordX + realX3);
                var203.y = -Std.int(spr3.pivot.coordY + realY3);
            } else {
                if (!spr3.pivot.isUndefined && spr3.pivot.usingFactor) {
                    var203.x = -Std.int(realWid4 * spr3.pivot.centerFactorX + realX3);
                    var203.y = -Std.int(realHei4 * spr3.pivot.centerFactorY + realY3);
                }
            }
        } else {
            var rawTileWidth2: Float = spr3.rawTile.width;
            var rawTileHeight2: Float = spr3.rawTile.height;
            var203 = new h2d.col.IPoint();
            var pivot6: SpritePivot = spr3.pivot;
            if (!pivot6.isUndefined && !pivot6.usingFactor) {
                var203.x = -Std.int(spr3.pivot.coordX);
                var203.y = -Std.int(spr3.pivot.coordY);
            } else {
                if (!spr3.pivot.isUndefined && spr3.pivot.usingFactor) {
                    var203.x = -Std.int(rawTileWidth2 * spr3.pivot.centerFactorX);
                    var203.y = -Std.int(rawTileHeight2 * spr3.pivot.centerFactorY);
                }
            }
        }
        spr3.rawTile.dx = var203.x;
        spr3.rawTile.dy = var203.y;
        var baseY: Float = var175 - pivotCenterFactorY * spr3.rawTile.height;
        if (this._level == null) {
            var59 = null;
        } else {
            var59 = this._level.map;
        }
        var color: Int = var59.biome.water;
        var posX: Float = baseX + w.x;
        var posY: Float = baseY + w.y;
        var wCont: h2d.Object<Dynamic> = w.cont;
        wCont.posChanged = true;
        wCont.x = posX;
        wCont.posChanged = true;
        wCont.y = posY;
        this._level.scroller.addChildAt(w.cont, Const.DP_ROOM_BACK_DECO);
        tileWater.setSize(tileWater.width, Math.ceil(w.hei));
        w.water.set_tileWrap(true);
        var wWater: h2d.Bitmap = w.water;
        wWater.posChanged = true;
        wWater.scaleX = w.wid / tileWater.width;
        var var281: Float = 0.5 + Math.random() * 0.19999999999999996;
        w.water.alpha = var281;
        var waterColor: h3d.Vector = w.water.color;
        var var284: pr.Level = this._level;
        var var289: Int = Std.int(255.0) << 24 | color;
        waterColor.x = (var289 >> 16 & 255) / 255.0;
        waterColor.y = (var289 >> 8 & 255) / 255.0;
        waterColor.z = (var289 & 255) / 255.0;
        waterColor.w = (var289 >>> 24) / 255.0;
        this._level.lDisp.applyLayerConf(w.water, "MainBackProps", true);
        w.spec.get_anim().play("flatWaterSpec", null, null).loop(null);
        w.spec.get_anim().genSpeed = 0.2;
        var wSpec2: HSprite = w.spec;
        wSpec2.posChanged = true;
        wSpec2.x = w.cont.x + w.wid / 2.0;
        wSpec2.posChanged = true;
        wSpec2.y = w.cont.y;
        var wSpec3: HSprite = w.spec;
        var var336: Float = w.wid * 1.1;
        var wSpec: HSprite = w.spec;
        if (!wSpec.destroyed && wSpec.lib != null && wSpec.groupName != null && wSpec.frameData != null) {
            var frameData4: FrameData = wSpec.frameData;
            wSpec.rawTile.setPosition(frameData4.x, frameData4.y);
            wSpec.rawTile.setSize(frameData4.wid, frameData4.hei);
            var realX4: Float = frameData4.realX;
            var realY4: Float = frameData4.realY;
            var realWid3: Float = frameData4.realWid;
            var realHei3: Float = frameData4.realHei;
            var354 = new h2d.col.IPoint();
            if (!wSpec.pivot.isUndefined && !wSpec.pivot.usingFactor) {
                var354.x = -Std.int(wSpec.pivot.coordX + realX4);
                var354.y = -Std.int(wSpec.pivot.coordY + realY4);
            } else {
                if (!wSpec.pivot.isUndefined && wSpec.pivot.usingFactor) {
                    var354.x = -Std.int(realWid3 * wSpec.pivot.centerFactorX + realX4);
                    var354.y = -Std.int(realHei3 * wSpec.pivot.centerFactorY + realY4);
                }
            }
        } else {
            var rawTileWidth3: Float = wSpec.rawTile.width;
            var rawTileHeight3: Float = wSpec.rawTile.height;
            var354 = new h2d.col.IPoint();
            if (!wSpec.pivot.isUndefined && !wSpec.pivot.usingFactor) {
                var354.x = -Std.int(wSpec.pivot.coordX);
                var354.y = -Std.int(wSpec.pivot.coordY);
            } else {
                if (!wSpec.pivot.isUndefined && wSpec.pivot.usingFactor) {
                    var354.x = -Std.int(rawTileWidth3 * wSpec.pivot.centerFactorX);
                    var354.y = -Std.int(rawTileHeight3 * wSpec.pivot.centerFactorY);
                }
            }
        }
        wSpec.rawTile.dx = var354.x;
        wSpec.rawTile.dy = var354.y;
        wSpec3.posChanged = true;
        wSpec3.scaleX = var336 / wSpec.rawTile.width;
        var specColor: h3d.Vector = w.spec.color;
        var var426: Null<Float> = 1.0;
        if (var426 == null) {
            var426 = 1.0;
        }
        var var434: Int = Std.int(cast(var426, Float) * 255.0) << 24 | color;
        specColor.x = (var434 >> 16 & 255) / 255.0;
        specColor.y = (var434 >> 8 & 255) / 255.0;
        specColor.z = (var434 & 255) / 255.0;
        specColor.w = (var434 >>> 24) / 255.0;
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
        var var2: Float;
        var var18: h2d.col.IPoint;
        var var132: Float;
        var var161: h2d.col.IPoint;
        var var34: pr.Game;
        var ftime2: Float;
        var var40: Bool;
        var cdInst: tool.Cooldown.CdInst;
        var widFx: Float;
        var nb: Int;
        var x: Float;
        super.postUpdate();
        if (this.spr != null) {
            var2 = this.spr.x;
        } else {
            var2 = (this.cx + this.xr) * 24.0;
        }
        var pivotCenterFactorX: Float = this.spr.pivot.centerFactorX;
        var spr2: HSprite = this.spr;
        if (!spr2.destroyed && spr2.lib != null && spr2.groupName != null && spr2.frameData != null) {
            var frameData2: FrameData = spr2.frameData;
            spr2.rawTile.setPosition(frameData2.x, frameData2.y);
            spr2.rawTile.setSize(frameData2.wid, frameData2.hei);
            var realX2: Float = frameData2.realX;
            var realY2: Float = frameData2.realY;
            var realWid2: Float = frameData2.realWid;
            var realHei2: Float = frameData2.realHei;
            var18 = new h2d.col.IPoint();
            if (!spr2.pivot.isUndefined && !spr2.pivot.usingFactor) {
                var18.x = -Std.int(spr2.pivot.coordX + realX2);
                var18.y = -Std.int(spr2.pivot.coordY + realY2);
            } else {
                if (!spr2.pivot.isUndefined && spr2.pivot.usingFactor) {
                    var18.x = -Std.int(realWid2 * spr2.pivot.centerFactorX + realX2);
                    var18.y = -Std.int(realHei2 * spr2.pivot.centerFactorY + realY2);
                }
            }
        } else {
            var rawTileWidth: Float = spr2.rawTile.width;
            var rawTileHeight: Float = spr2.rawTile.height;
            var18 = new h2d.col.IPoint();
            if (!spr2.pivot.isUndefined && !spr2.pivot.usingFactor) {
                var18.x = -Std.int(spr2.pivot.coordX);
                var18.y = -Std.int(spr2.pivot.coordY);
            } else {
                if (!spr2.pivot.isUndefined && spr2.pivot.usingFactor) {
                    var18.x = -Std.int(rawTileWidth * spr2.pivot.centerFactorX);
                    var18.y = -Std.int(rawTileHeight * spr2.pivot.centerFactorY);
                }
            }
        }
        spr2.rawTile.dx = var18.x;
        spr2.rawTile.dy = var18.y;
        var baseX: Float = var2 - pivotCenterFactorX * spr2.rawTile.width;
        if (this.spr != null) {
            var132 = this.spr.y;
        } else {
            var132 = (this.cy + this.yr) * 24.0;
        }
        var pivotCenterFactorY: Float = this.spr.pivot.centerFactorY;
        var spr3: HSprite = this.spr;
        if (!spr3.destroyed && spr3.lib != null && spr3.groupName != null && spr3.frameData != null) {
            var frameData3: FrameData = spr3.frameData;
            spr3.rawTile.setPosition(frameData3.x, frameData3.y);
            spr3.rawTile.setSize(frameData3.wid, frameData3.hei);
            var realX3: Float = frameData3.realX;
            var realY3: Float = frameData3.realY;
            var realWid3: Float = frameData3.realWid;
            var realHei3: Float = frameData3.realHei;
            var161 = new h2d.col.IPoint();
            if (!spr3.pivot.isUndefined && !spr3.pivot.usingFactor) {
                var161.x = -Std.int(spr3.pivot.coordX + realX3);
                var161.y = -Std.int(spr3.pivot.coordY + realY3);
            } else {
                if (!spr3.pivot.isUndefined && spr3.pivot.usingFactor) {
                    var161.x = -Std.int(realWid3 * spr3.pivot.centerFactorX + realX3);
                    var161.y = -Std.int(realHei3 * spr3.pivot.centerFactorY + realY3);
                }
            }
        } else {
            var rawTileWidth2: Float = spr3.rawTile.width;
            var rawTileHeight2: Float = spr3.rawTile.height;
            var161 = new h2d.col.IPoint();
            if (!spr3.pivot.isUndefined && !spr3.pivot.usingFactor) {
                var161.x = -Std.int(spr3.pivot.coordX);
                var161.y = -Std.int(spr3.pivot.coordY);
            } else {
                if (!spr3.pivot.isUndefined && spr3.pivot.usingFactor) {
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
            var34 = pr.Game.ME;
            ftime2 = var34.ftime;
            w.water.tile.setPosition(0, Std.int(var34.ftime * -w.speed));
        }
        var cd2: tool.Cooldown = this.cd;
        var var240: Float = 0.15 * this.cd.baseFps;
        if (cd2.fastCheck.exists(411041792)) {
            var40 = true;
        } else {
            var var247: Float = Math.ffloor(var240 * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(411041792);
            if (get2 == null || !(var247 < get2.frames) || !false) {
                if (var247 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        cd2.cdList.remove(get2);
                        get2.frames = 0.0;
                        cd2.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var247;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(411041792, var247);
                        cd2.fastCheck.set(411041792, cdInst);
                        cd2.cdList.push(cdInst);
                    }
                }
            }
            var40 = false;
        }
        if (!var40) {
            for (l in this.lines) {
                this._level.fx.waterFoutainSurface(baseX + l[0], baseX + l[1] - 20.0, baseY + l[2], true);
            }
            for (w in this.waterfalls) {
                widFx = 15.0;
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

    public override function getCLID(): Int {
        return en.deco.GreenhouseFountainBig.__clid;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.lines = [[78, 209, 32], [58, 229, 120], [25, 262, 237]];
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
    }
}
