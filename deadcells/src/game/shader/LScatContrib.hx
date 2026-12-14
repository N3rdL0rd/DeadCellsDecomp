// This file has been completely decompiled.
package shader;

class LScatContrib extends hxsl.Shader {
    public static var SRC: String = "oy4:namey19:shader.LScatContriby4:funsaoy3:retjy9:hxsl.Type:0:0y4:kindjy17:hxsl.FunctionKind:1:0y3:refoR0y8:fragmenty2:idi-920R5jy12:hxsl.VarKind:6:0y4:typejR4:14:1aoR3r3y4:argsahghgy4:exproy1:poy3:mini157y3:maxi187y4:filey30:src%2Fshader%2FLScatContrib.hxgy1:tr3y1:ejy13:hxsl.TExprDef:4:1aoR14oR15i162R16i182R17R18gR19jR4:3:0R20jR21:5:3jy16:haxe.macro.Binop:4:0oR14oR15i162R16i174R17R18gR19r16R20jR21:1:1oR0y12:lscatContribR9i-919R5jR10:4:0R11r16ggoR14oR15i177R16i182R17R18gR19r16R20jR21:1:1oR0y5:valueR9i-918R5jR10:2:0R11r16ggghgR12ahghy4:varsar25r20r5hg";
    public static var _SHADER: hxsl.SharedShader;

    public var value__: Float;

    public function new(value: Float) {
        this.value__ = 0.0;
        super();
        this.value__ = value;
        this.priority = 1;
    }

    public override function updateConstants(globals: hxsl.Globals): Void {
        this.constBits = 0;
        super.updateConstantsFinal(globals);
    }

    public override function getParamValue(index: Int): Dynamic {
        if (index == 0) {
            return this.value__;
        }
        return null;
    }

    public override function getParamFloatValue(index: Int): Float {
        if (index == 0) {
            return this.value__;
        }
        return 0.0;
    }
}
