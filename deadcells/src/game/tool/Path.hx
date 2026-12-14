// This file has been completely decompiled.
package tool;

class Path implements hxbit.Serializable {
    public static var __clid: Int = hxbit.Serializer.registerClass(tool.Path);

    public var length: Int;
    public var data: Array<tool.CPoint>;
    public var offset: Int;
    public var __uid: Int;

    public function new() {
        var data2: Array<tool.CPoint>;
        var cPoint: tool.CPoint;
        var var14: Int = hxbit.Serializer.SEQ << 24;
        var var17: Int = hxbit.Serializer.UID + 1;
        hxbit.Serializer.UID = var17;
        this.__uid = var14 | var17;
        this.length = this.offset = 0;
        var var4: Array<tool.CPoint> = ([] : Array<tool.CPoint>);
        var4[1] = cast null;
        this.data = var4;
        var dataLength: Int = this.data.length;
        for (i in 0...dataLength) {
            data2 = cast this.data;
            cPoint = new tool.CPoint(0, 0);
            data2[i] = cPoint;
        }
    }

    public function grow(): Void {
        var cPoint: tool.CPoint;
        var op: tool.CPoint;
        var np: tool.CPoint;
        var end: Int = this.data.length;
        var var4: Int = end * 2;
        var var19: Array<tool.CPoint> = ([] : Array<tool.CPoint>);
        if (var4 > 0) {
            var19[var4 - 1] = cast null;
        }
        var ndata: Array<tool.CPoint> = var19;
        var ndataLength: Int = ndata.length;
        for (i in 0...ndataLength) {
            cPoint = new tool.CPoint(0, 0);
            ndata[i] = cPoint;
        }
        var dataLength: Int = this.data.length;
        for (i in 0...dataLength) {
            op = this.data[i];
            np = ndata[i];
            np.cx = op.cx;
            np.cy = op.cy;
        }
        this.data = ndata;
        if (end < this.offset + this.length) {
            var endItems: Int = end - this.offset;
            for (i in 0...endItems) {
                np = this.data[this.data.length - endItems + i];
                op = this.data[this.offset + i];
                np.cx = op.cx;
                np.cy = op.cy;
            }
            this.offset += this.data.length - end;
        }
    }

    public function getCLID(): Int {
        return tool.Path.__clid;
    }

