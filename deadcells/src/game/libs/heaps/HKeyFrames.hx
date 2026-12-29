// This file has been completely decompiled.
package libs.heaps;

class HKeyFrames extends h2d.KeyFrames {
    public var groupFirstIndex: Int;

    public function new(file: { var animation_frame_count: Int; var animation_groups: Array<Dynamic>; var canvas_size: Array<Int>; var features: Array<DynElem>; var formatVersion: String; var frame_rate: Float; var key: Int; var name: String; }, filePrefix: String, parent: h2d.Object<Dynamic>) {
        super(file, filePrefix, parent);
        this.addAnimationGroups(file);
        this.reparseParents(file);
    }

    public function addAnimationGroups(file: { var animation_frame_count: Int; var animation_groups: Array<Dynamic>; var canvas_size: Array<Int>; var features: Array<DynElem>; var formatVersion: String; var frame_rate: Float; var key: Int; var name: String; }): Void {
        this.groupFirstIndex = this.layers.length;
        for (animGroup in file.animation_groups) {
            var spr: h2d.Object<Dynamic>;
            spr = new h2d.Object<Dynamic>(this);
            var var10 = {
                id: (cast((animGroup : Dynamic).group_id, Int)),
                name: ((animGroup : Dynamic).group_name : String),
                from: 0,
                to: file.animation_frame_count,
                tiles: (null : Array<h2d.Tile>),
                spr: spr,
                animations: ([] : Array<{ var key_values: Array<{ var data: Array<Float>; var start_frame: Int; }>; var property: String; var timing_curves: Array<Array<Array<Float>>>; }>)
            };
            var animations: Array<{ var key_values: Array<{ var data: Array<Float>; var start_frame: Int; }>; var property: String; var timing_curves: Array<Array<Array<Float>>>; }>;
            animations = (animGroup : Dynamic).animations;
            for (animation in animations) {
                switch (animation.key_values.length) {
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

    public function reparseParents(file: { var animation_frame_count: Int; var animation_groups: Array<Dynamic>; var canvas_size: Array<Int>; var features: Array<DynElem>; var formatVersion: String; var frame_rate: Float; var key: Int; var name: String; }): Void {
        var feature: { @:optional var animation_group: Null<Int>; @:optional var backed_image: String; @:optional var feature_animations: Array<DynElem>; var feature_id: Int; @:optional var from_frame: Null<Int>; @:optional var name: String; @:optional var size: Array<Int>; @:optional var to_frame: Null<Int>; };
        if (this.groupFirstIndex == this.layers.length) {
            return;
        }
        for (index in 0...file.features.length) {
            var spr: h2d.Object<Dynamic> = this.layers[index].spr;
            feature = (cast file.features : Array<{ @:optional var animation_group: Null<Int>; @:optional var backed_image: String; @:optional var feature_animations: Array<DynElem>; var feature_id: Int; @:optional var from_frame: Null<Int>; @:optional var name: String; @:optional var size: Array<Int>; @:optional var to_frame: Null<Int>; }>)[index];
            if (feature.animation_group == null) {
                continue;
            }
            var groupId: Int = cast(feature.animation_group, Int);
            var groupSpr: h2d.Object<Dynamic> = null;
            for (i in this.groupFirstIndex...this.layers.length) {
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
