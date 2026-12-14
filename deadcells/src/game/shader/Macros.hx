// This file has been completely decompiled.
package shader;

class FowAdd extends hxsl.Shader {
    public static var SRC: String = "oy4:namey13:shader.FowAddy4:funsaoy3:retjy9:hxsl.Type:0:0y4:kindjy17:hxsl.FunctionKind:1:0y3:refoR0y8:fragmenty2:idi-334R5jy12:hxsl.VarKind:6:0y4:typejR4:14:1aoR3r3y4:argsahghgy4:exproy1:poy3:mini232y3:maxi425y4:filey25:src%2Fshader%2FMiniMap.hxgy1:tr3y1:ejy13:hxsl.TExprDef:4:1aoR14oR15i237R16i271R17R18gR19r3R20jR21:7:2oR0y3:oldR9i-335R5jR10:4:0R11jR4:3:0goR14oR15i247R16i270R17R18gR19r18R20jR21:9:2oR14oR15i247R16i268R17R18gR19jR4:5:2i4jy12:hxsl.VecType:1:0R20jR21:8:2oR14oR15i247R16i254R17R18gR19jR4:14:1aoR3r24R12aoR0y1:_R11jR4:10:0goR0y2:uvR11jR4:5:2i2r23ghghR20jR21:2:1jy12:hxsl.TGlobal:33:0gaoR14oR15i247R16i254R17R18gR19r31R20jR21:1:1oR0y7:textureR9i-332R5jR10:2:0R11r31ggoR14oR15i259R16i267R17R18gR19jR4:5:2i2r23R20jR21:1:1oR0y8:screenUVR9i-331R5r17R11r45gghgajy14:hxsl.Component:0:0hggoR14oR15i275R16i332R17R18gR19r3R20jR21:7:2oR0y1:lR9i-336R5r17R11r18goR14oR15i283R16i331R17R18gR19r18R20jR21:5:3jy16:haxe.macro.Binop:2:0oR14oR15i283R16i321R17R18gR19r18R20jR21:3:1oR14oR15i284R16i320R17R18gR19r18R20jR21:5:3jR31:3:0oR14oR15i284R16i310R17R18gR19r18R20jR21:8:2oR14oR15i284R16i301R17R18gR19jR4:14:1aoR3r18R12aoR0R24R11jR4:5:2i2r23ghghR20jR21:2:1jR26:27:0gaoR14oR15i284R16i301R17R18gR19r72R20jR21:9:2oR14oR15i284R16i298R17R18gR19jR4:5:2i4r23R20jR21:1:1oR0y14:spritePositionR9i-329R5r17R11r81ggar50jR29:1:0hghgoR14oR15i313R16i320R17R18gR19r18R20jR21:9:2oR14oR15i313R16i318R17R18gR19jR4:5:2i2r23R20jR21:1:1oR0y5:decayR9i-333R5r41R11r92ggar50hgggoR14oR15i324R16i331R17R18gR19r18R20jR21:9:2oR14oR15i324R16i329R17R18gR19r92R20jR21:1:1r93gar85hgggoR14oR15i336R16i357R17R18gR19r18R20jR21:5:3jR31:20:1jR31:1:0oR14oR15i336R16i348R17R18gR19r18R20jR21:9:2oR14oR15i336R16i346R17R18gR19jR4:5:2i4r23R20jR21:1:1oR0y10:pixelColorR9i-330R5r17R11r116ggar50hgoR14oR15i352R16i357R17R18gR19r18R20jR21:5:3r63oR14oR15i352R16i353R17R18gR19r18R20jR21:0:1jy10:hxsl.Const:3:1i1goR14oR15i356R16i357R17R18gR19r18R20jR21:1:1r55gggoR14oR15i362R16i398R17R18gR19r18R20jR21:5:3jR31:4:0oR14oR15i362R16i374R17R18gR19r18R20jR21:9:2oR14oR15i362R16i372R17R18gR19r116R20jR21:1:1r117gar50hgoR14oR15i377R16i398R17R18gR19r18R20jR21:8:2oR14oR15i377R16i389R17R18gR19jR4:14:1aoR3r18R12aoR0R24R11r18goR0y1:bR11r18ghghR20jR21:2:1jR26:22:0gaoR14oR15i377R16i389R17R18gR19r18R20jR21:9:2oR14oR15i377R16i387R17R18gR19r116R20jR21:1:1r117gar50hgoR14oR15i394R16i397R17R18gR19r18R20jR21:1:1r16ghggoR14oR15i403R16i420R17R18gR19r18R20jR21:5:3r134oR14oR15i403R16i415R17R18gR19r18R20jR21:9:2oR14oR15i403R16i413R17R18gR19r116R20jR21:1:1r117gajR29:3:0hgoR14oR15i418R16i420R17R18gR19r18R20jR21:0:1jR35:3:1d1gghgR12ahghy4:varsar82r117r46r40r93r5hg";
    public static var _SHADER: hxsl.SharedShader;

    public var texture__: h3d.mat.Texture;
    public var decay__: h3d.Vector;

    public function new() {
        this.decay__ = new h3d.Vector();
        super();
    }

