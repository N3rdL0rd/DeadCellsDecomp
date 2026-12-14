// This file has been completely decompiled.
package shader;

class NormalMap extends hxsl.Shader {
    public static var SRC: String = "oy4:namey16:shader.NormalMapy4:funsaoy3:retjy9:hxsl.Type:0:0y4:kindjy17:hxsl.FunctionKind:1:0y3:refoR0y8:fragmenty2:idi-257R5jy12:hxsl.VarKind:6:0y4:typejR4:14:1aoR3r3y4:argsahghgy4:exproy1:poy3:mini228y3:maxi438y4:filey27:src%2Fshader%2FNormalMap.hxgy1:tr3y1:ejy13:hxsl.TExprDef:4:1aoR14oR15i234R16i289R17R18gR19jR4:5:2i2jy12:hxsl.VecType:1:0R20jR21:5:3jy16:haxe.macro.Binop:4:0oR14oR15i234R16i248R17R18gR19r17R20jR21:9:2oR14oR15i234R16i245R17R18gR19jR4:5:2i3r16R20jR21:1:1oR0y11:pixelNormalR9i-255R5jR10:4:0R11r23ggajy14:hxsl.Component:0:0jR25:1:0hgoR14oR15i251R16i289R17R18gR19jR4:5:2i2r16R20jR21:5:3jR23:3:0oR14oR15i251R16i284R17R18gR19r33R20jR21:5:3jR23:1:0oR14oR15i251R16i279R17R18gR19r33R20jR21:9:2oR14oR15i251R16i276R17R18gR19jR4:5:2i4r16R20jR21:8:2oR14oR15i251R16i258R17R18gR19jR4:14:1aoR3r42R12aoR0y1:_R11jR4:10:0goR0y2:uvR11jR4:5:2i2r16ghghR20jR21:2:1jy12:hxsl.TGlobal:33:0gaoR14oR15i251R16i258R17R18gR19r49R20jR21:1:1oR0y7:textureR9i-253R5jR10:2:0R11r49ggoR14oR15i263R16i275R17R18gR19jR4:5:2i2r16R20jR21:1:1oR0y12:calculatedUVR9i-256R5r25R11r63gghgar28r29hgoR14oR15i282R16i284R17R18gR19jR4:3:0R20jR21:0:1jy10:hxsl.Const:3:1d2ggoR14oR15i287R16i289R17R18gR19r71R20jR21:0:1jR31:3:1d1gggoR14oR15i295R16i339R17R18gR19jR4:5:2i3r16R20jR21:5:3r18oR14oR15i295R16i310R17R18gR19r83R20jR21:9:2oR14oR15i295R16i306R17R18gR19r23R20jR21:1:1r24gar28r29jR25:2:0hgoR14oR15i313R16i339R17R18gR19jR4:5:2i3r16R20jR21:8:2oR14oR15i313R16i322R17R18gR19jR4:14:1aoR3r94R12aoR0y5:valueR11r94ghghR20jR21:2:1jR28:31:0gaoR14oR15i323R16i338R17R18gR19jR4:5:2i3r16R20jR21:9:2oR14oR15i323R16i334R17R18gR19r23R20jR21:1:1r24gar28r29r90hghggoR14oR15i345R16i406R17R18gR19r71R20jR21:5:3r18oR14oR15i345R16i358R17R18gR19r71R20jR21:9:2oR14oR15i345R16i356R17R18gR19r23R20jR21:1:1r24gar90hgoR14oR15i361R16i406R17R18gR19r71R20jR21:8:2oR14oR15i361R16i365R17R18gR19jR4:14:1aoR3r71R12aoR0R32R11r71ghghR20jR21:2:1jR28:13:0gaoR14oR15i366R16i405R17R18gR19r71R20jR21:5:3r34oR14oR15i366R16i367R17R18gR19r71R20jR21:0:1jR31:3:1i1goR14oR15i370R16i405R17R18gR19r71R20jR21:8:2oR14oR15i370R16i373R17R18gR19jR4:14:1aoR3r71R12aoR0y1:aR11r51goR0y1:bR11r51ghghR20jR21:2:1jR28:29:0gaoR14oR15i374R16i388R17R18gR19jR4:5:2i2r16R20jR21:9:2oR14oR15i374R16i385R17R18gR19r23R20jR21:1:1r24gar28r29hgoR14oR15i390R16i404R17R18gR19jR4:5:2i2r16R20jR21:9:2oR14oR15i390R16i401R17R18gR19r23R20jR21:1:1r24gar28r29hghgghggoR14oR15i412R16i432R17R18gR19r23R20jR21:5:3jR23:20:1r37oR14oR15i412R16i423R17R18gR19r23R20jR21:1:1r24goR14oR15i427R16i432R17R18gR19jR4:5:2i3r16R20jR21:1:1oR0y5:scaleR9i-254R5r59R11r183ggghgR12ahghy4:varsar58r184r24r64r5hg";
    public static var _SHADER: hxsl.SharedShader;

    public var texture__: h3d.mat.Texture;
    public var scale__: h3d.Vector;

    public function new(texture: h3d.mat.Texture) {
        this.scale__ = new h3d.Vector();
        super();
        this.texture__ = texture;
        var scale__2: h3d.Vector = this.scale__;
        scale__2.x = 1.0;
        scale__2.y = 1.0;
        scale__2.z = 1.0;
        scale__2.w = 1.0;
        this.priority = 10;
    }

    public override function updateConstants(globals: hxsl.Globals): Void {
        this.constBits = 0;
        super.updateConstantsFinal(globals);
    }

    public override function getParamValue(index: Int): Dynamic {
        switch (index) {
            case 0:
                return this.texture__;
            case 1:
                return this.scale__;
            default:
                return null;
        }
    }

    public override function getParamFloatValue(index: Int): Float {
        return 0.0;
    }
}
