package hxbit;

class Schema implements hxbit.Serializable {
    public static var __clid: Int = hxbit.Serializer.registerClass(hxbit.Schema);

    public var isFinal: Bool;
    public var fieldsNames: Array<String>;
    public var fieldsTypes: Array<hxbit.PropTypeDesc>;
    public var __uid: Int;

    public function new() {
        var var8: Int = hxbit.Serializer.SEQ << 24;
        var var11: Int = hxbit.Serializer.UID + 1;
        hxbit.Serializer.UID = var11;
        this.__uid = var8 | var11;
        this.fieldsNames = ([] : Array<String>);
        this.fieldsTypes = ([] : Array<hxbit.PropTypeDesc>);
    }

    public function get_checkSum(): Int {
        var s: hxbit.Serializer = new hxbit.Serializer();
        s.begin();
        var old: Int = this.__uid;
        this.__uid = 0;
        s.addKnownRef(this);
        this.__uid = old;
        var bytes: haxe.io.Bytes = s.end();
        return haxe.crypto.Crc32.make(bytes);
    }

    public function getCLID(): Int {
        return hxbit.Schema.__clid;
    }

    public function serialize(__ctx: hxbit.Serializer): Void {
        var out4: haxe.io.BytesBuffer;
        var b4: hl.Bytes;
        var pos4: Int;
        var out5: haxe.io.BytesBuffer;
        var b5: hl.Bytes;
        var pos5: Int;
        var out6: haxe.io.BytesBuffer;
        var out7: haxe.io.BytesBuffer;
        var b6: hl.Bytes;
        var pos6: Int;
        var ofString2: haxe.io.Bytes;
        var var77: Int;
        var out8: haxe.io.BytesBuffer;
        var b7: hl.Bytes;
        var pos7: Int;
        var out9: haxe.io.BytesBuffer;
        var b8: hl.Bytes;
        var pos8: Int;
        var out10: haxe.io.BytesBuffer;
        var out12: haxe.io.BytesBuffer;
        var b10: hl.Bytes;
        var pos10: Int;
        var out13: haxe.io.BytesBuffer;
        var b11: hl.Bytes;
        var pos11: Int;
        var out14: haxe.io.BytesBuffer;
        var var2: Int = (this.isFinal ? 1 : 0);
        var out2: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
            (@:privateAccess out2.__expand(0));
        }
        var b2: hl.Bytes = (@:privateAccess out2.b);
        var pos2: Int = (@:privateAccess out2.pos);
        @:privateAccess out2.pos = pos2 + 1;
        b2[pos2] = var2;
        var fieldsNames2: Array<String> = cast this.fieldsNames;
        if (fieldsNames2 == null) {
            var out3: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out3.pos) == (@:privateAccess out3.size)) {
                (@:privateAccess out3.__expand(0));
            }
            var b3: hl.Bytes = (@:privateAccess out3.b);
            var pos3: Int = (@:privateAccess out3.pos);
            @:privateAccess out3.pos = pos3 + 1;
            b3[pos3] = 0;
        } else {
            var var33: Int = fieldsNames2.length + 1;
            if (var33 >= 0 && var33 < 128) {
                out4 = __ctx.out;
                if ((@:privateAccess out4.pos) == (@:privateAccess out4.size)) {
                    (@:privateAccess out4.__expand(0));
                }
                b4 = (@:privateAccess out4.b);
                pos4 = (@:privateAccess out4.pos);
                @:privateAccess out4.pos = pos4 + 1;
                b4[pos4] = var33;
            } else {
                out5 = __ctx.out;
                if ((@:privateAccess out5.pos) == (@:privateAccess out5.size)) {
                    (@:privateAccess out5.__expand(0));
                }
                b5 = (@:privateAccess out5.b);
                pos5 = (@:privateAccess out5.pos);
                @:privateAccess out5.pos = pos5 + 1;
                b5[pos5] = 128;
                out6 = __ctx.out;
                if ((@:privateAccess out6.size) < (@:privateAccess out6.pos) + 4) {
                    (@:privateAccess out6.__expand(0));
                }
                (@:privateAccess out6.b).setI32((@:privateAccess out6.pos), var33);
                @:privateAccess out6.pos += 4;
            }
            for (var11 in fieldsNames2) {
                if (var11 == null) {
                    out7 = __ctx.out;
                    if ((@:privateAccess out7.pos) == (@:privateAccess out7.size)) {
                        (@:privateAccess out7.__expand(0));
                    }
                    b6 = (@:privateAccess out7.b);
                    pos6 = (@:privateAccess out7.pos);
                    @:privateAccess out7.pos = pos6 + 1;
                    b6[pos6] = 0;
                } else {
                    ofString2 = haxe.io.Bytes.ofString(var11, null);
                    var77 = ofString2.length + 1;
                    if (var77 >= 0 && var77 < 128) {
                        out8 = __ctx.out;
                        if ((@:privateAccess out8.pos) == (@:privateAccess out8.size)) {
                            (@:privateAccess out8.__expand(0));
                        }
                        b7 = (@:privateAccess out8.b);
                        pos7 = (@:privateAccess out8.pos);
                        @:privateAccess out8.pos = pos7 + 1;
                        b7[pos7] = var77;
                    } else {
                        out9 = __ctx.out;
                        if ((@:privateAccess out9.pos) == (@:privateAccess out9.size)) {
                            (@:privateAccess out9.__expand(0));
                        }
                        b8 = (@:privateAccess out9.b);
                        pos8 = (@:privateAccess out9.pos);
                        @:privateAccess out9.pos = pos8 + 1;
                        b8[pos8] = 128;
                        out10 = __ctx.out;
                        if ((@:privateAccess out10.size) < (@:privateAccess out10.pos) + 4) {
                            (@:privateAccess out10.__expand(0));
                        }
                        (@:privateAccess out10.b).setI32((@:privateAccess out10.pos), var77);
                        @:privateAccess out10.pos += 4;
                    }
                    (@:privateAccess __ctx.out.__add((@:privateAccess ofString2.b), 0, ofString2.length));
                }
            }
        }
        var fieldsTypes2: Array<hxbit.PropTypeDesc> = cast this.fieldsTypes;
        if (fieldsTypes2 == null) {
            var out11: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out11.pos) == (@:privateAccess out11.size)) {
                (@:privateAccess out11.__expand(0));
            }
            var b9: hl.Bytes = (@:privateAccess out11.b);
            var pos9: Int = (@:privateAccess out11.pos);
            @:privateAccess out11.pos = pos9 + 1;
            b9[pos9] = 0;
        } else {
            var var123: Int = fieldsTypes2.length + 1;
            if (var123 >= 0 && var123 < 128) {
                out12 = __ctx.out;
                if ((@:privateAccess out12.pos) == (@:privateAccess out12.size)) {
                    (@:privateAccess out12.__expand(0));
                }
                b10 = (@:privateAccess out12.b);
                pos10 = (@:privateAccess out12.pos);
                @:privateAccess out12.pos = pos10 + 1;
                b10[pos10] = var123;
            } else {
                out13 = __ctx.out;
                if ((@:privateAccess out13.pos) == (@:privateAccess out13.size)) {
                    (@:privateAccess out13.__expand(0));
                }
                b11 = (@:privateAccess out13.b);
                pos11 = (@:privateAccess out13.pos);
                @:privateAccess out13.pos = pos11 + 1;
                b11[pos11] = 128;
                out14 = __ctx.out;
                if ((@:privateAccess out14.size) < (@:privateAccess out14.pos) + 4) {
                    (@:privateAccess out14.__expand(0));
                }
                (@:privateAccess out14.b).setI32((@:privateAccess out14.pos), var123);
                @:privateAccess out14.pos += 4;
            }
            for (var17 in fieldsTypes2) {
                hxbit.enumSer.Macros.Hxbit_PropTypeDesc.doSerialize(__ctx, var17);
            }
        }
    }

    public function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = new hxbit.Schema();
        schema.fieldsNames.push("isFinal");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("fieldsNames");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PArray((hxbit.PropTypeDesc.PString : Dynamic)));
        schema.fieldsNames.push("fieldsTypes");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PArray((hxbit.PropTypeDesc.PEnum("hxbit.PropTypeDesc") : Dynamic)));
        schema.isFinal = hxbit.Serializer.isClassFinal(hxbit.Schema.__clid);
        return schema;
    }

    public function unserializeInit(): Void {
    }

    public function unserialize(__ctx: hxbit.Serializer): Void {
        var var9: Array<String>;
        var input4: haxe.io.Bytes;
        var inPos3: Int;
        var var14: Int;
        var var41: Int;
        var e0: String;
        var var70: Array<hxbit.PropTypeDesc>;
        var e01: hxbit.PropTypeDesc;
        var input2: haxe.io.Bytes = __ctx.input;
        var inPos2: Int = __ctx.inPos;
        __ctx.inPos = inPos2 + 1;
        this.isFinal = input2.get(inPos2) != 0;
        var input3: haxe.io.Bytes = __ctx.input;
        var inPos4: Int = __ctx.inPos;
        var var25: Int = inPos4;
        __ctx.inPos = inPos4 + 1;
        var var27: Int = input3.get(inPos4);
        if (var27 == 128) {
            var27 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        if (var27 == 0) {
            var9 = null;
        } else {
            var9 = ([] : Array<String>);
            var var38: Int = var27 - 1;
            for (var12 in 0...var38) {
                input4 = __ctx.input;
                inPos3 = __ctx.inPos;
                var14 = inPos3;
                __ctx.inPos = inPos3 + 1;
                var41 = input4.get(inPos3);
                if (var41 == 128) {
                    var41 = __ctx.input.getInt32(__ctx.inPos);
                    __ctx.inPos += 4;
                }
                if (var41 == 0) {
                    e0 = null;
                } else {
                    e0 = __ctx.input.getString(__ctx.inPos, var41 - 1, null);
                    __ctx.inPos += var41 - 1;
                }
                var9[var12] = e0;
            }
        }
        this.fieldsNames = var9;
        var input5: haxe.io.Bytes = __ctx.input;
        var inPos5: Int = __ctx.inPos;
        var var58: Int = inPos5;
        __ctx.inPos = inPos5 + 1;
        var var60: Int = input5.get(inPos5);
        if (var60 == 128) {
            var60 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        if (var60 == 0) {
            var70 = null;
        } else {
            var70 = ([] : Array<hxbit.PropTypeDesc>);
            var var76: Int = var60 - 1;
            for (var77 in 0...var76) {
                e01 = hxbit.enumSer.Macros.Hxbit_PropTypeDesc.doUnserialize(__ctx);
                var70[var77] = e01;
            }
        }
        this.fieldsTypes = var70;
    }
}
