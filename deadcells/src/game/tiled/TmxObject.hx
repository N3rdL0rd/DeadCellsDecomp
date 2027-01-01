// This file has been completely decompiled.
package tiled;

import tool.GeomTypes.FloatPoint;

class TmxObject extends tiled.TmxBaseObject {
    public var type: String;
    public var gid: Int;
    public var x: Float;
    public var y: Float;
    public var width: Float;
    public var height: Float;
    public var rotationDegrees: Float;
    public var flipX: Bool;
    public var flipY: Bool;
    public var shape: tiled.TmxShape;
    public var points: Array<FloatPoint>;

    public function new() {
        super();
        this.id = -1;
        this.gid = -1;
        this.rotationDegrees = 0.0;
        this.flipX = false;
        this.flipY = false;
        this.shape = tiled.TmxShape.Rectangle;
        this.points = null;
    }
}
