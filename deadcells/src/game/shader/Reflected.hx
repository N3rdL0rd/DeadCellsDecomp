// This file has been completely decompiled.
package shader;

class Reflected extends hxsl.Shader {
    public static var SRC: String = "oy4:namey16:shader.Reflectedy4:funsaoy3:retjy9:hxsl.Type:0:0y4:kindjy17:hxsl.FunctionKind:1:0y3:refoR0y8:fragmenty2:idi-884R5jy12:hxsl.VarKind:6:0y4:typejR4:14:1aoR3r3y4:argsahghgy4:exproy1:poy3:mini195y3:maxi303y4:filey27:src%2Fshader%2FReflected.hxgy1:tr3y1:ejy13:hxsl.TExprDef:4:1aoR14oR15i200R16i245R17R18gR19r3R20jR21:7:2oR0y4:sizeR9i-885R5jR10:4:0R11jR4:3:0goR14oR15i211R16i244R17R18gR19r18R20jR21:3:1oR14oR15i212R16i243R17R18gR19r18R20jR21:5:3jy16:haxe.macro.Binop:3:0oR14oR15i212R16i226R17R18gR19r18R20jR21:9:2oR14oR15i212R16i224R17R18gR19jR4:5:2i4jy12:hxsl.VecType:1:0R20jR21:1:1oR0y12:reflectPlaneR9i-881R5jR10:0:0R11r29ggajy14:hxsl.Component:1:0hgoR14oR15i229R16i243R17R18gR19r18R20jR21:9:2oR14oR15i229R16i241R17R18gR19r29R20jR21:1:1r30gajR26:0:0hggggoR14oR15i249R16i298R17R18gR19r18R20jR21:5:3jR23:4:0oR14oR15i249R16i261R17R18gR19r18R20jR21:1:1oR0y12:reflectDepthR9i-883R5r17R11r18ggoR14oR15i264R16i298R17R18gR19r18R20jR21:5:3jR23:2:0oR14oR15i264R16i291R17R18gR19r18R20jR21:3:1oR14oR15i265R16i290R17R18gR19r18R20jR21:5:3r23oR14oR15i265R16i279R17R18gR19r18R20jR21:9:2oR14oR15i265R16i277R17R18gR19r29R20jR21:1:1r30gar34hgoR14oR15i282R16i290R17R18gR19r18R20jR21:1:1oR0y8:reflectYR9i-882R5jR10:2:0R11r18ggggoR14oR15i294R16i298R17R18gR19r18R20jR21:1:1r16ggghgR12ahghy4:varsar30r70r52r5hg";
    public static var _SHADER: hxsl.SharedShader;

    public var reflectY__: Float;

    public function new(reflectY: Float) {
        this.reflectY__ = 0.0;
        super();
        this.reflectY__ = reflectY;
        this.priority = 2;
    }

    public override function updateConstants(globals: hxsl.Globals): Void {
        this.constBits = 0;
        super.updateConstantsFinal(globals);
    }

    public override function getParamValue(index: Int): Dynamic {
        if (index == 0) {
            return this.reflectY__;
        }
        return null;
    }

    public override function getParamFloatValue(index: Int): Float {
        if (index == 0) {
            return this.reflectY__;
        }
        return 0.0;
    }
}
