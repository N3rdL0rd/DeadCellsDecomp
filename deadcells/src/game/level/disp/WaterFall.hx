// This file has been completely decompiled.
package level.disp;

import level.LevelDisp;
import libs.Process;
import libs.heaps.slib.HSpriteBatch;
import libs.Cooldown;
import Viewport;
import libs.Cooldown.CdInst;
class WaterFall extends Process {
    public var water: h2d.Bitmap;
    public var speedWater: Float;
    public var speedDisp: Float;
    public var cx: Int;
    public var lDisp: LevelDisp;
    public var x: Float;
    public var ymin: Float;
    public var ymax: Float;
    public var wid: Float;
    public var color: Int;
    public var visible: Bool;
    public var speedPara: Float;
    public var displaceSb: HSpriteBatch;
    public var addSb: HSpriteBatch;
    public var cullingBounds: h2d.col.Bounds;

    public function new(lDisp: LevelDisp, cx: Int, ymin: Int, ymax: Int, waterTileLayer: Int, _displaceSb: HSpriteBatch, _addSb: HSpriteBatch, hasSound: Bool = true, alpha: Float = -1.0, _scaleX: Float = -1.0) {
        super(lDisp);
        this.cx = cx;
        this.lDisp = lDisp;
        this.x = cx * 24;
        this.ymin = ymin * 24;
        this.wid = (1.5 + Math.random() * 1.5) * 24.0;
        this.ymax = ymax * 24;
        var sY: Int = 2;
        var tileWater: h2d.Tile = (cast hxd.Res.get_loader().loadCache("pipeFrontWater.png", hxd.res.Image) : hxd.res.Image).toTile().clone();
        this.color = this.lDisp.level.map.biome.water;
        tileWater.setSize(tileWater.width, Std.int(((ymax - ymin) * 24 : Int) / sY));
        this.water = new h2d.Bitmap(tileWater, null);
        this.water.set_tileWrap(true);
        if (alpha < 0.0) {
            var var70: Float = 0.1 + Math.random() * 0.1;
            this.water.alpha = var70;
        } else {
            this.water.alpha = alpha;
        }
        if (_scaleX > 0.0) {
            this.wid *= _scaleX;
        }
        var water2: h2d.Bitmap = this.water;
        water2.posChanged = true;
        water2.scaleX = this.wid / this.water.tile.width;
        var water3: h2d.Bitmap = this.water;
        water3.posChanged = true;
        water3.scaleY = sY;
        var waterColor: h3d.Vector = this.water.color;
        var var91: Int = Std.int(255.0) << 24 | this.color;
        waterColor.x = (var91 >> 16 & 255) / 255.0;
        waterColor.y = (var91 >> 8 & 255) / 255.0;
        waterColor.z = (var91 & 255) / 255.0;
        waterColor.w = (var91 >>> 24) / 255.0;
        var water4: h2d.Bitmap = this.water;
        water4.posChanged = true;
        water4.x = this.x;
        var water5: h2d.Bitmap = this.water;
        water5.posChanged = true;
        water5.y = this.ymin;
        this.lDisp.level.scroller.addChildAt(this.water, waterTileLayer);
        this.speedWater = 5.0 + Math.random() * 5.0;
        this.speedDisp = 5.0 + Math.random() * 5.0;
        this.speedPara = 1.0 + Math.random() * 4.0;
        if (hasSound) {
            this.lDisp.level.lAudio.addAmbientSegment((cast hxd.Res.get_loader().loadCache("sfx/env/oceanlap.wav", hxd.res.Sound) : hxd.res.Sound), true, this.x + this.wid * 0.5, 0.25, null, null);
        }
        this.displaceSb = _displaceSb;
        this.addSb = _addSb;
        this.set_visible(true);
        this.cullingBounds = new h2d.col.Bounds();
    }

    public function setColor(value: Int): Void {
        this.color = value;
        var waterColor: h3d.Vector = this.water.color;
        var var12: Int = Std.int(255.0) << 24 | this.color;
        waterColor.x = (var12 >> 16 & 255) / 255.0;
        waterColor.y = (var12 >> 8 & 255) / 255.0;
        waterColor.z = (var12 & 255) / 255.0;
        waterColor.w = (var12 >>> 24) / 255.0;
    }

    public override function update(): Void {
        var var9: Bool;
        var levelViewport: Viewport = this.lDisp.level.viewport;
        var bounds: h2d.col.Bounds = this.water.getBounds(this.water.parent, this.cullingBounds);
        if (bounds == null) {
            var9 = false;
        } else {
            var xMin2: Float = bounds.xMin;
            var yMin2: Float = bounds.yMin;
            if (!(levelViewport.x + (levelViewport.wid >> 1) + 10.0 < xMin2) && !(xMin2 + (bounds.xMax - bounds.xMin) < levelViewport.x - (levelViewport.wid >> 1) - 10.0)) {
                var9 = !(levelViewport.y + (levelViewport.hei >> 1) + 10.0 < yMin2) && !(yMin2 + (bounds.yMax - bounds.yMin) < levelViewport.y - (levelViewport.hei >> 1) - 10.0);
            } else {
                var9 = false;
            }
        }
        this.set_visible(var9);
    }

