// This file has been completely decompiled.
package en.mob.boss.mamaTick;

import tool.skill.OldSkill;
import level.LevelDisp;
import level.disp.SwampHeart;
import libs.heaps.HParticle;
import shader.GlowKey;
class TickArm implements hxbit.Serializable implements spine.AnimationStateListener {
    public static var _atks: std.Array<String>;
    public static var __clid: Int = hxbit.Serializer.registerClass(en.mob.boss.mamaTick.TickArm);

    public var rx: Float;
    public var ry: Float;
    public var mama: en.mob.boss.MamaTick;
    public var anim: spine.SpineAnimation;
    public var glowShader: GlowKey;
    public var __uid: Int;

    public function new(mama: en.mob.boss.MamaTick, rx: Float, ry: Float, isBack: Bool = false) {
        var img: hxd.res.Image;
        var var61: Float;
        var var90: Int;
        var var95: Float;
        var var96: Float;
        var skin2: spine.Skin;
        var index3: Int = 0;
        var name5: String = null;
        var keyPool2: spine.support.utils.Pool = cast null;
        var var31: Dynamic = null;
        var var105: spine.Skin.Key = cast null;
        var var534: Int = 0;
        var var94: Int = 0;
        var charCodeAt2: Null<Int> = null;
        var var537: Int = 0;
        var var111: Int = 0;
        var var112: Float = 0.0;
        var var563: spine.Skin;
        var var121: spine.support.utils.AttachmentMap.Entry<spine.Skin.Key, spine.attachments.Attachment>;
        var var106: spine.Skin.Key;
        var var124: Bool;
        var var122: spine.Skin.Key;
        var value2: Dynamic;
        var mesh3: spine.attachments.MeshAttachment;
        var var610: Float;
        var var130: Float = 0.0;
        var var611: Float;
        var var132: Float = 0.0;
        var var123: Bool = false;
        var var133: Float = 0.0;
        var name8: String = null;
        var findSlot4: spine.SlotData = cast null;
        var var102: CrashlinkStructs.Rec14778 = cast null;
        var name9: String = null;
        var size2: Int = 0;
        var attachmentTimeline: spine.Animation.AttachmentTimeline = cast null;
        var index4: Int = 0;
        var var698: Int = 0;
        var var144: CrashlinkStructs.Rec14778 = cast null;
        var string22: String = null;
        var frames2: std.Array<Float> = null;
        var attachmentNames2: std.Array<Dynamic> = null;
        var next2: CrashlinkStructs.Rec14778 = cast null;
        var frames3: std.Array<Float> = null;
        var size3: Int = 0;
        var colorTimeline: spine.Animation.ColorTimeline = cast null;
        var index5: Int = 0;
        var var721: Int = 0;
        var var722: CrashlinkStructs.Rec14778 = cast null;
        var string23: String = null;
        var valueOf4: spine.support.graphics.Color = cast null;
        var var730: Int = 0;
        var frames4: std.Array<Float> = null;
        var frames5: std.Array<Float> = null;
        var frames6: std.Array<Float> = null;
        var frames7: std.Array<Float> = null;
        var frames8: std.Array<Float> = null;
        var get8: CrashlinkStructs.Rec14778 = cast null;
        var var136: Float = 0.0;
        var var150: Float = 0.0;
        var next3: CrashlinkStructs.Rec14778 = cast null;
        var curves2: std.Array<Float> = null;
        var size4: Int = 0;
        var twoColorTimeline: spine.Animation.TwoColorTimeline = cast null;
        var index6: Int = 0;
        var var800: Int = 0;
        var var801: CrashlinkStructs.Rec14778 = cast null;
        var string24: String = null;
        var valueOf5: spine.support.graphics.Color = cast null;
        var string25: String = null;
        var valueOf6: spine.support.graphics.Color = cast null;
        var var813: Int = 0;
        var frames9: std.Array<Float> = null;
        var frames10: std.Array<Float> = null;
        var frames11: std.Array<Float> = null;
        var frames12: std.Array<Float> = null;
        var frames13: std.Array<Float> = null;
        var frames14: std.Array<Float> = null;
        var frames15: std.Array<Float> = null;
        var frames16: std.Array<Float> = null;
        var get9: CrashlinkStructs.Rec14778 = cast null;
        var var149: Float = 0.0;
        var var151: Float = 0.0;
        var var153: Float = 0.0;
        var next4: CrashlinkStructs.Rec14778 = cast null;
        var curves3: std.Array<Float> = null;
        var next5: CrashlinkStructs.Rec14778 = cast null;
        var next6: CrashlinkStructs.Rec14778 = cast null;
        var name10: String = null;
        var findBone9: spine.BoneData = cast null;
        var var919: CrashlinkStructs.Rec14778 = cast null;
        var name11: String = null;
        var size5: Int = 0;
        var rotateTimeline: spine.Animation.RotateTimeline = cast null;
        var index7: Int = 0;
        var var924: Int = 0;
        var var925: CrashlinkStructs.Rec14778 = cast null;
        var var931: Int = 0;
        var frames17: std.Array<Float> = null;
        var frames18: std.Array<Float> = null;
        var get3: CrashlinkStructs.Rec14778 = cast null;
        var var152: Float = 0.0;
        var var154: Float = 0.0;
        var var157: Float = 0.0;
        var next7: CrashlinkStructs.Rec14778 = cast null;
        var curves4: std.Array<Float> = null;
        var var981: spine.Animation.TranslateTimeline = cast null;
        var size6: Int = 0;
        var translateTimeline: spine.Animation.TranslateTimeline = cast null;
        var index8: Int = 0;
        var var986: Int = 0;
        var var987: CrashlinkStructs.Rec14778 = cast null;
        var var158: Float = 0.0;
        var var163: Float = 0.0;
        var var995: Int = 0;
        var frames19: std.Array<Float> = null;
        var get10: CrashlinkStructs.Rec14778 = cast null;
        var var164: Float = 0.0;
        var var165: Float = 0.0;
        var var170: Float = 0.0;
        var var172: Float = 0.0;
        var next8: CrashlinkStructs.Rec14778 = cast null;
        var curves5: std.Array<Float> = null;
        var var155: Float = 0.0;
        var next9: CrashlinkStructs.Rec14778 = cast null;
        var next10: CrashlinkStructs.Rec14778 = cast null;
        var name12: String = null;
        var findIkConstraint2: spine.IkConstraintData = cast null;
        var size7: Int = 0;
        var ikConstraintTimeline: spine.Animation.IkConstraintTimeline = cast null;
        var animDataIkConstraints2: std.Array<spine.IkConstraintData> = null;
        var indexOf2: Int = 0;
        var var1066: Int = 0;
        var var1067: CrashlinkStructs.Rec14778 = cast null;
        var var1074: Int = 0;
        var var1075: Int = 0;
        var frames20: std.Array<Float> = null;
        var frames21: std.Array<Float> = null;
        var get11: CrashlinkStructs.Rec14778 = cast null;
        var var159: Float = 0.0;
        var var173: Float = 0.0;
        var next11: CrashlinkStructs.Rec14778 = cast null;
        var curves6: std.Array<Float> = null;
        var var171: Float = 0.0;
        var next12: CrashlinkStructs.Rec14778 = cast null;
        var name13: String = null;
        var findTransformConstraint2: spine.TransformConstraintData = cast null;
        var size8: Int = 0;
        var transformConstraintTimeline: spine.Animation.TransformConstraintTimeline = cast null;
        var animDataTransformConstraints2: std.Array<spine.TransformConstraintData> = null;
        var indexOf3: Int = 0;
        var var1128: Int = 0;
        var var1129: CrashlinkStructs.Rec14778 = cast null;
        var var174: Float = 0.0;
        var var176: Float = 0.0;
        var var179: Float = 0.0;
        var var1145: Int = 0;
        var frames22: std.Array<Float> = null;
        var frames23: std.Array<Float> = null;
        var frames24: std.Array<Float> = null;
        var frames25: std.Array<Float> = null;
        var frames26: std.Array<Float> = null;
        var get4: CrashlinkStructs.Rec14778 = cast null;
        var var175: Float = 0.0;
        var var177: Float = 0.0;
        var var182: Float = 0.0;
        var next13: CrashlinkStructs.Rec14778 = cast null;
        var curves7: std.Array<Float> = null;
        var var181: Float = 0.0;
        var next14: CrashlinkStructs.Rec14778 = cast null;
        var name14: String = null;
        var findPathConstraint2: spine.PathConstraintData = cast null;
        var animDataPathConstraints2: std.Array<spine.PathConstraintData> = null;
        var indexOf4: Int = 0;
        var var1225: CrashlinkStructs.Rec14778 = cast null;
        var name15: String = null;
        var pathConstraintMixTimeline: spine.Animation.PathConstraintMixTimeline = cast null;
        var var1288: CrashlinkStructs.Rec14778 = cast null;
        var var187: Float = 0.0;
        var var1297: Int = 0;
        var frames28: std.Array<Float> = null;
        var get12: CrashlinkStructs.Rec14778 = cast null;
        var var185: Float = 0.0;
        var var194: Float = 0.0;
        var var195: Float = 0.0;
        var var197: Float = 0.0;
        var next16: CrashlinkStructs.Rec14778 = cast null;
        var curves9: std.Array<Float> = null;
        var pathConstraintSpacingTimeline: spine.Animation.PathConstraintSpacingTimeline = cast null;
        var var1230: spine.Animation.PathConstraintPositionTimeline = cast null;
        var pathConstraintPositionTimeline: spine.Animation.PathConstraintPositionTimeline = cast null;
        var var183: CrashlinkStructs.Rec14778 = cast null;
        var var1238: Int = 0;
        var frames27: std.Array<Float> = null;
        var get5: CrashlinkStructs.Rec14778 = cast null;
        var var184: Float = 0.0;
        var var186: Float = 0.0;
        var var188: Float = 0.0;
        var next15: CrashlinkStructs.Rec14778 = cast null;
        var curves8: std.Array<Float> = null;
        var next17: CrashlinkStructs.Rec14778 = cast null;
        var next18: CrashlinkStructs.Rec14778 = cast null;
        var name16: String = null;
        var findSkin2: spine.Skin = cast null;
        var var1361: CrashlinkStructs.Rec14778 = cast null;
        var name17: String = null;
        var findSlot5: spine.SlotData = cast null;
        var var1368: CrashlinkStructs.Rec14778 = cast null;
        var index9: Int = 0;
        var name18: String = null;
        var lookup4: spine.Skin.Key = cast null;
        var charCodeAt3: Null<Int> = null;
        var var1383: Int = 0;
        var lookup5: spine.Skin.Key = cast null;
        var var1392: std.Array<spine.support.utils.AttachmentMap.Entry<spine.Skin.Key, spine.attachments.Attachment>> = null;
        var var1393: spine.attachments.Attachment = cast null;
        var length4: Int = 0;
        var var1397: spine.support.utils.AttachmentMap.Entry<spine.Skin.Key, spine.attachments.Attachment> = null;
        var var1399: spine.Skin.Key = cast null;
        var var205: Bool = false;
        var var1400: spine.Skin.Key = cast null;
        var value3: Dynamic = null;
        var var206: spine.attachments.VertexAttachment = cast null;
        var bones6: std.Array<Int> = null;
        var var1411: Bool = false;
        var vertices3: std.Array<Float> = null;
        var size9: Int = 0;
        var deformTimeline: spine.Animation.DeformTimeline = cast null;
        var index10: Int = 0;
        var var1417: Int = 0;
        var var193: CrashlinkStructs.Rec14778 = cast null;
        var get6: CrashlinkStructs.Rec14778 = cast null;
        var var1420: Int = 0;
        var var1422: std.Array<Float> = null;
        var var1428: std.Array<Float> = null;
        var var1429: Int = 0;
        var var1431: std.Array<Float> = null;
        var asFloatArray2: std.Array<Float> = null;
        var var212: std.Array<Float> = null;
        var var213: std.Array<Float> = null;
        var size: Int = 0;
        var var1442: Int = 0;
        var size10: Int = 0;
        var var1444: Int = 0;
        var var1448: Int = 0;
        var frames29: std.Array<Float> = null;
        var frameVertices2: std.Array<Dynamic> = null;
        var get7: CrashlinkStructs.Rec14778 = cast null;
        var float2: Float = 0.0;
        var var198: Float = 0.0;
        var var201: Float = 0.0;
        var next19: CrashlinkStructs.Rec14778 = cast null;
        var curves10: std.Array<Float> = null;
        var max2: Float = 0.0;
        var next20: CrashlinkStructs.Rec14778 = cast null;
        var next21: CrashlinkStructs.Rec14778 = cast null;
        var next22: CrashlinkStructs.Rec14778 = cast null;
        var size11: Int = 0;
        var drawOrderTimeline: spine.Animation.DrawOrderTimeline = cast null;
        var animDataSlots3: std.Array<spine.SlotData> = null;
        var slotsLength: Int = 0;
        var var1520: CrashlinkStructs.Rec14778 = cast null;
        var var1521: std.Array<Int> = null;
        var get13: CrashlinkStructs.Rec14778 = cast null;
        var var1524: Int = 0;
        var var1529: std.Array<Int> = null;
        var var1531: Int = 0;
        var var1537: Int = 0;
        var size12: Int = 0;
        var var1546: Int = 0;
        var var1551: std.Array<Int> = null;
        var var1553: Int = 0;
        var var1559: Int = 0;
        var var1560: Int = 0;
        var var1561: CrashlinkStructs.Rec14778 = cast null;
        var string26: String = null;
        var findSlot6: spine.SlotData = cast null;
        var var1573: Int = 0;
        var var1574: Int = 0;
        var var1579: Int = 0;
        var int3: Int = 0;
        var next23: CrashlinkStructs.Rec14778 = cast null;
        var var1591: Int = 0;
        var var1592: Int = 0;
        var var1598: Int = 0;
        var var1614: Int = 0;
        var frames30: std.Array<Float> = null;
        var drawOrders2: std.Array<Dynamic> = null;
        var next24: CrashlinkStructs.Rec14778 = cast null;
        var frames31: std.Array<Float> = null;
        var size13: Int = 0;
        var eventTimeline: spine.Animation.EventTimeline = cast null;
        var var1640: Int = 0;
        var var1641: CrashlinkStructs.Rec14778 = cast null;
        var string27: String = null;
        var findEvent2: spine.EventData = cast null;
        var event2: spine.Event = cast null;
        var stringValue2: String = null;
        var string28: String = null;
        var var1661: Int = 0;
        var frames32: std.Array<Float> = null;
        var time2: Float = 0.0;
        var events2: std.Array<Dynamic> = null;
        var next25: CrashlinkStructs.Rec14778 = cast null;
        var frames33: std.Array<Float> = null;
        var var229: h2d.Object<Dynamic>;
        var var234: spine.AnimationState.TrackEntry;
        var queue2: spine.AnimationState.EventQueue;
        var queue3: spine.AnimationState.EventQueue;
        var var1742: spine.AnimationState.TrackEntry;
        var queue4: spine.AnimationState.EventQueue;
        var objects2: std.Array<Dynamic>;
        var var1751: spine.AnimationState.TrackEntry;
        var queue5: spine.AnimationState.EventQueue;
        var objects3: std.Array<Dynamic>;
        var var1781: Float;
        var length6: Int;
        var var241: spine.support.utils.AnimationStateMap.Entry_AnimationStateMap<spine.AnimationStateData.AnimationStateDataKey>;
        var var240: spine.AnimationStateData.AnimationStateDataKey;
        var var242: spine.AnimationState.TrackEntry;
        var queue6: spine.AnimationState.EventQueue;
        var var1863: Int;
        var var1866: spine.AnimationState.TrackEntry;
        var var1870: Int;
        var var1878: Int;
        var var1886: Int;
        var var1893: Int;
        var var1898: spine.AnimationState;
        var var1903: Int;
        var var1908: spine.AnimationState;
        var var1913: Int;
        var var1919: Int;
        var var1922: spine.Event;
        var var1925: Int;
        var var6: Int = hxbit.Serializer.SEQ << 24;
        var var8: Int = hxbit.Serializer.UID + 1;
        hxbit.Serializer.UID = var8;
        var6 = var6 | var8;
        this.__uid = var6;
        this.mama = mama;
        this.rx = rx;
        this.ry = ry;
        if (isBack) {
            img = (cast hxd.Res.get_loader().loadCache("anims/mama_arms_back/skeleton.png", hxd.res.Image) : hxd.res.Image);
        } else {
            img = (cast hxd.Res.get_loader().loadCache("anims/mama_arms/skeleton.png", hxd.res.Image) : hxd.res.Image);
        }
        var satlas: hxd.res.Resource = hxd.Res.get_loader().loadCache("anims/mama_arms/skeleton.satlas", hxd.res.Resource);
        var animLoader: spine.HeapsTextureLoader = new spine.HeapsTextureLoader(null, img.toTile());
        var animAtlasData: String = satlas.entry.getText();
        var skeletonJson: spine.SkeletonJson = new spine.SkeletonJson(new spine.attachments.AtlasAttachmentLoader(new spine.support.graphics.TextureAtlas(animAtlasData, animLoader)));
        skeletonJson.scale = 0.7;
        var jsonFile: hxd.res.Resource = hxd.Res.get_loader().loadCache("anims/mama_arms/skeleton.json", hxd.res.Resource);
        var handle: spine.HeapsSkeletonFileHandle = new spine.HeapsSkeletonFileHandle(null, jsonFile);
        if (handle == null) {
            throw new spine.support.error.IllegalArgumentException("file cannot be null.");
        }
        var scale2: Float = skeletonJson.scale;
        var animData: spine.SkeletonData = new spine.SkeletonData();
        animData.name = spine.support.extensions.FileExtensions.nameWithoutExtension(handle);
        var parse2: spine.support.utils.JsonValue = (new spine.support.utils.JsonReader()).parse(handle);
        var get2: CrashlinkStructs.Rec14778 = parse2.get("skeleton");
        if (get2 != null) {
            animData.hash = get2.getString("hash", null);
            animData.version = get2.getString("spine", null);
            animData.width = get2.getFloat("width", cast 0);
            animData.height = get2.getFloat("height", cast 0);
            animData.fps = get2.getFloat("fps", cast 30);
            animData.imagesPath = get2.getString("images", null);
        }
        var var37: CrashlinkStructs.Rec14778 = parse2.getChild("bones");
        while (var37 != null) {
            var var44: spine.BoneData = null;
            var string2: String = var37.getString("parent", null);
            if (string2 != null) {
                var findBone2: spine.BoneData = animData.findBone(string2);
                var44 = findBone2;
                if (findBone2 == null) {
                    throw new spine.support.utils.SerializationException("Parent bone not found: " + string2, null);
                }
            }
            var animDataBones: std.Array<spine.BoneData> = cast animData.bones;
            var6 = animData.bones.length;
            var string3: String = var37.getString("name", null);
            var boneData: spine.BoneData = new spine.BoneData(var6, string3, var44);
            var var49: Float = cast 0;
            var49 = var37.getFloat("length", var49);
            var49 *= scale2;
            boneData.length = var49;
            var var50: Float = cast 0;
            var50 = var37.getFloat("x", var50);
            var50 *= scale2;
            boneData.x = var50;
            var var51: Float = cast 0;
            var51 = var37.getFloat("y", var51);
            var51 *= scale2;
            boneData.y = var51;
            var var52: Float = cast 0;
            var52 = var37.getFloat("rotation", var52);
            boneData.rotation = var52;
            var var53: Float = cast 1;
            var53 = var37.getFloat("scaleX", var53);
            boneData.scaleX = var53;
            var var54: Float = cast 1;
            var54 = var37.getFloat("scaleY", var54);
            boneData.scaleY = var54;
            var var55: Float = cast 0;
            var55 = var37.getFloat("shearX", var55);
            boneData.shearX = var55;
            var var56: Float = cast 0;
            var56 = var37.getFloat("shearY", var56);
            boneData.shearY = var56;
            var string4: String = var37.getString("transform", "normal");
            var8 = switch (string4) {
                case "noRotationOrReflection": 2;
                case "noScale": 3;
                case "noScaleOrReflection": 4;
                case "normal": 0;
                case "onlyTranslation": 1;
                default: 0;
            }
            boneData.transformMode = var8;
            var string5: String = var37.getString("color", null);
            if (string5 != null) {
                var color2: spine.support.graphics.Color = boneData.color;
                var valueOf2: spine.support.graphics.Color = spine.support.graphics.Color.valueOf(string5);
                var61 = valueOf2.r;
                color2.r = var61;
                var61 = valueOf2.g;
                color2.g = var61;
                var61 = valueOf2.b;
                color2.b = var61;
                var61 = valueOf2.a;
                color2.a = var61;
            }
            var animDataBones2: std.Array<spine.BoneData> = cast animData.bones;
            var8 = animData.bones.push(boneData);
            var37 = var37.get_next();
        }
        var var319: CrashlinkStructs.Rec14778 = parse2.getChild("slots");
        while (var319 != null) {
            var string6: String = var319.getString("name", null);
            var string7: String = var319.getString("bone", null);
            var findBone3: spine.BoneData = animData.findBone(string7);
            if (findBone3 == null) {
                throw new spine.support.utils.SerializationException("Slot bone not found: " + string7, null);
            }
            var animDataSlots: std.Array<spine.SlotData> = cast animData.slots;
            var6 = animData.slots.length;
            var slotData: spine.SlotData = new spine.SlotData(var6, string6, findBone3);
            var string8: String = var319.getString("color", null);
            if (string8 != null) {
                var color3: spine.support.graphics.Color = slotData.color;
                var valueOf3: spine.support.graphics.Color = spine.support.graphics.Color.valueOf(string8);
                var61 = valueOf3.r;
                color3.r = var61;
                var61 = valueOf3.g;
                color3.g = var61;
                var61 = valueOf3.b;
                color3.b = var61;
                var61 = valueOf3.a;
                color3.a = var61;
            }
            var string9: String = var319.getString("dark", null);
            if (string9 != null) {
                slotData.darkColor = spine.support.graphics.Color.valueOf(string9);
            }
            var string10: String = var319.getString("attachment", null);
            slotData.attachmentName = string10;
            var string11: String = var319.getString("blend", "normal");
            var8 = switch (string11) {
                case "additive": 1;
                case "multiply": 2;
                case "normal": 0;
                case "screen": 3;
                default: 0;
            }
            slotData.blendMode = var8;
            var animDataSlots2: std.Array<spine.SlotData> = cast animData.slots;
            var8 = animData.slots.push(slotData);
            var319 = var319.get_next();
        }
        var var353: CrashlinkStructs.Rec14778 = parse2.getChild("ik");
        while (var353 != null) {
            var string12: String = var353.getString("name", null);
            var ikConstraintData: spine.IkConstraintData = new spine.IkConstraintData(string12);
            var6 = var353.getInt("order", 0);
            ikConstraintData.order = var6;
            var var67: CrashlinkStructs.Rec14778 = var353.getChild("bones");
            while (var67 != null) {
                var asString2: String = var67.asString();
                var findBone4: spine.BoneData = animData.findBone(asString2);
                if (findBone4 == null) {
                    throw new spine.support.utils.SerializationException("IK bone not found: " + asString2, null);
                }
                var bones3: std.Array<spine.BoneData> = cast ikConstraintData.bones;
                var8 = ikConstraintData.bones.push(findBone4);
                var67 = var67.get_next();
            }
            var string13: String = var353.getString("target", null);
            var findBone5: spine.BoneData = animData.findBone(string13);
            ikConstraintData.target = findBone5;
            if (ikConstraintData.target == null) {
                throw new spine.support.utils.SerializationException("IK target bone not found: " + string13, null);
            }
            var boolean: Bool = var353.getBoolean("bendPositive", true);
            var8 = (boolean ? 1 : -1);
            ikConstraintData.bendDirection = var8;
            var61 = cast 1;
            var61 = var353.getFloat("mix", var61);
            ikConstraintData.mix = var61;
            var animDataIkConstraints: std.Array<spine.IkConstraintData> = cast animData.ikConstraints;
            var8 = animData.ikConstraints.push(ikConstraintData);
            var353 = var353.get_next();
        }
        var var379: CrashlinkStructs.Rec14778 = parse2.getChild("transform");
        while (var379 != null) {
            var string14: String = var379.getString("name", null);
            var transformConstraintData: spine.TransformConstraintData = new spine.TransformConstraintData(string14);
            var8 = var379.getInt("order", 0);
            transformConstraintData.order = var8;
            var var386: CrashlinkStructs.Rec14778 = var379.getChild("bones");
            while (var386 != null) {
                var asString3: String = var386.asString();
                var findBone6: spine.BoneData = animData.findBone(asString3);
                if (findBone6 == null) {
                    throw new spine.support.utils.SerializationException("Transform constraint bone not found: " + asString3, null);
                }
                var bones4: std.Array<spine.BoneData> = cast transformConstraintData.bones;
                transformConstraintData.bones.push(findBone6);
                var386 = var386.get_next();
            }
            var string15: String = var379.getString("target", null);
            var findBone7: spine.BoneData = animData.findBone(string15);
            transformConstraintData.target = findBone7;
            if (transformConstraintData.target == null) {
                throw new spine.support.utils.SerializationException("Transform constraint target bone not found: " + string15, null);
            }
            var boolean2: Bool = var379.getBoolean("local", false);
            transformConstraintData.local = boolean2;
            var boolean3: Bool = var379.getBoolean("relative", false);
            transformConstraintData.relative = boolean3;
            var var76: Float = cast 0;
            var76 = var379.getFloat("rotation", var76);
            transformConstraintData.offsetRotation = var76;
            var var77: Float = cast 0;
            var77 = var379.getFloat("x", var77);
            var77 *= scale2;
            transformConstraintData.offsetX = var77;
            var var78: Float = cast 0;
            var78 = var379.getFloat("y", var78);
            var78 *= scale2;
            transformConstraintData.offsetY = var78;
            var var79: Float = cast 0;
            var79 = var379.getFloat("scaleX", var79);
            transformConstraintData.offsetScaleX = var79;
            var var80: Float = cast 0;
            var80 = var379.getFloat("scaleY", var80);
            transformConstraintData.offsetScaleY = var80;
            var var81: Float = cast 0;
            var81 = var379.getFloat("shearY", var81);
            transformConstraintData.offsetShearY = var81;
            var var82: Float = cast 1;
            var82 = var379.getFloat("rotateMix", var82);
            transformConstraintData.rotateMix = var82;
            var var83: Float = cast 1;
            var83 = var379.getFloat("translateMix", var83);
            transformConstraintData.translateMix = var83;
            var var84: Float = cast 1;
            var84 = var379.getFloat("scaleMix", var84);
            transformConstraintData.scaleMix = var84;
            var var85: Float = cast 1;
            var85 = var379.getFloat("shearMix", var85);
            transformConstraintData.shearMix = var85;
            var animDataTransformConstraints: std.Array<spine.TransformConstraintData> = cast animData.transformConstraints;
            animData.transformConstraints.push(transformConstraintData);
            var379 = var379.get_next();
        }
        var var426: CrashlinkStructs.Rec14778 = parse2.getChild("path");
        while (var426 != null) {
            var string16: String = var426.getString("name", null);
            var pathConstraintData: spine.PathConstraintData = new spine.PathConstraintData(string16);
            var int2: Int = var426.getInt("order", 0);
            pathConstraintData.order = int2;
            var var433: CrashlinkStructs.Rec14778 = var426.getChild("bones");
            while (var433 != null) {
                var asString4: String = var433.asString();
                var findBone8: spine.BoneData = animData.findBone(asString4);
                if (findBone8 == null) {
                    throw new spine.support.utils.SerializationException("Path bone not found: " + asString4, null);
                }
                var bones5: std.Array<spine.BoneData> = cast pathConstraintData.bones;
                pathConstraintData.bones.push(findBone8);
                var433 = var433.get_next();
            }
            var string17: String = var426.getString("target", null);
            var findSlot2: spine.SlotData = animData.findSlot(string17);
            pathConstraintData.target = findSlot2;
            if (pathConstraintData.target == null) {
                throw new spine.support.utils.SerializationException("Path target slot not found: " + string17, null);
            }
            var string18: String = var426.getString("positionMode", "percent");
            var var462: Int = switch (string18) {
                case "fixed": 0;
                case "percent": 1;
                default: 0;
            }
            pathConstraintData.positionMode = var462;
            var string19: String = var426.getString("spacingMode", "length");
            var90 = switch (string19) {
                case "fixed": 1;
                case "length": 0;
                case "percent": 2;
                default: 0;
            }
            pathConstraintData.spacingMode = var90;
            var string20: String = var426.getString("rotateMode", "tangent");
            var var492: Int = switch (string20) {
                case "chain": 1;
                case "chainScale": 2;
                case "tangent": 0;
                default: 0;
            }
            pathConstraintData.rotateMode = var492;
            var var92: Float = cast 0;
            var92 = var426.getFloat("rotation", var92);
            pathConstraintData.offsetRotation = var92;
            var var93: Float = cast 0;
            var93 = var426.getFloat("position", var93);
            pathConstraintData.position = var93;
            if (pathConstraintData.positionMode == 0) {
                var95 = pathConstraintData.position;
                pathConstraintData.position *= scale2;
            }
            var95 = cast 0;
            var95 = var426.getFloat("spacing", var95);
            pathConstraintData.spacing = var95;
            if (pathConstraintData.spacingMode == 0 || pathConstraintData.spacingMode == 1) {
                var96 = pathConstraintData.spacing;
                pathConstraintData.spacing *= scale2;
            }
            var96 = cast 1;
            var96 = var426.getFloat("rotateMix", var96);
            pathConstraintData.rotateMix = var96;
            var var97: Float = cast 1;
            var97 = var426.getFloat("translateMix", var97);
            pathConstraintData.translateMix = var97;
            var animDataPathConstraints: std.Array<spine.PathConstraintData> = cast animData.pathConstraints;
            animData.pathConstraints.push(pathConstraintData);
            var426 = var426.get_next();
        }
        var var515: CrashlinkStructs.Rec14778 = parse2.getChild("skins");
        while (var515 != null) {
            var name2: String = var515.get_name();
            skin2 = new spine.Skin(name2);
            var var517: CrashlinkStructs.Rec14778 = var515.get_child();
            while (var517 != null) {
                var name3: String = var517.get_name();
                var findSlot3: spine.SlotData = animData.findSlot(name3);
                if (findSlot3 == null) {
                    throw new spine.support.utils.SerializationException("Slot not found: " + var517.get_name(), null);
                }
                var var99: CrashlinkStructs.Rec14778 = var517.get_child();
                while (var99 != null) {
                    try {
                        var index2: Int = findSlot3.index;
                        var name4: String = var99.get_name();
                        var readAttachment2: spine.attachments.Attachment = skeletonJson.readAttachment(var99, skin2, index2, name4, animData);
                        if (readAttachment2 != null) {
                            index3 = findSlot3.index;
                            name5 = var99.get_name();
                            if (readAttachment2 == null) {
                                throw new spine.support.error.IllegalArgumentException("attachment cannot be null.");
                            }
                            if (index3 < 0) {
                                throw new spine.support.error.IllegalArgumentException("slotIndex must be >= 0.");
                            }
                            keyPool2 = skin2.keyPool;
                            var31 = skin2.keyPool.obtain();
                            var105 = var31;
                            if (name5 == null) {
                                throw new spine.support.error.IllegalArgumentException("name cannot be null.");
                            }
                            var105.slotIndex = index3;
                            var105.name = name5;
                            var534 = 0;
                            if (name5.length != 0) {
                                var94 = name5.length;
                                for (var107 in 0...var94) {
                                    charCodeAt2 = name5.charCodeAt(var107);
                                    var537 = (var534 << 5) - var534;
                                    var111 = cast(charCodeAt2, Int);
                                    var534 = var537 + var111;
                                    continue;
                                }
                            }
                            var112 = 31 * (31 + var534) + index3;
                            var105.hashCode = Std.int(var112);
                            (skin2.attachments : spine.support.utils.AttachmentMap.AttachmentMap).put(var105, readAttachment2);
                        }
                    } catch (var31:Dynamic) {
                        throw new spine.support.utils.SerializationException('Error reading attachment: ${var99.get_name()}, skin: ${Std.string(skin2)}', var31);
                    }
                    var99 = var99.get_next();
                }
                var517 = var517.get_next();
            }
            var animDataSkins: std.Array<spine.Skin> = cast animData.skins;
            animData.skins.push(skin2);
            if (skin2.name == "default") {
                animData.defaultSkin = skin2;
            }
            var515 = var515.get_next();
        }
        var var557: Int = 0;
        var linkedMeshesLength: Int = skeletonJson.linkedMeshes.length;
        while (var557 < linkedMeshesLength) {
            var linkedMeshes2: std.Array<spine.SkeletonJson.LinkedMesh> = cast skeletonJson.linkedMeshes;
            var var116: spine.SkeletonJson.LinkedMesh = skeletonJson.linkedMeshes[var557];
            if (var116.skin == null) {
                var563 = animData.getDefaultSkin();
            } else {
                var563 = animData.findSkin(var116.skin);
            }
            if (var563 == null) {
                var skin3: String = var116.skin;
                throw new spine.support.utils.SerializationException("Skin not found: " + var116.skin, null);
            }
            var90 = var116.slotIndex;
            var parent2: String = var116.parent;
            if (var90 < 0) {
                throw new spine.support.error.IllegalArgumentException("slotIndex must be >= 0.");
            }
            var lookup2: spine.Skin.Key = var563.lookup;
            if (parent2 == null) {
                throw new spine.support.error.IllegalArgumentException("name cannot be null.");
            }
            lookup2.slotIndex = var90;
            lookup2.name = parent2;
            var var575: Int = 0;
            var94 = parent2.length;
            if (var94 != 0) {
                var length2: Int = parent2.length;
                for (var111 in 0...length2) {
                    var575 = (var575 << 5) - var575 + cast(parent2.charCodeAt(var111), Int);
                }
            }
            var112 = 31 * (31 + var575) + var90;
            lookup2.hashCode = Std.int(var112);
            var lookup3: spine.Skin.Key = var563.lookup;
            var hashCode2: Int = lookup3.hashCode;
            var31 = var563.attachments.get(lookup3.hashCode);
            var var592: std.Array<spine.support.utils.AttachmentMap.Entry<spine.Skin.Key, spine.attachments.Attachment>> = var31;
            var var593: spine.attachments.Attachment = null;
            if (var592 != null) {
                var94 = var592.length;
                for (var595 in 0...var94) {
                    var121 = var592[var595];
                    var31 = var121.key;
                    var106 = var31;
                    if (lookup3 == null) {
                        var124 = false;
                    } else {
                        var122 = lookup3;
                        if (var106.slotIndex != var122.slotIndex) {
                            var124 = false;
                        } else {
                            var124 = var106.name == var122.name;
                        }
                    }
                    if (var124) {
                        value2 = var121.value;
                        var593 = var121.value;
                        break;
                    }
                }
            }
            if (var593 == null) {
                var parent3: String = var116.parent;
                throw new spine.support.utils.SerializationException("Parent mesh not found: " + var116.parent, null);
            }
            var mesh2: spine.attachments.MeshAttachment = var116.mesh;
            var var126: spine.attachments.MeshAttachment = (cast var593 : spine.attachments.MeshAttachment);
            mesh2.parentMesh = var126;
            if (var126 != null) {
                var bones2: std.Array<Int> = var126.bones;
                mesh2.bones = var126.bones;
                var vertices2: std.Array<Float> = var126.vertices;
                mesh2.vertices = var126.vertices;
                var regionUVs2: std.Array<Float> = var126.regionUVs;
                mesh2.regionUVs = var126.regionUVs;
                var triangles2: std.Array<Int> = var126.triangles;
                mesh2.triangles = var126.triangles;
                var hullLength2: Int = var126.hullLength;
                mesh2.hullLength = var126.hullLength;
                var worldVerticesLength2: Int = var126.worldVerticesLength;
                mesh2.worldVerticesLength = var126.worldVerticesLength;
                var edges2: std.Array<Int> = var126.edges;
                mesh2.edges = var126.edges;
                var112 = var126.width;
                mesh2.width = var112;
                var112 = var126.height;
                mesh2.height = var112;
            }
            mesh3 = var116.mesh;
            if (mesh3.region == null) {
                var610 = 0.0;
                var112 = 0.0;
                var130 = 1.0;
                var611 = 1.0;
            } else {
                var region2: spine.support.graphics.TextureRegion = mesh3.region;
                var132 = mesh3.region.u;
                var112 = var132;
                var region3: spine.support.graphics.TextureRegion = mesh3.region;
                var132 = mesh3.region.v;
                var610 = var132;
                var region4: spine.support.graphics.TextureRegion = mesh3.region;
                var132 = mesh3.region.u2;
                var132 = mesh3.region.u2 - var112;
                var611 = var132;
                var region5: spine.support.graphics.TextureRegion = mesh3.region;
                var132 = mesh3.region.v2;
                var132 = mesh3.region.v2 - var610;
                var130 = var132;
            }
            var regionUVs3: std.Array<Float> = mesh3.regionUVs;
            if (mesh3.uvs == null || mesh3.uvs.length != regionUVs3.length) {
                var length3: Int = regionUVs3.length;
                var132 = regionUVs3.length;
                var var620: Int = Std.int(var132);
                var var622: std.Array<Float> = ([] : std.Array<Float>);
                if (var132 > 0.0) {
                    var94 = var622.length;
                    if (var620 < var94) {
                        (cast var622.splice(var620, var620 - var94) : std.Array<Float>);
                    } else {
                        if (var94 < var620) {
                            while (var94 < var620) {
                                var622.push(0.0);
                                var94++;
                            }
                        }
                    }
                }
                mesh3.uvs = var622;
            }
            var uvs2: std.Array<Float> = mesh3.uvs;
            var region6: spine.support.graphics.TextureRegion = mesh3.region;
            var123 = Std.is(mesh3.region, spine.support.graphics.TextureAtlas.AtlasRegion);
            if (var123 && (cast mesh3.region : spine.support.graphics.TextureAtlas.AtlasRegion).rotate) {
                var var628: Int = 0;
                var94 = uvs2.length;
                while (var628 < var94) {
                    var111 = 1;
                    var133 = regionUVs3[var628 + 1];
                    var133 *= var611;
                    uvs2[var628] = var112 + var133;
                    var133 = regionUVs3[var628];
                    var133 *= var130;
                    uvs2[var628 + 1] = var610 + var130 - var133;
                    var628 += 2;
                }
            } else {
                var var644: Int = 0;
                var94 = uvs2.length;
                while (var644 < var94) {
                    var133 = regionUVs3[var644];
                    var133 *= var611;
                    uvs2[var644] = var112 + var133;
                    var111 = 1;
                    var133 = regionUVs3[var644 + 1];
                    var133 *= var130;
                    uvs2[var644 + 1] = var610 + var133;
                    var644 += 2;
                }
            }
            var557++;
        }
        var linkedMeshes3: std.Array<spine.SkeletonJson.LinkedMesh> = cast skeletonJson.linkedMeshes;
        linkedMeshes3.splice(0, linkedMeshes3.length);
        var var664: CrashlinkStructs.Rec14778 = parse2.getChild("events");
        while (var664 != null) {
            var name6: String = var664.get_name();
            var eventData: spine.EventData = new spine.EventData(name6);
            var90 = var664.getInt("int", 0);
            eventData.intValue = var90;
            var112 = cast 0;
            var112 = var664.getFloat("float", var112);
            eventData.floatValue = var112;
            var string21: String = var664.getString("string", "");
            eventData.stringValue = string21;
            var animDataEvents: std.Array<spine.EventData> = cast animData.events;
            animData.events.push(eventData);
            var664 = var664.get_next();
        }
        var var678: CrashlinkStructs.Rec14778 = parse2.getChild("animations");
        while (var678 != null) {
            try {
                var name7: String = var678.get_name();
                var scale3: Float = skeletonJson.scale;
                var var683: std.Array<{ function getPropertyId(): Int; function apply(a0: spine.Skeleton, a1: Float, a2: Float, a3: std.Array<Dynamic>, a4: Float, a5: Int, a6: Int): Void; }> = ([] : std.Array<{ function getPropertyId(): Int; function apply(a0: spine.Skeleton, a1: Float, a2: Float, a3: std.Array<Dynamic>, a4: Float, a5: Int, a6: Int): Void; }>);
                var var685: Float = 0.0;
                var var687: CrashlinkStructs.Rec14778 = var678.getChild("slots");
                while (var687 != null) {
                    name8 = var687.get_name();
                    findSlot4 = animData.findSlot(name8);
                    if (findSlot4 == null) {
                        throw new spine.support.utils.SerializationException("Slot not found: " + var687.get_name(), null);
                    }
                    var102 = var687.get_child();
                    while (var102 != null) {
                        name9 = var102.get_name();
                        if (name9 == "attachment") {
                            size2 = var102.get_size();
                            attachmentTimeline = new spine.Animation.AttachmentTimeline(size2);
                            index4 = findSlot4.index;
                            attachmentTimeline.slotIndex = findSlot4.index;
                            var698 = 0;
                            var144 = var102.get_child();
                            while (var144 != null) {
                                var94 = var698;
                                var698++;
                                var130 = var144.getFloat("time");
                                string22 = var144.getString("name", null);
                                frames2 = attachmentTimeline.frames;
                                attachmentTimeline.frames[var94] = var130;
                                attachmentNames2 = attachmentTimeline.attachmentNames;
                                attachmentTimeline.attachmentNames[var94] = string22;
                                next2 = var144.get_next();
                                var144 = next2;
                                continue;
                            }
                            var683.push(cast attachmentTimeline);
                            frames3 = attachmentTimeline.frames;
                            var94 = attachmentTimeline.frames.length;
                            var94 = attachmentTimeline.frames.length - 1;
                            var685 = Math.max(var685, attachmentTimeline.frames[var94]);
                        } else {
                            if (name9 == "color") {
                                size3 = var102.get_size();
                                colorTimeline = new spine.Animation.ColorTimeline(size3);
                                index5 = findSlot4.index;
                                colorTimeline.slotIndex = findSlot4.index;
                                var721 = 0;
                                var722 = var102.get_child();
                                while (var722 != null) {
                                    string23 = var722.getString("color", null);
                                    valueOf4 = spine.support.graphics.Color.valueOf(string23);
                                    var130 = var722.getFloat("time");
                                    var730 = var721 * 5;
                                    frames4 = colorTimeline.frames;
                                    colorTimeline.frames[var730] = var130;
                                    frames5 = colorTimeline.frames;
                                    var132 = valueOf4.r;
                                    frames5[var730 + 1] = var132;
                                    frames6 = colorTimeline.frames;
                                    var132 = valueOf4.g;
                                    frames6[var730 + 2] = var132;
                                    frames7 = colorTimeline.frames;
                                    var132 = valueOf4.b;
                                    frames7[var730 + 3] = var132;
                                    frames8 = colorTimeline.frames;
                                    var132 = valueOf4.a;
                                    frames8[var730 + 4] = var132;
                                    get8 = var722.get("curve");
                                    if (get8 != null) {
                                        if (get8.isString() && get8.asString() == "stepped") {
                                            colorTimeline.curves[var721 * 19] = 1.0;
                                        } else {
                                            if (get8.isArray()) {
                                                var31 = 0;
                                                var130 = get8.getFloat(var31);
                                                var31 = 1;
                                                var132 = get8.getFloat(var31);
                                                var31 = 2;
                                                var133 = get8.getFloat(var31);
                                                var31 = 3;
                                                colorTimeline.setCurve(var721, var130, var132, var133, get8.getFloat(var31));
                                            } else {
                                                var130 = get8.asFloat();
                                                var132 = cast 0;
                                                var132 = var722.getFloat("c2", var132);
                                                var136 = cast 1;
                                                var136 = var722.getFloat("c3", var136);
                                                var150 = cast 1;
                                                var150 = var722.getFloat("c4", var150);
                                                colorTimeline.setCurve(var721, var130, var132, var136, var150);
                                            }
                                        }
                                    }
                                    var721++;
                                    next3 = var722.get_next();
                                    var722 = next3;
                                    continue;
                                }
                                var683.push(cast colorTimeline);
                                curves2 = colorTimeline.curves;
                                var94 = colorTimeline.curves.length;
                                var130 = var94;
                                var130 /= 19.0;
                                var130 += 1.0;
                                var94 = Std.int(var130);
                                var94 -= 1;
                                var94 *= 5;
                                var685 = Math.max(var685, colorTimeline.frames[var94]);
                            } else {
                                if (name9 == "twoColor") {
                                    size4 = var102.get_size();
                                    twoColorTimeline = new spine.Animation.TwoColorTimeline(size4);
                                    index6 = findSlot4.index;
                                    twoColorTimeline.slotIndex = findSlot4.index;
                                    var800 = 0;
                                    var801 = var102.get_child();
                                    while (var801 != null) {
                                        string24 = var801.getString("light", null);
                                        valueOf5 = spine.support.graphics.Color.valueOf(string24);
                                        string25 = var801.getString("dark", null);
                                        valueOf6 = spine.support.graphics.Color.valueOf(string25);
                                        var130 = var801.getFloat("time");
                                        var813 = var800 * 8;
                                        frames9 = twoColorTimeline.frames;
                                        twoColorTimeline.frames[var813] = var130;
                                        frames10 = twoColorTimeline.frames;
                                        var133 = valueOf5.r;
                                        frames10[var813 + 1] = var133;
                                        frames11 = twoColorTimeline.frames;
                                        var133 = valueOf5.g;
                                        frames11[var813 + 2] = var133;
                                        frames12 = twoColorTimeline.frames;
                                        var133 = valueOf5.b;
                                        frames12[var813 + 3] = var133;
                                        frames13 = twoColorTimeline.frames;
                                        var133 = valueOf5.a;
                                        frames13[var813 + 4] = var133;
                                        frames14 = twoColorTimeline.frames;
                                        var133 = valueOf6.r;
                                        frames14[var813 + 5] = var133;
                                        frames15 = twoColorTimeline.frames;
                                        var133 = valueOf6.g;
                                        frames15[var813 + 6] = var133;
                                        frames16 = twoColorTimeline.frames;
                                        var133 = valueOf6.b;
                                        frames16[var813 + 7] = var133;
                                        get9 = var801.get("curve");
                                        if (get9 != null) {
                                            if (get9.isString() && get9.asString() == "stepped") {
                                                twoColorTimeline.curves[var800 * 19] = 1.0;
                                            } else {
                                                if (get9.isArray()) {
                                                    var31 = 0;
                                                    var130 = get9.getFloat(var31);
                                                    var31 = 1;
                                                    var133 = get9.getFloat(var31);
                                                    var31 = 2;
                                                    var149 = get9.getFloat(var31);
                                                    var31 = 3;
                                                    twoColorTimeline.setCurve(var800, var130, var133, var149, get9.getFloat(var31));
                                                } else {
                                                    var130 = get9.asFloat();
                                                    var133 = cast 0;
                                                    var133 = var801.getFloat("c2", var133);
                                                    var151 = cast 1;
                                                    var151 = var801.getFloat("c3", var151);
                                                    var153 = cast 1;
                                                    var153 = var801.getFloat("c4", var153);
                                                    twoColorTimeline.setCurve(var800, var130, var133, var151, var153);
                                                }
                                            }
                                        }
                                        var800++;
                                        next4 = var801.get_next();
                                        var801 = next4;
                                        continue;
                                    }
                                    var683.push(cast twoColorTimeline);
                                    curves3 = twoColorTimeline.curves;
                                    var94 = twoColorTimeline.curves.length;
                                    var130 = var94;
                                    var130 /= 19.0;
                                    var130 += 1.0;
                                    var94 = Std.int(var130);
                                    var94 -= 1;
                                    var94 *= 8;
                                    var685 = Math.max(var685, twoColorTimeline.frames[var94]);
                                } else {
                                    throw new spine.support.error.RuntimeException('Invalid timeline type for a slot: $name9 (${var687.get_name()})');
                                }
                            }
                        }
                        next5 = var102.get_next();
                        var102 = next5;
                        continue;
                    }
                    next6 = var687.get_next();
                    var687 = next6;
                    continue;
                }
                var var912: CrashlinkStructs.Rec14778 = var678.getChild("bones");
                while (var912 != null) {
                    name10 = var912.get_name();
                    findBone9 = animData.findBone(name10);
                    if (findBone9 == null) {
                        throw new spine.support.utils.SerializationException("Bone not found: " + var912.get_name(), null);
                    }
                    var919 = var912.get_child();
                    while (var919 != null) {
                        name11 = var919.get_name();
                        if (name11 == "rotate") {
                            size5 = var919.get_size();
                            rotateTimeline = new spine.Animation.RotateTimeline(size5);
                            index7 = findBone9.index;
                            rotateTimeline.boneIndex = findBone9.index;
                            var924 = 0;
                            var925 = var919.get_child();
                            while (var925 != null) {
                                var130 = var925.getFloat("time");
                                var149 = var925.getFloat("angle");
                                var931 = var924 << 1;
                                frames17 = rotateTimeline.frames;
                                rotateTimeline.frames[var931] = var130;
                                frames18 = rotateTimeline.frames;
                                rotateTimeline.frames[var931 + 1] = var149;
                                get3 = var925.get("curve");
                                if (get3 != null) {
                                    if (get3.isString() && get3.asString() == "stepped") {
                                        rotateTimeline.curves[var924 * 19] = 1.0;
                                    } else {
                                        if (get3.isArray()) {
                                            var31 = 0;
                                            var130 = get3.getFloat(var31);
                                            var31 = 1;
                                            var149 = get3.getFloat(var31);
                                            var31 = 2;
                                            var152 = get3.getFloat(var31);
                                            var31 = 3;
                                            rotateTimeline.setCurve(var924, var130, var149, var152, get3.getFloat(var31));
                                        } else {
                                            var130 = get3.asFloat();
                                            var149 = cast 0;
                                            var149 = var925.getFloat("c2", var149);
                                            var154 = cast 1;
                                            var154 = var925.getFloat("c3", var154);
                                            var157 = cast 1;
                                            var157 = var925.getFloat("c4", var157);
                                            rotateTimeline.setCurve(var924, var130, var149, var154, var157);
                                        }
                                    }
                                }
                                var924++;
                                next7 = var925.get_next();
                                var925 = next7;
                                continue;
                            }
                            var683.push(cast rotateTimeline);
                            curves4 = rotateTimeline.curves;
                            var94 = rotateTimeline.curves.length;
                            var130 = var94;
                            var130 /= 19.0;
                            var130 += 1.0;
                            var94 = Std.int(var130);
                            var94 -= 1;
                            var94 *= 2;
                            var685 = Math.max(var685, rotateTimeline.frames[var94]);
                        } else {
                            if (name11 != "translate" && name11 != "scale" && name11 != "shear") {
                                throw new spine.support.error.RuntimeException('Invalid timeline type for a bone: $name11 (${var912.get_name()})');
                            }
                            var130 = 1.0;
                            if (name11 == "scale") {
                                var981 = new spine.Animation.ScaleTimeline(var919.get_size());
                            } else {
                                if (name11 == "shear") {
                                    var981 = new spine.Animation.ShearTimeline(var919.get_size());
                                } else {
                                    size6 = var919.get_size();
                                    translateTimeline = new spine.Animation.TranslateTimeline(size6);
                                    var981 = translateTimeline;
                                    var130 = scale3;
                                }
                            }
                            index8 = findBone9.index;
                            var981.boneIndex = findBone9.index;
                            var986 = 0;
                            var987 = var919.get_child();
                            while (var987 != null) {
                                var152 = cast 0;
                                var152 = var987.getFloat("x", var152);
                                var158 = cast 0;
                                var158 = var987.getFloat("y", var158);
                                var163 = var987.getFloat("time");
                                var995 = var986 * 3;
                                frames19 = var981.frames;
                                var981.frames[var995] = var163;
                                var981.frames[var995 + 1] = var152 * var130;
                                var981.frames[var995 + 2] = var158 * var130;
                                get10 = var987.get("curve");
                                if (get10 != null) {
                                    if (get10.isString() && get10.asString() == "stepped") {
                                        var981.curves[var986 * 19] = 1.0;
                                    } else {
                                        if (get10.isArray()) {
                                            var31 = 0;
                                            var163 = get10.getFloat(var31);
                                            var31 = 1;
                                            var164 = get10.getFloat(var31);
                                            var31 = 2;
                                            var165 = get10.getFloat(var31);
                                            var31 = 3;
                                            var981.setCurve(var986, var163, var164, var165, get10.getFloat(var31));
                                        } else {
                                            var163 = get10.asFloat();
                                            var164 = cast 0;
                                            var164 = var987.getFloat("c2", var164);
                                            var170 = cast 1;
                                            var170 = var987.getFloat("c3", var170);
                                            var172 = cast 1;
                                            var172 = var987.getFloat("c4", var172);
                                            var981.setCurve(var986, var163, var164, var170, var172);
                                        }
                                    }
                                }
                                var986++;
                                next8 = var987.get_next();
                                var987 = next8;
                                continue;
                            }
                            var683.push(cast var981);
                            curves5 = var981.curves;
                            var94 = var981.curves.length;
                            var155 = var94;
                            var155 /= 19.0;
                            var155 += 1.0;
                            var94 = Std.int(var155);
                            var94 -= 1;
                            var94 *= 3;
                            var685 = Math.max(var685, var981.frames[var94]);
                        }
                        next9 = var919.get_next();
                        var919 = next9;
                        continue;
                    }
                    next10 = var912.get_next();
                    var912 = next10;
                    continue;
                }
                var var1060: CrashlinkStructs.Rec14778 = var678.getChild("ik");
                while (var1060 != null) {
                    name12 = var1060.get_name();
                    findIkConstraint2 = animData.findIkConstraint(name12);
                    size7 = var1060.get_size();
                    ikConstraintTimeline = new spine.Animation.IkConstraintTimeline(size7);
                    animDataIkConstraints2 = cast animData.ikConstraints;
                    indexOf2 = animData.ikConstraints.indexOf(findIkConstraint2, null);
                    ikConstraintTimeline.ikConstraintIndex = indexOf2;
                    var1066 = 0;
                    var1067 = var1060.get_child();
                    while (var1067 != null) {
                        var130 = var1067.getFloat("time");
                        var155 = cast 1;
                        var155 = var1067.getFloat("mix", var155);
                        var123 = var1067.getBoolean("bendPositive", true);
                        var1074 = (var123 ? 1 : -1);
                        var1075 = var1066 * 3;
                        frames20 = ikConstraintTimeline.frames;
                        ikConstraintTimeline.frames[var1075] = var130;
                        ikConstraintTimeline.frames[var1075 + 1] = var155;
                        frames21 = ikConstraintTimeline.frames;
                        var163 = var1074;
                        frames21[var1075 + 2] = var163;
                        get11 = var1067.get("curve");
                        if (get11 != null) {
                            if (get11.isString() && get11.asString() == "stepped") {
                                ikConstraintTimeline.curves[var1066 * 19] = 1.0;
                            } else {
                                if (get11.isArray()) {
                                    var31 = 0;
                                    var130 = get11.getFloat(var31);
                                    var31 = 1;
                                    var159 = get11.getFloat(var31);
                                    var31 = 2;
                                    var163 = get11.getFloat(var31);
                                    var31 = 3;
                                    ikConstraintTimeline.setCurve(var1066, var130, var159, var163, get11.getFloat(var31));
                                } else {
                                    var130 = get11.asFloat();
                                    var159 = cast 0;
                                    var159 = var1067.getFloat("c2", var159);
                                    var165 = cast 1;
                                    var165 = var1067.getFloat("c3", var165);
                                    var173 = cast 1;
                                    var173 = var1067.getFloat("c4", var173);
                                    ikConstraintTimeline.setCurve(var1066, var130, var159, var165, var173);
                                }
                            }
                        }
                        var1066++;
                        next11 = var1067.get_next();
                        var1067 = next11;
                        continue;
                    }
                    var683.push(cast ikConstraintTimeline);
                    curves6 = ikConstraintTimeline.curves;
                    var94 = ikConstraintTimeline.curves.length;
                    var130 = var94;
                    var130 /= 19.0;
                    var130 += 1.0;
                    var94 = Std.int(var130);
                    var94 -= 1;
                    var94 *= 3;
                    var171 = ikConstraintTimeline.frames[var94];
                    var163 = Math.max(var685, var171);
                    var685 = var163;
                    next12 = var1060.get_next();
                    var1060 = next12;
                    continue;
                }
                var var1121: CrashlinkStructs.Rec14778 = var678.getChild("transform");
                while (var1121 != null) {
                    name13 = var1121.get_name();
                    findTransformConstraint2 = animData.findTransformConstraint(name13);
                    size8 = var1121.get_size();
                    transformConstraintTimeline = new spine.Animation.TransformConstraintTimeline(size8);
                    animDataTransformConstraints2 = cast animData.transformConstraints;
                    indexOf3 = animData.transformConstraints.indexOf(findTransformConstraint2, null);
                    transformConstraintTimeline.transformConstraintIndex = indexOf3;
                    var1128 = 0;
                    var1129 = var1121.get_child();
                    while (var1129 != null) {
                        var130 = var1129.getFloat("time");
                        var163 = cast 1;
                        var163 = var1129.getFloat("rotateMix", var163);
                        var174 = cast 1;
                        var174 = var1129.getFloat("translateMix", var174);
                        var176 = cast 1;
                        var176 = var1129.getFloat("scaleMix", var176);
                        var179 = cast 1;
                        var179 = var1129.getFloat("shearMix", var179);
                        var1145 = var1128 * 5;
                        frames22 = transformConstraintTimeline.frames;
                        transformConstraintTimeline.frames[var1145] = var130;
                        frames23 = transformConstraintTimeline.frames;
                        transformConstraintTimeline.frames[var1145 + 1] = var163;
                        frames24 = transformConstraintTimeline.frames;
                        transformConstraintTimeline.frames[var1145 + 2] = var174;
                        frames25 = transformConstraintTimeline.frames;
                        transformConstraintTimeline.frames[var1145 + 3] = var176;
                        frames26 = transformConstraintTimeline.frames;
                        transformConstraintTimeline.frames[var1145 + 4] = var179;
                        get4 = var1129.get("curve");
                        if (get4 != null) {
                            if (get4.isString() && get4.asString() == "stepped") {
                                transformConstraintTimeline.curves[var1128 * 19] = 1.0;
                            } else {
                                if (get4.isArray()) {
                                    var31 = 0;
                                    var130 = get4.getFloat(var31);
                                    var31 = 1;
                                    var171 = get4.getFloat(var31);
                                    var31 = 2;
                                    var175 = get4.getFloat(var31);
                                    var31 = 3;
                                    transformConstraintTimeline.setCurve(var1128, var130, var171, var175, get4.getFloat(var31));
                                } else {
                                    var130 = get4.asFloat();
                                    var171 = cast 0;
                                    var171 = var1129.getFloat("c2", var171);
                                    var177 = cast 1;
                                    var177 = var1129.getFloat("c3", var177);
                                    var182 = cast 1;
                                    var182 = var1129.getFloat("c4", var182);
                                    transformConstraintTimeline.setCurve(var1128, var130, var171, var177, var182);
                                }
                            }
                        }
                        var1128++;
                        next13 = var1129.get_next();
                        var1129 = next13;
                        continue;
                    }
                    var683.push(cast transformConstraintTimeline);
                    curves7 = transformConstraintTimeline.curves;
                    var94 = transformConstraintTimeline.curves.length;
                    var130 = var94;
                    var130 /= 19.0;
                    var130 += 1.0;
                    var94 = Std.int(var130);
                    var94 -= 1;
                    var94 *= 5;
                    var181 = transformConstraintTimeline.frames[var94];
                    var175 = Math.max(var685, var181);
                    var685 = var175;
                    next14 = var1121.get_next();
                    var1121 = next14;
                    continue;
                }
                var var1215: CrashlinkStructs.Rec14778 = var678.getChild("paths");
                while (var1215 != null) {
                    name14 = var1215.get_name();
                    findPathConstraint2 = animData.findPathConstraint(name14);
                    if (findPathConstraint2 == null) {
                        throw new spine.support.utils.SerializationException("Path constraint not found: " + var1215.get_name(), null);
                    }
                    animDataPathConstraints2 = cast animData.pathConstraints;
                    indexOf4 = animData.pathConstraints.indexOf(findPathConstraint2, null);
                    var1225 = var1215.get_child();
                    while (var1225 != null) {
                        name15 = var1225.get_name();
                        if (name15 != "position" && name15 != "spacing") {
                            if (name15 == "mix") {
                                var94 = var1225.get_size();
                                pathConstraintMixTimeline = new spine.Animation.PathConstraintMixTimeline(var94);
                                pathConstraintMixTimeline.pathConstraintIndex = indexOf4;
                                var94 = 0;
                                var1288 = var1225.get_child();
                                while (var1288 != null) {
                                    var130 = var1288.getFloat("time");
                                    var175 = cast 1;
                                    var175 = var1288.getFloat("rotateMix", var175);
                                    var187 = cast 1;
                                    var187 = var1288.getFloat("translateMix", var187);
                                    var1297 = var94 * 3;
                                    frames28 = pathConstraintMixTimeline.frames;
                                    pathConstraintMixTimeline.frames[var1297] = var130;
                                    pathConstraintMixTimeline.frames[var1297 + 1] = var175;
                                    pathConstraintMixTimeline.frames[var1297 + 2] = var187;
                                    get12 = var1288.get("curve");
                                    if (get12 != null) {
                                        if (get12.isString() && get12.asString() == "stepped") {
                                            pathConstraintMixTimeline.curves[var94 * 19] = 1.0;
                                        } else {
                                            if (get12.isArray()) {
                                                var31 = 0;
                                                var130 = get12.getFloat(var31);
                                                var31 = 1;
                                                var185 = get12.getFloat(var31);
                                                var31 = 2;
                                                var194 = get12.getFloat(var31);
                                                var31 = 3;
                                                pathConstraintMixTimeline.setCurve(var94, var130, var185, var194, get12.getFloat(var31));
                                            } else {
                                                var130 = get12.asFloat();
                                                var185 = cast 0;
                                                var185 = var1288.getFloat("c2", var185);
                                                var195 = cast 1;
                                                var195 = var1288.getFloat("c3", var195);
                                                var197 = cast 1;
                                                var197 = var1288.getFloat("c4", var197);
                                                pathConstraintMixTimeline.setCurve(var94, var130, var185, var195, var197);
                                            }
                                        }
                                    }
                                    var94++;
                                    next16 = var1288.get_next();
                                    var1288 = next16;
                                    continue;
                                }
                                var683.push(cast pathConstraintMixTimeline);
                                curves9 = pathConstraintMixTimeline.curves;
                                var130 = pathConstraintMixTimeline.curves.length;
                                var130 /= 19.0;
                                var130 += 1.0;
                                var685 = Math.max(var685, pathConstraintMixTimeline.frames[(Std.int(var130) - 1) * 3]);
                            }
                        } else {
                            var130 = 1.0;
                            if (name15 == "spacing") {
                                var94 = var1225.get_size();
                                pathConstraintSpacingTimeline = new spine.Animation.PathConstraintSpacingTimeline(var94);
                                var1230 = pathConstraintSpacingTimeline;
                                if (findPathConstraint2.spacingMode == 0 || findPathConstraint2.spacingMode == 1) {
                                    var130 = scale3;
                                }
                            } else {
                                var94 = var1225.get_size();
                                pathConstraintPositionTimeline = new spine.Animation.PathConstraintPositionTimeline(var94);
                                var1230 = pathConstraintPositionTimeline;
                                if (findPathConstraint2.positionMode == 0) {
                                    var130 = scale3;
                                }
                            }
                            var1230.pathConstraintIndex = indexOf4;
                            var94 = 0;
                            var183 = var1225.get_child();
                            while (var183 != null) {
                                var175 = var183.getFloat("time");
                                var181 = cast 0;
                                var181 = var183.getFloat(name15, var181);
                                var181 *= var130;
                                var1238 = var94 * 2;
                                frames27 = var1230.frames;
                                var1230.frames[var1238] = var175;
                                var1230.frames[var1238 + 1] = var181;
                                get5 = var183.get("curve");
                                if (get5 != null) {
                                    if (get5.isString() && get5.asString() == "stepped") {
                                        var1230.curves[var94 * 19] = 1.0;
                                    } else {
                                        if (get5.isArray()) {
                                            var31 = 0;
                                            var175 = get5.getFloat(var31);
                                            var31 = 1;
                                            var184 = get5.getFloat(var31);
                                            var31 = 2;
                                            var185 = get5.getFloat(var31);
                                            var31 = 3;
                                            var1230.setCurve(var94, var175, var184, var185, get5.getFloat(var31));
                                        } else {
                                            var175 = get5.asFloat();
                                            var184 = cast 0;
                                            var184 = var183.getFloat("c2", var184);
                                            var186 = cast 1;
                                            var186 = var183.getFloat("c3", var186);
                                            var188 = cast 1;
                                            var188 = var183.getFloat("c4", var188);
                                            var1230.setCurve(var94, var175, var184, var186, var188);
                                        }
                                    }
                                }
                                var94++;
                                next15 = var183.get_next();
                                var183 = next15;
                                continue;
                            }
                            var683.push(cast var1230);
                            curves8 = var1230.curves;
                            var175 = var1230.curves.length;
                            var175 /= 19.0;
                            var175 += 1.0;
                            var685 = Math.max(var685, var1230.frames[(Std.int(var175) - 1) * 2]);
                        }
                        next17 = var1225.get_next();
                        var1225 = next17;
                        continue;
                    }
                    next18 = var1215.get_next();
                    var1215 = next18;
                    continue;
                }
                var var1354: CrashlinkStructs.Rec14778 = var678.getChild("deform");
                while (var1354 != null) {
                    name16 = var1354.get_name();
                    findSkin2 = animData.findSkin(name16);
                    if (findSkin2 == null) {
                        throw new spine.support.utils.SerializationException("Skin not found: " + var1354.get_name(), null);
                    }
                    var1361 = var1354.get_child();
                    while (var1361 != null) {
                        name17 = var1361.get_name();
                        findSlot5 = animData.findSlot(name17);
                        if (findSlot5 == null) {
                            throw new spine.support.utils.SerializationException("Slot not found: " + var1361.get_name(), null);
                        }
                        var1368 = var1361.get_child();
                        while (var1368 != null) {
                            index9 = findSlot5.index;
                            name18 = var1368.get_name();
                            if (index9 < 0) {
                                throw new spine.support.error.IllegalArgumentException("slotIndex must be >= 0.");
                            }
                            lookup4 = findSkin2.lookup;
                            if (name18 == null) {
                                throw new spine.support.error.IllegalArgumentException("name cannot be null.");
                            }
                            lookup4.slotIndex = index9;
                            lookup4.name = name18;
                            var94 = 0;
                            if (name18.length != 0) {
                                var111 = name18.length;
                                for (var1380 in 0...var111) {
                                    charCodeAt3 = name18.charCodeAt(var1380);
                                    var1383 = (var94 << 5) - var94;
                                    var94 = var1383 + cast(charCodeAt3, Int);
                                    continue;
                                }
                            }
                            var130 = 31 * (31 + var94) + index9;
                            lookup4.hashCode = Std.int(var130);
                            lookup5 = findSkin2.lookup;
                            var94 = lookup5.hashCode;
                            var31 = findSkin2.attachments.get(var94);
                            var1392 = var31;
                            var1393 = null;
                            if (var1392 != null) {
                                length4 = var1392.length;
                                for (var1395 in 0...length4) {
                                    var1397 = var1392[var1395];
                                    var31 = var1397.key;
                                    var1399 = var31;
                                    if (lookup5 == null) {
                                        var205 = false;
                                    } else {
                                        var1400 = lookup5;
                                        if (var1399.slotIndex != var1400.slotIndex) {
                                            var205 = false;
                                        } else {
                                            var205 = var1399.name == var1400.name;
                                        }
                                    }
                                    if (var205) {
                                        value3 = var1397.value;
                                        var1393 = var1397.value;
                                        break;
                                    }
                                }
                            }
                            var206 = (cast var1393 : spine.attachments.VertexAttachment);
                            if (var206 == null) {
                                throw new spine.support.utils.SerializationException("Deform attachment not found: " + var1368.get_name(), null);
                            }
                            bones6 = var206.bones;
                            var1411 = var206.bones != null;
                            vertices3 = var206.vertices;
                            if (var1411) {
                                var94 = vertices3.length;
                                var130 = var94;
                                var130 /= 3.0;
                                var130 *= 2.0;
                                var94 = Std.int(var130);
                            } else {
                                var94 = vertices3.length;
                            }
                            size9 = var1368.get_size();
                            deformTimeline = new spine.Animation.DeformTimeline(size9);
                            index10 = findSlot5.index;
                            deformTimeline.slotIndex = findSlot5.index;
                            deformTimeline.attachment = var206;
                            var1417 = 0;
                            var193 = var1368.get_child();
                            while (var193 != null) {
                                get6 = var193.get("vertices");
                                if (get6 == null) {
                                    if (var1411) {
                                        var1420 = var94;
                                        var1422 = ([] : std.Array<Float>);
                                        if (var94 > 0) {
                                            var111 = var1422.length;
                                            if (var1420 < var111) {
                                                (cast var1422.splice(var1420, var1420 - var111) : std.Array<Float>);
                                            } else {
                                                if (var111 < var1420) {
                                                    while (var111 < var1420) {
                                                        var1422.push(0.0);
                                                        var111++;
                                                        continue;
                                                    }
                                                }
                                            }
                                        }
                                        var1428 = var1422;
                                    } else {
                                        var1428 = vertices3;
                                    }
                                } else {
                                    var1429 = var94;
                                    var1431 = ([] : std.Array<Float>);
                                    if (var94 > 0) {
                                        var111 = var1431.length;
                                        if (var1429 < var111) {
                                            (cast var1431.splice(var1429, var1429 - var111) : std.Array<Float>);
                                        } else {
                                            if (var111 < var1429) {
                                                while (var111 < var1429) {
                                                    var1431.push(0.0);
                                                    var111++;
                                                    continue;
                                                }
                                            }
                                        }
                                    }
                                    var1428 = var1431;
                                    var111 = var193.getInt("offset", 0);
                                    asFloatArray2 = get6.asFloatArray();
                                    var212 = cast asFloatArray2;
                                    var213 = cast var1431;
                                    size = get6.get_size();
                                    spine.support.utils.Array.Array.copy(var212, 0, var213, var111, size);
                                    if (scale3 != 1.0) {
                                        var1442 = var111;
                                        size10 = get6.get_size();
                                        var1444 = var111 + size10;
                                        while (var1442 < var1444) {
                                            var130 = var1431[var1442];
                                            var130 = var1431[var1442] * scale3;
                                            var1431[var1442] = var130;
                                            var1442++;
                                            continue;
                                        }
                                    }
                                    if (!var1411) {
                                        var1448 = 0;
                                        while (var1448 < var94) {
                                            var130 = var1431[var1448];
                                            var194 = vertices3[var1448];
                                            var130 += var194;
                                            var1431[var1448] = var130;
                                            var1448++;
                                            continue;
                                        }
                                    }
                                }
                                var130 = var193.getFloat("time");
                                frames29 = deformTimeline.frames;
                                deformTimeline.frames[var1417] = var130;
                                frameVertices2 = deformTimeline.frameVertices;
                                deformTimeline.frameVertices[var1417] = var1428;
                                get7 = var193.get("curve");
                                if (get7 != null) {
                                    if (get7.isString() && get7.asString() == "stepped") {
                                        deformTimeline.curves[var1417 * 19] = 1.0;
                                    } else {
                                        if (get7.isArray()) {
                                            var31 = 0;
                                            var130 = get7.getFloat(var31);
                                            var31 = 1;
                                            var194 = get7.getFloat(var31);
                                            var31 = 2;
                                            float2 = get7.getFloat(var31);
                                            var31 = 3;
                                            deformTimeline.setCurve(var1417, var130, var194, float2, get7.getFloat(var31));
                                        } else {
                                            var130 = get7.asFloat();
                                            var194 = cast 0;
                                            var194 = var193.getFloat("c2", var194);
                                            var198 = cast 1;
                                            var198 = var193.getFloat("c3", var198);
                                            var201 = cast 1;
                                            var201 = var193.getFloat("c4", var201);
                                            deformTimeline.setCurve(var1417, var130, var194, var198, var201);
                                        }
                                    }
                                }
                                var1417++;
                                next19 = var193.get_next();
                                var193 = next19;
                                continue;
                            }
                            var683.push(cast deformTimeline);
                            curves10 = deformTimeline.curves;
                            var130 = deformTimeline.curves.length;
                            var130 /= 19.0;
                            var130 += 1.0;
                            max2 = Math.max(var685, deformTimeline.frames[Std.int(var130) - 1]);
                            var685 = max2;
                            next20 = var1368.get_next();
                            var1368 = next20;
                            continue;
                        }
                        next21 = var1361.get_next();
                        var1361 = next21;
                        continue;
                    }
                    next22 = var1354.get_next();
                    var1354 = next22;
                    continue;
                }
                var var1514: CrashlinkStructs.Rec14778 = var678.get("drawOrder");
                if (var1514 == null) {
                    var1514 = var678.get("draworder");
                }
                if (var1514 != null) {
                    size11 = var1514.get_size();
                    drawOrderTimeline = new spine.Animation.DrawOrderTimeline(size11);
                    animDataSlots3 = cast animData.slots;
                    slotsLength = animData.slots.length;
                    var94 = 0;
                    var1520 = var1514.get_child();
                    while (var1520 != null) {
                        var1521 = null;
                        get13 = var1520.get("offsets");
                        if (get13 != null) {
                            var1524 = slotsLength;
                            var1529 = ([] : std.Array<Int>);
                            if (slotsLength != 0) {
                                var1531 = var1529.length;
                                if (var1524 < var1531) {
                                    (cast var1529.splice(var1524, var1524 - var1531) : std.Array<Int>);
                                } else {
                                    if (var1531 < var1524) {
                                        while (var1531 < var1524) {
                                            var1529.push(0);
                                            var1531++;
                                            continue;
                                        }
                                    }
                                }
                            }
                            var1521 = var1529;
                            var1537 = slotsLength - 1;
                            while (var1537 >= 0) {
                                var1529[var1537] = -1;
                                var1537--;
                                continue;
                            }
                            size12 = get13.get_size();
                            var130 = slotsLength - size12;
                            var1546 = Std.int(var130);
                            var1551 = ([] : std.Array<Int>);
                            if (var130 != 0.0) {
                                var1553 = var1551.length;
                                if (var1546 < var1553) {
                                    (cast var1551.splice(var1546, var1546 - var1553) : std.Array<Int>);
                                } else {
                                    if (var1553 < var1546) {
                                        while (var1553 < var1546) {
                                            var1551.push(0);
                                            var1553++;
                                            continue;
                                        }
                                    }
                                }
                            }
                            var1559 = 0;
                            var1560 = 0;
                            var1561 = get13.get_child();
                            while (var1561 != null) {
                                string26 = var1561.getString("slot", null);
                                findSlot6 = animData.findSlot(string26);
                                if (findSlot6 == null) {
                                    throw new spine.support.utils.SerializationException("Slot not found: " + var1561.getString("slot", null), null);
                                }
                                while (true) {
                                    if (var1559 == findSlot6.index) {
                                        break;
                                    }
                                    var1573 = var1560;
                                    var1560++;
                                    var1574 = var1559;
                                    var1559++;
                                    var1551[var1573] = var1574;
                                    continue;
                                }
                                var1579 = var1559;
                                var1559++;
                                int3 = var1561.getInt("offset");
                                var1529[var1579 + int3] = var1559 - 1;
                                next23 = var1561.get_next();
                                var1561 = next23;
                                continue;
                            }
                            while (var1559 < slotsLength) {
                                var1591 = var1560;
                                var1560++;
                                var1592 = var1559;
                                var1559++;
                                var1551[var1591] = var1592;
                                continue;
                            }
                            var1598 = slotsLength - 1;
                            while (var1598 >= 0) {
                                if (var1529[var1598] == -1) {
                                    var1560--;
                                    var1529[var1598] = var1551[var1560];
                                }
                                var1598--;
                                continue;
                            }
                        }
                        var1614 = var94;
                        var94++;
                        var130 = var1520.getFloat("time");
                        frames30 = drawOrderTimeline.frames;
                        drawOrderTimeline.frames[var1614] = var130;
                        drawOrders2 = drawOrderTimeline.drawOrders;
                        drawOrderTimeline.drawOrders[var1614] = var1521;
                        next24 = var1520.get_next();
                        var1520 = next24;
                        continue;
                    }
                    var683.push(cast drawOrderTimeline);
                    frames31 = drawOrderTimeline.frames;
                    var685 = Math.max(var685, drawOrderTimeline.frames[drawOrderTimeline.frames.length - 1]);
                }
                var get14: CrashlinkStructs.Rec14778 = var678.get("events");
                if (get14 != null) {
                    size13 = get14.get_size();
                    eventTimeline = new spine.Animation.EventTimeline(size13);
                    var1640 = 0;
                    var1641 = get14.get_child();
                    while (var1641 != null) {
                        string27 = var1641.getString("name", null);
                        findEvent2 = animData.findEvent(string27);
                        if (findEvent2 == null) {
                            throw new spine.support.utils.SerializationException("Event not found: " + var1641.getString("name", null), null);
                        }
                        var130 = var1641.getFloat("time");
                        event2 = new spine.Event(var130, findEvent2);
                        var94 = findEvent2.intValue;
                        var94 = var1641.getInt("int", findEvent2.intValue);
                        event2.intValue = var94;
                        var130 = findEvent2.floatValue;
                        var130 = var1641.getFloat("float", findEvent2.floatValue);
                        event2.floatValue = var130;
                        stringValue2 = findEvent2.stringValue;
                        string28 = var1641.getString("string", findEvent2.stringValue);
                        event2.stringValue = string28;
                        var1661 = var1640;
                        var1640++;
                        frames32 = eventTimeline.frames;
                        time2 = event2.time;
                        frames32[var1661] = event2.time;
                        events2 = eventTimeline.events;
                        eventTimeline.events[var1661] = event2;
                        next25 = var1641.get_next();
                        var1641 = next25;
                        continue;
                    }
                    var683.push(cast eventTimeline);
                    frames33 = eventTimeline.frames;
                    var685 = Math.max(var685, eventTimeline.frames[eventTimeline.frames.length - 1]);
                }
                animData.animations.push(new spine.Animation(name7, var683, var685));
            } catch (var31:Dynamic) {
                throw new spine.support.utils.SerializationException("Error reading animation: " + var678.get_name(), var31);
            }
            var678 = var678.get_next();
        }
        if (mama != null) {
            var229 = mama.spr;
        } else {
            var229 = null;
        }
        this.anim = new spine.SpineAnimation(animData, null, var229);
        this.anim.state.listeners.push(this);
        var animState: spine.AnimationState = this.anim.state;
        var findAnimation2: spine.Animation = animState.data.skeletonData.findAnimation("idle");
        if (findAnimation2 == null) {
            throw new spine.support.error.IllegalArgumentException("Animation not found: " + "idle");
        }
        if (findAnimation2 == null) {
            throw new spine.support.error.IllegalArgumentException("animation cannot be null.");
        }
        var var1705: Bool = true;
        if (animState.tracks.length > 0) {
            var234 = animState.tracks[0];
        } else {
            var tracks2: std.Array<spine.AnimationState.TrackEntry> = cast animState.tracks;
            var length5: Int = tracks2.length;
            if (length5 > 1) {
                tracks2.splice(1, 1 - length5);
            } else {
                if (length5 < 1) {
                    tracks2[1 - 1] = null;
                }
            }
            var234 = null;
        }
        if (var234 != null) {
            if (var234.nextTrackLast == -1.0) {
                animState.tracks[0] = var234.mixingFrom;
                queue2 = animState.queue;
                queue2.objects.push(1);
                queue2.objects.push(var234);
                queue3 = animState.queue;
                queue3.objects.push(2);
                queue3.objects.push(var234);
                queue3.AnimationState_this.animationsChanged = true;
                var1742 = var234.next;
                while (var1742 != null) {
                    queue4 = animState.queue;
                    var31 = 3;
                    queue4.objects.push(var31);
                    objects2 = queue4.objects;
                    queue4.objects.push(var1742);
                    var1742 = var1742.next;
                }
                var234.next = null;
                var234 = var234.mixingFrom;
                var1705 = false;
            } else {
                var1751 = var234.next;
                while (var1751 != null) {
                    queue5 = animState.queue;
                    var31 = 3;
                    queue5.objects.push(var31);
                    objects3 = queue5.objects;
                    queue5.objects.push(var1751);
                    var1751 = var1751.next;
                }
                var234.next = null;
            }
        }
        var obtain2: spine.AnimationState.TrackEntry = animState.trackEntryPool.obtain();
        obtain2.trackIndex = 0;
        obtain2.animation = findAnimation2;
        obtain2.loop = false;
        obtain2.eventThreshold = 0.0;
        obtain2.attachmentThreshold = 0.0;
        obtain2.drawOrderThreshold = 0.0;
        obtain2.animationStart = 0.0;
        obtain2.animationEnd = findAnimation2.getDuration();
        obtain2.animationLast = -1.0;
        obtain2.nextAnimationLast = -1.0;
        obtain2.delay = 0.0;
        obtain2.trackTime = 0.0;
        obtain2.trackLast = -1.0;
        obtain2.nextTrackLast = -1.0;
        obtain2.trackEnd = 999999999.0;
        obtain2.timeScale = 1.0;
        obtain2.alpha = 1.0;
        obtain2.interruptAlpha = 1.0;
        obtain2.mixTime = 0.0;
        if (var234 == null) {
            var1781 = 0.0;
        } else {
            var data2: spine.AnimationStateData = animState.data;
            var animation2: spine.Animation = var234.animation;
            if (animation2 == null) {
                throw new spine.support.error.IllegalArgumentException("from cannot be null.");
            }
            if (findAnimation2 == null) {
                throw new spine.support.error.IllegalArgumentException("to cannot be null.");
            }
            data2.tempAnimationStateDataKey.a1 = animation2;
            data2.tempAnimationStateDataKey.a2 = findAnimation2;
            var tempAnimationStateDataKey2: spine.AnimationStateData.AnimationStateDataKey = data2.tempAnimationStateDataKey;
            var defaultMix2: Float = data2.defaultMix;
            var get15: std.Array<spine.support.utils.AnimationStateMap.Entry_AnimationStateMap<spine.AnimationStateData.AnimationStateDataKey>> = cast data2.animationToMixTime.get(tempAnimationStateDataKey2.getHashCode());
            var var1793: Float = defaultMix2;
            if (get15 != null) {
                length6 = get15.length;
                for (var1796 in 0...length6) {
                    var241 = get15[var1796];
                    var31 = var241.key;
                    var240 = var31;
                    if (var240.equals(tempAnimationStateDataKey2)) {
                        var31 = var241.value;
                        var1793 = cast(var31, Float);
                        break;
                    }
                }
            }
            var1781 = var1793;
        }
        obtain2.mixDuration = var1781;
        if (animState.tracks.length > 0) {
            var242 = animState.tracks[0];
        } else {
            var tracks3: std.Array<spine.AnimationState.TrackEntry> = cast animState.tracks;
            var length7: Int = tracks3.length;
            if (length7 > 1) {
                tracks3.splice(1, 1 - length7);
            } else {
                if (length7 < 1) {
                    tracks3[1 - 1] = null;
                }
            }
            var242 = null;
        }
        animState.tracks[0] = obtain2;
        if (var242 != null) {
            if (var1705) {
                queue6 = animState.queue;
                queue6.objects.push(1);
                queue6.objects.push(var242);
            }
            obtain2.mixingFrom = var242;
            obtain2.mixTime = 0.0;
            if (var242.mixingFrom != null && var242.mixDuration > 0.0) {
                obtain2.interruptAlpha *= Std.int(Math.min(1.0, Std.int(var242.mixTime / var242.mixDuration)));
            }
            var timelinesRotation2: std.Array<Float> = var242.timelinesRotation;
            (cast timelinesRotation2.splice(0, timelinesRotation2.length) : std.Array<Float>);
        }
        var queue7: spine.AnimationState.EventQueue = animState.queue;
        queue7.objects.push(0);
        queue7.objects.push(obtain2);
        queue7.AnimationState_this.animationsChanged = true;
        var queue8: spine.AnimationState.EventQueue = animState.queue;
        if (!queue8.drainDisabled) {
            queue8.drainDisabled = true;
            var objects4: std.Array<Dynamic> = queue8.objects;
            var listeners2: std.Array<{ function start(a0: spine.AnimationState.TrackEntry): Void; function interrupt(a0: spine.AnimationState.TrackEntry): Void; function event(a0: spine.AnimationState.TrackEntry, a1: spine.Event): Void; function end(a0: spine.AnimationState.TrackEntry): Void; function dispose(a0: spine.AnimationState.TrackEntry): Void; function complete(a0: spine.AnimationState.TrackEntry): Void; }> = cast queue8.AnimationState_this.listeners;
            var var1861: Int = 0;
            while (var1861 < objects4.length) {
                var31 = objects4[var1861];
                var1863 = cast(var31, Int);
                var31 = objects4[var1861 + 1];
                var1866 = var31;
                if (true) {
                    switch (var1863) {
                        case 0:
                            if (var1866.listener != null) {
                                var1866.listener.start(var1866);
                            }
                            var1870 = 0;
                            while (var1870 < listeners2.length) {
                                listeners2[var1870].start(var1866);
                                var1870++;
                            }
                        case 1:
                            if (var1866.listener != null) {
                                var1866.listener.interrupt(var1866);
                            }
                            var1878 = 0;
                            while (var1878 < listeners2.length) {
                                listeners2[var1878].interrupt(var1866);
                                var1878++;
                            }
                        case 2:
                            if (var1866.listener != null) {
                                var1866.listener.end(var1866);
                            }
                            var1886 = 0;
                            while (var1886 < listeners2.length) {
                                listeners2[var1886].end(var1866);
                                var1886++;
                            }
                            if (var1866.listener != null) {
                                var1866.listener.dispose(var1866);
                            }
                            var1893 = 0;
                            while (var1893 < listeners2.length) {
                                listeners2[var1893].dispose(var1866);
                                var1893++;
                            }
                            var1898 = queue8.AnimationState_this;
                            queue8.AnimationState_this.trackEntryPool.free(var1866);
                        case 3:
                            if (var1866.listener != null) {
                                var1866.listener.dispose(var1866);
                            }
                            var1903 = 0;
                            while (var1903 < listeners2.length) {
                                listeners2[var1903].dispose(var1866);
                                var1903++;
                            }
                            var1908 = queue8.AnimationState_this;
                            queue8.AnimationState_this.trackEntryPool.free(var1866);
                        case 4:
                            if (var1866.listener != null) {
                                var1866.listener.complete(var1866);
                            }
                            var1913 = 0;
                            while (var1913 < listeners2.length) {
                                listeners2[var1913].complete(var1866);
                                var1913++;
                            }
                        case 5:
                            var1919 = var1861;
                            var1861++;
                            var31 = objects4[var1919 + 2];
                            var1922 = var31;
                            if (var1866.listener != null) {
                                var1866.listener.event(var1866, var1922);
                            }
                            var1925 = 0;
                            while (var1925 < listeners2.length) {
                                listeners2[var1925].event(var1866, var1922);
                                var1925++;
                            }
                    }
                }
                var1861 += 2;
            }
            var objects5: std.Array<Dynamic> = queue8.objects;
            objects5.splice(0, objects5.length);
            queue8.drainDisabled = false;
        }
        this.anim.set_visible(false);
        var var1941: hl.NativeArray<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = new hl.NativeArray<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }>(1);
        var1941[0] = cast { inner: 10178815, outer: 7938041 };
        var colorsData: std.Array<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = cast hl.types.ArrayObj.alloc(var1941);
        this.glowShader = new GlowKey(colorsData);
        (cast this.anim.addShader(this.glowShader) : GlowKey);
        if (mama == null) {
            var anim2: spine.SpineAnimation = this.anim;
            anim2.posChanged = true;
            anim2.x = rx;
            var anim3: spine.SpineAnimation = this.anim;
            anim3.posChanged = true;
            anim3.y = ry;
        }
    }

    public function setGlowColors(inner: Int, outer: Int): Void {
        var var4: hl.NativeArray<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = new hl.NativeArray<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }>(1);
        var outerDyn: Dynamic = outer;
        var4[0] = cast { inner: inner, outer: outerDyn };
        var colorsData: std.Array<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = cast hl.types.ArrayObj.alloc(var4);
        this.glowShader.setGlowDatas(colorsData);
    }

    public function announce(): Void {
        this.setGlowColors(12543488, 9908224);
    }

    public function stopAnnounce(): Void {
        this.setGlowColors(10178815, 7938041);
    }

    public function update(): Void {
        if (this.mama != null) {
            var anim2: spine.SpineAnimation = this.anim;
            anim2.posChanged = true;
            anim2.x = this.mama.dir * (this.rx - this.mama.spr.x);
            var anim3: spine.SpineAnimation = this.anim;
            anim3.posChanged = true;
            anim3.y = this.mama.lastWaterY - this.mama.spr.y + this.ry;
            this.anim.advanceTime(this.mama._level.tmod / 60.0);
        } else {
            this.anim.advanceTime(0.016666666666666666);
        }
    }

    public function isPlayingAny(names: std.Array<String>): Bool {
        var current: spine.AnimationState.TrackEntry;
        var state: spine.AnimationState = this.anim.state;
        if (state.tracks.length <= 0) {
            current = null;
        } else {
            current = state.tracks[0];
        }
        return names.indexOf(current.animation.name, null) >= 0;
    }

    public function start(entry: spine.AnimationState.TrackEntry): Void {
    }

    public function interrupt(entry: spine.AnimationState.TrackEntry): Void {
    }

    public function end(entry: spine.AnimationState.TrackEntry): Void {
    }

    public function dispose(entry: spine.AnimationState.TrackEntry): Void {
    }

    public function event(entry: spine.AnimationState.TrackEntry, event: spine.Event): Void {
        if (entry.animation.name == "atk4" && event.data.name == "hit") {
            var px: Float = this.rx + this.mama.dir * 24 * 3.16;
            var py: Float = this.mama.lastWaterY + this.ry + 132.0;
            var fx2: Fx = this.mama._level.fx;
            var lDisp2: LevelDisp = this.mama._level.lDisp;
            var p: HParticle = fx2.playMamaAnim(Std.downcast(lDisp2, SwampHeart).mTickVfxNormal, "fxMamaTickAtk4", px, py, this.mama.dir, 0.7, 1.0);
            var pT: h2d.Tile = p.t;
            pT.dx = -Std.int(0.5 * pT.width);
            pT.dy = -Std.int(pT.height);
            p.animXr = 0.5;
            p.animYr = 1.0;
            var x: Float = this.rx + this.mama.dir * 24 * 5;
            var y: Float = this.mama.lastWaterY;
            this.mama._level.fx.waterHeavyHit(x, y);
            this.mama._level.fx.landDirt(x, y);
            this.mama._level.viewport.shakeS(0.0, 0.8, 0.3);
            var oldSkill: OldSkill = this.mama.getOldSkill("harvest");
            if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
                throw "Not a OldMobSkill: " + "harvest";
            }
            Std.downcast(oldSkill, tool.skill.OldMobSkill).playReleaseSfx(null, null, false, 0.0, null);
        }
    }

    public function complete(entry: spine.AnimationState.TrackEntry): Void {
        var var20: spine.AnimationState.TrackEntry;
        var tracks2: std.Array<spine.AnimationState.TrackEntry>;
        var length2: Int;
        var queue2: spine.AnimationState.EventQueue;
        var queue3: spine.AnimationState.EventQueue;
        var var137: spine.AnimationState.TrackEntry;
        var queue4: spine.AnimationState.EventQueue;
        var objects3: std.Array<Dynamic>;
        var var147: spine.AnimationState.TrackEntry;
        var queue5: spine.AnimationState.EventQueue;
        var objects4: std.Array<Dynamic>;
        var var178: Float;
        var data2: spine.AnimationStateData;
        var animation2: spine.Animation;
        var tempAnimationStateDataKey2: spine.AnimationStateData.AnimationStateDataKey;
        var defaultMix2: Float;
        var get2: std.Array<spine.support.utils.AnimationStateMap.Entry_AnimationStateMap<spine.AnimationStateData.AnimationStateDataKey>>;
        var var39: Float;
        var length3: Int;
        var var40: spine.support.utils.AnimationStateMap.Entry_AnimationStateMap<spine.AnimationStateData.AnimationStateDataKey>;
        var key2: Dynamic;
        var value2: Dynamic;
        var var42: spine.AnimationState.TrackEntry;
        var tracks3: std.Array<spine.AnimationState.TrackEntry>;
        var length4: Int;
        var queue6: spine.AnimationState.EventQueue;
        var timelinesRotation2: std.Array<Float>;
        var objects5: std.Array<Dynamic>;
        var listeners2: std.Array<{ function start(a0: spine.AnimationState.TrackEntry): Void; function interrupt(a0: spine.AnimationState.TrackEntry): Void; function event(a0: spine.AnimationState.TrackEntry, a1: spine.Event): Void; function end(a0: spine.AnimationState.TrackEntry): Void; function dispose(a0: spine.AnimationState.TrackEntry): Void; function complete(a0: spine.AnimationState.TrackEntry): Void; }>;
        var var259: Int;
        var length5: Int;
        var dyn: Dynamic;
        var var262: Int;
        var dyn2: Dynamic;
        var var266: spine.AnimationState.TrackEntry;
        var var270: Int;
        var var278: Int;
        var var287: Int;
        var var295: Int;
        var var300: spine.AnimationState;
        var var305: Int;
        var var311: spine.AnimationState;
        var var316: Int;
        var var323: Int;
        var dyn3: Dynamic;
        var var51: spine.Event;
        var var329: Int;
        var objects2: std.Array<Dynamic>;
        var var359: spine.AnimationState.TrackEntry;
        var tracks4: std.Array<spine.AnimationState.TrackEntry>;
        var length6: Int;
        var queue9: spine.AnimationState.EventQueue;
        var queue10: spine.AnimationState.EventQueue;
        var var396: spine.AnimationState.TrackEntry;
        var queue11: spine.AnimationState.EventQueue;
        var objects6: std.Array<Dynamic>;
        var var408: spine.AnimationState.TrackEntry;
        var queue12: spine.AnimationState.EventQueue;
        var objects7: std.Array<Dynamic>;
        var var440: Float;
        var data3: spine.AnimationStateData;
        var animation3: spine.Animation;
        var tempAnimationStateDataKey3: spine.AnimationStateData.AnimationStateDataKey;
        var defaultMix3: Float;
        var get3: std.Array<spine.support.utils.AnimationStateMap.Entry_AnimationStateMap<spine.AnimationStateData.AnimationStateDataKey>>;
        var var455: Float;
        var length7: Int;
        var var460: spine.support.utils.AnimationStateMap.Entry_AnimationStateMap<spine.AnimationStateData.AnimationStateDataKey>;
        var key3: Dynamic;
        var value3: Dynamic;
        var var474: spine.AnimationState.TrackEntry;
        var tracks5: std.Array<spine.AnimationState.TrackEntry>;
        var length8: Int;
        var queue13: spine.AnimationState.EventQueue;
        var timelinesRotation3: std.Array<Float>;
        var objects8: std.Array<Dynamic>;
        var listeners3: std.Array<{ function start(a0: spine.AnimationState.TrackEntry): Void; function interrupt(a0: spine.AnimationState.TrackEntry): Void; function event(a0: spine.AnimationState.TrackEntry, a1: spine.Event): Void; function end(a0: spine.AnimationState.TrackEntry): Void; function dispose(a0: spine.AnimationState.TrackEntry): Void; function complete(a0: spine.AnimationState.TrackEntry): Void; }>;
        var var534: Int;
        var length9: Int;
        var dyn4: Dynamic;
        var var537: Int;
        var dyn5: Dynamic;
        var var541: spine.AnimationState.TrackEntry;
        var var546: Int;
        var var555: Int;
        var var564: Int;
        var var572: Int;
        var var578: spine.AnimationState;
        var var583: Int;
        var var589: spine.AnimationState;
        var var594: Int;
        var var601: Int;
        var dyn6: Dynamic;
        var var605: spine.Event;
        var var608: Int;
        var objects9: std.Array<Dynamic>;
        var var640: spine.AnimationState.TrackEntry;
        var tracks6: std.Array<spine.AnimationState.TrackEntry>;
        var length10: Int;
        var queue16: spine.AnimationState.EventQueue;
        var queue17: spine.AnimationState.EventQueue;
        var var677: spine.AnimationState.TrackEntry;
        var queue18: spine.AnimationState.EventQueue;
        var objects10: std.Array<Dynamic>;
        var var689: spine.AnimationState.TrackEntry;
        var queue19: spine.AnimationState.EventQueue;
        var objects11: std.Array<Dynamic>;
        var var721: Float;
        var data4: spine.AnimationStateData;
        var animation4: spine.Animation;
        var tempAnimationStateDataKey4: spine.AnimationStateData.AnimationStateDataKey;
        var defaultMix4: Float;
        var get4: std.Array<spine.support.utils.AnimationStateMap.Entry_AnimationStateMap<spine.AnimationStateData.AnimationStateDataKey>>;
        var var736: Float;
        var length11: Int;
        var var741: spine.support.utils.AnimationStateMap.Entry_AnimationStateMap<spine.AnimationStateData.AnimationStateDataKey>;
        var key4: Dynamic;
        var value4: Dynamic;
        var var755: spine.AnimationState.TrackEntry;
        var tracks7: std.Array<spine.AnimationState.TrackEntry>;
        var length12: Int;
        var queue20: spine.AnimationState.EventQueue;
        var timelinesRotation4: std.Array<Float>;
        var objects12: std.Array<Dynamic>;
        var listeners4: std.Array<{ function start(a0: spine.AnimationState.TrackEntry): Void; function interrupt(a0: spine.AnimationState.TrackEntry): Void; function event(a0: spine.AnimationState.TrackEntry, a1: spine.Event): Void; function end(a0: spine.AnimationState.TrackEntry): Void; function dispose(a0: spine.AnimationState.TrackEntry): Void; function complete(a0: spine.AnimationState.TrackEntry): Void; }>;
        var var815: Int;
        var length13: Int;
        var dyn7: Dynamic;
        var var818: Int;
        var dyn8: Dynamic;
        var var822: spine.AnimationState.TrackEntry;
        var var827: Int;
        var var836: Int;
        var var845: Int;
        var var853: Int;
        var var859: spine.AnimationState;
        var var864: Int;
        var var870: spine.AnimationState;
        var var875: Int;
        var var882: Int;
        var dyn9: Dynamic;
        var var886: spine.Event;
        var var889: Int;
        var objects13: std.Array<Dynamic>;
        var var921: spine.AnimationState.TrackEntry;
        var tracks8: std.Array<spine.AnimationState.TrackEntry>;
        var length14: Int;
        var queue23: spine.AnimationState.EventQueue;
        var queue24: spine.AnimationState.EventQueue;
        var var958: spine.AnimationState.TrackEntry;
        var queue25: spine.AnimationState.EventQueue;
        var objects14: std.Array<Dynamic>;
        var var970: spine.AnimationState.TrackEntry;
        var queue26: spine.AnimationState.EventQueue;
        var objects15: std.Array<Dynamic>;
        var var1002: Float;
        var data5: spine.AnimationStateData;
        var animation5: spine.Animation;
        var tempAnimationStateDataKey5: spine.AnimationStateData.AnimationStateDataKey;
        var defaultMix5: Float;
        var get5: std.Array<spine.support.utils.AnimationStateMap.Entry_AnimationStateMap<spine.AnimationStateData.AnimationStateDataKey>>;
        var var1017: Float;
        var length15: Int;
        var var1022: spine.support.utils.AnimationStateMap.Entry_AnimationStateMap<spine.AnimationStateData.AnimationStateDataKey>;
        var key5: Dynamic;
        var value5: Dynamic;
        var var1036: spine.AnimationState.TrackEntry;
        var tracks9: std.Array<spine.AnimationState.TrackEntry>;
        var length16: Int;
        var queue27: spine.AnimationState.EventQueue;
        var timelinesRotation5: std.Array<Float>;
        var objects16: std.Array<Dynamic>;
        var listeners5: std.Array<{ function start(a0: spine.AnimationState.TrackEntry): Void; function interrupt(a0: spine.AnimationState.TrackEntry): Void; function event(a0: spine.AnimationState.TrackEntry, a1: spine.Event): Void; function end(a0: spine.AnimationState.TrackEntry): Void; function dispose(a0: spine.AnimationState.TrackEntry): Void; function complete(a0: spine.AnimationState.TrackEntry): Void; }>;
        var var1096: Int;
        var length17: Int;
        var dyn10: Dynamic;
        var var1099: Int;
        var dyn11: Dynamic;
        var var1103: spine.AnimationState.TrackEntry;
        var var1108: Int;
        var var1117: Int;
        var var1126: Int;
        var var1134: Int;
        var var1140: spine.AnimationState;
        var var1145: Int;
        var var1151: spine.AnimationState;
        var var1156: Int;
        var var1163: Int;
        var dyn12: Dynamic;
        var var1167: spine.Event;
        var var1170: Int;
        var objects17: std.Array<Dynamic>;
        var animationName: String = entry.animation.name;
        switch (animationName) {
            case "appear", "atk2":
                var animState: spine.AnimationState = this.anim.state;
                var findAnimation2: spine.Animation = animState.data.skeletonData.findAnimation("idle");
                if (findAnimation2 == null) {
                    throw new spine.support.error.IllegalArgumentException("Animation not found: " + "idle");
                }
                if (findAnimation2 == null) {
                    throw new spine.support.error.IllegalArgumentException("animation cannot be null.");
                }
                var var18: Bool = true;
                if (animState.tracks.length > 0) {
                    var20 = animState.tracks[0];
                } else {
                    tracks2 = cast animState.tracks;
                    length2 = tracks2.length;
                    if (length2 > 1) {
                        tracks2.splice(1, 1 - length2);
                    } else {
                        if (length2 < 1) {
                            tracks2[1 - 1] = null;
                        }
                    }
                    var20 = null;
                }
                if (var20 != null) {
                    if (var20.nextTrackLast == -1.0) {
                        animState.tracks[0] = var20.mixingFrom;
                        queue2 = animState.queue;
                        queue2.objects.push(1);
                        queue2.objects.push(var20);
                        queue3 = animState.queue;
                        queue3.objects.push(2);
                        queue3.objects.push(var20);
                        queue3.AnimationState_this.animationsChanged = true;
                        var137 = var20.next;
                        while (var137 != null) {
                            queue4 = animState.queue;
                            queue4.objects.push(3);
                            objects3 = queue4.objects;
                            queue4.objects.push(var137);
                            var137 = var137.next;
                        }
                        var20.next = null;
                        var20 = var20.mixingFrom;
                        var18 = false;
                    } else {
                        var147 = var20.next;
                        while (var147 != null) {
                            queue5 = animState.queue;
                            queue5.objects.push(3);
                            objects4 = queue5.objects;
                            queue5.objects.push(var147);
                            var147 = var147.next;
                        }
                        var20.next = null;
                    }
                }
                var obtain2: spine.AnimationState.TrackEntry = animState.trackEntryPool.obtain();
                obtain2.trackIndex = 0;
                obtain2.animation = findAnimation2;
                obtain2.loop = true;
                obtain2.eventThreshold = 0.0;
                obtain2.attachmentThreshold = 0.0;
                obtain2.drawOrderThreshold = 0.0;
                obtain2.animationStart = 0.0;
                obtain2.animationEnd = findAnimation2.getDuration();
                obtain2.animationLast = -1.0;
                obtain2.nextAnimationLast = -1.0;
                obtain2.delay = 0.0;
                obtain2.trackTime = 0.0;
                obtain2.trackLast = -1.0;
                obtain2.nextTrackLast = -1.0;
                obtain2.trackEnd = 999999999.0;
                obtain2.timeScale = 1.0;
                obtain2.alpha = 1.0;
                obtain2.interruptAlpha = 1.0;
                obtain2.mixTime = 0.0;
                if (var20 == null) {
                    var178 = 0.0;
                } else {
                    data2 = animState.data;
                    animation2 = var20.animation;
                    if (animation2 == null) {
                        throw new spine.support.error.IllegalArgumentException("from cannot be null.");
                    }
                    if (findAnimation2 == null) {
                        throw new spine.support.error.IllegalArgumentException("to cannot be null.");
                    }
                    data2.tempAnimationStateDataKey.a1 = animation2;
                    data2.tempAnimationStateDataKey.a2 = findAnimation2;
                    tempAnimationStateDataKey2 = data2.tempAnimationStateDataKey;
                    defaultMix2 = data2.defaultMix;
                    get2 = cast data2.animationToMixTime.get(tempAnimationStateDataKey2.getHashCode());
                    var39 = defaultMix2;
                    if (get2 != null) {
                        length3 = get2.length;
                        for (var192 in 0...length3) {
                            var40 = get2[var192];
                            key2 = var40.key;
                            if ((var40.key : spine.AnimationStateData.AnimationStateDataKey).equals(tempAnimationStateDataKey2)) {
                                value2 = var40.value;
                                var39 = cast(var40.value, Float);
                                break;
                            }
                        }
                    }
                    var178 = var39;
                }
                obtain2.mixDuration = var178;
                if (animState.tracks.length > 0) {
                    var42 = animState.tracks[0];
                } else {
                    tracks3 = cast animState.tracks;
                    length4 = tracks3.length;
                    if (length4 > 1) {
                        tracks3.splice(1, 1 - length4);
                    } else {
                        if (length4 < 1) {
                            tracks3[1 - 1] = null;
                        }
                    }
                    var42 = null;
                }
                animState.tracks[0] = obtain2;
                if (var42 != null) {
                    if (var18) {
                        queue6 = animState.queue;
                        queue6.objects.push(1);
                        queue6.objects.push(var42);
                    }
                    obtain2.mixingFrom = var42;
                    obtain2.mixTime = 0.0;
                    if (var42.mixingFrom != null && var42.mixDuration > 0.0) {
                        obtain2.interruptAlpha *= Std.int(Math.min(1.0, Std.int(var42.mixTime / var42.mixDuration)));
                    }
                    timelinesRotation2 = var42.timelinesRotation;
                    (cast timelinesRotation2.splice(0, timelinesRotation2.length) : std.Array<Float>);
                }
                var queue7: spine.AnimationState.EventQueue = animState.queue;
                queue7.objects.push(0);
                queue7.objects.push(obtain2);
                queue7.AnimationState_this.animationsChanged = true;
                var queue8: spine.AnimationState.EventQueue = animState.queue;
                if (!queue8.drainDisabled) {
                    queue8.drainDisabled = true;
                    objects5 = queue8.objects;
                    listeners2 = cast queue8.AnimationState_this.listeners;
                    var259 = 0;
                    while (true) {
                        length5 = objects5.length;
                        if (var259 >= length5) {
                            break;
                        }
                        dyn = objects5[var259];
                        var262 = cast(dyn, Int);
                        dyn2 = objects5[var259 + 1];
                        var266 = dyn2;
                        if (true) {
                            switch (var262) {
                                case 0:
                                    if (var266.listener != null) {
                                        var266.listener.start(var266);
                                    }
                                    var270 = 0;
                                    while (true) {
                                        if (var270 >= listeners2.length) {
                                            break;
                                        }
                                        listeners2[var270].start(var266);
                                        var270++;
                                    }
                                case 1:
                                    if (var266.listener != null) {
                                        var266.listener.interrupt(var266);
                                    }
                                    var278 = 0;
                                    while (true) {
                                        if (var278 >= listeners2.length) {
                                            break;
                                        }
                                        listeners2[var278].interrupt(var266);
                                        var278++;
                                    }
                                case 2:
                                    if (var266.listener != null) {
                                        var266.listener.end(var266);
                                    }
                                    var287 = 0;
                                    while (true) {
                                        if (var287 >= listeners2.length) {
                                            break;
                                        }
                                        listeners2[var287].end(var266);
                                        var287++;
                                    }
                                    if (var266.listener != null) {
                                        var266.listener.dispose(var266);
                                    }
                                    var295 = 0;
                                    while (true) {
                                        if (var295 >= listeners2.length) {
                                            break;
                                        }
                                        listeners2[var295].dispose(var266);
                                        var295++;
                                    }
                                    var300 = queue8.AnimationState_this;
                                    queue8.AnimationState_this.trackEntryPool.free(var266);
                                case 3:
                                    if (var266.listener != null) {
                                        var266.listener.dispose(var266);
                                    }
                                    var305 = 0;
                                    while (true) {
                                        if (var305 >= listeners2.length) {
                                            break;
                                        }
                                        listeners2[var305].dispose(var266);
                                        var305++;
                                    }
                                    var311 = queue8.AnimationState_this;
                                    queue8.AnimationState_this.trackEntryPool.free(var266);
                                case 4:
                                    if (var266.listener != null) {
                                        var266.listener.complete(var266);
                                    }
                                    var316 = 0;
                                    while (true) {
                                        if (var316 >= listeners2.length) {
                                            break;
                                        }
                                        listeners2[var316].complete(var266);
                                        var316++;
                                    }
                                case 5:
                                    var323 = var259;
                                    var259++;
                                    dyn3 = objects5[var323 + 2];
                                    var51 = dyn3;
                                    if (var266.listener != null) {
                                        var266.listener.event(var266, var51);
                                    }
                                    var329 = 0;
                                    while (true) {
                                        if (var329 >= listeners2.length) {
                                            break;
                                        }
                                        listeners2[var329].event(var266, var51);
                                        var329++;
                                    }
                            }
                        }
                        var259 += 2;
                    }
                    objects2 = queue8.objects;
                    objects2.splice(0, objects2.length);
                    queue8.drainDisabled = false;
                }
            case "idleLoadAtk2":
                var animState2: spine.AnimationState = this.anim.state;
                var findAnimation3: spine.Animation = animState2.data.skeletonData.findAnimation("loadAtk2");
                if (findAnimation3 == null) {
                    throw new spine.support.error.IllegalArgumentException("Animation not found: " + "loadAtk2");
                }
                if (findAnimation3 == null) {
                    throw new spine.support.error.IllegalArgumentException("animation cannot be null.");
                }
                var var352: Bool = true;
                if (animState2.tracks.length > 0) {
                    var359 = animState2.tracks[0];
                } else {
                    tracks4 = cast animState2.tracks;
                    length6 = tracks4.length;
                    if (length6 > 1) {
                        tracks4.splice(1, 1 - length6);
                    } else {
                        if (length6 < 1) {
                            tracks4[1 - 1] = null;
                        }
                    }
                    var359 = null;
                }
                if (var359 != null) {
                    if (var359.nextTrackLast == -1.0) {
                        animState2.tracks[0] = var359.mixingFrom;
                        queue9 = animState2.queue;
                        queue9.objects.push(1);
                        queue9.objects.push(var359);
                        queue10 = animState2.queue;
                        queue10.objects.push(2);
                        queue10.objects.push(var359);
                        queue10.AnimationState_this.animationsChanged = true;
                        var396 = var359.next;
                        while (var396 != null) {
                            queue11 = animState2.queue;
                            queue11.objects.push(3);
                            objects6 = queue11.objects;
                            queue11.objects.push(var396);
                            var396 = var396.next;
                        }
                        var359.next = null;
                        var359 = var359.mixingFrom;
                        var352 = false;
                    } else {
                        var408 = var359.next;
                        while (var408 != null) {
                            queue12 = animState2.queue;
                            queue12.objects.push(3);
                            objects7 = queue12.objects;
                            queue12.objects.push(var408);
                            var408 = var408.next;
                        }
                        var359.next = null;
                    }
                }
                var obtain3: spine.AnimationState.TrackEntry = animState2.trackEntryPool.obtain();
                obtain3.trackIndex = 0;
                obtain3.animation = findAnimation3;
                obtain3.loop = true;
                obtain3.eventThreshold = 0.0;
                obtain3.attachmentThreshold = 0.0;
                obtain3.drawOrderThreshold = 0.0;
                obtain3.animationStart = 0.0;
                obtain3.animationEnd = findAnimation3.getDuration();
                obtain3.animationLast = -1.0;
                obtain3.nextAnimationLast = -1.0;
                obtain3.delay = 0.0;
                obtain3.trackTime = 0.0;
                obtain3.trackLast = -1.0;
                obtain3.nextTrackLast = -1.0;
                obtain3.trackEnd = 999999999.0;
                obtain3.timeScale = 1.0;
                obtain3.alpha = 1.0;
                obtain3.interruptAlpha = 1.0;
                obtain3.mixTime = 0.0;
                if (var359 == null) {
                    var440 = 0.0;
                } else {
                    data3 = animState2.data;
                    animation3 = var359.animation;
                    if (animation3 == null) {
                        throw new spine.support.error.IllegalArgumentException("from cannot be null.");
                    }
                    if (findAnimation3 == null) {
                        throw new spine.support.error.IllegalArgumentException("to cannot be null.");
                    }
                    data3.tempAnimationStateDataKey.a1 = animation3;
                    data3.tempAnimationStateDataKey.a2 = findAnimation3;
                    tempAnimationStateDataKey3 = data3.tempAnimationStateDataKey;
                    defaultMix3 = data3.defaultMix;
                    get3 = cast data3.animationToMixTime.get(tempAnimationStateDataKey3.getHashCode());
                    var455 = defaultMix3;
                    if (get3 != null) {
                        length7 = get3.length;
                        for (var458 in 0...length7) {
                            var460 = get3[var458];
                            key3 = var460.key;
                            if ((var460.key : spine.AnimationStateData.AnimationStateDataKey).equals(tempAnimationStateDataKey3)) {
                                value3 = var460.value;
                                var455 = cast(var460.value, Float);
                                break;
                            }
                        }
                    }
                    var440 = var455;
                }
                obtain3.mixDuration = var440;
                if (animState2.tracks.length > 0) {
                    var474 = animState2.tracks[0];
                } else {
                    tracks5 = cast animState2.tracks;
                    length8 = tracks5.length;
                    if (length8 > 1) {
                        tracks5.splice(1, 1 - length8);
                    } else {
                        if (length8 < 1) {
                            tracks5[1 - 1] = null;
                        }
                    }
                    var474 = null;
                }
                animState2.tracks[0] = obtain3;
                if (var474 != null) {
                    if (var352) {
                        queue13 = animState2.queue;
                        queue13.objects.push(1);
                        queue13.objects.push(var474);
                    }
                    obtain3.mixingFrom = var474;
                    obtain3.mixTime = 0.0;
                    if (var474.mixingFrom != null && var474.mixDuration > 0.0) {
                        obtain3.interruptAlpha *= Std.int(Math.min(1.0, Std.int(var474.mixTime / var474.mixDuration)));
                    }
                    timelinesRotation3 = var474.timelinesRotation;
                    (cast timelinesRotation3.splice(0, timelinesRotation3.length) : std.Array<Float>);
                }
                var queue14: spine.AnimationState.EventQueue = animState2.queue;
                queue14.objects.push(0);
                queue14.objects.push(obtain3);
                queue14.AnimationState_this.animationsChanged = true;
                var queue15: spine.AnimationState.EventQueue = animState2.queue;
                if (!queue15.drainDisabled) {
                    queue15.drainDisabled = true;
                    objects8 = queue15.objects;
                    listeners3 = cast queue15.AnimationState_this.listeners;
                    var534 = 0;
                    while (true) {
                        length9 = objects8.length;
                        if (var534 >= length9) {
                            break;
                        }
                        dyn4 = objects8[var534];
                        var537 = cast(dyn4, Int);
                        dyn5 = objects8[var534 + 1];
                        var541 = dyn5;
                        if (true) {
                            switch (var537) {
                                case 0:
                                    if (var541.listener != null) {
                                        var541.listener.start(var541);
                                    }
                                    var546 = 0;
                                    while (true) {
                                        if (var546 >= listeners3.length) {
                                            break;
                                        }
                                        listeners3[var546].start(var541);
                                        var546++;
                                    }
                                case 1:
                                    if (var541.listener != null) {
                                        var541.listener.interrupt(var541);
                                    }
                                    var555 = 0;
                                    while (true) {
                                        if (var555 >= listeners3.length) {
                                            break;
                                        }
                                        listeners3[var555].interrupt(var541);
                                        var555++;
                                    }
                                case 2:
                                    if (var541.listener != null) {
                                        var541.listener.end(var541);
                                    }
                                    var564 = 0;
                                    while (true) {
                                        if (var564 >= listeners3.length) {
                                            break;
                                        }
                                        listeners3[var564].end(var541);
                                        var564++;
                                    }
                                    if (var541.listener != null) {
                                        var541.listener.dispose(var541);
                                    }
                                    var572 = 0;
                                    while (true) {
                                        if (var572 >= listeners3.length) {
                                            break;
                                        }
                                        listeners3[var572].dispose(var541);
                                        var572++;
                                    }
                                    var578 = queue15.AnimationState_this;
                                    queue15.AnimationState_this.trackEntryPool.free(var541);
                                case 3:
                                    if (var541.listener != null) {
                                        var541.listener.dispose(var541);
                                    }
                                    var583 = 0;
                                    while (true) {
                                        if (var583 >= listeners3.length) {
                                            break;
                                        }
                                        listeners3[var583].dispose(var541);
                                        var583++;
                                    }
                                    var589 = queue15.AnimationState_this;
                                    queue15.AnimationState_this.trackEntryPool.free(var541);
                                case 4:
                                    if (var541.listener != null) {
                                        var541.listener.complete(var541);
                                    }
                                    var594 = 0;
                                    while (true) {
                                        if (var594 >= listeners3.length) {
                                            break;
                                        }
                                        listeners3[var594].complete(var541);
                                        var594++;
                                    }
                                case 5:
                                    var601 = var534;
                                    var534++;
                                    dyn6 = objects8[var601 + 2];
                                    var605 = dyn6;
                                    if (var541.listener != null) {
                                        var541.listener.event(var541, var605);
                                    }
                                    var608 = 0;
                                    while (true) {
                                        if (var608 >= listeners3.length) {
                                            break;
                                        }
                                        listeners3[var608].event(var541, var605);
                                        var608++;
                                    }
                            }
                        }
                        var534 += 2;
                    }
                    objects9 = queue15.objects;
                    objects9.splice(0, objects9.length);
                    queue15.drainDisabled = false;
                }
            case "idleLoadAtk3":
                var animState3: spine.AnimationState = this.anim.state;
                var findAnimation4: spine.Animation = animState3.data.skeletonData.findAnimation("loadAtk3");
                if (findAnimation4 == null) {
                    throw new spine.support.error.IllegalArgumentException("Animation not found: " + "loadAtk3");
                }
                if (findAnimation4 == null) {
                    throw new spine.support.error.IllegalArgumentException("animation cannot be null.");
                }
                var var633: Bool = true;
                if (animState3.tracks.length > 0) {
                    var640 = animState3.tracks[0];
                } else {
                    tracks6 = cast animState3.tracks;
                    length10 = tracks6.length;
                    if (length10 > 1) {
                        tracks6.splice(1, 1 - length10);
                    } else {
                        if (length10 < 1) {
                            tracks6[1 - 1] = null;
                        }
                    }
                    var640 = null;
                }
                if (var640 != null) {
                    if (var640.nextTrackLast == -1.0) {
                        animState3.tracks[0] = var640.mixingFrom;
                        queue16 = animState3.queue;
                        queue16.objects.push(1);
                        queue16.objects.push(var640);
                        queue17 = animState3.queue;
                        queue17.objects.push(2);
                        queue17.objects.push(var640);
                        queue17.AnimationState_this.animationsChanged = true;
                        var677 = var640.next;
                        while (var677 != null) {
                            queue18 = animState3.queue;
                            queue18.objects.push(3);
                            objects10 = queue18.objects;
                            queue18.objects.push(var677);
                            var677 = var677.next;
                        }
                        var640.next = null;
                        var640 = var640.mixingFrom;
                        var633 = false;
                    } else {
                        var689 = var640.next;
                        while (var689 != null) {
                            queue19 = animState3.queue;
                            queue19.objects.push(3);
                            objects11 = queue19.objects;
                            queue19.objects.push(var689);
                            var689 = var689.next;
                        }
                        var640.next = null;
                    }
                }
                var obtain4: spine.AnimationState.TrackEntry = animState3.trackEntryPool.obtain();
                obtain4.trackIndex = 0;
                obtain4.animation = findAnimation4;
                obtain4.loop = true;
                obtain4.eventThreshold = 0.0;
                obtain4.attachmentThreshold = 0.0;
                obtain4.drawOrderThreshold = 0.0;
                obtain4.animationStart = 0.0;
                obtain4.animationEnd = findAnimation4.getDuration();
                obtain4.animationLast = -1.0;
                obtain4.nextAnimationLast = -1.0;
                obtain4.delay = 0.0;
                obtain4.trackTime = 0.0;
                obtain4.trackLast = -1.0;
                obtain4.nextTrackLast = -1.0;
                obtain4.trackEnd = 999999999.0;
                obtain4.timeScale = 1.0;
                obtain4.alpha = 1.0;
                obtain4.interruptAlpha = 1.0;
                obtain4.mixTime = 0.0;
                if (var640 == null) {
                    var721 = 0.0;
                } else {
                    data4 = animState3.data;
                    animation4 = var640.animation;
                    if (animation4 == null) {
                        throw new spine.support.error.IllegalArgumentException("from cannot be null.");
                    }
                    if (findAnimation4 == null) {
                        throw new spine.support.error.IllegalArgumentException("to cannot be null.");
                    }
                    data4.tempAnimationStateDataKey.a1 = animation4;
                    data4.tempAnimationStateDataKey.a2 = findAnimation4;
                    tempAnimationStateDataKey4 = data4.tempAnimationStateDataKey;
                    defaultMix4 = data4.defaultMix;
                    get4 = cast data4.animationToMixTime.get(tempAnimationStateDataKey4.getHashCode());
                    var736 = defaultMix4;
                    if (get4 != null) {
                        length11 = get4.length;
                        for (var739 in 0...length11) {
                            var741 = get4[var739];
                            key4 = var741.key;
                            if ((var741.key : spine.AnimationStateData.AnimationStateDataKey).equals(tempAnimationStateDataKey4)) {
                                value4 = var741.value;
                                var736 = cast(var741.value, Float);
                                break;
                            }
                        }
                    }
                    var721 = var736;
                }
                obtain4.mixDuration = var721;
                if (animState3.tracks.length > 0) {
                    var755 = animState3.tracks[0];
                } else {
                    tracks7 = cast animState3.tracks;
                    length12 = tracks7.length;
                    if (length12 > 1) {
                        tracks7.splice(1, 1 - length12);
                    } else {
                        if (length12 < 1) {
                            tracks7[1 - 1] = null;
                        }
                    }
                    var755 = null;
                }
                animState3.tracks[0] = obtain4;
                if (var755 != null) {
                    if (var633) {
                        queue20 = animState3.queue;
                        queue20.objects.push(1);
                        queue20.objects.push(var755);
                    }
                    obtain4.mixingFrom = var755;
                    obtain4.mixTime = 0.0;
                    if (var755.mixingFrom != null && var755.mixDuration > 0.0) {
                        obtain4.interruptAlpha *= Std.int(Math.min(1.0, Std.int(var755.mixTime / var755.mixDuration)));
                    }
                    timelinesRotation4 = var755.timelinesRotation;
                    (cast timelinesRotation4.splice(0, timelinesRotation4.length) : std.Array<Float>);
                }
                var queue21: spine.AnimationState.EventQueue = animState3.queue;
                queue21.objects.push(0);
                queue21.objects.push(obtain4);
                queue21.AnimationState_this.animationsChanged = true;
                var queue22: spine.AnimationState.EventQueue = animState3.queue;
                if (!queue22.drainDisabled) {
                    queue22.drainDisabled = true;
                    objects12 = queue22.objects;
                    listeners4 = cast queue22.AnimationState_this.listeners;
                    var815 = 0;
                    while (true) {
                        length13 = objects12.length;
                        if (var815 >= length13) {
                            break;
                        }
                        dyn7 = objects12[var815];
                        var818 = cast(dyn7, Int);
                        dyn8 = objects12[var815 + 1];
                        var822 = dyn8;
                        if (true) {
                            switch (var818) {
                                case 0:
                                    if (var822.listener != null) {
                                        var822.listener.start(var822);
                                    }
                                    var827 = 0;
                                    while (true) {
                                        if (var827 >= listeners4.length) {
                                            break;
                                        }
                                        listeners4[var827].start(var822);
                                        var827++;
                                    }
                                case 1:
                                    if (var822.listener != null) {
                                        var822.listener.interrupt(var822);
                                    }
                                    var836 = 0;
                                    while (true) {
                                        if (var836 >= listeners4.length) {
                                            break;
                                        }
                                        listeners4[var836].interrupt(var822);
                                        var836++;
                                    }
                                case 2:
                                    if (var822.listener != null) {
                                        var822.listener.end(var822);
                                    }
                                    var845 = 0;
                                    while (true) {
                                        if (var845 >= listeners4.length) {
                                            break;
                                        }
                                        listeners4[var845].end(var822);
                                        var845++;
                                    }
                                    if (var822.listener != null) {
                                        var822.listener.dispose(var822);
                                    }
                                    var853 = 0;
                                    while (true) {
                                        if (var853 >= listeners4.length) {
                                            break;
                                        }
                                        listeners4[var853].dispose(var822);
                                        var853++;
                                    }
                                    var859 = queue22.AnimationState_this;
                                    queue22.AnimationState_this.trackEntryPool.free(var822);
                                case 3:
                                    if (var822.listener != null) {
                                        var822.listener.dispose(var822);
                                    }
                                    var864 = 0;
                                    while (true) {
                                        if (var864 >= listeners4.length) {
                                            break;
                                        }
                                        listeners4[var864].dispose(var822);
                                        var864++;
                                    }
                                    var870 = queue22.AnimationState_this;
                                    queue22.AnimationState_this.trackEntryPool.free(var822);
                                case 4:
                                    if (var822.listener != null) {
                                        var822.listener.complete(var822);
                                    }
                                    var875 = 0;
                                    while (true) {
                                        if (var875 >= listeners4.length) {
                                            break;
                                        }
                                        listeners4[var875].complete(var822);
                                        var875++;
                                    }
                                case 5:
                                    var882 = var815;
                                    var815++;
                                    dyn9 = objects12[var882 + 2];
                                    var886 = dyn9;
                                    if (var822.listener != null) {
                                        var822.listener.event(var822, var886);
                                    }
                                    var889 = 0;
                                    while (true) {
                                        if (var889 >= listeners4.length) {
                                            break;
                                        }
                                        listeners4[var889].event(var822, var886);
                                        var889++;
                                    }
                            }
                        }
                        var815 += 2;
                    }
                    objects13 = queue22.objects;
                    objects13.splice(0, objects13.length);
                    queue22.drainDisabled = false;
                }
            case "idleLoadAtk4":
                var animState4: spine.AnimationState = this.anim.state;
                var findAnimation5: spine.Animation = animState4.data.skeletonData.findAnimation("loadAtk4");
                if (findAnimation5 == null) {
                    throw new spine.support.error.IllegalArgumentException("Animation not found: " + "loadAtk4");
                }
                if (findAnimation5 == null) {
                    throw new spine.support.error.IllegalArgumentException("animation cannot be null.");
                }
                var var914: Bool = true;
                if (animState4.tracks.length > 0) {
                    var921 = animState4.tracks[0];
                } else {
                    tracks8 = cast animState4.tracks;
                    length14 = tracks8.length;
                    if (length14 > 1) {
                        tracks8.splice(1, 1 - length14);
                    } else {
                        if (length14 < 1) {
                            tracks8[1 - 1] = null;
                        }
                    }
                    var921 = null;
                }
                if (var921 != null) {
                    if (var921.nextTrackLast == -1.0) {
                        animState4.tracks[0] = var921.mixingFrom;
                        queue23 = animState4.queue;
                        queue23.objects.push(1);
                        queue23.objects.push(var921);
                        queue24 = animState4.queue;
                        queue24.objects.push(2);
                        queue24.objects.push(var921);
                        queue24.AnimationState_this.animationsChanged = true;
                        var958 = var921.next;
                        while (var958 != null) {
                            queue25 = animState4.queue;
                            queue25.objects.push(3);
                            objects14 = queue25.objects;
                            queue25.objects.push(var958);
                            var958 = var958.next;
                        }
                        var921.next = null;
                        var921 = var921.mixingFrom;
                        var914 = false;
                    } else {
                        var970 = var921.next;
                        while (var970 != null) {
                            queue26 = animState4.queue;
                            queue26.objects.push(3);
                            objects15 = queue26.objects;
                            queue26.objects.push(var970);
                            var970 = var970.next;
                        }
                        var921.next = null;
                    }
                }
                var obtain5: spine.AnimationState.TrackEntry = animState4.trackEntryPool.obtain();
                obtain5.trackIndex = 0;
                obtain5.animation = findAnimation5;
                obtain5.loop = true;
                obtain5.eventThreshold = 0.0;
                obtain5.attachmentThreshold = 0.0;
                obtain5.drawOrderThreshold = 0.0;
                obtain5.animationStart = 0.0;
                obtain5.animationEnd = findAnimation5.getDuration();
                obtain5.animationLast = -1.0;
                obtain5.nextAnimationLast = -1.0;
                obtain5.delay = 0.0;
                obtain5.trackTime = 0.0;
                obtain5.trackLast = -1.0;
                obtain5.nextTrackLast = -1.0;
                obtain5.trackEnd = 999999999.0;
                obtain5.timeScale = 1.0;
                obtain5.alpha = 1.0;
                obtain5.interruptAlpha = 1.0;
                obtain5.mixTime = 0.0;
                if (var921 == null) {
                    var1002 = 0.0;
                } else {
                    data5 = animState4.data;
                    animation5 = var921.animation;
                    if (animation5 == null) {
                        throw new spine.support.error.IllegalArgumentException("from cannot be null.");
                    }
                    if (findAnimation5 == null) {
                        throw new spine.support.error.IllegalArgumentException("to cannot be null.");
                    }
                    data5.tempAnimationStateDataKey.a1 = animation5;
                    data5.tempAnimationStateDataKey.a2 = findAnimation5;
                    tempAnimationStateDataKey5 = data5.tempAnimationStateDataKey;
                    defaultMix5 = data5.defaultMix;
                    get5 = cast data5.animationToMixTime.get(tempAnimationStateDataKey5.getHashCode());
                    var1017 = defaultMix5;
                    if (get5 != null) {
                        length15 = get5.length;
                        for (var1020 in 0...length15) {
                            var1022 = get5[var1020];
                            key5 = var1022.key;
                            if ((var1022.key : spine.AnimationStateData.AnimationStateDataKey).equals(tempAnimationStateDataKey5)) {
                                value5 = var1022.value;
                                var1017 = cast(var1022.value, Float);
                                break;
                            }
                        }
                    }
                    var1002 = var1017;
                }
                obtain5.mixDuration = var1002;
                if (animState4.tracks.length > 0) {
                    var1036 = animState4.tracks[0];
                } else {
                    tracks9 = cast animState4.tracks;
                    length16 = tracks9.length;
                    if (length16 > 1) {
                        tracks9.splice(1, 1 - length16);
                    } else {
                        if (length16 < 1) {
                            tracks9[1 - 1] = null;
                        }
                    }
                    var1036 = null;
                }
                animState4.tracks[0] = obtain5;
                if (var1036 != null) {
                    if (var914) {
                        queue27 = animState4.queue;
                        queue27.objects.push(1);
                        queue27.objects.push(var1036);
                    }
                    obtain5.mixingFrom = var1036;
                    obtain5.mixTime = 0.0;
                    if (var1036.mixingFrom != null && var1036.mixDuration > 0.0) {
                        obtain5.interruptAlpha *= Std.int(Math.min(1.0, Std.int(var1036.mixTime / var1036.mixDuration)));
                    }
                    timelinesRotation5 = var1036.timelinesRotation;
                    (cast timelinesRotation5.splice(0, timelinesRotation5.length) : std.Array<Float>);
                }
                var queue28: spine.AnimationState.EventQueue = animState4.queue;
                queue28.objects.push(0);
                queue28.objects.push(obtain5);
                queue28.AnimationState_this.animationsChanged = true;
                var queue29: spine.AnimationState.EventQueue = animState4.queue;
                if (!queue29.drainDisabled) {
                    queue29.drainDisabled = true;
                    objects16 = queue29.objects;
                    listeners5 = cast queue29.AnimationState_this.listeners;
                    var1096 = 0;
                    while (true) {
                        length17 = objects16.length;
                        if (var1096 >= length17) {
                            break;
                        }
                        dyn10 = objects16[var1096];
                        var1099 = cast(dyn10, Int);
                        dyn11 = objects16[var1096 + 1];
                        var1103 = dyn11;
                        if (true) {
                            switch (var1099) {
                                case 0:
                                    if (var1103.listener != null) {
                                        var1103.listener.start(var1103);
                                    }
                                    var1108 = 0;
                                    while (true) {
                                        if (var1108 >= listeners5.length) {
                                            break;
                                        }
                                        listeners5[var1108].start(var1103);
                                        var1108++;
                                    }
                                case 1:
                                    if (var1103.listener != null) {
                                        var1103.listener.interrupt(var1103);
                                    }
                                    var1117 = 0;
                                    while (true) {
                                        if (var1117 >= listeners5.length) {
                                            break;
                                        }
                                        listeners5[var1117].interrupt(var1103);
                                        var1117++;
                                    }
                                case 2:
                                    if (var1103.listener != null) {
                                        var1103.listener.end(var1103);
                                    }
                                    var1126 = 0;
                                    while (true) {
                                        if (var1126 >= listeners5.length) {
                                            break;
                                        }
                                        listeners5[var1126].end(var1103);
                                        var1126++;
                                    }
                                    if (var1103.listener != null) {
                                        var1103.listener.dispose(var1103);
                                    }
                                    var1134 = 0;
                                    while (true) {
                                        if (var1134 >= listeners5.length) {
                                            break;
                                        }
                                        listeners5[var1134].dispose(var1103);
                                        var1134++;
                                    }
                                    var1140 = queue29.AnimationState_this;
                                    queue29.AnimationState_this.trackEntryPool.free(var1103);
                                case 3:
                                    if (var1103.listener != null) {
                                        var1103.listener.dispose(var1103);
                                    }
                                    var1145 = 0;
                                    while (true) {
                                        if (var1145 >= listeners5.length) {
                                            break;
                                        }
                                        listeners5[var1145].dispose(var1103);
                                        var1145++;
                                    }
                                    var1151 = queue29.AnimationState_this;
                                    queue29.AnimationState_this.trackEntryPool.free(var1103);
                                case 4:
                                    if (var1103.listener != null) {
                                        var1103.listener.complete(var1103);
                                    }
                                    var1156 = 0;
                                    while (true) {
                                        if (var1156 >= listeners5.length) {
                                            break;
                                        }
                                        listeners5[var1156].complete(var1103);
                                        var1156++;
                                    }
                                case 5:
                                    var1163 = var1096;
                                    var1096++;
                                    dyn12 = objects16[var1163 + 2];
                                    var1167 = dyn12;
                                    if (var1103.listener != null) {
                                        var1103.listener.event(var1103, var1167);
                                    }
                                    var1170 = 0;
                                    while (true) {
                                        if (var1170 >= listeners5.length) {
                                            break;
                                        }
                                        listeners5[var1170].event(var1103, var1167);
                                        var1170++;
                                    }
                            }
                        }
                        var1096 += 2;
                    }
                    objects17 = queue29.objects;
                    objects17.splice(0, objects17.length);
                    queue29.drainDisabled = false;
                }
            case "atk1", "disappear", "wallDisappear1", "wallDisappear2":
                this.anim.set_visible(false);
        }
    }

    public function getCLID(): Int {
        return en.mob.boss.mamaTick.TickArm.__clid;
    }

    public function serialize(__ctx: hxbit.Serializer): Void {
        var rx2: Float = this.rx;
        var out2: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out2.size) < (@:privateAccess out2.pos) + 4) {
            (@:privateAccess out2.__expand(0));
        }
        if ((@:privateAccess out2.pos) & 3 == 0) {
            (@:privateAccess out2.b).setF32((@:privateAccess out2.pos), rx2);
        } else {
            var bytesAlignBuffer: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer.setF32(0, rx2);
            ((@:privateAccess out2.b)).blit((@:privateAccess out2.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out2.pos += 4;
        var ry2: Float = this.ry;
        var out3: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out3.size) < (@:privateAccess out3.pos) + 4) {
            (@:privateAccess out3.__expand(0));
        }
        if ((@:privateAccess out3.pos) & 3 == 0) {
            (@:privateAccess out3.b).setF32((@:privateAccess out3.pos), ry2);
        } else {
            var bytesAlignBuffer2: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer2.setF32(0, ry2);
            ((@:privateAccess out3.b)).blit((@:privateAccess out3.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out3.pos += 4;
        __ctx.addKnownRef(this.mama);
    }

    public function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = new hxbit.Schema();
        schema.fieldsNames.push("rx");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("ry");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("mama");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PSerializable("en.mob.boss.MamaTick"));
        schema.isFinal = hxbit.Serializer.isClassFinal(en.mob.boss.mamaTick.TickArm.__clid);
        return schema;
    }

    public function unserializeInit(): Void {
    }

    public function unserialize(__ctx: hxbit.Serializer): Void {
        var float: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.rx = float;
        var float2: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.ry = float2;
        this.mama = (cast __ctx.getRef(en.mob.boss.MamaTick, en.mob.boss.MamaTick.__clid) : en.mob.boss.MamaTick);
    }
}
