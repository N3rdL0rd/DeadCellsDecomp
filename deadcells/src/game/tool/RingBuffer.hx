// This file has been completely decompiled.
package tool;

class RingBuffer {
    public var size: Int;
    public var vector: Array<Dynamic>;
    public var indexStart: Int;
    public var indexEnd: Int;
    public var curIndex: Int;

    public function new(size: Int) {
        this.size = size;
        var var4: Array<Dynamic> = [];
        if (size > 0) {
            var4[size - 1] = null;
        }
        this.vector = var4;
        this.indexStart = 0;
        this.indexEnd = 0;
        this.curIndex = 0;
    }

    public function incrementStart(): Void {
        this.indexStart++;
        var var4: Bool = (this.indexStart : UInt) >= (this.size : UInt);
        if (var4) {
            this.indexStart = 0;
        }
        this.curIndex = this.indexStart;
    }

    public function incrementEnd(): Void {
        this.indexEnd++;
        var var4: Bool = (this.indexEnd : UInt) >= (this.size : UInt);
        if (var4) {
            this.indexEnd = 0;
        }
    }

    public function incrementCurIndex(): Void {
        this.curIndex++;
        var var4: Bool = (this.curIndex : UInt) >= (this.size : UInt);
        if (var4) {
            this.curIndex = 0;
        }
    }

    public function precedes(a: Int, b: Int): Bool {
        var var4: Bool = b == 0;
        if (var4) {
            return a == this.size - 1;
        }
        return a == b - 1;
    }

    public function hasNext(): Bool {
        var r: Bool = this.curIndex != this.indexEnd;
        if (!r) {
            this.curIndex = this.indexStart;
        }
        return r;
    }

    public function next<T>(): T {
        var element: Dynamic = this.vector[this.curIndex];
        this.incrementCurIndex();
        return cast element;
    }

    public function reset(): Void {
        this.curIndex = this.indexStart = this.indexEnd;
    }

    public function push(newElement: Dynamic): Void {
        this.vector[this.indexEnd] = newElement;
        this.incrementEnd();
        var var4: Bool = this.indexEnd == this.indexStart;
        if (var4) {
            this.incrementStart();
            if (this.onBufferFull != null) {
                this.onBufferFull();
            }
        } else {
            if (this.precedes(this.indexEnd, this.indexStart) && this.onBufferFull != null) {
                this.onBufferFull();
            }
        }
    }

    public dynamic function onBufferFull(): Void {
    }
}
