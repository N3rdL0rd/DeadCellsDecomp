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

@:enum abstract PositionMode(Int) from Int to Int {
    var fixed = 0;
    var percent = 1;
}

extern class PositionMode_enum {
    public static inline function valueOf(value: String): PositionMode {
        return switch (value) {
            case "fixed": PositionMode.fixed;
            case "percent": PositionMode.percent;
            default: PositionMode.fixed;
        }
    }
}

@:enum abstract SpacingMode(Int) from Int to Int {
    var length = 0;
    var fixed = 1;
    var percent = 2;
}

extern class SpacingMode_enum {
    public static inline function valueOf(value: String): SpacingMode {
        return switch (value) {
            case "length": SpacingMode.length;
            case "fixed": SpacingMode.fixed;
            case "percent": SpacingMode.percent;
            default: SpacingMode.length;
        }
    }
}

@:enum abstract RotateMode(Int) from Int to Int {
    var tangent = 0;
    var chain = 1;
    var chainScale = 2;
}

extern class RotateMode_enum {
    public static inline function valueOf(value: String): RotateMode {
        return switch (value) {
            case "tangent": RotateMode.tangent;
            case "chain": RotateMode.chain;
            case "chainScale": RotateMode.chainScale;
            default: RotateMode.tangent;
        }
    }
}
