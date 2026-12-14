// This file has been completely decompiled.
package libs.tilemap;

import libs.tilemap.Compare;
import libs.tilemap.Segment;

class RayIntersection {
    public var seg: Segment;
    public var x: Int;
    public var y: Int;
    public var dist: Int;

    public function new() {
    }

    public function load(o: RayIntersection): Void {
        this.x = o.x;
        this.y = o.y;
        this.seg = o.seg;
        this.dist = o.dist;
    }
}

class Selector {
    public var ref: Int;
    public var mask: Int;
    public var test: Compare;
    public var outsideVal: Int;
    public var earlyFilter: ((Int) -> Bool);

    public function new(ref: Int, mask: Int, test: Compare, outsideValue: Null<Int>, earlyFilter: ((Int) -> Bool)) {
        var var6: Int;
        this.ref = ref;
        this.mask = mask;
        this.test = test;
        if (outsideValue == null) {
            var6 = 0;
        } else {
            var6 = cast(outsideValue, Int);
        }
        this.outsideVal = var6;
        this.earlyFilter = earlyFilter;
    }
}
