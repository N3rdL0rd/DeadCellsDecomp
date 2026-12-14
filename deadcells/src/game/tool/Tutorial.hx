// This file has been completely decompiled.
package tool;

class Tutorial implements hxbit.Serializable {
    public static var __clid: Int = hxbit.Serializer.registerClass(tool.Tutorial);

    public var dones: haxe.ds.StringMap<Bool>;
    public var current: String;
    public var lastT: Float;
    public var __uid: Int;

    public function new() {
        var var6: Int = hxbit.Serializer.SEQ << 24;
        var var9: Int = hxbit.Serializer.UID + 1;
        hxbit.Serializer.UID = var9;
        this.__uid = var6 | var9;
        this.lastT = 0.0;
        this.reset();
    }

    public function reset(): Void {
        this.dones = new haxe.ds.StringMap<Bool>();
        this.init();
    }

    public function onReload(): Void {
        this.init();
    }

    public function prepareSave(): Bool {
        return true;
    }

    public function init(): Void {
        this.lastT = 0.0;
        this.current = null;
    }

    public function cancel(id: String): Void {
        if (id == null || this.current == id) {
            this.current = null;
            this.lastT = Sys.time();
        }
    }

    public function tryToStart(id: String): Bool {
        if (!this.dones.exists(id) && this.current == null && !(Sys.time() - this.lastT < 0.33)) {
            this.current = id;
            return true;
        }
        return false;
    }

    public function complete(id: String, force: Bool = false): Bool {
        if (this.current == id) {
            this.dones.set(this.current, true);
            this.current = null;
            this.lastT = Sys.time();
            return true;
        }
        if (force) {
            this.dones.set(id, true);
            return true;
        }
        return false;
    }

    public function getCLID(): Int {
        return tool.Tutorial.__clid;
    }

