package chroma;

class ChromaEffect {
    public var keys: Array<chroma.ChromaEffect.Key>;

    public function new() {
        this.keys = new Array();
    }

    public function addKey(key: chroma.ChromaEffect.Key): Void {
        var i: Int = 0;
        while (i < this.keys.length) {
            if (this.keys[i].timing >= key.timing) {
                break;
            }
            i++;
        }
        this.keys.insert(i, key);
    }

    public function getKey(index: Int): chroma.ChromaEffect.Key {
        return this.keys[index];
    }

    public function getKeyCount(): Int {
        return this.keys.length;
    }

    public function fallback(): Void {
    }

    public function playKeyboardEffectKey(key: chroma.ChromaEffect.KeyboardEffectKey): Void {
    }
}

class Key {
    public var timing: Int;
    public var effect: chroma.ChromaEffect;

    public function new(_effect: chroma.ChromaEffect, _timing: Int) {
        this.timing = _timing;
        this.effect = _effect;
    }

    public function play(): Void {
    }
}

class KeyboardEffectKey extends chroma.ChromaEffect.Key {
    public var keyboardEffect: chroma.Api.KeyboardCustomKeyEffect;

    public function new(_effect: chroma.ChromaEffect, _timing: Int, _keyboardEffect: chroma.Api.KeyboardCustomKeyEffect) {
        super(_effect, _timing);
        this.keyboardEffect = _keyboardEffect;
    }

    public override function play(): Void {
        this.effect.playKeyboardEffectKey(this);
    }
}

class MouseEffectKey extends chroma.ChromaEffect.Key {
    public var mouseEffect: chroma.Api.MouseCustomEffect;

    public function new(_effect: chroma.ChromaEffect, _timing: Int, _mouseEffect: chroma.Api.MouseCustomEffect) {
        super(_effect, _timing);
        this.mouseEffect = _mouseEffect;
    }

    public override function play(): Void {
        if (this.effect != null) {
            chroma.Api.setMouseEffect(this.mouseEffect);
        }
    }
}

class MousepadEffectKey extends chroma.ChromaEffect.Key {
    public var mousepadEffect: chroma.Api.MousepadCustomEffect;

    public function new(_effect: chroma.ChromaEffect, _timing: Int, _mousepadEffect: chroma.Api.MousepadCustomEffect) {
        super(_effect, _timing);
        this.mousepadEffect = _mousepadEffect;
    }

    public override function play(): Void {
        if (this.effect != null) {
            chroma.Api.setMousepadEffect(this.mousepadEffect);
        }
    }
}

class KeypadEffectKey extends chroma.ChromaEffect.Key {
    public var keypadEffect: chroma.Api.KeypadCustomEffect;

    public function new(_effect: chroma.ChromaEffect, _timing: Int, _keypadEffect: chroma.Api.KeypadCustomEffect) {
        super(_effect, _timing);
        this.keypadEffect = _keypadEffect;
    }

    public override function play(): Void {
        if (this.effect != null) {
            chroma.Api.setKeypadEffect(this.keypadEffect);
        }
    }
}

class HeadsetEffectKey extends chroma.ChromaEffect.Key {
    public var headsetEffect: chroma.Api.HeadsetCustomEffect;

    public function new(_effect: chroma.ChromaEffect, _timing: Int, _headsetEffect: chroma.Api.HeadsetCustomEffect) {
        super(_effect, _timing);
        this.headsetEffect = _headsetEffect;
    }

    public override function play(): Void {
        if (this.effect != null) {
            chroma.Api.setHeadsetEffect(this.headsetEffect);
        }
    }
}

class LinkEffectKey extends chroma.ChromaEffect.Key {
    public var linkEffect: chroma.Api.ChromaLinkCustomEffect;

    public function new(_effect: chroma.ChromaEffect, _timing: Int, _linkEffect: chroma.Api.ChromaLinkCustomEffect) {
        super(_effect, _timing);
        this.linkEffect = _linkEffect;
    }

    public override function play(): Void {
        if (this.linkEffect != null) {
            chroma.Api.setLinkedEffect(this.linkEffect);
        }
    }
}
