// This file has been completely decompiled.
package shader;

class DefLighted extends hxsl.Shader {
    public static var SRC: String = "oy4:namey17:shader.DefLightedy4:funsaoy3:retjy9:hxsl.Type:0:0y4:kindjy17:hxsl.FunctionKind:1:0y3:refoR0y8:fragmenty2:idi-834R5jy12:hxsl.VarKind:6:0y4:typejR4:14:1aoR3r3y4:argsahghgy4:exproy1:poy3:mini183y3:maxi230y4:filey28:src%2Fshader%2FDefLighted.hxgy1:tr3y1:ejy13:hxsl.TExprDef:4:1aoR14oR15i188R16i206R17R18gR19jR4:3:0R20jR21:5:3jy16:haxe.macro.Binop:4:0oR14oR15i188R16i198R17R18gR19r16R20jR21:1:1oR0y10:lightDepthR9i-832R5jR10:4:0R11r16ggoR14oR15i201R16i206R17R18gR19r16R20jR21:1:1oR0y5:depthR9i-831R5jR10:2:0R11r16gggoR14oR15i211R16i225R17R18gR19r16R20jR21:5:3r17oR14oR15i211R16i219R17R18gR19r16R20jR21:1:1oR0y8:selfIlluR9i-833R5r21R11r16ggoR14oR15i222R16i225R17R18gR19r16R20jR21:0:1jy10:hxsl.Const:3:1d0gghgR12ahghy4:varsar25r20r33r5hg";
    public static var _SHADER: hxsl.SharedShader;

    public var depth__: Float;

    public function new(depth: Null<Float> = 0.0) {
        this.depth__ = 0.0;
        super();
        this.depth__ = cast(depth, Float);
        this.priority = 20;
    }

    public override function updateConstants(globals: hxsl.Globals): Void {
        this.constBits = 0;
        super.updateConstantsFinal(globals);
    }

    public override function getParamValue(index: Int): Dynamic {
        if (index == 0) {
            return this.depth__;
        }
        return null;
    }

    public override function getParamFloatValue(index: Int): Float {
        if (index == 0) {
            return this.depth__;
        }
        return 0.0;
    }
}
