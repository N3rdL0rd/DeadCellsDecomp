package h3d.shader;

class AlphaMap extends hxsl.Shader {
    public static var SRC: String = "oy4:namey19:h3d.shader.AlphaMapy4:funsaoy3:retjy9:hxsl.Type:0:0y4:kindjy17:hxsl.FunctionKind:1:0y3:refoR0y8:fragmenty2:idi-342R5jy12:hxsl.VarKind:6:0y4:typejR4:14:1aoR3r3y4:argsahghgy4:exproy1:poy3:mini255y3:maxi330y4:filey136:%2Fhome%2Fplaydibuild%2FDocuments%2Fdc-mp2c%2Fclient_20260616_101923%2F.haxelib%2Fheaps%2Fgit-haxe4%2C0%2C2%2Fh3d%2Fshader%2FAlphaMap.hxgy1:tr3y1:ejy13:hxsl.TExprDef:4:1aoR14oR15i261R16i324R17R18gR19jR4:3:0R20jR21:5:3jy16:haxe.macro.Binop:20:1jR22:1:0oR14oR15i261R16i273R17R18gR19r16R20jR21:9:2oR14oR15i261R16i271R17R18gR19jR4:5:2i4jy12:hxsl.VecType:1:0R20jR21:1:1oR0y10:pixelColorR9i-338R5jR10:4:0R11r24ggajy14:hxsl.Component:3:0hgoR14oR15i277R16i324R17R18gR19r16R20jR21:9:2oR14oR15i277R16i322R17R18gR19jR4:5:2i4r23R20jR21:8:2oR14oR15i277R16i284R17R18gR19jR4:14:1aoR3r35R12aoR0y1:_R11jR4:10:0goR0y2:uvR11jR4:5:2i2r23ghghR20jR21:2:1jy12:hxsl.TGlobal:33:0gaoR14oR15i277R16i284R17R18gR19r42R20jR21:1:1oR0y7:textureR9i-339R5jR10:2:0R11r42ggoR14oR15i289R16i321R17R18gR19jR4:5:2i2r23R20jR21:5:3jR22:0:0oR14oR15i289R16i311R17R18gR19jR4:5:2i2r23R20jR21:5:3r17oR14oR15i289R16i301R17R18gR19jR4:5:2i2r23R20jR21:1:1oR0y12:calculatedUVR9i-337R5r26R11r63ggoR14oR15i304R16i311R17R18gR19jR4:5:2i2r23R20jR21:1:1oR0y7:uvScaleR9i-340R5r52R11r68gggoR14oR15i314R16i321R17R18gR19jR4:5:2i2r23R20jR21:1:1oR0y7:uvDeltaR9i-341R5r52R11r74ggghgajR25:2:0hgghgR12ahghy4:varsar64r25r51r69r75r5hg";
    public static var _SHADER: hxsl.SharedShader;

    public var texture__: h3d.mat.Texture;
    public var uvScale__: h3d.Vector;
    public var uvDelta__: h3d.Vector;

    public function new(texture: h3d.mat.Texture) {
        this.uvDelta__ = new h3d.Vector();
        this.uvScale__ = new h3d.Vector();
        super();
        var uvScale__2: h3d.Vector = this.uvScale__;
        uvScale__2.x = 1.0;
        uvScale__2.y = 1.0;
        uvScale__2.z = 0.0;
        uvScale__2.w = 1.0;
        this.texture__ = texture;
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
                return this.uvScale__;
            case 2:
                return this.uvDelta__;
            default:
                return null;
        }
    }

    public override function getParamFloatValue(index: Int): Float {
        return 0.0;
    }
}
