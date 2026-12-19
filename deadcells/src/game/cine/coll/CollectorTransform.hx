// This file has been completely decompiled.
package cine.coll;

import cine.KeyframesCinematic;
import libs.Process;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;

class CollectorTransform extends KeyframesCinematic {
    public var startMask: h2d.Graphics;
    public var endMask: h2d.Graphics;
    public var music: hxd.snd.Channel;
    public var endCb: (Void -> Void);

    public function new(endCb: (Void -> Void)) {
        super("cinematics/collecteur_start/", ["start_collector"]);
        this.endCb = endCb;
        this.endMask = new h2d.Graphics(null);
        this.endMask.alpha = 0.0;
        this.root.addChildAt(this.endMask, 999);
        this.startMask = new h2d.Graphics(null);
        this.startMask.alpha = 0.0;
        this.root.addChildAt(this.startMask, 999);
        this.onResize();
        Audio.ME.stopMusic(1.0);
        this.delayer.addS(null, function() {
        var var4: (Void -> Float);
        var var6: ((Float) -> Void);
        var arg0Tw: Tweenie = this.tw;
        var var3: (Void -> Dynamic) = () -> this.startMask.alpha;
        if (var3 == null) {
            var4 = null;
        } else {
            var4 = () -> cast(var3(), Float);
        }
        var var5: ((Dynamic) -> Void) = (_setV) -> this.startMask.alpha = cast(_setV, Float);
        var6 = var5;
        var _tween: Tween = Tweenie.inlineL357(arg0Tw, var4, var6, cast 1, 0.0, 200.0);
        this.music = Audio.ME.playUIEvent(tool.MusicManager.get("cutscene_collector_transform", null), null);
        this.next();
    }, 1.0);
    }

    public override function onEnd(): Void {
        if (this.music != null) {
            this.music.stop();
        }
        var tw2: Tweenie = Main.ME.tw;
        var _tween: Tween = Tweenie.inlineL357(tw2, function(): Dynamic {
            return this.endMask.alpha;
        }, function(_setV: Dynamic): Void {
            this.endMask.alpha = cast(_setV, Float);
        }, cast 0, 1.0, 500.0);
        _tween.end(function() {
        this.destroyed = true;
        if (this.endCb != null) {
            this.endCb();
        }
    });
    }

    public override function onResize(): Void {
        super.onResize();
        if (this.endMask != null) {
            this.endMask.clear();
            this.endMask.beginFill(0, 1.0);
            var endMask2: h2d.Graphics = this.endMask;
            var var9: Int = Process.CUSTOM_STAGE_WIDTH;
            if (var9 > 0) {
                var9 = Process.CUSTOM_STAGE_WIDTH;
            } else {
                var9 = hxd.Window.getInstance().get_width();
            }
            var var13: Float = var9;
            var9 = Process.CUSTOM_STAGE_HEIGHT;
            if (var9 > 0) {
                var9 = Process.CUSTOM_STAGE_HEIGHT;
            } else {
                var9 = hxd.Window.getInstance().get_height();
            }
            endMask2.drawRect(0.0, 0.0, var13, var9);
            this.endMask.endFill();
        }
        if (this.startMask != null) {
            this.startMask.clear();
            this.startMask.beginFill(16777215, 1.0);
            var startMask2: h2d.Graphics = this.startMask;
            var var38: Int;
            if (Process.CUSTOM_STAGE_WIDTH > 0) {
                var38 = Process.CUSTOM_STAGE_WIDTH;
            } else {
                var38 = hxd.Window.getInstance().get_width();
            }
            var var40: Float = var38;
            var var45: Int;
            if (Process.CUSTOM_STAGE_HEIGHT > 0) {
                var45 = Process.CUSTOM_STAGE_HEIGHT;
            } else {
                var45 = hxd.Window.getInstance().get_height();
            }
            startMask2.drawRect(0.0, 0.0, var40, var45);
            this.startMask.endFill();
        }
    }
}
