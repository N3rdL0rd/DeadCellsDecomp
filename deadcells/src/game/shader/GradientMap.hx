// This file has been completely decompiled.
package shader;

class GradientMap extends hxsl.Shader {
    public static var SRC: String = "oy4:namey18:shader.GradientMapy4:funsaoy3:retjy9:hxsl.Type:3:0y4:kindjy17:hxsl.FunctionKind:3:0y3:refoR0y6:getLumy2:idi-900R5jy12:hxsl.VarKind:6:0y4:typejR4:14:1aoR3r3y4:argsaoR0y1:cR11jR4:5:2i3jy12:hxsl.VecType:1:0ghghgy4:exproy1:poy3:mini245y3:maxi315y4:filey29:src%2Fshader%2FGradientMap.hxgy1:tjR4:0:0y1:ejy13:hxsl.TExprDef:4:1aoR16oR17i251R18i287R19R20gR21r16R22jR23:7:2oR0y3:lumR9i-902R5jR10:4:0R11jR4:5:2i3r11goR16oR17i261R18i286R19R20gR21r22R22jR23:8:2oR16oR17i261R18i265R19R20gR21jR4:14:1ahR22jR23:2:1jy12:hxsl.TGlobal:39:0gaoR16oR17i266R18i271R19R20gR21r3R22jR23:0:1jy10:hxsl.Const:3:1d0.299goR16oR17i273R18i278R19R20gR21r3R22jR23:0:1jR26:3:1d0.587goR16oR17i280R18i285R19R20gR21r3R22jR23:0:1jR26:3:1d0.114ghggoR16oR17i292R18i309R19R20gR21r16R22jR23:12:1oR16oR17i299R18i309R19R20gR21r3R22jR23:8:2oR16oR17i299R18i300R19R20gR21jR4:14:1aoR3r3R12aoR0y1:_R11r12goR0y1:bR11jR4:5:2i3r11ghghR22jR23:2:1jR25:29:0gaoR16oR17i299R18i300R19R20gR21r12R22jR23:1:1oR0R13R9i-899R5r21R11r12ggoR16oR17i305R18i308R19R20gR21r22R22jR23:1:1r20ghgghgR12ar64hgoR3r16R5jR6:1:0R7oR0y8:fragmentR9i-901R5r6R11jR4:14:1aoR3r16R12ahghgR15oR16oR17i341R18i527R19R20gR21r16R22jR23:4:1aoR16oR17i347R18i382R19R20gR21r16R22jR23:7:2oR0y13:originalColorR9i-903R5r21R11jR4:5:2i3r11goR16oR17i367R18i381R19R20gR21r86R22jR23:9:2oR16oR17i367R18i377R19R20gR21jR4:5:2i4r11R22jR23:1:1oR0y10:pixelColorR9i-898R5r21R11r91ggajy14:hxsl.Component:0:0jR32:1:0jR32:2:0hggoR16oR17i387R18i459R19R20gR21r16R22jR23:7:2oR0y13:gradientColorR9i-904R5r21R11jR4:5:2i3r11goR16oR17i407R18i458R19R20gR21r103R22jR23:9:2oR16oR17i407R18i454R19R20gR21jR4:5:2i4r11R22jR23:8:2oR16oR17i407R18i414R19R20gR21jR4:14:1aoR3r108R12aoR0R27R11jR4:10:0goR0y2:uvR11jR4:5:2i2r11ghghR22jR23:2:1jR25:33:0gaoR16oR17i407R18i414R19R20gR21r115R22jR23:1:1oR0y7:textureR9i-895R5jR10:2:0R11r115ggoR16oR17i419R18i453R19R20gR21jR4:5:2i2r11R22jR23:8:2oR16oR17i419R18i423R19R20gR21jR4:14:1ahR22jR23:2:1jR25:38:0gaoR16oR17i424R18i445R19R20gR21r3R22jR23:8:2oR16oR17i424R18i430R19R20gR21r13R22jR23:1:1r5gaoR16oR17i431R18i444R19R20gR21r86R22jR23:1:1r85ghgoR16oR17i447R18i452R19R20gR21r3R22jR23:1:1oR0y5:ratioR9i-897R5r125R11r3gghghgar95r96r97hggoR16oR17i464R18i521R19R20gR21jR4:5:2i3r11R22jR23:5:3jy16:haxe.macro.Binop:4:0oR16oR17i464R18i478R19R20gR21r158R22jR23:9:2oR16oR17i464R18i474R19R20gR21r91R22jR23:1:1r92gar95r96r97hgoR16oR17i481R18i521R19R20gR21r57R22jR23:8:2oR16oR17i481R18i484R19R20gR21jR4:14:1aoR3r57R12aoR0y1:xR11r57goR0y1:yR11r57goR0y1:aR11r3ghghR22jR23:2:1jR25:24:0gaoR16oR17i485R18i498R19R20gR21r86R22jR23:1:1r85goR16oR17i500R18i513R19R20gR21r103R22jR23:1:1r102goR16oR17i515R18i520R19R20gR21r3R22jR23:1:1oR0y5:scaleR9i-896R5r125R11r3gghgghgR12ahghy4:varsar124r189r149r92r5r75hg";
    public static var _SHADER: hxsl.SharedShader;

    public var texture__: h3d.mat.Texture;
    public var scale__: Float;
    public var ratio__: Float;

    public function new(texture: h3d.mat.Texture, scale: Null<Float> = 1.0, ratio: Float = 0.5) {
        this.ratio__ = 0.0;
        this.scale__ = 0.0;
        super();
        this.texture__ = texture;
        this.scale__ = cast(scale, Float);
        this.ratio__ = ratio;
        this.priority = 3;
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
            case 2:
                return this.ratio__;
            default:
                return null;
        }
    }

    public override function getParamFloatValue(index: Int): Float {
        switch (index) {
            case 1:
                return this.scale__;
            case 2:
                return this.ratio__;
            default:
                return 0.0;
        }
    }
}
