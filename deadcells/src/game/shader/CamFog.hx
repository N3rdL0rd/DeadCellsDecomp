// This file has been completely decompiled.
package shader;

class CamFog extends hxsl.Shader {
    public static var SRC: String = "oy4:namey13:shader.CamFogy4:funsaoy3:retjy9:hxsl.Type:0:0y4:kindjy17:hxsl.FunctionKind:1:0y3:refoR0y8:fragmenty2:idi-276R5jy12:hxsl.VarKind:6:0y4:typejR4:14:1aoR3r3y4:argsahghgy4:exproy1:poy3:mini617y3:maxi1157y4:filey24:src%2Fshader%2FCamFog.hxgy1:tr3y1:ejy13:hxsl.TExprDef:4:1aoR14oR15i622R16i665R17R18gR19r3R20jR21:7:2oR0y6:baseUVR9i-277R5jR10:4:0R11jR4:5:2i2jy12:hxsl.VecType:1:0goR14oR15i635R16i664R17R18gR19r19R20jR21:5:3jy16:haxe.macro.Binop:1:0oR14oR15i635R16i654R17R18gR19jR4:5:2i2r18R20jR21:9:2oR14oR15i635R16i651R17R18gR19jR4:5:2i4r18R20jR21:1:1oR0y16:absolutePositionR9i-274R5r17R11r28ggajy14:hxsl.Component:0:0jR26:1:0hgoR14oR15i657R16i664R17R18gR19jR4:5:2i2r18R20jR21:1:1oR0y7:uvScaleR9i-263R5jR10:2:0R11r37ggggoR14oR15i669R16i1014R17R18gR19r3R20jR21:7:2oR0y9:intensityR9i-278R5r17R11jR4:5:2i3r18goR14oR15i685R16i1013R17R18gR19r46R20jR21:8:2oR14oR15i685R16i689R17R18gR19jR4:14:1ahR20jR21:2:1jy12:hxsl.TGlobal:39:0gaoR14oR15i696R16i796R17R18gR19jR4:3:0R20jR21:9:2oR14oR15i696R16i794R17R18gR19jR4:5:2i4r18R20jR21:8:2oR14oR15i696R16i703R17R18gR19jR4:14:1aoR3r61R12aoR0y1:_R11jR4:10:0goR0y2:uvR11jR4:5:2i2r18ghghR20jR21:2:1jR29:33:0gaoR14oR15i696R16i703R17R18gR19r68R20jR21:1:1oR0y7:textureR9i-262R5r39R11r68ggoR14oR15i708R16i793R17R18gR19jR4:5:2i2r18R20jR21:5:3jR24:0:0oR14oR15i708R16i727R17R18gR19r19R20jR21:5:3jR24:2:0oR14oR15i708R16i714R17R18gR19r19R20jR21:1:1r16goR14oR15i717R16i727R17R18gR19r58R20jR21:9:2oR14oR15i717R16i725R17R18gR19jR4:5:2i4r18R20jR21:1:1oR0y8:lnParamsR9i-266R5r39R11r93ggajR26:2:0hggoR14oR15i730R16i793R17R18gR19jR4:5:2i2r18R20jR21:5:3r22oR14oR15i730R16i780R17R18gR19r102R20jR21:5:3r22oR14oR15i730R16i770R17R18gR19jR4:5:2i2r18R20jR21:3:1oR14oR15i731R16i769R17R18gR19r107R20jR21:5:3r82oR14oR15i731R16i757R17R18gR19jR4:5:2i2r18R20jR21:5:3r22oR14oR15i731R16i749R17R18gR19r112R20jR21:5:3r22oR14oR15i731R16i735R17R18gR19r58R20jR21:1:1oR0y4:timeR9i-261R5jR10:0:0R11r58ggoR14oR15i738R16i749R17R18gR19r112R20jR21:9:2oR14oR15i738R16i746R17R18gR19r93R20jR21:1:1r94gar32r33hggoR14oR15i752R16i757R17R18gR19r58R20jR21:1:1oR0y5:speedR9i-270R5r39R11r58gggoR14oR15i760R16i769R17R18gR19jR4:5:2i2r18R20jR21:1:1oR0y9:cameraPosR9i-271R5r39R11r135ggggoR14oR15i773R16i780R17R18gR19r37R20jR21:1:1r38ggoR14oR15i783R16i793R17R18gR19r58R20jR21:9:2oR14oR15i783R16i791R17R18gR19r93R20jR21:1:1r94gajR26:3:0hggghgar32hgoR14oR15i802R16i902R17R18gR19r58R20jR21:9:2oR14oR15i802R16i900R17R18gR19r61R20jR21:8:2oR14oR15i802R16i809R17R18gR19jR4:14:1aoR3r61R12aoR0R30R11r68gr69hghR20jR21:2:1r72gaoR14oR15i802R16i809R17R18gR19r68R20jR21:1:1r77goR14oR15i814R16i899R17R18gR19jR4:5:2i2r18R20jR21:5:3r82oR14oR15i814R16i833R17R18gR19r19R20jR21:5:3r85oR14oR15i814R16i820R17R18gR19r19R20jR21:1:1r16goR14oR15i823R16i833R17R18gR19r58R20jR21:9:2oR14oR15i823R16i831R17R18gR19jR4:5:2i4r18R20jR21:1:1oR0y8:lmParamsR9i-267R5r39R11r185ggar97hggoR14oR15i836R16i899R17R18gR19jR4:5:2i2r18R20jR21:5:3r22oR14oR15i836R16i886R17R18gR19r193R20jR21:5:3r22oR14oR15i836R16i876R17R18gR19jR4:5:2i2r18R20jR21:3:1oR14oR15i837R16i875R17R18gR19r198R20jR21:5:3r82oR14oR15i837R16i863R17R18gR19jR4:5:2i2r18R20jR21:5:3r22oR14oR15i837R16i855R17R18gR19r203R20jR21:5:3r22oR14oR15i837R16i841R17R18gR19r58R20jR21:1:1r117goR14oR15i844R16i855R17R18gR19r203R20jR21:9:2oR14oR15i844R16i852R17R18gR19r185R20jR21:1:1r186gar32r33hggoR14oR15i858R16i863R17R18gR19r58R20jR21:1:1r130ggoR14oR15i866R16i875R17R18gR19r135R20jR21:1:1r136gggoR14oR15i879R16i886R17R18gR19r37R20jR21:1:1r38ggoR14oR15i889R16i899R17R18gR19r58R20jR21:9:2oR14oR15i889R16i897R17R18gR19r185R20jR21:1:1r186gar150hggghgar33hgoR14oR15i908R16i1008R17R18gR19r58R20jR21:9:2oR14oR15i908R16i1006R17R18gR19r61R20jR21:8:2oR14oR15i908R16i915R17R18gR19jR4:14:1aoR3r61R12aoR0R30R11r68gr69hghR20jR21:2:1r72gaoR14oR15i908R16i915R17R18gR19r68R20jR21:1:1r77goR14oR15i920R16i1005R17R18gR19jR4:5:2i2r18R20jR21:5:3r82oR14oR15i920R16i939R17R18gR19r19R20jR21:5:3r85oR14oR15i920R16i926R17R18gR19r19R20jR21:1:1r16goR14oR15i929R16i939R17R18gR19r58R20jR21:9:2oR14oR15i929R16i937R17R18gR19jR4:5:2i4r18R20jR21:1:1oR0y8:lfParamsR9i-268R5r39R11r270ggar97hggoR14oR15i942R16i1005R17R18gR19jR4:5:2i2r18R20jR21:5:3r22oR14oR15i942R16i992R17R18gR19r278R20jR21:5:3r22oR14oR15i942R16i982R17R18gR19jR4:5:2i2r18R20jR21:3:1oR14oR15i943R16i981R17R18gR19r283R20jR21:5:3r82oR14oR15i943R16i969R17R18gR19jR4:5:2i2r18R20jR21:5:3r22oR14oR15i943R16i961R17R18gR19r288R20jR21:5:3r22oR14oR15i943R16i947R17R18gR19r58R20jR21:1:1r117goR14oR15i950R16i961R17R18gR19r288R20jR21:9:2oR14oR15i950R16i958R17R18gR19r270R20jR21:1:1r271gar32r33hggoR14oR15i964R16i969R17R18gR19r58R20jR21:1:1r130ggoR14oR15i972R16i981R17R18gR19r135R20jR21:1:1r136gggoR14oR15i985R16i992R17R18gR19r37R20jR21:1:1r38ggoR14oR15i995R16i1005R17R18gR19r58R20jR21:9:2oR14oR15i995R16i1003R17R18gR19r270R20jR21:1:1r271gar150hggghgar97hghggoR14oR15i1018R16i1070R17R18gR19r3R20jR21:7:2oR0R28R9i-279R5r17R11r58goR14oR15i1034R16i1069R17R18gR19r58R20jR21:8:2oR14oR15i1034R16i1058R17R18gR19jR4:14:1aoR3r58R12aoR0R30R11r58ghghR20jR21:2:1jR29:51:0gaoR14oR15i1034R16i1058R17R18gR19r58R20jR21:8:2oR14oR15i1034R16i1043R17R18gR19jR4:14:1aoR3r58R12aoR0R30R11r46goR0y1:bR11jR4:5:2i3r18ghghR20jR21:2:1jR29:29:0gaoR14oR15i1034R16i1043R17R18gR19r46R20jR21:1:1r45goR14oR15i1048R16i1057R17R18gR19jR4:5:2i3r18R20jR21:1:1oR0y9:lContribsR9i-269R5r39R11r363gghghggoR14oR15i1074R16i1122R17R18gR19jR4:5:2i4r18R20jR21:5:3jR24:4:0oR14oR15i1074R16i1084R17R18gR19r371R20jR21:1:1oR0y10:pixelColorR9i-273R5r17R11r371ggoR14oR15i1087R16i1122R17R18gR19r61R20jR21:8:2oR14oR15i1087R16i1090R17R18gR19jR4:14:1aoR3r61R12aoR0y1:xR11r61goR0y1:yR11r61goR0y1:aR11r58ghghR20jR21:2:1jR29:24:0gaoR14oR15i1091R16i1099R17R18gR19jR4:5:2i4r18R20jR21:1:1oR0y8:topColorR9i-264R5r39R11r393ggoR14oR15i1101R16i1109R17R18gR19jR4:5:2i4r18R20jR21:1:1oR0y8:botColorR9i-265R5r39R11r398ggoR14oR15i1111R16i1121R17R18gR19r58R20jR21:9:2oR14oR15i1111R16i1119R17R18gR19jR4:5:2i2r18R20jR21:1:1oR0y8:screenUVR9i-275R5r17R11r405ggar33hghggoR14oR15i1127R16i1152R17R18gR19r58R20jR21:5:3jR24:20:1r22oR14oR15i1127R16i1139R17R18gR19r58R20jR21:9:2oR14oR15i1127R16i1137R17R18gR19r371R20jR21:1:1r375gar150hgoR14oR15i1143R16i1152R17R18gR19r58R20jR21:1:1r331gghgR12ahghy4:varsar117r77r38r394r399r94r186r271r364r130r136oR0y12:calculatedUVR9i-272R5r17R11jR4:5:2i2r18gr375r29r406r5hg";
    public static var _SHADER: hxsl.SharedShader;

