// This file has been completely decompiled.
package cine.dlcp;

import cine.EndRunKind;
import cine.KeyframesCinematic;
import cine.Credits;
import libs.Process;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;

class KillDookuBeastCinem extends KeyframesCinematic {
    public var endMask: h2d.Graphics;
    public var music: hxd.snd.Channel;
    public var sfx: hxd.snd.Channel;

    public function new() {
        var var4: hl.NativeArray<String> = new hl.NativeArray<String>(5);
        var4[0] = "cinefinal.aep.comp-1-Composition 1";
        var4[1] = "cinefinal.aep.comp-54-Composition 2";
        var4[2] = "cinefinal.aep.comp-138-Composition 4";
        var4[3] = "cinefinal.aep.comp-217-Composition 5";
        var4[4] = (cast(pr.Game.ME.user.story.getNpcProgress(NpcId.RichterNpc), Int) >= 2 ? "cinefinal.aep.comp-266-Composition 6" : "cinefinal.aep.comp-266-Composition 6-noRichter");
        super("cinematics/purple_end/", cast hl.types.ArrayObj.alloc(var4));
        this.endMask = new h2d.Graphics(null);
        this.root.addChildAt(this.endMask, 999);
        Audio.ME.keyFrameCineMute = true;
        this.onResize();
        var tw2: Tweenie = this.tw;
        var var23: (Void -> Dynamic) = () -> this.endMask.alpha;
        var var24: (Void -> Float);
        if (var23 == null) {
            var24 = null;
        } else {
            var24 = () -> cast(var23(), Float);
        }
        var var25: ((Dynamic) -> Void) = (_setV) -> this.endMask.alpha = cast(_setV, Float);
        var var26: ((Float) -> Void);
        var26 = var25;
        var _tween: Tween = tw2.create_(var24, var26, cast 0, 1.0, null, 1000.0);
        _tween.end(function() {
        var var4: (Void -> Float);
        var var6: ((Float) -> Void);
        var arg0Tw: Tweenie = this.tw;
        var var3: (Void -> Dynamic) = () -> this.endMask.alpha;
        if (var3 == null) {
            var4 = null;
        } else {
            var4 = () -> cast(var3(), Float);
        }
        var var5: ((Dynamic) -> Void) = (_setV) -> this.endMask.alpha = cast(_setV, Float);
        var6 = var5;
        var _tween: Tween = Tweenie.inlineL357(arg0Tw, var4, var6, cast 1, 0.0, 500.0);
        this.music = Audio.ME.playUIEvent(tool.MusicManager.get("Purple_Ending", null), null);
        var audioTmp1 = Audio.ME;
        var loaderTmp1 = hxd.Res.get_loader();
        this.sfx = audioTmp1.playUIEvent((cast loaderTmp1.loadCache("sfx/env/purpleDLC_endingCine.wav", hxd.res.Sound) : hxd.res.Sound), null);
        this.next();
    });
    }

    public override function onResize(): Void {
        super.onResize();
        if (this.endMask != null) {
            this.endMask.clear();
            this.endMask.beginFill(0, 1.0);
            var endMask2: h2d.Graphics = this.endMask;
            var var19: Int;
            if (Process.CUSTOM_STAGE_WIDTH > 0) {
                var19 = Process.CUSTOM_STAGE_WIDTH;
            } else {
                var19 = hxd.Window.getInstance().get_width();
            }
            var var13: Float = var19;
            var var24: Int;
            if (Process.CUSTOM_STAGE_HEIGHT > 0) {
                var24 = Process.CUSTOM_STAGE_HEIGHT;
            } else {
                var24 = hxd.Window.getInstance().get_height();
            }
            endMask2.drawRect(0.0, 0.0, var13, var24);
            this.endMask.endFill();
        }
    }

    public override function onEnd(): Void {
        if (this.music != null) {
            this.music.stop();
        }
        if (this.sfx != null) {
            this.sfx.stop();
        }
        Audio.ME.overrideMusicVolume(1.0, 0.5);
        this.endMask.set_visible(true);
        this.endMask.alpha = 1.0;
        this.destroyed = true;
        var c: Credits = new Credits(EndRunKind.DookuKilled);
    }
}
