// This file has been completely decompiled.
package shader;

class Foggy extends hxsl.Shader {
    public static var SRC: String = "oy4:namey12:shader.Foggyy4:funsaoy3:retjy9:hxsl.Type:0:0y4:kindjy17:hxsl.FunctionKind:1:0y3:refoR0y8:fragmenty2:idi-292R5jy12:hxsl.VarKind:6:0y4:typejR4:14:1aoR3r3y4:argsahghgy4:exproy1:poy3:mini490y3:maxi976y4:filey23:src%2Fshader%2FFoggy.hxgy1:tr3y1:ejy13:hxsl.TExprDef:4:1aoR14oR15i496R16i539R17R18gR19r3R20jR21:7:2oR0y6:baseUVR9i-293R5jR10:4:0R11jR4:5:2i2jy12:hxsl.VecType:1:0goR14oR15i509R16i538R17R18gR19r19R20jR21:5:3jy16:haxe.macro.Binop:1:0oR14oR15i509R16i528R17R18gR19jR4:5:2i2r18R20jR21:9:2oR14oR15i509R16i525R17R18gR19jR4:5:2i4r18R20jR21:1:1oR0y16:absolutePositionR9i-291R5r17R11r28ggajy14:hxsl.Component:0:0jR26:1:0hgoR14oR15i531R16i538R17R18gR19jR4:5:2i2r18R20jR21:1:1oR0y7:uvScaleR9i-282R5jR10:2:0R11r37ggggoR14oR15i544R16i618R17R18gR19r3R20jR21:7:2oR0y2:irR9i-294R5r17R11jR4:3:0goR14oR15i553R16i617R17R18gR19r46R20jR21:9:2oR14oR15i553R16i615R17R18gR19jR4:5:2i4r18R20jR21:8:2oR14oR15i553R16i560R17R18gR19jR4:14:1aoR3r51R12aoR0y1:_R11jR4:10:0goR0y2:uvR11jR4:5:2i2r18ghghR20jR21:2:1jy12:hxsl.TGlobal:33:0gaoR14oR15i553R16i560R17R18gR19r58R20jR21:1:1oR0y7:textureR9i-281R5r39R11r58ggoR14oR15i565R16i614R17R18gR19jR4:5:2i2r18R20jR21:5:3jR24:0:0oR14oR15i565R16i579R17R18gR19r19R20jR21:5:3jR24:2:0oR14oR15i565R16i571R17R18gR19r19R20jR21:1:1r16goR14oR15i574R16i579R17R18gR19r46R20jR21:1:1oR0y5:scaleR9i-287R5r39R11r46gggoR14oR15i582R16i614R17R18gR19jR4:5:2i2r18R20jR21:5:3r22oR14oR15i582R16i594R17R18gR19r46R20jR21:5:3r22oR14oR15i582R16i586R17R18gR19r46R20jR21:1:1oR0y4:timeR9i-280R5jR10:0:0R11r46ggoR14oR15i589R16i594R17R18gR19r46R20jR21:1:1oR0y5:speedR9i-286R5r39R11r46gggoR14oR15i597R16i614R17R18gR19r86R20jR21:8:2oR14oR15i597R16i601R17R18gR19jR4:14:1ahR20jR21:2:1jR31:38:0gaoR14oR15i602R16i607R17R18gR19r46R20jR21:0:1jy10:hxsl.Const:3:1d-0.6goR14oR15i609R16i613R17R18gR19r46R20jR21:0:1jR36:3:1d1ghggghgar32hggoR14oR15i623R16i697R17R18gR19r3R20jR21:7:2oR0y2:igR9i-295R5r17R11r46goR14oR15i632R16i696R17R18gR19r46R20jR21:9:2oR14oR15i632R16i694R17R18gR19r51R20jR21:8:2oR14oR15i632R16i639R17R18gR19jR4:14:1aoR3r51R12aoR0R29R11r58gr59hghR20jR21:2:1r62gaoR14oR15i632R16i639R17R18gR19r58R20jR21:1:1r67goR14oR15i644R16i693R17R18gR19jR4:5:2i2r18R20jR21:5:3r72oR14oR15i644R16i658R17R18gR19r19R20jR21:5:3r75oR14oR15i644R16i650R17R18gR19r19R20jR21:1:1r16goR14oR15i653R16i658R17R18gR19r46R20jR21:1:1r81ggoR14oR15i661R16i693R17R18gR19jR4:5:2i2r18R20jR21:5:3r22oR14oR15i661R16i673R17R18gR19r46R20jR21:5:3r22oR14oR15i661R16i665R17R18gR19r46R20jR21:1:1r91goR14oR15i668R16i673R17R18gR19r46R20jR21:1:1r96ggoR14oR15i676R16i693R17R18gR19r156R20jR21:8:2oR14oR15i676R16i680R17R18gR19r104R20jR21:2:1r105gaoR14oR15i682R16i686R17R18gR19r46R20jR21:0:1jR36:3:1d0.07goR14oR15i688R16i692R17R18gR19r46R20jR21:0:1jR36:3:1d0.38ghggghgar33hggoR14oR15i704R16i724R17R18gR19r3R20jR21:7:2oR0y9:intensityR9i-296R5r17R11r46goR14oR15i720R16i723R17R18gR19r46R20jR21:0:1jR36:3:1d0ggoR14oR15i729R16i899R17R18gR19r3R20jR21:18:3oR14oR15i735R16i741R17R18gR19jR4:1:0R20jR21:3:1oR14oR15i736R16i740R17R18gR19r199R20jR21:1:1oR0y4:modey10:qualifiersajy17:hxsl.VarQualifier:0:1nhR9i-283R5r39R11r199gggaoy6:valuesaoR14oR15i754R16i755R17R18gR19r199R20jR21:0:1jR36:2:1zghR13oR14oR15i749R16i784R17R18gR19r3R20jR21:4:1aoR14oR15i759R16i784R17R18gR19r46R20jR21:5:3jR24:4:0oR14oR15i759R16i768R17R18gR19r46R20jR21:1:1r189goR14oR15i771R16i784R17R18gR19r46R20jR21:5:3r75oR14oR15i771R16i780R17R18gR19r46R20jR21:3:1oR14oR15i772R16i779R17R18gR19r46R20jR21:5:3r72oR14oR15i772R16i774R17R18gR19r46R20jR21:1:1r45goR14oR15i777R16i779R17R18gR19r46R20jR21:1:1r125gggoR14oR15i783R16i784R17R18gR19r46R20jR21:0:1jR36:3:1i2ggghggoR42aoR14oR15i796R16i797R17R18gR19r199R20jR21:0:1jR36:2:1i1ghR13oR14oR15i791R16i820R17R18gR19r3R20jR21:4:1aoR14oR15i801R16i820R17R18gR19r46R20jR21:5:3r219oR14oR15i801R16i810R17R18gR19r46R20jR21:1:1r189goR14oR15i813R16i820R17R18gR19r46R20jR21:5:3r22oR14oR15i813R16i815R17R18gR19r46R20jR21:1:1r45goR14oR15i818R16i820R17R18gR19r46R20jR21:1:1r125ggghggoR42aoR14oR15i832R16i833R17R18gR19r199R20jR21:0:1jR36:2:1i2ghR13oR14oR15i827R16i860R17R18gR19r3R20jR21:4:1aoR14oR15i837R16i860R17R18gR19r46R20jR21:5:3r219oR14oR15i837R16i846R17R18gR19r46R20jR21:1:1r189goR14oR15i849R16i860R17R18gR19r46R20jR21:5:3jR24:3:0oR14oR15i849R16i850R17R18gR19r46R20jR21:0:1jR36:3:1i1goR14oR15i853R16i860R17R18gR19r46R20jR21:5:3r22oR14oR15i853R16i855R17R18gR19r46R20jR21:1:1r45goR14oR15i858R16i860R17R18gR19r46R20jR21:1:1r125gggghgghoR14oR15i867R16i892R17R18gR19r3R20jR21:4:1aoR14oR15i877R16i892R17R18gR19r46R20jR21:5:3r219oR14oR15i877R16i886R17R18gR19r46R20jR21:1:1r189goR14oR15i889R16i892R17R18gR19r46R20jR21:0:1jR36:3:1d0gghggoR14oR15i906R16i970R17R18gR19r46R20jR21:5:3jR24:20:1r22oR14oR15i906R16i918R17R18gR19r46R20jR21:9:2oR14oR15i906R16i916R17R18gR19jR4:5:2i4r18R20jR21:1:1oR0y10:pixelColorR9i-290R5r17R11r324ggajR26:3:0hgoR14oR15i922R16i970R17R18gR19r46R20jR21:5:3r22oR14oR15i922R16i927R17R18gR19r46R20jR21:1:1oR0y5:alphaR9i-284R5r39R11r46ggoR14oR15i930R16i970R17R18gR19r46R20jR21:8:2oR14oR15i930R16i933R17R18gR19jR4:14:1aoR3r46R12aoR0y1:xR11r46goR0y1:yR11r46goR0y1:aR11r46ghghR20jR21:2:1jR31:24:0gaoR14oR15i934R16i937R17R18gR19r46R20jR21:0:1jR36:3:1d1goR14oR15i939R16i960R17R18gR19r46R20jR21:8:2oR14oR15i939R16i942R17R18gR19jR4:14:1aoR3r46R12aoR0R47R11r46goR0y1:bR11r46ghghR20jR21:2:1jR31:8:0gaoR14oR15i943R16i952R17R18gR19r46R20jR21:1:1r189goR14oR15i954R16i959R17R18gR19r46R20jR21:1:1oR0y5:powerR9i-288R5r39R11r46gghgoR14oR15i962R16i969R17R18gR19r46R20jR21:1:1oR0y7:contribR9i-285R5r39R11r46gghggghgR12ahghy4:varsar91r67r38r202r334r377r96r81r372oR0y12:calculatedUVR9i-289R5r17R11jR4:5:2i2r18gr325r29r5hg";
    public static var _SHADER: hxsl.SharedShader;

