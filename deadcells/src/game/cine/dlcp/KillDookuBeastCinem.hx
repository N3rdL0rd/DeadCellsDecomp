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
        super("cinematics/purple_end/", ["cinefinal.aep.comp-1-Composition 1", "cinefinal.aep.comp-54-Composition 2", "cinefinal.aep.comp-138-Composition 4", "cinefinal.aep.comp-217-Composition 5", (cast(pr.Game.ME.user.story.getNpcProgress(NpcId.RichterNpc), Int) >= 2 ? "cinefinal.aep.comp-266-Composition 6" : "cinefinal.aep.comp-266-Composition 6-noRichter")]);
        this.endMask = new h2d.Graphics(null);
        this.root.addChildAt(this.endMask, 999);
        Audio.ME.keyFrameCineMute = true;
        this.onResize();
        var _tween: Tween = this.tw.create_(function(): Dynamic { return this.endMask.alpha; }, function(_setV: Dynamic): Void { this.endMask.alpha = cast(_setV, Float); }, cast 0, 1.0, null, 1000.0);
        _tween.end(function() {
        this.tw.create_(function(): Dynamic { return this.endMask.alpha; }, function(_setV: Dynamic): Void { this.endMask.alpha = cast(_setV, Float); }, cast 1, 0.0, null, 500.0);
        this.music = Audio.ME.playUIEvent(tool.MusicManager.get("Purple_Ending", null), null);
        var audio: Audio = Audio.ME;
        var loader = hxd.Res.get_loader();
        var snd: hxd.res.Sound = (cast loader.loadCache("sfx/env/purpleDLC_endingCine.wav", hxd.res.Sound) : hxd.res.Sound);
        this.sfx = audio.playUIEvent(snd, null);
        this.next();
    });
    }

    public override function onResize(): Void {
        super.onResize();
        if (this.endMask != null) {
            this.endMask.clear();
            this.endMask.beginFill(0, 1.0);
            this.endMask.drawRect(0.0, 0.0, cast(Process.CUSTOM_STAGE_WIDTH > 0 ? Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width()), cast(Process.CUSTOM_STAGE_HEIGHT > 0 ? Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height()));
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
