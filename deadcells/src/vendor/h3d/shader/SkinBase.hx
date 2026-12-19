package h3d.shader;

class SkinBase extends hxsl.Shader {
    public static var SRC: String = "oy4:namey19:h3d.shader.SkinBasey4:funsahy4:varsaoR0y16:relativePositiony2:idi-142y4:kindjy12:hxsl.VarKind:4:0y4:typejy9:hxsl.Type:5:2i3jy12:hxsl.VecType:1:0goR0y19:transformedPositionR5i-143R6r4R8jR9:5:2i3r5goR0y17:transformedNormalR5i-144R6r4R8jR9:5:2i3r5goR0y8:MaxBonesy10:qualifiersajy17:hxsl.VarQualifier:0:1nhR5i-145R6jR7:2:0R8jR9:1:0goR0y13:bonesMatrixesR14ajR15:8:0hR5i-146R6r14R8jR9:15:2jR9:8:0jy13:hxsl.SizeDecl:1:1r11ghg";
    public static var _SHADER: hxsl.SharedShader;

    public var MaxBones__: Int;
    public var bonesMatrixes__: Array<h3d.Matrix>;

    public function new() {
        this.bonesMatrixes__ = new Array();
        this.MaxBones__ = 0;
        super();
        this.constModified = true;
        this.MaxBones__ = 34;
    }

    public override function updateConstants(globals: hxsl.Globals): Void {
        this.constBits = 0;
        var v: Int = this.MaxBones__;
        if (v >>> 8 != 0) {
            throw 'MaxBones is out of range $v>${255}';
        }
        this.constBits = this.constBits | v;
        super.updateConstantsFinal(globals);
    }

    public override function getParamValue(index: Int): Dynamic {
        switch (index) {
            case 0:
                return this.MaxBones__;
            case 1:
                return this.bonesMatrixes__;
            default:
                return null;
        }
    }

    public override function getParamFloatValue(index: Int): Float {
        return 0.0;
    }
}
