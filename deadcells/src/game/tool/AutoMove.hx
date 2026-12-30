// This file has been completely decompiled.
package tool;

class AutoMove implements hxbit.Serializable {
    @:s public var speed: Float = 1.0;
    @:s public var parent: Entity;
    public function new(entity: Entity) {
        this.parent = entity;
        this.init();
    }

    public function goto(cx: Int, cy: Int): Bool {
        throw "Not implemented";
    }

    public function gotoPixel(x: Float, y: Float, linearSpeed: Bool = false): Bool {
        throw "Not implemented";
    }

    public function stop(): Void {
        throw "Not implemented";
    }

    public function update(): Void {
        throw "Not implemented";
    }

    public function canGoto(cx: Int, cy: Int): Bool {
        throw "Not implemented";
    }

    public function hasTarget(): Bool {
        throw "Not implemented";
    }

    public function getNextPoint(): tool.CPoint {
        throw "Not implemented";
    }

    public function init(): Void {
    }

}
