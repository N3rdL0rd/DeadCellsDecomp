// This file has been completely decompiled.
package shader;

class ColorMap extends hxsl.Shader {
    public static var SRC: String = "oy4:namey15:shader.ColorMapy4:funsaoy3:retjy9:hxsl.Type:0:0y4:kindjy17:hxsl.FunctionKind:1:0y3:refoR0y8:fragmenty2:idi-722R5jy12:hxsl.VarKind:6:0y4:typejR4:14:1aoR3r3y4:argsahghgy4:exproy1:poy3:mini154y3:maxi227y4:filey26:src%2Fshader%2FColorMap.hxgy1:tr3y1:ejy13:hxsl.TExprDef:4:1aoR14oR15i159R16i184R17R18gR19r3R20jR21:7:2oR0y2:uvR9i-723R5jR10:4:0R11jR4:5:2i2jy12:hxsl.VecType:1:0goR14oR15i168R16i183R17R18gR19r19R20jR21:9:2oR14oR15i168R16i180R17R18gR19jR4:5:2i4r18R20jR21:1:1oR0y12:textureColorR9i-721R5r17R11r24ggajy14:hxsl.Component:0:0jR25:1:0hggoR14oR15i188R16i222R17R18gR19jR4:5:2i3r18R20jR21:5:3jy16:haxe.macro.Binop:4:0oR14oR15i188R16i204R17R18gR19r34R20jR21:9:2oR14oR15i188R16i200R17R18gR19r24R20jR21:1:1r25gar28r29jR25:2:0hgoR14oR15i207R16i222R17R18gR19jR4:5:2i3r18R20jR21:9:2oR14oR15i207R16i218R17R18gR19jR4:5:2i4r18R20jR21:8:2oR14oR15i207R16i210R17R18gR19jR4:14:1aoR3r49R12aoR0y1:_R11jR4:10:0goR0R22R11jR4:5:2i2r18ghghR20jR21:2:1jy12:hxsl.TGlobal:33:0gaoR14oR15i207R16i210R17R18gR19r56R20jR21:1:1oR0y3:mapR9i-720R5jR10:2:0R11r56ggoR14oR15i215R16i217R17R18gR19r19R20jR21:1:1r16ghgar28r29r42hgghgR12ahghy4:varsar65r25r5hg";
    public static var _SHADER: hxsl.SharedShader;

    public var map__: h3d.mat.Texture;

    public function new(map: h3d.mat.Texture) {
        super();
        this.map__ = map;
        this.priority = 40;
    }

    public override function updateConstants(globals: hxsl.Globals): Void {
        this.constBits = 0;
        super.updateConstantsFinal(globals);
    }

    public override function getParamValue(index: Int): Dynamic {
        if (index == 0) {
            return this.map__;
        }
        return null;
    }

    public override function getParamFloatValue(index: Int): Float {
        return 0.0;
    }
}