    public function setDecay(start: Float, range: Float): Void {
        this.decay__.x = start;
        this.decay__.y = range;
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
                return this.decay__;
            default:
                return null;
        }
    }

    public override function getParamFloatValue(index: Int): Float {
        return 0.0;
    }
}

class FowApply extends hxsl.Shader {
    public static var SRC: String = "oy4:namey15:shader.FowApplyy4:funsaoy3:retjy9:hxsl.Type:0:0y4:kindjy17:hxsl.FunctionKind:1:0y3:refoR0y8:fragmenty2:idi-327R5jy12:hxsl.VarKind:6:0y4:typejR4:14:1aoR3r3y4:argsahghgy4:exproy1:poy3:mini756y3:maxi843y4:filey25:src%2Fshader%2FMiniMap.hxgy1:tr3y1:ejy13:hxsl.TExprDef:4:1aoR14oR15i761R16i815R17R18gR19r3R20jR21:7:2oR0R19R9i-328R5jR10:4:0R11jR4:5:2i4jy12:hxsl.VecType:1:0goR14oR15i769R16i814R17R18gR19r19R20jR21:8:2oR14oR15i769R16i776R17R18gR19jR4:14:1aoR3r19R12aoR0y1:_R11jR4:10:0goR0y2:uvR11jR4:5:2i2r18ghghR20jR21:2:1jy12:hxsl.TGlobal:33:0gaoR14oR15i769R16i776R17R18gR19r28R20jR21:1:1oR0y7:textureR9i-324R5jR10:2:0R11r28ggoR14oR15i781R16i813R17R18gR19jR4:5:2i2r18R20jR21:5:3jy16:haxe.macro.Binop:0:0oR14oR15i781R16i803R17R18gR19jR4:5:2i2r18R20jR21:5:3jR27:1:0oR14oR15i781R16i793R17R18gR19jR4:5:2i2r18R20jR21:1:1oR0y12:calculatedUVR9i-322R5r17R11r50ggoR14oR15i796R16i803R17R18gR19jR4:5:2i2r18R20jR21:1:1oR0y7:uvScaleR9i-325R5r38R11r55gggoR14oR15i806R16i813R17R18gR19jR4:5:2i2r18R20jR21:1:1oR0y7:uvDeltaR9i-326R5r38R11r61ggghggoR14oR15i819R16i838R17R18gR19jR4:3:0R20jR21:5:3jR27:20:1r47oR14oR15i819R16i831R17R18gR19r69R20jR21:9:2oR14oR15i819R16i829R17R18gR19jR4:5:2i4r18R20jR21:1:1oR0y10:pixelColorR9i-323R5r17R11r75ggajy14:hxsl.Component:3:0hgoR14oR15i835R16i838R17R18gR19r69R20jR21:9:2oR14oR15i835R16i836R17R18gR19r19R20jR21:1:1r16gajR32:0:0hgghgR12ahghy4:varsar51r76r37r56r62r5hg";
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

class FowText extends hxsl.Shader {
    public static var SRC: String = "oy4:namey14:shader.FowTexty4:funsaoy3:retjy9:hxsl.Type:0:0y4:kindjy17:hxsl.FunctionKind:1:0y3:refoR0y8:fragmenty2:idi-321R5jy12:hxsl.VarKind:6:0y4:typejR4:14:1aoR3r3y4:argsahghgy4:exproy1:poy3:mini1105y3:maxi1148y4:filey25:src%2Fshader%2FMiniMap.hxgy1:tr3y1:ejy13:hxsl.TExprDef:4:1aoR14oR15i1110R16i1143R17R18gR19jR4:3:0R20jR21:5:3jy16:haxe.macro.Binop:20:1jR22:1:0oR14oR15i1110R16i1122R17R18gR19r16R20jR21:9:2oR14oR15i1110R16i1120R17R18gR19jR4:5:2i4jy12:hxsl.VecType:1:0R20jR21:1:1oR0y10:pixelColorR9i-318R5jR10:4:0R11r24ggajy14:hxsl.Component:3:0hgoR14oR15i1126R16i1143R17R18gR19r16R20jR21:9:2oR14oR15i1126R16i1141R17R18gR19jR4:5:2i4r23R20jR21:8:2oR14oR15i1126R16i1133R17R18gR19jR4:14:1aoR3r35R12aoR0y1:_R11jR4:10:0goR0y2:uvR11jR4:5:2i2r23ghghR20jR21:2:1jy12:hxsl.TGlobal:33:0gaoR14oR15i1126R16i1133R17R18gR19r42R20jR21:1:1oR0y7:textureR9i-319R5jR10:2:0R11r42ggoR14oR15i1138R16i1140R17R18gR19jR4:5:2i2r23R20jR21:1:1oR0R27R9i-320R5r52R11r56gghgajR25:0:0hgghgR12ahghy4:varsar25r51r57r5hg";
    public static var _SHADER: hxsl.SharedShader;

    public var texture__: h3d.mat.Texture;
    public var uv__: h3d.Vector;

    public function new(texture: h3d.mat.Texture) {
        this.uv__ = new h3d.Vector();
        super();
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
                return this.uv__;
            default:
                return null;
        }
    }

    public override function getParamFloatValue(index: Int): Float {
        return 0.0;
    }
}
