// This file has been completely decompiled.
package spine;

class BoneData {
    public var index: Int;
    public var name: String;
    public var parent: spine.BoneData;
    public var length: Float;
    public var x: Float;
    public var y: Float;
    public var rotation: Float;
    public var scaleX: Float;
    public var scaleY: Float;
    public var shearX: Float;
    public var shearY: Float;
    public var transformMode: Int;
    public var color: spine.support.graphics.Color;

    public function new(index: Int, name: String, parent: spine.BoneData) {
        this.color = new spine.support.graphics.Color(0.61, 0.61, 0.61, cast 1);
        this.transformMode = 0;
        this.shearY = 0.0;
        this.shearX = 0.0;
        this.scaleY = 1.0;
        this.scaleX = 1.0;
        this.rotation = 0.0;
        this.y = 0.0;
        this.x = 0.0;
        this.length = 0.0;
        this.index = 0;
        if (index < 0) {
            throw new spine.support.error.IllegalArgumentException("index must be >= 0.");
        }
        if (name == null) {
            throw new spine.support.error.IllegalArgumentException("name cannot be null.");
        }
        this.index = index;
        this.name = name;
        this.parent = parent;
    }
}
