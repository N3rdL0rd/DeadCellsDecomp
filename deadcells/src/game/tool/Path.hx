// This file has been completely decompiled.
package tool;

class Path implements hxbit.Serializable {
    @:s public var length: Int;
    @:s public var data: haxe.ds.Vector<tool.CPoint>;
    @:s public var offset: Int;
    public function new() {
        this.length = this.offset = 0;
        var var4: Array<tool.CPoint> = ([] : Array<tool.CPoint>);
        var4[1] = cast null;
        this.data = cast var4;
        for (i in 0...this.data.length) {
            this.data[i] = new tool.CPoint(0, 0);
        }
    }

    public function grow(): Void {
        var end: Int = this.data.length;
        var var4: Int = end * 2;
        var ndata: Array<tool.CPoint> = ([] : Array<tool.CPoint>);
        if (var4 > 0) {
            ndata[var4 - 1] = cast null;
        }
        for (i in 0...ndata.length) {
            ndata[i] = new tool.CPoint(0, 0);
        }
        for (i in 0...this.data.length) {
            var op: tool.CPoint = this.data[i];
            var np: tool.CPoint = ndata[i];
            np.cx = op.cx;
            np.cy = op.cy;
        }
        this.data = cast ndata;
        if (end < this.offset + this.length) {
            var endItems: Int = end - this.offset;
            for (i in 0...endItems) {
                var np2: tool.CPoint = this.data[this.data.length - endItems + i];
                var op2: tool.CPoint = this.data[this.offset + i];
                np2.cx = op2.cx;
                np2.cy = op2.cy;
            }
            this.offset += this.data.length - end;
        }
    }

}
