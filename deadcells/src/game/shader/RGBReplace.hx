// This file has been completely decompiled.
package shader;

class RGBReplace extends hxsl.Shader {
    public static var SRC: String = "oy4:namey17:shader.RGBReplacey4:funsaoy3:retjy9:hxsl.Type:0:0y4:kindjy17:hxsl.FunctionKind:1:0y3:refoR0y8:fragmenty2:idi-360R5jy12:hxsl.VarKind:6:0y4:typejR4:14:1aoR3r3y4:argsahghgy4:exproy1:poy3:mini238y3:maxi368y4:filey28:src%2Fshader%2FRGBReplace.hxgy1:tr3y1:ejy13:hxsl.TExprDef:4:1aoR14oR15i243R16i335R17R18gR19jR4:5:2i3jy12:hxsl.VecType:1:0R20jR21:5:3jy16:haxe.macro.Binop:4:0oR14oR15i243R16i257R17R18gR19r17R20jR21:9:2oR14oR15i243R16i253R17R18gR19jR4:5:2i4r16R20jR21:1:1oR0y10:pixelColorR9i-359R5jR10:4:0R11r23ggajy14:hxsl.Component:0:0jR25:1:0jR25:2:0hgoR14oR15i260R16i335R17R18gR19jR4:5:2i3r16R20jR21:5:3jR23:0:0oR14oR15i260R16i309R17R18gR19jR4:5:2i3r16R20jR21:5:3r35oR14oR15i260R16i283R17R18gR19jR4:5:2i3r16R20jR21:3:1oR14oR15i261R16i282R17R18gR19r41R20jR21:5:3jR23:1:0oR14oR15i261R16i267R17R18gR19r41R20jR21:1:1oR0y6:colorRR9i-355R5jR10:2:0R11r41ggoR14oR15i270R16i282R17R18gR19jR4:3:0R20jR21:9:2oR14oR15i270R16i280R17R18gR19r23R20jR21:1:1r24gar28hgggoR14oR15i286R16i309R17R18gR19jR4:5:2i3r16R20jR21:3:1oR14oR15i287R16i308R17R18gR19r62R20jR21:5:3r44oR14oR15i287R16i293R17R18gR19r62R20jR21:1:1oR0y6:colorGR9i-356R5r48R11r62ggoR14oR15i296R16i308R17R18gR19r52R20jR21:9:2oR14oR15i296R16i306R17R18gR19r23R20jR21:1:1r24gar29hggggoR14oR15i312R16i335R17R18gR19jR4:5:2i3r16R20jR21:3:1oR14oR15i313R16i334R17R18gR19r81R20jR21:5:3r44oR14oR15i313R16i319R17R18gR19r81R20jR21:1:1oR0y6:colorBR9i-357R5r48R11r81ggoR14oR15i322R16i334R17R18gR19r52R20jR21:9:2oR14oR15i322R16i332R17R18gR19r23R20jR21:1:1r24gar30hgggggoR14oR15i340R16i363R17R18gR19jR4:5:2i3r16R20jR21:5:3jR23:20:1r44oR14oR15i340R16i354R17R18gR19r101R20jR21:9:2oR14oR15i340R16i350R17R18gR19r23R20jR21:1:1r24gar28r29r30hgoR14oR15i358R16i363R17R18gR19r52R20jR21:1:1oR0y5:powerR9i-358R5r48R11r52ggghgR12ahghy4:varsar47r67r86r112r24r5hg";
    public static var _SHADER: hxsl.SharedShader;

    public var colorR__: h3d.Vector;
    public var colorG__: h3d.Vector;
    public var colorB__: h3d.Vector;
    public var power__: Float;

    public function new(colorR: Int, colorG: Null<Int>, colorB: Null<Int>) {
        this.power__ = 0.0;
        this.colorB__ = new h3d.Vector();
        this.colorG__ = new h3d.Vector();
        this.colorR__ = new h3d.Vector();
        super();
        var colorR__2: h3d.Vector = this.colorR__;
        colorR__2.x = (colorR >> 16 & 255) / 255.0;
        colorR__2.y = (colorR >> 8 & 255) / 255.0;
        colorR__2.z = (colorR & 255) / 255.0;
        colorR__2.w = (colorR >>> 24) / 255.0;
        var colorG__2: h3d.Vector = this.colorG__;
        var var48: Int = cast(colorG, Int);
        colorG__2.x = (var48 >> 16 & 255) / 255.0;
        colorG__2.y = (var48 >> 8 & 255) / 255.0;
        colorG__2.z = (var48 & 255) / 255.0;
        colorG__2.w = (var48 >>> 24) / 255.0;
        var colorB__2: h3d.Vector = this.colorB__;
        var var73: Int = cast(colorB, Int);
        colorB__2.x = (var73 >> 16 & 255) / 255.0;
        colorB__2.y = (var73 >> 8 & 255) / 255.0;
        colorB__2.z = (var73 & 255) / 255.0;
        colorB__2.w = (var73 >>> 24) / 255.0;
        this.power__ = 1.0;
    }

    public override function updateConstants(globals: hxsl.Globals): Void {
        this.constBits = 0;
        super.updateConstantsFinal(globals);
    }

    public override function getParamValue(index: Int): Dynamic {
        switch (index) {
            case 0:
                return this.colorR__;
            case 1:
                return this.colorG__;
            case 2:
                return this.colorB__;
            case 3:
                return this.power__;
            default:
                return null;
        }
    }

    public override function getParamFloatValue(index: Int): Float {
        if (index == 3) {
            return this.power__;
        }
        return 0.0;
    }
}
