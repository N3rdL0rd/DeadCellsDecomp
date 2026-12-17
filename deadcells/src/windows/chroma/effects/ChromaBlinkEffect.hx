package chroma.effects;

import chroma.ChromaEffect;
import chroma.ChromaEffect.KeyboardEffectKey;
import chroma.ChromaEffect.MouseEffectKey;
import chroma.ChromaEffect.MousepadEffectKey;
import chroma.ChromaEffect.HeadsetEffectKey;
import chroma.ChromaEffect.KeypadEffectKey;
import chroma.ChromaEffect.LinkEffectKey;
import chroma.Api.KeyboardCustomKeyEffect;
import chroma.Api.KeypadCustomEffect;
import chroma.Api.MouseCustomEffect;
import chroma.Api.HeadsetCustomEffect;
import chroma.Api.MousepadCustomEffect;
import chroma.Api.ChromaLinkCustomEffect;

class ChromaBlinkEffect extends chroma.ChromaEffect {
    public function new(length: Int, delayInMs: Int, color1: Int, color2: Null<Int>) {
        super();
        var currentTime: Int = 0;
        var keyboardState1: KeyboardCustomKeyEffect = new KeyboardCustomKeyEffect();
        var keyboardState2: KeyboardCustomKeyEffect = new KeyboardCustomKeyEffect();
        var mouseState1: MouseCustomEffect = new MouseCustomEffect();
        var mouseState2: MouseCustomEffect = new MouseCustomEffect();
        var mousepadState1: MousepadCustomEffect = new MousepadCustomEffect();
        var mousepadState2: MousepadCustomEffect = new MousepadCustomEffect();
        var headsetState1: HeadsetCustomEffect = new HeadsetCustomEffect();
        var headsetState2: HeadsetCustomEffect = new HeadsetCustomEffect();
        var keypadState1: KeypadCustomEffect = new KeypadCustomEffect();
        var keypadState2: KeypadCustomEffect = new KeypadCustomEffect();
        var linkState1: ChromaLinkCustomEffect = new ChromaLinkCustomEffect();
        var linkState2: ChromaLinkCustomEffect = new ChromaLinkCustomEffect();
        keyboardState1.clearWithColor(color1);
        keyboardState2.clearWithColor(cast(color2, Int));
        mouseState1.clearWithColor(color1);
        mouseState2.clearWithColor(cast(color2, Int));
        mousepadState1.clearWithColor(color1);
        mousepadState2.clearWithColor(cast(color2, Int));
        headsetState1.clearWithColor(color1);
        headsetState2.clearWithColor(cast(color2, Int));
        keypadState1.clearWithColor(color1);
        keypadState2.clearWithColor(cast(color2, Int));
        linkState1.clearWithColor(color1);
        linkState2.clearWithColor(cast(color2, Int));
        while (currentTime < length) {
            var keyboardEffectKey: KeyboardEffectKey = new KeyboardEffectKey(this, currentTime, keyboardState1);
            super.addKey(keyboardEffectKey);
            var keyboardEffectKey2: KeyboardEffectKey = new KeyboardEffectKey(this, currentTime + delayInMs, keyboardState2);
            super.addKey(keyboardEffectKey2);
            var mouseEffectKey: MouseEffectKey = new MouseEffectKey(this, currentTime, mouseState1);
            super.addKey(mouseEffectKey);
            var mouseEffectKey2: MouseEffectKey = new MouseEffectKey(this, currentTime + delayInMs, mouseState2);
            super.addKey(mouseEffectKey2);
            var mousepadEffectKey: MousepadEffectKey = new MousepadEffectKey(this, currentTime, mousepadState1);
            super.addKey(mousepadEffectKey);
            var mousepadEffectKey2: MousepadEffectKey = new MousepadEffectKey(this, currentTime + delayInMs, mousepadState2);
            super.addKey(mousepadEffectKey2);
            var headsetEffectKey: HeadsetEffectKey = new HeadsetEffectKey(this, currentTime, headsetState1);
            super.addKey(headsetEffectKey);
            var headsetEffectKey2: HeadsetEffectKey = new HeadsetEffectKey(this, currentTime + delayInMs, headsetState2);
            super.addKey(headsetEffectKey2);
            var keypadEffectKey: KeypadEffectKey = new KeypadEffectKey(this, currentTime, keypadState1);
            super.addKey(keypadEffectKey);
            var keypadEffectKey2: KeypadEffectKey = new KeypadEffectKey(this, currentTime + delayInMs, keypadState2);
            super.addKey(keypadEffectKey2);
            var linkEffectKey: LinkEffectKey = new LinkEffectKey(this, currentTime, linkState1);
            super.addKey(linkEffectKey);
            var linkEffectKey2: LinkEffectKey = new LinkEffectKey(this, currentTime + delayInMs, linkState2);
            super.addKey(linkEffectKey2);
            currentTime += delayInMs * 2;
        }
    }

    public override function playKeyboardEffectKey(key: KeyboardEffectKey): Void {
        (ChromaEffectList.mainKeyboardEffect : KeyboardCustomKeyEffect).copyBaseColor((key.keyboardEffect : KeyboardCustomKeyEffect).get());
        WindowsNative.setKeyboardKeysEffect(ChromaEffectList.mainKeyboardEffect);
    }

    public override function fallback(): Void {
        (ChromaEffectList.mainKeyboardEffect : KeyboardCustomKeyEffect).clearBaseColor(ChromaEffectList.fallbackColor);
        ChromaEffectList.setAllDeviceToLevelColor();
    }
}