    public override function postUpdate(): Void {
        var var18: Bool;
        var var117: Float;
        var var20: CdInst;
        var var136: CdInst;
        var var148: Bool;
        super.postUpdate();
        var var2: Float = this.cx * 24;
        var var59: Float = this.lDisp.level.viewport.x + this.lDisp.level.viewport.wid * 0.5 - this.cx * 24;
        this.x = var2 - var59 / this.speedPara;
        var water2: h2d.Bitmap = this.water;
        water2.posChanged = true;
        water2.x = this.x;
        this.water.tile.setPosition(0, Std.int(this.ftime * -this.speedWater));
        var vp: Viewport = this.lDisp.level.viewport;
        if (this.x >= vp.realX - vp.wid * 0.5 - 50.0 && vp.realX + vp.wid * 0.5 + 50.0 >= this.x && vp.realY - vp.hei * 0.5 - 50.0 < this.ymax && this.ymin < vp.realY + vp.hei * 0.5 + 50.0) {
            var cd2: Cooldown = this.cd;
            var var110: Float = 0.03 * this.cd.baseFps;
            if (cd2.fastCheck.exists(239075328)) {
                var18 = true;
            } else {
                var117 = Math.ffloor(var110 * 1000.0) / 1000.0;
                var20 = cd2._getCdObject(239075328);
                if (var20 == null || !(var117 < var20.frames) || !false) {
                    if (var117 <= 0.0) {
                        if (var20 != null) {
                            cd2.cdList.remove(var20);
                            var20.frames = 0.0;
                            var20.cb = null;
                            cd2.fastCheck.remove(var20.k);
                        }
                    } else {
                        cd2.fastCheck.set(239075328, true);
                        if (var20 != null) {
                            var20.frames = var117;
                        } else {
                            cd2.cdList.push(new CdInst(239075328, var117));
                        }
                    }
                    if (null != null) {
                        if (var117 <= 0.0) {
                            (null : () -> Dynamic)();
                        } else {
                            var136 = cd2._getCdObject(239075328);
                            if (var136 == null) {
                                throw 'cannot bind onComplete(${239075328}): cooldown ${239075328} isn\'t running';
                            }
                            var136.cb = null;
                        }
                    }
                }
                var18 = false;
            }
            var148 = !var18;
        } else {
            var148 = false;
        }
        if (var148) {
            var levelFx: Fx = this.lDisp.level.fx;
            var var154: Float = this.wid - 5.0;
            var var159: Float = 5.0 + Math.random() * (var154 - 5.0);
            var max2: Float = Math.max(vp.realY - vp.hei * 0.5, this.ymin);
            var min2: Float = Math.min(200.0, this.ymax);
            levelFx.waterfallDisp(this, var159, max2 + Math.random() * min2, this.displaceSb, this.ymax);
            var levelFx2: Fx = this.lDisp.level.fx;
            var var177: Float = this.wid - 5.0;
            var var180: Float = 5.0 + Math.random() * (var177 - 5.0);
            var max3: Float = Math.max(vp.realY - vp.hei * 0.5, this.ymin);
            var min3: Float = Math.min(200.0, this.ymax);
            levelFx2.waterfallDisp(this, var180, max3 + Math.random() * min3, this.displaceSb, this.ymax);
            var levelFx3: Fx = this.lDisp.level.fx;
            var var200: Float = this.wid - 5.0;
            var var203: Float = 5.0 + Math.random() * (var200 - 5.0);
            var max4: Float = Math.max(vp.realY - vp.hei * 0.5, this.ymin);
            var min4: Float = Math.min(200.0, this.ymax);
            levelFx3.waterfallDisp(this, var203, max4 + Math.random() * min4, this.displaceSb, this.ymax);
            var levelFx4: Fx = this.lDisp.level.fx;
            var var224: Float = Math.random() * this.wid;
            var max5: Float = Math.max(vp.realY - vp.hei * 0.5, this.ymin);
            var min5: Float = Math.min(100.0, this.ymax);
            levelFx4.waterfallLine(this, var224, max5 + (-50.0 + Math.random() * (min5 - (cast -50))), this.addSb, this.ymax);
        }
    }

    public function set_visible(value: Bool): Bool {
        if (value != this.visible) {
            this.visible = value;
            this.onVisibleChanged();
        }
        return value;
    }

    public function onVisibleChanged(): Void {
        if (this.water != null) {
            this.water.set_visible(this.visible);
        }
        if (this.displaceSb != null) {
            this.displaceSb.set_visible(this.visible);
        }
        if (this.addSb != null) {
            this.addSb.set_visible(this.visible);
        }
    }
}
