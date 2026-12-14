// This file has been completely decompiled.
package shader;

class DirLight extends hxsl.Shader {
    public static var SRC: String = "oy4:namey15:shader.DirLighty4:funsaoy3:retjy9:hxsl.Type:0:0y4:kindjy17:hxsl.FunctionKind:1:0y3:refoR0y8:fragmenty2:idi-892R5jy12:hxsl.VarKind:6:0y4:typejR4:14:1aoR3r3y4:argsahghgy4:exproy1:poy3:mini274y3:maxi435y4:filey26:src%2Fshader%2FDirLight.hxgy1:tr3y1:ejy13:hxsl.TExprDef:4:1aoR14oR15i280R16i339R17R18gR19r3R20jR21:7:2oR0y6:normalR9i-893R5jR10:4:0R11jR4:5:2i3jy12:hxsl.VecType:1:0goR14oR15i293R16i338R17R18gR19r19R20jR21:9:2oR14oR15i293R16i334R17R18gR19jR4:5:2i3r18R20jR21:8:2oR14oR15i293R16i305R17R18gR19jR4:14:1aoR3r24R12aoR0y5:valueR11jR4:5:2i4r18ghghR20jR21:2:1jy12:hxsl.TGlobal:55:0gaoR14oR15i306R16i333R17R18gR19r31R20jR21:8:2oR14oR15i306R16i319R17R18gR19jR4:14:1aoR3r31R12aoR0y1:_R11jR4:10:0goR0y2:uvR11jR4:5:2i2r18ghghR20jR21:2:1jR25:33:0gaoR14oR15i306R16i319R17R18gR19r44R20jR21:1:1oR0R22R9i-887y6:parentoR0y6:screenR9i-886R5jR10:0:0R11jR4:13:1ar53hgR5r55R11r44ggoR14oR15i324R16i332R17R18gR19jR4:5:2i2r18R20jR21:1:1oR0y8:screenUVR9i-889R5r17R11r61gghghgajy14:hxsl.Component:0:0jR31:1:0jR31:2:0hggoR14oR15i344R16i390R17R18gR19r3R20jR21:7:2oR0y4:diffR9i-894R5r17R11jR4:3:0goR14oR15i357R16i389R17R18gR19r75R20jR21:8:2oR14oR15i357R16i360R17R18gR19jR4:14:1aoR3r75R12aoR0y1:aR11r75goR0y1:bR11r75ghghR20jR21:2:1jR25:22:0gaoR14oR15i361R16i384R17R18gR19r75R20jR21:8:2oR14oR15i361R16i364R17R18gR19jR4:14:1aoR3r75R12aoR0R33R11r24goR0R34R11r24ghghR20jR21:2:1jR25:29:0gaoR14oR15i365R16i371R17R18gR19r19R20jR21:1:1r16goR14oR15i373R16i383R17R18gR19jR4:5:2i3r18R20jR21:6:2jy15:haxe.macro.Unop:3:0oR14oR15i374R16i383R17R18gR19r107R20jR21:1:1oR0y9:directionR9i-888R5jR10:2:0R11r107ggghgoR14oR15i386R16i388R17R18gR19r75R20jR21:0:1jy10:hxsl.Const:3:1d0ghggoR14oR15i395R16i429R17R18gR19jR4:5:2i3r18R20jR21:5:3jy16:haxe.macro.Binop:4:0oR14oR15i395R16i405R17R18gR19r124R20jR21:1:1oR0y10:lightColorR9i-891R5r17R11r124ggoR14oR15i408R16i429R17R18gR19jR4:5:2i3r18R20jR21:5:3jR38:1:0oR14oR15i408R16i422R17R18gR19r132R20jR21:9:2oR14oR15i408R16i418R17R18gR19jR4:5:2i4r18R20jR21:1:1oR0y10:pixelColorR9i-890R5r17R11r138ggar67r68r69hgoR14oR15i425R16i429R17R18gR19r75R20jR21:1:1r74ggghgR12ahghy4:varsar54r111r62r139r128r5hg";
    public static var _SHADER: hxsl.SharedShader;

    public var direction__: h3d.Vector;

    public function new() {
        this.direction__ = new h3d.Vector();
        super();
    }

    public override function updateConstants(globals: hxsl.Globals): Void {
        this.constBits = 0;
        super.updateConstantsFinal(globals);
    }

    public override function getParamValue(index: Int): Dynamic {
        if (index == 0) {
            return this.direction__;
        }
        return null;
    }

    public override function getParamFloatValue(index: Int): Float {
        return 0.0;
    }
}
