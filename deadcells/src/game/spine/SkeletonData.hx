// This file has been completely decompiled.
package spine;

class SkeletonData {
    public var name: String;
    public var bones: Array<spine.BoneData>;
    public var slots: Array<spine.SlotData>;
    public var skins: Array<spine.Skin>;
    public var defaultSkin: spine.Skin;
    public var events: Array<spine.EventData>;
    public var animations: Array<spine.Animation>;
    public var ikConstraints: Array<spine.IkConstraintData>;
    public var transformConstraints: Array<spine.TransformConstraintData>;
    public var pathConstraints: Array<spine.PathConstraintData>;
    public var width: Float;
    public var height: Float;
    public var version: String;
    public var hash: String;
    public var fps: Float;
    public var imagesPath: String;

    public function new() {
        this.fps = 30.0;
        this.hash = null;
        this.height = 0.0;
        this.width = 0.0;
        this.pathConstraints = ([] : Array<spine.PathConstraintData>);
        this.transformConstraints = ([] : Array<spine.TransformConstraintData>);
        this.ikConstraints = ([] : Array<spine.IkConstraintData>);
        this.animations = ([] : Array<spine.Animation>);
        this.events = ([] : Array<spine.EventData>);
        this.skins = ([] : Array<spine.Skin>);
        this.slots = ([] : Array<spine.SlotData>);
        this.bones = ([] : Array<spine.BoneData>);
    }

    public function findBone(boneName: String): spine.BoneData {
        if (boneName == null) {
            throw new spine.support.error.IllegalArgumentException("boneName cannot be null.");
        }
        var bones: Array<spine.BoneData> = cast this.bones;
        var i: Int = 0;
        var n: Int = bones.length;
        while (i < n) {
            var bone: spine.BoneData;
            bone = bones[i];
            if (bone.name == boneName) {
                return bone;
            }
            i++;
        }
        return null;
    }

    public function findSlot(slotName: String): spine.SlotData {
        if (slotName == null) {
            throw new spine.support.error.IllegalArgumentException("slotName cannot be null.");
        }
        var slots: Array<spine.SlotData> = cast this.slots;
        var i: Int = 0;
        var n: Int = slots.length;
        while (i < n) {
            var slot: spine.SlotData;
            slot = slots[i];
            if (slot.name == slotName) {
                return slot;
            }
            i++;
        }
        return null;
    }

    public function getDefaultSkin(): spine.Skin {
        return this.defaultSkin;
    }

    public function findSkin(skinName: String): spine.Skin {
        if (skinName == null) {
            throw new spine.support.error.IllegalArgumentException("skinName cannot be null.");
        }
        for (skin in this.skins) {
            if (skin.name == skinName) {
                return skin;
            }
        }
        return null;
    }

    public function findEvent(eventDataName: String): spine.EventData {
        if (eventDataName == null) {
            throw new spine.support.error.IllegalArgumentException("eventDataName cannot be null.");
        }
        for (eventData in this.events) {
            if (eventData.name == eventDataName) {
                return eventData;
            }
        }
        return null;
    }

    public function findAnimation(animationName: String): spine.Animation {
        if (animationName == null) {
            throw new spine.support.error.IllegalArgumentException("animationName cannot be null.");
        }
        var animations: Array<spine.Animation> = cast this.animations;
        var i: Int = 0;
        var n: Int = animations.length;
        while (i < n) {
            var animation: spine.Animation;
            animation = animations[i];
            if (animation.name == animationName) {
                return animation;
            }
            i++;
        }
        return null;
    }

    public function findIkConstraint(constraintName: String): spine.IkConstraintData {
        if (constraintName == null) {
            throw new spine.support.error.IllegalArgumentException("constraintName cannot be null.");
        }
        var ikConstraints: Array<spine.IkConstraintData> = cast this.ikConstraints;
        var i: Int = 0;
        var n: Int = ikConstraints.length;
        while (i < n) {
            var constraint: spine.IkConstraintData;
            constraint = ikConstraints[i];
            if (constraint.name == constraintName) {
                return constraint;
            }
            i++;
        }
        return null;
    }

    public function findTransformConstraint(constraintName: String): spine.TransformConstraintData {
        if (constraintName == null) {
            throw new spine.support.error.IllegalArgumentException("constraintName cannot be null.");
        }
        var transformConstraints: Array<spine.TransformConstraintData> = cast this.transformConstraints;
        var i: Int = 0;
        var n: Int = transformConstraints.length;
        while (i < n) {
            var constraint: spine.TransformConstraintData;
            constraint = transformConstraints[i];
            if (constraint.name == constraintName) {
                return constraint;
            }
            i++;
        }
        return null;
    }

    public function findPathConstraint(constraintName: String): spine.PathConstraintData {
        if (constraintName == null) {
            throw new spine.support.error.IllegalArgumentException("constraintName cannot be null.");
        }
        var pathConstraints: Array<spine.PathConstraintData> = cast this.pathConstraints;
        var i: Int = 0;
        var n: Int = pathConstraints.length;
        while (i < n) {
            var constraint: spine.PathConstraintData;
            constraint = pathConstraints[i];
            if (constraint.name == constraintName) {
                return constraint;
            }
            i++;
        }
        return null;
    }
}
