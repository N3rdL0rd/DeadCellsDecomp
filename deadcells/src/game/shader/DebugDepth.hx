// This file has been completely decompiled.
package shader;

class DebugDepth extends h3d.shader.ScreenShader {
    public static var SRC: String = "oy4:namey17:shader.DebugDepthy4:funsaoy3:retjy9:hxsl.Type:0:0y4:kindjy17:hxsl.FunctionKind:2:0y3:refoR0y8:__init__y2:idi-500R5jy12:hxsl.VarKind:6:0y4:typejR4:14:1aoR3r3y4:argsahghgy4:exproy1:poy3:mini330y3:maxi396y4:filey140:%2Fhome%2Fplaydibuild%2FDocuments%2Fdc-mp2c%2Fclient_20260616_101923%2F.haxelib%2Fheaps%2Fgit-haxe4%2C0%2C2%2Fh3d%2Fshader%2FScreenShader.hxgy1:tr3y1:ejy13:hxsl.TExprDef:4:1aoR14oR15i336R16i361R17R18gR19jR4:5:2i4jy12:hxsl.VecType:1:0R20jR21:5:3jy16:haxe.macro.Binop:4:0oR14oR15i336R16i348R17R18gR19r17R20jR21:1:1oR0y5:colorR9i-496y6:parentoR0y6:outputR9i-494R5jR10:4:0R11jR4:13:1aoR0y8:positionR9i-495R25r22R5r23R11jR4:5:2i4r16gr21hgR5r23R11r17ggoR14oR15i351R16i361R17R18gR19jR4:5:2i4r16R20jR21:1:1oR0y10:pixelColorR9i-497R5r23R11r31gggoR14oR15i367R16i390R17R18gR19jR4:5:2i2r16R20jR21:5:3r18oR14oR15i367R16i379R17R18gR19r37R20jR21:1:1oR0y12:calculatedUVR9i-498R5r23R11r37ggoR14oR15i382R16i390R17R18gR19jR4:5:2i2r16R20jR21:1:1oR0y2:uvR9i-492R25oR0y5:inputR9i-490R5jR10:1:0R11jR4:13:1aoR0R27R9i-491R25r46R5r47R11jR4:5:2i2r16gr45hgR5r47R11r44ggghgR12ahgoR3r3R5jR6:0:0R7oR0y6:vertexR9i-501R5r6R11jR4:14:1aoR3r3R12ahghgR13oR14oR15i420R16i504R17R18gR19r3R20jR21:4:1aoR14oR15i426R16i498R17R18gR19r26R20jR21:5:3r18oR14oR15i426R16i441R17R18gR19r26R20jR21:1:1r25goR14oR15i444R16i498R17R18gR19jR4:5:2i4r16R20jR21:8:2oR14oR15i444R16i448R17R18gR19jR4:14:1ahR20jR21:2:1jy12:hxsl.TGlobal:40:0gaoR14oR15i449R16i465R17R18gR19jR4:3:0R20jR21:9:2oR14oR15i449R16i463R17R18gR19r50R20jR21:1:1r49gajy14:hxsl.Component:0:0hgoR14oR15i467R16i491R17R18gR19r83R20jR21:5:3jR23:1:0oR14oR15i467R16i483R17R18gR19r83R20jR21:9:2oR14oR15i467R16i481R17R18gR19r50R20jR21:1:1r49gajR34:1:0hgoR14oR15i486R16i491R17R18gR19r83R20jR21:1:1oR0y5:flipYR9i-493R5jR10:2:0R11r83gggoR14oR15i493R16i494R17R18gR19r83R20jR21:0:1jy10:hxsl.Const:3:1zgoR14oR15i496R16i497R17R18gR19r83R20jR21:0:1jR36:3:1i1ghgghgR12ahgoR3r3R5jR6:1:0R7oR0y8:fragmentR9i-502R5r6R11jR4:14:1aoR3r3R12ahghgR13oR14oR15i145R16i236R17y28:src%2Fshader%2FDebugDepth.hxgR19r3R20jR21:4:1aoR14oR15i150R16i192R17R38gR19r3R20jR21:7:2oR0y5:depthR9i-503R5r23R11r83goR14oR15i162R16i191R17R38gR19r83R20jR21:8:2oR14oR15i162R16i168R17R38gR19jR4:14:1aoR3r83R12aoR0y5:valueR11jR4:5:2i4r16ghghR20jR21:2:1jR33:53:0gaoR14oR15i169R16i190R17R38gR19r140R20jR21:8:2oR14oR15i169R16i176R17R38gR19jR4:14:1aoR3r140R12aoR0y1:_R11jR4:10:0goR0R30R11jR4:5:2i2r16ghghR20jR21:2:1jR33:33:0gaoR14oR15i169R16i176R17R38gR19r153R20jR21:1:1oR0y7:textureR9i-499R5r104R11r153ggoR14oR15i181R16i189R17R38gR19r44R20jR21:1:1r45ghghggoR14oR15i196R16i231R17R38gR19r17R20jR21:5:3r18oR14oR15i196R16i208R17R38gR19r17R20jR21:1:1r21goR14oR15i211R16i231R17R38gR19jR4:5:2i4r16R20jR21:8:2oR14oR15i211R16i215R17R38gR19r77R20jR21:2:1r78gaoR14oR15i216R16i225R17R38gR19jR4:5:2i3r16R20jR21:9:2oR14oR15i216R16i221R17R38gR19r83R20jR21:1:1r131gar88r88r88hgoR14oR15i227R16i230R17R38gR19r83R20jR21:0:1jR36:3:1d1ghgghgR12ahghy4:varsar46r103r22r32r40r162r5r58r121hg";
    public static var _SHADER: hxsl.SharedShader;

    public var texture__: h3d.mat.Texture;

    public function new() {
        super();
    }

    public override function updateConstants(globals: hxsl.Globals): Void {
        this.constBits = 0;
        super.updateConstantsFinal(globals);
    }

    public override function getParamValue(index: Int): Dynamic {
        switch (index) {
            case 0:
                return this.flipY__;
            case 1:
                return this.texture__;
            default:
                return null;
        }
    }

    public override function getParamFloatValue(index: Int): Float {
        if (index == 0) {
            return this.flipY__;
        }
        return 0.0;
    }
}
