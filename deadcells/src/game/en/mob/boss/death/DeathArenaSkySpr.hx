// This file has been completely decompiled.
package en.mob.boss.death;
class DeathArenaSkySpr implements hxbit.Serializable implements spine.AnimationStateListener {
    public static var __clid: Int = hxbit.Serializer.registerClass(en.mob.boss.death.DeathArenaSkySpr);

    public var parallax: Parallax;
    public var offsetX: Float;
    public var offsetY: Float;
    public var anim: spine.SpineAnimation;
    public var __uid: Int;

    public function new(parallax_: Parallax, inf: { var blendMode: Int; @:optional var color: Null<Int>; @:optional var fill: { @:optional var densityX: Null<Float>; @:optional var densityY: Null<Float>; @:optional var fromX: Null<Float>; @:optional var fromY: Null<Float>; var hfill: Int; @:optional var maxSpaceX: Null<Int>; @:optional var maxSpaceY: Null<Int>; @:optional var minSpaceX: Null<Int>; @:optional var minSpaceY: Null<Int>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var randomAdditionalTile: String; @:optional var scrollX: Null<Float>; @:optional var scrollY: Null<Float>; @:optional var toX: Null<Float>; @:optional var toY: Null<Float>; var vfill: Int; }; @:optional var innerGlow: Null<Int>; var isCloud: Bool; @:optional var layer: String; @:optional var name: String; @:optional var outerGlow: Null<Int>; var pivotX: Float; var pivotY: Float; @:optional var position: { var levelX: Float; var levelY: Float; @:optional var offsetX: Null<Int>; @:optional var offsetY: Null<Int>; }; @:optional var props: { @:optional var aboveSurface: Null<Bool>; @:optional var alpha: Null<Float>; @:optional var angle: Null<Float>; @:optional var count: Null<Int>; @:optional var customCentered: Null<Bool>; @:optional var customDepth: Null<Int>; @:optional var disableInZDoor: Null<Bool>; @:optional var duration: Null<Float>; @:optional var flipX: Null<Bool>; @:optional var flipY: Null<Bool>; @:optional var midDensity: Null<Float>; @:optional var normalMap: Null<Bool>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Dynamic; @:optional var rotation: Null<Float>; @:optional var scrollY: Null<Float>; @:optional var topDensity: Null<Float>; @:optional var vFillAngle: Null<Float>; }; var reflected: Bool; @:optional var scaling: { @:optional var scaleX: Null<Float>; @:optional var scaleY: Null<Float>; var type: Int; }; var scatter: Bool; var scrollX: Float; var scrollY: Float; @:optional var tileName: String; var visible: Bool; }) {
        var var60: Float;
        var var91: Int;
        var var96: Float;
        var var97: Float;
        var skin2: spine.Skin;
        var index3: Int = 0;
        var name5: String = null;
        var keyPool2: spine.support.utils.Pool = cast null;
        var var30: Dynamic = null;
        var var106: spine.Skin.Key = cast null;
        var var531: Int = 0;
        var var95: Int = 0;
        var charCodeAt2: Null<Int> = null;
        var var534: Int = 0;
        var var112: Int = 0;
        var var113: Float = 0.0;
        var var560: spine.Skin;
        var var122: spine.support.utils.AttachmentMap.Entry<spine.Skin.Key, spine.attachments.Attachment>;
        var var107: spine.Skin.Key;
        var var125: Bool;
        var var123: spine.Skin.Key;
        var value2: Dynamic;
        var mesh3: spine.attachments.MeshAttachment;
        var var607: Float;
        var var131: Float = 0.0;
        var var608: Float;
        var var133: Float = 0.0;
        var var124: Bool = false;
        var var134: Float = 0.0;
        var name8: String = null;
        var findSlot4: spine.SlotData = cast null;
        var var103: CrashlinkStructs.Rec14778 = cast null;
        var name9: String = null;
        var size2: Int = 0;
        var attachmentTimeline: spine.Animation.AttachmentTimeline = cast null;
        var index4: Int = 0;
        var var695: Int = 0;
        var var145: CrashlinkStructs.Rec14778 = cast null;
        var string22: String = null;
        var frames2: std.Array<Float> = null;
        var attachmentNames2: std.Array<Dynamic> = null;
        var next2: CrashlinkStructs.Rec14778 = cast null;
        var frames3: std.Array<Float> = null;
        var size3: Int = 0;
        var colorTimeline: spine.Animation.ColorTimeline = cast null;
        var index5: Int = 0;
        var var718: Int = 0;
        var var719: CrashlinkStructs.Rec14778 = cast null;
        var string23: String = null;
        var valueOf4: spine.support.graphics.Color = cast null;
        var var727: Int = 0;
        var frames4: std.Array<Float> = null;
        var frames5: std.Array<Float> = null;
        var frames6: std.Array<Float> = null;
        var frames7: std.Array<Float> = null;
        var frames8: std.Array<Float> = null;
        var get8: CrashlinkStructs.Rec14778 = cast null;
        var var137: Float = 0.0;
        var var151: Float = 0.0;
        var next3: CrashlinkStructs.Rec14778 = cast null;
        var curves2: std.Array<Float> = null;
        var size4: Int = 0;
        var twoColorTimeline: spine.Animation.TwoColorTimeline = cast null;
        var index6: Int = 0;
        var var797: Int = 0;
        var var798: CrashlinkStructs.Rec14778 = cast null;
        var string24: String = null;
        var valueOf5: spine.support.graphics.Color = cast null;
        var string25: String = null;
        var valueOf6: spine.support.graphics.Color = cast null;
        var var810: Int = 0;
        var frames9: std.Array<Float> = null;
        var frames10: std.Array<Float> = null;
        var frames11: std.Array<Float> = null;
        var frames12: std.Array<Float> = null;
        var frames13: std.Array<Float> = null;
        var frames14: std.Array<Float> = null;
        var frames15: std.Array<Float> = null;
        var frames16: std.Array<Float> = null;
        var get9: CrashlinkStructs.Rec14778 = cast null;
        var var150: Float = 0.0;
        var var152: Float = 0.0;
        var var154: Float = 0.0;
        var next4: CrashlinkStructs.Rec14778 = cast null;
        var curves3: std.Array<Float> = null;
        var next5: CrashlinkStructs.Rec14778 = cast null;
        var next6: CrashlinkStructs.Rec14778 = cast null;
        var name10: String = null;
        var findBone9: spine.BoneData = cast null;
        var var916: CrashlinkStructs.Rec14778 = cast null;
        var name11: String = null;
        var size5: Int = 0;
        var rotateTimeline: spine.Animation.RotateTimeline = cast null;
        var index7: Int = 0;
        var var921: Int = 0;
        var var922: CrashlinkStructs.Rec14778 = cast null;
        var var928: Int = 0;
        var frames17: std.Array<Float> = null;
        var frames18: std.Array<Float> = null;
        var get3: CrashlinkStructs.Rec14778 = cast null;
        var var153: Float = 0.0;
        var var155: Float = 0.0;
        var var158: Float = 0.0;
        var next7: CrashlinkStructs.Rec14778 = cast null;
        var curves4: std.Array<Float> = null;
        var var978: spine.Animation.TranslateTimeline = cast null;
        var size6: Int = 0;
        var translateTimeline: spine.Animation.TranslateTimeline = cast null;
        var index8: Int = 0;
        var var983: Int = 0;
        var var984: CrashlinkStructs.Rec14778 = cast null;
        var var159: Float = 0.0;
        var var164: Float = 0.0;
        var var992: Int = 0;
        var frames19: std.Array<Float> = null;
        var get10: CrashlinkStructs.Rec14778 = cast null;
        var var165: Float = 0.0;
        var var166: Float = 0.0;
        var var171: Float = 0.0;
        var var173: Float = 0.0;
        var next8: CrashlinkStructs.Rec14778 = cast null;
        var curves5: std.Array<Float> = null;
        var var156: Float = 0.0;
        var next9: CrashlinkStructs.Rec14778 = cast null;
        var next10: CrashlinkStructs.Rec14778 = cast null;
        var name12: String = null;
        var findIkConstraint2: spine.IkConstraintData = cast null;
        var size7: Int = 0;
        var ikConstraintTimeline: spine.Animation.IkConstraintTimeline = cast null;
        var animDataIkConstraints2: std.Array<spine.IkConstraintData> = null;
        var indexOf2: Int = 0;
        var var1063: Int = 0;
        var var1064: CrashlinkStructs.Rec14778 = cast null;
        var var1072: Int = 0;
        var var1073: Int = 0;
        var frames20: std.Array<Float> = null;
        var frames21: std.Array<Float> = null;
        var get11: CrashlinkStructs.Rec14778 = cast null;
        var var160: Float = 0.0;
        var var174: Float = 0.0;
        var next11: CrashlinkStructs.Rec14778 = cast null;
        var curves6: std.Array<Float> = null;
        var var172: Float = 0.0;
        var next12: CrashlinkStructs.Rec14778 = cast null;
        var name13: String = null;
        var findTransformConstraint2: spine.TransformConstraintData = cast null;
        var size8: Int = 0;
        var transformConstraintTimeline: spine.Animation.TransformConstraintTimeline = cast null;
        var animDataTransformConstraints2: std.Array<spine.TransformConstraintData> = null;
        var indexOf3: Int = 0;
        var var1126: Int = 0;
        var var1127: CrashlinkStructs.Rec14778 = cast null;
        var var175: Float = 0.0;
        var var177: Float = 0.0;
        var var180: Float = 0.0;
        var var1143: Int = 0;
        var frames22: std.Array<Float> = null;
        var frames23: std.Array<Float> = null;
        var frames24: std.Array<Float> = null;
        var frames25: std.Array<Float> = null;
        var frames26: std.Array<Float> = null;
        var get4: CrashlinkStructs.Rec14778 = cast null;
        var var176: Float = 0.0;
        var var178: Float = 0.0;
        var var183: Float = 0.0;
        var next13: CrashlinkStructs.Rec14778 = cast null;
        var curves7: std.Array<Float> = null;
        var var182: Float = 0.0;
        var next14: CrashlinkStructs.Rec14778 = cast null;
        var name14: String = null;
        var findPathConstraint2: spine.PathConstraintData = cast null;
        var animDataPathConstraints2: std.Array<spine.PathConstraintData> = null;
        var indexOf4: Int = 0;
        var var1223: CrashlinkStructs.Rec14778 = cast null;
        var name15: String = null;
        var pathConstraintMixTimeline: spine.Animation.PathConstraintMixTimeline = cast null;
        var var1286: CrashlinkStructs.Rec14778 = cast null;
        var var188: Float = 0.0;
        var var1295: Int = 0;
        var frames28: std.Array<Float> = null;
        var get12: CrashlinkStructs.Rec14778 = cast null;
        var var186: Float = 0.0;
        var var195: Float = 0.0;
        var var196: Float = 0.0;
        var var198: Float = 0.0;
        var next16: CrashlinkStructs.Rec14778 = cast null;
        var curves9: std.Array<Float> = null;
        var pathConstraintSpacingTimeline: spine.Animation.PathConstraintSpacingTimeline = cast null;
        var var1228: spine.Animation.PathConstraintPositionTimeline = cast null;
        var pathConstraintPositionTimeline: spine.Animation.PathConstraintPositionTimeline = cast null;
        var var184: CrashlinkStructs.Rec14778 = cast null;
        var var1236: Int = 0;
        var frames27: std.Array<Float> = null;
        var get5: CrashlinkStructs.Rec14778 = cast null;
        var var185: Float = 0.0;
        var var187: Float = 0.0;
        var var189: Float = 0.0;
        var next15: CrashlinkStructs.Rec14778 = cast null;
        var curves8: std.Array<Float> = null;
        var next17: CrashlinkStructs.Rec14778 = cast null;
        var next18: CrashlinkStructs.Rec14778 = cast null;
        var name16: String = null;
        var findSkin2: spine.Skin = cast null;
        var var1359: CrashlinkStructs.Rec14778 = cast null;
        var name17: String = null;
        var findSlot5: spine.SlotData = cast null;
        var var1366: CrashlinkStructs.Rec14778 = cast null;
        var index9: Int = 0;
        var name18: String = null;
        var lookup4: spine.Skin.Key = cast null;
        var charCodeAt3: Null<Int> = null;
        var var1381: Int = 0;
        var lookup5: spine.Skin.Key = cast null;
        var var1390: std.Array<spine.support.utils.AttachmentMap.Entry<spine.Skin.Key, spine.attachments.Attachment>> = null;
        var var1391: spine.attachments.Attachment = cast null;
        var length4: Int = 0;
        var var1395: spine.support.utils.AttachmentMap.Entry<spine.Skin.Key, spine.attachments.Attachment> = null;
        var var1397: spine.Skin.Key = cast null;
        var var206: Bool = false;
        var var1398: spine.Skin.Key = cast null;
        var value3: Dynamic = null;
        var var207: spine.attachments.VertexAttachment = cast null;
        var bones6: std.Array<Int> = null;
        var var1409: Bool = false;
        var vertices3: std.Array<Float> = null;
        var size9: Int = 0;
        var deformTimeline: spine.Animation.DeformTimeline = cast null;
        var index10: Int = 0;
        var var1415: Int = 0;
        var var194: CrashlinkStructs.Rec14778 = cast null;
        var get6: CrashlinkStructs.Rec14778 = cast null;
        var var1418: Int = 0;
        var var1420: std.Array<Float> = null;
        var var1426: std.Array<Float> = null;
        var var1427: Int = 0;
        var var1429: std.Array<Float> = null;
        var asFloatArray2: std.Array<Float> = null;
        var var213: std.Array<Float> = null;
        var var214: std.Array<Float> = null;
        var size: Int = 0;
        var var1440: Int = 0;
        var size10: Int = 0;
        var var1442: Int = 0;
        var var1446: Int = 0;
        var frames29: std.Array<Float> = null;
        var frameVertices2: std.Array<Dynamic> = null;
        var get7: CrashlinkStructs.Rec14778 = cast null;
        var float2: Float = 0.0;
        var var199: Float = 0.0;
        var var202: Float = 0.0;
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
        var var1518: CrashlinkStructs.Rec14778 = cast null;
        var var1519: std.Array<Int> = null;
        var get13: CrashlinkStructs.Rec14778 = cast null;
        var var1522: Int = 0;
        var var1527: std.Array<Int> = null;
        var var1529: Int = 0;
        var var1535: Int = 0;
        var size12: Int = 0;
        var var1544: Int = 0;
        var var1549: std.Array<Int> = null;
        var var1551: Int = 0;
        var var1557: Int = 0;
        var var1558: Int = 0;
        var var1559: CrashlinkStructs.Rec14778 = cast null;
        var string26: String = null;
        var findSlot6: spine.SlotData = cast null;
        var var1571: Int = 0;
        var var1572: Int = 0;
        var var1577: Int = 0;
        var int3: Int = 0;
        var next23: CrashlinkStructs.Rec14778 = cast null;
        var var1589: Int = 0;
        var var1590: Int = 0;
        var var1596: Int = 0;
        var var1612: Int = 0;
        var frames30: std.Array<Float> = null;
        var drawOrders2: std.Array<Dynamic> = null;
        var next24: CrashlinkStructs.Rec14778 = cast null;
        var frames31: std.Array<Float> = null;
        var size13: Int = 0;
        var eventTimeline: spine.Animation.EventTimeline = cast null;
        var var1638: Int = 0;
        var var1639: CrashlinkStructs.Rec14778 = cast null;
        var string27: String = null;
        var findEvent2: spine.EventData = cast null;
        var event2: spine.Event = cast null;
        var stringValue2: String = null;
        var string28: String = null;
        var var1659: Int = 0;
        var frames32: std.Array<Float> = null;
        var time2: Float = 0.0;
        var events2: std.Array<Dynamic> = null;
        var next25: CrashlinkStructs.Rec14778 = cast null;
        var frames33: std.Array<Float> = null;
        var var234: spine.AnimationState.TrackEntry;
        var queue2: spine.AnimationState.EventQueue;
        var queue3: spine.AnimationState.EventQueue;
        var var1740: spine.AnimationState.TrackEntry;
        var queue4: spine.AnimationState.EventQueue;
        var objects2: std.Array<Dynamic>;
        var var1749: spine.AnimationState.TrackEntry;
        var queue5: spine.AnimationState.EventQueue;
        var objects3: std.Array<Dynamic>;
        var var1779: Float;
        var length6: Int;
        var var241: spine.support.utils.AnimationStateMap.Entry_AnimationStateMap<spine.AnimationStateData.AnimationStateDataKey>;
        var var240: spine.AnimationStateData.AnimationStateDataKey;
        var var242: spine.AnimationState.TrackEntry;
        var queue6: spine.AnimationState.EventQueue;
        var var1861: Int;
        var var1864: spine.AnimationState.TrackEntry;
        var var1868: Int;
        var var1876: Int;
        var var1884: Int;
        var var1891: Int;
        var var1896: spine.AnimationState;
        var var1901: Int;
        var var1906: spine.AnimationState;
        var var1911: Int;
        var var1917: Int;
        var var1920: spine.Event;
        var var1923: Int;
        var var3: Int = hxbit.Serializer.SEQ << 24;
        var var5: Int = hxbit.Serializer.UID + 1;
        hxbit.Serializer.UID = var5;
        var3 = var3 | var5;
        this.__uid = var3;
        this.parallax = parallax_;
        var propsOffsetX: Null<Float> = inf.props.offsetX;
        this.offsetX = cast(propsOffsetX, Float);
        var propsOffsetY: Null<Float> = inf.props.offsetY;
        this.offsetY = cast(propsOffsetY, Float);
        var img: hxd.res.Image = (cast hxd.Res.get_loader().loadCache("anims/adeleArena/skeleton.png", hxd.res.Image) : hxd.res.Image);
        var satlas: hxd.res.Resource = hxd.Res.get_loader().loadCache("anims/adeleArena/skeleton.satlas", hxd.res.Resource);
        var animLoader: spine.HeapsTextureLoader = new spine.HeapsTextureLoader(null, img.toTile());
        var animAtlasData: String = satlas.entry.getText();
        var skeletonJson: spine.SkeletonJson = new spine.SkeletonJson(new spine.attachments.AtlasAttachmentLoader(new spine.support.graphics.TextureAtlas(animAtlasData, animLoader)));
        skeletonJson.scale = 1.0;
        var jsonFile: hxd.res.Resource = hxd.Res.get_loader().loadCache("anims/adeleArena/skeleton.json", hxd.res.Resource);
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
        var var36: CrashlinkStructs.Rec14778 = parse2.getChild("bones");
        while (var36 != null) {
            var var43: spine.BoneData = null;
            var string2: String = var36.getString("parent", null);
            if (string2 != null) {
                var findBone2: spine.BoneData = animData.findBone(string2);
                var43 = findBone2;
                if (findBone2 == null) {
                    throw new spine.support.utils.SerializationException("Parent bone not found: " + string2, null);
                }
            }
            var animDataBones: std.Array<spine.BoneData> = cast animData.bones;
            var3 = animData.bones.length;
            var string3: String = var36.getString("name", null);
            var boneData: spine.BoneData = new spine.BoneData(var3, string3, var43);
            var var48: Float = cast 0;
            var48 = var36.getFloat("length", var48);
            var48 *= scale2;
            boneData.length = var48;
            var var49: Float = cast 0;
            var49 = var36.getFloat("x", var49);
            var49 *= scale2;
            boneData.x = var49;
            var var50: Float = cast 0;
            var50 = var36.getFloat("y", var50);
            var50 *= scale2;
            boneData.y = var50;
            var var51: Float = cast 0;
            var51 = var36.getFloat("rotation", var51);
            boneData.rotation = var51;
            var var52: Float = cast 1;
            var52 = var36.getFloat("scaleX", var52);
            boneData.scaleX = var52;
            var var53: Float = cast 1;
            var53 = var36.getFloat("scaleY", var53);
            boneData.scaleY = var53;
            var var54: Float = cast 0;
            var54 = var36.getFloat("shearX", var54);
            boneData.shearX = var54;
            var var55: Float = cast 0;
            var55 = var36.getFloat("shearY", var55);
            boneData.shearY = var55;
            var string4: String = var36.getString("transform", "normal");
            var5 = switch (string4) {
                case "noRotationOrReflection": 2;
                case "noScale": 3;
                case "noScaleOrReflection": 4;
                case "normal": 0;
                case "onlyTranslation": 1;
                default: 0;
            }
            boneData.transformMode = var5;
            var string5: String = var36.getString("color", null);
            if (string5 != null) {
                var color2: spine.support.graphics.Color = boneData.color;
                var valueOf2: spine.support.graphics.Color = spine.support.graphics.Color.valueOf(string5);
                var60 = valueOf2.r;
                color2.r = var60;
                var60 = valueOf2.g;
                color2.g = var60;
                var60 = valueOf2.b;
                color2.b = var60;
                var60 = valueOf2.a;
                color2.a = var60;
            }
            var animDataBones2: std.Array<spine.BoneData> = cast animData.bones;
            var5 = animData.bones.push(boneData);
            var36 = var36.get_next();
        }
        var var314: CrashlinkStructs.Rec14778 = parse2.getChild("slots");
        while (var314 != null) {
            var string6: String = var314.getString("name", null);
            var string7: String = var314.getString("bone", null);
            var findBone3: spine.BoneData = animData.findBone(string7);
            if (findBone3 == null) {
                throw new spine.support.utils.SerializationException("Slot bone not found: " + string7, null);
            }
            var animDataSlots: std.Array<spine.SlotData> = cast animData.slots;
            var3 = animData.slots.length;
            var slotData: spine.SlotData = new spine.SlotData(var3, string6, findBone3);
            var string8: String = var314.getString("color", null);
            if (string8 != null) {
                var color3: spine.support.graphics.Color = slotData.color;
                var valueOf3: spine.support.graphics.Color = spine.support.graphics.Color.valueOf(string8);
                var60 = valueOf3.r;
                color3.r = var60;
                var60 = valueOf3.g;
                color3.g = var60;
                var60 = valueOf3.b;
                color3.b = var60;
                var60 = valueOf3.a;
                color3.a = var60;
            }
            var string9: String = var314.getString("dark", null);
            if (string9 != null) {
                slotData.darkColor = spine.support.graphics.Color.valueOf(string9);
            }
            var string10: String = var314.getString("attachment", null);
            slotData.attachmentName = string10;
            var string11: String = var314.getString("blend", "normal");
            var5 = switch (string11) {
                case "additive": 1;
                case "multiply": 2;
                case "normal": 0;
                case "screen": 3;
                default: 0;
            }
            slotData.blendMode = var5;
            var animDataSlots2: std.Array<spine.SlotData> = cast animData.slots;
            var5 = animData.slots.push(slotData);
            var314 = var314.get_next();
        }
        var var348: CrashlinkStructs.Rec14778 = parse2.getChild("ik");
        while (var348 != null) {
            var string12: String = var348.getString("name", null);
            var ikConstraintData: spine.IkConstraintData = new spine.IkConstraintData(string12);
            var3 = var348.getInt("order", 0);
            ikConstraintData.order = var3;
            var var66: CrashlinkStructs.Rec14778 = var348.getChild("bones");
            while (var66 != null) {
                var asString2: String = var66.asString();
                var findBone4: spine.BoneData = animData.findBone(asString2);
                if (findBone4 == null) {
                    throw new spine.support.utils.SerializationException("IK bone not found: " + asString2, null);
                }
                var bones3: std.Array<spine.BoneData> = cast ikConstraintData.bones;
                var5 = ikConstraintData.bones.push(findBone4);
                var66 = var66.get_next();
            }
            var string13: String = var348.getString("target", null);
            var findBone5: spine.BoneData = animData.findBone(string13);
            ikConstraintData.target = findBone5;
            if (ikConstraintData.target == null) {
                throw new spine.support.utils.SerializationException("IK target bone not found: " + string13, null);
            }
            var boolean: Bool = var348.getBoolean("bendPositive", true);
            var5 = (boolean ? 1 : -1);
            ikConstraintData.bendDirection = var5;
            var60 = cast 1;
            var60 = var348.getFloat("mix", var60);
            ikConstraintData.mix = var60;
            var animDataIkConstraints: std.Array<spine.IkConstraintData> = cast animData.ikConstraints;
            var5 = animData.ikConstraints.push(ikConstraintData);
            var348 = var348.get_next();
        }
        var var374: CrashlinkStructs.Rec14778 = parse2.getChild("transform");
        while (var374 != null) {
            var string14: String = var374.getString("name", null);
            var transformConstraintData: spine.TransformConstraintData = new spine.TransformConstraintData(string14);
            var5 = var374.getInt("order", 0);
            transformConstraintData.order = var5;
            var var381: CrashlinkStructs.Rec14778 = var374.getChild("bones");
            while (var381 != null) {
                var asString3: String = var381.asString();
                var findBone6: spine.BoneData = animData.findBone(asString3);
                if (findBone6 == null) {
                    throw new spine.support.utils.SerializationException("Transform constraint bone not found: " + asString3, null);
                }
                var bones4: std.Array<spine.BoneData> = cast transformConstraintData.bones;
                transformConstraintData.bones.push(findBone6);
                var381 = var381.get_next();
            }
            var string15: String = var374.getString("target", null);
            var findBone7: spine.BoneData = animData.findBone(string15);
            transformConstraintData.target = findBone7;
            if (transformConstraintData.target == null) {
                throw new spine.support.utils.SerializationException("Transform constraint target bone not found: " + string15, null);
            }
            var boolean2: Bool = var374.getBoolean("local", false);
            transformConstraintData.local = boolean2;
            var boolean3: Bool = var374.getBoolean("relative", false);
            transformConstraintData.relative = boolean3;
            var var77: Float = cast 0;
            var77 = var374.getFloat("rotation", var77);
            transformConstraintData.offsetRotation = var77;
            var var78: Float = cast 0;
            var78 = var374.getFloat("x", var78);
            var78 *= scale2;
            transformConstraintData.offsetX = var78;
            var var79: Float = cast 0;
            var79 = var374.getFloat("y", var79);
            var79 *= scale2;
            transformConstraintData.offsetY = var79;
            var var80: Float = cast 0;
            var80 = var374.getFloat("scaleX", var80);
            transformConstraintData.offsetScaleX = var80;
            var var81: Float = cast 0;
            var81 = var374.getFloat("scaleY", var81);
            transformConstraintData.offsetScaleY = var81;
            var var82: Float = cast 0;
            var82 = var374.getFloat("shearY", var82);
            transformConstraintData.offsetShearY = var82;
            var var83: Float = cast 1;
            var83 = var374.getFloat("rotateMix", var83);
            transformConstraintData.rotateMix = var83;
            var var84: Float = cast 1;
            var84 = var374.getFloat("translateMix", var84);
            transformConstraintData.translateMix = var84;
            var var85: Float = cast 1;
            var85 = var374.getFloat("scaleMix", var85);
            transformConstraintData.scaleMix = var85;
            var var86: Float = cast 1;
            var86 = var374.getFloat("shearMix", var86);
            transformConstraintData.shearMix = var86;
            var animDataTransformConstraints: std.Array<spine.TransformConstraintData> = cast animData.transformConstraints;
            animData.transformConstraints.push(transformConstraintData);
            var374 = var374.get_next();
        }
        var var423: CrashlinkStructs.Rec14778 = parse2.getChild("path");
        while (var423 != null) {
            var string16: String = var423.getString("name", null);
            var pathConstraintData: spine.PathConstraintData = new spine.PathConstraintData(string16);
            var int2: Int = var423.getInt("order", 0);
            pathConstraintData.order = int2;
            var var430: CrashlinkStructs.Rec14778 = var423.getChild("bones");
            while (var430 != null) {
                var asString4: String = var430.asString();
                var findBone8: spine.BoneData = animData.findBone(asString4);
                if (findBone8 == null) {
                    throw new spine.support.utils.SerializationException("Path bone not found: " + asString4, null);
                }
                var bones5: std.Array<spine.BoneData> = cast pathConstraintData.bones;
                pathConstraintData.bones.push(findBone8);
                var430 = var430.get_next();
            }
            var string17: String = var423.getString("target", null);
            var findSlot2: spine.SlotData = animData.findSlot(string17);
            pathConstraintData.target = findSlot2;
            if (pathConstraintData.target == null) {
                throw new spine.support.utils.SerializationException("Path target slot not found: " + string17, null);
            }
            var string18: String = var423.getString("positionMode", "percent");
            var var459: Int = switch (string18) {
                case "fixed": 0;
                case "percent": 1;
                default: 0;
            }
            pathConstraintData.positionMode = var459;
            var string19: String = var423.getString("spacingMode", "length");
            var91 = switch (string19) {
                case "fixed": 1;
                case "length": 0;
                case "percent": 2;
                default: 0;
            }
            pathConstraintData.spacingMode = var91;
            var string20: String = var423.getString("rotateMode", "tangent");
            var var489: Int = switch (string20) {
                case "chain": 1;
                case "chainScale": 2;
                case "tangent": 0;
                default: 0;
            }
            pathConstraintData.rotateMode = var489;
            var var93: Float = cast 0;
            var93 = var423.getFloat("rotation", var93);
            pathConstraintData.offsetRotation = var93;
            var var94: Float = cast 0;
            var94 = var423.getFloat("position", var94);
            pathConstraintData.position = var94;
            if (pathConstraintData.positionMode == 0) {
                var96 = pathConstraintData.position;
                pathConstraintData.position *= scale2;
            }
            var96 = cast 0;
            var96 = var423.getFloat("spacing", var96);
            pathConstraintData.spacing = var96;
            if (pathConstraintData.spacingMode == 0 || pathConstraintData.spacingMode == 1) {
                var97 = pathConstraintData.spacing;
                pathConstraintData.spacing *= scale2;
            }
            var97 = cast 1;
            var97 = var423.getFloat("rotateMix", var97);
            pathConstraintData.rotateMix = var97;
            var var98: Float = cast 1;
            var98 = var423.getFloat("translateMix", var98);
            pathConstraintData.translateMix = var98;
            var animDataPathConstraints: std.Array<spine.PathConstraintData> = cast animData.pathConstraints;
            animData.pathConstraints.push(pathConstraintData);
            var423 = var423.get_next();
        }
        var var512: CrashlinkStructs.Rec14778 = parse2.getChild("skins");
        while (var512 != null) {
            var name2: String = var512.get_name();
            skin2 = new spine.Skin(name2);
            var var514: CrashlinkStructs.Rec14778 = var512.get_child();
            while (var514 != null) {
                var name3: String = var514.get_name();
                var findSlot3: spine.SlotData = animData.findSlot(name3);
                if (findSlot3 == null) {
                    throw new spine.support.utils.SerializationException("Slot not found: " + var514.get_name(), null);
                }
                var var100: CrashlinkStructs.Rec14778 = var514.get_child();
                while (var100 != null) {
                    try {
                        var index2: Int = findSlot3.index;
                        var name4: String = var100.get_name();
                        var readAttachment2: spine.attachments.Attachment = skeletonJson.readAttachment(var100, skin2, index2, name4, animData);
                        if (readAttachment2 != null) {
                            index3 = findSlot3.index;
                            name5 = var100.get_name();
                            if (readAttachment2 == null) {
                                throw new spine.support.error.IllegalArgumentException("attachment cannot be null.");
                            }
                            if (index3 < 0) {
                                throw new spine.support.error.IllegalArgumentException("slotIndex must be >= 0.");
                            }
                            keyPool2 = skin2.keyPool;
                            var30 = skin2.keyPool.obtain();
                            var106 = var30;
                            if (name5 == null) {
                                throw new spine.support.error.IllegalArgumentException("name cannot be null.");
                            }
                            var106.slotIndex = index3;
                            var106.name = name5;
                            var531 = 0;
                            if (name5.length != 0) {
                                var95 = name5.length;
                                for (var108 in 0...var95) {
                                    charCodeAt2 = name5.charCodeAt(var108);
                                    var534 = (var531 << 5) - var531;
                                    var112 = cast(charCodeAt2, Int);
                                    var531 = var534 + var112;
                                    continue;
                                }
                            }
                            var113 = 31 * (31 + var531) + index3;
                            var106.hashCode = Std.int(var113);
                            (skin2.attachments : spine.support.utils.AttachmentMap.AttachmentMap).put(var106, readAttachment2);
                        }
                    } catch (var30:Dynamic) {
                        throw new spine.support.utils.SerializationException('Error reading attachment: ${var100.get_name()}, skin: ${Std.string(skin2)}', var30);
                    }
                    var100 = var100.get_next();
                }
                var514 = var514.get_next();
            }
            var animDataSkins: std.Array<spine.Skin> = cast animData.skins;
            animData.skins.push(skin2);
            if (skin2.name == "default") {
                animData.defaultSkin = skin2;
            }
            var512 = var512.get_next();
        }
        var var554: Int = 0;
        var linkedMeshesLength: Int = skeletonJson.linkedMeshes.length;
        while (var554 < linkedMeshesLength) {
            var linkedMeshes2: std.Array<spine.SkeletonJson.LinkedMesh> = cast skeletonJson.linkedMeshes;
            var var117: spine.SkeletonJson.LinkedMesh = skeletonJson.linkedMeshes[var554];
            if (var117.skin == null) {
                var560 = animData.getDefaultSkin();
            } else {
                var560 = animData.findSkin(var117.skin);
            }
            if (var560 == null) {
                var skin3: String = var117.skin;
                throw new spine.support.utils.SerializationException("Skin not found: " + var117.skin, null);
            }
            var91 = var117.slotIndex;
            var parent2: String = var117.parent;
            if (var91 < 0) {
                throw new spine.support.error.IllegalArgumentException("slotIndex must be >= 0.");
            }
            var lookup2: spine.Skin.Key = var560.lookup;
            if (parent2 == null) {
                throw new spine.support.error.IllegalArgumentException("name cannot be null.");
            }
            lookup2.slotIndex = var91;
            lookup2.name = parent2;
            var var572: Int = 0;
            var95 = parent2.length;
            if (var95 != 0) {
                var length2: Int = parent2.length;
                for (var112 in 0...length2) {
                    var572 = (var572 << 5) - var572 + cast(parent2.charCodeAt(var112), Int);
                }
            }
            var113 = 31 * (31 + var572) + var91;
            lookup2.hashCode = Std.int(var113);
            var lookup3: spine.Skin.Key = var560.lookup;
            var hashCode2: Int = lookup3.hashCode;
            var30 = var560.attachments.get(lookup3.hashCode);
            var var589: std.Array<spine.support.utils.AttachmentMap.Entry<spine.Skin.Key, spine.attachments.Attachment>> = var30;
            var var590: spine.attachments.Attachment = null;
            if (var589 != null) {
                var95 = var589.length;
                for (var592 in 0...var95) {
                    var122 = var589[var592];
                    var30 = var122.key;
                    var107 = var30;
                    if (lookup3 == null) {
                        var125 = false;
                    } else {
                        var123 = lookup3;
                        if (var107.slotIndex != var123.slotIndex) {
                            var125 = false;
                        } else {
                            var125 = var107.name == var123.name;
                        }
                    }
                    if (var125) {
                        value2 = var122.value;
                        var590 = var122.value;
                        break;
                    }
                }
            }
            if (var590 == null) {
                var parent3: String = var117.parent;
                throw new spine.support.utils.SerializationException("Parent mesh not found: " + var117.parent, null);
            }
            var mesh2: spine.attachments.MeshAttachment = var117.mesh;
            var var127: spine.attachments.MeshAttachment = (cast var590 : spine.attachments.MeshAttachment);
            mesh2.parentMesh = var127;
            if (var127 != null) {
                var bones2: std.Array<Int> = var127.bones;
                mesh2.bones = var127.bones;
                var vertices2: std.Array<Float> = var127.vertices;
                mesh2.vertices = var127.vertices;
                var regionUVs2: std.Array<Float> = var127.regionUVs;
                mesh2.regionUVs = var127.regionUVs;
                var triangles2: std.Array<Int> = var127.triangles;
                mesh2.triangles = var127.triangles;
                var hullLength2: Int = var127.hullLength;
                mesh2.hullLength = var127.hullLength;
                var worldVerticesLength2: Int = var127.worldVerticesLength;
                mesh2.worldVerticesLength = var127.worldVerticesLength;
                var edges2: std.Array<Int> = var127.edges;
                mesh2.edges = var127.edges;
                var113 = var127.width;
                mesh2.width = var113;
                var113 = var127.height;
                mesh2.height = var113;
            }
            mesh3 = var117.mesh;
            if (mesh3.region == null) {
                var607 = 0.0;
                var113 = 0.0;
                var131 = 1.0;
                var608 = 1.0;
            } else {
                var region2: spine.support.graphics.TextureRegion = mesh3.region;
                var133 = mesh3.region.u;
                var113 = var133;
                var region3: spine.support.graphics.TextureRegion = mesh3.region;
                var133 = mesh3.region.v;
                var607 = var133;
                var region4: spine.support.graphics.TextureRegion = mesh3.region;
                var133 = mesh3.region.u2;
                var133 = mesh3.region.u2 - var113;
                var608 = var133;
                var region5: spine.support.graphics.TextureRegion = mesh3.region;
                var133 = mesh3.region.v2;
                var133 = mesh3.region.v2 - var607;
                var131 = var133;
            }
            var regionUVs3: std.Array<Float> = mesh3.regionUVs;
            if (mesh3.uvs == null || mesh3.uvs.length != regionUVs3.length) {
                var length3: Int = regionUVs3.length;
                var133 = regionUVs3.length;
                var var617: Int = Std.int(var133);
                var var619: std.Array<Float> = ([] : std.Array<Float>);
                if (var133 > 0.0) {
                    var95 = var619.length;
                    if (var617 < var95) {
                        (cast var619.splice(var617, var617 - var95) : std.Array<Float>);
                    } else {
                        if (var95 < var617) {
                            while (var95 < var617) {
                                var619.push(0.0);
                                var95++;
                            }
                        }
                    }
                }
                mesh3.uvs = var619;
            }
            var uvs2: std.Array<Float> = mesh3.uvs;
            var region6: spine.support.graphics.TextureRegion = mesh3.region;
            var124 = Std.is(mesh3.region, spine.support.graphics.TextureAtlas.AtlasRegion);
            if (var124 && (cast mesh3.region : spine.support.graphics.TextureAtlas.AtlasRegion).rotate) {
                var var625: Int = 0;
                var95 = uvs2.length;
                while (var625 < var95) {
                    var112 = 1;
                    var134 = regionUVs3[var625 + 1];
                    var134 *= var608;
                    uvs2[var625] = var113 + var134;
                    var134 = regionUVs3[var625];
                    var134 *= var131;
                    uvs2[var625 + 1] = var607 + var131 - var134;
                    var625 += 2;
                }
            } else {
                var var641: Int = 0;
                var95 = uvs2.length;
                while (var641 < var95) {
                    var134 = regionUVs3[var641];
                    var134 *= var608;
                    uvs2[var641] = var113 + var134;
                    var112 = 1;
                    var134 = regionUVs3[var641 + 1];
                    var134 *= var131;
                    uvs2[var641 + 1] = var607 + var134;
                    var641 += 2;
                }
            }
            var554++;
        }
        var linkedMeshes3: std.Array<spine.SkeletonJson.LinkedMesh> = cast skeletonJson.linkedMeshes;
        linkedMeshes3.splice(0, linkedMeshes3.length);
        var var661: CrashlinkStructs.Rec14778 = parse2.getChild("events");
        while (var661 != null) {
            var name6: String = var661.get_name();
            var eventData: spine.EventData = new spine.EventData(name6);
            var91 = var661.getInt("int", 0);
            eventData.intValue = var91;
            var113 = cast 0;
            var113 = var661.getFloat("float", var113);
            eventData.floatValue = var113;
            var string21: String = var661.getString("string", "");
            eventData.stringValue = string21;
            var animDataEvents: std.Array<spine.EventData> = cast animData.events;
            animData.events.push(eventData);
            var661 = var661.get_next();
        }
        var var675: CrashlinkStructs.Rec14778 = parse2.getChild("animations");
        while (var675 != null) {
            try {
                var name7: String = var675.get_name();
                var scale3: Float = skeletonJson.scale;
                var var680: std.Array<{ function getPropertyId(): Int; function apply(a0: spine.Skeleton, a1: Float, a2: Float, a3: std.Array<Dynamic>, a4: Float, a5: Int, a6: Int): Void; }> = ([] : std.Array<{ function getPropertyId(): Int; function apply(a0: spine.Skeleton, a1: Float, a2: Float, a3: std.Array<Dynamic>, a4: Float, a5: Int, a6: Int): Void; }>);
                var var682: Float = 0.0;
                var var684: CrashlinkStructs.Rec14778 = var675.getChild("slots");
                while (var684 != null) {
                    name8 = var684.get_name();
                    findSlot4 = animData.findSlot(name8);
                    if (findSlot4 == null) {
                        throw new spine.support.utils.SerializationException("Slot not found: " + var684.get_name(), null);
                    }
                    var103 = var684.get_child();
                    while (var103 != null) {
                        name9 = var103.get_name();
                        if (name9 == "attachment") {
                            size2 = var103.get_size();
                            attachmentTimeline = new spine.Animation.AttachmentTimeline(size2);
                            index4 = findSlot4.index;
                            attachmentTimeline.slotIndex = findSlot4.index;
                            var695 = 0;
                            var145 = var103.get_child();
                            while (var145 != null) {
                                var95 = var695;
                                var695++;
                                var131 = var145.getFloat("time");
                                string22 = var145.getString("name", null);
                                frames2 = attachmentTimeline.frames;
                                attachmentTimeline.frames[var95] = var131;
                                attachmentNames2 = attachmentTimeline.attachmentNames;
                                attachmentTimeline.attachmentNames[var95] = string22;
                                next2 = var145.get_next();
                                var145 = next2;
                                continue;
                            }
                            var680.push(cast attachmentTimeline);
                            frames3 = attachmentTimeline.frames;
                            var95 = attachmentTimeline.frames.length;
                            var95 = attachmentTimeline.frames.length - 1;
                            var682 = Math.max(var682, attachmentTimeline.frames[var95]);
                        } else {
                            if (name9 == "color") {
                                size3 = var103.get_size();
                                colorTimeline = new spine.Animation.ColorTimeline(size3);
                                index5 = findSlot4.index;
                                colorTimeline.slotIndex = findSlot4.index;
                                var718 = 0;
                                var719 = var103.get_child();
                                while (var719 != null) {
                                    string23 = var719.getString("color", null);
                                    valueOf4 = spine.support.graphics.Color.valueOf(string23);
                                    var131 = var719.getFloat("time");
                                    var727 = var718 * 5;
                                    frames4 = colorTimeline.frames;
                                    colorTimeline.frames[var727] = var131;
                                    frames5 = colorTimeline.frames;
                                    var133 = valueOf4.r;
                                    frames5[var727 + 1] = var133;
                                    frames6 = colorTimeline.frames;
                                    var133 = valueOf4.g;
                                    frames6[var727 + 2] = var133;
                                    frames7 = colorTimeline.frames;
                                    var133 = valueOf4.b;
                                    frames7[var727 + 3] = var133;
                                    frames8 = colorTimeline.frames;
                                    var133 = valueOf4.a;
                                    frames8[var727 + 4] = var133;
                                    get8 = var719.get("curve");
                                    if (get8 != null) {
                                        if (get8.isString() && get8.asString() == "stepped") {
                                            colorTimeline.curves[var718 * 19] = 1.0;
                                        } else {
                                            if (get8.isArray()) {
                                                var30 = 0;
                                                var131 = get8.getFloat(var30);
                                                var30 = 1;
                                                var133 = get8.getFloat(var30);
                                                var30 = 2;
                                                var134 = get8.getFloat(var30);
                                                var30 = 3;
                                                colorTimeline.setCurve(var718, var131, var133, var134, get8.getFloat(var30));
                                            } else {
                                                var131 = get8.asFloat();
                                                var133 = cast 0;
                                                var133 = var719.getFloat("c2", var133);
                                                var137 = cast 1;
                                                var137 = var719.getFloat("c3", var137);
                                                var151 = cast 1;
                                                var151 = var719.getFloat("c4", var151);
                                                colorTimeline.setCurve(var718, var131, var133, var137, var151);
                                            }
                                        }
                                    }
                                    var718++;
                                    next3 = var719.get_next();
                                    var719 = next3;
                                    continue;
                                }
                                var680.push(cast colorTimeline);
                                curves2 = colorTimeline.curves;
                                var95 = colorTimeline.curves.length;
                                var131 = var95;
                                var131 /= 19.0;
                                var131 += 1.0;
                                var95 = Std.int(var131);
                                var95 -= 1;
                                var95 *= 5;
                                var682 = Math.max(var682, colorTimeline.frames[var95]);
                            } else {
                                if (name9 == "twoColor") {
                                    size4 = var103.get_size();
                                    twoColorTimeline = new spine.Animation.TwoColorTimeline(size4);
                                    index6 = findSlot4.index;
                                    twoColorTimeline.slotIndex = findSlot4.index;
                                    var797 = 0;
                                    var798 = var103.get_child();
                                    while (var798 != null) {
                                        string24 = var798.getString("light", null);
                                        valueOf5 = spine.support.graphics.Color.valueOf(string24);
                                        string25 = var798.getString("dark", null);
                                        valueOf6 = spine.support.graphics.Color.valueOf(string25);
                                        var131 = var798.getFloat("time");
                                        var810 = var797 * 8;
                                        frames9 = twoColorTimeline.frames;
                                        twoColorTimeline.frames[var810] = var131;
                                        frames10 = twoColorTimeline.frames;
                                        var134 = valueOf5.r;
                                        frames10[var810 + 1] = var134;
                                        frames11 = twoColorTimeline.frames;
                                        var134 = valueOf5.g;
                                        frames11[var810 + 2] = var134;
                                        frames12 = twoColorTimeline.frames;
                                        var134 = valueOf5.b;
                                        frames12[var810 + 3] = var134;
                                        frames13 = twoColorTimeline.frames;
                                        var134 = valueOf5.a;
                                        frames13[var810 + 4] = var134;
                                        frames14 = twoColorTimeline.frames;
                                        var134 = valueOf6.r;
                                        frames14[var810 + 5] = var134;
                                        frames15 = twoColorTimeline.frames;
                                        var134 = valueOf6.g;
                                        frames15[var810 + 6] = var134;
                                        frames16 = twoColorTimeline.frames;
                                        var134 = valueOf6.b;
                                        frames16[var810 + 7] = var134;
                                        get9 = var798.get("curve");
                                        if (get9 != null) {
                                            if (get9.isString() && get9.asString() == "stepped") {
                                                twoColorTimeline.curves[var797 * 19] = 1.0;
                                            } else {
                                                if (get9.isArray()) {
                                                    var30 = 0;
                                                    var131 = get9.getFloat(var30);
                                                    var30 = 1;
                                                    var134 = get9.getFloat(var30);
                                                    var30 = 2;
                                                    var150 = get9.getFloat(var30);
                                                    var30 = 3;
                                                    twoColorTimeline.setCurve(var797, var131, var134, var150, get9.getFloat(var30));
                                                } else {
                                                    var131 = get9.asFloat();
                                                    var134 = cast 0;
                                                    var134 = var798.getFloat("c2", var134);
                                                    var152 = cast 1;
                                                    var152 = var798.getFloat("c3", var152);
                                                    var154 = cast 1;
                                                    var154 = var798.getFloat("c4", var154);
                                                    twoColorTimeline.setCurve(var797, var131, var134, var152, var154);
                                                }
                                            }
                                        }
                                        var797++;
                                        next4 = var798.get_next();
                                        var798 = next4;
                                        continue;
                                    }
                                    var680.push(cast twoColorTimeline);
                                    curves3 = twoColorTimeline.curves;
                                    var95 = twoColorTimeline.curves.length;
                                    var131 = var95;
                                    var131 /= 19.0;
                                    var131 += 1.0;
                                    var95 = Std.int(var131);
                                    var95 -= 1;
                                    var95 *= 8;
                                    var682 = Math.max(var682, twoColorTimeline.frames[var95]);
                                } else {
                                    throw new spine.support.error.RuntimeException('Invalid timeline type for a slot: $name9 (${var684.get_name()})');
                                }
                            }
                        }
                        next5 = var103.get_next();
                        var103 = next5;
                        continue;
                    }
                    next6 = var684.get_next();
                    var684 = next6;
                    continue;
                }
                var var909: CrashlinkStructs.Rec14778 = var675.getChild("bones");
                while (var909 != null) {
                    name10 = var909.get_name();
                    findBone9 = animData.findBone(name10);
                    if (findBone9 == null) {
                        throw new spine.support.utils.SerializationException("Bone not found: " + var909.get_name(), null);
                    }
                    var916 = var909.get_child();
                    while (var916 != null) {
                        name11 = var916.get_name();
                        if (name11 == "rotate") {
                            size5 = var916.get_size();
                            rotateTimeline = new spine.Animation.RotateTimeline(size5);
                            index7 = findBone9.index;
                            rotateTimeline.boneIndex = findBone9.index;
                            var921 = 0;
                            var922 = var916.get_child();
                            while (var922 != null) {
                                var131 = var922.getFloat("time");
                                var150 = var922.getFloat("angle");
                                var928 = var921 << 1;
                                frames17 = rotateTimeline.frames;
                                rotateTimeline.frames[var928] = var131;
                                frames18 = rotateTimeline.frames;
                                rotateTimeline.frames[var928 + 1] = var150;
                                get3 = var922.get("curve");
                                if (get3 != null) {
                                    if (get3.isString() && get3.asString() == "stepped") {
                                        rotateTimeline.curves[var921 * 19] = 1.0;
                                    } else {
                                        if (get3.isArray()) {
                                            var30 = 0;
                                            var131 = get3.getFloat(var30);
                                            var30 = 1;
                                            var150 = get3.getFloat(var30);
                                            var30 = 2;
                                            var153 = get3.getFloat(var30);
                                            var30 = 3;
                                            rotateTimeline.setCurve(var921, var131, var150, var153, get3.getFloat(var30));
                                        } else {
                                            var131 = get3.asFloat();
                                            var150 = cast 0;
                                            var150 = var922.getFloat("c2", var150);
                                            var155 = cast 1;
                                            var155 = var922.getFloat("c3", var155);
                                            var158 = cast 1;
                                            var158 = var922.getFloat("c4", var158);
                                            rotateTimeline.setCurve(var921, var131, var150, var155, var158);
                                        }
                                    }
                                }
                                var921++;
                                next7 = var922.get_next();
                                var922 = next7;
                                continue;
                            }
                            var680.push(cast rotateTimeline);
                            curves4 = rotateTimeline.curves;
                            var95 = rotateTimeline.curves.length;
                            var131 = var95;
                            var131 /= 19.0;
                            var131 += 1.0;
                            var95 = Std.int(var131);
                            var95 -= 1;
                            var95 *= 2;
                            var682 = Math.max(var682, rotateTimeline.frames[var95]);
                        } else {
                            if (name11 != "translate" && name11 != "scale" && name11 != "shear") {
                                throw new spine.support.error.RuntimeException('Invalid timeline type for a bone: $name11 (${var909.get_name()})');
                            }
                            var131 = 1.0;
                            if (name11 == "scale") {
                                var978 = new spine.Animation.ScaleTimeline(var916.get_size());
                            } else {
                                if (name11 == "shear") {
                                    var978 = new spine.Animation.ShearTimeline(var916.get_size());
                                } else {
                                    size6 = var916.get_size();
                                    translateTimeline = new spine.Animation.TranslateTimeline(size6);
                                    var978 = translateTimeline;
                                    var131 = scale3;
                                }
                            }
                            index8 = findBone9.index;
                            var978.boneIndex = findBone9.index;
                            var983 = 0;
                            var984 = var916.get_child();
                            while (var984 != null) {
                                var153 = cast 0;
                                var153 = var984.getFloat("x", var153);
                                var159 = cast 0;
                                var159 = var984.getFloat("y", var159);
                                var164 = var984.getFloat("time");
                                var992 = var983 * 3;
                                frames19 = var978.frames;
                                var978.frames[var992] = var164;
                                var978.frames[var992 + 1] = var153 * var131;
                                var978.frames[var992 + 2] = var159 * var131;
                                get10 = var984.get("curve");
                                if (get10 != null) {
                                    if (get10.isString() && get10.asString() == "stepped") {
                                        var978.curves[var983 * 19] = 1.0;
                                    } else {
                                        if (get10.isArray()) {
                                            var30 = 0;
                                            var164 = get10.getFloat(var30);
                                            var30 = 1;
                                            var165 = get10.getFloat(var30);
                                            var30 = 2;
                                            var166 = get10.getFloat(var30);
                                            var30 = 3;
                                            var978.setCurve(var983, var164, var165, var166, get10.getFloat(var30));
                                        } else {
                                            var164 = get10.asFloat();
                                            var165 = cast 0;
                                            var165 = var984.getFloat("c2", var165);
                                            var171 = cast 1;
                                            var171 = var984.getFloat("c3", var171);
                                            var173 = cast 1;
                                            var173 = var984.getFloat("c4", var173);
                                            var978.setCurve(var983, var164, var165, var171, var173);
                                        }
                                    }
                                }
                                var983++;
                                next8 = var984.get_next();
                                var984 = next8;
                                continue;
                            }
                            var680.push(cast var978);
                            curves5 = var978.curves;
                            var95 = var978.curves.length;
                            var156 = var95;
                            var156 /= 19.0;
                            var156 += 1.0;
                            var95 = Std.int(var156);
                            var95 -= 1;
                            var95 *= 3;
                            var682 = Math.max(var682, var978.frames[var95]);
                        }
                        next9 = var916.get_next();
                        var916 = next9;
                        continue;
                    }
                    next10 = var909.get_next();
                    var909 = next10;
                    continue;
                }
                var var1057: CrashlinkStructs.Rec14778 = var675.getChild("ik");
                while (var1057 != null) {
                    name12 = var1057.get_name();
                    findIkConstraint2 = animData.findIkConstraint(name12);
                    size7 = var1057.get_size();
                    ikConstraintTimeline = new spine.Animation.IkConstraintTimeline(size7);
                    animDataIkConstraints2 = cast animData.ikConstraints;
                    indexOf2 = animData.ikConstraints.indexOf(findIkConstraint2, null);
                    ikConstraintTimeline.ikConstraintIndex = indexOf2;
                    var1063 = 0;
                    var1064 = var1057.get_child();
                    while (var1064 != null) {
                        var131 = var1064.getFloat("time");
                        var156 = cast 1;
                        var156 = var1064.getFloat("mix", var156);
                        var124 = var1064.getBoolean("bendPositive", true);
                        var1072 = (var124 ? 1 : -1);
                        var1073 = var1063 * 3;
                        frames20 = ikConstraintTimeline.frames;
                        ikConstraintTimeline.frames[var1073] = var131;
                        ikConstraintTimeline.frames[var1073 + 1] = var156;
                        frames21 = ikConstraintTimeline.frames;
                        var164 = var1072;
                        frames21[var1073 + 2] = var164;
                        get11 = var1064.get("curve");
                        if (get11 != null) {
                            if (get11.isString() && get11.asString() == "stepped") {
                                ikConstraintTimeline.curves[var1063 * 19] = 1.0;
                            } else {
                                if (get11.isArray()) {
                                    var30 = 0;
                                    var131 = get11.getFloat(var30);
                                    var30 = 1;
                                    var160 = get11.getFloat(var30);
                                    var30 = 2;
                                    var164 = get11.getFloat(var30);
                                    var30 = 3;
                                    ikConstraintTimeline.setCurve(var1063, var131, var160, var164, get11.getFloat(var30));
                                } else {
                                    var131 = get11.asFloat();
                                    var160 = cast 0;
                                    var160 = var1064.getFloat("c2", var160);
                                    var166 = cast 1;
                                    var166 = var1064.getFloat("c3", var166);
                                    var174 = cast 1;
                                    var174 = var1064.getFloat("c4", var174);
                                    ikConstraintTimeline.setCurve(var1063, var131, var160, var166, var174);
                                }
                            }
                        }
                        var1063++;
                        next11 = var1064.get_next();
                        var1064 = next11;
                        continue;
                    }
                    var680.push(cast ikConstraintTimeline);
                    curves6 = ikConstraintTimeline.curves;
                    var95 = ikConstraintTimeline.curves.length;
                    var131 = var95;
                    var131 /= 19.0;
                    var131 += 1.0;
                    var95 = Std.int(var131);
                    var95 -= 1;
                    var95 *= 3;
                    var172 = ikConstraintTimeline.frames[var95];
                    var164 = Math.max(var682, var172);
                    var682 = var164;
                    next12 = var1057.get_next();
                    var1057 = next12;
                    continue;
                }
                var var1119: CrashlinkStructs.Rec14778 = var675.getChild("transform");
                while (var1119 != null) {
                    name13 = var1119.get_name();
                    findTransformConstraint2 = animData.findTransformConstraint(name13);
                    size8 = var1119.get_size();
                    transformConstraintTimeline = new spine.Animation.TransformConstraintTimeline(size8);
                    animDataTransformConstraints2 = cast animData.transformConstraints;
                    indexOf3 = animData.transformConstraints.indexOf(findTransformConstraint2, null);
                    transformConstraintTimeline.transformConstraintIndex = indexOf3;
                    var1126 = 0;
                    var1127 = var1119.get_child();
                    while (var1127 != null) {
                        var131 = var1127.getFloat("time");
                        var164 = cast 1;
                        var164 = var1127.getFloat("rotateMix", var164);
                        var175 = cast 1;
                        var175 = var1127.getFloat("translateMix", var175);
                        var177 = cast 1;
                        var177 = var1127.getFloat("scaleMix", var177);
                        var180 = cast 1;
                        var180 = var1127.getFloat("shearMix", var180);
                        var1143 = var1126 * 5;
                        frames22 = transformConstraintTimeline.frames;
                        transformConstraintTimeline.frames[var1143] = var131;
                        frames23 = transformConstraintTimeline.frames;
                        transformConstraintTimeline.frames[var1143 + 1] = var164;
                        frames24 = transformConstraintTimeline.frames;
                        transformConstraintTimeline.frames[var1143 + 2] = var175;
                        frames25 = transformConstraintTimeline.frames;
                        transformConstraintTimeline.frames[var1143 + 3] = var177;
                        frames26 = transformConstraintTimeline.frames;
                        transformConstraintTimeline.frames[var1143 + 4] = var180;
                        get4 = var1127.get("curve");
                        if (get4 != null) {
                            if (get4.isString() && get4.asString() == "stepped") {
                                transformConstraintTimeline.curves[var1126 * 19] = 1.0;
                            } else {
                                if (get4.isArray()) {
                                    var30 = 0;
                                    var131 = get4.getFloat(var30);
                                    var30 = 1;
                                    var172 = get4.getFloat(var30);
                                    var30 = 2;
                                    var176 = get4.getFloat(var30);
                                    var30 = 3;
                                    transformConstraintTimeline.setCurve(var1126, var131, var172, var176, get4.getFloat(var30));
                                } else {
                                    var131 = get4.asFloat();
                                    var172 = cast 0;
                                    var172 = var1127.getFloat("c2", var172);
                                    var178 = cast 1;
                                    var178 = var1127.getFloat("c3", var178);
                                    var183 = cast 1;
                                    var183 = var1127.getFloat("c4", var183);
                                    transformConstraintTimeline.setCurve(var1126, var131, var172, var178, var183);
                                }
                            }
                        }
                        var1126++;
                        next13 = var1127.get_next();
                        var1127 = next13;
                        continue;
                    }
                    var680.push(cast transformConstraintTimeline);
                    curves7 = transformConstraintTimeline.curves;
                    var95 = transformConstraintTimeline.curves.length;
                    var131 = var95;
                    var131 /= 19.0;
                    var131 += 1.0;
                    var95 = Std.int(var131);
                    var95 -= 1;
                    var95 *= 5;
                    var182 = transformConstraintTimeline.frames[var95];
                    var176 = Math.max(var682, var182);
                    var682 = var176;
                    next14 = var1119.get_next();
                    var1119 = next14;
                    continue;
                }
                var var1213: CrashlinkStructs.Rec14778 = var675.getChild("paths");
                while (var1213 != null) {
                    name14 = var1213.get_name();
                    findPathConstraint2 = animData.findPathConstraint(name14);
                    if (findPathConstraint2 == null) {
                        throw new spine.support.utils.SerializationException("Path constraint not found: " + var1213.get_name(), null);
                    }
                    animDataPathConstraints2 = cast animData.pathConstraints;
                    indexOf4 = animData.pathConstraints.indexOf(findPathConstraint2, null);
                    var1223 = var1213.get_child();
                    while (var1223 != null) {
                        name15 = var1223.get_name();
                        if (name15 != "position" && name15 != "spacing") {
                            if (name15 == "mix") {
                                var95 = var1223.get_size();
                                pathConstraintMixTimeline = new spine.Animation.PathConstraintMixTimeline(var95);
                                pathConstraintMixTimeline.pathConstraintIndex = indexOf4;
                                var95 = 0;
                                var1286 = var1223.get_child();
                                while (var1286 != null) {
                                    var131 = var1286.getFloat("time");
                                    var176 = cast 1;
                                    var176 = var1286.getFloat("rotateMix", var176);
                                    var188 = cast 1;
                                    var188 = var1286.getFloat("translateMix", var188);
                                    var1295 = var95 * 3;
                                    frames28 = pathConstraintMixTimeline.frames;
                                    pathConstraintMixTimeline.frames[var1295] = var131;
                                    pathConstraintMixTimeline.frames[var1295 + 1] = var176;
                                    pathConstraintMixTimeline.frames[var1295 + 2] = var188;
                                    get12 = var1286.get("curve");
                                    if (get12 != null) {
                                        if (get12.isString() && get12.asString() == "stepped") {
                                            pathConstraintMixTimeline.curves[var95 * 19] = 1.0;
                                        } else {
                                            if (get12.isArray()) {
                                                var30 = 0;
                                                var131 = get12.getFloat(var30);
                                                var30 = 1;
                                                var186 = get12.getFloat(var30);
                                                var30 = 2;
                                                var195 = get12.getFloat(var30);
                                                var30 = 3;
                                                pathConstraintMixTimeline.setCurve(var95, var131, var186, var195, get12.getFloat(var30));
                                            } else {
                                                var131 = get12.asFloat();
                                                var186 = cast 0;
                                                var186 = var1286.getFloat("c2", var186);
                                                var196 = cast 1;
                                                var196 = var1286.getFloat("c3", var196);
                                                var198 = cast 1;
                                                var198 = var1286.getFloat("c4", var198);
                                                pathConstraintMixTimeline.setCurve(var95, var131, var186, var196, var198);
                                            }
                                        }
                                    }
                                    var95++;
                                    next16 = var1286.get_next();
                                    var1286 = next16;
                                    continue;
                                }
                                var680.push(cast pathConstraintMixTimeline);
                                curves9 = pathConstraintMixTimeline.curves;
                                var131 = pathConstraintMixTimeline.curves.length;
                                var131 /= 19.0;
                                var131 += 1.0;
                                var682 = Math.max(var682, pathConstraintMixTimeline.frames[(Std.int(var131) - 1) * 3]);
                            }
                        } else {
                            var131 = 1.0;
                            if (name15 == "spacing") {
                                var95 = var1223.get_size();
                                pathConstraintSpacingTimeline = new spine.Animation.PathConstraintSpacingTimeline(var95);
                                var1228 = pathConstraintSpacingTimeline;
                                if (findPathConstraint2.spacingMode == 0 || findPathConstraint2.spacingMode == 1) {
                                    var131 = scale3;
                                }
                            } else {
                                var95 = var1223.get_size();
                                pathConstraintPositionTimeline = new spine.Animation.PathConstraintPositionTimeline(var95);
                                var1228 = pathConstraintPositionTimeline;
                                if (findPathConstraint2.positionMode == 0) {
                                    var131 = scale3;
                                }
                            }
                            var1228.pathConstraintIndex = indexOf4;
                            var95 = 0;
                            var184 = var1223.get_child();
                            while (var184 != null) {
                                var176 = var184.getFloat("time");
                                var182 = cast 0;
                                var182 = var184.getFloat(name15, var182);
                                var182 *= var131;
                                var1236 = var95 * 2;
                                frames27 = var1228.frames;
                                var1228.frames[var1236] = var176;
                                var1228.frames[var1236 + 1] = var182;
                                get5 = var184.get("curve");
                                if (get5 != null) {
                                    if (get5.isString() && get5.asString() == "stepped") {
                                        var1228.curves[var95 * 19] = 1.0;
                                    } else {
                                        if (get5.isArray()) {
                                            var30 = 0;
                                            var176 = get5.getFloat(var30);
                                            var30 = 1;
                                            var185 = get5.getFloat(var30);
                                            var30 = 2;
                                            var186 = get5.getFloat(var30);
                                            var30 = 3;
                                            var1228.setCurve(var95, var176, var185, var186, get5.getFloat(var30));
                                        } else {
                                            var176 = get5.asFloat();
                                            var185 = cast 0;
                                            var185 = var184.getFloat("c2", var185);
                                            var187 = cast 1;
                                            var187 = var184.getFloat("c3", var187);
                                            var189 = cast 1;
                                            var189 = var184.getFloat("c4", var189);
                                            var1228.setCurve(var95, var176, var185, var187, var189);
                                        }
                                    }
                                }
                                var95++;
                                next15 = var184.get_next();
                                var184 = next15;
                                continue;
                            }
                            var680.push(cast var1228);
                            curves8 = var1228.curves;
                            var176 = var1228.curves.length;
                            var176 /= 19.0;
                            var176 += 1.0;
                            var682 = Math.max(var682, var1228.frames[(Std.int(var176) - 1) * 2]);
                        }
                        next17 = var1223.get_next();
                        var1223 = next17;
                        continue;
                    }
                    next18 = var1213.get_next();
                    var1213 = next18;
                    continue;
                }
                var var1352: CrashlinkStructs.Rec14778 = var675.getChild("deform");
                while (var1352 != null) {
                    name16 = var1352.get_name();
                    findSkin2 = animData.findSkin(name16);
                    if (findSkin2 == null) {
                        throw new spine.support.utils.SerializationException("Skin not found: " + var1352.get_name(), null);
                    }
                    var1359 = var1352.get_child();
                    while (var1359 != null) {
                        name17 = var1359.get_name();
                        findSlot5 = animData.findSlot(name17);
                        if (findSlot5 == null) {
                            throw new spine.support.utils.SerializationException("Slot not found: " + var1359.get_name(), null);
                        }
                        var1366 = var1359.get_child();
                        while (var1366 != null) {
                            index9 = findSlot5.index;
                            name18 = var1366.get_name();
                            if (index9 < 0) {
                                throw new spine.support.error.IllegalArgumentException("slotIndex must be >= 0.");
                            }
                            lookup4 = findSkin2.lookup;
                            if (name18 == null) {
                                throw new spine.support.error.IllegalArgumentException("name cannot be null.");
                            }
                            lookup4.slotIndex = index9;
                            lookup4.name = name18;
                            var95 = 0;
                            if (name18.length != 0) {
                                var112 = name18.length;
                                for (var1378 in 0...var112) {
                                    charCodeAt3 = name18.charCodeAt(var1378);
                                    var1381 = (var95 << 5) - var95;
                                    var95 = var1381 + cast(charCodeAt3, Int);
                                    continue;
                                }
                            }
                            var131 = 31 * (31 + var95) + index9;
                            lookup4.hashCode = Std.int(var131);
                            lookup5 = findSkin2.lookup;
                            var95 = lookup5.hashCode;
                            var30 = findSkin2.attachments.get(var95);
                            var1390 = var30;
                            var1391 = null;
                            if (var1390 != null) {
                                length4 = var1390.length;
                                for (var1393 in 0...length4) {
                                    var1395 = var1390[var1393];
                                    var30 = var1395.key;
                                    var1397 = var30;
                                    if (lookup5 == null) {
                                        var206 = false;
                                    } else {
                                        var1398 = lookup5;
                                        if (var1397.slotIndex != var1398.slotIndex) {
                                            var206 = false;
                                        } else {
                                            var206 = var1397.name == var1398.name;
                                        }
                                    }
                                    if (var206) {
                                        value3 = var1395.value;
                                        var1391 = var1395.value;
                                        break;
                                    }
                                }
                            }
                            var207 = (cast var1391 : spine.attachments.VertexAttachment);
                            if (var207 == null) {
                                throw new spine.support.utils.SerializationException("Deform attachment not found: " + var1366.get_name(), null);
                            }
                            bones6 = var207.bones;
                            var1409 = var207.bones != null;
                            vertices3 = var207.vertices;
                            if (var1409) {
                                var95 = vertices3.length;
                                var131 = var95;
                                var131 /= 3.0;
                                var131 *= 2.0;
                                var95 = Std.int(var131);
                            } else {
                                var95 = vertices3.length;
                            }
                            size9 = var1366.get_size();
                            deformTimeline = new spine.Animation.DeformTimeline(size9);
                            index10 = findSlot5.index;
                            deformTimeline.slotIndex = findSlot5.index;
                            deformTimeline.attachment = var207;
                            var1415 = 0;
                            var194 = var1366.get_child();
                            while (var194 != null) {
                                get6 = var194.get("vertices");
                                if (get6 == null) {
                                    if (var1409) {
                                        var1418 = var95;
                                        var1420 = ([] : std.Array<Float>);
                                        if (var95 > 0) {
                                            var112 = var1420.length;
                                            if (var1418 < var112) {
                                                (cast var1420.splice(var1418, var1418 - var112) : std.Array<Float>);
                                            } else {
                                                if (var112 < var1418) {
                                                    while (var112 < var1418) {
                                                        var1420.push(0.0);
                                                        var112++;
                                                        continue;
                                                    }
                                                }
                                            }
                                        }
                                        var1426 = var1420;
                                    } else {
                                        var1426 = vertices3;
                                    }
                                } else {
                                    var1427 = var95;
                                    var1429 = ([] : std.Array<Float>);
                                    if (var95 > 0) {
                                        var112 = var1429.length;
                                        if (var1427 < var112) {
                                            (cast var1429.splice(var1427, var1427 - var112) : std.Array<Float>);
                                        } else {
                                            if (var112 < var1427) {
                                                while (var112 < var1427) {
                                                    var1429.push(0.0);
                                                    var112++;
                                                    continue;
                                                }
                                            }
                                        }
                                    }
                                    var1426 = var1429;
                                    var112 = var194.getInt("offset", 0);
                                    asFloatArray2 = get6.asFloatArray();
                                    var213 = cast asFloatArray2;
                                    var214 = cast var1429;
                                    size = get6.get_size();
                                    spine.support.utils.Array.Array.copy(var213, 0, var214, var112, size);
                                    if (scale3 != 1.0) {
                                        var1440 = var112;
                                        size10 = get6.get_size();
                                        var1442 = var112 + size10;
                                        while (var1440 < var1442) {
                                            var131 = var1429[var1440];
                                            var131 = var1429[var1440] * scale3;
                                            var1429[var1440] = var131;
                                            var1440++;
                                            continue;
                                        }
                                    }
                                    if (!var1409) {
                                        var1446 = 0;
                                        while (var1446 < var95) {
                                            var131 = var1429[var1446];
                                            var195 = vertices3[var1446];
                                            var131 += var195;
                                            var1429[var1446] = var131;
                                            var1446++;
                                            continue;
                                        }
                                    }
                                }
                                var131 = var194.getFloat("time");
                                frames29 = deformTimeline.frames;
                                deformTimeline.frames[var1415] = var131;
                                frameVertices2 = deformTimeline.frameVertices;
                                deformTimeline.frameVertices[var1415] = var1426;
                                get7 = var194.get("curve");
                                if (get7 != null) {
                                    if (get7.isString() && get7.asString() == "stepped") {
                                        deformTimeline.curves[var1415 * 19] = 1.0;
                                    } else {
                                        if (get7.isArray()) {
                                            var30 = 0;
                                            var131 = get7.getFloat(var30);
                                            var30 = 1;
                                            var195 = get7.getFloat(var30);
                                            var30 = 2;
                                            float2 = get7.getFloat(var30);
                                            var30 = 3;
                                            deformTimeline.setCurve(var1415, var131, var195, float2, get7.getFloat(var30));
                                        } else {
                                            var131 = get7.asFloat();
                                            var195 = cast 0;
                                            var195 = var194.getFloat("c2", var195);
                                            var199 = cast 1;
                                            var199 = var194.getFloat("c3", var199);
                                            var202 = cast 1;
                                            var202 = var194.getFloat("c4", var202);
                                            deformTimeline.setCurve(var1415, var131, var195, var199, var202);
                                        }
                                    }
                                }
                                var1415++;
                                next19 = var194.get_next();
                                var194 = next19;
                                continue;
                            }
                            var680.push(cast deformTimeline);
                            curves10 = deformTimeline.curves;
                            var131 = deformTimeline.curves.length;
                            var131 /= 19.0;
                            var131 += 1.0;
                            max2 = Math.max(var682, deformTimeline.frames[Std.int(var131) - 1]);
                            var682 = max2;
                            next20 = var1366.get_next();
                            var1366 = next20;
                            continue;
                        }
                        next21 = var1359.get_next();
                        var1359 = next21;
                        continue;
                    }
                    next22 = var1352.get_next();
                    var1352 = next22;
                    continue;
                }
                var var1512: CrashlinkStructs.Rec14778 = var675.get("drawOrder");
                if (var1512 == null) {
                    var1512 = var675.get("draworder");
                }
                if (var1512 != null) {
                    size11 = var1512.get_size();
                    drawOrderTimeline = new spine.Animation.DrawOrderTimeline(size11);
                    animDataSlots3 = cast animData.slots;
                    slotsLength = animData.slots.length;
                    var95 = 0;
                    var1518 = var1512.get_child();
                    while (var1518 != null) {
                        var1519 = null;
                        get13 = var1518.get("offsets");
                        if (get13 != null) {
                            var1522 = slotsLength;
                            var1527 = ([] : std.Array<Int>);
                            if (slotsLength != 0) {
                                var1529 = var1527.length;
                                if (var1522 < var1529) {
                                    (cast var1527.splice(var1522, var1522 - var1529) : std.Array<Int>);
                                } else {
                                    if (var1529 < var1522) {
                                        while (var1529 < var1522) {
                                            var1527.push(0);
                                            var1529++;
                                            continue;
                                        }
                                    }
                                }
                            }
                            var1519 = var1527;
                            var1535 = slotsLength - 1;
                            while (var1535 >= 0) {
                                var1527[var1535] = -1;
                                var1535--;
                                continue;
                            }
                            size12 = get13.get_size();
                            var131 = slotsLength - size12;
                            var1544 = Std.int(var131);
                            var1549 = ([] : std.Array<Int>);
                            if (var131 != 0.0) {
                                var1551 = var1549.length;
                                if (var1544 < var1551) {
                                    (cast var1549.splice(var1544, var1544 - var1551) : std.Array<Int>);
                                } else {
                                    if (var1551 < var1544) {
                                        while (var1551 < var1544) {
                                            var1549.push(0);
                                            var1551++;
                                            continue;
                                        }
                                    }
                                }
                            }
                            var1557 = 0;
                            var1558 = 0;
                            var1559 = get13.get_child();
                            while (var1559 != null) {
                                string26 = var1559.getString("slot", null);
                                findSlot6 = animData.findSlot(string26);
                                if (findSlot6 == null) {
                                    throw new spine.support.utils.SerializationException("Slot not found: " + var1559.getString("slot", null), null);
                                }
                                while (true) {
                                    if (var1557 == findSlot6.index) {
                                        break;
                                    }
                                    var1571 = var1558;
                                    var1558++;
                                    var1572 = var1557;
                                    var1557++;
                                    var1549[var1571] = var1572;
                                    continue;
                                }
                                var1577 = var1557;
                                var1557++;
                                int3 = var1559.getInt("offset");
                                var1527[var1577 + int3] = var1557 - 1;
                                next23 = var1559.get_next();
                                var1559 = next23;
                                continue;
                            }
                            while (var1557 < slotsLength) {
                                var1589 = var1558;
                                var1558++;
                                var1590 = var1557;
                                var1557++;
                                var1549[var1589] = var1590;
                                continue;
                            }
                            var1596 = slotsLength - 1;
                            while (var1596 >= 0) {
                                if (var1527[var1596] == -1) {
                                    var1558--;
                                    var1527[var1596] = var1549[var1558];
                                }
                                var1596--;
                                continue;
                            }
                        }
                        var1612 = var95;
                        var95++;
                        var131 = var1518.getFloat("time");
                        frames30 = drawOrderTimeline.frames;
                        drawOrderTimeline.frames[var1612] = var131;
                        drawOrders2 = drawOrderTimeline.drawOrders;
                        drawOrderTimeline.drawOrders[var1612] = var1519;
                        next24 = var1518.get_next();
                        var1518 = next24;
                        continue;
                    }
                    var680.push(cast drawOrderTimeline);
                    frames31 = drawOrderTimeline.frames;
                    var682 = Math.max(var682, drawOrderTimeline.frames[drawOrderTimeline.frames.length - 1]);
                }
                var get14: CrashlinkStructs.Rec14778 = var675.get("events");
                if (get14 != null) {
                    size13 = get14.get_size();
                    eventTimeline = new spine.Animation.EventTimeline(size13);
                    var1638 = 0;
                    var1639 = get14.get_child();
                    while (var1639 != null) {
                        string27 = var1639.getString("name", null);
                        findEvent2 = animData.findEvent(string27);
                        if (findEvent2 == null) {
                            throw new spine.support.utils.SerializationException("Event not found: " + var1639.getString("name", null), null);
                        }
                        var131 = var1639.getFloat("time");
                        event2 = new spine.Event(var131, findEvent2);
                        var95 = findEvent2.intValue;
                        var95 = var1639.getInt("int", findEvent2.intValue);
                        event2.intValue = var95;
                        var131 = findEvent2.floatValue;
                        var131 = var1639.getFloat("float", findEvent2.floatValue);
                        event2.floatValue = var131;
                        stringValue2 = findEvent2.stringValue;
                        string28 = var1639.getString("string", findEvent2.stringValue);
                        event2.stringValue = string28;
                        var1659 = var1638;
                        var1638++;
                        frames32 = eventTimeline.frames;
                        time2 = event2.time;
                        frames32[var1659] = event2.time;
                        events2 = eventTimeline.events;
                        eventTimeline.events[var1659] = event2;
                        next25 = var1639.get_next();
                        var1639 = next25;
                        continue;
                    }
                    var680.push(cast eventTimeline);
                    frames33 = eventTimeline.frames;
                    var682 = Math.max(var682, eventTimeline.frames[eventTimeline.frames.length - 1]);
                }
                animData.animations.push(new spine.Animation(name7, var680, var682));
            } catch (var30:Dynamic) {
                throw new spine.support.utils.SerializationException("Error reading animation: " + var675.get_name(), var30);
            }
            var675 = var675.get_next();
        }
        this.anim = new spine.SpineAnimation(animData, null, null);
        this.anim.state.listeners.push(this);
        var animState: spine.AnimationState = this.anim.state;
        var findAnimation2: spine.Animation = animState.data.skeletonData.findAnimation("animation");
        if (findAnimation2 == null) {
            throw new spine.support.error.IllegalArgumentException("Animation not found: " + "animation");
        }
        if (findAnimation2 == null) {
            throw new spine.support.error.IllegalArgumentException("animation cannot be null.");
        }
        var var1703: Bool = true;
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
                var1740 = var234.next;
                while (var1740 != null) {
                    queue4 = animState.queue;
                    var30 = 3;
                    queue4.objects.push(var30);
                    objects2 = queue4.objects;
                    queue4.objects.push(var1740);
                    var1740 = var1740.next;
                }
                var234.next = null;
                var234 = var234.mixingFrom;
                var1703 = false;
            } else {
                var1749 = var234.next;
                while (var1749 != null) {
                    queue5 = animState.queue;
                    var30 = 3;
                    queue5.objects.push(var30);
                    objects3 = queue5.objects;
                    queue5.objects.push(var1749);
                    var1749 = var1749.next;
                }
                var234.next = null;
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
        if (var234 == null) {
            var1779 = 0.0;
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
            var var1791: Float = defaultMix2;
            if (get15 != null) {
                length6 = get15.length;
                for (var1794 in 0...length6) {
                    var241 = get15[var1794];
                    var30 = var241.key;
                    var240 = var30;
                    if (var240.equals(tempAnimationStateDataKey2)) {
                        var30 = var241.value;
                        var1791 = cast(var30, Float);
                        break;
                    }
                }
            }
            var1779 = var1791;
        }
        obtain2.mixDuration = var1779;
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
            if (var1703) {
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
            var var1859: Int = 0;
            while (var1859 < objects4.length) {
                var30 = objects4[var1859];
                var1861 = cast(var30, Int);
                var30 = objects4[var1859 + 1];
                var1864 = var30;
                if (true) {
                    switch (var1861) {
                        case 0:
                            if (var1864.listener != null) {
                                var1864.listener.start(var1864);
                            }
                            var1868 = 0;
                            while (var1868 < listeners2.length) {
                                listeners2[var1868].start(var1864);
                                var1868++;
                            }
                        case 1:
                            if (var1864.listener != null) {
                                var1864.listener.interrupt(var1864);
                            }
                            var1876 = 0;
                            while (var1876 < listeners2.length) {
                                listeners2[var1876].interrupt(var1864);
                                var1876++;
                            }
                        case 2:
                            if (var1864.listener != null) {
                                var1864.listener.end(var1864);
                            }
                            var1884 = 0;
                            while (var1884 < listeners2.length) {
                                listeners2[var1884].end(var1864);
                                var1884++;
                            }
                            if (var1864.listener != null) {
                                var1864.listener.dispose(var1864);
                            }
                            var1891 = 0;
                            while (var1891 < listeners2.length) {
                                listeners2[var1891].dispose(var1864);
                                var1891++;
                            }
                            var1896 = queue8.AnimationState_this;
                            queue8.AnimationState_this.trackEntryPool.free(var1864);
                        case 3:
                            if (var1864.listener != null) {
                                var1864.listener.dispose(var1864);
                            }
                            var1901 = 0;
                            while (var1901 < listeners2.length) {
                                listeners2[var1901].dispose(var1864);
                                var1901++;
                            }
                            var1906 = queue8.AnimationState_this;
                            queue8.AnimationState_this.trackEntryPool.free(var1864);
                        case 4:
                            if (var1864.listener != null) {
                                var1864.listener.complete(var1864);
                            }
                            var1911 = 0;
                            while (var1911 < listeners2.length) {
                                listeners2[var1911].complete(var1864);
                                var1911++;
                            }
                        case 5:
                            var1917 = var1859;
                            var1859++;
                            var30 = objects4[var1917 + 2];
                            var1920 = var30;
                            if (var1864.listener != null) {
                                var1864.listener.event(var1864, var1920);
                            }
                            var1923 = 0;
                            while (var1923 < listeners2.length) {
                                listeners2[var1923].event(var1864, var1920);
                                var1923++;
                            }
                    }
                }
                var1859 += 2;
            }
            var objects5: std.Array<Dynamic> = queue8.objects;
            objects5.splice(0, objects5.length);
            queue8.drainDisabled = false;
        }
        this.anim.set_visible(true);
    }

