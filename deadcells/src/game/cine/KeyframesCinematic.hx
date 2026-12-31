// This file has been completely decompiled.
package cine;

import libs.Process;
import libs.heaps.HKeyFrames;
import libs.heaps.HParticle.ParticlePool;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.misc.Tweenie.TType;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;

class KeyframesCinematic extends GameCinematic {
    public var kfs: Array<h2d.KeyFrames>;
    public var cur: Int;
    public var repeatId: Int;
    public var shake: Float;
    public var zoom: Float;
    public var zoomWrapper: h2d.Object;
    public var zoomPt: { var xr: Float; var yr: Float; };
    public var bg: h2d.Graphics;
    public var mask: h2d.Graphics;
    public var fxSbAdd: h2d.SpriteBatch;
    public var fxSbNormal: h2d.SpriteBatch;
    public var fxPool: ParticlePool;

    public function new(path: String, seq: Array<String>) {
        this.zoom = 1.0;
        this.shake = 0.0;
        this.repeatId = -1;
        this.cur = -1;
        super();
        super.disableBars();
        this.root = new h2d.Layers(null);
        pr.Game.ME.root.addChildAt(this.root, Const.ROOT_DP_MENU);
        this.bg = new h2d.Graphics(this.root);
        this.zoomWrapper = new h2d.Object(this.root);
        this.zoomPt = { xr: 0.5, yr: 0.5 };
        this.kfs = ([] : Array<h2d.KeyFrames>);
        for (file in seq) {
            var load: hxd.res.Any;
            var kf: HKeyFrames;
            load = hxd.Res.load(path + file + ".kf.json");
            var entry: hxd.fs.FileEntry;
            entry = load.entry;
            var str: String;
            str = load.entry.getBytes().toString();
            var data: hxd.fmt.kframes.Data.KeyframesFile;
            data = (@:privateAccess (@:privateAccess new haxe.format.JsonParser(str)).doParse());
            kf = new HKeyFrames(data, path, this.zoomWrapper);
            kf.set_smooth(false);
            kf.onAnimEnd = this.next;
            kf.set_visible(false);
            kf.pause = true;
            this.kfs.push(kf);
        }
        var assetsFx: SpriteLib = Assets.fx;
        if (assetsFx.pages.length > 1) {
            throw "Cannot access tile when there is multiple pages";
        }
        this.fxSbAdd = new h2d.SpriteBatch(assetsFx.pages[0], this.root);
        this.fxSbAdd.blendMode = h2d.BlendMode.Add;
        this.fxSbAdd.hasRotationScale = true;
        this.fxSbAdd.smooth = false;
        var assetsFx2: SpriteLib = Assets.fx;
        if (assetsFx2.pages.length > 1) {
            throw "Cannot access tile when there is multiple pages";
        }
        this.fxSbNormal = new h2d.SpriteBatch(assetsFx2.pages[0], this.root);
        this.fxSbNormal.hasRotationScale = true;
        this.fxSbNormal.smooth = false;
        var assetsFx3: SpriteLib = Assets.fx;
        if (assetsFx3.pages.length > 1) {
            throw "Cannot access tile when there is multiple pages";
        }
        this.fxPool = new ParticlePool(assetsFx3.pages[0], 2048, 30);
        this.mask = new h2d.Graphics(this.root);
        this.onResize();
    }

    public override function onDispose(): Void {
        super.onDispose();
        Audio.ME.keyFrameCineMute = false;
        this.fxPool.dispose();
        this.fxPool = null;
    }

    public function next(): Void {
        this.setZoom(1.0);
        this.zoomPt.xr = 0.5;
        this.zoomPt.yr = 0.5;
        this.shake = 0.0;
        this.tw.terminate_(function(): Dynamic {
            return this.shake;
        }, function(_setV: Dynamic): Void {
            this.shake = cast(_setV, Float);
        }, false);
        this.cur++;
        if (this.repeatId >= 0) {
            this.cur = this.repeatId;
        }
        if (this.cur >= this.kfs.length) {
            this.onEnd();
            return;
        }
        for (i in 0...this.kfs.length) {
            var kf: h2d.KeyFrames;
            kf = this.kfs[i];
            kf.pause = this.cur != i || this.paused;
            kf.set_visible(this.cur == i);
        }
        if (this.repeatId >= 0) {
            this.kfs[this.cur].play();
        }
    }

    public function onEnd(): Void {
        Audio.ME.keyFrameCineMute = false;
    }

    public function setZoom(z: Float): Void {
        this.zoom = z;
        this.tw.terminate_(function(): Dynamic {
            return this.zoom;
        }, function(_setV: Dynamic): Void {
            this.zoom = cast(_setV, Float);
        }, false);
        this.onResize();
    }

