package h3d.shader;

class UVDelta extends hxsl.Shader {
    public static var SRC: String = "oy4:namey18:h3d.shader.UVDeltay4:funsaoy3:retjy9:hxsl.Type:0:0y4:kindjy17:hxsl.FunctionKind:0:0y3:refoR0y6:vertexy2:idi-1139R5jy12:hxsl.VarKind:6:0y4:typejR4:14:1aoR3r3y4:argsahghgy4:exproy1:poy3:mini191y3:maxi250y4:filey135:%2Fhome%2Fplaydibuild%2FDocuments%2Fdc-mp2c%2Fclient_20260616_101923%2F.haxelib%2Fheaps%2Fgit-haxe4%2C0%2C2%2Fh3d%2Fshader%2FUVDelta.hxgy1:tr3y1:ejy13:hxsl.TExprDef:4:1aoR14oR15i197R16i244R17R18gR19jR4:5:2i2jy12:hxsl.VecType:1:0R20jR21:5:3jy16:haxe.macro.Binop:4:0oR14oR15i197R16i209R17R18gR19r17R20jR21:1:1oR0y12:calculatedUVR9i-1138R5jR10:4:0R11r17ggoR14oR15i212R16i244R17R18gR19jR4:5:2i2r16R20jR21:5:3jR23:0:0oR14oR15i212R16i234R17R18gR19jR4:5:2i2r16R20jR21:5:3jR23:1:0oR14oR15i212R16i224R17R18gR19r17R20jR21:1:1r21goR14oR15i227R16i234R17R18gR19jR4:5:2i2r16R20jR21:1:1oR0y7:uvScaleR9i-1137R5jR10:2:0R11r37gggoR14oR15i237R16i244R17R18gR19jR4:5:2i2r16R20jR21:1:1oR0y7:uvDeltaR9i-1136R5r39R11r44gggghgR12ahghy4:varsar45r38r21r5hg";
    public static var _SHADER: hxsl.SharedShader;

    public var uvDelta__: h3d.Vector;
    public var uvScale__: h3d.Vector;

    public function new(dx: Float = 0.0, dy: Float = 0.0, sx: Float = 1.0, sy: Float = 1.0) {
        this.uvScale__ = new h3d.Vector();
        this.uvDelta__ = new h3d.Vector();
        super();
        var uvDelta__2: h3d.Vector = this.uvDelta__;
        uvDelta__2.x = dx;
        uvDelta__2.y = dy;
        uvDelta__2.z = 0.0;
        uvDelta__2.w = 1.0;
        var uvScale__2: h3d.Vector = this.uvScale__;
        uvScale__2.x = sx;
        uvScale__2.y = sy;
        uvScale__2.z = 0.0;
        uvScale__2.w = 1.0;
    }

    public override function updateConstants(globals: hxsl.Globals): Void {
        this.constBits = 0;
        super.updateConstantsFinal(globals);
    }

    public override function getParamValue(index: Int): Dynamic {
        switch (index) {
            case 0:
                return this.uvDelta__;
            case 1:
                return this.uvScale__;
            default:
                return null;
        }
    }

    public override function getParamFloatValue(index: Int): Float {
        return 0.0;
    }
}
