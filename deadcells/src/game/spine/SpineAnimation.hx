// This file has been completely decompiled.
package spine;

class SpineAnimation extends spine.SpineSprite {
    public var state: spine.AnimationState;

    public function new(skeletonData: spine.SkeletonData, stateData: spine.AnimationStateData, parent: h2d.Object) {
        this.state = new spine.AnimationState(stateData == null ? new spine.AnimationStateData(skeletonData) : stateData);
        super(skeletonData, parent);
        this.advanceTime(0.0);
    }

    public override function advanceTime(time: Float): Void {
        this.state.update(time * this.timeScale);
        this.state.apply(this.skeleton);
        this.skeleton.updateWorldTransform();
        super.advanceTime(time);
    }
}
