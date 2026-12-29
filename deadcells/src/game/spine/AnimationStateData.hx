// This file has been completely decompiled.
package spine;

class AnimationStateData {
    public var skeletonData: spine.SkeletonData;
    public var animationToMixTime: haxe.ds.IntMap<Dynamic>;
    public var tempAnimationStateDataKey: spine.AnimationStateData.AnimationStateDataKey;
    public var defaultMix: Float;

    public function new(skeletonData: spine.SkeletonData) {
        this.defaultMix = 0.0;
        this.tempAnimationStateDataKey = new spine.AnimationStateData.AnimationStateDataKey();
        this.animationToMixTime = new haxe.ds.IntMap<Dynamic>();
        if (skeletonData == null) {
            throw new spine.support.error.IllegalArgumentException("skeletonData cannot be null.");
        }
        this.skeletonData = skeletonData;
    }

    extern public inline function getMix(from: spine.Animation, to: spine.Animation): Float {
        if (from == null) {
            throw new spine.support.error.IllegalArgumentException("from cannot be null.");
        }
        if (to == null) {
            throw new spine.support.error.IllegalArgumentException("to cannot be null.");
        }
        this.tempAnimationStateDataKey.a1 = from;
        this.tempAnimationStateDataKey.a2 = to;
        var key: spine.AnimationStateData.AnimationStateDataKey = this.tempAnimationStateDataKey;
        var defaultValue: Float = this.defaultMix;
        var entries: Array<spine.support.utils.AnimationStateMap.Entry_AnimationStateMap<spine.AnimationStateData.AnimationStateDataKey>> = cast this.animationToMixTime.get(key.getHashCode());
        var mix: Float = defaultValue;
        if (entries != null) {
            for (i in 0...entries.length) {
                var entry: spine.support.utils.AnimationStateMap.Entry_AnimationStateMap<spine.AnimationStateData.AnimationStateDataKey> = entries[i];
                if ((entry.key : spine.AnimationStateData.AnimationStateDataKey).equals(key)) {
                    mix = cast(entry.value, Float);
                    break;
                }
            }
        }
        return mix;
    }
}

class AnimationStateDataKey {
    public var a1: spine.Animation;
    public var a2: spine.Animation;

    public function new() {
        this.a2 = null;
    }

    public function getHashCode(): Int {
        return 31 * (31 + this.a1.hashCode) + this.a2.hashCode;
    }

    public function equals(obj: Dynamic): Bool {
        if (this == obj) {
            return true;
        }
        if (obj == null) {
            return false;
        }
        var other: spine.AnimationStateData.AnimationStateDataKey = obj;
        if (this.a1 == null) {
            if (other.a1 != null) {
                return false;
            }
        } else {
            if (this.a1 != other.a1) {
                return false;
            }
        }
        if (this.a2 == null) {
            if (other.a2 != null) {
                return false;
            }
        } else {
            if (this.a2 != other.a2) {
                return false;
            }
        }
        return true;
    }
}
