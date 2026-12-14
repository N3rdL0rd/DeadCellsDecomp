// This file has been completely decompiled.
package shader;

class ColorLerpText extends hxsl.Shader {
    public static var SRC: String = "oy4:namey20:shader.ColorLerpTexty4:funsaoy3:retjy9:hxsl.Type:0:0y4:kindjy17:hxsl.FunctionKind:1:0y3:refoR0y8:fragmenty2:idi-914R5jy12:hxsl.VarKind:6:0y4:typejR4:14:1aoR3r3y4:argsahghgy4:exproy1:poy3:mini230y3:maxi418y4:filey31:src%2Fshader%2FColorLerpText.hxgy1:tr3y1:ejy13:hxsl.TExprDef:4:1aoR14oR15i236R16i285R17R18gR19r3R20jR21:7:2oR0y3:colR9i-915R5jR10:4:0R11jR4:5:2i3jy12:hxsl.VecType:1:0goR14oR15i251R16i284R17R18gR19jR4:5:2i3r18R20jR21:8:2oR14oR15i251R16i254R17R18gR19jR4:14:1aoR3r22R12aoR0y1:xR11r22goR0y1:yR11r22goR0y1:aR11jR4:3:0ghghR20jR21:2:1jy12:hxsl.TGlobal:24:0gaoR14oR15i255R16i264R17R18gR19jR4:5:2i3r18R20jR21:1:1oR0y9:baseColorR9i-911R5jR10:2:0R11r38ggoR14oR15i266R16i274R17R18gR19jR4:5:2i3r18R20jR21:1:1oR0y8:endColorR9i-912R5r40R11r44ggoR14oR15i276R16i283R17R18gR19r31R20jR21:1:1oR0y7:lerpPosR9i-913R5r40R11r31gghggoR14oR15i290R16i414R17R18gR19r3R20jR21:10:3oR14oR15i294R16i359R17R18gR19jR4:2:0R20jR21:5:3jy16:haxe.macro.Binop:15:0oR14oR15i294R16i336R17R18gR19r57R20jR21:5:3r58oR14oR15i294R16i313R17R18gR19r57R20jR21:5:3jR31:8:0oR14oR15i294R16i306R17R18gR19r31R20jR21:9:2oR14oR15i294R16i304R17R18gR19jR4:5:2i4r18R20jR21:1:1oR0y10:pixelColorR9i-910R5r17R11r68ggajy14:hxsl.Component:0:0hgoR14oR15i310R16i313R17R18gR19r31R20jR21:0:1jy10:hxsl.Const:3:1d0.1ggoR14oR15i317R16i336R17R18gR19r57R20jR21:5:3r63oR14oR15i317R16i329R17R18gR19r31R20jR21:9:2oR14oR15i317R16i327R17R18gR19r68R20jR21:1:1r69gajR33:1:0hgoR14oR15i333R16i336R17R18gR19r31R20jR21:0:1jR34:3:1d0.1gggoR14oR15i340R16i359R17R18gR19r57R20jR21:5:3r63oR14oR15i340R16i352R17R18gR19r31R20jR21:9:2oR14oR15i340R16i350R17R18gR19r68R20jR21:1:1r69gajR33:2:0hgoR14oR15i356R16i359R17R18gR19r31R20jR21:0:1jR34:3:1d0.1gggoR14oR15i382R16i414R17R18gR19r3R20jR21:4:1aoR14oR15i388R16i408R17R18gR19jR4:5:2i3r18R20jR21:5:3jR31:4:0oR14oR15i388R16i402R17R18gR19r116R20jR21:9:2oR14oR15i388R16i398R17R18gR19r68R20jR21:1:1r69gar72r87r103hgoR14oR15i405R16i408R17R18gR19r19R20jR21:1:1r16gghgnghgR12ahghy4:varsar69r39r45r49r5hg";
    public static var _SHADER: hxsl.SharedShader;

    public var baseColor__: h3d.Vector;
    public var endColor__: h3d.Vector;
    public var lerpPos__: Float;

    public function new(baseColor: Int = 16711680, endColor: Int = 16777215, lerpSpeed: Null<Float>) {
        if (lerpSpeed == null) {
            1.0;
        }
        this.lerpPos__ = 0.0;
        this.endColor__ = new h3d.Vector();
        this.baseColor__ = new h3d.Vector();
        super();
        this.baseColor__ = new h3d.Vector((baseColor >> 16 & 255) * 0.00392156862745098, (baseColor >> 8 & 255) * 0.00392156862745098, (baseColor & 255) * 0.00392156862745098, (baseColor >>> 24) * 0.00392156862745098);
        this.endColor__ = new h3d.Vector((endColor >> 16 & 255) * 0.00392156862745098, (endColor >> 8 & 255) * 0.00392156862745098, (endColor & 255) * 0.00392156862745098, (endColor >>> 24) * 0.00392156862745098);
    }

    public override function updateConstants(globals: hxsl.Globals): Void {
        this.constBits = 0;
        super.updateConstantsFinal(globals);
    }

    public override function getParamValue(index: Int): Dynamic {
        switch (index) {
            case 0:
                return this.baseColor__;
            case 1:
                return this.endColor__;
            case 2:
                return this.lerpPos__;
            default:
                return null;
        }
    }

    public override function getParamFloatValue(index: Int): Float {
        if (index == 2) {
            return this.lerpPos__;
        }
        return 0.0;
    }
}