    public function zoomTo(z: Float, sec: Float, tween: TType): Void {
        this.tw.create_(function(): Dynamic {
            return this.zoom;
        }, function(_setV: Dynamic): Void {
            this.zoom = cast(_setV, Float);
        }, null, z, tween, sec * 1000.0).onUpdate = this.onResize;
    }

    public override function onResize(): Void {
        super.onResize();
        var scale: Float = Main.ME.pixelScale / 3.0;
        var customStageWidth: Int = (Process.CUSTOM_STAGE_WIDTH > 0 ? Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width());
        var value: Float = (customStageWidth - 1920.0 * scale) * 0.5;
        var x: Int = Std.int(value);
        var customStageHeight: Int = (Process.CUSTOM_STAGE_HEIGHT > 0 ? Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height());
        var value2: Float = (customStageHeight - 1080.0 * scale) * 0.5;
        var y: Int = Std.int(value2);
        var xMax: Int = x + Std.int(scale * 1920.0);
        var yMax: Int = y + Std.int(scale * 1080.0);
        if (this.mask != null) {
            this.mask.clear();
            this.mask.beginFill(0, 1.0);
            if (x > 0) {
                var mask2: h2d.Graphics;
                mask2 = this.mask;
                mask2.drawRect(0.0, 0.0, x, ((Process.CUSTOM_STAGE_HEIGHT > 0 ? Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height()) : Int));
                var mask3: h2d.Graphics;
                mask3 = this.mask;
                mask3.drawRect(xMax, 0.0, (((Process.CUSTOM_STAGE_WIDTH > 0 ? Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width()) : Int) - xMax), ((Process.CUSTOM_STAGE_HEIGHT > 0 ? Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height()) : Int));
            }
            if (y > 0) {
                var mask4: h2d.Graphics;
                mask4 = this.mask;
                mask4.drawRect(0.0, 0.0, ((Process.CUSTOM_STAGE_WIDTH > 0 ? Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width()) : Int), y);
                var mask5: h2d.Graphics;
                mask5 = this.mask;
                mask5.drawRect(0.0, yMax, ((Process.CUSTOM_STAGE_WIDTH > 0 ? Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width()) : Int), (((Process.CUSTOM_STAGE_HEIGHT > 0 ? Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height()) : Int) - yMax));
            }
            this.mask.endFill();
        }
        if (this.bg != null) {
            this.bg.clear();
            this.bg.beginFill(0, cast 1);
            var bg2: h2d.Graphics = this.bg;
            bg2.drawRect(0.0, 0.0, ((Process.CUSTOM_STAGE_WIDTH > 0 ? Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width()) : Int), ((Process.CUSTOM_STAGE_HEIGHT > 0 ? Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height()) : Int));
        }
        if (this.zoomWrapper != null) {
            var zoomWrapper2: h2d.Object = this.zoomWrapper;
            var x2: Float = x + 1920.0 * scale * this.zoomPt.xr + Math.cos(this.ftime * 1.1) * this.shake * Main.ME.pixelScale;
            zoomWrapper2.x = x2;
            var zoomWrapper3: h2d.Object = this.zoomWrapper;
            var y2: Float = y + 1080.0 * scale * this.zoomPt.yr + Math.sin(0.5 + this.ftime * 0.9) * this.shake * Main.ME.pixelScale;
            zoomWrapper3.y = y2;
            var zoomWrapper4: h2d.Object = this.zoomWrapper;
            var scaleX: Float = this.zoom * scale;
            zoomWrapper4.scaleX = scaleX;
            zoomWrapper4.scaleY = scaleX;
        }
        if (this.kfs != null) {
            for (kf in this.kfs) {
                kf.x = -1920.0 * this.zoomPt.xr;
                kf.y = -1080.0 * this.zoomPt.yr;
            }
        }
        if (this.fxSbAdd != null) {
            var fxSbAdd: h2d.SpriteBatch = this.fxSbAdd;
            var pixelScale2: Float = Main.ME.pixelScale;
            fxSbAdd.scaleX = pixelScale2;
            fxSbAdd.scaleY = pixelScale2;
            var fxSbNormal: h2d.SpriteBatch = this.fxSbNormal;
            var pixelScale3: Float = Main.ME.pixelScale;
            fxSbNormal.scaleX = pixelScale3;
            fxSbNormal.scaleY = pixelScale3;
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        this.fxPool.update(this.tmod * 0.5, null);
        if (this.shake > 0.0) {
            this.onResize();
        }
    }
}
