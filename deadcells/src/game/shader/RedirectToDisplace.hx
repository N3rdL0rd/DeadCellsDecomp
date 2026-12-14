// This file has been completely decompiled.
package shader;

class RedirectToDisplace extends hxsl.Shader {
    public static var SRC: String = "oy4:namey25:shader.RedirectToDisplacey4:funsaoy3:retjy9:hxsl.Type:0:0y4:kindjy17:hxsl.FunctionKind:1:0y3:refoR0y8:fragmenty2:idi-962R5jy12:hxsl.VarKind:6:0y4:typejR4:14:1aoR3r3y4:argsahghgy4:exproy1:poy3:mini191y3:maxi264y4:filey36:src%2Fshader%2FRedirectToDisplace.hxgy1:tr3y1:ejy13:hxsl.TExprDef:4:1aoR14oR15i196R16i214R17R18gR19jR4:3:0R20jR21:5:3jy16:haxe.macro.Binop:4:0oR14oR15i196R16i208R17R18gR19r16R20jR21:1:1oR0y12:displaceBiasR9i-959R5jR10:4:0R11r16ggoR14oR15i211R16i214R17R18gR19r16R20jR21:0:1jy10:hxsl.Const:3:1d1ggoR14oR15i219R16i236R17R18gR19r16R20jR21:5:3r17oR14oR15i219R16i231R17R18gR19r16R20jR21:1:1oR0y12:reflectAlphaR9i-960R5r21R11r16ggoR14oR15i234R16i236R17R18gR19r16R20jR21:0:1jR24:3:1d0ggoR14oR15i241R16i259R17R18gR19r16R20jR21:5:3r17oR14oR15i241R16i253R17R18gR19r16R20jR21:1:1oR0y12:lscatContribR9i-961R5r21R11r16ggoR14oR15i256R16i259R17R18gR19r16R20jR21:0:1jR24:3:1d0gghgR12ahghy4:varsar20r32r43r5hg";
    public static var _SHADER: hxsl.SharedShader;

    public function new() {
        super();
    }

    public override function updateConstants(globals: hxsl.Globals): Void {
        this.constBits = 0;
        super.updateConstantsFinal(globals);
    }

    public override function getParamValue(index: Int): Dynamic {
        return null;
    }

    public override function getParamFloatValue(index: Int): Float {
        return 0.0;
    }
}
