// This file has been completely decompiled.
package en.mob.boss.dooku;
class DookuMagmaBallSpr implements hxbit.Serializable implements spine.AnimationStateListener {
    public static var __clid: Int = hxbit.Serializer.registerClass(en.mob.boss.dooku.DookuMagmaBallSpr);

    public var rx: Float;
    public var ry: Float;
    public var magmaBall: en.mob.boss.dooku.DookuMagmaBall;
    public var anim: spine.SpineAnimation;
    public var __uid: Int;

    public function new(magmaBall: en.mob.boss.dooku.DookuMagmaBall, rx: Float, ry: Float) {
        var var59: Float;
        var var90: Int;
        var var95: Float;
        var var96: Float;
        var skin2: spine.Skin;
        var index3: Int = 0;
        var name5: String = null;
        var keyPool2: spine.support.utils.Pool = cast null;
        var var29: Dynamic = null;
        var var105: spine.Skin.Key = cast null;
        var var526: Int = 0;
        var var94: Int = 0;
        var charCodeAt2: Null<Int> = null;
        var var529: Int = 0;
        var var111: Int = 0;
        var var112: Float = 0.0;
        var var555: spine.Skin;
        var var121: spine.support.utils.AttachmentMap.Entry<spine.Skin.Key, spine.attachments.Attachment>;
        var var106: spine.Skin.Key;
        var var124: Bool;
        var var122: spine.Skin.Key;
        var value2: Dynamic;
        var mesh3: spine.attachments.MeshAttachment;
        var var602: Float;
        var var130: Float = 0.0;
        var var603: Float;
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
        var var690: Int = 0;
        var var144: CrashlinkStructs.Rec14778 = cast null;
        var string22: String = null;
        var frames2: std.Array<Float> = null;
        var attachmentNames2: std.Array<Dynamic> = null;
        var next2: CrashlinkStructs.Rec14778 = cast null;
        var frames3: std.Array<Float> = null;
        var size3: Int = 0;
        var colorTimeline: spine.Animation.ColorTimeline = cast null;
        var index5: Int = 0;
        var var713: Int = 0;
        var var714: CrashlinkStructs.Rec14778 = cast null;
        var string23: String = null;
        var valueOf4: spine.support.graphics.Color = cast null;
        var var722: Int = 0;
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
        var var792: Int = 0;
        var var793: CrashlinkStructs.Rec14778 = cast null;
        var string24: String = null;
        var valueOf5: spine.support.graphics.Color = cast null;
        var string25: String = null;
        var valueOf6: spine.support.graphics.Color = cast null;
        var var805: Int = 0;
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
        var var911: CrashlinkStructs.Rec14778 = cast null;
        var name11: String = null;
        var size5: Int = 0;
        var rotateTimeline: spine.Animation.RotateTimeline = cast null;
        var index7: Int = 0;
        var var916: Int = 0;
        var var917: CrashlinkStructs.Rec14778 = cast null;
        var var923: Int = 0;
        var frames17: std.Array<Float> = null;
        var frames18: std.Array<Float> = null;
        var get3: CrashlinkStructs.Rec14778 = cast null;
        var var152: Float = 0.0;
        var var154: Float = 0.0;
        var var157: Float = 0.0;
        var next7: CrashlinkStructs.Rec14778 = cast null;
        var curves4: std.Array<Float> = null;
        var var973: spine.Animation.TranslateTimeline = cast null;
        var size6: Int = 0;
        var translateTimeline: spine.Animation.TranslateTimeline = cast null;
        var index8: Int = 0;
        var var978: Int = 0;
        var var979: CrashlinkStructs.Rec14778 = cast null;
        var var158: Float = 0.0;
        var var163: Float = 0.0;
        var var987: Int = 0;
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
        var var1058: Int = 0;
        var var1059: CrashlinkStructs.Rec14778 = cast null;
        var var1067: Int = 0;
        var var1068: Int = 0;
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
        var var1121: Int = 0;
        var var1122: CrashlinkStructs.Rec14778 = cast null;
        var var174: Float = 0.0;
        var var176: Float = 0.0;
        var var179: Float = 0.0;
        var var1138: Int = 0;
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
        var var1218: CrashlinkStructs.Rec14778 = cast null;
        var name15: String = null;
        var pathConstraintMixTimeline: spine.Animation.PathConstraintMixTimeline = cast null;
        var var1281: CrashlinkStructs.Rec14778 = cast null;
        var var187: Float = 0.0;
        var var1290: Int = 0;
        var frames28: std.Array<Float> = null;
        var get12: CrashlinkStructs.Rec14778 = cast null;
        var var185: Float = 0.0;
        var var194: Float = 0.0;
        var var195: Float = 0.0;
        var var197: Float = 0.0;
        var next16: CrashlinkStructs.Rec14778 = cast null;
        var curves9: std.Array<Float> = null;
        var pathConstraintSpacingTimeline: spine.Animation.PathConstraintSpacingTimeline = cast null;
        var var1223: spine.Animation.PathConstraintPositionTimeline = cast null;
        var pathConstraintPositionTimeline: spine.Animation.PathConstraintPositionTimeline = cast null;
        var var183: CrashlinkStructs.Rec14778 = cast null;
        var var1231: Int = 0;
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
        var var1354: CrashlinkStructs.Rec14778 = cast null;
        var name17: String = null;
        var findSlot5: spine.SlotData = cast null;
        var var1361: CrashlinkStructs.Rec14778 = cast null;
        var index9: Int = 0;
        var name18: String = null;
        var lookup4: spine.Skin.Key = cast null;
        var charCodeAt3: Null<Int> = null;
        var var1376: Int = 0;
        var lookup5: spine.Skin.Key = cast null;
        var var1385: std.Array<spine.support.utils.AttachmentMap.Entry<spine.Skin.Key, spine.attachments.Attachment>> = null;
        var var1386: spine.attachments.Attachment = cast null;
        var length4: Int = 0;
        var var1390: spine.support.utils.AttachmentMap.Entry<spine.Skin.Key, spine.attachments.Attachment> = null;
        var var1392: spine.Skin.Key = cast null;
        var var205: Bool = false;
        var var1393: spine.Skin.Key = cast null;
        var value3: Dynamic = null;
        var var206: spine.attachments.VertexAttachment = cast null;
        var bones6: std.Array<Int> = null;
        var var1404: Bool = false;
        var vertices3: std.Array<Float> = null;
        var size9: Int = 0;
        var deformTimeline: spine.Animation.DeformTimeline = cast null;
        var index10: Int = 0;
        var var1410: Int = 0;
        var var193: CrashlinkStructs.Rec14778 = cast null;
        var get6: CrashlinkStructs.Rec14778 = cast null;
        var var1413: Int = 0;
        var var1415: std.Array<Float> = null;
        var var1421: std.Array<Float> = null;
        var var1422: Int = 0;
        var var1424: std.Array<Float> = null;
        var asFloatArray2: std.Array<Float> = null;
        var var212: std.Array<Float> = null;
        var var213: std.Array<Float> = null;
        var size: Int = 0;
        var var1435: Int = 0;
        var size10: Int = 0;
        var var1437: Int = 0;
        var var1441: Int = 0;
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
        var var1513: CrashlinkStructs.Rec14778 = cast null;
        var var1514: std.Array<Int> = null;
        var get13: CrashlinkStructs.Rec14778 = cast null;
        var var1517: Int = 0;
        var var1522: std.Array<Int> = null;
        var var1524: Int = 0;
        var var1530: Int = 0;
        var size12: Int = 0;
        var var1539: Int = 0;
        var var1544: std.Array<Int> = null;
        var var1546: Int = 0;
        var var1552: Int = 0;
        var var1553: Int = 0;
        var var1554: CrashlinkStructs.Rec14778 = cast null;
        var string26: String = null;
        var findSlot6: spine.SlotData = cast null;
        var var1566: Int = 0;
        var var1567: Int = 0;
        var var1572: Int = 0;
        var int3: Int = 0;
        var next23: CrashlinkStructs.Rec14778 = cast null;
        var var1584: Int = 0;
        var var1585: Int = 0;
        var var1591: Int = 0;
        var var1607: Int = 0;
        var frames30: std.Array<Float> = null;
        var drawOrders2: std.Array<Dynamic> = null;
        var next24: CrashlinkStructs.Rec14778 = cast null;
        var frames31: std.Array<Float> = null;
        var size13: Int = 0;
        var eventTimeline: spine.Animation.EventTimeline = cast null;
        var var1633: Int = 0;
        var var1634: CrashlinkStructs.Rec14778 = cast null;
        var string27: String = null;
        var findEvent2: spine.EventData = cast null;
        var event2: spine.Event = cast null;
        var stringValue2: String = null;
        var string28: String = null;
        var var1654: Int = 0;
        var frames32: std.Array<Float> = null;
        var time2: Float = 0.0;
        var events2: std.Array<Dynamic> = null;
        var next25: CrashlinkStructs.Rec14778 = cast null;
        var frames33: std.Array<Float> = null;
        var var233: spine.AnimationState.TrackEntry;
        var queue2: spine.AnimationState.EventQueue;
        var queue3: spine.AnimationState.EventQueue;
        var var1735: spine.AnimationState.TrackEntry;
        var queue4: spine.AnimationState.EventQueue;
        var objects2: std.Array<Dynamic>;
        var var1744: spine.AnimationState.TrackEntry;
        var queue5: spine.AnimationState.EventQueue;
        var objects3: std.Array<Dynamic>;
        var var1774: Float;
        var length6: Int;
        var var240: spine.support.utils.AnimationStateMap.Entry_AnimationStateMap<spine.AnimationStateData.AnimationStateDataKey>;
        var var239: spine.AnimationStateData.AnimationStateDataKey;
        var var241: spine.AnimationState.TrackEntry;
        var queue6: spine.AnimationState.EventQueue;
        var var1856: Int;
        var var1859: spine.AnimationState.TrackEntry;
        var var1863: Int;
        var var1871: Int;
        var var1879: Int;
        var var1886: Int;
        var var1891: spine.AnimationState;
        var var1896: Int;
        var var1901: spine.AnimationState;
        var var1906: Int;
        var var1912: Int;
        var var1915: spine.Event;
        var var1918: Int;
        var var4: Int = hxbit.Serializer.SEQ << 24;
        var var6: Int = hxbit.Serializer.UID + 1;
        hxbit.Serializer.UID = var6;
        var4 = var4 | var6;
        this.__uid = var4;
        this.magmaBall = magmaBall;
        this.rx = rx;
        this.ry = ry;
        var img: hxd.res.Image = (cast hxd.Res.get_loader().loadCache("anims/dookuMagmaBall/dookuMagmaBall.png", hxd.res.Image) : hxd.res.Image);
        var satlas: hxd.res.Resource = hxd.Res.get_loader().loadCache("anims/dookuMagmaBall/dookuMagmaBall.satlas", hxd.res.Resource);
        var animLoader: spine.HeapsTextureLoader = new spine.HeapsTextureLoader(null, img.toTile());
        var animAtlasData: String = satlas.entry.getText();
        var skeletonJson: spine.SkeletonJson = new spine.SkeletonJson(new spine.attachments.AtlasAttachmentLoader(new spine.support.graphics.TextureAtlas(animAtlasData, animLoader)));
        skeletonJson.scale = 1.0;
        var jsonFile: hxd.res.Resource = hxd.Res.get_loader().loadCache("anims/dookuMagmaBall/dookuMagmaBall.json", hxd.res.Resource);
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
        var var35: CrashlinkStructs.Rec14778 = parse2.getChild("bones");
        while (var35 != null) {
            var var42: spine.BoneData = null;
            var string2: String = var35.getString("parent", null);
            if (string2 != null) {
                var findBone2: spine.BoneData = animData.findBone(string2);
                var42 = findBone2;
                if (findBone2 == null) {
                    throw new spine.support.utils.SerializationException("Parent bone not found: " + string2, null);
                }
            }
            var animDataBones: std.Array<spine.BoneData> = cast animData.bones;
            var4 = animData.bones.length;
            var string3: String = var35.getString("name", null);
            var boneData: spine.BoneData = new spine.BoneData(var4, string3, var42);
            var var47: Float = cast 0;
            var47 = var35.getFloat("length", var47);
            var47 *= scale2;
            boneData.length = var47;
            var var48: Float = cast 0;
            var48 = var35.getFloat("x", var48);
            var48 *= scale2;
            boneData.x = var48;
            var var49: Float = cast 0;
            var49 = var35.getFloat("y", var49);
            var49 *= scale2;
            boneData.y = var49;
            var var50: Float = cast 0;
            var50 = var35.getFloat("rotation", var50);
            boneData.rotation = var50;
            var var51: Float = cast 1;
            var51 = var35.getFloat("scaleX", var51);
            boneData.scaleX = var51;
            var var52: Float = cast 1;
            var52 = var35.getFloat("scaleY", var52);
            boneData.scaleY = var52;
            var var53: Float = cast 0;
            var53 = var35.getFloat("shearX", var53);
            boneData.shearX = var53;
            var var54: Float = cast 0;
            var54 = var35.getFloat("shearY", var54);
            boneData.shearY = var54;
            var string4: String = var35.getString("transform", "normal");
            var6 = switch (string4) {
                case "noRotationOrReflection": 2;
                case "noScale": 3;
                case "noScaleOrReflection": 4;
                case "normal": 0;
                case "onlyTranslation": 1;
                default: 0;
            }
            boneData.transformMode = var6;
            var string5: String = var35.getString("color", null);
            if (string5 != null) {
                var color2: spine.support.graphics.Color = boneData.color;
                var valueOf2: spine.support.graphics.Color = spine.support.graphics.Color.valueOf(string5);
                var59 = valueOf2.r;
                color2.r = var59;
                var59 = valueOf2.g;
                color2.g = var59;
                var59 = valueOf2.b;
                color2.b = var59;
                var59 = valueOf2.a;
                color2.a = var59;
            }
            var animDataBones2: std.Array<spine.BoneData> = cast animData.bones;
            var6 = animData.bones.push(boneData);
            var35 = var35.get_next();
        }
        var var309: CrashlinkStructs.Rec14778 = parse2.getChild("slots");
        while (var309 != null) {
            var string6: String = var309.getString("name", null);
            var string7: String = var309.getString("bone", null);
            var findBone3: spine.BoneData = animData.findBone(string7);
            if (findBone3 == null) {
                throw new spine.support.utils.SerializationException("Slot bone not found: " + string7, null);
            }
            var animDataSlots: std.Array<spine.SlotData> = cast animData.slots;
            var4 = animData.slots.length;
            var slotData: spine.SlotData = new spine.SlotData(var4, string6, findBone3);
            var string8: String = var309.getString("color", null);
            if (string8 != null) {
                var color3: spine.support.graphics.Color = slotData.color;
                var valueOf3: spine.support.graphics.Color = spine.support.graphics.Color.valueOf(string8);
                var59 = valueOf3.r;
                color3.r = var59;
                var59 = valueOf3.g;
                color3.g = var59;
                var59 = valueOf3.b;
                color3.b = var59;
                var59 = valueOf3.a;
                color3.a = var59;
            }
            var string9: String = var309.getString("dark", null);
            if (string9 != null) {
                slotData.darkColor = spine.support.graphics.Color.valueOf(string9);
            }
            var string10: String = var309.getString("attachment", null);
            slotData.attachmentName = string10;
            var string11: String = var309.getString("blend", "normal");
            var6 = switch (string11) {
                case "additive": 1;
                case "multiply": 2;
                case "normal": 0;
                case "screen": 3;
                default: 0;
            }
            slotData.blendMode = var6;
            var animDataSlots2: std.Array<spine.SlotData> = cast animData.slots;
            var6 = animData.slots.push(slotData);
            var309 = var309.get_next();
        }
        var var343: CrashlinkStructs.Rec14778 = parse2.getChild("ik");
        while (var343 != null) {
            var string12: String = var343.getString("name", null);
            var ikConstraintData: spine.IkConstraintData = new spine.IkConstraintData(string12);
            var4 = var343.getInt("order", 0);
            ikConstraintData.order = var4;
            var var65: CrashlinkStructs.Rec14778 = var343.getChild("bones");
            while (var65 != null) {
                var asString2: String = var65.asString();
                var findBone4: spine.BoneData = animData.findBone(asString2);
                if (findBone4 == null) {
                    throw new spine.support.utils.SerializationException("IK bone not found: " + asString2, null);
                }
                var bones3: std.Array<spine.BoneData> = cast ikConstraintData.bones;
                var6 = ikConstraintData.bones.push(findBone4);
                var65 = var65.get_next();
            }
            var string13: String = var343.getString("target", null);
            var findBone5: spine.BoneData = animData.findBone(string13);
            ikConstraintData.target = findBone5;
            if (ikConstraintData.target == null) {
                throw new spine.support.utils.SerializationException("IK target bone not found: " + string13, null);
            }
            var boolean: Bool = var343.getBoolean("bendPositive", true);
            var6 = (boolean ? 1 : -1);
            ikConstraintData.bendDirection = var6;
            var59 = cast 1;
            var59 = var343.getFloat("mix", var59);
            ikConstraintData.mix = var59;
            var animDataIkConstraints: std.Array<spine.IkConstraintData> = cast animData.ikConstraints;
            var6 = animData.ikConstraints.push(ikConstraintData);
            var343 = var343.get_next();
        }
        var var369: CrashlinkStructs.Rec14778 = parse2.getChild("transform");
        while (var369 != null) {
            var string14: String = var369.getString("name", null);
            var transformConstraintData: spine.TransformConstraintData = new spine.TransformConstraintData(string14);
            var6 = var369.getInt("order", 0);
            transformConstraintData.order = var6;
            var var376: CrashlinkStructs.Rec14778 = var369.getChild("bones");
            while (var376 != null) {
                var asString3: String = var376.asString();
                var findBone6: spine.BoneData = animData.findBone(asString3);
                if (findBone6 == null) {
                    throw new spine.support.utils.SerializationException("Transform constraint bone not found: " + asString3, null);
                }
                var bones4: std.Array<spine.BoneData> = cast transformConstraintData.bones;
                transformConstraintData.bones.push(findBone6);
                var376 = var376.get_next();
            }
            var string15: String = var369.getString("target", null);
            var findBone7: spine.BoneData = animData.findBone(string15);
            transformConstraintData.target = findBone7;
            if (transformConstraintData.target == null) {
                throw new spine.support.utils.SerializationException("Transform constraint target bone not found: " + string15, null);
            }
            var boolean2: Bool = var369.getBoolean("local", false);
            transformConstraintData.local = boolean2;
            var boolean3: Bool = var369.getBoolean("relative", false);
            transformConstraintData.relative = boolean3;
            var var76: Float = cast 0;
            var76 = var369.getFloat("rotation", var76);
            transformConstraintData.offsetRotation = var76;
            var var77: Float = cast 0;
            var77 = var369.getFloat("x", var77);
            var77 *= scale2;
            transformConstraintData.offsetX = var77;
            var var78: Float = cast 0;
            var78 = var369.getFloat("y", var78);
            var78 *= scale2;
            transformConstraintData.offsetY = var78;
            var var79: Float = cast 0;
            var79 = var369.getFloat("scaleX", var79);
            transformConstraintData.offsetScaleX = var79;
            var var80: Float = cast 0;
            var80 = var369.getFloat("scaleY", var80);
            transformConstraintData.offsetScaleY = var80;
            var var81: Float = cast 0;
            var81 = var369.getFloat("shearY", var81);
            transformConstraintData.offsetShearY = var81;
            var var82: Float = cast 1;
            var82 = var369.getFloat("rotateMix", var82);
            transformConstraintData.rotateMix = var82;
            var var83: Float = cast 1;
            var83 = var369.getFloat("translateMix", var83);
            transformConstraintData.translateMix = var83;
            var var84: Float = cast 1;
            var84 = var369.getFloat("scaleMix", var84);
            transformConstraintData.scaleMix = var84;
            var var85: Float = cast 1;
            var85 = var369.getFloat("shearMix", var85);
            transformConstraintData.shearMix = var85;
            var animDataTransformConstraints: std.Array<spine.TransformConstraintData> = cast animData.transformConstraints;
            animData.transformConstraints.push(transformConstraintData);
            var369 = var369.get_next();
        }
        var var418: CrashlinkStructs.Rec14778 = parse2.getChild("path");
        while (var418 != null) {
            var string16: String = var418.getString("name", null);
            var pathConstraintData: spine.PathConstraintData = new spine.PathConstraintData(string16);
            var int2: Int = var418.getInt("order", 0);
            pathConstraintData.order = int2;
            var var425: CrashlinkStructs.Rec14778 = var418.getChild("bones");
            while (var425 != null) {
                var asString4: String = var425.asString();
                var findBone8: spine.BoneData = animData.findBone(asString4);
                if (findBone8 == null) {
                    throw new spine.support.utils.SerializationException("Path bone not found: " + asString4, null);
                }
                var bones5: std.Array<spine.BoneData> = cast pathConstraintData.bones;
                pathConstraintData.bones.push(findBone8);
                var425 = var425.get_next();
            }
            var string17: String = var418.getString("target", null);
            var findSlot2: spine.SlotData = animData.findSlot(string17);
            pathConstraintData.target = findSlot2;
            if (pathConstraintData.target == null) {
                throw new spine.support.utils.SerializationException("Path target slot not found: " + string17, null);
            }
            var string18: String = var418.getString("positionMode", "percent");
            var var454: Int = switch (string18) {
                case "fixed": 0;
                case "percent": 1;
                default: 0;
            }
            pathConstraintData.positionMode = var454;
            var string19: String = var418.getString("spacingMode", "length");
            var90 = switch (string19) {
                case "fixed": 1;
                case "length": 0;
                case "percent": 2;
                default: 0;
            }
            pathConstraintData.spacingMode = var90;
            var string20: String = var418.getString("rotateMode", "tangent");
            var var484: Int = switch (string20) {
                case "chain": 1;
                case "chainScale": 2;
                case "tangent": 0;
                default: 0;
            }
            pathConstraintData.rotateMode = var484;
            var var92: Float = cast 0;
            var92 = var418.getFloat("rotation", var92);
            pathConstraintData.offsetRotation = var92;
            var var93: Float = cast 0;
            var93 = var418.getFloat("position", var93);
            pathConstraintData.position = var93;
            if (pathConstraintData.positionMode == 0) {
                var95 = pathConstraintData.position;
                pathConstraintData.position *= scale2;
            }
            var95 = cast 0;
            var95 = var418.getFloat("spacing", var95);
            pathConstraintData.spacing = var95;
            if (pathConstraintData.spacingMode == 0 || pathConstraintData.spacingMode == 1) {
                var96 = pathConstraintData.spacing;
                pathConstraintData.spacing *= scale2;
            }
            var96 = cast 1;
            var96 = var418.getFloat("rotateMix", var96);
            pathConstraintData.rotateMix = var96;
            var var97: Float = cast 1;
            var97 = var418.getFloat("translateMix", var97);
            pathConstraintData.translateMix = var97;
            var animDataPathConstraints: std.Array<spine.PathConstraintData> = cast animData.pathConstraints;
            animData.pathConstraints.push(pathConstraintData);
            var418 = var418.get_next();
        }
        var var507: CrashlinkStructs.Rec14778 = parse2.getChild("skins");
        while (var507 != null) {
            var name2: String = var507.get_name();
            skin2 = new spine.Skin(name2);
            var var509: CrashlinkStructs.Rec14778 = var507.get_child();
            while (var509 != null) {
                var name3: String = var509.get_name();
                var findSlot3: spine.SlotData = animData.findSlot(name3);
                if (findSlot3 == null) {
                    throw new spine.support.utils.SerializationException("Slot not found: " + var509.get_name(), null);
                }
                var var99: CrashlinkStructs.Rec14778 = var509.get_child();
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
                            var29 = skin2.keyPool.obtain();
                            var105 = var29;
                            if (name5 == null) {
                                throw new spine.support.error.IllegalArgumentException("name cannot be null.");
                            }
                            var105.slotIndex = index3;
                            var105.name = name5;
                            var526 = 0;
                            if (name5.length != 0) {
                                var94 = name5.length;
                                for (var107 in 0...var94) {
                                    charCodeAt2 = name5.charCodeAt(var107);
                                    var529 = (var526 << 5) - var526;
                                    var111 = cast(charCodeAt2, Int);
                                    var526 = var529 + var111;
                                    continue;
                                }
                            }
                            var112 = 31 * (31 + var526) + index3;
                            var105.hashCode = Std.int(var112);
                            (skin2.attachments : spine.support.utils.AttachmentMap.AttachmentMap).put(var105, readAttachment2);
                        }
                    } catch (var29:Dynamic) {
                        throw new spine.support.utils.SerializationException('Error reading attachment: ${var99.get_name()}, skin: ${Std.string(skin2)}', var29);
                    }
                    var99 = var99.get_next();
                }
                var509 = var509.get_next();
            }
            var animDataSkins: std.Array<spine.Skin> = cast animData.skins;
            animData.skins.push(skin2);
            if (skin2.name == "default") {
                animData.defaultSkin = skin2;
            }
            var507 = var507.get_next();
        }
        var var549: Int = 0;
        var linkedMeshesLength: Int = skeletonJson.linkedMeshes.length;
        while (var549 < linkedMeshesLength) {
            var linkedMeshes2: std.Array<spine.SkeletonJson.LinkedMesh> = cast skeletonJson.linkedMeshes;
            var var116: spine.SkeletonJson.LinkedMesh = skeletonJson.linkedMeshes[var549];
            if (var116.skin == null) {
                var555 = animData.getDefaultSkin();
            } else {
                var555 = animData.findSkin(var116.skin);
            }
            if (var555 == null) {
                var skin3: String = var116.skin;
                throw new spine.support.utils.SerializationException("Skin not found: " + var116.skin, null);
            }
            var90 = var116.slotIndex;
            var parent2: String = var116.parent;
            if (var90 < 0) {
                throw new spine.support.error.IllegalArgumentException("slotIndex must be >= 0.");
            }
            var lookup2: spine.Skin.Key = var555.lookup;
            if (parent2 == null) {
                throw new spine.support.error.IllegalArgumentException("name cannot be null.");
            }
            lookup2.slotIndex = var90;
            lookup2.name = parent2;
            var var567: Int = 0;
            var94 = parent2.length;
            if (var94 != 0) {
                var length2: Int = parent2.length;
                for (var111 in 0...length2) {
                    var567 = (var567 << 5) - var567 + cast(parent2.charCodeAt(var111), Int);
                }
            }
            var112 = 31 * (31 + var567) + var90;
            lookup2.hashCode = Std.int(var112);
            var lookup3: spine.Skin.Key = var555.lookup;
            var hashCode2: Int = lookup3.hashCode;
            var29 = var555.attachments.get(lookup3.hashCode);
            var var584: std.Array<spine.support.utils.AttachmentMap.Entry<spine.Skin.Key, spine.attachments.Attachment>> = var29;
            var var585: spine.attachments.Attachment = null;
            if (var584 != null) {
                var94 = var584.length;
                for (var587 in 0...var94) {
                    var121 = var584[var587];
                    var29 = var121.key;
                    var106 = var29;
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
                        var585 = var121.value;
                        break;
                    }
                }
            }
            if (var585 == null) {
                var parent3: String = var116.parent;
                throw new spine.support.utils.SerializationException("Parent mesh not found: " + var116.parent, null);
            }
            var mesh2: spine.attachments.MeshAttachment = var116.mesh;
            var var126: spine.attachments.MeshAttachment = (cast var585 : spine.attachments.MeshAttachment);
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
                var602 = 0.0;
                var112 = 0.0;
                var130 = 1.0;
                var603 = 1.0;
            } else {
                var region2: spine.support.graphics.TextureRegion = mesh3.region;
                var132 = mesh3.region.u;
                var112 = var132;
                var region3: spine.support.graphics.TextureRegion = mesh3.region;
                var132 = mesh3.region.v;
                var602 = var132;
                var region4: spine.support.graphics.TextureRegion = mesh3.region;
                var132 = mesh3.region.u2;
                var132 = mesh3.region.u2 - var112;
                var603 = var132;
                var region5: spine.support.graphics.TextureRegion = mesh3.region;
                var132 = mesh3.region.v2;
                var132 = mesh3.region.v2 - var602;
                var130 = var132;
            }
            var regionUVs3: std.Array<Float> = mesh3.regionUVs;
            if (mesh3.uvs == null || mesh3.uvs.length != regionUVs3.length) {
                var length3: Int = regionUVs3.length;
                var132 = regionUVs3.length;
                var var612: Int = Std.int(var132);
                var var614: std.Array<Float> = ([] : std.Array<Float>);
                if (var132 > 0.0) {
                    var94 = var614.length;
                    if (var612 < var94) {
                        (cast var614.splice(var612, var612 - var94) : std.Array<Float>);
                    } else {
                        if (var94 < var612) {
                            while (var94 < var612) {
                                var614.push(0.0);
                                var94++;
                            }
                        }
                    }
                }
                mesh3.uvs = var614;
            }
            var uvs2: std.Array<Float> = mesh3.uvs;
            var region6: spine.support.graphics.TextureRegion = mesh3.region;
            var123 = Std.is(mesh3.region, spine.support.graphics.TextureAtlas.AtlasRegion);
            if (var123 && (cast mesh3.region : spine.support.graphics.TextureAtlas.AtlasRegion).rotate) {
                var var620: Int = 0;
                var94 = uvs2.length;
                while (var620 < var94) {
                    var111 = 1;
                    var133 = regionUVs3[var620 + 1];
                    var133 *= var603;
                    uvs2[var620] = var112 + var133;
                    var133 = regionUVs3[var620];
                    var133 *= var130;
                    uvs2[var620 + 1] = var602 + var130 - var133;
                    var620 += 2;
                }
            } else {
                var var636: Int = 0;
                var94 = uvs2.length;
                while (var636 < var94) {
                    var133 = regionUVs3[var636];
                    var133 *= var603;
                    uvs2[var636] = var112 + var133;
                    var111 = 1;
                    var133 = regionUVs3[var636 + 1];
                    var133 *= var130;
                    uvs2[var636 + 1] = var602 + var133;
                    var636 += 2;
                }
            }
            var549++;
        }
        var linkedMeshes3: std.Array<spine.SkeletonJson.LinkedMesh> = cast skeletonJson.linkedMeshes;
        linkedMeshes3.splice(0, linkedMeshes3.length);
        var var656: CrashlinkStructs.Rec14778 = parse2.getChild("events");
        while (var656 != null) {
            var name6: String = var656.get_name();
            var eventData: spine.EventData = new spine.EventData(name6);
            var90 = var656.getInt("int", 0);
            eventData.intValue = var90;
            var112 = cast 0;
            var112 = var656.getFloat("float", var112);
            eventData.floatValue = var112;
            var string21: String = var656.getString("string", "");
            eventData.stringValue = string21;
            var animDataEvents: std.Array<spine.EventData> = cast animData.events;
            animData.events.push(eventData);
            var656 = var656.get_next();
        }
        var var670: CrashlinkStructs.Rec14778 = parse2.getChild("animations");
        while (var670 != null) {
            try {
                var name7: String = var670.get_name();
                var scale3: Float = skeletonJson.scale;
                var var675: std.Array<{ function getPropertyId(): Int; function apply(a0: spine.Skeleton, a1: Float, a2: Float, a3: std.Array<Dynamic>, a4: Float, a5: Int, a6: Int): Void; }> = ([] : std.Array<{ function getPropertyId(): Int; function apply(a0: spine.Skeleton, a1: Float, a2: Float, a3: std.Array<Dynamic>, a4: Float, a5: Int, a6: Int): Void; }>);
                var var677: Float = 0.0;
                var var679: CrashlinkStructs.Rec14778 = var670.getChild("slots");
                while (var679 != null) {
                    name8 = var679.get_name();
                    findSlot4 = animData.findSlot(name8);
                    if (findSlot4 == null) {
                        throw new spine.support.utils.SerializationException("Slot not found: " + var679.get_name(), null);
                    }
                    var102 = var679.get_child();
                    while (var102 != null) {
                        name9 = var102.get_name();
                        if (name9 == "attachment") {
                            size2 = var102.get_size();
                            attachmentTimeline = new spine.Animation.AttachmentTimeline(size2);
                            index4 = findSlot4.index;
                            attachmentTimeline.slotIndex = findSlot4.index;
                            var690 = 0;
                            var144 = var102.get_child();
                            while (var144 != null) {
                                var94 = var690;
                                var690++;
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
                            var675.push(cast attachmentTimeline);
                            frames3 = attachmentTimeline.frames;
                            var94 = attachmentTimeline.frames.length;
                            var94 = attachmentTimeline.frames.length - 1;
                            var677 = Math.max(var677, attachmentTimeline.frames[var94]);
                        } else {
                            if (name9 == "color") {
                                size3 = var102.get_size();
                                colorTimeline = new spine.Animation.ColorTimeline(size3);
                                index5 = findSlot4.index;
                                colorTimeline.slotIndex = findSlot4.index;
                                var713 = 0;
                                var714 = var102.get_child();
                                while (var714 != null) {
                                    string23 = var714.getString("color", null);
                                    valueOf4 = spine.support.graphics.Color.valueOf(string23);
                                    var130 = var714.getFloat("time");
                                    var722 = var713 * 5;
                                    frames4 = colorTimeline.frames;
                                    colorTimeline.frames[var722] = var130;
                                    frames5 = colorTimeline.frames;
                                    var132 = valueOf4.r;
                                    frames5[var722 + 1] = var132;
                                    frames6 = colorTimeline.frames;
                                    var132 = valueOf4.g;
                                    frames6[var722 + 2] = var132;
                                    frames7 = colorTimeline.frames;
                                    var132 = valueOf4.b;
                                    frames7[var722 + 3] = var132;
                                    frames8 = colorTimeline.frames;
                                    var132 = valueOf4.a;
                                    frames8[var722 + 4] = var132;
                                    get8 = var714.get("curve");
                                    if (get8 != null) {
                                        if (get8.isString() && get8.asString() == "stepped") {
                                            colorTimeline.curves[var713 * 19] = 1.0;
                                        } else {
                                            if (get8.isArray()) {
                                                var29 = 0;
                                                var130 = get8.getFloat(var29);
                                                var29 = 1;
                                                var132 = get8.getFloat(var29);
                                                var29 = 2;
                                                var133 = get8.getFloat(var29);
                                                var29 = 3;
                                                colorTimeline.setCurve(var713, var130, var132, var133, get8.getFloat(var29));
                                            } else {
                                                var130 = get8.asFloat();
                                                var132 = cast 0;
                                                var132 = var714.getFloat("c2", var132);
                                                var136 = cast 1;
                                                var136 = var714.getFloat("c3", var136);
                                                var150 = cast 1;
                                                var150 = var714.getFloat("c4", var150);
                                                colorTimeline.setCurve(var713, var130, var132, var136, var150);
                                            }
                                        }
                                    }
                                    var713++;
                                    next3 = var714.get_next();
                                    var714 = next3;
                                    continue;
                                }
                                var675.push(cast colorTimeline);
                                curves2 = colorTimeline.curves;
                                var94 = colorTimeline.curves.length;
                                var130 = var94;
                                var130 /= 19.0;
                                var130 += 1.0;
                                var94 = Std.int(var130);
                                var94 -= 1;
                                var94 *= 5;
                                var677 = Math.max(var677, colorTimeline.frames[var94]);
                            } else {
                                if (name9 == "twoColor") {
                                    size4 = var102.get_size();
                                    twoColorTimeline = new spine.Animation.TwoColorTimeline(size4);
                                    index6 = findSlot4.index;
                                    twoColorTimeline.slotIndex = findSlot4.index;
                                    var792 = 0;
                                    var793 = var102.get_child();
                                    while (var793 != null) {
                                        string24 = var793.getString("light", null);
                                        valueOf5 = spine.support.graphics.Color.valueOf(string24);
                                        string25 = var793.getString("dark", null);
                                        valueOf6 = spine.support.graphics.Color.valueOf(string25);
                                        var130 = var793.getFloat("time");
                                        var805 = var792 * 8;
                                        frames9 = twoColorTimeline.frames;
                                        twoColorTimeline.frames[var805] = var130;
                                        frames10 = twoColorTimeline.frames;
                                        var133 = valueOf5.r;
                                        frames10[var805 + 1] = var133;
                                        frames11 = twoColorTimeline.frames;
                                        var133 = valueOf5.g;
                                        frames11[var805 + 2] = var133;
                                        frames12 = twoColorTimeline.frames;
                                        var133 = valueOf5.b;
                                        frames12[var805 + 3] = var133;
                                        frames13 = twoColorTimeline.frames;
                                        var133 = valueOf5.a;
                                        frames13[var805 + 4] = var133;
                                        frames14 = twoColorTimeline.frames;
                                        var133 = valueOf6.r;
                                        frames14[var805 + 5] = var133;
                                        frames15 = twoColorTimeline.frames;
                                        var133 = valueOf6.g;
                                        frames15[var805 + 6] = var133;
                                        frames16 = twoColorTimeline.frames;
                                        var133 = valueOf6.b;
                                        frames16[var805 + 7] = var133;
                                        get9 = var793.get("curve");
                                        if (get9 != null) {
                                            if (get9.isString() && get9.asString() == "stepped") {
                                                twoColorTimeline.curves[var792 * 19] = 1.0;
                                            } else {
                                                if (get9.isArray()) {
                                                    var29 = 0;
                                                    var130 = get9.getFloat(var29);
                                                    var29 = 1;
                                                    var133 = get9.getFloat(var29);
                                                    var29 = 2;
                                                    var149 = get9.getFloat(var29);
                                                    var29 = 3;
                                                    twoColorTimeline.setCurve(var792, var130, var133, var149, get9.getFloat(var29));
                                                } else {
                                                    var130 = get9.asFloat();
                                                    var133 = cast 0;
                                                    var133 = var793.getFloat("c2", var133);
                                                    var151 = cast 1;
                                                    var151 = var793.getFloat("c3", var151);
                                                    var153 = cast 1;
                                                    var153 = var793.getFloat("c4", var153);
                                                    twoColorTimeline.setCurve(var792, var130, var133, var151, var153);
                                                }
                                            }
                                        }
                                        var792++;
                                        next4 = var793.get_next();
                                        var793 = next4;
                                        continue;
                                    }
                                    var675.push(cast twoColorTimeline);
                                    curves3 = twoColorTimeline.curves;
                                    var94 = twoColorTimeline.curves.length;
                                    var130 = var94;
                                    var130 /= 19.0;
                                    var130 += 1.0;
                                    var94 = Std.int(var130);
                                    var94 -= 1;
                                    var94 *= 8;
                                    var677 = Math.max(var677, twoColorTimeline.frames[var94]);
                                } else {
                                    throw new spine.support.error.RuntimeException('Invalid timeline type for a slot: $name9 (${var679.get_name()})');
                                }
                            }
                        }
                        next5 = var102.get_next();
                        var102 = next5;
                        continue;
                    }
                    next6 = var679.get_next();
                    var679 = next6;
                    continue;
                }
                var var904: CrashlinkStructs.Rec14778 = var670.getChild("bones");
                while (var904 != null) {
                    name10 = var904.get_name();
                    findBone9 = animData.findBone(name10);
                    if (findBone9 == null) {
                        throw new spine.support.utils.SerializationException("Bone not found: " + var904.get_name(), null);
                    }
                    var911 = var904.get_child();
                    while (var911 != null) {
                        name11 = var911.get_name();
                        if (name11 == "rotate") {
                            size5 = var911.get_size();
                            rotateTimeline = new spine.Animation.RotateTimeline(size5);
                            index7 = findBone9.index;
                            rotateTimeline.boneIndex = findBone9.index;
                            var916 = 0;
                            var917 = var911.get_child();
                            while (var917 != null) {
                                var130 = var917.getFloat("time");
                                var149 = var917.getFloat("angle");
                                var923 = var916 << 1;
                                frames17 = rotateTimeline.frames;
                                rotateTimeline.frames[var923] = var130;
                                frames18 = rotateTimeline.frames;
                                rotateTimeline.frames[var923 + 1] = var149;
                                get3 = var917.get("curve");
                                if (get3 != null) {
                                    if (get3.isString() && get3.asString() == "stepped") {
                                        rotateTimeline.curves[var916 * 19] = 1.0;
                                    } else {
                                        if (get3.isArray()) {
                                            var29 = 0;
                                            var130 = get3.getFloat(var29);
                                            var29 = 1;
                                            var149 = get3.getFloat(var29);
                                            var29 = 2;
                                            var152 = get3.getFloat(var29);
                                            var29 = 3;
                                            rotateTimeline.setCurve(var916, var130, var149, var152, get3.getFloat(var29));
                                        } else {
                                            var130 = get3.asFloat();
                                            var149 = cast 0;
                                            var149 = var917.getFloat("c2", var149);
                                            var154 = cast 1;
                                            var154 = var917.getFloat("c3", var154);
                                            var157 = cast 1;
                                            var157 = var917.getFloat("c4", var157);
                                            rotateTimeline.setCurve(var916, var130, var149, var154, var157);
                                        }
                                    }
                                }
                                var916++;
                                next7 = var917.get_next();
                                var917 = next7;
                                continue;
                            }
                            var675.push(cast rotateTimeline);
                            curves4 = rotateTimeline.curves;
                            var94 = rotateTimeline.curves.length;
                            var130 = var94;
                            var130 /= 19.0;
                            var130 += 1.0;
                            var94 = Std.int(var130);
                            var94 -= 1;
                            var94 *= 2;
                            var677 = Math.max(var677, rotateTimeline.frames[var94]);
                        } else {
                            if (name11 != "translate" && name11 != "scale" && name11 != "shear") {
                                throw new spine.support.error.RuntimeException('Invalid timeline type for a bone: $name11 (${var904.get_name()})');
                            }
                            var130 = 1.0;
                            if (name11 == "scale") {
                                var973 = new spine.Animation.ScaleTimeline(var911.get_size());
                            } else {
                                if (name11 == "shear") {
                                    var973 = new spine.Animation.ShearTimeline(var911.get_size());
                                } else {
                                    size6 = var911.get_size();
                                    translateTimeline = new spine.Animation.TranslateTimeline(size6);
                                    var973 = translateTimeline;
                                    var130 = scale3;
                                }
                            }
                            index8 = findBone9.index;
                            var973.boneIndex = findBone9.index;
                            var978 = 0;
                            var979 = var911.get_child();
                            while (var979 != null) {
                                var152 = cast 0;
                                var152 = var979.getFloat("x", var152);
                                var158 = cast 0;
                                var158 = var979.getFloat("y", var158);
                                var163 = var979.getFloat("time");
                                var987 = var978 * 3;
                                frames19 = var973.frames;
                                var973.frames[var987] = var163;
                                var973.frames[var987 + 1] = var152 * var130;
                                var973.frames[var987 + 2] = var158 * var130;
                                get10 = var979.get("curve");
                                if (get10 != null) {
                                    if (get10.isString() && get10.asString() == "stepped") {
                                        var973.curves[var978 * 19] = 1.0;
                                    } else {
                                        if (get10.isArray()) {
                                            var29 = 0;
                                            var163 = get10.getFloat(var29);
                                            var29 = 1;
                                            var164 = get10.getFloat(var29);
                                            var29 = 2;
                                            var165 = get10.getFloat(var29);
                                            var29 = 3;
                                            var973.setCurve(var978, var163, var164, var165, get10.getFloat(var29));
                                        } else {
                                            var163 = get10.asFloat();
                                            var164 = cast 0;
                                            var164 = var979.getFloat("c2", var164);
                                            var170 = cast 1;
                                            var170 = var979.getFloat("c3", var170);
                                            var172 = cast 1;
                                            var172 = var979.getFloat("c4", var172);
                                            var973.setCurve(var978, var163, var164, var170, var172);
                                        }
                                    }
                                }
                                var978++;
                                next8 = var979.get_next();
                                var979 = next8;
                                continue;
                            }
                            var675.push(cast var973);
                            curves5 = var973.curves;
                            var94 = var973.curves.length;
                            var155 = var94;
                            var155 /= 19.0;
                            var155 += 1.0;
                            var94 = Std.int(var155);
                            var94 -= 1;
                            var94 *= 3;
                            var677 = Math.max(var677, var973.frames[var94]);
                        }
                        next9 = var911.get_next();
                        var911 = next9;
                        continue;
                    }
                    next10 = var904.get_next();
                    var904 = next10;
                    continue;
                }
                var var1052: CrashlinkStructs.Rec14778 = var670.getChild("ik");
                while (var1052 != null) {
                    name12 = var1052.get_name();
                    findIkConstraint2 = animData.findIkConstraint(name12);
                    size7 = var1052.get_size();
                    ikConstraintTimeline = new spine.Animation.IkConstraintTimeline(size7);
                    animDataIkConstraints2 = cast animData.ikConstraints;
                    indexOf2 = animData.ikConstraints.indexOf(findIkConstraint2, null);
                    ikConstraintTimeline.ikConstraintIndex = indexOf2;
                    var1058 = 0;
                    var1059 = var1052.get_child();
                    while (var1059 != null) {
                        var130 = var1059.getFloat("time");
                        var155 = cast 1;
                        var155 = var1059.getFloat("mix", var155);
                        var123 = var1059.getBoolean("bendPositive", true);
                        var1067 = (var123 ? 1 : -1);
                        var1068 = var1058 * 3;
                        frames20 = ikConstraintTimeline.frames;
                        ikConstraintTimeline.frames[var1068] = var130;
                        ikConstraintTimeline.frames[var1068 + 1] = var155;
                        frames21 = ikConstraintTimeline.frames;
                        var163 = var1067;
                        frames21[var1068 + 2] = var163;
                        get11 = var1059.get("curve");
                        if (get11 != null) {
                            if (get11.isString() && get11.asString() == "stepped") {
                                ikConstraintTimeline.curves[var1058 * 19] = 1.0;
                            } else {
                                if (get11.isArray()) {
                                    var29 = 0;
                                    var130 = get11.getFloat(var29);
                                    var29 = 1;
                                    var159 = get11.getFloat(var29);
                                    var29 = 2;
                                    var163 = get11.getFloat(var29);
                                    var29 = 3;
                                    ikConstraintTimeline.setCurve(var1058, var130, var159, var163, get11.getFloat(var29));
                                } else {
                                    var130 = get11.asFloat();
                                    var159 = cast 0;
                                    var159 = var1059.getFloat("c2", var159);
                                    var165 = cast 1;
                                    var165 = var1059.getFloat("c3", var165);
                                    var173 = cast 1;
                                    var173 = var1059.getFloat("c4", var173);
                                    ikConstraintTimeline.setCurve(var1058, var130, var159, var165, var173);
                                }
                            }
                        }
                        var1058++;
                        next11 = var1059.get_next();
                        var1059 = next11;
                        continue;
                    }
                    var675.push(cast ikConstraintTimeline);
                    curves6 = ikConstraintTimeline.curves;
                    var94 = ikConstraintTimeline.curves.length;
                    var130 = var94;
                    var130 /= 19.0;
                    var130 += 1.0;
                    var94 = Std.int(var130);
                    var94 -= 1;
                    var94 *= 3;
                    var171 = ikConstraintTimeline.frames[var94];
                    var163 = Math.max(var677, var171);
                    var677 = var163;
                    next12 = var1052.get_next();
                    var1052 = next12;
                    continue;
                }
                var var1114: CrashlinkStructs.Rec14778 = var670.getChild("transform");
                while (var1114 != null) {
                    name13 = var1114.get_name();
                    findTransformConstraint2 = animData.findTransformConstraint(name13);
                    size8 = var1114.get_size();
                    transformConstraintTimeline = new spine.Animation.TransformConstraintTimeline(size8);
                    animDataTransformConstraints2 = cast animData.transformConstraints;
                    indexOf3 = animData.transformConstraints.indexOf(findTransformConstraint2, null);
                    transformConstraintTimeline.transformConstraintIndex = indexOf3;
                    var1121 = 0;
                    var1122 = var1114.get_child();
                    while (var1122 != null) {
                        var130 = var1122.getFloat("time");
                        var163 = cast 1;
                        var163 = var1122.getFloat("rotateMix", var163);
                        var174 = cast 1;
                        var174 = var1122.getFloat("translateMix", var174);
                        var176 = cast 1;
                        var176 = var1122.getFloat("scaleMix", var176);
                        var179 = cast 1;
                        var179 = var1122.getFloat("shearMix", var179);
                        var1138 = var1121 * 5;
                        frames22 = transformConstraintTimeline.frames;
                        transformConstraintTimeline.frames[var1138] = var130;
                        frames23 = transformConstraintTimeline.frames;
                        transformConstraintTimeline.frames[var1138 + 1] = var163;
                        frames24 = transformConstraintTimeline.frames;
                        transformConstraintTimeline.frames[var1138 + 2] = var174;
                        frames25 = transformConstraintTimeline.frames;
                        transformConstraintTimeline.frames[var1138 + 3] = var176;
                        frames26 = transformConstraintTimeline.frames;
                        transformConstraintTimeline.frames[var1138 + 4] = var179;
                        get4 = var1122.get("curve");
                        if (get4 != null) {
                            if (get4.isString() && get4.asString() == "stepped") {
                                transformConstraintTimeline.curves[var1121 * 19] = 1.0;
                            } else {
                                if (get4.isArray()) {
                                    var29 = 0;
                                    var130 = get4.getFloat(var29);
                                    var29 = 1;
                                    var171 = get4.getFloat(var29);
                                    var29 = 2;
                                    var175 = get4.getFloat(var29);
                                    var29 = 3;
                                    transformConstraintTimeline.setCurve(var1121, var130, var171, var175, get4.getFloat(var29));
                                } else {
                                    var130 = get4.asFloat();
                                    var171 = cast 0;
                                    var171 = var1122.getFloat("c2", var171);
                                    var177 = cast 1;
                                    var177 = var1122.getFloat("c3", var177);
                                    var182 = cast 1;
                                    var182 = var1122.getFloat("c4", var182);
                                    transformConstraintTimeline.setCurve(var1121, var130, var171, var177, var182);
                                }
                            }
                        }
                        var1121++;
                        next13 = var1122.get_next();
                        var1122 = next13;
                        continue;
                    }
                    var675.push(cast transformConstraintTimeline);
                    curves7 = transformConstraintTimeline.curves;
                    var94 = transformConstraintTimeline.curves.length;
                    var130 = var94;
                    var130 /= 19.0;
                    var130 += 1.0;
                    var94 = Std.int(var130);
                    var94 -= 1;
                    var94 *= 5;
                    var181 = transformConstraintTimeline.frames[var94];
                    var175 = Math.max(var677, var181);
                    var677 = var175;
                    next14 = var1114.get_next();
                    var1114 = next14;
                    continue;
                }
                var var1208: CrashlinkStructs.Rec14778 = var670.getChild("paths");
                while (var1208 != null) {
                    name14 = var1208.get_name();
                    findPathConstraint2 = animData.findPathConstraint(name14);
                    if (findPathConstraint2 == null) {
                        throw new spine.support.utils.SerializationException("Path constraint not found: " + var1208.get_name(), null);
                    }
                    animDataPathConstraints2 = cast animData.pathConstraints;
                    indexOf4 = animData.pathConstraints.indexOf(findPathConstraint2, null);
                    var1218 = var1208.get_child();
                    while (var1218 != null) {
                        name15 = var1218.get_name();
                        if (name15 != "position" && name15 != "spacing") {
                            if (name15 == "mix") {
                                var94 = var1218.get_size();
                                pathConstraintMixTimeline = new spine.Animation.PathConstraintMixTimeline(var94);
                                pathConstraintMixTimeline.pathConstraintIndex = indexOf4;
                                var94 = 0;
                                var1281 = var1218.get_child();
                                while (var1281 != null) {
                                    var130 = var1281.getFloat("time");
                                    var175 = cast 1;
                                    var175 = var1281.getFloat("rotateMix", var175);
                                    var187 = cast 1;
                                    var187 = var1281.getFloat("translateMix", var187);
                                    var1290 = var94 * 3;
                                    frames28 = pathConstraintMixTimeline.frames;
                                    pathConstraintMixTimeline.frames[var1290] = var130;
                                    pathConstraintMixTimeline.frames[var1290 + 1] = var175;
                                    pathConstraintMixTimeline.frames[var1290 + 2] = var187;
                                    get12 = var1281.get("curve");
                                    if (get12 != null) {
                                        if (get12.isString() && get12.asString() == "stepped") {
                                            pathConstraintMixTimeline.curves[var94 * 19] = 1.0;
                                        } else {
                                            if (get12.isArray()) {
                                                var29 = 0;
                                                var130 = get12.getFloat(var29);
                                                var29 = 1;
                                                var185 = get12.getFloat(var29);
                                                var29 = 2;
                                                var194 = get12.getFloat(var29);
                                                var29 = 3;
                                                pathConstraintMixTimeline.setCurve(var94, var130, var185, var194, get12.getFloat(var29));
                                            } else {
                                                var130 = get12.asFloat();
                                                var185 = cast 0;
                                                var185 = var1281.getFloat("c2", var185);
                                                var195 = cast 1;
                                                var195 = var1281.getFloat("c3", var195);
                                                var197 = cast 1;
                                                var197 = var1281.getFloat("c4", var197);
                                                pathConstraintMixTimeline.setCurve(var94, var130, var185, var195, var197);
                                            }
                                        }
                                    }
                                    var94++;
                                    next16 = var1281.get_next();
                                    var1281 = next16;
                                    continue;
                                }
                                var675.push(cast pathConstraintMixTimeline);
                                curves9 = pathConstraintMixTimeline.curves;
                                var130 = pathConstraintMixTimeline.curves.length;
                                var130 /= 19.0;
                                var130 += 1.0;
                                var677 = Math.max(var677, pathConstraintMixTimeline.frames[(Std.int(var130) - 1) * 3]);
                            }
                        } else {
                            var130 = 1.0;
                            if (name15 == "spacing") {
                                var94 = var1218.get_size();
                                pathConstraintSpacingTimeline = new spine.Animation.PathConstraintSpacingTimeline(var94);
                                var1223 = pathConstraintSpacingTimeline;
                                if (findPathConstraint2.spacingMode == 0 || findPathConstraint2.spacingMode == 1) {
                                    var130 = scale3;
                                }
                            } else {
                                var94 = var1218.get_size();
                                pathConstraintPositionTimeline = new spine.Animation.PathConstraintPositionTimeline(var94);
                                var1223 = pathConstraintPositionTimeline;
                                if (findPathConstraint2.positionMode == 0) {
                                    var130 = scale3;
                                }
                            }
                            var1223.pathConstraintIndex = indexOf4;
                            var94 = 0;
                            var183 = var1218.get_child();
                            while (var183 != null) {
                                var175 = var183.getFloat("time");
                                var181 = cast 0;
                                var181 = var183.getFloat(name15, var181);
                                var181 *= var130;
                                var1231 = var94 * 2;
                                frames27 = var1223.frames;
                                var1223.frames[var1231] = var175;
                                var1223.frames[var1231 + 1] = var181;
                                get5 = var183.get("curve");
                                if (get5 != null) {
                                    if (get5.isString() && get5.asString() == "stepped") {
                                        var1223.curves[var94 * 19] = 1.0;
                                    } else {
                                        if (get5.isArray()) {
                                            var29 = 0;
                                            var175 = get5.getFloat(var29);
                                            var29 = 1;
                                            var184 = get5.getFloat(var29);
                                            var29 = 2;
                                            var185 = get5.getFloat(var29);
                                            var29 = 3;
                                            var1223.setCurve(var94, var175, var184, var185, get5.getFloat(var29));
                                        } else {
                                            var175 = get5.asFloat();
                                            var184 = cast 0;
                                            var184 = var183.getFloat("c2", var184);
                                            var186 = cast 1;
                                            var186 = var183.getFloat("c3", var186);
                                            var188 = cast 1;
                                            var188 = var183.getFloat("c4", var188);
                                            var1223.setCurve(var94, var175, var184, var186, var188);
                                        }
                                    }
                                }
                                var94++;
                                next15 = var183.get_next();
                                var183 = next15;
                                continue;
                            }
                            var675.push(cast var1223);
                            curves8 = var1223.curves;
                            var175 = var1223.curves.length;
                            var175 /= 19.0;
                            var175 += 1.0;
                            var677 = Math.max(var677, var1223.frames[(Std.int(var175) - 1) * 2]);
                        }
                        next17 = var1218.get_next();
                        var1218 = next17;
                        continue;
                    }
                    next18 = var1208.get_next();
                    var1208 = next18;
                    continue;
                }
                var var1347: CrashlinkStructs.Rec14778 = var670.getChild("deform");
                while (var1347 != null) {
                    name16 = var1347.get_name();
                    findSkin2 = animData.findSkin(name16);
                    if (findSkin2 == null) {
                        throw new spine.support.utils.SerializationException("Skin not found: " + var1347.get_name(), null);
                    }
                    var1354 = var1347.get_child();
                    while (var1354 != null) {
                        name17 = var1354.get_name();
                        findSlot5 = animData.findSlot(name17);
                        if (findSlot5 == null) {
                            throw new spine.support.utils.SerializationException("Slot not found: " + var1354.get_name(), null);
                        }
                        var1361 = var1354.get_child();
                        while (var1361 != null) {
                            index9 = findSlot5.index;
                            name18 = var1361.get_name();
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
                                for (var1373 in 0...var111) {
                                    charCodeAt3 = name18.charCodeAt(var1373);
                                    var1376 = (var94 << 5) - var94;
                                    var94 = var1376 + cast(charCodeAt3, Int);
                                    continue;
                                }
                            }
                            var130 = 31 * (31 + var94) + index9;
                            lookup4.hashCode = Std.int(var130);
                            lookup5 = findSkin2.lookup;
                            var94 = lookup5.hashCode;
                            var29 = findSkin2.attachments.get(var94);
                            var1385 = var29;
                            var1386 = null;
                            if (var1385 != null) {
                                length4 = var1385.length;
                                for (var1388 in 0...length4) {
                                    var1390 = var1385[var1388];
                                    var29 = var1390.key;
                                    var1392 = var29;
                                    if (lookup5 == null) {
                                        var205 = false;
                                    } else {
                                        var1393 = lookup5;
                                        if (var1392.slotIndex != var1393.slotIndex) {
                                            var205 = false;
                                        } else {
                                            var205 = var1392.name == var1393.name;
                                        }
                                    }
                                    if (var205) {
                                        value3 = var1390.value;
                                        var1386 = var1390.value;
                                        break;
                                    }
                                }
                            }
                            var206 = (cast var1386 : spine.attachments.VertexAttachment);
                            if (var206 == null) {
                                throw new spine.support.utils.SerializationException("Deform attachment not found: " + var1361.get_name(), null);
                            }
                            bones6 = var206.bones;
                            var1404 = var206.bones != null;
                            vertices3 = var206.vertices;
                            if (var1404) {
                                var94 = vertices3.length;
                                var130 = var94;
                                var130 /= 3.0;
                                var130 *= 2.0;
                                var94 = Std.int(var130);
                            } else {
                                var94 = vertices3.length;
                            }
                            size9 = var1361.get_size();
                            deformTimeline = new spine.Animation.DeformTimeline(size9);
                            index10 = findSlot5.index;
                            deformTimeline.slotIndex = findSlot5.index;
                            deformTimeline.attachment = var206;
                            var1410 = 0;
                            var193 = var1361.get_child();
                            while (var193 != null) {
                                get6 = var193.get("vertices");
                                if (get6 == null) {
                                    if (var1404) {
                                        var1413 = var94;
                                        var1415 = ([] : std.Array<Float>);
                                        if (var94 > 0) {
                                            var111 = var1415.length;
                                            if (var1413 < var111) {
                                                (cast var1415.splice(var1413, var1413 - var111) : std.Array<Float>);
                                            } else {
                                                if (var111 < var1413) {
                                                    while (var111 < var1413) {
                                                        var1415.push(0.0);
                                                        var111++;
                                                        continue;
                                                    }
                                                }
                                            }
                                        }
                                        var1421 = var1415;
                                    } else {
                                        var1421 = vertices3;
                                    }
                                } else {
                                    var1422 = var94;
                                    var1424 = ([] : std.Array<Float>);
                                    if (var94 > 0) {
                                        var111 = var1424.length;
                                        if (var1422 < var111) {
                                            (cast var1424.splice(var1422, var1422 - var111) : std.Array<Float>);
                                        } else {
                                            if (var111 < var1422) {
                                                while (var111 < var1422) {
                                                    var1424.push(0.0);
                                                    var111++;
                                                    continue;
                                                }
                                            }
                                        }
                                    }
                                    var1421 = var1424;
                                    var111 = var193.getInt("offset", 0);
                                    asFloatArray2 = get6.asFloatArray();
                                    var212 = cast asFloatArray2;
                                    var213 = cast var1424;
                                    size = get6.get_size();
                                    spine.support.utils.Array.Array.copy(var212, 0, var213, var111, size);
                                    if (scale3 != 1.0) {
                                        var1435 = var111;
                                        size10 = get6.get_size();
                                        var1437 = var111 + size10;
                                        while (var1435 < var1437) {
                                            var130 = var1424[var1435];
                                            var130 = var1424[var1435] * scale3;
                                            var1424[var1435] = var130;
                                            var1435++;
                                            continue;
                                        }
                                    }
                                    if (!var1404) {
                                        var1441 = 0;
                                        while (var1441 < var94) {
                                            var130 = var1424[var1441];
                                            var194 = vertices3[var1441];
                                            var130 += var194;
                                            var1424[var1441] = var130;
                                            var1441++;
                                            continue;
                                        }
                                    }
                                }
                                var130 = var193.getFloat("time");
                                frames29 = deformTimeline.frames;
                                deformTimeline.frames[var1410] = var130;
                                frameVertices2 = deformTimeline.frameVertices;
                                deformTimeline.frameVertices[var1410] = var1421;
                                get7 = var193.get("curve");
                                if (get7 != null) {
                                    if (get7.isString() && get7.asString() == "stepped") {
                                        deformTimeline.curves[var1410 * 19] = 1.0;
                                    } else {
                                        if (get7.isArray()) {
                                            var29 = 0;
                                            var130 = get7.getFloat(var29);
                                            var29 = 1;
                                            var194 = get7.getFloat(var29);
                                            var29 = 2;
                                            float2 = get7.getFloat(var29);
                                            var29 = 3;
                                            deformTimeline.setCurve(var1410, var130, var194, float2, get7.getFloat(var29));
                                        } else {
                                            var130 = get7.asFloat();
                                            var194 = cast 0;
                                            var194 = var193.getFloat("c2", var194);
                                            var198 = cast 1;
                                            var198 = var193.getFloat("c3", var198);
                                            var201 = cast 1;
                                            var201 = var193.getFloat("c4", var201);
                                            deformTimeline.setCurve(var1410, var130, var194, var198, var201);
                                        }
                                    }
                                }
                                var1410++;
                                next19 = var193.get_next();
                                var193 = next19;
                                continue;
                            }
                            var675.push(cast deformTimeline);
                            curves10 = deformTimeline.curves;
                            var130 = deformTimeline.curves.length;
                            var130 /= 19.0;
                            var130 += 1.0;
                            max2 = Math.max(var677, deformTimeline.frames[Std.int(var130) - 1]);
                            var677 = max2;
                            next20 = var1361.get_next();
                            var1361 = next20;
                            continue;
                        }
                        next21 = var1354.get_next();
                        var1354 = next21;
                        continue;
                    }
                    next22 = var1347.get_next();
                    var1347 = next22;
                    continue;
                }
                var var1507: CrashlinkStructs.Rec14778 = var670.get("drawOrder");
                if (var1507 == null) {
                    var1507 = var670.get("draworder");
                }
                if (var1507 != null) {
                    size11 = var1507.get_size();
                    drawOrderTimeline = new spine.Animation.DrawOrderTimeline(size11);
                    animDataSlots3 = cast animData.slots;
                    slotsLength = animData.slots.length;
                    var94 = 0;
                    var1513 = var1507.get_child();
                    while (var1513 != null) {
                        var1514 = null;
                        get13 = var1513.get("offsets");
                        if (get13 != null) {
                            var1517 = slotsLength;
                            var1522 = ([] : std.Array<Int>);
                            if (slotsLength != 0) {
                                var1524 = var1522.length;
                                if (var1517 < var1524) {
                                    (cast var1522.splice(var1517, var1517 - var1524) : std.Array<Int>);
                                } else {
                                    if (var1524 < var1517) {
                                        while (var1524 < var1517) {
                                            var1522.push(0);
                                            var1524++;
                                            continue;
                                        }
                                    }
                                }
                            }
                            var1514 = var1522;
                            var1530 = slotsLength - 1;
                            while (var1530 >= 0) {
                                var1522[var1530] = -1;
                                var1530--;
                                continue;
                            }
                            size12 = get13.get_size();
                            var130 = slotsLength - size12;
                            var1539 = Std.int(var130);
                            var1544 = ([] : std.Array<Int>);
                            if (var130 != 0.0) {
                                var1546 = var1544.length;
                                if (var1539 < var1546) {
                                    (cast var1544.splice(var1539, var1539 - var1546) : std.Array<Int>);
                                } else {
                                    if (var1546 < var1539) {
                                        while (var1546 < var1539) {
                                            var1544.push(0);
                                            var1546++;
                                            continue;
                                        }
                                    }
                                }
                            }
                            var1552 = 0;
                            var1553 = 0;
                            var1554 = get13.get_child();
                            while (var1554 != null) {
                                string26 = var1554.getString("slot", null);
                                findSlot6 = animData.findSlot(string26);
                                if (findSlot6 == null) {
                                    throw new spine.support.utils.SerializationException("Slot not found: " + var1554.getString("slot", null), null);
                                }
                                while (true) {
                                    if (var1552 == findSlot6.index) {
                                        break;
                                    }
                                    var1566 = var1553;
                                    var1553++;
                                    var1567 = var1552;
                                    var1552++;
                                    var1544[var1566] = var1567;
                                    continue;
                                }
                                var1572 = var1552;
                                var1552++;
                                int3 = var1554.getInt("offset");
                                var1522[var1572 + int3] = var1552 - 1;
                                next23 = var1554.get_next();
                                var1554 = next23;
                                continue;
                            }
                            while (var1552 < slotsLength) {
                                var1584 = var1553;
                                var1553++;
                                var1585 = var1552;
                                var1552++;
                                var1544[var1584] = var1585;
                                continue;
                            }
                            var1591 = slotsLength - 1;
                            while (var1591 >= 0) {
                                if (var1522[var1591] == -1) {
                                    var1553--;
                                    var1522[var1591] = var1544[var1553];
                                }
                                var1591--;
                                continue;
                            }
                        }
                        var1607 = var94;
                        var94++;
                        var130 = var1513.getFloat("time");
                        frames30 = drawOrderTimeline.frames;
                        drawOrderTimeline.frames[var1607] = var130;
                        drawOrders2 = drawOrderTimeline.drawOrders;
                        drawOrderTimeline.drawOrders[var1607] = var1514;
                        next24 = var1513.get_next();
                        var1513 = next24;
                        continue;
                    }
                    var675.push(cast drawOrderTimeline);
                    frames31 = drawOrderTimeline.frames;
                    var677 = Math.max(var677, drawOrderTimeline.frames[drawOrderTimeline.frames.length - 1]);
                }
                var get14: CrashlinkStructs.Rec14778 = var670.get("events");
                if (get14 != null) {
                    size13 = get14.get_size();
                    eventTimeline = new spine.Animation.EventTimeline(size13);
                    var1633 = 0;
                    var1634 = get14.get_child();
                    while (var1634 != null) {
                        string27 = var1634.getString("name", null);
                        findEvent2 = animData.findEvent(string27);
                        if (findEvent2 == null) {
                            throw new spine.support.utils.SerializationException("Event not found: " + var1634.getString("name", null), null);
                        }
                        var130 = var1634.getFloat("time");
                        event2 = new spine.Event(var130, findEvent2);
                        var94 = findEvent2.intValue;
                        var94 = var1634.getInt("int", findEvent2.intValue);
                        event2.intValue = var94;
                        var130 = findEvent2.floatValue;
                        var130 = var1634.getFloat("float", findEvent2.floatValue);
                        event2.floatValue = var130;
                        stringValue2 = findEvent2.stringValue;
                        string28 = var1634.getString("string", findEvent2.stringValue);
                        event2.stringValue = string28;
                        var1654 = var1633;
                        var1633++;
                        frames32 = eventTimeline.frames;
                        time2 = event2.time;
                        frames32[var1654] = event2.time;
                        events2 = eventTimeline.events;
                        eventTimeline.events[var1654] = event2;
                        next25 = var1634.get_next();
                        var1634 = next25;
                        continue;
                    }
                    var675.push(cast eventTimeline);
                    frames33 = eventTimeline.frames;
                    var677 = Math.max(var677, eventTimeline.frames[eventTimeline.frames.length - 1]);
                }
                animData.animations.push(new spine.Animation(name7, var675, var677));
            } catch (var29:Dynamic) {
                throw new spine.support.utils.SerializationException("Error reading animation: " + var670.get_name(), var29);
            }
            var670 = var670.get_next();
        }
        this.anim = new spine.SpineAnimation(animData, null, magmaBall.spr);
        this.anim.state.listeners.push(this);
        var animState: spine.AnimationState = this.anim.state;
        var findAnimation2: spine.Animation = animState.data.skeletonData.findAnimation("idle");
        if (findAnimation2 == null) {
            throw new spine.support.error.IllegalArgumentException("Animation not found: " + "idle");
        }
        if (findAnimation2 == null) {
            throw new spine.support.error.IllegalArgumentException("animation cannot be null.");
        }
        var var1698: Bool = true;
        if (animState.tracks.length > 0) {
            var233 = animState.tracks[0];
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
            var233 = null;
        }
        if (var233 != null) {
            if (var233.nextTrackLast == -1.0) {
                animState.tracks[0] = var233.mixingFrom;
                queue2 = animState.queue;
                queue2.objects.push(1);
                queue2.objects.push(var233);
                queue3 = animState.queue;
                queue3.objects.push(2);
                queue3.objects.push(var233);
                queue3.AnimationState_this.animationsChanged = true;
                var1735 = var233.next;
                while (var1735 != null) {
                    queue4 = animState.queue;
                    var29 = 3;
                    queue4.objects.push(var29);
                    objects2 = queue4.objects;
                    queue4.objects.push(var1735);
                    var1735 = var1735.next;
                }
                var233.next = null;
                var233 = var233.mixingFrom;
                var1698 = false;
            } else {
                var1744 = var233.next;
                while (var1744 != null) {
                    queue5 = animState.queue;
                    var29 = 3;
                    queue5.objects.push(var29);
                    objects3 = queue5.objects;
                    queue5.objects.push(var1744);
                    var1744 = var1744.next;
                }
                var233.next = null;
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
        if (var233 == null) {
            var1774 = 0.0;
        } else {
            var data2: spine.AnimationStateData = animState.data;
            var animation2: spine.Animation = var233.animation;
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
            var var1786: Float = defaultMix2;
            if (get15 != null) {
                length6 = get15.length;
                for (var1789 in 0...length6) {
                    var240 = get15[var1789];
                    var29 = var240.key;
                    var239 = var29;
                    if (var239.equals(tempAnimationStateDataKey2)) {
                        var29 = var240.value;
                        var1786 = cast(var29, Float);
                        break;
                    }
                }
            }
            var1774 = var1786;
        }
        obtain2.mixDuration = var1774;
        if (animState.tracks.length > 0) {
            var241 = animState.tracks[0];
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
            var241 = null;
        }
        animState.tracks[0] = obtain2;
        if (var241 != null) {
            if (var1698) {
                queue6 = animState.queue;
                queue6.objects.push(1);
                queue6.objects.push(var241);
            }
            obtain2.mixingFrom = var241;
            obtain2.mixTime = 0.0;
            if (var241.mixingFrom != null && var241.mixDuration > 0.0) {
                obtain2.interruptAlpha *= Std.int(Math.min(1.0, Std.int(var241.mixTime / var241.mixDuration)));
            }
            var timelinesRotation2: std.Array<Float> = var241.timelinesRotation;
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
            var var1854: Int = 0;
            while (var1854 < objects4.length) {
                var29 = objects4[var1854];
                var1856 = cast(var29, Int);
                var29 = objects4[var1854 + 1];
                var1859 = var29;
                if (true) {
                    switch (var1856) {
                        case 0:
                            if (var1859.listener != null) {
                                var1859.listener.start(var1859);
                            }
                            var1863 = 0;
                            while (var1863 < listeners2.length) {
                                listeners2[var1863].start(var1859);
                                var1863++;
                            }
                        case 1:
                            if (var1859.listener != null) {
                                var1859.listener.interrupt(var1859);
                            }
                            var1871 = 0;
                            while (var1871 < listeners2.length) {
                                listeners2[var1871].interrupt(var1859);
                                var1871++;
                            }
                        case 2:
                            if (var1859.listener != null) {
                                var1859.listener.end(var1859);
                            }
                            var1879 = 0;
                            while (var1879 < listeners2.length) {
                                listeners2[var1879].end(var1859);
                                var1879++;
                            }
                            if (var1859.listener != null) {
                                var1859.listener.dispose(var1859);
                            }
                            var1886 = 0;
                            while (var1886 < listeners2.length) {
                                listeners2[var1886].dispose(var1859);
                                var1886++;
                            }
                            var1891 = queue8.AnimationState_this;
                            queue8.AnimationState_this.trackEntryPool.free(var1859);
                        case 3:
                            if (var1859.listener != null) {
                                var1859.listener.dispose(var1859);
                            }
                            var1896 = 0;
                            while (var1896 < listeners2.length) {
                                listeners2[var1896].dispose(var1859);
                                var1896++;
                            }
                            var1901 = queue8.AnimationState_this;
                            queue8.AnimationState_this.trackEntryPool.free(var1859);
                        case 4:
                            if (var1859.listener != null) {
                                var1859.listener.complete(var1859);
                            }
                            var1906 = 0;
                            while (var1906 < listeners2.length) {
                                listeners2[var1906].complete(var1859);
                                var1906++;
                            }
                        case 5:
                            var1912 = var1854;
                            var1854++;
                            var29 = objects4[var1912 + 2];
                            var1915 = var29;
                            if (var1859.listener != null) {
                                var1859.listener.event(var1859, var1915);
                            }
                            var1918 = 0;
                            while (var1918 < listeners2.length) {
                                listeners2[var1918].event(var1859, var1915);
                                var1918++;
                            }
                    }
                }
                var1854 += 2;
            }
            var objects5: std.Array<Dynamic> = queue8.objects;
            objects5.splice(0, objects5.length);
            queue8.drainDisabled = false;
        }
        this.anim.set_visible(true);
        var anim2: spine.SpineAnimation = this.anim;
        anim2.posChanged = true;
        anim2.x = rx;
        var anim3: spine.SpineAnimation = this.anim;
        anim3.posChanged = true;
        anim3.y = ry;
    }

    public function update(): Void {
        this.anim.advanceTime(this.magmaBall._level.tmod / 60.0);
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
    }

    public function getCLID(): Int {
        return en.mob.boss.dooku.DookuMagmaBallSpr.__clid;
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
        __ctx.addKnownRef(this.magmaBall);
    }

    public function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = new hxbit.Schema();
        schema.fieldsNames.push("rx");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("ry");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("magmaBall");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PSerializable("en.mob.boss.dooku.DookuMagmaBall"));
        schema.isFinal = hxbit.Serializer.isClassFinal(en.mob.boss.dooku.DookuMagmaBallSpr.__clid);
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
        this.magmaBall = (cast __ctx.getRef(en.mob.boss.dooku.DookuMagmaBall, en.mob.boss.dooku.DookuMagmaBall.__clid) : en.mob.boss.dooku.DookuMagmaBall);
    }
}
