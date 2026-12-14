// This file has been completely decompiled.
package spine;

class PathConstraintData {
    public var name: String;
    public var order: Int;
    public var bones: Array<spine.BoneData>;
    public var target: spine.SlotData;
    public var positionMode: Int;
    public var spacingMode: Int;
    public var rotateMode: Int;
    public var offsetRotation: Float;
    public var position: Float;
    public var spacing: Float;
    public var rotateMix: Float;
    public var translateMix: Float;

    public function new(name: String) {
        this.translateMix = 0.0;
        this.rotateMix = 0.0;
        this.spacing = 0.0;
        this.position = 0.0;
        this.offsetRotation = 0.0;
        this.bones = ([] : Array<spine.BoneData>);
        this.order = 0;
        if (name == null) {
            throw new spine.support.error.IllegalArgumentException("name cannot be null.");
        }
        this.name = name;
    }
}
