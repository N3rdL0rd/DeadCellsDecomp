package chroma.effects;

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
        ChromaEffectList.mainKeyboardEffect.clearWithColor(color);
        ChromaEffectList.fallbackMouseEffect.clearWithColor(color);
        ChromaEffectList.fallbackHeadsetEffect.clearWithColor(color);
        ChromaEffectList.fallbackMousepadEffect.clearWithColor(color);
        ChromaEffectList.fallbackLinkEffect.clearWithColor(color);
        ChromaEffectList.fallbackKeypadEffect.clearWithColor(color);
        ChromaEffectList.setAllDeviceToLevelColor();
        ChromaEffectList.fallbackColor = color;
    }

    public static function setAllDeviceToLevelColor(): Void {
        if (!Main.ME.options.enableChroma) {
            return;
        }
        chroma.Api.setKeyboardKeysEffect(ChromaEffectList.mainKeyboardEffect);
        chroma.Api.setMouseEffect(ChromaEffectList.fallbackMouseEffect);
        chroma.Api.setHeadsetEffect(ChromaEffectList.fallbackHeadsetEffect);
        chroma.Api.setMousepadEffect(ChromaEffectList.fallbackMousepadEffect);
        chroma.Api.setLinkedEffect(ChromaEffectList.fallbackLinkEffect);
        chroma.Api.setKeypadEffect(ChromaEffectList.fallbackKeypadEffect);
    }

    public static var hitEffect: ChromaBlinkEffect;
    public static var healEffect: ChromaBlinkEffect;
    public static var cellCollectEffect: ChromaBlinkEffect;
    public static var fallbackColor: Int;
    public static var mainKeyboardEffect: KeyboardCustomKeyEffect;
    public static var fallbackKeypadEffect: KeypadCustomEffect;
    public static var fallbackMouseEffect: MouseCustomEffect;
    public static var fallbackMousepadEffect: MousepadCustomEffect;
    public static var fallbackHeadsetEffect: HeadsetCustomEffect;
    public static var fallbackLinkEffect: ChromaLinkCustomEffect;
}
