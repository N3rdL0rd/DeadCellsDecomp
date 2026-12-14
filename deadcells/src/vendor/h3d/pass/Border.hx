package h3d.pass;

class Border extends h3d.pass.ScreenFx {
    public function new(width: Int, height: Int, size: Int = 1) {
        super(new BorderShader(), null);
        var bbuf: Array<Single> = new Array<Single>();
        if (0 < 0 && bbuf.length < 0) {
            var var13: Single = 0.0;
            bbuf[0 - 1] = var13;
        }
        bbuf.push(0.0 / width * 2.0 - 1.0);
        bbuf.push(1.0 - 0.0 / height * 2.0);
        bbuf.push(width / width * 2.0 - 1.0);
        bbuf.push(1.0 - 0.0 / height * 2.0);
        bbuf.push(0.0 / width * 2.0 - 1.0);
        bbuf.push(1.0 - size / height * 2.0);
        bbuf.push(width / width * 2.0 - 1.0);
        bbuf.push(1.0 - size / height * 2.0);
        bbuf.push(0.0 / width * 2.0 - 1.0);
        bbuf.push(1.0 - 0.0 / height * 2.0);
        bbuf.push(size / width * 2.0 - 1.0);
        bbuf.push(1.0 - 0.0 / height * 2.0);
        bbuf.push(0.0 / width * 2.0 - 1.0);
        bbuf.push(1.0 - height / height * 2.0);
        bbuf.push(size / width * 2.0 - 1.0);
        bbuf.push(1.0 - height / height * 2.0);
        bbuf.push(0.0 / width * 2.0 - 1.0);
        bbuf.push(1.0 - (height - size) / height * 2.0);
        bbuf.push(width / width * 2.0 - 1.0);
        bbuf.push(1.0 - (height - size) / height * 2.0);
        bbuf.push(0.0 / width * 2.0 - 1.0);
        bbuf.push(1.0 - height / height * 2.0);
        bbuf.push(width / width * 2.0 - 1.0);
        bbuf.push(1.0 - height / height * 2.0);
        bbuf.push((width - size) / width * 2.0 - 1.0);
        bbuf.push(1.0 - 0.0 / height * 2.0);
        bbuf.push(width / width * 2.0 - 1.0);
        bbuf.push(1.0 - 0.0 / height * 2.0);
        bbuf.push((width - size) / width * 2.0 - 1.0);
        bbuf.push(1.0 - height / height * 2.0);
        bbuf.push(width / width * 2.0 - 1.0);
        bbuf.push(1.0 - height / height * 2.0);
        this.plane = new h3d.prim.RawPrimitive(cast { vbuf: bbuf, stride: 2, quads: true }, true);
        var color__2: h3d.Vector = (cast this.shader : BorderShader).color__;
        color__2.x = 1.0;
        color__2.y = 1.0;
        color__2.z = 1.0;
        color__2.w = 1.0;
    }

    public override function dispose(): Void {
        super.dispose();
        this.plane.dispose();
    }
}

private class BorderShader extends h3d.shader.ScreenShader {
    public static var SRC: String = "oy4:namey29:h3d.pass._Border.BorderShadery4:funsaoy3:retjy9:hxsl.Type:0:0y4:kindjy17:hxsl.FunctionKind:2:0y3:refoR0y8:__init__y2:idi-1150R5jy12:hxsl.VarKind:6:0y4:typejR4:14:1aoR3r3y4:argsahghgy4:exproy1:poy3:mini330y3:maxi396y4:filey140:%2Fhome%2Fplaydibuild%2FDocuments%2Fdc-mp2c%2Fclient_20260616_101923%2F.haxelib%2Fheaps%2Fgit-haxe4%2C0%2C2%2Fh3d%2Fshader%2FScreenShader.hxgy1:tr3y1:ejy13:hxsl.TExprDef:4:1aoR14oR15i336R16i361R17R18gR19jR4:5:2i4jy12:hxsl.VecType:1:0R20jR21:5:3jy16:haxe.macro.Binop:4:0oR14oR15i336R16i348R17R18gR19r17R20jR21:1:1oR0y5:colorR9i-1146y6:parentoR0y6:outputR9i-1144R5jR10:4:0R11jR4:13:1aoR0y8:positionR9i-1145R25r22R5r23R11jR4:5:2i4r16gr21hgR5r23R11r17ggoR14oR15i351R16i361R17R18gR19jR4:5:2i4r16R20jR21:1:1oR0y10:pixelColorR9i-1147R5r23R11r31gggoR14oR15i367R16i390R17R18gR19jR4:5:2i2r16R20jR21:5:3r18oR14oR15i367R16i379R17R18gR19r37R20jR21:1:1oR0y12:calculatedUVR9i-1148R5r23R11r37ggoR14oR15i382R16i390R17R18gR19jR4:5:2i2r16R20jR21:1:1oR0y2:uvR9i-1142R25oR0y5:inputR9i-1140R5jR10:1:0R11jR4:13:1aoR0R27R9i-1141R25r46R5r47R11jR4:5:2i2r16gr45hgR5r47R11r44ggghgR12ahgoR3r3R5jR6:0:0R7oR0y6:vertexR9i-1151R5r6R11jR4:14:1aoR3r3R12ahghgR13oR14oR15i420R16i504R17R18gR19r3R20jR21:4:1aoR14oR15i426R16i498R17R18gR19r26R20jR21:5:3r18oR14oR15i426R16i441R17R18gR19r26R20jR21:1:1r25goR14oR15i444R16i498R17R18gR19jR4:5:2i4r16R20jR21:8:2oR14oR15i444R16i448R17R18gR19jR4:14:1ahR20jR21:2:1jy12:hxsl.TGlobal:40:0gaoR14oR15i449R16i465R17R18gR19jR4:3:0R20jR21:9:2oR14oR15i449R16i463R17R18gR19r50R20jR21:1:1r49gajy14:hxsl.Component:0:0hgoR14oR15i467R16i491R17R18gR19r83R20jR21:5:3jR23:1:0oR14oR15i467R16i483R17R18gR19r83R20jR21:9:2oR14oR15i467R16i481R17R18gR19r50R20jR21:1:1r49gajR34:1:0hgoR14oR15i486R16i491R17R18gR19r83R20jR21:1:1oR0y5:flipYR9i-1143R5jR10:2:0R11r83gggoR14oR15i493R16i494R17R18gR19r83R20jR21:0:1jy10:hxsl.Const:3:1zgoR14oR15i496R16i497R17R18gR19r83R20jR21:0:1jR36:3:1i1ghgghgR12ahgoR3r3R5jR6:1:0R7oR0y8:fragmentR9i-1152R5r6R11jR4:14:1aoR3r3R12ahghgR13oR14oR15i158R16i188R17y132:%2Fhome%2Fplaydibuild%2FDocuments%2Fdc-mp2c%2Fclient_20260616_101923%2F.haxelib%2Fheaps%2Fgit-haxe4%2C0%2C2%2Fh3d%2Fpass%2FBorder.hxgR19r3R20jR21:4:1aoR14oR15i164R16i182R17R38gR19r31R20jR21:5:3r18oR14oR15i164R16i174R17R38gR19r31R20jR21:1:1r32goR14oR15i177R16i182R17R38gR19jR4:5:2i4r16R20jR21:1:1oR0R24R9i-1149R5r104R11r136ggghgR12ahghy4:varsar46r103r22r32r40r137r5r58r121hg";
    public static var _SHADER: hxsl.SharedShader;

    public var color__: h3d.Vector;

    public function new() {
        this.color__ = new h3d.Vector();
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
                return this.color__;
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
