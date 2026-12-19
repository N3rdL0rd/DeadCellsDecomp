// This file has been completely decompiled.
package libs.heaps;

class HKeyFrames extends h2d.KeyFrames {
    public var groupFirstIndex: Int;

    public function new(file: { var animation_frame_count: Int; var animation_groups: Array<Dynamic>; var canvas_size: Array<Int>; var features: Array<Dynamic>; var formatVersion: String; var frame_rate: Float; var key: Int; var name: String; }, filePrefix: String, parent: h2d.Object<Dynamic>) {
        super(file, filePrefix, parent);
        this.addAnimationGroups(file);
        this.reparseParents(file);
    }

    public function addAnimationGroups(file: { var animation_frame_count: Int; var animation_groups: Array<Dynamic>; var canvas_size: Array<Int>; var features: Array<Dynamic>; var formatVersion: String; var frame_rate: Float; var key: Int; var name: String; }): Void {
        this.groupFirstIndex = this.layers.length;
        for (animGroup in file.animation_groups) {
            var spr: h2d.Object<Dynamic>;
            spr = new h2d.Object<Dynamic>(this);
            var animGroupGroup_id2: Dynamic;
            animGroupGroup_id2 = (animGroup : Dynamic).group_id;
            var animGroupGroup_id: Int;
            animGroupGroup_id = cast((animGroup : Dynamic).group_id, Int);
            var var10: { var animations: Array<{ var key_values: Array<Dynamic>; var property: String; var timing_curves: Array<Dynamic>; }>; var from: Int; var id: Int; var name: String; var spr: h2d.Object<Dynamic>; var tiles: Array<Dynamic>; var to: Int; };
            var10 = cast {};
            var10.id = animGroupGroup_id;
            var animGroupGroup_name: Dynamic;
            animGroupGroup_name = (animGroup : Dynamic).group_name;
            var var12: String;
            if (animGroupGroup_name == null) {
                var12 = null;
            } else {
                var12 = Std.string(animGroupGroup_name);
            }
            var10.name = var12;
            var10.from = 0;
            var10.to = file.animation_frame_count;
            var10.tiles = null;
            var10.spr = spr;
            var animations: Array<{ var key_values: Array<Dynamic>; var property: String; var timing_curves: Array<Dynamic>; }>;
            var10.animations = ([] : Array<{ var key_values: Array<Dynamic>; var property: String; var timing_curves: Array<Dynamic>; }>);
            var animGroupAnimations: Dynamic;
            animGroupAnimations = (animGroup : Dynamic).animations;
            animations = (animGroup : Dynamic).animations;
            for (animation in animations) {
                var key_valuesLength: Int;
                key_valuesLength = animation.key_values.length;
                switch (key_valuesLength) {
                    case 0:
                    case 1:
                        super.apply(var10, animation);
                    default:
                        super.apply(var10, animation);
                        var10.animations.push(animation);
                }
            }
            this.layers.push(var10);
        }
    }

    public function reparseParents(file: { var animation_frame_count: Int; var animation_groups: Array<Dynamic>; var canvas_size: Array<Int>; var features: Array<Dynamic>; var formatVersion: String; var frame_rate: Float; var key: Int; var name: String; }): Void {
        var spr: h2d.Object<Dynamic>;
        var feature: { @:optional var animation_group: Null<Int>; @:optional var backed_image: String; @:optional var feature_animations: Array<Dynamic>; var feature_id: Int; @:optional var from_frame: Null<Int>; @:optional var name: String; @:optional var size: Array<Int>; @:optional var to_frame: Null<Int>; };
        var groupId: Int;
        var groupSpr: h2d.Object<Dynamic>;
        var layersLength: Int;
        if (this.groupFirstIndex == this.layers.length) {
            return;
        }
        var featuresLength: Int = file.features.length;
        for (index in 0...featuresLength) {
            spr = this.layers[index].spr;
            feature = file.features[index];
            if (feature.animation_group == null) {
                continue;
            }
            groupId = cast(feature.animation_group, Int);
            groupSpr = null;
            layersLength = this.layers.length;
            for (i in this.groupFirstIndex...layersLength) {
                if (this.layers[i].id == groupId) {
                    groupSpr = this.layers[i].spr;
                    break;
                }
            }
            if (groupSpr == null) {
                throw 'No group of id $groupId for keyframe cinematic feature of id ${this.layers[index].id}';
            }
            groupSpr.addChild(spr);
        }
    }
}
