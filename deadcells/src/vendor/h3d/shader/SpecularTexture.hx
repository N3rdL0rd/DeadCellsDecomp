package h3d.shader;

class SpecularTexture extends hxsl.Shader {
    public static var SRC: String = "oy4:namey26:h3d.shader.SpecularTexturey4:funsaoy3:retjy9:hxsl.Type:0:0y4:kindjy17:hxsl.FunctionKind:1:0y3:refoR0y8:fragmenty2:idi-43R5jy12:hxsl.VarKind:6:0y4:typejR4:14:1aoR3r3y4:argsahghgy4:exproy1:poy3:mini203y3:maxi257y4:filey143:%2Fhome%2Fplaydibuild%2FDocuments%2Fdc-mp2c%2Fclient_20260616_101923%2F.haxelib%2Fheaps%2Fgit-haxe4%2C0%2C2%2Fh3d%2Fshader%2FSpecularTexture.hxgy1:tr3y1:ejy13:hxsl.TExprDef:4:1aoR14oR15i209R16i251R17R18gR19jR4:5:2i3jy12:hxsl.VecType:1:0R20jR21:5:3jy16:haxe.macro.Binop:20:1jR23:1:0oR14oR15i209R16i218R17R18gR19r17R20jR21:1:1oR0y9:specColorR9i-42R5jR10:4:0R11r17ggoR14oR15i222R16i251R17R18gR19jR4:5:2i3r16R20jR21:9:2oR14oR15i222R16i247R17R18gR19jR4:5:2i4r16R20jR21:8:2oR14oR15i222R16i229R17R18gR19jR4:14:1aoR3r30R12aoR0y1:_R11jR4:10:0goR0y2:uvR11jR4:5:2i2r16ghghR20jR21:2:1jy12:hxsl.TGlobal:33:0gaoR14oR15i222R16i229R17R18gR19r37R20jR21:1:1oR0y7:textureR9i-40R5jR10:2:0R11r37ggoR14oR15i234R16i246R17R18gR19jR4:5:2i2r16R20jR21:1:1oR0y12:calculatedUVR9i-41R5r23R11r51gghgajy14:hxsl.Component:0:0jR30:1:0jR30:2:0hgghgR12ahghy4:varsar46r52r22r5hg";
    public static var _SHADER: hxsl.SharedShader;

    public var texture__: h3d.mat.Texture;

    public function new(tex: h3d.mat.Texture) {
        super();
        this.texture__ = tex;
    }

    public override function updateConstants(globals: hxsl.Globals): Void {
        this.constBits = 0;
        super.updateConstantsFinal(globals);
    }

    public override function getParamValue(index: Int): Dynamic {
        if (index == 0) {
            return this.texture__;
        }
        return null;
    }

    public override function getParamFloatValue(index: Int): Float {
        return 0.0;
    }
}
