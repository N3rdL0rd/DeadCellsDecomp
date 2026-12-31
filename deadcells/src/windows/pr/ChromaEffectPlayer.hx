package pr;

import libs.Process;

class ChromaEffectPlayer extends Process {
    public static function instance(): pr.ChromaEffectPlayer {
        return pr.ChromaEffectPlayer.instanceV;
    }

    public static var instanceV: pr.ChromaEffectPlayer;

    public var currentEffect: chroma.ChromaEffect;
    public var currentTimeInMs: Float;
    public var currentKey: Int;

    public function new() {
        super(null);
        this.stop();
        pr.ChromaEffectPlayer.instanceV = this;
    }

    public function play(effect: chroma.ChromaEffect): Void {
        if (!Main.ME.options.enableChroma) {
            return;
        }
        this.currentTimeInMs = 0.0;
        if (this.currentEffect != null) {
            this.stop();
        }
        this.currentEffect = effect;
    }

    public override function update(): Void {
        var timing2: Float;
        if (!Main.ME.options.enableChroma) {
            return;
        }
        this.currentTimeInMs += this.tmod * 1000.0 / 60.0;
        if (this.currentEffect != null) {
            var lastKeyToPlay: Int = this.currentKey;
            while (lastKeyToPlay < this.currentEffect.getKeyCount()) {
                timing2 = this.currentEffect.getKey(lastKeyToPlay).timing;
                if (!(timing2 < this.currentTimeInMs)) {
                    break;
                }
                lastKeyToPlay++;
            }
            if (lastKeyToPlay < this.currentEffect.getKeyCount()) {
                for (i in this.currentKey...lastKeyToPlay) {
                    this.currentEffect.getKey(i).play();
                }
                this.currentKey = lastKeyToPlay;
            } else {
                this.currentEffect.fallback();
                this.stop();
            }
        } else {
            if (this.currentTimeInMs > 1000.0) {
                this.currentTimeInMs = 0.0;
                chroma.effects.ChromaEffectList.setAllDeviceToLevelColor();
            }
        }
    }

    public function stop(): Void {
        this.currentEffect = null;
        this.currentTimeInMs = 0.0;
        this.currentKey = 0;
    }
}
