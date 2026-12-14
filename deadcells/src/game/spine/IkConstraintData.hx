// This file has been completely decompiled.
package spine;

class IkConstraintData {
    public var name: String;
    public var order: Int;
    public var bones: Array<spine.BoneData>;
    public var target: spine.BoneData;
    public var bendDirection: Int;
    public var mix: Float;

    public function new(name: String) {
        this.mix = 1.0;
        this.bendDirection = 1;
        this.bones = ([] : Array<spine.BoneData>);
        this.order = 0;
        if (name == null) {
            throw new spine.support.error.IllegalArgumentException("name cannot be null.");
        }
        this.name = name;
    }
}
