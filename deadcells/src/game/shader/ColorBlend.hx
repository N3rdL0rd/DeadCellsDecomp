// This file has been completely decompiled.
package shader;

class ColorBlend extends hxsl.Shader {
    public static var SRC: String = "oy4:namey17:shader.ColorBlendy4:funsaoy3:retjy9:hxsl.Type:0:0y4:kindjy17:hxsl.FunctionKind:1:0y3:refoR0y8:fragmenty2:idi-1051R5jy12:hxsl.VarKind:6:0y4:typejR4:14:1aoR3r3y4:argsahghgy4:exproy1:poy3:mini188y3:maxi249y4:filey28:src%2Fshader%2FColorBlend.hxgy1:tr3y1:ejy13:hxsl.TExprDef:4:1aoR14oR15i193R16i244R17R18gR19jR4:5:2i3jy12:hxsl.VecType:1:0R20jR21:5:3jy16:haxe.macro.Binop:4:0oR14oR15i193R16i207R17R18gR19r17R20jR21:9:2oR14oR15i193R16i203R17R18gR19jR4:5:2i4r16R20jR21:1:1oR0y10:pixelColorR9i-1050R5jR10:4:0R11r23ggajy14:hxsl.Component:0:0jR25:1:0jR25:2:0hgoR14oR15i210R16i244R17R18gR19jR4:5:2i3r16R20jR21:8:2oR14oR15i210R16i213R17R18gR19jR4:14:1aoR3r34R12aoR0y1:xR11r34goR0y1:yR11r34goR0y1:aR11jR4:3:0ghghR20jR21:2:1jy12:hxsl.TGlobal:24:0gaoR14oR15i214R16i228R17R18gR19jR4:5:2i3r16R20jR21:9:2oR14oR15i214R16i224R17R18gR19r23R20jR21:1:1r24gar28r29r30hgoR14oR15i230R16i235R17R18gR19jR4:5:2i3r16R20jR21:1:1oR0y5:colorR9i-1048R5jR10:2:0R11r58ggoR14oR15i237R16i243R17R18gR19r43R20jR21:1:1oR0y6:factorR9i-1049R5r60R11r43gghgghgR12ahghy4:varsar59r64r24r5hg";
    public static var _SHADER: hxsl.SharedShader;

    public var color__: h3d.Vector;
    public var factor__: Float;

    public function new(color: Int, factor: Float) {
        this.factor__ = 0.0;
        this.color__ = new h3d.Vector();
        super();
        this.color__ = new h3d.Vector((color >> 16 & 255) * 0.00392156862745098, (color >> 8 & 255) * 0.00392156862745098, (color & 255) * 0.00392156862745098, (color >>> 24) * 0.00392156862745098);
        this.factor__ = factor;
    }

    public override function updateConstants(globals: hxsl.Globals): Void {
        this.constBits = 0;
        super.updateConstantsFinal(globals);
    }

    public override function getParamValue(index: Int): Dynamic {
        switch (index) {
            case 0:
                return this.color__;
            case 1:
                return this.factor__;
            default:
                return null;
        }
    }

    public override function getParamFloatValue(index: Int): Float {
        if (index == 1) {
            return this.factor__;
        }
        return 0.0;
    }
}