    public function update(dt: Float): Void {
        var parallaxBounds: h2d.col.Bounds = this.parallax.bounds;
        var x0: Float = this.parallax.x / (parallaxBounds.xMax - parallaxBounds.xMin) * this.parallax.vwid + this.parallax.view.x - this.parallax.vwid * 0.5;
        var x1: Float = this.parallax.x;
        var parallaxBounds2: h2d.col.Bounds = this.parallax.bounds;
        var y0: Float = this.parallax.y / (parallaxBounds2.yMax - parallaxBounds2.yMin) * this.parallax.vhei + this.parallax.view.y - this.parallax.vhei * 0.5;
        var y1: Float = this.parallax.y;
        var anim2: spine.SpineAnimation = this.anim;
        var var53: Float = Math.round((x1 - x0) * this.parallax.scrollX + x0) + this.offsetX;
        anim2.posChanged = true;
        anim2.x = var53;
        var anim3: spine.SpineAnimation = this.anim;
        var var63: Float = Math.round((y1 - y0) * this.parallax.scrollY + y0) + this.offsetY;
        anim3.posChanged = true;
        anim3.y = var63;
        this.anim.advanceTime(dt);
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
        return en.mob.boss.death.DeathArenaSkySpr.__clid;
    }

    public function serialize(__ctx: hxbit.Serializer): Void {
    }

    public function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = new hxbit.Schema();
        schema.isFinal = hxbit.Serializer.isClassFinal(en.mob.boss.death.DeathArenaSkySpr.__clid);
        return schema;
    }

    public function unserializeInit(): Void {
    }

    public function unserialize(__ctx: hxbit.Serializer): Void {
    }
}
