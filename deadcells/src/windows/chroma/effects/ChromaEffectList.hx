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

class ChromaEffectList {
    public static function createAllEffects(): Void {
        ChromaEffectList.hitEffect = new ChromaBlinkEffect(400, 80, 16711680, 0);
        ChromaEffectList.healEffect = new ChromaBlinkEffect(800, 50, 65280, 0);
        ChromaEffectList.cellCollectEffect = new ChromaBlinkEffect(200, 100, 16777215, 0);
    }

    public static function setAllLevelEffects(color: Int): Void {
        if (!Main.ME.options.enableChroma) {
            return;
        }
        ChromaEffectList.mainKeyboardEffect = new KeyboardCustomKeyEffect();
        ChromaEffectList.fallbackMouseEffect = new MouseCustomEffect();
        ChromaEffectList.fallbackMousepadEffect = new MousepadCustomEffect();
        ChromaEffectList.fallbackHeadsetEffect = new HeadsetCustomEffect();
        ChromaEffectList.fallbackLinkEffect = new ChromaLinkCustomEffect();
        ChromaEffectList.fallbackKeypadEffect = new KeypadCustomEffect();
        (ChromaEffectList.mainKeyboardEffect : KeyboardCustomKeyEffect).clearWithColor(color);
        (ChromaEffectList.fallbackMouseEffect : MouseCustomEffect).clearWithColor(color);
        (ChromaEffectList.fallbackHeadsetEffect : HeadsetCustomEffect).clearWithColor(color);
        (ChromaEffectList.fallbackMousepadEffect : MousepadCustomEffect).clearWithColor(color);
        (ChromaEffectList.fallbackLinkEffect : ChromaLinkCustomEffect).clearWithColor(color);
        (ChromaEffectList.fallbackKeypadEffect : KeypadCustomEffect).clearWithColor(color);
        ChromaEffectList.setAllDeviceToLevelColor();
        ChromaEffectList.fallbackColor = color;
    }

    public static function setAllDeviceToLevelColor(): Void {
        if (!Main.ME.options.enableChroma) {
            return;
        }
        WindowsNative.setKeyboardKeysEffect(ChromaEffectList.mainKeyboardEffect);
        WindowsNative.setMouseEffect(ChromaEffectList.fallbackMouseEffect);
        WindowsNative.setHeadsetEffect(ChromaEffectList.fallbackHeadsetEffect);
        WindowsNative.setMousepadEffect(ChromaEffectList.fallbackMousepadEffect);
        WindowsNative.setLinkedEffect(ChromaEffectList.fallbackLinkEffect);
        WindowsNative.setKeypadEffect(ChromaEffectList.fallbackKeypadEffect);
    }

    public static var hitEffect: ChromaBlinkEffect;
    public static var healEffect: ChromaBlinkEffect;
    public static var cellCollectEffect: ChromaBlinkEffect;
    public static var fallbackColor: Int;
    public static var mainKeyboardEffect: hl.Bytes;
    public static var fallbackKeypadEffect: hl.Bytes;
    public static var fallbackMouseEffect: hl.Bytes;
    public static var fallbackMousepadEffect: hl.Bytes;
    public static var fallbackHeadsetEffect: hl.Bytes;
    public static var fallbackLinkEffect: hl.Bytes;
}