    public var texture__: h3d.mat.Texture;
    public var uvScale__: h3d.Vector;
    public var topColor__: h3d.Vector;
    public var botColor__: h3d.Vector;
    public var lnParams__: h3d.Vector;
    public var lmParams__: h3d.Vector;
    public var lfParams__: h3d.Vector;
    public var lContribs__: h3d.Vector;
    public var speed__: Float;
    public var cameraPos__: h3d.Vector;

    public function new(texture: h3d.mat.Texture) {
        this.cameraPos__ = new h3d.Vector();
        this.speed__ = 0.0;
        this.lContribs__ = new h3d.Vector();
        this.lfParams__ = new h3d.Vector();
        this.lmParams__ = new h3d.Vector();
        this.lnParams__ = new h3d.Vector();
        this.botColor__ = new h3d.Vector();
        this.topColor__ = new h3d.Vector();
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
        this.speed__ = 48.0;
        var topColor__2: h3d.Vector = this.topColor__;
        topColor__2.x = 1.0;
        topColor__2.y = 1.0;
        topColor__2.z = 1.0;
        topColor__2.w = 0.0;
        var botColor__2: h3d.Vector = this.botColor__;
        botColor__2.x = 1.0;
        botColor__2.y = 1.0;
        botColor__2.z = 1.0;
        botColor__2.w = 1.0;
        var lnParams__2: h3d.Vector = this.lnParams__;
        lnParams__2.x = 1.0;
        lnParams__2.y = 0.0;
        lnParams__2.z = 1.0;
        lnParams__2.w = 0.66;
        var lmParams__2: h3d.Vector = this.lmParams__;
        lmParams__2.x = 0.5;
        lmParams__2.y = 1.0;
        lmParams__2.z = 0.875;
        lmParams__2.w = 0.33;
        var lfParams__2: h3d.Vector = this.lfParams__;
        lfParams__2.x = -0.5;
        lfParams__2.y = -1.0;
        lfParams__2.z = 0.75;
        lfParams__2.w = 0.05;
        var lContribs__2: h3d.Vector = this.lContribs__;
        lContribs__2.x = 0.33;
        lContribs__2.y = 0.33;
        lContribs__2.z = 0.33;
        lContribs__2.w = 1.0;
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
                return this.uvScale__;
            case 2:
                return this.topColor__;
            case 3:
                return this.botColor__;
            case 4:
                return this.lnParams__;
            case 5:
                return this.lmParams__;
            case 6:
                return this.lfParams__;
            case 7:
                return this.lContribs__;
            case 8:
                return this.speed__;
            case 9:
                return this.cameraPos__;
            default:
                return null;
        }
    }

    public override function getParamFloatValue(index: Int): Float {
        if (index == 8) {
            return this.speed__;
        }
        return 0.0;
    }
}
