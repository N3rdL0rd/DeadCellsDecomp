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
        
        var arg0Tw: Tweenie = this.tw;
        
        
        

        var _tween: Tween = Tweenie.inlineL357(arg0Tw, function(): Dynamic { return this.startMask.alpha; }, function(_setV: Dynamic): Void { this.startMask.alpha = cast(_setV, Float); }, cast 1, 0.0, 200.0);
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
            this.endMask.drawRect(0.0, 0.0, cast (Process.CUSTOM_STAGE_WIDTH > 0 ? Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width()), cast (Process.CUSTOM_STAGE_HEIGHT > 0 ? Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height()));
            this.endMask.endFill();
        }
        if (this.startMask != null) {
            this.startMask.clear();
            this.startMask.beginFill(16777215, 1.0);
            this.startMask.drawRect(0.0, 0.0, cast (Process.CUSTOM_STAGE_WIDTH > 0 ? Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width()), cast (Process.CUSTOM_STAGE_HEIGHT > 0 ? Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height()));
            this.startMask.endFill();
        }
    }
}
