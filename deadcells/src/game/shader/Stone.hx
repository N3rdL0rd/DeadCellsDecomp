// This file has been completely decompiled.
package shader;

class Stone extends hxsl.Shader {
    public static var SRC: String = "oy4:namey12:shader.Stoney4:funsaoy3:retjy9:hxsl.Type:3:0y4:kindjy17:hxsl.FunctionKind:3:0y3:refoR0y6:getLumy2:idi-1045R5jy12:hxsl.VarKind:6:0y4:typejR4:14:1aoR3r3y4:argsaoR0y1:cR11jR4:5:2i4jy12:hxsl.VecType:1:0ghghgy4:exproy1:poy3:mini201y3:maxi272y4:filey23:src%2Fshader%2FStone.hxgy1:tjR4:0:0y1:ejy13:hxsl.TExprDef:4:1aoR16oR17i206R18i246R19R20gR21r16R22jR23:7:2oR0y3:lumR9i-1047R5jR10:4:0R11jR4:5:2i4r11goR16oR17i216R18i245R19R20gR21r22R22jR23:8:2oR16oR17i216R18i220R19R20gR21jR4:14:1ahR22jR23:2:1jy12:hxsl.TGlobal:40:0gaoR16oR17i221R18i226R19R20gR21r3R22jR23:0:1jy10:hxsl.Const:3:1d0.299goR16oR17i228R18i233R19R20gR21r3R22jR23:0:1jR26:3:1d0.587goR16oR17i235R18i240R19R20gR21r3R22jR23:0:1jR26:3:1d0.114goR16oR17i242R18i244R19R20gR21r3R22jR23:0:1jR26:3:1d0ghggoR16oR17i250R18i267R19R20gR21r16R22jR23:12:1oR16oR17i257R18i267R19R20gR21r3R22jR23:8:2oR16oR17i257R18i258R19R20gR21jR4:14:1aoR3r3R12aoR0y1:_R11r12goR0y1:bR11jR4:5:2i4r11ghghR22jR23:2:1jR25:29:0gaoR16oR17i257R18i258R19R20gR21r12R22jR23:1:1oR0R13R9i-1044R5r21R11r12ggoR16oR17i263R18i266R19R20gR21r22R22jR23:1:1r20ghgghgR12ar68hgoR3r16R5jR6:1:0R7oR0y8:fragmentR9i-1046R5r6R11jR4:14:1aoR3r16R12ahghgR15oR16oR17i296R18i451R19R20gR21r16R22jR23:4:1aoR16oR17i301R18i342R19R20gR21jR4:5:2i3r11R22jR23:5:3jy16:haxe.macro.Binop:4:0oR16oR17i301R18i315R19R20gR21r89R22jR23:9:2oR16oR17i301R18i311R19R20gR21jR4:5:2i4r11R22jR23:1:1oR0y10:pixelColorR9i-1041R5r21R11r95ggajy14:hxsl.Component:0:0jR32:1:0jR32:2:0hgoR16oR17i318R18i342R19R20gR21jR4:5:2i3r11R22jR23:8:2oR16oR17i318R18i322R19R20gR21jR4:14:1ahR22jR23:2:1jR25:39:0gaoR16oR17i323R18i341R19R20gR21r3R22jR23:8:2oR16oR17i323R18i329R19R20gR21r13R22jR23:1:1r5gaoR16oR17i330R18i340R19R20gR21r95R22jR23:1:1r96ghghggoR16oR17i351R18i409R19R20gR21jR4:5:2i3r11R22jR23:5:3r90oR16oR17i351R18i365R19R20gR21r127R22jR23:9:2oR16oR17i351R18i361R19R20gR21r95R22jR23:1:1r96gar99r100r101hgoR16oR17i368R18i409R19R20gR21jR4:5:2i3r11R22jR23:5:3jR30:0:0oR16oR17i368R18i403R19R20gR21r137R22jR23:3:1oR16oR17i369R18i402R19R20gR21r137R22jR23:5:3jR30:1:0oR16oR17i369R18i391R19R20gR21r137R22jR23:3:1oR16oR17i370R18i390R19R20gR21r137R22jR23:5:3jR30:3:0oR16oR17i370R18i384R19R20gR21r137R22jR23:9:2oR16oR17i370R18i380R19R20gR21r95R22jR23:1:1r96gar99r100r101hgoR16oR17i387R18i390R19R20gR21r3R22jR23:0:1jR26:3:1d0.5gggoR16oR17i394R18i402R19R20gR21r3R22jR23:1:1oR0y8:contrastR9i-1043R5jR10:2:0R11r3ggggoR16oR17i406R18i409R19R20gR21r3R22jR23:0:1jR26:3:1d0.5gggoR16oR17i418R18i446R19R20gR21jR4:5:2i3r11R22jR23:5:3jR30:20:1r138oR16oR17i418R18i432R19R20gR21r177R22jR23:9:2oR16oR17i418R18i428R19R20gR21r95R22jR23:1:1r96gar99r100r101hgoR16oR17i436R18i446R19R20gR21r3R22jR23:1:1oR0y10:brightnessR9i-1042R5r165R11r3ggghgR12ahghy4:varsar96r188r164r5r79hg";
    public static var _SHADER: hxsl.SharedShader;

    public var brightness__: Float;
    public var contrast__: Float;

    public function new(contrast: Float, brightness: Float) {
        this.contrast__ = 0.0;
        this.brightness__ = 0.0;
        super();
        this.brightness__ = brightness / 10.0;
        this.contrast__ = Math.max(0.0, contrast);
    }

    public override function updateConstants(globals: hxsl.Globals): Void {
        this.constBits = 0;
        super.updateConstantsFinal(globals);
    }

    public override function getParamValue(index: Int): Dynamic {
        switch (index) {
            case 0:
                return this.brightness__;
            case 1:
                return this.contrast__;
            default:
                return null;
        }
    }

    public override function getParamFloatValue(index: Int): Float {
        switch (index) {
            case 0:
                return this.brightness__;
            case 1:
                return this.contrast__;
            default:
                return 0.0;
        }
    }
}
