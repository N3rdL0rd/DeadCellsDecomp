// This file has been completely decompiled.
package en.mob.boss;

import shader.GlowKey;

class DookuBeastSpr implements hxbit.Serializable implements spine.AnimationStateListener {
    public static var __clid: Int = hxbit.Serializer.registerClass(en.mob.boss.DookuBeastSpr);

    public var rx: Float;
    public var ry: Float;
    public var dooku: en.mob.boss.DookuBeast;
    public var anim: spine.SpineAnimation;
    public var headBone: spine.Bone;
    public var leftHandBone: spine.Bone;
    public var glowShader: GlowKey;
    public var baseColor: Int;
    public var targetInnerColor: Int;
    public var targetOuterColor: Int;
    public var colorLerpSpeed: Float;
    public var glowPower: Float;
    public var __uid: Int;

    public function new(dooku: en.mob.boss.DookuBeast, rx: Float, ry: Float) {
        var var63: Float;
        var var94: Int;
        var var99: Float;
        var var100: Float;
        var skin2: spine.Skin;
        var index3: Int = 0;
        var name5: String = null;
        var keyPool2: spine.support.utils.Pool = cast null;
        var var33: Dynamic = null;
        var var109: spine.Skin.Key = cast null;
        var var544: Int = 0;
        var var98: Int = 0;
        var charCodeAt2: Null<Int> = null;
        var var547: Int = 0;
        var var115: Int = 0;
        var var116: Float = 0.0;
        var var573: spine.Skin;
        var var125: spine.support.utils.AttachmentMap.Entry<spine.Skin.Key, spine.attachments.Attachment>;
        var var110: spine.Skin.Key;
        var var128: Bool;
        var var126: spine.Skin.Key;
        var value2: Dynamic;
        var mesh3: spine.attachments.MeshAttachment;
        var var117: Float = 0.0;
        var var134: Float = 0.0;
        var var133: Float = 0.0;
        var var136: Float = 0.0;
        var var127: Bool = false;
        var var137: Float = 0.0;
        var name8: String = null;
        var findSlot4: spine.SlotData = cast null;
        var var106: CrashlinkStructs.Rec14778 = cast null;
        var name9: String = null;
        var size2: Int = 0;
        var attachmentTimeline: spine.Animation.AttachmentTimeline = cast null;
        var index4: Int = 0;
        var var704: Int = 0;
        var var148: CrashlinkStructs.Rec14778 = cast null;
        var string22: String = null;
        var frames2: Array<Float> = null;
        var attachmentNames2: Array<Dynamic> = null;
        var next2: CrashlinkStructs.Rec14778 = cast null;
        var frames3: Array<Float> = null;
        var size3: Int = 0;
        var colorTimeline: spine.Animation.ColorTimeline = cast null;
        var index5: Int = 0;
        var var727: Int = 0;
        var var728: CrashlinkStructs.Rec14778 = cast null;
        var string23: String = null;
        var valueOf4: spine.support.graphics.Color = cast null;
        var var736: Int = 0;
        var frames4: Array<Float> = null;
        var frames5: Array<Float> = null;
        var frames6: Array<Float> = null;
        var frames7: Array<Float> = null;
        var frames8: Array<Float> = null;
        var get8: CrashlinkStructs.Rec14778 = cast null;
        var var140: Float = 0.0;
        var var154: Float = 0.0;
        var next3: CrashlinkStructs.Rec14778 = cast null;
        var curves2: Array<Float> = null;
        var size4: Int = 0;
        var twoColorTimeline: spine.Animation.TwoColorTimeline = cast null;
        var index6: Int = 0;
        var var806: Int = 0;
        var var807: CrashlinkStructs.Rec14778 = cast null;
        var string24: String = null;
        var valueOf5: spine.support.graphics.Color = cast null;
        var string25: String = null;
        var valueOf6: spine.support.graphics.Color = cast null;
        var var819: Int = 0;
        var frames9: Array<Float> = null;
        var frames10: Array<Float> = null;
        var frames11: Array<Float> = null;
        var frames12: Array<Float> = null;
        var frames13: Array<Float> = null;
        var frames14: Array<Float> = null;
        var frames15: Array<Float> = null;
        var frames16: Array<Float> = null;
        var get9: CrashlinkStructs.Rec14778 = cast null;
        var var153: Float = 0.0;
        var var155: Float = 0.0;
        var var157: Float = 0.0;
        var next4: CrashlinkStructs.Rec14778 = cast null;
        var curves3: Array<Float> = null;
        var next5: CrashlinkStructs.Rec14778 = cast null;
        var next6: CrashlinkStructs.Rec14778 = cast null;
        var name10: String = null;
        var findBone9: spine.BoneData = cast null;
        var var925: CrashlinkStructs.Rec14778 = cast null;
        var name11: String = null;
        var size5: Int = 0;
        var rotateTimeline: spine.Animation.RotateTimeline = cast null;
        var index7: Int = 0;
        var var930: Int = 0;
        var var931: CrashlinkStructs.Rec14778 = cast null;
        var var937: Int = 0;
        var frames17: Array<Float> = null;
        var frames18: Array<Float> = null;
        var get3: CrashlinkStructs.Rec14778 = cast null;
        var var156: Float = 0.0;
        var var158: Float = 0.0;
        var var161: Float = 0.0;
        var next7: CrashlinkStructs.Rec14778 = cast null;
        var curves4: Array<Float> = null;
        var var987: spine.Animation.TranslateTimeline = cast null;
        var size6: Int = 0;
        var translateTimeline: spine.Animation.TranslateTimeline = cast null;
        var index8: Int = 0;
        var var992: Int = 0;
        var var993: CrashlinkStructs.Rec14778 = cast null;
        var var162: Float = 0.0;
        var var167: Float = 0.0;
        var var1001: Int = 0;
        var frames19: Array<Float> = null;
        var get10: CrashlinkStructs.Rec14778 = cast null;
        var var168: Float = 0.0;
        var var169: Float = 0.0;
        var var174: Float = 0.0;
        var var176: Float = 0.0;
        var next8: CrashlinkStructs.Rec14778 = cast null;
        var curves5: Array<Float> = null;
        var var159: Float = 0.0;
        var next9: CrashlinkStructs.Rec14778 = cast null;
        var next10: CrashlinkStructs.Rec14778 = cast null;
        var name12: String = null;
        var findIkConstraint2: spine.IkConstraintData = cast null;
        var size7: Int = 0;
        var ikConstraintTimeline: spine.Animation.IkConstraintTimeline = cast null;
        var animDataIkConstraints2: Array<spine.IkConstraintData> = null;
        var indexOf2: Int = 0;
        var var1072: Int = 0;
        var var1073: CrashlinkStructs.Rec14778 = cast null;
        var var1081: Int = 0;
        var var1082: Int = 0;
        var frames20: Array<Float> = null;
        var frames21: Array<Float> = null;
        var get11: CrashlinkStructs.Rec14778 = cast null;
        var var163: Float = 0.0;
        var var177: Float = 0.0;
        var next11: CrashlinkStructs.Rec14778 = cast null;
        var curves6: Array<Float> = null;
        var var175: Float = 0.0;
        var next12: CrashlinkStructs.Rec14778 = cast null;
        var name13: String = null;
        var findTransformConstraint2: spine.TransformConstraintData = cast null;
        var size8: Int = 0;
        var transformConstraintTimeline: spine.Animation.TransformConstraintTimeline = cast null;
        var animDataTransformConstraints2: Array<spine.TransformConstraintData> = null;
        var indexOf3: Int = 0;
        var var1135: Int = 0;
        var var1136: CrashlinkStructs.Rec14778 = cast null;
        var var178: Float = 0.0;
        var var180: Float = 0.0;
        var var183: Float = 0.0;
        var var1152: Int = 0;
        var frames22: Array<Float> = null;
        var frames23: Array<Float> = null;
        var frames24: Array<Float> = null;
        var frames25: Array<Float> = null;
        var frames26: Array<Float> = null;
        var get4: CrashlinkStructs.Rec14778 = cast null;
        var var179: Float = 0.0;
        var var181: Float = 0.0;
        var var186: Float = 0.0;
        var next13: CrashlinkStructs.Rec14778 = cast null;
        var curves7: Array<Float> = null;
        var var185: Float = 0.0;
        var next14: CrashlinkStructs.Rec14778 = cast null;
        var name14: String = null;
        var findPathConstraint2: spine.PathConstraintData = cast null;
        var animDataPathConstraints2: Array<spine.PathConstraintData> = null;
        var indexOf4: Int = 0;
        var var1232: CrashlinkStructs.Rec14778 = cast null;
        var name15: String = null;
        var pathConstraintMixTimeline: spine.Animation.PathConstraintMixTimeline = cast null;
        var var1295: CrashlinkStructs.Rec14778 = cast null;
        var var191: Float = 0.0;
        var var1304: Int = 0;
        var frames28: Array<Float> = null;
        var get12: CrashlinkStructs.Rec14778 = cast null;
        var var189: Float = 0.0;
        var var198: Float = 0.0;
        var var199: Float = 0.0;
        var var201: Float = 0.0;
        var next16: CrashlinkStructs.Rec14778 = cast null;
        var curves9: Array<Float> = null;
        var pathConstraintSpacingTimeline: spine.Animation.PathConstraintSpacingTimeline = cast null;
        var var1237: spine.Animation.PathConstraintPositionTimeline = cast null;
        var pathConstraintPositionTimeline: spine.Animation.PathConstraintPositionTimeline = cast null;
        var var187: CrashlinkStructs.Rec14778 = cast null;
        var var1245: Int = 0;
        var frames27: Array<Float> = null;
        var get5: CrashlinkStructs.Rec14778 = cast null;
        var var188: Float = 0.0;
        var var190: Float = 0.0;
        var var192: Float = 0.0;
        var next15: CrashlinkStructs.Rec14778 = cast null;
        var curves8: Array<Float> = null;
        var next17: CrashlinkStructs.Rec14778 = cast null;
        var next18: CrashlinkStructs.Rec14778 = cast null;
        var name16: String = null;
        var findSkin2: spine.Skin = cast null;
        var var1368: CrashlinkStructs.Rec14778 = cast null;
        var name17: String = null;
        var findSlot5: spine.SlotData = cast null;
        var var1375: CrashlinkStructs.Rec14778 = cast null;
        var index9: Int = 0;
        var name18: String = null;
        var lookup4: spine.Skin.Key = cast null;
        var charCodeAt3: Null<Int> = null;
        var var1390: Int = 0;
        var lookup5: spine.Skin.Key = cast null;
        var var1399: Array<spine.support.utils.AttachmentMap.Entry<spine.Skin.Key, spine.attachments.Attachment>> = null;
        var var1400: spine.attachments.Attachment = cast null;
        var length4: Int = 0;
        var var1404: spine.support.utils.AttachmentMap.Entry<spine.Skin.Key, spine.attachments.Attachment> = null;
        var var1406: spine.Skin.Key = cast null;
        var var209: Bool = false;
        var var1407: spine.Skin.Key = cast null;
        var value3: Dynamic = null;
        var var210: spine.attachments.VertexAttachment = cast null;
        var bones6: Array<Int> = null;
        var var1418: Bool = false;
        var vertices3: Array<Float> = null;
        var size9: Int = 0;
        var deformTimeline: spine.Animation.DeformTimeline = cast null;
        var index10: Int = 0;
        var var1424: Int = 0;
        var var197: CrashlinkStructs.Rec14778 = cast null;
        var get6: CrashlinkStructs.Rec14778 = cast null;
        var var1427: Int = 0;
        var var1429: Array<Float> = null;
        var var1435: Array<Float> = null;
        var var1436: Int = 0;
        var var1438: Array<Float> = null;
        var asFloatArray2: Array<Float> = null;
        var var216: Array<Float> = null;
        var var217: Array<Float> = null;
        var size: Int = 0;
        var var1449: Int = 0;
        var size10: Int = 0;
        var var1451: Int = 0;
        var var1455: Int = 0;
        var frames29: Array<Float> = null;
        var frameVertices2: Array<Dynamic> = null;
        var get7: CrashlinkStructs.Rec14778 = cast null;
        var float2: Float = 0.0;
        var var202: Float = 0.0;
        var var205: Float = 0.0;
        var next19: CrashlinkStructs.Rec14778 = cast null;
        var curves10: Array<Float> = null;
        var max2: Float = 0.0;
        var next20: CrashlinkStructs.Rec14778 = cast null;
        var next21: CrashlinkStructs.Rec14778 = cast null;
        var next22: CrashlinkStructs.Rec14778 = cast null;
        var size11: Int = 0;
        var drawOrderTimeline: spine.Animation.DrawOrderTimeline = cast null;
        var animDataSlots3: Array<spine.SlotData> = null;
        var slotsLength: Int = 0;
        var var1527: CrashlinkStructs.Rec14778 = cast null;
        var var1528: Array<Int> = null;
        var get13: CrashlinkStructs.Rec14778 = cast null;
        var var1531: Int = 0;
        var var1536: Array<Int> = null;
        var var1538: Int = 0;
        var var1544: Int = 0;
        var size12: Int = 0;
        var var1553: Int = 0;
        var var1558: Array<Int> = null;
        var var1560: Int = 0;
        var var1566: Int = 0;
        var var1567: Int = 0;
        var var1568: CrashlinkStructs.Rec14778 = cast null;
        var string26: String = null;
        var findSlot6: spine.SlotData = cast null;
        var var1580: Int = 0;
        var var1581: Int = 0;
        var var1586: Int = 0;
        var int3: Int = 0;
        var next23: CrashlinkStructs.Rec14778 = cast null;
        var var1598: Int = 0;
        var var1599: Int = 0;
        var var1605: Int = 0;
        var var1621: Int = 0;
        var frames30: Array<Float> = null;
        var drawOrders2: Array<Dynamic> = null;
        var next24: CrashlinkStructs.Rec14778 = cast null;
        var frames31: Array<Float> = null;
        var size13: Int = 0;
        var eventTimeline: spine.Animation.EventTimeline = cast null;
        var var1647: Int = 0;
        var var1648: CrashlinkStructs.Rec14778 = cast null;
        var string27: String = null;
        var findEvent2: spine.EventData = cast null;
        var event2: spine.Event = cast null;
        var stringValue2: String = null;
        var string28: String = null;
        var var1668: Int = 0;
        var frames32: Array<Float> = null;
        var time2: Float = 0.0;
        var events2: Array<Dynamic> = null;
        var next25: CrashlinkStructs.Rec14778 = cast null;
        var frames33: Array<Float> = null;
        var var238: spine.AnimationState.TrackEntry;
        var tracks2: Array<spine.AnimationState.TrackEntry>;
        var length5: Int;
        var queue2: spine.AnimationState.EventQueue;
        var queue3: spine.AnimationState.EventQueue;
        var var1752: spine.AnimationState.TrackEntry;
        var queue4: spine.AnimationState.EventQueue;
        var objects2: Array<Dynamic>;
        var var1761: spine.AnimationState.TrackEntry;
        var queue5: spine.AnimationState.EventQueue;
        var objects3: Array<Dynamic>;
        var data2: spine.AnimationStateData;
        var animation2: spine.Animation;
        var tempAnimationStateDataKey2: spine.AnimationStateData.AnimationStateDataKey;
        var get15: Array<spine.support.utils.AnimationStateMap.Entry_AnimationStateMap<spine.AnimationStateData.AnimationStateDataKey>>;
        var var1784: Float;
        var length6: Int;
        var var245: spine.support.utils.AnimationStateMap.Entry_AnimationStateMap<spine.AnimationStateData.AnimationStateDataKey>;
        var var244: spine.AnimationStateData.AnimationStateDataKey;
        var var246: spine.AnimationState.TrackEntry;
        var tracks3: Array<spine.AnimationState.TrackEntry>;
        var length7: Int;
        var queue6: spine.AnimationState.EventQueue;
        var timelinesRotation2: Array<Float>;
        var objects4: Array<Dynamic>;
        var listeners2: Array<{ function start(a0: spine.AnimationState.TrackEntry): Void; function interrupt(a0: spine.AnimationState.TrackEntry): Void; function event(a0: spine.AnimationState.TrackEntry, a1: spine.Event): Void; function end(a0: spine.AnimationState.TrackEntry): Void; function dispose(a0: spine.AnimationState.TrackEntry): Void; function complete(a0: spine.AnimationState.TrackEntry): Void; }>;
        var var1848: Int;
        var var1850: Int;
        var var1853: spine.AnimationState.TrackEntry;
        var var1857: Int;
        var var1865: Int;
        var var1873: Int;
        var var1880: Int;
        var var1885: spine.AnimationState;
        var var1890: Int;
        var var1895: spine.AnimationState;
        var var1900: Int;
        var var1906: Int;
        var var1909: spine.Event;
        var var1912: Int;
        var objects5: Array<Dynamic>;
        var var4: Int = hxbit.Serializer.SEQ << 24;
        var var6: Int = hxbit.Serializer.UID + 1;
        hxbit.Serializer.UID = var6;
        var4 = var4 | var6;
        this.__uid = var4;
        this.glowPower = 1.0;
        this.colorLerpSpeed = 3.0;
        this.targetOuterColor = 2529687;
        this.targetInnerColor = 2529687;
        this.baseColor = 2529687;
        this.dooku = dooku;
        this.rx = rx;
        this.ry = ry;
        var img: hxd.res.Image = (cast hxd.Res.get_loader().loadCache("anims/dookuBeast/dookuBeast.png", hxd.res.Image) : hxd.res.Image);
        var satlas: hxd.res.Resource = hxd.Res.get_loader().loadCache("anims/dookuBeast/dookuBeast.satlas", hxd.res.Resource);
        var animLoader: spine.HeapsTextureLoader = new spine.HeapsTextureLoader(null, img.toTile());
        var animAtlasData: String = satlas.entry.getText();
        var skeletonJson: spine.SkeletonJson = new spine.SkeletonJson(new spine.attachments.AtlasAttachmentLoader(new spine.support.graphics.TextureAtlas(animAtlasData, animLoader)));
        skeletonJson.scale = 1.2;
        var jsonFile: hxd.res.Resource = hxd.Res.get_loader().loadCache("anims/dookuBeast/dookuBeast.json", hxd.res.Resource);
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
        var var39: CrashlinkStructs.Rec14778 = parse2.getChild("bones");
        while (var39 != null) {
            var var46: spine.BoneData = null;
            var string2: String = var39.getString("parent", null);
            if (string2 != null) {
                var findBone2: spine.BoneData = animData.findBone(string2);
                var46 = findBone2;
                if (findBone2 == null) {
                    throw new spine.support.utils.SerializationException("Parent bone not found: " + string2, null);
                }
            }
            var animDataBones: Array<spine.BoneData> = cast animData.bones;
            var4 = animData.bones.length;
            var string3: String = var39.getString("name", null);
            var boneData: spine.BoneData = new spine.BoneData(var4, string3, var46);
            var var51: Float = cast 0;
            var51 = var39.getFloat("length", var51);
            var51 *= scale2;
            boneData.length = var51;
            var var52: Float = cast 0;
            var52 = var39.getFloat("x", var52);
            var52 *= scale2;
            boneData.x = var52;
            var var53: Float = cast 0;
            var53 = var39.getFloat("y", var53);
            var53 *= scale2;
            boneData.y = var53;
            var var54: Float = cast 0;
            var54 = var39.getFloat("rotation", var54);
            boneData.rotation = var54;
            var var55: Float = cast 1;
            var55 = var39.getFloat("scaleX", var55);
            boneData.scaleX = var55;
            var var56: Float = cast 1;
            var56 = var39.getFloat("scaleY", var56);
            boneData.scaleY = var56;
            var var57: Float = cast 0;
            var57 = var39.getFloat("shearX", var57);
            boneData.shearX = var57;
            var var58: Float = cast 0;
            var58 = var39.getFloat("shearY", var58);
            boneData.shearY = var58;
            var string4: String = var39.getString("transform", "normal");
            var6 = switch (string4) {
                case "noRotationOrReflection": 2;
                case "noScale": 3;
                case "noScaleOrReflection": 4;
                case "normal": 0;
                case "onlyTranslation": 1;
                default: 0;
            }
            boneData.transformMode = var6;
            var string5: String = var39.getString("color", null);
            if (string5 != null) {
                var color2: spine.support.graphics.Color = boneData.color;
                var valueOf2: spine.support.graphics.Color = spine.support.graphics.Color.valueOf(string5);
                var63 = valueOf2.r;
                color2.r = var63;
                var63 = valueOf2.g;
                color2.g = var63;
                var63 = valueOf2.b;
                color2.b = var63;
                var63 = valueOf2.a;
                color2.a = var63;
            }
            var animDataBones2: Array<spine.BoneData> = cast animData.bones;
            var6 = animData.bones.push(boneData);
            var39 = var39.get_next();
        }
        var var327: CrashlinkStructs.Rec14778 = parse2.getChild("slots");
        while (var327 != null) {
            var string6: String = var327.getString("name", null);
            var string7: String = var327.getString("bone", null);
            var findBone3: spine.BoneData = animData.findBone(string7);
            if (findBone3 == null) {
                throw new spine.support.utils.SerializationException("Slot bone not found: " + string7, null);
            }
            var animDataSlots: Array<spine.SlotData> = cast animData.slots;
            var4 = animData.slots.length;
            var slotData: spine.SlotData = new spine.SlotData(var4, string6, findBone3);
            var string8: String = var327.getString("color", null);
            if (string8 != null) {
                var color3: spine.support.graphics.Color = slotData.color;
                var valueOf3: spine.support.graphics.Color = spine.support.graphics.Color.valueOf(string8);
                var63 = valueOf3.r;
                color3.r = var63;
                var63 = valueOf3.g;
                color3.g = var63;
                var63 = valueOf3.b;
                color3.b = var63;
                var63 = valueOf3.a;
                color3.a = var63;
            }
            var string9: String = var327.getString("dark", null);
            if (string9 != null) {
                slotData.darkColor = spine.support.graphics.Color.valueOf(string9);
            }
            var string10: String = var327.getString("attachment", null);
            slotData.attachmentName = string10;
            var string11: String = var327.getString("blend", "normal");
            var6 = switch (string11) {
                case "additive": 1;
                case "multiply": 2;
                case "normal": 0;
                case "screen": 3;
                default: 0;
            }
            slotData.blendMode = var6;
            var animDataSlots2: Array<spine.SlotData> = cast animData.slots;
            var6 = animData.slots.push(slotData);
            var327 = var327.get_next();
        }
        var var361: CrashlinkStructs.Rec14778 = parse2.getChild("ik");
        while (var361 != null) {
            var string12: String = var361.getString("name", null);
            var ikConstraintData: spine.IkConstraintData = new spine.IkConstraintData(string12);
            var4 = var361.getInt("order", 0);
            ikConstraintData.order = var4;
            var var69: CrashlinkStructs.Rec14778 = var361.getChild("bones");
            while (var69 != null) {
                var asString2: String = var69.asString();
                var findBone4: spine.BoneData = animData.findBone(asString2);
                if (findBone4 == null) {
                    throw new spine.support.utils.SerializationException("IK bone not found: " + asString2, null);
                }
                var bones3: Array<spine.BoneData> = cast ikConstraintData.bones;
                var6 = ikConstraintData.bones.push(findBone4);
                var69 = var69.get_next();
            }
            var string13: String = var361.getString("target", null);
            var findBone5: spine.BoneData = animData.findBone(string13);
            ikConstraintData.target = findBone5;
            if (ikConstraintData.target == null) {
                throw new spine.support.utils.SerializationException("IK target bone not found: " + string13, null);
            }
            var boolean: Bool = var361.getBoolean("bendPositive", true);
            var6 = (boolean ? 1 : -1);
            ikConstraintData.bendDirection = var6;
            var63 = cast 1;
            var63 = var361.getFloat("mix", var63);
            ikConstraintData.mix = var63;
            var animDataIkConstraints: Array<spine.IkConstraintData> = cast animData.ikConstraints;
            var6 = animData.ikConstraints.push(ikConstraintData);
            var361 = var361.get_next();
        }
        var var387: CrashlinkStructs.Rec14778 = parse2.getChild("transform");
        while (var387 != null) {
            var string14: String = var387.getString("name", null);
            var transformConstraintData: spine.TransformConstraintData = new spine.TransformConstraintData(string14);
            var6 = var387.getInt("order", 0);
            transformConstraintData.order = var6;
            var var394: CrashlinkStructs.Rec14778 = var387.getChild("bones");
            while (var394 != null) {
                var asString3: String = var394.asString();
                var findBone6: spine.BoneData = animData.findBone(asString3);
                if (findBone6 == null) {
                    throw new spine.support.utils.SerializationException("Transform constraint bone not found: " + asString3, null);
                }
                var bones4: Array<spine.BoneData> = cast transformConstraintData.bones;
                transformConstraintData.bones.push(findBone6);
                var394 = var394.get_next();
            }
            var string15: String = var387.getString("target", null);
            var findBone7: spine.BoneData = animData.findBone(string15);
            transformConstraintData.target = findBone7;
            if (transformConstraintData.target == null) {
                throw new spine.support.utils.SerializationException("Transform constraint target bone not found: " + string15, null);
            }
            var boolean2: Bool = var387.getBoolean("local", false);
            transformConstraintData.local = boolean2;
            var boolean3: Bool = var387.getBoolean("relative", false);
            transformConstraintData.relative = boolean3;
            var var80: Float = cast 0;
            var80 = var387.getFloat("rotation", var80);
            transformConstraintData.offsetRotation = var80;
            var var81: Float = cast 0;
            var81 = var387.getFloat("x", var81);
            var81 *= scale2;
            transformConstraintData.offsetX = var81;
            var var82: Float = cast 0;
            var82 = var387.getFloat("y", var82);
            var82 *= scale2;
            transformConstraintData.offsetY = var82;
            var var83: Float = cast 0;
            var83 = var387.getFloat("scaleX", var83);
            transformConstraintData.offsetScaleX = var83;
            var var84: Float = cast 0;
            var84 = var387.getFloat("scaleY", var84);
            transformConstraintData.offsetScaleY = var84;
            var var85: Float = cast 0;
            var85 = var387.getFloat("shearY", var85);
            transformConstraintData.offsetShearY = var85;
            var var86: Float = cast 1;
            var86 = var387.getFloat("rotateMix", var86);
            transformConstraintData.rotateMix = var86;
            var var87: Float = cast 1;
            var87 = var387.getFloat("translateMix", var87);
            transformConstraintData.translateMix = var87;
            var var88: Float = cast 1;
            var88 = var387.getFloat("scaleMix", var88);
            transformConstraintData.scaleMix = var88;
            var var89: Float = cast 1;
            var89 = var387.getFloat("shearMix", var89);
            transformConstraintData.shearMix = var89;
            var animDataTransformConstraints: Array<spine.TransformConstraintData> = cast animData.transformConstraints;
            animData.transformConstraints.push(transformConstraintData);
            var387 = var387.get_next();
        }
        var var436: CrashlinkStructs.Rec14778 = parse2.getChild("path");
        while (var436 != null) {
            var string16: String = var436.getString("name", null);
            var pathConstraintData: spine.PathConstraintData = new spine.PathConstraintData(string16);
            var int2: Int = var436.getInt("order", 0);
            pathConstraintData.order = int2;
            var var443: CrashlinkStructs.Rec14778 = var436.getChild("bones");
            while (var443 != null) {
                var asString4: String = var443.asString();
                var findBone8: spine.BoneData = animData.findBone(asString4);
                if (findBone8 == null) {
                    throw new spine.support.utils.SerializationException("Path bone not found: " + asString4, null);
                }
                var bones5: Array<spine.BoneData> = cast pathConstraintData.bones;
                pathConstraintData.bones.push(findBone8);
                var443 = var443.get_next();
            }
            var string17: String = var436.getString("target", null);
            var findSlot2: spine.SlotData = animData.findSlot(string17);
            pathConstraintData.target = findSlot2;
            if (pathConstraintData.target == null) {
                throw new spine.support.utils.SerializationException("Path target slot not found: " + string17, null);
            }
            var string18: String = var436.getString("positionMode", "percent");
            var var472: Int = switch (string18) {
                case "fixed": 0;
                case "percent": 1;
                default: 0;
            }
            pathConstraintData.positionMode = var472;
            var string19: String = var436.getString("spacingMode", "length");
            var94 = switch (string19) {
                case "fixed": 1;
                case "length": 0;
                case "percent": 2;
                default: 0;
            }
            pathConstraintData.spacingMode = var94;
            var string20: String = var436.getString("rotateMode", "tangent");
            var var502: Int = switch (string20) {
                case "chain": 1;
                case "chainScale": 2;
                case "tangent": 0;
                default: 0;
            }
            pathConstraintData.rotateMode = var502;
            var var96: Float = cast 0;
            var96 = var436.getFloat("rotation", var96);
            pathConstraintData.offsetRotation = var96;
            var var97: Float = cast 0;
            var97 = var436.getFloat("position", var97);
            pathConstraintData.position = var97;
            if (pathConstraintData.positionMode == 0) {
                var99 = pathConstraintData.position;
                pathConstraintData.position *= scale2;
            }
            var99 = cast 0;
            var99 = var436.getFloat("spacing", var99);
            pathConstraintData.spacing = var99;
            if (pathConstraintData.spacingMode == 0 || pathConstraintData.spacingMode == 1) {
                var100 = pathConstraintData.spacing;
                pathConstraintData.spacing *= scale2;
            }
            var100 = cast 1;
            var100 = var436.getFloat("rotateMix", var100);
            pathConstraintData.rotateMix = var100;
            var var101: Float = cast 1;
            var101 = var436.getFloat("translateMix", var101);
            pathConstraintData.translateMix = var101;
            var animDataPathConstraints: Array<spine.PathConstraintData> = cast animData.pathConstraints;
            animData.pathConstraints.push(pathConstraintData);
            var436 = var436.get_next();
        }
        var var525: CrashlinkStructs.Rec14778 = parse2.getChild("skins");
        while (var525 != null) {
            var name2: String = var525.get_name();
            skin2 = new spine.Skin(name2);
            var var527: CrashlinkStructs.Rec14778 = var525.get_child();
            while (var527 != null) {
                var name3: String = var527.get_name();
                var findSlot3: spine.SlotData = animData.findSlot(name3);
                if (findSlot3 == null) {
                    throw new spine.support.utils.SerializationException("Slot not found: " + var527.get_name(), null);
                }
                var var103: CrashlinkStructs.Rec14778 = var527.get_child();
                while (var103 != null) {
                    try {
                        var index2: Int = findSlot3.index;
                        var name4: String = var103.get_name();
                        var readAttachment2: spine.attachments.Attachment = skeletonJson.readAttachment(var103, skin2, index2, name4, animData);
                        if (readAttachment2 != null) {
                            index3 = findSlot3.index;
                            name5 = var103.get_name();
                            if (readAttachment2 == null) {
                                throw new spine.support.error.IllegalArgumentException("attachment cannot be null.");
                            }
                            if (index3 < 0) {
                                throw new spine.support.error.IllegalArgumentException("slotIndex must be >= 0.");
                            }
                            keyPool2 = skin2.keyPool;
                            var33 = skin2.keyPool.obtain();
                            var109 = var33;
                            if (name5 == null) {
                                throw new spine.support.error.IllegalArgumentException("name cannot be null.");
                            }
                            var109.slotIndex = index3;
                            var109.name = name5;
                            var544 = 0;
                            if (name5.length != 0) {
                                var98 = name5.length;
                                for (var111 in 0...var98) {
                                    charCodeAt2 = name5.charCodeAt(var111);
                                    var547 = (var544 << 5) - var544;
                                    var115 = cast(charCodeAt2, Int);
                                    var544 = var547 + var115;
                                    continue;
                                }
                            }
                            var116 = 31 * (31 + var544) + index3;
                            var109.hashCode = Std.int(var116);
                            (skin2.attachments : spine.support.utils.AttachmentMap.AttachmentMap).put(var109, readAttachment2);
                        }
                    } catch (var33:Dynamic) {
                        throw new spine.support.utils.SerializationException('Error reading attachment: ${var103.get_name()}, skin: ${Std.string(skin2)}', var33);
                    }
                    var103 = var103.get_next();
                }
                var527 = var527.get_next();
            }
            var animDataSkins: Array<spine.Skin> = cast animData.skins;
            animData.skins.push(skin2);
            if (skin2.name == "default") {
                animData.defaultSkin = skin2;
            }
            var525 = var525.get_next();
        }
        var var567: Int = 0;
        var linkedMeshesLength: Int = skeletonJson.linkedMeshes.length;
        while (var567 < linkedMeshesLength) {
            var linkedMeshes2: Array<spine.SkeletonJson.LinkedMesh> = cast skeletonJson.linkedMeshes;
            var var120: spine.SkeletonJson.LinkedMesh = skeletonJson.linkedMeshes[var567];
            if (var120.skin == null) {
                var573 = animData.getDefaultSkin();
            } else {
                var573 = animData.findSkin(var120.skin);
            }
            if (var573 == null) {
                var skin3: String = var120.skin;
                throw new spine.support.utils.SerializationException("Skin not found: " + var120.skin, null);
            }
            var94 = var120.slotIndex;
            var parent2: String = var120.parent;
            if (var94 < 0) {
                throw new spine.support.error.IllegalArgumentException("slotIndex must be >= 0.");
            }
            var lookup2: spine.Skin.Key = var573.lookup;
            if (parent2 == null) {
                throw new spine.support.error.IllegalArgumentException("name cannot be null.");
            }
            lookup2.slotIndex = var94;
            lookup2.name = parent2;
            var var585: Int = 0;
            var98 = parent2.length;
            if (var98 != 0) {
                var length2: Int = parent2.length;
                for (var115 in 0...length2) {
                    var585 = (var585 << 5) - var585 + cast(parent2.charCodeAt(var115), Int);
                }
            }
            var116 = 31 * (31 + var585) + var94;
            lookup2.hashCode = Std.int(var116);
            var lookup3: spine.Skin.Key = var573.lookup;
            var hashCode2: Int = lookup3.hashCode;
            var33 = var573.attachments.get(lookup3.hashCode);
            var var602: Array<spine.support.utils.AttachmentMap.Entry<spine.Skin.Key, spine.attachments.Attachment>> = var33;
            var var603: spine.attachments.Attachment = null;
            if (var602 != null) {
                var98 = var602.length;
                for (var605 in 0...var98) {
                    var125 = var602[var605];
                    var33 = var125.key;
                    var110 = var33;
                    if (lookup3 == null) {
                        var128 = false;
                    } else {
                        var126 = lookup3;
                        if (var110.slotIndex != var126.slotIndex) {
                            var128 = false;
                        } else {
                            var128 = var110.name == var126.name;
                        }
                    }
                    if (var128) {
                        value2 = var125.value;
                        var603 = var125.value;
                        break;
                    }
                }
            }
            if (var603 == null) {
                var parent3: String = var120.parent;
                throw new spine.support.utils.SerializationException("Parent mesh not found: " + var120.parent, null);
            }
            var mesh2: spine.attachments.MeshAttachment = var120.mesh;
            var var130: spine.attachments.MeshAttachment = (cast var603 : spine.attachments.MeshAttachment);
            mesh2.parentMesh = var130;
            if (var130 != null) {
                var bones2: Array<Int> = var130.bones;
                mesh2.bones = var130.bones;
                var vertices2: Array<Float> = var130.vertices;
                mesh2.vertices = var130.vertices;
                var regionUVs2: Array<Float> = var130.regionUVs;
                mesh2.regionUVs = var130.regionUVs;
                var triangles2: Array<Int> = var130.triangles;
                mesh2.triangles = var130.triangles;
                var hullLength2: Int = var130.hullLength;
                mesh2.hullLength = var130.hullLength;
                var worldVerticesLength2: Int = var130.worldVerticesLength;
                mesh2.worldVerticesLength = var130.worldVerticesLength;
                var edges2: Array<Int> = var130.edges;
                mesh2.edges = var130.edges;
                var116 = var130.width;
                mesh2.width = var116;
                var116 = var130.height;
                mesh2.height = var116;
            }
            mesh3 = var120.mesh;
            if (mesh3.region == null) {
                var117 = 0.0;
                var116 = 0.0;
                var134 = 1.0;
                var133 = 1.0;
            } else {
                var region2: spine.support.graphics.TextureRegion = mesh3.region;
                var136 = mesh3.region.u;
                var116 = var136;
                var region3: spine.support.graphics.TextureRegion = mesh3.region;
                var136 = mesh3.region.v;
                var117 = var136;
                var region4: spine.support.graphics.TextureRegion = mesh3.region;
                var136 = mesh3.region.u2;
                var136 = mesh3.region.u2 - var116;
                var133 = var136;
                var region5: spine.support.graphics.TextureRegion = mesh3.region;
                var136 = mesh3.region.v2;
                var136 = mesh3.region.v2 - var117;
                var134 = var136;
            }
            var regionUVs3: Array<Float> = mesh3.regionUVs;
            if (mesh3.uvs == null || mesh3.uvs.length != regionUVs3.length) {
                var length3: Int = regionUVs3.length;
                var136 = regionUVs3.length;
                var var628: Int = Std.int(var136);
                var var630: Array<Float> = ([] : Array<Float>);
                if (var136 > 0.0) {
                    var98 = var630.length;
                    if (var628 < var98) {
                        (cast var630.splice(var628, var628 - var98) : Array<Float>);
                    } else {
                        if (var98 < var628) {
                            while (var98 < var628) {
                                var630.push(0.0);
                                var98++;
                            }
                        }
                    }
                }
                mesh3.uvs = var630;
            }
            var uvs2: Array<Float> = mesh3.uvs;
            var region6: spine.support.graphics.TextureRegion = mesh3.region;
            var127 = Std.is(mesh3.region, spine.support.graphics.TextureAtlas.AtlasRegion);
            if (var127 && (cast mesh3.region : spine.support.graphics.TextureAtlas.AtlasRegion).rotate) {
                var var636: Int = 0;
                var98 = uvs2.length;
                while (var636 < var98) {
                    var115 = 1;
                    var137 = regionUVs3[var636 + 1];
                    var137 *= var133;
                    uvs2[var636] = var116 + var137;
                    var137 = regionUVs3[var636];
                    var137 *= var134;
                    uvs2[var636 + 1] = var117 + var134 - var137;
                    var636 += 2;
                }
            } else {
                var var652: Int = 0;
                var98 = uvs2.length;
                while (var652 < var98) {
                    var137 = regionUVs3[var652];
                    var137 *= var133;
                    uvs2[var652] = var116 + var137;
                    var115 = 1;
                    var137 = regionUVs3[var652 + 1];
                    var137 *= var134;
                    uvs2[var652 + 1] = var117 + var137;
                    var652 += 2;
                }
            }
            var567++;
        }
        var linkedMeshes3: Array<spine.SkeletonJson.LinkedMesh> = cast skeletonJson.linkedMeshes;
        linkedMeshes3.splice(0, linkedMeshes3.length);
        var var672: CrashlinkStructs.Rec14778 = parse2.getChild("events");
        while (var672 != null) {
            var name6: String = var672.get_name();
            var eventData: spine.EventData = new spine.EventData(name6);
            var94 = var672.getInt("int", 0);
            eventData.intValue = var94;
            var116 = cast 0;
            var116 = var672.getFloat("float", var116);
            eventData.floatValue = var116;
            var string21: String = var672.getString("string", "");
            eventData.stringValue = string21;
            var animDataEvents: Array<spine.EventData> = cast animData.events;
            animData.events.push(eventData);
            var672 = var672.get_next();
        }
        var var686: CrashlinkStructs.Rec14778 = parse2.getChild("animations");
        while (var686 != null) {
            try {
                var name7: String = var686.get_name();
                var117 = skeletonJson.scale;
                var var690: Array<{ function getPropertyId(): Int; function apply(a0: spine.Skeleton, a1: Float, a2: Float, a3: Array<Dynamic>, a4: Float, a5: Int, a6: Int): Void; }> = ([] : Array<{ function getPropertyId(): Int; function apply(a0: spine.Skeleton, a1: Float, a2: Float, a3: Array<Dynamic>, a4: Float, a5: Int, a6: Int): Void; }>);
                var133 = 0.0;
                var var693: CrashlinkStructs.Rec14778 = var686.getChild("slots");
                while (var693 != null) {
                    name8 = var693.get_name();
                    findSlot4 = animData.findSlot(name8);
                    if (findSlot4 == null) {
                        throw new spine.support.utils.SerializationException("Slot not found: " + var693.get_name(), null);
                    }
                    var106 = var693.get_child();
                    while (var106 != null) {
                        name9 = var106.get_name();
                        if (name9 == "attachment") {
                            size2 = var106.get_size();
                            attachmentTimeline = new spine.Animation.AttachmentTimeline(size2);
                            index4 = findSlot4.index;
                            attachmentTimeline.slotIndex = findSlot4.index;
                            var704 = 0;
                            var148 = var106.get_child();
                            while (var148 != null) {
                                var98 = var704;
                                var704++;
                                var134 = var148.getFloat("time");
                                string22 = var148.getString("name", null);
                                frames2 = attachmentTimeline.frames;
                                attachmentTimeline.frames[var98] = var134;
                                attachmentNames2 = attachmentTimeline.attachmentNames;
                                attachmentTimeline.attachmentNames[var98] = string22;
                                next2 = var148.get_next();
                                var148 = next2;
                                continue;
                            }
                            var690.push(cast attachmentTimeline);
                            frames3 = attachmentTimeline.frames;
                            var98 = attachmentTimeline.frames.length;
                            var98 = attachmentTimeline.frames.length - 1;
                            var133 = Math.max(var133, attachmentTimeline.frames[var98]);
                        } else {
                            if (name9 == "color") {
                                size3 = var106.get_size();
                                colorTimeline = new spine.Animation.ColorTimeline(size3);
                                index5 = findSlot4.index;
                                colorTimeline.slotIndex = findSlot4.index;
                                var727 = 0;
                                var728 = var106.get_child();
                                while (var728 != null) {
                                    string23 = var728.getString("color", null);
                                    valueOf4 = spine.support.graphics.Color.valueOf(string23);
                                    var134 = var728.getFloat("time");
                                    var736 = var727 * 5;
                                    frames4 = colorTimeline.frames;
                                    colorTimeline.frames[var736] = var134;
                                    frames5 = colorTimeline.frames;
                                    var136 = valueOf4.r;
                                    frames5[var736 + 1] = var136;
                                    frames6 = colorTimeline.frames;
                                    var136 = valueOf4.g;
                                    frames6[var736 + 2] = var136;
                                    frames7 = colorTimeline.frames;
                                    var136 = valueOf4.b;
                                    frames7[var736 + 3] = var136;
                                    frames8 = colorTimeline.frames;
                                    var136 = valueOf4.a;
                                    frames8[var736 + 4] = var136;
                                    get8 = var728.get("curve");
                                    if (get8 != null) {
                                        if (get8.isString() && get8.asString() == "stepped") {
                                            colorTimeline.curves[var727 * 19] = 1.0;
                                        } else {
                                            if (get8.isArray()) {
                                                var33 = 0;
                                                var134 = get8.getFloat(var33);
                                                var33 = 1;
                                                var136 = get8.getFloat(var33);
                                                var33 = 2;
                                                var137 = get8.getFloat(var33);
                                                var33 = 3;
                                                colorTimeline.setCurve(var727, var134, var136, var137, get8.getFloat(var33));
                                            } else {
                                                var134 = get8.asFloat();
                                                var136 = cast 0;
                                                var136 = var728.getFloat("c2", var136);
                                                var140 = cast 1;
                                                var140 = var728.getFloat("c3", var140);
                                                var154 = cast 1;
                                                var154 = var728.getFloat("c4", var154);
                                                colorTimeline.setCurve(var727, var134, var136, var140, var154);
                                            }
                                        }
                                    }
                                    var727++;
                                    next3 = var728.get_next();
                                    var728 = next3;
                                    continue;
                                }
                                var690.push(cast colorTimeline);
                                curves2 = colorTimeline.curves;
                                var98 = colorTimeline.curves.length;
                                var134 = var98;
                                var134 /= 19.0;
                                var134 += 1.0;
                                var98 = Std.int(var134);
                                var98 -= 1;
                                var98 *= 5;
                                var133 = Math.max(var133, colorTimeline.frames[var98]);
                            } else {
                                if (name9 == "twoColor") {
                                    size4 = var106.get_size();
                                    twoColorTimeline = new spine.Animation.TwoColorTimeline(size4);
                                    index6 = findSlot4.index;
                                    twoColorTimeline.slotIndex = findSlot4.index;
                                    var806 = 0;
                                    var807 = var106.get_child();
                                    while (var807 != null) {
                                        string24 = var807.getString("light", null);
                                        valueOf5 = spine.support.graphics.Color.valueOf(string24);
                                        string25 = var807.getString("dark", null);
                                        valueOf6 = spine.support.graphics.Color.valueOf(string25);
                                        var134 = var807.getFloat("time");
                                        var819 = var806 * 8;
                                        frames9 = twoColorTimeline.frames;
                                        twoColorTimeline.frames[var819] = var134;
                                        frames10 = twoColorTimeline.frames;
                                        var137 = valueOf5.r;
                                        frames10[var819 + 1] = var137;
                                        frames11 = twoColorTimeline.frames;
                                        var137 = valueOf5.g;
                                        frames11[var819 + 2] = var137;
                                        frames12 = twoColorTimeline.frames;
                                        var137 = valueOf5.b;
                                        frames12[var819 + 3] = var137;
                                        frames13 = twoColorTimeline.frames;
                                        var137 = valueOf5.a;
                                        frames13[var819 + 4] = var137;
                                        frames14 = twoColorTimeline.frames;
                                        var137 = valueOf6.r;
                                        frames14[var819 + 5] = var137;
                                        frames15 = twoColorTimeline.frames;
                                        var137 = valueOf6.g;
                                        frames15[var819 + 6] = var137;
                                        frames16 = twoColorTimeline.frames;
                                        var137 = valueOf6.b;
                                        frames16[var819 + 7] = var137;
                                        get9 = var807.get("curve");
                                        if (get9 != null) {
                                            if (get9.isString() && get9.asString() == "stepped") {
                                                twoColorTimeline.curves[var806 * 19] = 1.0;
                                            } else {
                                                if (get9.isArray()) {
                                                    var33 = 0;
                                                    var134 = get9.getFloat(var33);
                                                    var33 = 1;
                                                    var137 = get9.getFloat(var33);
                                                    var33 = 2;
                                                    var153 = get9.getFloat(var33);
                                                    var33 = 3;
                                                    twoColorTimeline.setCurve(var806, var134, var137, var153, get9.getFloat(var33));
                                                } else {
                                                    var134 = get9.asFloat();
                                                    var137 = cast 0;
                                                    var137 = var807.getFloat("c2", var137);
                                                    var155 = cast 1;
                                                    var155 = var807.getFloat("c3", var155);
                                                    var157 = cast 1;
                                                    var157 = var807.getFloat("c4", var157);
                                                    twoColorTimeline.setCurve(var806, var134, var137, var155, var157);
                                                }
                                            }
                                        }
                                        var806++;
                                        next4 = var807.get_next();
                                        var807 = next4;
                                        continue;
                                    }
                                    var690.push(cast twoColorTimeline);
                                    curves3 = twoColorTimeline.curves;
                                    var98 = twoColorTimeline.curves.length;
                                    var134 = var98;
                                    var134 /= 19.0;
                                    var134 += 1.0;
                                    var98 = Std.int(var134);
                                    var98 -= 1;
                                    var98 *= 8;
                                    var133 = Math.max(var133, twoColorTimeline.frames[var98]);
                                } else {
                                    throw new spine.support.error.RuntimeException('Invalid timeline type for a slot: $name9 (${var693.get_name()})');
                                }
                            }
                        }
                        next5 = var106.get_next();
                        var106 = next5;
                        continue;
                    }
                    next6 = var693.get_next();
                    var693 = next6;
                    continue;
                }
                var var918: CrashlinkStructs.Rec14778 = var686.getChild("bones");
                while (var918 != null) {
                    name10 = var918.get_name();
                    findBone9 = animData.findBone(name10);
                    if (findBone9 == null) {
                        throw new spine.support.utils.SerializationException("Bone not found: " + var918.get_name(), null);
                    }
                    var925 = var918.get_child();
                    while (var925 != null) {
                        name11 = var925.get_name();
                        if (name11 == "rotate") {
                            size5 = var925.get_size();
                            rotateTimeline = new spine.Animation.RotateTimeline(size5);
                            index7 = findBone9.index;
                            rotateTimeline.boneIndex = findBone9.index;
                            var930 = 0;
                            var931 = var925.get_child();
                            while (var931 != null) {
                                var134 = var931.getFloat("time");
                                var153 = var931.getFloat("angle");
                                var937 = var930 << 1;
                                frames17 = rotateTimeline.frames;
                                rotateTimeline.frames[var937] = var134;
                                frames18 = rotateTimeline.frames;
                                rotateTimeline.frames[var937 + 1] = var153;
                                get3 = var931.get("curve");
                                if (get3 != null) {
                                    if (get3.isString() && get3.asString() == "stepped") {
                                        rotateTimeline.curves[var930 * 19] = 1.0;
                                    } else {
                                        if (get3.isArray()) {
                                            var33 = 0;
                                            var134 = get3.getFloat(var33);
                                            var33 = 1;
                                            var153 = get3.getFloat(var33);
                                            var33 = 2;
                                            var156 = get3.getFloat(var33);
                                            var33 = 3;
                                            rotateTimeline.setCurve(var930, var134, var153, var156, get3.getFloat(var33));
                                        } else {
                                            var134 = get3.asFloat();
                                            var153 = cast 0;
                                            var153 = var931.getFloat("c2", var153);
                                            var158 = cast 1;
                                            var158 = var931.getFloat("c3", var158);
                                            var161 = cast 1;
                                            var161 = var931.getFloat("c4", var161);
                                            rotateTimeline.setCurve(var930, var134, var153, var158, var161);
                                        }
                                    }
                                }
                                var930++;
                                next7 = var931.get_next();
                                var931 = next7;
                                continue;
                            }
                            var690.push(cast rotateTimeline);
                            curves4 = rotateTimeline.curves;
                            var98 = rotateTimeline.curves.length;
                            var134 = var98;
                            var134 /= 19.0;
                            var134 += 1.0;
                            var98 = Std.int(var134);
                            var98 -= 1;
                            var98 *= 2;
                            var133 = Math.max(var133, rotateTimeline.frames[var98]);
                        } else {
                            if (name11 != "translate" && name11 != "scale" && name11 != "shear") {
                                throw new spine.support.error.RuntimeException('Invalid timeline type for a bone: $name11 (${var918.get_name()})');
                            }
                            var134 = 1.0;
                            if (name11 == "scale") {
                                var987 = new spine.Animation.ScaleTimeline(var925.get_size());
                            } else {
                                if (name11 == "shear") {
                                    var987 = new spine.Animation.ShearTimeline(var925.get_size());
                                } else {
                                    size6 = var925.get_size();
                                    translateTimeline = new spine.Animation.TranslateTimeline(size6);
                                    var987 = translateTimeline;
                                    var134 = var117;
                                }
                            }
                            index8 = findBone9.index;
                            var987.boneIndex = findBone9.index;
                            var992 = 0;
                            var993 = var925.get_child();
                            while (var993 != null) {
                                var156 = cast 0;
                                var156 = var993.getFloat("x", var156);
                                var162 = cast 0;
                                var162 = var993.getFloat("y", var162);
                                var167 = var993.getFloat("time");
                                var1001 = var992 * 3;
                                frames19 = var987.frames;
                                var987.frames[var1001] = var167;
                                var987.frames[var1001 + 1] = var156 * var134;
                                var987.frames[var1001 + 2] = var162 * var134;
                                get10 = var993.get("curve");
                                if (get10 != null) {
                                    if (get10.isString() && get10.asString() == "stepped") {
                                        var987.curves[var992 * 19] = 1.0;
                                    } else {
                                        if (get10.isArray()) {
                                            var33 = 0;
                                            var167 = get10.getFloat(var33);
                                            var33 = 1;
                                            var168 = get10.getFloat(var33);
                                            var33 = 2;
                                            var169 = get10.getFloat(var33);
                                            var33 = 3;
                                            var987.setCurve(var992, var167, var168, var169, get10.getFloat(var33));
                                        } else {
                                            var167 = get10.asFloat();
                                            var168 = cast 0;
                                            var168 = var993.getFloat("c2", var168);
                                            var174 = cast 1;
                                            var174 = var993.getFloat("c3", var174);
                                            var176 = cast 1;
                                            var176 = var993.getFloat("c4", var176);
                                            var987.setCurve(var992, var167, var168, var174, var176);
                                        }
                                    }
                                }
                                var992++;
                                next8 = var993.get_next();
                                var993 = next8;
                                continue;
                            }
                            var690.push(cast var987);
                            curves5 = var987.curves;
                            var98 = var987.curves.length;
                            var159 = var98;
                            var159 /= 19.0;
                            var159 += 1.0;
                            var98 = Std.int(var159);
                            var98 -= 1;
                            var98 *= 3;
                            var133 = Math.max(var133, var987.frames[var98]);
                        }
                        next9 = var925.get_next();
                        var925 = next9;
                        continue;
                    }
                    next10 = var918.get_next();
                    var918 = next10;
                    continue;
                }
                var var1066: CrashlinkStructs.Rec14778 = var686.getChild("ik");
                while (var1066 != null) {
                    name12 = var1066.get_name();
                    findIkConstraint2 = animData.findIkConstraint(name12);
                    size7 = var1066.get_size();
                    ikConstraintTimeline = new spine.Animation.IkConstraintTimeline(size7);
                    animDataIkConstraints2 = cast animData.ikConstraints;
                    indexOf2 = animData.ikConstraints.indexOf(findIkConstraint2, null);
                    ikConstraintTimeline.ikConstraintIndex = indexOf2;
                    var1072 = 0;
                    var1073 = var1066.get_child();
                    while (var1073 != null) {
                        var134 = var1073.getFloat("time");
                        var159 = cast 1;
                        var159 = var1073.getFloat("mix", var159);
                        var127 = var1073.getBoolean("bendPositive", true);
                        var1081 = (var127 ? 1 : -1);
                        var1082 = var1072 * 3;
                        frames20 = ikConstraintTimeline.frames;
                        ikConstraintTimeline.frames[var1082] = var134;
                        ikConstraintTimeline.frames[var1082 + 1] = var159;
                        frames21 = ikConstraintTimeline.frames;
                        var167 = var1081;
                        frames21[var1082 + 2] = var167;
                        get11 = var1073.get("curve");
                        if (get11 != null) {
                            if (get11.isString() && get11.asString() == "stepped") {
                                ikConstraintTimeline.curves[var1072 * 19] = 1.0;
                            } else {
                                if (get11.isArray()) {
                                    var33 = 0;
                                    var134 = get11.getFloat(var33);
                                    var33 = 1;
                                    var163 = get11.getFloat(var33);
                                    var33 = 2;
                                    var167 = get11.getFloat(var33);
                                    var33 = 3;
                                    ikConstraintTimeline.setCurve(var1072, var134, var163, var167, get11.getFloat(var33));
                                } else {
                                    var134 = get11.asFloat();
                                    var163 = cast 0;
                                    var163 = var1073.getFloat("c2", var163);
                                    var169 = cast 1;
                                    var169 = var1073.getFloat("c3", var169);
                                    var177 = cast 1;
                                    var177 = var1073.getFloat("c4", var177);
                                    ikConstraintTimeline.setCurve(var1072, var134, var163, var169, var177);
                                }
                            }
                        }
                        var1072++;
                        next11 = var1073.get_next();
                        var1073 = next11;
                        continue;
                    }
                    var690.push(cast ikConstraintTimeline);
                    curves6 = ikConstraintTimeline.curves;
                    var98 = ikConstraintTimeline.curves.length;
                    var134 = var98;
                    var134 /= 19.0;
                    var134 += 1.0;
                    var98 = Std.int(var134);
                    var98 -= 1;
                    var98 *= 3;
                    var175 = ikConstraintTimeline.frames[var98];
                    var167 = Math.max(var133, var175);
                    var133 = var167;
                    next12 = var1066.get_next();
                    var1066 = next12;
                    continue;
                }
                var var1128: CrashlinkStructs.Rec14778 = var686.getChild("transform");
                while (var1128 != null) {
                    name13 = var1128.get_name();
                    findTransformConstraint2 = animData.findTransformConstraint(name13);
                    size8 = var1128.get_size();
                    transformConstraintTimeline = new spine.Animation.TransformConstraintTimeline(size8);
                    animDataTransformConstraints2 = cast animData.transformConstraints;
                    indexOf3 = animData.transformConstraints.indexOf(findTransformConstraint2, null);
                    transformConstraintTimeline.transformConstraintIndex = indexOf3;
                    var1135 = 0;
                    var1136 = var1128.get_child();
                    while (var1136 != null) {
                        var134 = var1136.getFloat("time");
                        var167 = cast 1;
                        var167 = var1136.getFloat("rotateMix", var167);
                        var178 = cast 1;
                        var178 = var1136.getFloat("translateMix", var178);
                        var180 = cast 1;
                        var180 = var1136.getFloat("scaleMix", var180);
                        var183 = cast 1;
                        var183 = var1136.getFloat("shearMix", var183);
                        var1152 = var1135 * 5;
                        frames22 = transformConstraintTimeline.frames;
                        transformConstraintTimeline.frames[var1152] = var134;
                        frames23 = transformConstraintTimeline.frames;
                        transformConstraintTimeline.frames[var1152 + 1] = var167;
                        frames24 = transformConstraintTimeline.frames;
                        transformConstraintTimeline.frames[var1152 + 2] = var178;
                        frames25 = transformConstraintTimeline.frames;
                        transformConstraintTimeline.frames[var1152 + 3] = var180;
                        frames26 = transformConstraintTimeline.frames;
                        transformConstraintTimeline.frames[var1152 + 4] = var183;
                        get4 = var1136.get("curve");
                        if (get4 != null) {
                            if (get4.isString() && get4.asString() == "stepped") {
                                transformConstraintTimeline.curves[var1135 * 19] = 1.0;
                            } else {
                                if (get4.isArray()) {
                                    var33 = 0;
                                    var134 = get4.getFloat(var33);
                                    var33 = 1;
                                    var175 = get4.getFloat(var33);
                                    var33 = 2;
                                    var179 = get4.getFloat(var33);
                                    var33 = 3;
                                    transformConstraintTimeline.setCurve(var1135, var134, var175, var179, get4.getFloat(var33));
                                } else {
                                    var134 = get4.asFloat();
                                    var175 = cast 0;
                                    var175 = var1136.getFloat("c2", var175);
                                    var181 = cast 1;
                                    var181 = var1136.getFloat("c3", var181);
                                    var186 = cast 1;
                                    var186 = var1136.getFloat("c4", var186);
                                    transformConstraintTimeline.setCurve(var1135, var134, var175, var181, var186);
                                }
                            }
                        }
                        var1135++;
                        next13 = var1136.get_next();
                        var1136 = next13;
                        continue;
                    }
                    var690.push(cast transformConstraintTimeline);
                    curves7 = transformConstraintTimeline.curves;
                    var98 = transformConstraintTimeline.curves.length;
                    var134 = var98;
                    var134 /= 19.0;
                    var134 += 1.0;
                    var98 = Std.int(var134);
                    var98 -= 1;
                    var98 *= 5;
                    var185 = transformConstraintTimeline.frames[var98];
                    var179 = Math.max(var133, var185);
                    var133 = var179;
                    next14 = var1128.get_next();
                    var1128 = next14;
                    continue;
                }
                var var1222: CrashlinkStructs.Rec14778 = var686.getChild("paths");
                while (var1222 != null) {
                    name14 = var1222.get_name();
                    findPathConstraint2 = animData.findPathConstraint(name14);
                    if (findPathConstraint2 == null) {
                        throw new spine.support.utils.SerializationException("Path constraint not found: " + var1222.get_name(), null);
                    }
                    animDataPathConstraints2 = cast animData.pathConstraints;
                    indexOf4 = animData.pathConstraints.indexOf(findPathConstraint2, null);
                    var1232 = var1222.get_child();
                    while (var1232 != null) {
                        name15 = var1232.get_name();
                        if (name15 != "position" && name15 != "spacing") {
                            if (name15 == "mix") {
                                var98 = var1232.get_size();
                                pathConstraintMixTimeline = new spine.Animation.PathConstraintMixTimeline(var98);
                                pathConstraintMixTimeline.pathConstraintIndex = indexOf4;
                                var98 = 0;
                                var1295 = var1232.get_child();
                                while (var1295 != null) {
                                    var134 = var1295.getFloat("time");
                                    var179 = cast 1;
                                    var179 = var1295.getFloat("rotateMix", var179);
                                    var191 = cast 1;
                                    var191 = var1295.getFloat("translateMix", var191);
                                    var1304 = var98 * 3;
                                    frames28 = pathConstraintMixTimeline.frames;
                                    pathConstraintMixTimeline.frames[var1304] = var134;
                                    pathConstraintMixTimeline.frames[var1304 + 1] = var179;
                                    pathConstraintMixTimeline.frames[var1304 + 2] = var191;
                                    get12 = var1295.get("curve");
                                    if (get12 != null) {
                                        if (get12.isString() && get12.asString() == "stepped") {
                                            pathConstraintMixTimeline.curves[var98 * 19] = 1.0;
                                        } else {
                                            if (get12.isArray()) {
                                                var33 = 0;
                                                var134 = get12.getFloat(var33);
                                                var33 = 1;
                                                var189 = get12.getFloat(var33);
                                                var33 = 2;
                                                var198 = get12.getFloat(var33);
                                                var33 = 3;
                                                pathConstraintMixTimeline.setCurve(var98, var134, var189, var198, get12.getFloat(var33));
                                            } else {
                                                var134 = get12.asFloat();
                                                var189 = cast 0;
                                                var189 = var1295.getFloat("c2", var189);
                                                var199 = cast 1;
                                                var199 = var1295.getFloat("c3", var199);
                                                var201 = cast 1;
                                                var201 = var1295.getFloat("c4", var201);
                                                pathConstraintMixTimeline.setCurve(var98, var134, var189, var199, var201);
                                            }
                                        }
                                    }
                                    var98++;
                                    next16 = var1295.get_next();
                                    var1295 = next16;
                                    continue;
                                }
                                var690.push(cast pathConstraintMixTimeline);
                                curves9 = pathConstraintMixTimeline.curves;
                                var134 = pathConstraintMixTimeline.curves.length;
                                var134 /= 19.0;
                                var134 += 1.0;
                                var133 = Math.max(var133, pathConstraintMixTimeline.frames[(Std.int(var134) - 1) * 3]);
                            }
                        } else {
                            var134 = 1.0;
                            if (name15 == "spacing") {
                                var98 = var1232.get_size();
                                pathConstraintSpacingTimeline = new spine.Animation.PathConstraintSpacingTimeline(var98);
                                var1237 = pathConstraintSpacingTimeline;
                                if (findPathConstraint2.spacingMode == 0 || findPathConstraint2.spacingMode == 1) {
                                    var134 = var117;
                                }
                            } else {
                                var98 = var1232.get_size();
                                pathConstraintPositionTimeline = new spine.Animation.PathConstraintPositionTimeline(var98);
                                var1237 = pathConstraintPositionTimeline;
                                if (findPathConstraint2.positionMode == 0) {
                                    var134 = var117;
                                }
                            }
                            var1237.pathConstraintIndex = indexOf4;
                            var98 = 0;
                            var187 = var1232.get_child();
                            while (var187 != null) {
                                var179 = var187.getFloat("time");
                                var185 = cast 0;
                                var185 = var187.getFloat(name15, var185);
                                var185 *= var134;
                                var1245 = var98 * 2;
                                frames27 = var1237.frames;
                                var1237.frames[var1245] = var179;
                                var1237.frames[var1245 + 1] = var185;
                                get5 = var187.get("curve");
                                if (get5 != null) {
                                    if (get5.isString() && get5.asString() == "stepped") {
                                        var1237.curves[var98 * 19] = 1.0;
                                    } else {
                                        if (get5.isArray()) {
                                            var33 = 0;
                                            var179 = get5.getFloat(var33);
                                            var33 = 1;
                                            var188 = get5.getFloat(var33);
                                            var33 = 2;
                                            var189 = get5.getFloat(var33);
                                            var33 = 3;
                                            var1237.setCurve(var98, var179, var188, var189, get5.getFloat(var33));
                                        } else {
                                            var179 = get5.asFloat();
                                            var188 = cast 0;
                                            var188 = var187.getFloat("c2", var188);
                                            var190 = cast 1;
                                            var190 = var187.getFloat("c3", var190);
                                            var192 = cast 1;
                                            var192 = var187.getFloat("c4", var192);
                                            var1237.setCurve(var98, var179, var188, var190, var192);
                                        }
                                    }
                                }
                                var98++;
                                next15 = var187.get_next();
                                var187 = next15;
                                continue;
                            }
                            var690.push(cast var1237);
                            curves8 = var1237.curves;
                            var179 = var1237.curves.length;
                            var179 /= 19.0;
                            var179 += 1.0;
                            var133 = Math.max(var133, var1237.frames[(Std.int(var179) - 1) * 2]);
                        }
                        next17 = var1232.get_next();
                        var1232 = next17;
                        continue;
                    }
                    next18 = var1222.get_next();
                    var1222 = next18;
                    continue;
                }
                var var1361: CrashlinkStructs.Rec14778 = var686.getChild("deform");
                while (var1361 != null) {
                    name16 = var1361.get_name();
                    findSkin2 = animData.findSkin(name16);
                    if (findSkin2 == null) {
                        throw new spine.support.utils.SerializationException("Skin not found: " + var1361.get_name(), null);
                    }
                    var1368 = var1361.get_child();
                    while (var1368 != null) {
                        name17 = var1368.get_name();
                        findSlot5 = animData.findSlot(name17);
                        if (findSlot5 == null) {
                            throw new spine.support.utils.SerializationException("Slot not found: " + var1368.get_name(), null);
                        }
                        var1375 = var1368.get_child();
                        while (var1375 != null) {
                            index9 = findSlot5.index;
                            name18 = var1375.get_name();
                            if (index9 < 0) {
                                throw new spine.support.error.IllegalArgumentException("slotIndex must be >= 0.");
                            }
                            lookup4 = findSkin2.lookup;
                            if (name18 == null) {
                                throw new spine.support.error.IllegalArgumentException("name cannot be null.");
                            }
                            lookup4.slotIndex = index9;
                            lookup4.name = name18;
                            var98 = 0;
                            if (name18.length != 0) {
                                var115 = name18.length;
                                for (var1387 in 0...var115) {
                                    charCodeAt3 = name18.charCodeAt(var1387);
                                    var1390 = (var98 << 5) - var98;
                                    var98 = var1390 + cast(charCodeAt3, Int);
                                    continue;
                                }
                            }
                            var134 = 31 * (31 + var98) + index9;
                            lookup4.hashCode = Std.int(var134);
                            lookup5 = findSkin2.lookup;
                            var98 = lookup5.hashCode;
                            var33 = findSkin2.attachments.get(var98);
                            var1399 = var33;
                            var1400 = null;
                            if (var1399 != null) {
                                length4 = var1399.length;
                                for (var1402 in 0...length4) {
                                    var1404 = var1399[var1402];
                                    var33 = var1404.key;
                                    var1406 = var33;
                                    if (lookup5 == null) {
                                        var209 = false;
                                    } else {
                                        var1407 = lookup5;
                                        if (var1406.slotIndex != var1407.slotIndex) {
                                            var209 = false;
                                        } else {
                                            var209 = var1406.name == var1407.name;
                                        }
                                    }
                                    if (var209) {
                                        value3 = var1404.value;
                                        var1400 = var1404.value;
                                        break;
                                    }
                                }
                            }
                            var210 = (cast var1400 : spine.attachments.VertexAttachment);
                            if (var210 == null) {
                                throw new spine.support.utils.SerializationException("Deform attachment not found: " + var1375.get_name(), null);
                            }
                            bones6 = var210.bones;
                            var1418 = var210.bones != null;
                            vertices3 = var210.vertices;
                            if (var1418) {
                                var98 = vertices3.length;
                                var134 = var98;
                                var134 /= 3.0;
                                var134 *= 2.0;
                                var98 = Std.int(var134);
                            } else {
                                var98 = vertices3.length;
                            }
                            size9 = var1375.get_size();
                            deformTimeline = new spine.Animation.DeformTimeline(size9);
                            index10 = findSlot5.index;
                            deformTimeline.slotIndex = findSlot5.index;
                            deformTimeline.attachment = var210;
                            var1424 = 0;
                            var197 = var1375.get_child();
                            while (var197 != null) {
                                get6 = var197.get("vertices");
                                if (get6 == null) {
                                    if (var1418) {
                                        var1427 = var98;
                                        var1429 = ([] : Array<Float>);
                                        if (var98 > 0) {
                                            var115 = var1429.length;
                                            if (var1427 < var115) {
                                                (cast var1429.splice(var1427, var1427 - var115) : Array<Float>);
                                            } else {
                                                if (var115 < var1427) {
                                                    while (var115 < var1427) {
                                                        var1429.push(0.0);
                                                        var115++;
                                                        continue;
                                                    }
                                                }
                                            }
                                        }
                                        var1435 = var1429;
                                    } else {
                                        var1435 = vertices3;
                                    }
                                } else {
                                    var1436 = var98;
                                    var1438 = ([] : Array<Float>);
                                    if (var98 > 0) {
                                        var115 = var1438.length;
                                        if (var1436 < var115) {
                                            (cast var1438.splice(var1436, var1436 - var115) : Array<Float>);
                                        } else {
                                            if (var115 < var1436) {
                                                while (var115 < var1436) {
                                                    var1438.push(0.0);
                                                    var115++;
                                                    continue;
                                                }
                                            }
                                        }
                                    }
                                    var1435 = var1438;
                                    var115 = var197.getInt("offset", 0);
                                    asFloatArray2 = get6.asFloatArray();
                                    var216 = cast asFloatArray2;
                                    var217 = cast var1438;
                                    size = get6.get_size();
                                    spine.support.utils.Array.Array.copy(var216, 0, var217, var115, size);
                                    if (var117 != 1.0) {
                                        var1449 = var115;
                                        size10 = get6.get_size();
                                        var1451 = var115 + size10;
                                        while (var1449 < var1451) {
                                            var134 = var1438[var1449];
                                            var134 = var1438[var1449] * var117;
                                            var1438[var1449] = var134;
                                            var1449++;
                                            continue;
                                        }
                                    }
                                    if (!var1418) {
                                        var1455 = 0;
                                        while (var1455 < var98) {
                                            var134 = var1438[var1455];
                                            var198 = vertices3[var1455];
                                            var134 += var198;
                                            var1438[var1455] = var134;
                                            var1455++;
                                            continue;
                                        }
                                    }
                                }
                                var134 = var197.getFloat("time");
                                frames29 = deformTimeline.frames;
                                deformTimeline.frames[var1424] = var134;
                                frameVertices2 = deformTimeline.frameVertices;
                                deformTimeline.frameVertices[var1424] = var1435;
                                get7 = var197.get("curve");
                                if (get7 != null) {
                                    if (get7.isString() && get7.asString() == "stepped") {
                                        deformTimeline.curves[var1424 * 19] = 1.0;
                                    } else {
                                        if (get7.isArray()) {
                                            var33 = 0;
                                            var134 = get7.getFloat(var33);
                                            var33 = 1;
                                            var198 = get7.getFloat(var33);
                                            var33 = 2;
                                            float2 = get7.getFloat(var33);
                                            var33 = 3;
                                            deformTimeline.setCurve(var1424, var134, var198, float2, get7.getFloat(var33));
                                        } else {
                                            var134 = get7.asFloat();
                                            var198 = cast 0;
                                            var198 = var197.getFloat("c2", var198);
                                            var202 = cast 1;
                                            var202 = var197.getFloat("c3", var202);
                                            var205 = cast 1;
                                            var205 = var197.getFloat("c4", var205);
                                            deformTimeline.setCurve(var1424, var134, var198, var202, var205);
                                        }
                                    }
                                }
                                var1424++;
                                next19 = var197.get_next();
                                var197 = next19;
                                continue;
                            }
                            var690.push(cast deformTimeline);
                            curves10 = deformTimeline.curves;
                            var134 = deformTimeline.curves.length;
                            var134 /= 19.0;
                            var134 += 1.0;
                            max2 = Math.max(var133, deformTimeline.frames[Std.int(var134) - 1]);
                            var133 = max2;
                            next20 = var1375.get_next();
                            var1375 = next20;
                            continue;
                        }
                        next21 = var1368.get_next();
                        var1368 = next21;
                        continue;
                    }
                    next22 = var1361.get_next();
                    var1361 = next22;
                    continue;
                }
                var var1521: CrashlinkStructs.Rec14778 = var686.get("drawOrder");
                if (var1521 == null) {
                    var1521 = var686.get("draworder");
                }
                if (var1521 != null) {
                    size11 = var1521.get_size();
                    drawOrderTimeline = new spine.Animation.DrawOrderTimeline(size11);
                    animDataSlots3 = cast animData.slots;
                    slotsLength = animData.slots.length;
                    var98 = 0;
                    var1527 = var1521.get_child();
                    while (var1527 != null) {
                        var1528 = null;
                        get13 = var1527.get("offsets");
                        if (get13 != null) {
                            var1531 = slotsLength;
                            var1536 = ([] : Array<Int>);
                            if (slotsLength != 0) {
                                var1538 = var1536.length;
                                if (var1531 < var1538) {
                                    (cast var1536.splice(var1531, var1531 - var1538) : Array<Int>);
                                } else {
                                    if (var1538 < var1531) {
                                        while (var1538 < var1531) {
                                            var1536.push(0);
                                            var1538++;
                                            continue;
                                        }
                                    }
                                }
                            }
                            var1528 = var1536;
                            var1544 = slotsLength - 1;
                            while (var1544 >= 0) {
                                var1536[var1544] = -1;
                                var1544--;
                                continue;
                            }
                            size12 = get13.get_size();
                            var134 = slotsLength - size12;
                            var1553 = Std.int(var134);
                            var1558 = ([] : Array<Int>);
                            if (var134 != 0.0) {
                                var1560 = var1558.length;
                                if (var1553 < var1560) {
                                    (cast var1558.splice(var1553, var1553 - var1560) : Array<Int>);
                                } else {
                                    if (var1560 < var1553) {
                                        while (var1560 < var1553) {
                                            var1558.push(0);
                                            var1560++;
                                            continue;
                                        }
                                    }
                                }
                            }
                            var1566 = 0;
                            var1567 = 0;
                            var1568 = get13.get_child();
                            while (var1568 != null) {
                                string26 = var1568.getString("slot", null);
                                findSlot6 = animData.findSlot(string26);
                                if (findSlot6 == null) {
                                    throw new spine.support.utils.SerializationException("Slot not found: " + var1568.getString("slot", null), null);
                                }
                                while (true) {
                                    if (var1566 == findSlot6.index) {
                                        break;
                                    }
                                    var1580 = var1567;
                                    var1567++;
                                    var1581 = var1566;
                                    var1566++;
                                    var1558[var1580] = var1581;
                                    continue;
                                }
                                var1586 = var1566;
                                var1566++;
                                int3 = var1568.getInt("offset");
                                var1536[var1586 + int3] = var1566 - 1;
                                next23 = var1568.get_next();
                                var1568 = next23;
                                continue;
                            }
                            while (var1566 < slotsLength) {
                                var1598 = var1567;
                                var1567++;
                                var1599 = var1566;
                                var1566++;
                                var1558[var1598] = var1599;
                                continue;
                            }
                            var1605 = slotsLength - 1;
                            while (var1605 >= 0) {
                                if (var1536[var1605] == -1) {
                                    var1567--;
                                    var1536[var1605] = var1558[var1567];
                                }
                                var1605--;
                                continue;
                            }
                        }
                        var1621 = var98;
                        var98++;
                        var134 = var1527.getFloat("time");
                        frames30 = drawOrderTimeline.frames;
                        drawOrderTimeline.frames[var1621] = var134;
                        drawOrders2 = drawOrderTimeline.drawOrders;
                        drawOrderTimeline.drawOrders[var1621] = var1528;
                        next24 = var1527.get_next();
                        var1527 = next24;
                        continue;
                    }
                    var690.push(cast drawOrderTimeline);
                    frames31 = drawOrderTimeline.frames;
                    var133 = Math.max(var133, drawOrderTimeline.frames[drawOrderTimeline.frames.length - 1]);
                }
                var get14: CrashlinkStructs.Rec14778 = var686.get("events");
                if (get14 != null) {
                    size13 = get14.get_size();
                    eventTimeline = new spine.Animation.EventTimeline(size13);
                    var1647 = 0;
                    var1648 = get14.get_child();
                    while (var1648 != null) {
                        string27 = var1648.getString("name", null);
                        findEvent2 = animData.findEvent(string27);
                        if (findEvent2 == null) {
                            throw new spine.support.utils.SerializationException("Event not found: " + var1648.getString("name", null), null);
                        }
                        var134 = var1648.getFloat("time");
                        event2 = new spine.Event(var134, findEvent2);
                        var98 = findEvent2.intValue;
                        var98 = var1648.getInt("int", findEvent2.intValue);
                        event2.intValue = var98;
                        var134 = findEvent2.floatValue;
                        var134 = var1648.getFloat("float", findEvent2.floatValue);
                        event2.floatValue = var134;
                        stringValue2 = findEvent2.stringValue;
                        string28 = var1648.getString("string", findEvent2.stringValue);
                        event2.stringValue = string28;
                        var1668 = var1647;
                        var1647++;
                        frames32 = eventTimeline.frames;
                        time2 = event2.time;
                        frames32[var1668] = event2.time;
                        events2 = eventTimeline.events;
                        eventTimeline.events[var1668] = event2;
                        next25 = var1648.get_next();
                        var1648 = next25;
                        continue;
                    }
                    var690.push(cast eventTimeline);
                    frames33 = eventTimeline.frames;
                    var133 = Math.max(var133, eventTimeline.frames[eventTimeline.frames.length - 1]);
                }
                animData.animations.push(new spine.Animation(name7, var690, var133));
            } catch (var33:Dynamic) {
                throw new spine.support.utils.SerializationException("Error reading animation: " + var686.get_name(), var33);
            }
            var686 = var686.get_next();
        }
        this.anim = new spine.SpineAnimation(animData, null, dooku.spr);
        this.anim.state.listeners.push(this);
        if (this.dooku.cd == null || !this.dooku.cd.fastCheck.exists(1629487104)) {
            var animState: spine.AnimationState = this.anim.state;
            var findAnimation2: spine.Animation = animState.data.skeletonData.findAnimation("idle");
            if (findAnimation2 == null) {
                throw new spine.support.error.IllegalArgumentException("Animation not found: " + "idle");
            }
            if (findAnimation2 == null) {
                throw new spine.support.error.IllegalArgumentException("animation cannot be null.");
            }
            var var1717: Bool = true;
            if (animState.tracks.length > 0) {
                var238 = animState.tracks[0];
            } else {
                tracks2 = cast animState.tracks;
                length5 = tracks2.length;
                if (length5 > 1) {
                    tracks2.splice(1, 1 - length5);
                } else {
                    if (length5 < 1) {
                        tracks2[1 - 1] = null;
                    }
                }
                var238 = null;
            }
            if (var238 != null) {
                if (var238.nextTrackLast == -1.0) {
                    animState.tracks[0] = var238.mixingFrom;
                    queue2 = animState.queue;
                    queue2.objects.push(1);
                    queue2.objects.push(var238);
                    queue3 = animState.queue;
                    queue3.objects.push(2);
                    queue3.objects.push(var238);
                    queue3.AnimationState_this.animationsChanged = true;
                    var1752 = var238.next;
                    while (var1752 != null) {
                        queue4 = animState.queue;
                        var33 = 3;
                        queue4.objects.push(var33);
                        objects2 = queue4.objects;
                        queue4.objects.push(var1752);
                        var1752 = var1752.next;
                    }
                    var238.next = null;
                    var238 = var238.mixingFrom;
                    var1717 = false;
                } else {
                    var1761 = var238.next;
                    while (var1761 != null) {
                        queue5 = animState.queue;
                        var33 = 3;
                        queue5.objects.push(var33);
                        objects3 = queue5.objects;
                        queue5.objects.push(var1761);
                        var1761 = var1761.next;
                    }
                    var238.next = null;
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
            var117 = 0.0;
            obtain2.mixTime = 0.0;
            if (var238 == null) {
                var117 = 0.0;
            } else {
                data2 = animState.data;
                animation2 = var238.animation;
                if (animation2 == null) {
                    throw new spine.support.error.IllegalArgumentException("from cannot be null.");
                }
                if (findAnimation2 == null) {
                    throw new spine.support.error.IllegalArgumentException("to cannot be null.");
                }
                data2.tempAnimationStateDataKey.a1 = animation2;
                data2.tempAnimationStateDataKey.a2 = findAnimation2;
                tempAnimationStateDataKey2 = data2.tempAnimationStateDataKey;
                var133 = data2.defaultMix;
                get15 = cast data2.animationToMixTime.get(tempAnimationStateDataKey2.getHashCode());
                var1784 = var133;
                if (get15 != null) {
                    length6 = get15.length;
                    for (var1787 in 0...length6) {
                        var245 = get15[var1787];
                        var33 = var245.key;
                        var244 = var33;
                        if (var244.equals(tempAnimationStateDataKey2)) {
                            var33 = var245.value;
                            var1784 = cast(var33, Float);
                            break;
                        }
                    }
                }
                var117 = var1784;
            }
            obtain2.mixDuration = var117;
            if (animState.tracks.length > 0) {
                var246 = animState.tracks[0];
            } else {
                tracks3 = cast animState.tracks;
                length7 = tracks3.length;
                if (length7 > 1) {
                    tracks3.splice(1, 1 - length7);
                } else {
                    if (length7 < 1) {
                        tracks3[1 - 1] = null;
                    }
                }
                var246 = null;
            }
            animState.tracks[0] = obtain2;
            if (var246 != null) {
                if (var1717) {
                    queue6 = animState.queue;
                    queue6.objects.push(1);
                    queue6.objects.push(var246);
                }
                obtain2.mixingFrom = var246;
                obtain2.mixTime = 0.0;
                if (var246.mixingFrom != null && var246.mixDuration > 0.0) {
                    obtain2.interruptAlpha *= Std.int(Math.min(1.0, Std.int(var246.mixTime / var246.mixDuration)));
                }
                timelinesRotation2 = var246.timelinesRotation;
                (cast timelinesRotation2.splice(0, timelinesRotation2.length) : Array<Float>);
            }
            var queue7: spine.AnimationState.EventQueue = animState.queue;
            queue7.objects.push(0);
            queue7.objects.push(obtain2);
            queue7.AnimationState_this.animationsChanged = true;
            var queue8: spine.AnimationState.EventQueue = animState.queue;
            if (!queue8.drainDisabled) {
                queue8.drainDisabled = true;
                objects4 = queue8.objects;
                listeners2 = cast queue8.AnimationState_this.listeners;
                var1848 = 0;
                while (var1848 < objects4.length) {
                    var33 = objects4[var1848];
                    var1850 = cast(var33, Int);
                    var33 = objects4[var1848 + 1];
                    var1853 = var33;
                    if (true) {
                        switch (var1850) {
                            case 0:
                                if (var1853.listener != null) {
                                    var1853.listener.start(var1853);
                                }
                                var1857 = 0;
                                while (var1857 < listeners2.length) {
                                    listeners2[var1857].start(var1853);
                                    var1857++;
                                }
                            case 1:
                                if (var1853.listener != null) {
                                    var1853.listener.interrupt(var1853);
                                }
                                var1865 = 0;
                                while (var1865 < listeners2.length) {
                                    listeners2[var1865].interrupt(var1853);
                                    var1865++;
                                }
                            case 2:
                                if (var1853.listener != null) {
                                    var1853.listener.end(var1853);
                                }
                                var1873 = 0;
                                while (var1873 < listeners2.length) {
                                    listeners2[var1873].end(var1853);
                                    var1873++;
                                }
                                if (var1853.listener != null) {
                                    var1853.listener.dispose(var1853);
                                }
                                var1880 = 0;
                                while (var1880 < listeners2.length) {
                                    listeners2[var1880].dispose(var1853);
                                    var1880++;
                                }
                                var1885 = queue8.AnimationState_this;
                                queue8.AnimationState_this.trackEntryPool.free(var1853);
                            case 3:
                                if (var1853.listener != null) {
                                    var1853.listener.dispose(var1853);
                                }
                                var1890 = 0;
                                while (var1890 < listeners2.length) {
                                    listeners2[var1890].dispose(var1853);
                                    var1890++;
                                }
                                var1895 = queue8.AnimationState_this;
                                queue8.AnimationState_this.trackEntryPool.free(var1853);
                            case 4:
                                if (var1853.listener != null) {
                                    var1853.listener.complete(var1853);
                                }
                                var1900 = 0;
                                while (var1900 < listeners2.length) {
                                    listeners2[var1900].complete(var1853);
                                    var1900++;
                                }
                            case 5:
                                var1906 = var1848;
                                var1848++;
                                var33 = objects4[var1906 + 2];
                                var1909 = var33;
                                if (var1853.listener != null) {
                                    var1853.listener.event(var1853, var1909);
                                }
                                var1912 = 0;
                                while (var1912 < listeners2.length) {
                                    listeners2[var1912].event(var1853, var1909);
                                    var1912++;
                                }
                        }
                    }
                    var1848 += 2;
                }
                objects5 = queue8.objects;
                objects5.splice(0, objects5.length);
                queue8.drainDisabled = false;
            }
        }
        this.anim.set_visible(true);
        var anim2: spine.SpineAnimation = this.anim;
        anim2.posChanged = true;
        anim2.x = rx;
        var anim3: spine.SpineAnimation = this.anim;
        anim3.posChanged = true;
        anim3.y = ry;
        var glowAnimationMask: h3d.mat.Texture = (cast hxd.Res.get_loader().loadCache("rgbCloud.png", hxd.res.Image) : hxd.res.Image).toTexture();
        var var1934: hl.NativeArray<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = new hl.NativeArray<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }>(1);
        var1934[0] = cast { inner: this.baseColor, animationTextureMask: glowAnimationMask, animationSpeed: 0.25, animationScale: new h3d.Vector(1.0 / glowAnimationMask.width, 1.0 / glowAnimationMask.height) };
        var colorsData: Array<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = cast hl.types.ArrayObj.alloc(var1934);
        this.glowShader = new GlowKey(colorsData);
        (cast this.anim.addShader(this.glowShader) : GlowKey);
        this.headBone = this.getSpecificBone("headB");
        this.leftHandBone = this.getSpecificBone("handLeftB");
    }

    public function update(): Void {
        this.anim.advanceTime(this.dooku._level.tmod / 60.0);
        if (this.dooku.cd.fastCheck.exists(1631584256)) {
            var glowData: { @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; } = this.glowShader.getGlowData(0);
            var glowDataInner: Int = glowData.inner;
            var targetInnerColor2: Int = this.targetInnerColor;
            var var47: Float = this.colorLerpSpeed * (this.dooku._level.tmod / 60.0);
            var var48: Float = glowDataInner >>> 16;
            var var53: Float = var48 + ((targetInnerColor2 >>> 16) - var48) * var47;
            var var58: Float = glowDataInner >>> 8 & 255;
            var var18: Float = var58 + ((targetInnerColor2 >>> 8 & 255) - var58) * var47;
            var var67: Float = glowDataInner & 255;
            var var20: Float = var67 + ((targetInnerColor2 & 255) - var67) * var47;
            glowData.inner = Std.int((var53 > 0.0 ? var53 + 0.5 : (var53 < 0.0 ? var53 - 0.5 : 0.0))) << 16 | Std.int((var18 > 0.0 ? var18 + 0.5 : (var18 < 0.0 ? var18 - 0.5 : 0.0))) << 8 | Std.int((var20 > 0.0 ? var20 + 0.5 : (var20 < 0.0 ? var20 - 0.5 : 0.0)));
            var glowDataOuter: Int = cast(glowData.outer, Int);
            var targetOuterColor2: Int = this.targetOuterColor;
            var var101: Float = this.colorLerpSpeed * (this.dooku._level.tmod / 60.0);
            var var103: Float = glowDataOuter >>> 16;
            var var108: Float = var103 + ((targetOuterColor2 >>> 16) - var103) * var101;
            var var113: Float = glowDataOuter >>> 8 & 255;
            var var28: Float = var113 + ((targetOuterColor2 >>> 8 & 255) - var113) * var101;
            var var122: Float = glowDataOuter & 255;
            var var30: Float = var122 + ((targetOuterColor2 & 255) - var122) * var101;
            glowData.outer = Std.int((var108 > 0.0 ? var108 + 0.5 : (var108 < 0.0 ? var108 - 0.5 : 0.0))) << 16 | Std.int((var28 > 0.0 ? var28 + 0.5 : (var28 < 0.0 ? var28 - 0.5 : 0.0))) << 8 | Std.int((var30 > 0.0 ? var30 + 0.5 : (var30 < 0.0 ? var30 - 0.5 : 0.0)));
            glowData.power = this.glowPower;
            this.glowShader.setGlowDatas([glowData]);
        }
    }

    public function resetGlowToBaseColor(): Void {
        var cdInst: tool.Cooldown.CdInst;
        this.targetInnerColor = this.baseColor;
        this.targetOuterColor = this.baseColor;
        this.colorLerpSpeed = 3.0;
        this.glowPower = 1.0;
        var dookuCd: tool.Cooldown = this.dooku.cd;
        var var23: Float = Math.ffloor(3.0 * this.dooku.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = dookuCd.fastCheck.get(1631584256);
        if (get2 == null || var23 >= get2.frames || !false) {
            if (var23 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    dookuCd.cdList.remove(get2);
                    get2.frames = 0.0;
                    dookuCd.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var23;
                } else {
                    cdInst = new tool.Cooldown.CdInst(1631584256, var23);
                    dookuCd.fastCheck.set(1631584256, cdInst);
                    dookuCd.cdList.push(cdInst);
                }
            }
        }
    }

    public function lerpGlowColorTo(innerColor: Int, outerColor: Int, lerpSpeed: Float = 3.0, power: Float = 2.0): Void {
        var cdInst: tool.Cooldown.CdInst;
        this.targetInnerColor = innerColor;
        this.targetOuterColor = outerColor;
        this.colorLerpSpeed = lerpSpeed;
        this.glowPower = power;
        var dookuCd: tool.Cooldown = this.dooku.cd;
        var var26: Float = Math.ffloor(3.0 * this.dooku.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = dookuCd.fastCheck.get(1631584256);
        if (get2 == null || var26 >= get2.frames || !false) {
            if (var26 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    dookuCd.cdList.remove(get2);
                    get2.frames = 0.0;
                    dookuCd.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var26;
                } else {
                    cdInst = new tool.Cooldown.CdInst(1631584256, var26);
                    dookuCd.fastCheck.set(1631584256, cdInst);
                    dookuCd.cdList.push(cdInst);
                }
            }
        }
    }

    public function getSpecificBone(name: String): spine.Bone {
        for (b in this.anim.skeleton.getBones()) {
            if (b.data.name == name) {
                return b;
            }
        }
        return null;
    }

    public function setVisible(state: Bool): Void {
        this.anim.alpha = (state ? 1.0 : 0.0);
    }

    public function isPlaying(names: String): Bool {
        var current: spine.AnimationState.TrackEntry;
        var state: spine.AnimationState = this.anim.state;
        if (state.tracks.length <= 0) {
            current = null;
        } else {
            current = state.tracks[0];
        }
        return names == current.animation.name;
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
    }

    public function complete(entry: spine.AnimationState.TrackEntry): Void {
        this.dooku.onAnimEnd(entry.animation.name);
    }

    public function getCLID(): Int {
        return en.mob.boss.DookuBeastSpr.__clid;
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
        __ctx.addKnownRef(this.dooku);
    }

    public function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = new hxbit.Schema();
        schema.fieldsNames.push("rx");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("ry");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("dooku");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PSerializable("en.mob.boss.DookuBeast"));
        schema.isFinal = hxbit.Serializer.isClassFinal(en.mob.boss.DookuBeastSpr.__clid);
        return schema;
    }

    public function unserializeInit(): Void {
        this.baseColor = 2529687;
        this.targetInnerColor = 2529687;
        this.targetOuterColor = 2529687;
        this.colorLerpSpeed = 3.0;
        this.glowPower = 1.0;
    }

    public function unserialize(__ctx: hxbit.Serializer): Void {
        var float: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.rx = float;
        var float2: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.ry = float2;
        this.dooku = (cast __ctx.getRef(en.mob.boss.DookuBeast, en.mob.boss.DookuBeast.__clid) : en.mob.boss.DookuBeast);
    }
}