    public function serialize(__ctx: hxbit.Serializer): Void {
        var out6: haxe.io.BytesBuffer;
        var b5: hl.Bytes;
        var pos5: Int;
        var out7: haxe.io.BytesBuffer;
        var b6: hl.Bytes;
        var pos6: Int;
        var out8: haxe.io.BytesBuffer;
        var length2: Int = this.length;
        if (length2 >= 0 && length2 < 128) {
            var out2: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
                (@:privateAccess out2.__expand(0));
            }
            var b2: hl.Bytes = (@:privateAccess out2.b);
            var pos2: Int = (@:privateAccess out2.pos);
            @:privateAccess out2.pos = pos2 + 1;
            b2[pos2] = length2;
        } else {
            var out3: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out3.pos) == (@:privateAccess out3.size)) {
                (@:privateAccess out3.__expand(0));
            }
            var b3: hl.Bytes = (@:privateAccess out3.b);
            var pos3: Int = (@:privateAccess out3.pos);
            @:privateAccess out3.pos = pos3 + 1;
            b3[pos3] = 128;
            var out4: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out4.size) < (@:privateAccess out4.pos) + 4) {
                (@:privateAccess out4.__expand(0));
            }
            (@:privateAccess out4.b).setI32((@:privateAccess out4.pos), length2);
            @:privateAccess out4.pos += 4;
        }
        var data2: Array<tool.CPoint> = cast this.data;
        if (data2 == null) {
            var out5: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out5.pos) == (@:privateAccess out5.size)) {
                (@:privateAccess out5.__expand(0));
            }
            var b4: hl.Bytes = (@:privateAccess out5.b);
            var pos4: Int = (@:privateAccess out5.pos);
            @:privateAccess out5.pos = pos4 + 1;
            b4[pos4] = 0;
        } else {
            var var50: Int = data2.length + 1;
            if (var50 >= 0 && var50 < 128) {
                out6 = __ctx.out;
                if ((@:privateAccess out6.pos) == (@:privateAccess out6.size)) {
                    (@:privateAccess out6.__expand(0));
                }
                b5 = (@:privateAccess out6.b);
                pos5 = (@:privateAccess out6.pos);
                @:privateAccess out6.pos = pos5 + 1;
                b5[pos5] = var50;
            } else {
                out7 = __ctx.out;
                if ((@:privateAccess out7.pos) == (@:privateAccess out7.size)) {
                    (@:privateAccess out7.__expand(0));
                }
                b6 = (@:privateAccess out7.b);
                pos6 = (@:privateAccess out7.pos);
                @:privateAccess out7.pos = pos6 + 1;
                b6[pos6] = 128;
                out8 = __ctx.out;
                if ((@:privateAccess out8.size) < (@:privateAccess out8.pos) + 4) {
                    (@:privateAccess out8.__expand(0));
                }
                (@:privateAccess out8.b).setI32((@:privateAccess out8.pos), var50);
                @:privateAccess out8.pos += 4;
            }
            for (var10 in data2) {
                __ctx.addKnownRef(var10);
            }
        }
        var offset2: Int = this.offset;
        if (offset2 >= 0 && offset2 < 128) {
            var out9: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out9.pos) == (@:privateAccess out9.size)) {
                (@:privateAccess out9.__expand(0));
            }
            var b7: hl.Bytes = (@:privateAccess out9.b);
            var pos7: Int = (@:privateAccess out9.pos);
            @:privateAccess out9.pos = pos7 + 1;
            b7[pos7] = offset2;
        } else {
            var out10: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out10.pos) == (@:privateAccess out10.size)) {
                (@:privateAccess out10.__expand(0));
            }
            var b8: hl.Bytes = (@:privateAccess out10.b);
            var pos8: Int = (@:privateAccess out10.pos);
            @:privateAccess out10.pos = pos8 + 1;
            b8[pos8] = 128;
            var out11: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out11.size) < (@:privateAccess out11.pos) + 4) {
                (@:privateAccess out11.__expand(0));
            }
            (@:privateAccess out11.b).setI32((@:privateAccess out11.pos), offset2);
            @:privateAccess out11.pos += 4;
        }
    }

    public function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = new hxbit.Schema();
        schema.fieldsNames.push("length");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("data");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PVector((hxbit.PropTypeDesc.PSerializable("tool.CPoint") : Dynamic)));
        schema.fieldsNames.push("offset");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.isFinal = hxbit.Serializer.isClassFinal(tool.Path.__clid);
        return schema;
    }

    public function unserializeInit(): Void {
    }

    public function unserialize(__ctx: hxbit.Serializer): Void {
        var var9: Array<tool.CPoint>;
        var e0: tool.CPoint;
        var input2: haxe.io.Bytes = __ctx.input;
        var inPos2: Int = __ctx.inPos;
        var var4: Int = inPos2;
        __ctx.inPos = inPos2 + 1;
        var var23: Int = input2.get(inPos2);
        if (var23 == 128) {
            var23 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.length = var23;
        var input3: haxe.io.Bytes = __ctx.input;
        var inPos3: Int = __ctx.inPos;
        var var32: Int = inPos3;
        __ctx.inPos = inPos3 + 1;
        var var34: Int = input3.get(inPos3);
        if (var34 == 128) {
            var34 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        if (var34 == 0) {
            var9 = null;
        } else {
            var var42: Int = var34 - 1;
            var var44: Array<tool.CPoint> = ([] : Array<tool.CPoint>);
            if (var42 > 0) {
                var44[var42 - 1] = cast null;
            }
            for (var16 in 0...var42) {
                e0 = (cast __ctx.getRef(tool.CPoint, tool.CPoint.__clid) : tool.CPoint);
                var44[var16] = e0;
            }
            var9 = var44;
        }
        this.data = var9;
        var input4: haxe.io.Bytes = __ctx.input;
        var inPos4: Int = __ctx.inPos;
        var var56: Int = inPos4;
        __ctx.inPos = inPos4 + 1;
        var var58: Int = input4.get(inPos4);
        if (var58 == 128) {
            var58 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.offset = var58;
    }
}
