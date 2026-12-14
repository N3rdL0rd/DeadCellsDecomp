// This file has been completely decompiled.
package spine.support.utils;

class Pool {
    public var max: Int;
    public var peak: Int;
    public var freeObjects: std.Array<Dynamic>;

    public function new(initialCapacity: Int = 64, max: Int = 999999999) {
        this.peak = 0;
        this.max = 0;
        this.freeObjects = [];
        this.max = max;
    }

    public function free<T>(object: T): Void {
        if (object == null) {
            throw new spine.support.error.IllegalArgumentException("object cannot be null.");
        }
        if (this.freeObjects.length < this.max) {
            this.freeObjects.push(object);
            var max2: Float = Math.max(this.peak, this.freeObjects.length);
            this.peak = Std.int(max2);
        }
        this.reset(object);
    }

    public function reset(object: Dynamic): Void {
        if (Std.is(object, spine.support.utils.Poolable)) {
            if (!Std.is(object, spine.support.utils.Poolable) && object != null) {
                throw "Cast error";
            }
            (cast object : { function reset(): Void; }).reset();
        }
    }

    public function newObject(): Dynamic {
        return null;
    }

    public function obtain<T>(): T {
        if (this.freeObjects.length == 0) {
            return cast (this.newObject());
        }
        return cast (this.freeObjects.pop());
    }
}
