// This file has been completely decompiled.
package spine;

class TransformConstraintData {
    public var name: String;
    public var order: Int;
    public var bones: Array<spine.BoneData>;
    public var target: spine.BoneData;
    public var rotateMix: Float;
    public var translateMix: Float;
    public var scaleMix: Float;
    public var shearMix: Float;
    public var offsetRotation: Float;
    public var offsetX: Float;
    public var offsetY: Float;
    public var offsetScaleX: Float;
    public var offsetScaleY: Float;
    public var offsetShearY: Float;
    public var relative: Bool;
    public var local: Bool;

    public function new(name: String) {
        this.local = false;
        this.relative = false;
        this.offsetShearY = 0.0;
        this.offsetScaleY = 0.0;
        this.offsetScaleX = 0.0;
        this.offsetY = 0.0;
        this.offsetX = 0.0;
        this.offsetRotation = 0.0;
        this.shearMix = 0.0;
        this.scaleMix = 0.0;
        this.translateMix = 0.0;
        this.rotateMix = 0.0;
        this.bones = ([] : Array<spine.BoneData>);
        this.order = 0;
        if (name == null) {
            throw new spine.support.error.IllegalArgumentException("name cannot be null.");
        }
        this.name = name;
    }
}
