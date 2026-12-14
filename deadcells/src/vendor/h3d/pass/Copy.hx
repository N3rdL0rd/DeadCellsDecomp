package h3d.pass;

class Copy extends h3d.pass.ScreenFx {
    public function new() {
        super(new CopyShader(), null);
    }

    public static function run(from: h3d.mat.Texture, to: h3d.mat.Texture, blend: h2d.BlendMode, pass: hxd.impl.Serializable.Pass): Void {
        var engine: h3d.Engine = h3d.Engine.CURRENT;
        if (to != null && from != null && (blend == null || blend == h2d.BlendMode.None) && pass == null && engine.driver.copyTexture(from, to)) {
            return;
        }
        var inst: h3d.pass.Copy = (cast engine.resCache.get(h3d.pass.Copy) : h3d.pass.Copy);
        if (inst == null) {
            inst = new h3d.pass.Copy();
            engine.resCache.set(h3d.pass.Copy, inst);
        }
        inst.apply(from, to, blend, pass, null);
    }

    public function apply(from: h3d.mat.Texture, to: h3d.mat.Texture, blend: h2d.BlendMode, customPass: hxd.impl.Serializable.Pass, layer: Null<Int>): Void {
        var var9: Int;
        var var16: h2d.BlendMode;
        if (to != null) {
            var engine: h3d.Engine = super.get_engine();
            if (layer != null) {
                var9 = cast(layer, Int);
            } else {
                var9 = 0;
            }
            engine.pushTarget(to, var9);
        }
        (cast this.shader : CopyShader).texture__ = from;
        if (customPass != null) {
            var old: hxd.impl.Serializable.Pass = this.pass;
            this.pass = customPass;
            if (blend != null) {
                this.pass.setBlendMode(blend);
            }
            var h: hxsl.ShaderList = this.shaders;
            while (h.next != null) {
                h = h.next;
            }
            h.next = this.pass.shaders;
            super.render();
            this.pass = old;
            h.next = null;
        } else {
            var pass2: hxd.impl.Serializable.Pass = this.pass;
            if (blend == null) {
                var16 = h2d.BlendMode.None;
            } else {
                var16 = blend;
            }
            pass2.setBlendMode(var16);
            super.render();
        }
        (cast this.shader : CopyShader).texture__ = null;
        if (to != null) {
            super.get_engine().popTarget();
        }
    }
}

private class CopyShader extends h3d.shader.ScreenShader {
    public static var SRC: String = "oy4:namey25:h3d.pass._Copy.CopyShadery4:funsaoy3:retjy9:hxsl.Type:0:0y4:kindjy17:hxsl.FunctionKind:2:0y3:refoR0y8:__init__y2:idi-973R5jy12:hxsl.VarKind:6:0y4:typejR4:14:1aoR3r3y4:argsahghgy4:exproy1:poy3:mini330y3:maxi396y4:filey140:%2Fhome%2Fplaydibuild%2FDocuments%2Fdc-mp2c%2Fclient_20260616_101923%2F.haxelib%2Fheaps%2Fgit-haxe4%2C0%2C2%2Fh3d%2Fshader%2FScreenShader.hxgy1:tr3y1:ejy13:hxsl.TExprDef:4:1aoR14oR15i336R16i361R17R18gR19jR4:5:2i4jy12:hxsl.VecType:1:0R20jR21:5:3jy16:haxe.macro.Binop:4:0oR14oR15i336R16i348R17R18gR19r17R20jR21:1:1oR0y5:colorR9i-969y6:parentoR0y6:outputR9i-967R5jR10:4:0R11jR4:13:1aoR0y8:positionR9i-968R25r22R5r23R11jR4:5:2i4r16gr21hgR5r23R11r17ggoR14oR15i351R16i361R17R18gR19jR4:5:2i4r16R20jR21:1:1oR0y10:pixelColorR9i-970R5r23R11r31gggoR14oR15i367R16i390R17R18gR19jR4:5:2i2r16R20jR21:5:3r18oR14oR15i367R16i379R17R18gR19r37R20jR21:1:1oR0y12:calculatedUVR9i-971R5r23R11r37ggoR14oR15i382R16i390R17R18gR19jR4:5:2i2r16R20jR21:1:1oR0y2:uvR9i-965R25oR0y5:inputR9i-963R5jR10:1:0R11jR4:13:1aoR0R27R9i-964R25r46R5r47R11jR4:5:2i2r16gr45hgR5r47R11r44ggghgR12ahgoR3r3R5jR6:0:0R7oR0y6:vertexR9i-974R5r6R11jR4:14:1aoR3r3R12ahghgR13oR14oR15i420R16i504R17R18gR19r3R20jR21:4:1aoR14oR15i426R16i498R17R18gR19r26R20jR21:5:3r18oR14oR15i426R16i441R17R18gR19r26R20jR21:1:1r25goR14oR15i444R16i498R17R18gR19jR4:5:2i4r16R20jR21:8:2oR14oR15i444R16i448R17R18gR19jR4:14:1ahR20jR21:2:1jy12:hxsl.TGlobal:40:0gaoR14oR15i449R16i465R17R18gR19jR4:3:0R20jR21:9:2oR14oR15i449R16i463R17R18gR19r50R20jR21:1:1r49gajy14:hxsl.Component:0:0hgoR14oR15i467R16i491R17R18gR19r83R20jR21:5:3jR23:1:0oR14oR15i467R16i483R17R18gR19r83R20jR21:9:2oR14oR15i467R16i481R17R18gR19r50R20jR21:1:1r49gajR34:1:0hgoR14oR15i486R16i491R17R18gR19r83R20jR21:1:1oR0y5:flipYR9i-966R5jR10:2:0R11r83gggoR14oR15i493R16i494R17R18gR19r83R20jR21:0:1jy10:hxsl.Const:3:1zgoR14oR15i496R16i497R17R18gR19r83R20jR21:0:1jR36:3:1i1ghgghgR12ahgoR3r3R5jR6:1:0R7oR0y8:fragmentR9i-975R5r6R11jR4:14:1aoR3r3R12ahghgR13oR14oR15i358R16i408R17y130:%2Fhome%2Fplaydibuild%2FDocuments%2Fdc-mp2c%2Fclient_20260616_101923%2F.haxelib%2Fheaps%2Fgit-haxe4%2C0%2C2%2Fh3d%2Fpass%2FCopy.hxgR19r3R20jR21:4:1aoR14oR15i364R16i402R17R38gR19r31R20jR21:5:3r18oR14oR15i364R16i374R17R38gR19r31R20jR21:1:1r32goR14oR15i377R16i402R17R38gR19jR4:5:2i4r16R20jR21:8:2oR14oR15i377R16i384R17R38gR19jR4:14:1aoR3r136R12aoR0y1:_R11jR4:10:0goR0R30R11jR4:5:2i2r16ghghR20jR21:2:1jR33:33:0gaoR14oR15i377R16i384R17R38gR19r143R20jR21:1:1oR0y7:textureR9i-972R5r104R11r143ggoR14oR15i389R16i401R17R38gR19r37R20jR21:1:1r40ghgghgR12ahghy4:varsar46r103r22r32r40r152r5r58r121hg";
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