    public function serialize(__ctx: hxbit.Serializer): Void {
        var out3: haxe.io.BytesBuffer;
        var b3: hl.Bytes;
        var pos3: Int;
        var out4: haxe.io.BytesBuffer;
        var b4: hl.Bytes;
        var pos4: Int;
        var out5: haxe.io.BytesBuffer;
        var out6: haxe.io.BytesBuffer;
        var b5: hl.Bytes;
        var pos5: Int;
        var ofString2: haxe.io.Bytes;
        var var76: Int;
        var out7: haxe.io.BytesBuffer;
        var b6: hl.Bytes;
        var pos6: Int;
        var out8: haxe.io.BytesBuffer;
        var b7: hl.Bytes;
        var pos7: Int;
        var out9: haxe.io.BytesBuffer;
        var var112: Int;
        var out10: haxe.io.BytesBuffer;
        var b8: hl.Bytes;
        var pos8: Int;
        var dones2: haxe.ds.StringMap<Bool> = this.dones;
        if (dones2 == null) {
            var out2: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
                (@:privateAccess out2.__expand(0));
            }
            var b2: hl.Bytes = (@:privateAccess out2.b);
            var pos2: Int = (@:privateAccess out2.pos);
            @:privateAccess out2.pos = pos2 + 1;
            b2[pos2] = 0;
        } else {
            var var9: Array<String> = ([] : Array<String>);
            var keys2: { function hasNext(): Bool; function next(): String; } = dones2.keys();
            while (keys2.hasNext()) {
                var9.push(keys2.next());
            }
            var var30: Int = var9.length + 1;
            if (var30 >= 0 && var30 < 128) {
                out3 = __ctx.out;
                if ((@:privateAccess out3.pos) == (@:privateAccess out3.size)) {
                    (@:privateAccess out3.__expand(0));
                }
                b3 = (@:privateAccess out3.b);
                pos3 = (@:privateAccess out3.pos);
                @:privateAccess out3.pos = pos3 + 1;
                b3[pos3] = var30;
            } else {
                out4 = __ctx.out;
                if ((@:privateAccess out4.pos) == (@:privateAccess out4.size)) {
                    (@:privateAccess out4.__expand(0));
                }
                b4 = (@:privateAccess out4.b);
                pos4 = (@:privateAccess out4.pos);
                @:privateAccess out4.pos = pos4 + 1;
                b4[pos4] = 128;
                out5 = __ctx.out;
                if ((@:privateAccess out5.size) < (@:privateAccess out5.pos) + 4) {
                    (@:privateAccess out5.__expand(0));
                }
                (@:privateAccess out5.b).setI32((@:privateAccess out5.pos), var30);
                @:privateAccess out5.pos += 4;
            }
            for (var63 in var9) {
                if (var63 == null) {
                    out6 = __ctx.out;
                    if ((@:privateAccess out6.pos) == (@:privateAccess out6.size)) {
                        (@:privateAccess out6.__expand(0));
                    }
                    b5 = (@:privateAccess out6.b);
                    pos5 = (@:privateAccess out6.pos);
                    @:privateAccess out6.pos = pos5 + 1;
                    b5[pos5] = 0;
                } else {
                    ofString2 = haxe.io.Bytes.ofString(var63, null);
                    var76 = ofString2.length + 1;
                    if (var76 >= 0 && var76 < 128) {
                        out7 = __ctx.out;
                        if ((@:privateAccess out7.pos) == (@:privateAccess out7.size)) {
                            (@:privateAccess out7.__expand(0));
                        }
                        b6 = (@:privateAccess out7.b);
                        pos6 = (@:privateAccess out7.pos);
                        @:privateAccess out7.pos = pos6 + 1;
                        b6[pos6] = var76;
                    } else {
                        out8 = __ctx.out;
                        if ((@:privateAccess out8.pos) == (@:privateAccess out8.size)) {
                            (@:privateAccess out8.__expand(0));
                        }
                        b7 = (@:privateAccess out8.b);
                        pos7 = (@:privateAccess out8.pos);
                        @:privateAccess out8.pos = pos7 + 1;
                        b7[pos7] = 128;
                        out9 = __ctx.out;
                        if ((@:privateAccess out9.size) < (@:privateAccess out9.pos) + 4) {
                            (@:privateAccess out9.__expand(0));
                        }
                        (@:privateAccess out9.b).setI32((@:privateAccess out9.pos), var76);
                        @:privateAccess out9.pos += 4;
                    }
                    (@:privateAccess __ctx.out.__add((@:privateAccess ofString2.b), 0, ofString2.length));
                }
                var112 = (cast(dones2.get(var63), Bool) ? 1 : 0);
                out10 = __ctx.out;
                if ((@:privateAccess out10.pos) == (@:privateAccess out10.size)) {
                    (@:privateAccess out10.__expand(0));
                }
                b8 = (@:privateAccess out10.b);
                pos8 = (@:privateAccess out10.pos);
                @:privateAccess out10.pos = pos8 + 1;
                b8[pos8] = var112;
            }
        }
    }

    public function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = new hxbit.Schema();
        schema.fieldsNames.push("dones");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PMap((hxbit.PropTypeDesc.PString : Dynamic), (hxbit.PropTypeDesc.PBool : Dynamic)));
        schema.isFinal = hxbit.Serializer.isClassFinal(tool.Tutorial.__clid);
        return schema;
    }

    public function unserializeInit(): Void {
        this.lastT = 0.0;
    }

    public function unserialize(__ctx: hxbit.Serializer): Void {
        var var8: haxe.ds.StringMap<Bool>;
        var input3: haxe.io.Bytes;
        var inPos3: Int;
        var var27: Int;
        var var29: Int;
        var k0: String;
        var input4: haxe.io.Bytes;
        var inPos4: Int;
        var var44: Int;
        var get2: Int;
        var v0: Bool;
        var input2: haxe.io.Bytes = __ctx.input;
        var inPos2: Int = __ctx.inPos;
        var var5: Int = inPos2;
        __ctx.inPos = inPos2 + 1;
        var var16: Int = input2.get(inPos2);
        if (var16 == 128) {
            var16 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        var var23: Int = var16;
        if (var16 == 0) {
            var8 = null;
        } else {
            var8 = new haxe.ds.StringMap<Bool>();
            while (true) {
                var23--;
                if (var23 <= 0) {
                    break;
                }
                input3 = __ctx.input;
                inPos3 = __ctx.inPos;
                var27 = inPos3;
                __ctx.inPos = inPos3 + 1;
                var29 = input3.get(inPos3);
                if (var29 == 128) {
                    var29 = __ctx.input.getInt32(__ctx.inPos);
                    __ctx.inPos += 4;
                }
                if (var29 == 0) {
                    k0 = null;
                } else {
                    k0 = __ctx.input.getString(__ctx.inPos, var29 - 1, null);
                    __ctx.inPos += var29 - 1;
                }
                input4 = __ctx.input;
                inPos4 = __ctx.inPos;
                var44 = inPos4;
                __ctx.inPos = inPos4 + 1;
                get2 = input4.get(inPos4);
                v0 = get2 != 0;
                var8.set(k0, v0);
            }
        }
        this.dones = var8;
    }
}
