package hxd.snd.effect;

class Spatialization extends hxd.snd.Effect {
    public var position: h3d.Vector;
    public var velocity: h3d.Vector;
    public var direction: h3d.Vector;
    public var referenceDistance: Float;
    public var maxDistance: Null<Float>;
    public var fadeDistance: Null<Float>;
    public var rollOffFactor: Float;

    public function new() {
        super("spatialization");
        this.position = new h3d.Vector();
        this.velocity = new h3d.Vector();
        this.direction = new h3d.Vector();
        this.referenceDistance = 1.0;
        this.rollOffFactor = 1.0;
    }

    public override function getVolumeModifier(): Float {
        if (this.fadeDistance == null) {
            return 1.0;
        }
        var listenerPosition: h3d.Vector = hxd.snd.Manager.get().listener.position;
        var position2: h3d.Vector = this.position;
        var var14: Float = position2.x - listenerPosition.x;
        var var16: Float = position2.y - listenerPosition.y;
        var var18: Float = position2.z - listenerPosition.z;
        var dist: Float = std.Math.sqrt(var14 * var14 + var16 * var16 + var18 * var18);
        if (this.maxDistance != null) {
            dist -= cast(this.maxDistance, Float);
        } else {
            dist -= this.referenceDistance;
        }
        var gain: Float = 1.0 - dist / cast(this.fadeDistance, Float);
        if (gain > 1.0) {
            gain = 1.0;
        }
        if (gain < 0.0) {
            gain = 0.0;
        }
        return gain;
    }

    public override function applyAudibleGainModifier(v: Float): Float {
        var var11: Float;
        var var12: Float;
        var listenerPosition: h3d.Vector = hxd.snd.Manager.get().listener.position;
        var position2: h3d.Vector = this.position;
        var var17: Float = position2.x - listenerPosition.x;
        var var19: Float = position2.y - listenerPosition.y;
        var var21: Float = position2.z - listenerPosition.z;
        var dist: Float = std.Math.sqrt(var17 * var17 + var19 * var19 + var21 * var21);
        var referenceDistance2: Float = this.referenceDistance;
        if (dist < referenceDistance2) {
            var11 = referenceDistance2;
        } else {
            var11 = dist;
        }
        dist = var11;
        if (this.maxDistance != null) {
            var maxDistance2: Float = cast(this.maxDistance, Float);
            if (maxDistance2 < dist) {
                var12 = maxDistance2;
            } else {
                var12 = dist;
            }
            dist = var12;
        }
        var gain: Float = this.referenceDistance / (this.referenceDistance + this.rollOffFactor * (dist - this.referenceDistance));
        return v * gain;
    }
}
