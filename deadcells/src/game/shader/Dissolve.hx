// This file has been completely decompiled.
package shader;

class Dissolve extends hxsl.Shader {
    public static var SRC: String = "oy4:namey15:shader.Dissolvey4:funsaoy3:retjy9:hxsl.Type:0:0y4:kindjy17:hxsl.FunctionKind:1:0y3:refoR0y8:fragmenty2:idi-1064R5jy12:hxsl.VarKind:6:0y4:typejR4:14:1aoR3r3y4:argsahghgy4:exproy1:poy3:mini225y3:maxi356y4:filey26:src%2Fshader%2FDissolve.hxgy1:tr3y1:ejy13:hxsl.TExprDef:4:1aoR14oR15i233R16i276R17R18gR19r3R20jR21:7:2oR0y5:pixelR9i-1065R5jR10:4:0R11jR4:5:2i4jy12:hxsl.VecType:1:0goR14oR15i252R16i275R17R18gR19jR4:5:2i4r18R20jR21:8:2oR14oR15i252R16i257R17R18gR19jR4:14:1aoR3r22R12aoR0y1:_R11jR4:10:0goR0y2:uvR11jR4:5:2i2r18ghghR20jR21:2:1jy12:hxsl.TGlobal:33:0gaoR14oR15i252R16i257R17R18gR19r29R20jR21:1:1oR0y5:noiseR9i-1061R5jR10:2:0R11r29ggoR14oR15i262R16i274R17R18gR19jR4:5:2i2r18R20jR21:1:1oR0y12:calculatedUVR9i-1063R5r17R11r43gghggoR14oR15i283R16i310R17R18gR19r3R20jR21:7:2oR0y10:slowedTimeR9i-1066R5r17R11jR4:3:0goR14oR15i300R16i309R17R18gR19r51R20jR21:5:3jy16:haxe.macro.Binop:2:0oR14oR15i300R16i305R17R18gR19r51R20jR21:1:1oR0y5:sTimeR9i-1060R5r39R11r51ggoR14oR15i306R16i309R17R18gR19r51R20jR21:0:1jy10:hxsl.Const:3:1d10gggoR14oR15i317R16i350R17R18gR19r3R20jR21:10:3oR14oR15i320R16i341R17R18gR19jR4:2:0R20jR21:5:3jR30:10:0oR14oR15i320R16i327R17R18gR19r51R20jR21:9:2oR14oR15i320R16i325R17R18gR19r19R20jR21:1:1r16gajy14:hxsl.Component:0:0hgoR14oR15i331R16i341R17R18gR19r51R20jR21:1:1r50ggoR14oR15i343R16i350R17R18gR19r3R20jR21:11:0gnghgR12ahghy4:varsar57r38oR0y10:pixelColorR9i-1062R5r17R11jR4:5:2i4r18gr44r5hg";
    public static var _SHADER: hxsl.SharedShader;

    public var sTime__: Float;
    public var noise__: h3d.mat.Texture;

    public function new(noise: h3d.mat.Texture) {
        this.sTime__ = 0.0;
        super();
        if (noise.wrap != h3d.mat.Wrap.Repeat) {
            throw "texture wrap whould be set on Repeat";
        }
        this.noise__ = noise;
        this.sTime__ = 0.0;
    }

    public override function updateConstants(globals: hxsl.Globals): Void {
        this.constBits = 0;
        super.updateConstantsFinal(globals);
    }

    public override function getParamValue(index: Int): Dynamic {
        switch (index) {
            case 0:
                return this.sTime__;
            case 1:
                return this.noise__;
            default:
                return null;
        }
    }

    public override function getParamFloatValue(index: Int): Float {
        if (index == 0) {
            return this.sTime__;
        }
        return 0.0;
    }
}
