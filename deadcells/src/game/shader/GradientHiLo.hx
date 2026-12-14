// This file has been completely decompiled.
package shader;

class GradientHiLo extends hxsl.Shader {
    public static var SRC: String = "oy4:namey19:shader.GradientHiLoy4:funsaoy3:retjy9:hxsl.Type:3:0y4:kindjy17:hxsl.FunctionKind:3:0y3:refoR0y6:getLumy2:idi-729R5jy12:hxsl.VarKind:6:0y4:typejR4:14:1aoR3r3y4:argsaoR0y1:cR11jR4:5:2i3jy12:hxsl.VecType:1:0ghghgy4:exproy1:poy3:mini229y3:maxi296y4:filey30:src%2Fshader%2FGradientHiLo.hxgy1:tjR4:0:0y1:ejy13:hxsl.TExprDef:4:1aoR16oR17i234R18i270R19R20gR21r16R22jR23:7:2oR0y3:lumR9i-731R5jR10:4:0R11jR4:5:2i3r11goR16oR17i244R18i269R19R20gR21r22R22jR23:8:2oR16oR17i244R18i248R19R20gR21jR4:14:1ahR22jR23:2:1jy12:hxsl.TGlobal:39:0gaoR16oR17i249R18i254R19R20gR21r3R22jR23:0:1jy10:hxsl.Const:3:1d0.299goR16oR17i256R18i261R19R20gR21r3R22jR23:0:1jR26:3:1d0.587goR16oR17i263R18i268R19R20gR21r3R22jR23:0:1jR26:3:1d0.114ghggoR16oR17i274R18i291R19R20gR21r16R22jR23:12:1oR16oR17i281R18i291R19R20gR21r3R22jR23:8:2oR16oR17i281R18i282R19R20gR21jR4:14:1aoR3r3R12aoR0y1:_R11r12goR0y1:bR11jR4:5:2i3r11ghghR22jR23:2:1jR25:29:0gaoR16oR17i281R18i282R19R20gR21r12R22jR23:1:1oR0R13R9i-728R5r21R11r12ggoR16oR17i287R18i290R19R20gR21r22R22jR23:1:1r20ghgghgR12ar64hgoR3r16R5jR6:1:0R7oR0y8:fragmentR9i-730R5r6R11jR4:14:1aoR3r16R12ahghgR15oR16oR17i320R18i495R19R20gR21r16R22jR23:4:1aoR16oR17i325R18i360R19R20gR21r16R22jR23:7:2oR0y13:originalColorR9i-732R5r21R11jR4:5:2i3r11goR16oR17i345R18i359R19R20gR21r86R22jR23:9:2oR16oR17i345R18i355R19R20gR21jR4:5:2i4r11R22jR23:1:1oR0y10:pixelColorR9i-727R5r21R11r91ggajy14:hxsl.Component:0:0jR32:1:0jR32:2:0hggoR16oR17i364R18i429R19R20gR21r16R22jR23:7:2oR0y13:gradientColorR9i-733R5r21R11r57goR16oR17i384R18i428R19R20gR21r57R22jR23:8:2oR16oR17i384R18i387R19R20gR21jR4:14:1aoR3r57R12aoR0y1:xR11r57goR0y1:yR11r57goR0y1:aR11r3ghghR22jR23:2:1jR25:24:0gaoR16oR17i388R18i395R19R20gR21jR4:5:2i3r11R22jR23:1:1oR0y7:loColorR9i-724R5jR10:2:0R11r119ggoR16oR17i397R18i404R19R20gR21jR4:5:2i3r11R22jR23:1:1oR0y7:hiColorR9i-725R5r121R11r125ggoR16oR17i406R18i427R19R20gR21r3R22jR23:8:2oR16oR17i406R18i412R19R20gR21r13R22jR23:1:1r5gaoR16oR17i413R18i426R19R20gR21r86R22jR23:1:1r85ghghggoR16oR17i433R18i490R19R20gR21jR4:5:2i3r11R22jR23:5:3jy16:haxe.macro.Binop:4:0oR16oR17i433R18i447R19R20gR21r142R22jR23:9:2oR16oR17i433R18i443R19R20gR21r91R22jR23:1:1r92gar95r96r97hgoR16oR17i450R18i490R19R20gR21r57R22jR23:8:2oR16oR17i450R18i453R19R20gR21jR4:14:1ar108hR22jR23:2:1r114gaoR16oR17i454R18i467R19R20gR21r86R22jR23:1:1r85goR16oR17i469R18i482R19R20gR21r57R22jR23:1:1r102goR16oR17i484R18i489R19R20gR21r3R22jR23:1:1oR0y5:scaleR9i-726R5r121R11r3gghgghgR12ahghy4:varsar120r126r167r92r5r75hg";
    public static var _SHADER: hxsl.SharedShader;

    public var loColor__: h3d.Vector;
    public var hiColor__: h3d.Vector;
    public var scale__: Float;

    public function new(loColor: Int, hiColor: Int, scale: Null<Float> = 1.0) {
        this.scale__ = 0.0;
        this.hiColor__ = new h3d.Vector();
        this.loColor__ = new h3d.Vector();
        super();
        var loColor__2: h3d.Vector = this.loColor__;
        loColor__2.x = (loColor >> 16 & 255) / 255.0;
        loColor__2.y = (loColor >> 8 & 255) / 255.0;
        loColor__2.z = (loColor & 255) / 255.0;
        loColor__2.w = (loColor >>> 24) / 255.0;
        var hiColor__2: h3d.Vector = this.hiColor__;
        hiColor__2.x = (hiColor >> 16 & 255) / 255.0;
        hiColor__2.y = (hiColor >> 8 & 255) / 255.0;
        hiColor__2.z = (hiColor & 255) / 255.0;
        hiColor__2.w = (hiColor >>> 24) / 255.0;
        this.scale__ = cast(scale, Float);
    }

    public override function updateConstants(globals: hxsl.Globals): Void {
        this.constBits = 0;
        super.updateConstantsFinal(globals);
    }

    public override function getParamValue(index: Int): Dynamic {
        switch (index) {
            case 0:
                return this.loColor__;
            case 1:
                return this.hiColor__;
            case 2:
                return this.scale__;
            default:
                return null;
        }
    }

    public override function getParamFloatValue(index: Int): Float {
        if (index == 2) {
            return this.scale__;
        }
        return 0.0;
    }
}
