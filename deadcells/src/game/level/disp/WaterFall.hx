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
        var tileWater: h2d.Tile = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("pipeFrontWater.png", hxd.res.Image); }) : hxd.res.Image).toTile().clone();
        this.color = this.lDisp.level.map.biome.water;
        tileWater.setSize(tileWater.width, Std.int(((ymax - ymin) * 24 : Int) / sY));
        this.water = new h2d.Bitmap(tileWater, null);
        this.water.set_tileWrap(true);
        if (alpha < 0.0) {
            var alpha2: Float = 0.1 + Math.random() * 0.1;
            this.water.alpha = alpha2;
        } else {
            this.water.alpha = alpha;
        }
        if (_scaleX > 0.0) {
            this.wid *= _scaleX;
        }
        var water2: h2d.Bitmap = this.water;
        water2.scaleX = this.wid / this.water.tile.width;
        var water3: h2d.Bitmap = this.water;
        water3.scaleY = sY;
        var waterColor: h3d.Vector = this.water.color;
        var n: Int = Std.int(255.0) << 24 | this.color;
        waterColor.x = (n >> 16 & 255) / 255.0;
        waterColor.y = (n >> 8 & 255) / 255.0;
        waterColor.z = (n & 255) / 255.0;
        waterColor.w = (n >>> 24) / 255.0;
        var water4: h2d.Bitmap = this.water;
        water4.x = this.x;
        var water5: h2d.Bitmap = this.water;
        water5.y = this.ymin;
        this.lDisp.level.scroller.addChildAt(this.water, waterTileLayer);
        this.speedWater = 5.0 + Math.random() * 5.0;
        this.speedDisp = 5.0 + Math.random() * 5.0;
        this.speedPara = 1.0 + Math.random() * 4.0;
        if (hasSound) {
            this.lDisp.level.lAudio.addAmbientSegment((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/env/oceanlap.wav", hxd.res.Sound); }) : hxd.res.Sound), true, this.x + this.wid * 0.5, 0.25, null, null);
        }
        this.displaceSb = _displaceSb;
        this.addSb = _addSb;
        this.set_visible(true);
        this.cullingBounds = new h2d.col.Bounds();
    }

    public function setColor(value: Int): Void {
        this.color = value;
        var waterColor: h3d.Vector = this.water.color;
        var n: Int = Std.int(255.0) << 24 | this.color;
        waterColor.x = (n >> 16 & 255) / 255.0;
        waterColor.y = (n >> 8 & 255) / 255.0;
        waterColor.z = (n & 255) / 255.0;
        waterColor.w = (n >>> 24) / 255.0;
    }

    public override function update(): Void {
        var levelViewport: Viewport = this.lDisp.level.viewport;
        var bounds: h2d.col.Bounds = this.water.getBounds(this.water.parent, this.cullingBounds);
        var flag: Bool;
        if (bounds == null) {
            flag = false;
        } else {
            var xMin: Float = bounds.xMin;
            var yMin: Float = bounds.yMin;
            if (!(levelViewport.x + (levelViewport.wid >> 1) + 10.0 < xMin) && !(xMin + (bounds.xMax - bounds.xMin) < levelViewport.x - (levelViewport.wid >> 1) - 10.0)) {
                flag = !(levelViewport.y + (levelViewport.hei >> 1) + 10.0 < yMin) && !(yMin + (bounds.yMax - bounds.yMin) < levelViewport.y - (levelViewport.hei >> 1) - 10.0);
            } else {
                flag = false;
            }
        }
        this.set_visible(flag);
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        var value: Float = this.cx * 24;
        var value2: Float = this.lDisp.level.viewport.x + this.lDisp.level.viewport.wid * 0.5 - this.cx * 24;
        this.x = value - value2 / this.speedPara;
        var water: h2d.Bitmap = this.water;
        water.x = this.x;
        this.water.tile.setPosition(0, Std.int(this.ftime * -this.speedWater));
        var vp: Viewport = this.lDisp.level.viewport;
        var flag: Bool;
        if (this.x >= vp.realX - vp.wid * 0.5 - 50.0 && vp.realX + vp.wid * 0.5 + 50.0 >= this.x && vp.realY - vp.hei * 0.5 - 50.0 < this.ymax && this.ymin < vp.realY + vp.hei * 0.5 + 50.0) {
            var cd2: Cooldown = this.cd;
            var value3: Float = 0.03 * this.cd.baseFps;
            var flag2: Bool;
            if (cd2.fastCheck.exists(239075328)) {
                flag2 = true;
            } else {
                cd2._setCd(239075328, value3, false, null);
                flag2 = false;
            }
            flag = !flag2;
        } else {
            flag = false;
        }
        if (flag) {
            var levelFx: Fx = this.lDisp.level.fx;
            var value4: Float = this.wid - 5.0;
            var value5: Float = 5.0 + Math.random() * (value4 - 5.0);
            var max2: Float = Math.max(vp.realY - vp.hei * 0.5, this.ymin);
            var min2: Float = Math.min(200.0, this.ymax);
            levelFx.waterfallDisp(this, value5, max2 + Math.random() * min2, this.displaceSb, this.ymax);
            var levelFx2: Fx = this.lDisp.level.fx;
            var value6: Float = this.wid - 5.0;
            var value7: Float = 5.0 + Math.random() * (value6 - 5.0);
            var max3: Float = Math.max(vp.realY - vp.hei * 0.5, this.ymin);
            var min3: Float = Math.min(200.0, this.ymax);
            levelFx2.waterfallDisp(this, value7, max3 + Math.random() * min3, this.displaceSb, this.ymax);
            var levelFx3: Fx = this.lDisp.level.fx;
            var value8: Float = this.wid - 5.0;
            var value9: Float = 5.0 + Math.random() * (value8 - 5.0);
            var max4: Float = Math.max(vp.realY - vp.hei * 0.5, this.ymin);
            var min4: Float = Math.min(200.0, this.ymax);
            levelFx3.waterfallDisp(this, value9, max4 + Math.random() * min4, this.displaceSb, this.ymax);
            var levelFx4: Fx = this.lDisp.level.fx;
            var waterfallWidth: Float = this.wid;
            var value10: Float = Math.random() * waterfallWidth;
            var max5: Float = Math.max(vp.realY - vp.hei * 0.5, this.ymin);
            var min5: Float = Math.min(100.0, this.ymax);
            levelFx4.waterfallLine(this, value10, max5 + (-50.0 + Math.random() * (min5 - (cast -50))), this.addSb, this.ymax);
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
