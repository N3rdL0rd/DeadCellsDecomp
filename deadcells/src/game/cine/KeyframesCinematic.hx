// This file has been completely decompiled.
package cine;

import libs.Process;
import libs.heaps.HKeyFrames;
import libs.heaps.HParticle.ParticlePool;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.misc.TType;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;

class KeyframesCinematic extends GameCinematic {
    public var kfs: Array<h2d.KeyFrames>;
    public var cur: Int;
    public var repeatId: Int;
    public var shake: Float;
    public var zoom: Float;
    public var zoomWrapper: h2d.Object<Dynamic>;
    public var zoomPt: { var xr: Float; var yr: Float; };
    public var bg: h2d.Graphics;
    public var mask: h2d.Graphics;
    public var fxSbAdd: h2d.SpriteBatch;
    public var fxSbNormal: h2d.SpriteBatch;
    public var fxPool: ParticlePool;

    public function new(path: String, seq: Array<String>) {
        var load2: hxd.res.Any;
        var entry2: hxd.fs.FileEntry;
        var str: String;
        var data: { var animation_frame_count: Int; var animation_groups: Array<Dynamic>; var canvas_size: Array<Int>; var features: Array<Dynamic>; var formatVersion: String; var frame_rate: Float; var key: Int; var name: String; };
        var kf: HKeyFrames;
        this.zoom = 1.0;
        this.shake = 0.0;
        this.repeatId = -1;
        this.cur = -1;
        super();
        super.disableBars();
        this.root = new h2d.Layers(null);
        pr.Game.ME.root.addChildAt(this.root, Const.ROOT_DP_MENU);
        this.bg = new h2d.Graphics(this.root);
        this.zoomWrapper = new h2d.Object<Dynamic>(this.root);
        this.zoomPt = { xr: 0.5, yr: 0.5 };
        this.kfs = ([] : Array<h2d.KeyFrames>);
        for (file in seq) {
            load2 = hxd.Res.load(path + file + ".kf.json");
            entry2 = load2.entry;
            str = load2.entry.getBytes().toString();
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
        var var6: (Void -> Float);
        var var8: ((Float) -> Void);
        var kf: h2d.KeyFrames;
        this.setZoom(1.0);
        this.zoomPt.xr = 0.5;
        this.zoomPt.yr = 0.5;
        this.shake = 0.0;
        var tw2: Tweenie = this.tw;
        var var5: (Void -> Dynamic) = () -> this.shake;
        if (var5 == null) {
            var6 = null;
        } else {
            var6 = () -> cast(var5(), Float);
        }
        var var7: ((Dynamic) -> Void) = (_setV) -> this.shake = cast(_setV, Float);
        var8 = var7;
        tw2.terminate_(var6, var8, false);
        this.cur++;
        if (this.repeatId >= 0) {
            this.cur = this.repeatId;
        }
        if (this.cur >= this.kfs.length) {
            this.onEnd();
            return;
        }
        var kfsLength: Int = this.kfs.length;
        for (i in 0...kfsLength) {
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
        var var5: (Void -> Float);
        var var7: ((Float) -> Void);
        this.zoom = z;
        var tw2: Tweenie = this.tw;
        var var4: (Void -> Dynamic) = () -> this.zoom;
        if (var4 == null) {
            var5 = null;
        } else {
            var5 = () -> cast(var4(), Float);
        }
        var var6: ((Dynamic) -> Void) = (_setV) -> this.zoom = cast(_setV, Float);
        var7 = var6;
        tw2.terminate_(var5, var7, false);
        this.onResize();
    }

    public function zoomTo(z: Float, sec: Float, tween: TType): Void {
        var var8: (Void -> Float);
        var var10: ((Float) -> Void);
        var tw2: Tweenie = this.tw;
        var var7: (Void -> Dynamic) = () -> this.zoom;
        if (var7 == null) {
            var8 = null;
        } else {
            var8 = () -> cast(var7(), Float);
        }
        var var9: ((Dynamic) -> Void) = (_setV) -> this.zoom = cast(_setV, Float);
        var10 = var9;
        var _tween: Tween = tw2.create_(var8, var10, null, z, tween, sec * 1000.0);
        _tween.onUpdate = this.onResize;
    }

    public override function onResize(): Void {
        var var36: Int;
        var var45: Int;
        var mask2: h2d.Graphics;
        var var22: Float;
        var var19: Int;
        var mask3: h2d.Graphics;
        var var65: Float;
        var var71: Float;
        var mask4: h2d.Graphics;
        var mask5: h2d.Graphics;
        var var89: Float;
        var var94: Float;
        var var114: Int;
        var var121: Int;
        super.onResize();
        var scale: Float = Main.ME.pixelScale / 3.0;
        if (Process.CUSTOM_STAGE_WIDTH > 0) {
            var36 = Process.CUSTOM_STAGE_WIDTH;
        } else {
            var36 = hxd.Window.getInstance().get_width();
        }
        var var41: Float = (var36 - 1920.0 * scale) * 0.5;
        var x: Int = Std.int(var41);
        if (Process.CUSTOM_STAGE_HEIGHT > 0) {
            var45 = Process.CUSTOM_STAGE_HEIGHT;
        } else {
            var45 = hxd.Window.getInstance().get_height();
        }
        var var51: Float = (var45 - 1080.0 * scale) * 0.5;
        var y: Int = Std.int(var51);
        var xMax: Int = x + Std.int(scale * 1920.0);
        var yMax: Int = y + Std.int(scale * 1080.0);
        if (this.mask != null) {
            this.mask.clear();
            this.mask.beginFill(0, 1.0);
            if (x > 0) {
                mask2 = this.mask;
                var22 = x;
                var19 = Process.CUSTOM_STAGE_HEIGHT;
                if (var19 > 0) {
                    var19 = Process.CUSTOM_STAGE_HEIGHT;
                } else {
                    var19 = hxd.Window.getInstance().get_height();
                }
                mask2.drawRect(0.0, 0.0, var22, var19);
                mask3 = this.mask;
                var65 = xMax;
                var19 = Process.CUSTOM_STAGE_WIDTH;
                if (var19 > 0) {
                    var19 = Process.CUSTOM_STAGE_WIDTH;
                } else {
                    var19 = hxd.Window.getInstance().get_width();
                }
                var19 -= xMax;
                var71 = var19;
                var19 = Process.CUSTOM_STAGE_HEIGHT;
                if (var19 > 0) {
                    var19 = Process.CUSTOM_STAGE_HEIGHT;
                } else {
                    var19 = hxd.Window.getInstance().get_height();
                }
                mask3.drawRect(var65, 0.0, var71, var19);
            }
            if (y > 0) {
                mask4 = this.mask;
                var19 = Process.CUSTOM_STAGE_WIDTH;
                if (var19 > 0) {
                    var19 = Process.CUSTOM_STAGE_WIDTH;
                } else {
                    var19 = hxd.Window.getInstance().get_width();
                }
                mask4.drawRect(0.0, 0.0, var19, y);
                mask5 = this.mask;
                var89 = yMax;
                var19 = Process.CUSTOM_STAGE_WIDTH;
                if (var19 > 0) {
                    var19 = Process.CUSTOM_STAGE_WIDTH;
                } else {
                    var19 = hxd.Window.getInstance().get_width();
                }
                var94 = var19;
                var19 = Process.CUSTOM_STAGE_HEIGHT;
                if (var19 > 0) {
                    var19 = Process.CUSTOM_STAGE_HEIGHT;
                } else {
                    var19 = hxd.Window.getInstance().get_height();
                }
                var19 -= yMax;
                mask5.drawRect(0.0, var89, var94, var19);
            }
            this.mask.endFill();
        }
        if (this.bg != null) {
            this.bg.clear();
            this.bg.beginFill(0, cast 1);
            var bg2: h2d.Graphics = this.bg;
            if (Process.CUSTOM_STAGE_WIDTH > 0) {
                var114 = Process.CUSTOM_STAGE_WIDTH;
            } else {
                var114 = hxd.Window.getInstance().get_width();
            }
            var var116: Float = var114;
            if (Process.CUSTOM_STAGE_HEIGHT > 0) {
                var121 = Process.CUSTOM_STAGE_HEIGHT;
            } else {
                var121 = hxd.Window.getInstance().get_height();
            }
            bg2.drawRect(0.0, 0.0, var116, var121);
        }
        if (this.zoomWrapper != null) {
            var zoomWrapper2: h2d.Object<Dynamic> = this.zoomWrapper;
            var var140: Float = x + 1920.0 * scale * this.zoomPt.xr + Math.cos(this.ftime * 1.1) * this.shake * Main.ME.pixelScale;
            zoomWrapper2.posChanged = true;
            zoomWrapper2.x = var140;
            var zoomWrapper3: h2d.Object<Dynamic> = this.zoomWrapper;
            var var161: Float = y + 1080.0 * scale * this.zoomPt.yr + Math.sin(0.5 + this.ftime * 0.9) * this.shake * Main.ME.pixelScale;
            zoomWrapper3.posChanged = true;
            zoomWrapper3.y = var161;
            var zoomWrapper4: h2d.Object<Dynamic> = this.zoomWrapper;
            var var165: Float = this.zoom * scale;
            zoomWrapper4.posChanged = true;
            zoomWrapper4.scaleX = var165;
            zoomWrapper4.posChanged = true;
            zoomWrapper4.scaleY = var165;
        }
        if (this.kfs != null) {
            for (kf in this.kfs) {
                kf.posChanged = true;
                kf.x = -1920.0 * this.zoomPt.xr;
                kf.posChanged = true;
                kf.y = -1080.0 * this.zoomPt.yr;
            }
        }
        if (this.fxSbAdd != null) {
            var fxSbAdd2: h2d.SpriteBatch = this.fxSbAdd;
            var pixelScale2: Float = Main.ME.pixelScale;
            fxSbAdd2.posChanged = true;
            fxSbAdd2.scaleX = pixelScale2;
            fxSbAdd2.posChanged = true;
            fxSbAdd2.scaleY = pixelScale2;
            var fxSbNormal2: h2d.SpriteBatch = this.fxSbNormal;
            var pixelScale3: Float = Main.ME.pixelScale;
            fxSbNormal2.posChanged = true;
            fxSbNormal2.scaleX = pixelScale3;
            fxSbNormal2.posChanged = true;
            fxSbNormal2.scaleY = pixelScale3;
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
