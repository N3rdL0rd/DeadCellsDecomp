// This file has been completely decompiled.
package libs.heaps;

class HKeyFrames extends h2d.KeyFrames {
    public var groupFirstIndex: Int;

    public function new(file: hxd.fmt.kframes.Data.KeyframesFile, filePrefix: String, parent: h2d.Object) {
        super(file, filePrefix, parent);
        this.addAnimationGroups(file);
        this.reparseParents(file);
    }

    public function addAnimationGroups(file: hxd.fmt.kframes.Data.KeyframesFile): Void {
        this.groupFirstIndex = this.layers.length;
        for (animGroup in file.animation_groups) {
            var spr: h2d.Object;
            spr = new h2d.Object(this);
            var var10 = {
                id: (cast((animGroup : Dynamic).group_id, Int)),
                name: ((animGroup : Dynamic).group_name : String),
                from: 0,
                to: file.animation_frame_count,
                tiles: (null : Array<h2d.Tile>),
                spr: spr,
                animations: ([] : Array<hxd.fmt.kframes.Data.KFAnimation>)
            };
            var animations: Array<hxd.fmt.kframes.Data.KFAnimation>;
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

    public function reparseParents(file: hxd.fmt.kframes.Data.KeyframesFile): Void {
        var feature: hxd.fmt.kframes.Data.KFFeature;
        if (this.groupFirstIndex == this.layers.length) {
            return;
        }
        for (index in 0...file.features.length) {
            var spr: h2d.Object = this.layers[index].spr;
            feature = file.features[index];
            if (feature.animation_group == null) {
                continue;
            }
            var groupId: Int = cast(feature.animation_group, Int);
            var groupSpr: h2d.Object = null;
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
