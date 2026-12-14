// This file has been completely decompiled.
package libs.data;

import libs.data.SoundType;

class GetAudio {
    public static var SFX_ROOT: String = "sfx/";
    public static var SFX_FORMAT: String = ".wav";

    public var onAudioError: ((String) -> Void);

    public function new() {
        this.onAudioError = null;
    }

    public function get(id: String, sType: SoundType): hxd.res.Sound {
        var s: hxd.res.Sound = null;
        var path: String = GetAudio.SFX_ROOT + Std.string(sType).toLowerCase() + "/" + id + GetAudio.SFX_FORMAT;
        if (hxd.Res.get_loader().exists(path)) {
            s = hxd.Res.load(path).toSound();
        } else {
            s = hxd.Res.load("sfx/noSound_Error.wav").toSound();
            if (this.onAudioError != null) {
                this.onAudioError(path);
            }
        }
        return s;
    }

    public static inline function inlineL62(v0: GetAudio, v1: String, v2: SoundType): hxd.res.Sound {
        return v0.get(v1, v2);
    }
}