    public var texture__: h3d.mat.Texture;
    public var uvScale__: h3d.Vector;
    public var mode__: Int;
    public var alpha__: Float;
    public var contrib__: Float;
    public var speed__: Float;
    public var scale__: Float;
    public var power__: Float;

    public function new(texture: h3d.mat.Texture) {
        this.power__ = 0.0;
        this.scale__ = 0.0;
        this.speed__ = 0.0;
        this.contrib__ = 0.0;
        this.alpha__ = 0.0;
        this.mode__ = 0;
        this.uvScale__ = new h3d.Vector();
        super();
        if (texture.wrap != h3d.mat.Wrap.Repeat) {
            throw "texture wrap whould be set on Repeat";
        }
        this.texture__ = texture;
        var uvScale__2: h3d.Vector = this.uvScale__;
        uvScale__2.x = 1.0 / texture.width;
        uvScale__2.y = 1.0 / texture.height;
        uvScale__2.z = 1.0;
        uvScale__2.w = 1.0;
        this.speed__ = 0.04;
        this.constModified = true;
        this.mode__ = 1;
        this.power__ = 2.0;
        this.scale__ = 1.0;
        this.alpha__ = 1.0;
        this.contrib__ = 1.0;
    }

    public override function updateConstants(globals: hxsl.Globals): Void {
        this.constBits = 0;
        var v: Int = this.mode__;
        if (v >>> 8 != 0) {
            throw '${"mode"} is out of range $v>${255}';
        }
        this.constBits = this.constBits | v;
        super.updateConstantsFinal(globals);
    }

    public override function getParamValue(index: Int): Dynamic {
        switch (index) {
            case 0:
                return this.texture__;
            case 1:
                return this.uvScale__;
            case 2:
                return this.mode__;
            case 3:
                return this.alpha__;
            case 4:
                return this.contrib__;
            case 5:
                return this.speed__;
            case 6:
                return this.scale__;
            case 7:
                return this.power__;
            default:
                return null;
        }
    }

    public override function getParamFloatValue(index: Int): Float {
        switch (index) {
            case 3:
                return this.alpha__;
            case 4:
                return this.contrib__;
            case 5:
                return this.speed__;
            case 6:
                return this.scale__;
            case 7:
                return this.power__;
            default:
                return 0.0;
        }
    }
}
