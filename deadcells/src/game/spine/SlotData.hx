// This file has been completely decompiled.
package spine;

class SlotData {
    public var index: Int;
    public var name: String;
    public var boneData: spine.BoneData;
    public var color: spine.support.graphics.Color;
    public var darkColor: spine.support.graphics.Color;
    public var attachmentName: String;
    public var blendMode: Int;

    public function new(index: Int, name: String, boneData: spine.BoneData) {
        this.color = new spine.support.graphics.Color(cast 1, cast 1, cast 1, cast 1);
        this.index = 0;
        if (index < 0) {
            throw new spine.support.error.IllegalArgumentException("index must be >= 0.");
        }
        if (name == null) {
            throw new spine.support.error.IllegalArgumentException("name cannot be null.");
        }
        if (boneData == null) {
            throw new spine.support.error.IllegalArgumentException("boneData cannot be null.");
        }
        this.index = index;
        this.name = name;
        this.boneData = boneData;
    }
}
