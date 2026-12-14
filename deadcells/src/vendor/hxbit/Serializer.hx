package hxbit;

class Serializer {
    public static var UID: Int = 0;
    public static var SEQ: Int = 0;
    public static var CLASSES: Array<Class<Dynamic>> = [];
    public static var CL_BYID: Array<Class<Dynamic>> = null;
    public static var CLIDS: Array<Int> = null;
    public static var ENUM_CLASSES: haxe.ds.StringMap<Class<Dynamic>> = new haxe.ds.StringMap();

    public var refs: haxe.ds.IntMap<Dynamic>;
    public var remapObjs: haxe.ds.ObjectMap<Dynamic,Int>;
    public var newObjects: Array<hxbit.Serializable>;
    public var out: haxe.io.BytesBuffer;
    public var input: haxe.io.Bytes;
    public var inPos: Int;
    public var usedClasses: Array<Dynamic>;
    public var convert: Array<hxbit.Convert>;
    public var mapIndexes: Array<Int>;
    public var knownStructs: Array<{ function customUnserialize(a0: hxbit.Serializer): Void; function customSerialize(a0: hxbit.Serializer): Void; }>;

    public function new() {
        this.usedClasses = [];
        if (hxbit.Serializer.CLIDS == null) {
            hxbit.Serializer.initClassIDS();
        }
    }

    public static function isClassFinal(index: Int): Bool {
        return hxbit.Serializer.CLIDS[index] == 0;
    }

    public static function initClassIDS(): Void {
        var c: Class<Dynamic>;
        var superClass: Class<Dynamic>;
        var idx: Int;
        var var70: Int;
        var var23: String;
        var var74: Int;
        var var24: Int;
        var cid: Int;
        var var128: Array<Class<Dynamic>>;
        var cl: Array<Class<Dynamic>> = cast hxbit.Serializer.CLASSES;
        var var3: Array<Array<Int>> = ([] : Array<Array<Int>>);
        var c: Class<Dynamic> = null;
        for (c_it in cl) {
            c = c_it;
            var3.push(([] : Array<Int>));
        }
        var subClasses: Array<Array<Int>> = var3;
        var isSub: Array<Dynamic> = [];
        var clLength: Int = cl.length;
        for (i in 0...clLength) {
            c = cl[i];
            while (true) {
                superClass = Type.getSuperClass(c);
                c = superClass;
                if (c == null) {
                    break;
                }
                idx = cl.indexOf(superClass, null);
                if (idx < 0) {
                    break;
                }
                subClasses[idx].push(i);
                isSub[i] = true;
            }
        }
        var var57: Array<Int> = ([] : Array<Int>);
        var length2: Int = hxbit.Serializer.CLASSES.length;
        for (i in 0...length2) {
            if (subClasses[i].length == 0) {
                if (!isSub[i]) {
                    var70 = 0;
                } else {
                    var23 = Type.getClassName(cl[i]);
                    var74 = 1;
                    var24 = var23.length;
                    for (var26 in 0...var24) {
                        var74 = Std.int(var74 * 223 + (@:privateAccess var23.bytes).getUI16(var26 << 1));
                    }
                    var70 = 1 + ((var74 & 1073741823) : Int) % 65423;
                }
            } else {
                var23 = Type.getClassName(cl[i]);
                var74 = 1;
                var24 = var23.length;
                for (var26 in 0...var24) {
                    var74 = Std.int(var74 * 223 + (@:privateAccess var23.bytes).getUI16(var26 << 1));
                }
                var70 = 1 + ((var74 & 1073741823) : Int) % 65423;
            }
            var57.push(var70);
        }
        hxbit.Serializer.CLIDS = var57;
        hxbit.Serializer.CL_BYID = ([] : Array<Class<Dynamic>>);
        var length3: Int = hxbit.Serializer.CLIDS.length;
        for (i in 0...length3) {
            cid = hxbit.Serializer.CLIDS[i];
            if (cid == 0) {
                continue;
            }
            if (hxbit.Serializer.CL_BYID[cid] != null) {
                throw 'Conflicting CLID between ${Type.getClassName(hxbit.Serializer.CL_BYID[cid])} and ${Type.getClassName(cl[i])}';
            }
            var128 = cast hxbit.Serializer.CL_BYID;
            var128[cid] = cl[i];
        }
    }

    public static function registerClass(c: Class<Dynamic>): Int {
        if (hxbit.Serializer.CLIDS != null) {
            throw "Too late to register class";
        }
        var idx: Int = hxbit.Serializer.CLASSES.length;
        hxbit.Serializer.CLASSES.push(c);
        return idx;
    }

    public static function resetCounters(): Void {
        hxbit.Serializer.UID = 0;
        hxbit.Serializer.SEQ = 0;
    }

    public function set_remapIds(b: Bool): Bool {
        var var2: haxe.ds.ObjectMap<Dynamic,Int>;
        if (b) {
            var2 = new haxe.ds.ObjectMap<Dynamic,Int>();
        } else {
            var2 = null;
        }
        this.remapObjs = var2;
        return b;
    }

    public function remap(s: hxbit.Serializable): Void {
        if (this.remapObjs.exists(s)) {
            return;
        }
        this.remapObjs.set(s, s.__uid);
        var var11: Int = hxbit.Serializer.SEQ << 24;
        var var14: Int = hxbit.Serializer.UID + 1;
        hxbit.Serializer.UID = var14;
        s.__uid = var11 | var14;
    }

    public function begin(): Void {
        this.out = new haxe.io.BytesBuffer();
        this.refs = new haxe.ds.IntMap<Dynamic>();
        this.knownStructs = ([] : Array<{ function customUnserialize(a0: hxbit.Serializer): Void; function customSerialize(a0: hxbit.Serializer): Void; }>);
    }

    public function end(): haxe.io.Bytes {
        var bytes: haxe.io.Bytes = this.out.getBytes();
        this.out = null;
        this.refs = null;
        this.knownStructs = null;
        return bytes;
    }

    public function setInput(data: haxe.io.Bytes, pos: Int): Void {
        this.input = data;
        this.inPos = pos;
        if (this.refs == null) {
            this.refs = new haxe.ds.IntMap<Dynamic>();
        }
        if (this.knownStructs == null) {
            this.knownStructs = ([] : Array<{ function customUnserialize(a0: hxbit.Serializer): Void; function customSerialize(a0: hxbit.Serializer): Void; }>);
        }
    }

    public function getDynamic(): Dynamic {
        var i: Int;
        var input5: haxe.io.Bytes;
        var inPos3: Int;
        var var17: Int;
        var var65: Int;
        var var73: String;
        var var93: String;
        var var27: haxe.io.Bytes;
        var input2: haxe.io.Bytes = this.input;
        var inPos2: Int = this.inPos;
        var var3: Int = inPos2;
        this.inPos = inPos2 + 1;
        var x: Int = input2.get(inPos2);
        switch (x) {
            case 0:
                return null;
            case 1:
                return false;
            case 2:
                return true;
            case 3:
                var input3: haxe.io.Bytes = this.input;
                var inPos4: Int = this.inPos;
                var var35: Int = inPos4;
                this.inPos = inPos4 + 1;
                var var37: Int = input3.get(inPos4);
                if (var37 == 128) {
                    var37 = this.input.getInt32(this.inPos);
                    this.inPos += 4;
                }
                return var37;
            case 4:
                var float: Float = this.input.getFloat(this.inPos);
                this.inPos += 4;
                return float;
            case 5:
                var o: Dynamic = {};
                i = 0;
                var input4: haxe.io.Bytes = this.input;
                var inPos5: Int = this.inPos;
                var var53: Int = inPos5;
                this.inPos = inPos5 + 1;
                var var55: Int = input4.get(inPos5);
                if (var55 == 128) {
                    var55 = this.input.getInt32(this.inPos);
                    this.inPos += 4;
                }
                while (i < var55) {
                    i++;
                    input5 = this.input;
                    inPos3 = this.inPos;
                    var17 = inPos3;
                    this.inPos = inPos3 + 1;
                    var65 = input5.get(inPos3);
                    if (var65 == 128) {
                        var65 = this.input.getInt32(this.inPos);
                        this.inPos += 4;
                    }
                    if (var65 == 0) {
                        var73 = null;
                    } else {
                        var73 = this.input.getString(this.inPos, var65 - 1, null);
                        this.inPos += var65 - 1;
                    }
                    Reflect.setField(o, var73, this.getDynamic());
                }
                return o;
            case 6:
                var input6: haxe.io.Bytes = this.input;
                var inPos6: Int = this.inPos;
                var var81: Int = inPos6;
                this.inPos = inPos6 + 1;
                var var83: Int = input6.get(inPos6);
                if (var83 == 128) {
                    var83 = this.input.getInt32(this.inPos);
                    this.inPos += 4;
                }
                if (var83 == 0) {
                    var93 = null;
                } else {
                    var93 = this.input.getString(this.inPos, var83 - 1, null);
                    this.inPos += var83 - 1;
                }
                return var93;
            case 7:
                var var22: Array<Dynamic> = [];
                i = 0;
                var input7: haxe.io.Bytes = this.input;
                var inPos7: Int = this.inPos;
                var var104: Int = inPos7;
                this.inPos = inPos7 + 1;
                var var106: Int = input7.get(inPos7);
                if (var106 == 128) {
                    var106 = this.input.getInt32(this.inPos);
                    this.inPos += 4;
                }
                while (i < var106) {
                    i++;
                    var22.push(this.getDynamic());
                }
                return var22;
            case 8:
                var input8: haxe.io.Bytes = this.input;
                var inPos8: Int = this.inPos;
                var var119: Int = inPos8;
                this.inPos = inPos8 + 1;
                var var121: Int = input8.get(inPos8);
                if (var121 == 128) {
                    var121 = this.input.getInt32(this.inPos);
                    this.inPos += 4;
                }
                if (var121 == 0) {
                    var27 = null;
                } else {
                    var27 = this.input.sub(this.inPos, var121 - 1);
                    this.inPos += var121 - 1;
                }
                return var27;
            default:
                throw "Invalid dynamic prefix " + x;
        }
    }

    public function addDynamic(v: Dynamic): Void {
        var out4: haxe.io.BytesBuffer;
        var b4: hl.Bytes;
        var pos4: Int;
        var out5: haxe.io.BytesBuffer;
        var b5: hl.Bytes;
        var pos5: Int;
        var out6: haxe.io.BytesBuffer;
        var bytesAlignBuffer: hl.Bytes;
        var out11: haxe.io.BytesBuffer;
        var b9: hl.Bytes;
        var pos9: Int;
        var out12: haxe.io.BytesBuffer;
        var b10: hl.Bytes;
        var pos10: Int;
        var out13: haxe.io.BytesBuffer;
        var f: String;
        var out14: haxe.io.BytesBuffer;
        var b11: hl.Bytes;
        var pos11: Int;
        var ofString2: haxe.io.Bytes;
        var var167: Int;
        var out15: haxe.io.BytesBuffer;
        var b12: hl.Bytes;
        var pos12: Int;
        var out16: haxe.io.BytesBuffer;
        var b13: hl.Bytes;
        var pos13: Int;
        var out17: haxe.io.BytesBuffer;
        var out27: haxe.io.BytesBuffer;
        var b21: hl.Bytes;
        var pos21: Int;
        var var315: haxe.io.Bytes;
        var out28: haxe.io.BytesBuffer;
        var b22: hl.Bytes;
        var pos22: Int;
        var var327: Int;
        var out29: haxe.io.BytesBuffer;
        var b23: hl.Bytes;
        var pos23: Int;
        var out30: haxe.io.BytesBuffer;
        var b24: hl.Bytes;
        var pos24: Int;
        var out31: haxe.io.BytesBuffer;
        var out22: haxe.io.BytesBuffer;
        var b17: hl.Bytes;
        var pos17: Int;
        var var257: String;
        var out23: haxe.io.BytesBuffer;
        var b18: hl.Bytes;
        var pos18: Int;
        var ofString3: haxe.io.Bytes;
        var var271: Int;
        var out24: haxe.io.BytesBuffer;
        var b19: hl.Bytes;
        var pos19: Int;
        var out25: haxe.io.BytesBuffer;
        var b20: hl.Bytes;
        var pos20: Int;
        var out26: haxe.io.BytesBuffer;
        var out18: haxe.io.BytesBuffer;
        var b14: hl.Bytes;
        var pos14: Int;
        var a: Array<Dynamic>;
        var length2: Int;
        var out19: haxe.io.BytesBuffer;
        var b15: hl.Bytes;
        var pos15: Int;
        var out20: haxe.io.BytesBuffer;
        var b16: hl.Bytes;
        var pos16: Int;
        var out21: haxe.io.BytesBuffer;
        if (v == null) {
            var out2: haxe.io.BytesBuffer = this.out;
            if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
                (@:privateAccess out2.__expand(0));
            }
            var b2: hl.Bytes = (@:privateAccess out2.b);
            var pos2: Int = (@:privateAccess out2.pos);
            @:privateAccess out2.pos = pos2 + 1;
            b2[pos2] = 0;
            return;
        }
        var t: Type.ValueType = Type.typeof(v);
        switch (t) {
            case TInt:
                var out3: haxe.io.BytesBuffer = this.out;
                if ((@:privateAccess out3.pos) == (@:privateAccess out3.size)) {
                    (@:privateAccess out3.__expand(0));
                }
                var b3: hl.Bytes = (@:privateAccess out3.b);
                var pos3: Int = (@:privateAccess out3.pos);
                @:privateAccess out3.pos = pos3 + 1;
                b3[pos3] = 3;
                var var42: Int = cast(v, Int);
                if (var42 >= 0 && var42 < 128) {
                    out4 = this.out;
                    if ((@:privateAccess out4.pos) == (@:privateAccess out4.size)) {
                        (@:privateAccess out4.__expand(0));
                    }
                    b4 = (@:privateAccess out4.b);
                    pos4 = (@:privateAccess out4.pos);
                    @:privateAccess out4.pos = pos4 + 1;
                    b4[pos4] = var42;
                } else {
                    out5 = this.out;
                    if ((@:privateAccess out5.pos) == (@:privateAccess out5.size)) {
                        (@:privateAccess out5.__expand(0));
                    }
                    b5 = (@:privateAccess out5.b);
                    pos5 = (@:privateAccess out5.pos);
                    @:privateAccess out5.pos = pos5 + 1;
                    b5[pos5] = 128;
                    out6 = this.out;
                    if ((@:privateAccess out6.size) < (@:privateAccess out6.pos) + 4) {
                        (@:privateAccess out6.__expand(0));
                    }
                    (@:privateAccess out6.b).setI32((@:privateAccess out6.pos), var42);
                    @:privateAccess out6.pos += 4;
                }
            case TFloat:
                var out7: haxe.io.BytesBuffer = this.out;
                if ((@:privateAccess out7.pos) == (@:privateAccess out7.size)) {
                    (@:privateAccess out7.__expand(0));
                }
                var b6: hl.Bytes = (@:privateAccess out7.b);
                var pos6: Int = (@:privateAccess out7.pos);
                @:privateAccess out7.pos = pos6 + 1;
                b6[pos6] = 4;
                var var14: Float = cast(v, Float);
                var out8: haxe.io.BytesBuffer = this.out;
                if ((@:privateAccess out8.size) < (@:privateAccess out8.pos) + 4) {
                    (@:privateAccess out8.__expand(0));
                }
                if ((@:privateAccess out8.pos) & 3 == 0) {
                    (@:privateAccess out8.b).setF32((@:privateAccess out8.pos), var14);
                } else {
                    bytesAlignBuffer = (@:privateAccess haxe.io.Bytes.alignBuffer);
                    bytesAlignBuffer.setF32(0, var14);
                    ((@:privateAccess out8.b)).blit((@:privateAccess out8.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
                }
                @:privateAccess out8.pos += 4;
            case TBool:
                var var104: Int = (cast(v, Bool) ? 2 : 1);
                var out9: haxe.io.BytesBuffer = this.out;
                if ((@:privateAccess out9.pos) == (@:privateAccess out9.size)) {
                    (@:privateAccess out9.__expand(0));
                }
                var b7: hl.Bytes = (@:privateAccess out9.b);
                var pos7: Int = (@:privateAccess out9.pos);
                @:privateAccess out9.pos = pos7 + 1;
                b7[pos7] = var104;
            case TObject:
                var fields: Array<String> = Reflect.fields(v);
                var out10: haxe.io.BytesBuffer = this.out;
                if ((@:privateAccess out10.pos) == (@:privateAccess out10.size)) {
                    (@:privateAccess out10.__expand(0));
                }
                var b8: hl.Bytes = (@:privateAccess out10.b);
                var pos8: Int = (@:privateAccess out10.pos);
                @:privateAccess out10.pos = pos8 + 1;
                b8[pos8] = 5;
                var fieldsLength: Int = fields.length;
                if (fieldsLength >= 0 && fieldsLength < 128) {
                    out11 = this.out;
                    if ((@:privateAccess out11.pos) == (@:privateAccess out11.size)) {
                        (@:privateAccess out11.__expand(0));
                    }
                    b9 = (@:privateAccess out11.b);
                    pos9 = (@:privateAccess out11.pos);
                    @:privateAccess out11.pos = pos9 + 1;
                    b9[pos9] = fieldsLength;
                } else {
                    out12 = this.out;
                    if ((@:privateAccess out12.pos) == (@:privateAccess out12.size)) {
                        (@:privateAccess out12.__expand(0));
                    }
                    b10 = (@:privateAccess out12.b);
                    pos10 = (@:privateAccess out12.pos);
                    @:privateAccess out12.pos = pos10 + 1;
                    b10[pos10] = 128;
                    out13 = this.out;
                    if ((@:privateAccess out13.size) < (@:privateAccess out13.pos) + 4) {
                        (@:privateAccess out13.__expand(0));
                    }
                    (@:privateAccess out13.b).setI32((@:privateAccess out13.pos), fieldsLength);
                    @:privateAccess out13.pos += 4;
                }
                var var153: Int = 0;
                while (true) {
                    if (var153 >= fields.length) {
                        break;
                    }
                    f = fields[var153];
                    var153++;
                    if (f == null) {
                        out14 = this.out;
                        if ((@:privateAccess out14.pos) == (@:privateAccess out14.size)) {
                            (@:privateAccess out14.__expand(0));
                        }
                        b11 = (@:privateAccess out14.b);
                        pos11 = (@:privateAccess out14.pos);
                        @:privateAccess out14.pos = pos11 + 1;
                        b11[pos11] = 0;
                    } else {
                        ofString2 = haxe.io.Bytes.ofString(f, null);
                        var167 = ofString2.length + 1;
                        if (var167 >= 0 && var167 < 128) {
                            out15 = this.out;
                            if ((@:privateAccess out15.pos) == (@:privateAccess out15.size)) {
                                (@:privateAccess out15.__expand(0));
                            }
                            b12 = (@:privateAccess out15.b);
                            pos12 = (@:privateAccess out15.pos);
                            @:privateAccess out15.pos = pos12 + 1;
                            b12[pos12] = var167;
                        } else {
                            out16 = this.out;
                            if ((@:privateAccess out16.pos) == (@:privateAccess out16.size)) {
                                (@:privateAccess out16.__expand(0));
                            }
                            b13 = (@:privateAccess out16.b);
                            pos13 = (@:privateAccess out16.pos);
                            @:privateAccess out16.pos = pos13 + 1;
                            b13[pos13] = 128;
                            out17 = this.out;
                            if ((@:privateAccess out17.size) < (@:privateAccess out17.pos) + 4) {
                                (@:privateAccess out17.__expand(0));
                            }
                            (@:privateAccess out17.b).setI32((@:privateAccess out17.pos), var167);
                            @:privateAccess out17.pos += 4;
                        }
                        (@:privateAccess this.out.__add((@:privateAccess ofString2.b), 0, ofString2.length));
                    }
                    this.addDynamic(Reflect.field(v, f));
                }
            case TClass(c):
                if (c != hl.types.ArrayBase) {
                    if (c != String) {
                        if (c != haxe.io.Bytes) {
                            throw "Unsupported dynamic " + Std.string(c);
                        }
                        out27 = this.out;
                        if ((@:privateAccess out27.pos) == (@:privateAccess out27.size)) {
                            (@:privateAccess out27.__expand(0));
                        }
                        b21 = (@:privateAccess out27.b);
                        pos21 = (@:privateAccess out27.pos);
                        @:privateAccess out27.pos = pos21 + 1;
                        b21[pos21] = 8;
                        var315 = v;
                        if (var315 == null) {
                            out28 = this.out;
                            if ((@:privateAccess out28.pos) == (@:privateAccess out28.size)) {
                                (@:privateAccess out28.__expand(0));
                            }
                            b22 = (@:privateAccess out28.b);
                            pos22 = (@:privateAccess out28.pos);
                            @:privateAccess out28.pos = pos22 + 1;
                            b22[pos22] = 0;
                        } else {
                            var327 = var315.length + 1;
                            if (var327 >= 0 && var327 < 128) {
                                out29 = this.out;
                                if ((@:privateAccess out29.pos) == (@:privateAccess out29.size)) {
                                    (@:privateAccess out29.__expand(0));
                                }
                                b23 = (@:privateAccess out29.b);
                                pos23 = (@:privateAccess out29.pos);
                                @:privateAccess out29.pos = pos23 + 1;
                                b23[pos23] = var327;
                            } else {
                                out30 = this.out;
                                if ((@:privateAccess out30.pos) == (@:privateAccess out30.size)) {
                                    (@:privateAccess out30.__expand(0));
                                }
                                b24 = (@:privateAccess out30.b);
                                pos24 = (@:privateAccess out30.pos);
                                @:privateAccess out30.pos = pos24 + 1;
                                b24[pos24] = 128;
                                out31 = this.out;
                                if ((@:privateAccess out31.size) < (@:privateAccess out31.pos) + 4) {
                                    (@:privateAccess out31.__expand(0));
                                }
                                (@:privateAccess out31.b).setI32((@:privateAccess out31.pos), var327);
                                @:privateAccess out31.pos += 4;
                            }
                            (@:privateAccess this.out.__add((@:privateAccess var315.b), 0, var315.length));
                        }
                    } else {
                        out22 = this.out;
                        if ((@:privateAccess out22.pos) == (@:privateAccess out22.size)) {
                            (@:privateAccess out22.__expand(0));
                        }
                        b17 = (@:privateAccess out22.b);
                        pos17 = (@:privateAccess out22.pos);
                        @:privateAccess out22.pos = pos17 + 1;
                        b17[pos17] = 6;
                        if (v == null) {
                            var257 = null;
                        } else {
                            var257 = Std.string(v);
                        }
                        if (var257 == null) {
                            out23 = this.out;
                            if ((@:privateAccess out23.pos) == (@:privateAccess out23.size)) {
                                (@:privateAccess out23.__expand(0));
                            }
                            b18 = (@:privateAccess out23.b);
                            pos18 = (@:privateAccess out23.pos);
                            @:privateAccess out23.pos = pos18 + 1;
                            b18[pos18] = 0;
                        } else {
                            ofString3 = haxe.io.Bytes.ofString(var257, null);
                            var271 = ofString3.length + 1;
                            if (var271 >= 0 && var271 < 128) {
                                out24 = this.out;
                                if ((@:privateAccess out24.pos) == (@:privateAccess out24.size)) {
                                    (@:privateAccess out24.__expand(0));
                                }
                                b19 = (@:privateAccess out24.b);
                                pos19 = (@:privateAccess out24.pos);
                                @:privateAccess out24.pos = pos19 + 1;
                                b19[pos19] = var271;
                            } else {
                                out25 = this.out;
                                if ((@:privateAccess out25.pos) == (@:privateAccess out25.size)) {
                                    (@:privateAccess out25.__expand(0));
                                }
                                b20 = (@:privateAccess out25.b);
                                pos20 = (@:privateAccess out25.pos);
                                @:privateAccess out25.pos = pos20 + 1;
                                b20[pos20] = 128;
                                out26 = this.out;
                                if ((@:privateAccess out26.size) < (@:privateAccess out26.pos) + 4) {
                                    (@:privateAccess out26.__expand(0));
                                }
                                (@:privateAccess out26.b).setI32((@:privateAccess out26.pos), var271);
                                @:privateAccess out26.pos += 4;
                            }
                            (@:privateAccess this.out.__add((@:privateAccess ofString3.b), 0, ofString3.length));
                        }
                    }
                } else {
                    out18 = this.out;
                    if ((@:privateAccess out18.pos) == (@:privateAccess out18.size)) {
                        (@:privateAccess out18.__expand(0));
                    }
                    b14 = (@:privateAccess out18.b);
                    pos14 = (@:privateAccess out18.pos);
                    @:privateAccess out18.pos = pos14 + 1;
                    b14[pos14] = 7;
                    a = v;
                    length2 = a.length;
                    if (length2 >= 0 && length2 < 128) {
                        out19 = this.out;
                        if ((@:privateAccess out19.pos) == (@:privateAccess out19.size)) {
                            (@:privateAccess out19.__expand(0));
                        }
                        b15 = (@:privateAccess out19.b);
                        pos15 = (@:privateAccess out19.pos);
                        @:privateAccess out19.pos = pos15 + 1;
                        b15[pos15] = length2;
                    } else {
                        out20 = this.out;
                        if ((@:privateAccess out20.pos) == (@:privateAccess out20.size)) {
                            (@:privateAccess out20.__expand(0));
                        }
                        b16 = (@:privateAccess out20.b);
                        pos16 = (@:privateAccess out20.pos);
                        @:privateAccess out20.pos = pos16 + 1;
                        b16[pos16] = 128;
                        out21 = this.out;
                        if ((@:privateAccess out21.size) < (@:privateAccess out21.pos) + 4) {
                            (@:privateAccess out21.__expand(0));
                        }
                        (@:privateAccess out21.b).setI32((@:privateAccess out21.pos), length2);
                        @:privateAccess out21.pos += 4;
                    }
                    for (v1 in a) {
                        this.addDynamic(v1);
                    }
                }
            default:
                throw "Unsupported dynamic " + Std.string(t);
        }
    }

    public function addStruct(s: { function customUnserialize(a0: hxbit.Serializer): Void; function customSerialize(a0: hxbit.Serializer): Void; }): Void {
        var c: hxbit.Serializable;
        var out5: haxe.io.BytesBuffer;
        var b5: hl.Bytes;
        var pos5: Int;
        var out6: haxe.io.BytesBuffer;
        var b6: hl.Bytes;
        var pos6: Int;
        var out7: haxe.io.BytesBuffer;
        var out10: haxe.io.BytesBuffer;
        var b9: hl.Bytes;
        var pos9: Int;
        var out11: haxe.io.BytesBuffer;
        var b10: hl.Bytes;
        var pos10: Int;
        var out12: haxe.io.BytesBuffer;
        if (s == null) {
            var out2: haxe.io.BytesBuffer = this.out;
            if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
                (@:privateAccess out2.__expand(0));
            }
            var b2: hl.Bytes = (@:privateAccess out2.b);
            var pos2: Int = (@:privateAccess out2.pos);
            @:privateAccess out2.pos = pos2 + 1;
            b2[pos2] = 0;
            return;
        }
        if (Std.is(s, hxbit.Serializable)) {
            c = cast s;
        } else {
            c = null;
        }
        if (c != null) {
            var out3: haxe.io.BytesBuffer = this.out;
            if ((@:privateAccess out3.pos) == (@:privateAccess out3.size)) {
                (@:privateAccess out3.__expand(0));
            }
            var b3: hl.Bytes = (@:privateAccess out3.b);
            var pos3: Int = (@:privateAccess out3.pos);
            @:privateAccess out3.pos = pos3 + 1;
            b3[pos3] = 1;
            this.addAnyRef(c);
            return;
        }
        var index: Int = this.knownStructs.indexOf(s, null);
        if (index >= 0) {
            var out4: haxe.io.BytesBuffer = this.out;
            if ((@:privateAccess out4.pos) == (@:privateAccess out4.size)) {
                (@:privateAccess out4.__expand(0));
            }
            var b4: hl.Bytes = (@:privateAccess out4.b);
            var pos4: Int = (@:privateAccess out4.pos);
            @:privateAccess out4.pos = pos4 + 1;
            b4[pos4] = 2;
            if (index >= 0 && index < 128) {
                out5 = this.out;
                if ((@:privateAccess out5.pos) == (@:privateAccess out5.size)) {
                    (@:privateAccess out5.__expand(0));
                }
                b5 = (@:privateAccess out5.b);
                pos5 = (@:privateAccess out5.pos);
                @:privateAccess out5.pos = pos5 + 1;
                b5[pos5] = index;
            } else {
                out6 = this.out;
                if ((@:privateAccess out6.pos) == (@:privateAccess out6.size)) {
                    (@:privateAccess out6.__expand(0));
                }
                b6 = (@:privateAccess out6.b);
                pos6 = (@:privateAccess out6.pos);
                @:privateAccess out6.pos = pos6 + 1;
                b6[pos6] = 128;
                out7 = this.out;
                if ((@:privateAccess out7.size) < (@:privateAccess out7.pos) + 4) {
                    (@:privateAccess out7.__expand(0));
                }
                (@:privateAccess out7.b).setI32((@:privateAccess out7.pos), index);
                @:privateAccess out7.pos += 4;
            }
            return;
        }
        this.knownStructs.push(s);
        var out8: haxe.io.BytesBuffer = this.out;
        if ((@:privateAccess out8.pos) == (@:privateAccess out8.size)) {
            (@:privateAccess out8.__expand(0));
        }
        var b7: hl.Bytes = (@:privateAccess out8.b);
        var pos7: Int = (@:privateAccess out8.pos);
        @:privateAccess out8.pos = pos7 + 1;
        b7[pos7] = 3;
        var c1: Class<Dynamic> = Type.getClass(s);
        if (c1 == null) {
            throw Std.string(s) + " does not have a class ?";
        }
        var className: String = Type.getClassName(c1);
        if (className == null) {
            var out9: haxe.io.BytesBuffer = this.out;
            if ((@:privateAccess out9.pos) == (@:privateAccess out9.size)) {
                (@:privateAccess out9.__expand(0));
            }
            var b8: hl.Bytes = (@:privateAccess out9.b);
            var pos8: Int = (@:privateAccess out9.pos);
            @:privateAccess out9.pos = pos8 + 1;
            b8[pos8] = 0;
        } else {
            var ofString2: haxe.io.Bytes = haxe.io.Bytes.ofString(className, null);
            var var96: Int = ofString2.length + 1;
            if (var96 >= 0 && var96 < 128) {
                out10 = this.out;
                if ((@:privateAccess out10.pos) == (@:privateAccess out10.size)) {
                    (@:privateAccess out10.__expand(0));
                }
                b9 = (@:privateAccess out10.b);
                pos9 = (@:privateAccess out10.pos);
                @:privateAccess out10.pos = pos9 + 1;
                b9[pos9] = var96;
            } else {
                out11 = this.out;
                if ((@:privateAccess out11.pos) == (@:privateAccess out11.size)) {
                    (@:privateAccess out11.__expand(0));
                }
                b10 = (@:privateAccess out11.b);
                pos10 = (@:privateAccess out11.pos);
                @:privateAccess out11.pos = pos10 + 1;
                b10[pos10] = 128;
                out12 = this.out;
                if ((@:privateAccess out12.size) < (@:privateAccess out12.pos) + 4) {
                    (@:privateAccess out12.__expand(0));
                }
                (@:privateAccess out12.b).setI32((@:privateAccess out12.pos), var96);
                @:privateAccess out12.pos += 4;
            }
            (@:privateAccess this.out.__add((@:privateAccess ofString2.b), 0, ofString2.length));
        }
        s.customSerialize(this);
        var out13: haxe.io.BytesBuffer = this.out;
        if ((@:privateAccess out13.pos) == (@:privateAccess out13.size)) {
            (@:privateAccess out13.__expand(0));
        }
        var b11: hl.Bytes = (@:privateAccess out13.b);
        var pos11: Int = (@:privateAccess out13.pos);
        @:privateAccess out13.pos = pos11 + 1;
        b11[pos11] = 255;
    }

    public function getStruct(): Dynamic {
        var cname: String;
        var input2: haxe.io.Bytes = this.input;
        var inPos2: Int = this.inPos;
        var var4: Int = inPos2;
        this.inPos = inPos2 + 1;
        var get2: Int = input2.get(inPos2);
        switch (get2) {
            case 0:
                return null;
            case 1:
                return this.getAnyRef();
            case 2:
                var knownStructs2: Array<{ function customUnserialize(a0: hxbit.Serializer): Void; function customSerialize(a0: hxbit.Serializer): Void; }> = cast this.knownStructs;
                var input3: haxe.io.Bytes = this.input;
                var inPos3: Int = this.inPos;
                var var22: Int = inPos3;
                this.inPos = inPos3 + 1;
                var var24: Int = input3.get(inPos3);
                if (var24 == 128) {
                    var24 = this.input.getInt32(this.inPos);
                    this.inPos += 4;
                }
                return knownStructs2[var24];
            case 3:
                var input4: haxe.io.Bytes = this.input;
                var inPos4: Int = this.inPos;
                var var35: Int = inPos4;
                this.inPos = inPos4 + 1;
                var var37: Int = input4.get(inPos4);
                if (var37 == 128) {
                    var37 = this.input.getInt32(this.inPos);
                    this.inPos += 4;
                }
                if (var37 == 0) {
                    cname = null;
                } else {
                    cname = this.input.getString(this.inPos, var37 - 1, null);
                    this.inPos += var37 - 1;
                }
                var cl: Class<Dynamic> = Type.resolveClass(cname);
                if (cl == null) {
                    throw "Missing struct class " + cname;
                }
                var s: { function customUnserialize(a0: hxbit.Serializer): Void; function customSerialize(a0: hxbit.Serializer): Void; } = Type.createEmptyInstance(cl);
                this.knownStructs.push(s);
                s.customUnserialize(this);
                var input5: haxe.io.Bytes = this.input;
                var inPos5: Int = this.inPos;
                var var57: Int = inPos5;
                this.inPos = inPos5 + 1;
                if (input5.get(inPos5) != 255) {
                    throw "Invalid customUnserialize for " + Std.string(s);
                }
                return s;
            default:
                throw "assert";
        }
    }

    public function addObjRef(s: hxbit.Serializable): Void {
        var var2: Int = s.__uid;
        if (var2 >= 0 && var2 < 128) {
            var out2: haxe.io.BytesBuffer = this.out;
            if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
                (@:privateAccess out2.__expand(0));
            }
            var b2: hl.Bytes = (@:privateAccess out2.b);
            var pos2: Int = (@:privateAccess out2.pos);
            @:privateAccess out2.pos = pos2 + 1;
            b2[pos2] = var2;
        } else {
            var out3: haxe.io.BytesBuffer = this.out;
            if ((@:privateAccess out3.pos) == (@:privateAccess out3.size)) {
                (@:privateAccess out3.__expand(0));
            }
            var b3: hl.Bytes = (@:privateAccess out3.b);
            var pos3: Int = (@:privateAccess out3.pos);
            @:privateAccess out3.pos = pos3 + 1;
            b3[pos3] = 128;
            var out4: haxe.io.BytesBuffer = this.out;
            if ((@:privateAccess out4.size) < (@:privateAccess out4.pos) + 4) {
                (@:privateAccess out4.__expand(0));
            }
            (@:privateAccess out4.b).setI32((@:privateAccess out4.pos), var2);
            @:privateAccess out4.pos += 4;
        }
    }

    public function getObjRef(): Int {
        var input2: haxe.io.Bytes = this.input;
        var inPos2: Int = this.inPos;
        var var3: Int = inPos2;
        this.inPos = inPos2 + 1;
        var var6: Int = input2.get(inPos2);
        if (var6 == 128) {
            var6 = this.input.getInt32(this.inPos);
            this.inPos += 4;
        }
        return var6;
    }

    public function addAnyRef(s: hxbit.Serializable): Void {
        if (s == null) {
            var out2: haxe.io.BytesBuffer = this.out;
            if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
                (@:privateAccess out2.__expand(0));
            }
            var b2: hl.Bytes = (@:privateAccess out2.b);
            var pos2: Int = (@:privateAccess out2.pos);
            @:privateAccess out2.pos = pos2 + 1;
            b2[pos2] = 0;
            return;
        }
        if (this.remapObjs != null) {
            this.remap(s);
        }
        this.addObjRef(s);
        if (this.refs.get(s.__uid) != null) {
            return;
        }
        this.refs.set(s.__uid, s);
        var index: Int = s.getCLID();
        this.usedClasses[index] = true;
        var out3: haxe.io.BytesBuffer = this.out;
        if ((@:privateAccess out3.pos) == (@:privateAccess out3.size)) {
            (@:privateAccess out3.__expand(0));
        }
        var b3: hl.Bytes = (@:privateAccess out3.b);
        var pos3: Int = (@:privateAccess out3.pos);
        @:privateAccess out3.pos = pos3 + 1;
        b3[pos3] = index >> 8;
        var out4: haxe.io.BytesBuffer = this.out;
        if ((@:privateAccess out4.pos) == (@:privateAccess out4.size)) {
            (@:privateAccess out4.__expand(0));
        }
        var b4: hl.Bytes = (@:privateAccess out4.b);
        var pos4: Int = (@:privateAccess out4.pos);
        @:privateAccess out4.pos = pos4 + 1;
        b4[pos4] = index & 255;
        s.serialize(this);
    }

    public function addKnownRef(s: hxbit.Serializable): Void {
        if (s == null) {
            var out2: haxe.io.BytesBuffer = this.out;
            if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
                (@:privateAccess out2.__expand(0));
            }
            var b2: hl.Bytes = (@:privateAccess out2.b);
            var pos2: Int = (@:privateAccess out2.pos);
            @:privateAccess out2.pos = pos2 + 1;
            b2[pos2] = 0;
            return;
        }
        if (this.remapObjs != null) {
            this.remap(s);
        }
        this.addObjRef(s);
        if (this.refs.get(s.__uid) != null) {
            return;
        }
        this.refs.set(s.__uid, s);
        var index: Int = s.getCLID();
        this.usedClasses[index] = true;
        var clid: Int = hxbit.Serializer.CLIDS[index];
        if (clid != 0) {
            var out3: haxe.io.BytesBuffer = this.out;
            if ((@:privateAccess out3.pos) == (@:privateAccess out3.size)) {
                (@:privateAccess out3.__expand(0));
            }
            var b3: hl.Bytes = (@:privateAccess out3.b);
            var pos3: Int = (@:privateAccess out3.pos);
            @:privateAccess out3.pos = pos3 + 1;
            b3[pos3] = clid >> 8;
            var out4: haxe.io.BytesBuffer = this.out;
            if ((@:privateAccess out4.pos) == (@:privateAccess out4.size)) {
                (@:privateAccess out4.__expand(0));
            }
            var b4: hl.Bytes = (@:privateAccess out4.b);
            var pos4: Int = (@:privateAccess out4.pos);
            @:privateAccess out4.pos = pos4 + 1;
            b4[pos4] = clid & 255;
        }
        s.serialize(this);
    }

    public function getAnyRef(): hxbit.Serializable {
        var id: Int = this.getObjRef();
        if (id == 0) {
            return null;
        }
        if (this.refs.get(id) != null) {
            return cast this.refs.get(id);
        }
        var rid: Int = id & 16777215;
        if (hxbit.Serializer.UID < rid) {
            hxbit.Serializer.UID = rid;
        }
        var input2: haxe.io.Bytes = this.input;
        var inPos2: Int = this.inPos;
        var var9: Int = inPos2;
        this.inPos = inPos2 + 1;
        var var29: Int = input2.get(inPos2) << 8;
        var input3: haxe.io.Bytes = this.input;
        var inPos3: Int = this.inPos;
        this.inPos = inPos3 + 1;
        var clidx: Int = var29 | input3.get(inPos3);
        if (this.mapIndexes != null) {
            clidx = this.mapIndexes[clidx];
        }
        var i: hxbit.Serializable = Type.createEmptyInstance(hxbit.Serializer.CLASSES[clidx]);
        if (this.newObjects != null) {
            this.newObjects.push(i);
        }
        i.__uid = id;
        i.unserializeInit();
        this.refs.set(id, i);
        if (this.convert != null) {
            if (this.convert[clidx] != null) {
                this.convertRef(i, this.convert[clidx]);
            } else {
                i.unserialize(this);
            }
        } else {
            i.unserialize(this);
        }
        return i;
    }

    public function getRef(c: Class<Dynamic>, clidx: Int): Dynamic {
        var conv: hxbit.Convert;
        var input2: haxe.io.Bytes;
        var inPos2: Int;
        var var38: Int;
        var var42: Int;
        var input3: haxe.io.Bytes;
        var inPos3: Int;
        var realIdx: Int;
        var var61: haxe.io.Bytes;
        var var62: Int;
        var var63: Int;
        var var67: Int;
        var var68: haxe.io.Bytes;
        var var69: Int;
        var var76: Class<Dynamic>;
        var id: Int = this.getObjRef();
        if (id == 0) {
            return null;
        }
        if (this.refs.get(id) != null) {
            return cast this.refs.get(id);
        }
        var rid: Int = id & 16777215;
        if (hxbit.Serializer.UID < rid) {
            hxbit.Serializer.UID = rid;
        }
        if (this.convert != null) {
            if (this.convert[clidx] != null) {
                conv = this.convert[clidx];
                if (conv.hadCID) {
                    input2 = this.input;
                    inPos2 = this.inPos;
                    var38 = inPos2;
                    this.inPos = inPos2 + 1;
                    var42 = input2.get(inPos2) << 8;
                    input3 = this.input;
                    inPos3 = this.inPos;
                    this.inPos = inPos3 + 1;
                    realIdx = var42 | input3.get(inPos3);
                    if (conv.hasCID) {
                        c = hxbit.Serializer.CL_BYID[realIdx];
                        clidx = cast((c : Dynamic).__clid, Int);
                    }
                }
            } else {
                if (hxbit.Serializer.CLIDS[clidx] != 0) {
                    var61 = this.input;
                    var62 = this.inPos;
                    var63 = var62;
                    this.inPos = var62 + 1;
                    var67 = var61.get(var62) << 8;
                    var68 = this.input;
                    var69 = this.inPos;
                    this.inPos = var69 + 1;
                    realIdx = var67 | var68.get(var69);
                    var76 = hxbit.Serializer.CL_BYID[realIdx];
                    c = var76;
                    if (this.convert != null) {
                        clidx = cast((var76 : Dynamic).__clid, Int);
                    }
                }
            }
        } else {
            if (hxbit.Serializer.CLIDS[clidx] != 0) {
                var61 = this.input;
                var62 = this.inPos;
                var63 = var62;
                this.inPos = var62 + 1;
                var67 = var61.get(var62) << 8;
                var68 = this.input;
                var69 = this.inPos;
                this.inPos = var69 + 1;
                realIdx = var67 | var68.get(var69);
                var76 = hxbit.Serializer.CL_BYID[realIdx];
                c = var76;
                if (this.convert != null) {
                    clidx = cast((var76 : Dynamic).__clid, Int);
                }
            }
        }
        var i: Dynamic = Type.createEmptyInstance(c);
        if (this.newObjects != null) {
            this.newObjects.push(i);
        }
        i.__uid = id;
        i.unserializeInit();
        this.refs.set(id, i);
        if (this.convert != null) {
            if (this.convert[clidx] != null) {
                this.convertRef(i, this.convert[clidx]);
            } else {
                i.unserialize(this);
            }
        } else {
            i.unserialize(this);
        }
        return i;
    }

    public function beginSave(): Void {
        this.begin();
        this.usedClasses = [];
    }

    public function endSave(savePosition: Int = 0): haxe.io.Bytes {
        var c: Class<Dynamic>;
        var schema: hxbit.Schema;
        var index: Int;
        var className: String;
        var out6: haxe.io.BytesBuffer;
        var b5: hl.Bytes;
        var pos5: Int;
        var ofString3: haxe.io.Bytes;
        var var123: Int;
        var out7: haxe.io.BytesBuffer;
        var b6: hl.Bytes;
        var pos6: Int;
        var out8: haxe.io.BytesBuffer;
        var b7: hl.Bytes;
        var pos7: Int;
        var out9: haxe.io.BytesBuffer;
        var out10: haxe.io.BytesBuffer;
        var b8: hl.Bytes;
        var pos8: Int;
        var out11: haxe.io.BytesBuffer;
        var b9: hl.Bytes;
        var pos9: Int;
        var checkSum: Int;
        var out12: haxe.io.BytesBuffer;
        var pos10: Int;
        var b10: hl.Bytes;
        var pos11: Int;
        var pos12: Int;
        var out14: haxe.io.BytesBuffer;
        var b12: hl.Bytes;
        var pos14: Int;
        var out15: haxe.io.BytesBuffer;
        var b13: hl.Bytes;
        var pos15: Int;
        var out16: haxe.io.BytesBuffer;
        var content: haxe.io.Bytes = this.end();
        this.begin();
        var classes: Array<Int> = ([] : Array<Int>);
        var schemas: Array<hxbit.Schema> = ([] : Array<hxbit.Schema>);
        var sidx: Int = hxbit.Serializer.CLASSES.indexOf(hxbit.Schema, null);
        var usedClassesLength: Int = this.usedClasses.length;
        for (i in 0...usedClassesLength) {
            if (this.usedClasses[i] && i != sidx) {
                c = hxbit.Serializer.CLASSES[i];
                schema = (cast Type.createEmptyInstance(c) : hxbit.Serializable).getSerializeSchema();
                schemas.push(schema);
                classes.push(i);
                this.addKnownRef(schema);
                this.refs.remove(schema.__uid);
            }
        }
        var schemaData: haxe.io.Bytes = this.end();
        this.begin();
        if (savePosition < 0 || content.length < savePosition) {
            throw haxe.io.Error.OutsideBounds;
        }
        (@:privateAccess this.out.__add((@:privateAccess content.b), 0, savePosition));
        var ofString2: haxe.io.Bytes = haxe.io.Bytes.ofString("HXS", null);
        var var57: Int = ofString2.length + 1;
        if (var57 >= 0 && var57 < 128) {
            var out2: haxe.io.BytesBuffer = this.out;
            if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
                (@:privateAccess out2.__expand(0));
            }
            var b2: hl.Bytes = (@:privateAccess out2.b);
            var pos2: Int = (@:privateAccess out2.pos);
            @:privateAccess out2.pos = pos2 + 1;
            b2[pos2] = var57;
        } else {
            var out3: haxe.io.BytesBuffer = this.out;
            if ((@:privateAccess out3.pos) == (@:privateAccess out3.size)) {
                (@:privateAccess out3.__expand(0));
            }
            var b3: hl.Bytes = (@:privateAccess out3.b);
            var pos3: Int = (@:privateAccess out3.pos);
            @:privateAccess out3.pos = pos3 + 1;
            b3[pos3] = 128;
            var out4: haxe.io.BytesBuffer = this.out;
            if ((@:privateAccess out4.size) < (@:privateAccess out4.pos) + 4) {
                (@:privateAccess out4.__expand(0));
            }
            (@:privateAccess out4.b).setI32((@:privateAccess out4.pos), var57);
            @:privateAccess out4.pos += 4;
        }
        (@:privateAccess this.out.__add((@:privateAccess ofString2.b), 0, ofString2.length));
        var out5: haxe.io.BytesBuffer = this.out;
        if ((@:privateAccess out5.pos) == (@:privateAccess out5.size)) {
            (@:privateAccess out5.__expand(0));
        }
        var b4: hl.Bytes = (@:privateAccess out5.b);
        var pos4: Int = (@:privateAccess out5.pos);
        @:privateAccess out5.pos = pos4 + 1;
        b4[pos4] = 1;
        var classesLength: Int = classes.length;
        for (i in 0...classesLength) {
            index = classes[i];
            className = Type.getClassName(hxbit.Serializer.CLASSES[index]);
            if (className == null) {
                out6 = this.out;
                if ((@:privateAccess out6.pos) == (@:privateAccess out6.size)) {
                    (@:privateAccess out6.__expand(0));
                }
                b5 = (@:privateAccess out6.b);
                pos5 = (@:privateAccess out6.pos);
                @:privateAccess out6.pos = pos5 + 1;
                b5[pos5] = 0;
            } else {
                ofString3 = haxe.io.Bytes.ofString(className, null);
                var123 = ofString3.length + 1;
                if (var123 >= 0 && var123 < 128) {
                    out7 = this.out;
                    if ((@:privateAccess out7.pos) == (@:privateAccess out7.size)) {
                        (@:privateAccess out7.__expand(0));
                    }
                    b6 = (@:privateAccess out7.b);
                    pos6 = (@:privateAccess out7.pos);
                    @:privateAccess out7.pos = pos6 + 1;
                    b6[pos6] = var123;
                } else {
                    out8 = this.out;
                    if ((@:privateAccess out8.pos) == (@:privateAccess out8.size)) {
                        (@:privateAccess out8.__expand(0));
                    }
                    b7 = (@:privateAccess out8.b);
                    pos7 = (@:privateAccess out8.pos);
                    @:privateAccess out8.pos = pos7 + 1;
                    b7[pos7] = 128;
                    out9 = this.out;
                    if ((@:privateAccess out9.size) < (@:privateAccess out9.pos) + 4) {
                        (@:privateAccess out9.__expand(0));
                    }
                    (@:privateAccess out9.b).setI32((@:privateAccess out9.pos), var123);
                    @:privateAccess out9.pos += 4;
                }
                (@:privateAccess this.out.__add((@:privateAccess ofString3.b), 0, ofString3.length));
            }
            out10 = this.out;
            if ((@:privateAccess out10.pos) == (@:privateAccess out10.size)) {
                (@:privateAccess out10.__expand(0));
            }
            b8 = (@:privateAccess out10.b);
            pos8 = (@:privateAccess out10.pos);
            @:privateAccess out10.pos = pos8 + 1;
            b8[pos8] = index >> 8;
            out11 = this.out;
            if ((@:privateAccess out11.pos) == (@:privateAccess out11.size)) {
                (@:privateAccess out11.__expand(0));
            }
            b9 = (@:privateAccess out11.b);
            pos9 = (@:privateAccess out11.pos);
            @:privateAccess out11.pos = pos9 + 1;
            b9[pos9] = index & 255;
            checkSum = schemas[i].get_checkSum();
            out12 = this.out;
            pos10 = (@:privateAccess out12.pos);
            if ((@:privateAccess out12.size) < (@:privateAccess out12.pos) + 4) {
                (@:privateAccess out12.__expand(0));
            }
            b10 = (@:privateAccess out12.b);
            pos11 = (@:privateAccess out12.pos);
            b10.setI32((@:privateAccess out12.pos), checkSum);
            pos12 = (@:privateAccess out12.pos);
            @:privateAccess out12.pos += 4;
        }
        if (null == null) {
            var out13: haxe.io.BytesBuffer = this.out;
            if ((@:privateAccess out13.pos) == (@:privateAccess out13.size)) {
                (@:privateAccess out13.__expand(0));
            }
            var b11: hl.Bytes = (@:privateAccess out13.b);
            var pos13: Int = (@:privateAccess out13.pos);
            @:privateAccess out13.pos = pos13 + 1;
            b11[pos13] = 0;
        } else {
            var ofString4: haxe.io.Bytes = haxe.io.Bytes.ofString(null, null);
            var var206: Int = ofString4.length + 1;
            if (var206 >= 0 && var206 < 128) {
                out14 = this.out;
                if ((@:privateAccess out14.pos) == (@:privateAccess out14.size)) {
                    (@:privateAccess out14.__expand(0));
                }
                b12 = (@:privateAccess out14.b);
                pos14 = (@:privateAccess out14.pos);
                @:privateAccess out14.pos = pos14 + 1;
                b12[pos14] = var206;
            } else {
                out15 = this.out;
                if ((@:privateAccess out15.pos) == (@:privateAccess out15.size)) {
                    (@:privateAccess out15.__expand(0));
                }
                b13 = (@:privateAccess out15.b);
                pos15 = (@:privateAccess out15.pos);
                @:privateAccess out15.pos = pos15 + 1;
                b13[pos15] = 128;
                out16 = this.out;
                if ((@:privateAccess out16.size) < (@:privateAccess out16.pos) + 4) {
                    (@:privateAccess out16.__expand(0));
                }
                (@:privateAccess out16.b).setI32((@:privateAccess out16.pos), var206);
                @:privateAccess out16.pos += 4;
            }
            (@:privateAccess this.out.__add((@:privateAccess ofString4.b), 0, ofString4.length));
        }
        var schemaDataLength: Int = schemaData.length;
        if (schemaDataLength >= 0 && schemaDataLength < 128) {
            var out17: haxe.io.BytesBuffer = this.out;
            if ((@:privateAccess out17.pos) == (@:privateAccess out17.size)) {
                (@:privateAccess out17.__expand(0));
            }
            var b14: hl.Bytes = (@:privateAccess out17.b);
            var pos16: Int = (@:privateAccess out17.pos);
            @:privateAccess out17.pos = pos16 + 1;
            b14[pos16] = schemaDataLength;
        } else {
            var out18: haxe.io.BytesBuffer = this.out;
            if ((@:privateAccess out18.pos) == (@:privateAccess out18.size)) {
                (@:privateAccess out18.__expand(0));
            }
            var b15: hl.Bytes = (@:privateAccess out18.b);
            var pos17: Int = (@:privateAccess out18.pos);
            @:privateAccess out18.pos = pos17 + 1;
            b15[pos17] = 128;
            var out19: haxe.io.BytesBuffer = this.out;
            if ((@:privateAccess out19.size) < (@:privateAccess out19.pos) + 4) {
                (@:privateAccess out19.__expand(0));
            }
            (@:privateAccess out19.b).setI32((@:privateAccess out19.pos), schemaDataLength);
            @:privateAccess out19.pos += 4;
        }
        (@:privateAccess this.out.__add((@:privateAccess schemaData.b), 0, schemaData.length));
        var var277: Int = content.length - savePosition;
        if (savePosition < 0 || var277 < 0 || content.length < savePosition + var277) {
            throw haxe.io.Error.OutsideBounds;
        }
        (@:privateAccess this.out.__add((@:privateAccess content.b), savePosition, var277));
        return this.end();
    }

    public function beginLoad(bytes: haxe.io.Bytes, position: Int = 0): Void {
        var var27: String;
        var clname: String;
        var index: Int;
        var ourClassIndex: Null<Int>;
        var ourSchema: hxbit.Schema;
        var var42: Dynamic;
        var var159: Dynamic;
        var schema: hxbit.Schema;
        var var162: Int;
        var convert3: Array<hxbit.Convert>;
        var var166: Int;
        var convert2: hxbit.Convert;
        this.setInput(bytes, position);
        var classByName: haxe.ds.StringMap<Int> = new haxe.ds.StringMap<Int>();
        var schemas: Array<hxbit.Schema> = ([] : Array<hxbit.Schema>);
        var mapIndexes: Array<Int> = ([] : Array<Int>);
        var indexes: Array<Int> = ([] : Array<Int>);
        var needConvert: Bool = false;
        var needReindex: Bool = false;
        var length2: Int = hxbit.Serializer.CLASSES.length;
        for (i in 0...length2) {
            classByName.set(Type.getClassName(hxbit.Serializer.CLASSES[i]), i);
            mapIndexes[i] = i;
        }
        var input2: haxe.io.Bytes = this.input;
        var inPos2: Int = this.inPos;
        var var62: Int = inPos2;
        this.inPos = inPos2 + 1;
        var var64: Int = input2.get(inPos2);
        if (var64 == 128) {
            var64 = this.input.getInt32(this.inPos);
            this.inPos += 4;
        }
        if (var64 == 0) {
            var27 = null;
        } else {
            var27 = this.input.getString(this.inPos, var64 - 1, null);
            this.inPos += var64 - 1;
        }
        if (var27 != "HXS") {
            throw "Invalid HXS data";
        }
        var input3: haxe.io.Bytes = this.input;
        var inPos3: Int = this.inPos;
        var var20: Int = inPos3;
        this.inPos = inPos3 + 1;
        var version: Int = input3.get(inPos3);
        if (version != 1) {
            throw "Unsupported HXS version " + version;
        }
        while (true) {
            var input4: haxe.io.Bytes = this.input;
            var20 = this.inPos;
            var var87: Int = var20;
            var20++;
            this.inPos = var20;
            var20 = input4.get(var87);
            if (var20 == 128) {
                var20 = this.input.getInt32(this.inPos);
                this.inPos += 4;
            }
            if (var20 == 0) {
                clname = null;
            } else {
                clname = this.input.getString(this.inPos, var20 - 1, null);
                this.inPos += var20 - 1;
            }
            if (clname == null) {
                break;
            }
            var input5: haxe.io.Bytes = this.input;
            var inPos4: Int = this.inPos;
            var var104: Int = inPos4;
            this.inPos = inPos4 + 1;
            var get2: Int = input5.get(inPos4);
            var input6: haxe.io.Bytes = this.input;
            var inPos5: Int = this.inPos;
            var var33: Int = inPos5;
            this.inPos = inPos5 + 1;
            var get3: Int = input6.get(inPos5);
            index = get2 << 8 | get3;
            var crc: Int = this.input.getInt32(this.inPos);
            this.inPos += 4;
            ourClassIndex = classByName.get(clname);
            if (ourClassIndex == null) {
                throw "Missing class " + clname + " found in HXS data";
            }
            ourSchema = (cast Type.createEmptyInstance(hxbit.Serializer.CLASSES[cast(ourClassIndex, Int)]) : hxbit.Serializable).getSerializeSchema();
            var checkSum: Int = ourSchema.get_checkSum();
            if (checkSum != crc) {
                needConvert = true;
                schemas[index] = ourSchema;
            }
            if (index != ourClassIndex) {
                needReindex = true;
                mapIndexes[index] = cast(ourClassIndex, Int);
            }
            indexes.push(index);
        }
        var input7: haxe.io.Bytes = this.input;
        var20 = this.inPos;
        var var138: Int = var20;
        var20++;
        this.inPos = var20;
        var schemaDataSize: Int = input7.get(var138);
        if (schemaDataSize == 128) {
            schemaDataSize = this.input.getInt32(this.inPos);
            this.inPos += 4;
        }
        if (needConvert) {
            this.convert = ([] : Array<hxbit.Convert>);
            for (index in indexes) {
                ourSchema = schemas[index];
                var42 = hxbit.Schema;
                var159 = (hxbit.Schema : Dynamic).__clid;
                schema = (cast this.getRef(hxbit.Schema, cast((hxbit.Schema : Dynamic).__clid, Int)) : hxbit.Schema);
                var162 = schema.__uid;
                this.refs.remove(schema.__uid);
                if (ourSchema != null) {
                    convert3 = cast this.convert;
                    var166 = mapIndexes[index];
                    convert2 = new hxbit.Convert(Type.getClassName(hxbit.Serializer.CLASSES[mapIndexes[index]]), ourSchema, schema);
                    convert3[var166] = convert2;
                }
            }
        } else {
            this.inPos += schemaDataSize;
        }
        if (needReindex) {
            this.mapIndexes = mapIndexes;
        }
    }

    public function endLoad(): Void {
        this.convert = null;
        this.mapIndexes = null;
        this.setInput(null, 0);
    }

    public function convertRef(i: hxbit.Serializable, c: hxbit.Convert): Void {
        var v: Dynamic;
        var readLength: Int = c.read.length;
        var var6: Array<Dynamic> = [];
        if (readLength > 0) {
            var6[readLength - 1] = null;
        }
        var values: Array<Dynamic> = var6;
        var writePos: Int = 0;
        for (r in c.read) {
            values[r.index] = this.readValue(r.from);
        }
        var oldOut: haxe.io.BytesBuffer = this.out;
        this.out = new haxe.io.BytesBuffer();
        for (w in c.write) {
            if (w.from == null) {
                v = w.defaultValue;
            } else {
                v = values[w.index];
                if (!w.same) {
                    if (v == null) {
                        v = w.defaultValue;
                    } else {
                        if (w.conv != null) {
                            v = w.conv(v);
                        } else {
                            v = this.convertValue(w.path, v, w.from, w.to);
                        }
                    }
                }
            }
            this.writeValue(v, w.to);
        }
        var bytes: haxe.io.Bytes = this.out.getBytes();
        this.out = oldOut;
        var oldIn: haxe.io.Bytes = this.input;
        var oldPos: Int = this.inPos;
        this.setInput(bytes, 0);
        i.unserialize(this);
        this.setInput(oldIn, oldPos);
    }

    public function isNullable(t: hxbit.PropTypeDesc): Bool {
        switch (t) {
            case PInt, PFloat, PBool:
            default:
                return true;
        }
        return false;
    }

    public function convertValue(path: String, v: Dynamic, from: hxbit.PropTypeDesc, to: hxbit.PropTypeDesc): Dynamic {
        var v2: Dynamic;
        var arr: Array<Dynamic>;
        var var22: Array<Dynamic>;
        var to2: hxbit.PropTypeDesc;
        var obj1: Array<{ var name: String; var opt: Bool; var type: hxbit.PropTypeDesc; }>;
        var v21: Dynamic;
        var var94: Int;
        var f: { var name: String; var opt: Bool; var type: hxbit.PropTypeDesc; };
        var found: Bool;
        var field: Dynamic;
        var var99: Int;
        var f2: { var name: String; var opt: Bool; var type: hxbit.PropTypeDesc; };
        var from1: hxbit.PropTypeDesc;
        if (v == null) {
            return hxbit.Convert.getDefault(to);
        }
        if (hxbit.Convert.sameType(from, to)) {
            return v;
        }
        var conv: ((Dynamic) -> Dynamic) = hxbit.Convert.convFuns.get(path);
        if (conv != null) {
            return conv(v);
        }
        switch (from) {
            case PInt:
                switch (to) {
                    case PFloat:
                        return cast(v, Int) * 1.0;
                    case PAlias(var48):
                        to = var48;
                        return this.convertValue(path, v, from, to);
                    case PNull(var50):
                        to = var50;
                        return this.convertValue(path, v, from, to);
                    default:
                        throw 'Cannot convert $path(${Std.string(v)}) from ${Std.string(from)} to ${Std.string(to)}';
                }
            case PFloat:
                switch (to) {
                    case PInt:
                        return Std.int(cast(v, Float));
                    case PAlias(var56):
                        to = var56;
                        return this.convertValue(path, v, from, to);
                    case PNull(var58):
                        to = var58;
                        return this.convertValue(path, v, from, to);
                    default:
                        throw 'Cannot convert $path(${Std.string(v)}) from ${Std.string(from)} to ${Std.string(to)}';
                }
            case PBool:
                switch (to) {
                    case PInt:
                        if (cast(v, Bool)) {
                            return 1;
                        }
                        return 0;
                    case PFloat:
                        if (cast(v, Bool)) {
                            return 1.0;
                        }
                        return 0.0;
                    case PAlias(var71):
                        to = var71;
                        return this.convertValue(path, v, from, to);
                    case PNull(var73):
                        to = var73;
                        return this.convertValue(path, v, from, to);
                    default:
                        throw 'Cannot convert $path(${Std.string(v)}) from ${Std.string(from)} to ${Std.string(to)}';
                }
            case PSerializable(_):
                switch (to) {
                    case PSerializable(to1):
                        v2 = (Std.is(v, Type.resolveClass(to1)) ? v : null);
                        if (v2 != null) {
                            return v2;
                        }
                        throw 'Cannot convert $path(${Std.string(v)}) from ${Std.string(from)} to ${Std.string(to)}';
                    case PAlias(var77):
                        to = var77;
                        return this.convertValue(path, v, from, to);
                    case PNull(var79):
                        to = var79;
                        return this.convertValue(path, v, from, to);
                    default:
                        throw 'Cannot convert $path(${Std.string(v)}) from ${Std.string(from)} to ${Std.string(to)}';
                }
            case PArray(enumParam153):
                var var7: hxbit.PropTypeDesc = enumParam153;
                switch (to) {
                    case PArray(var83):
                        from = var7;
                        to = var83;
                        arr = v;
                        var22 = [];
                        for (v1 in arr) {
                            var22.push(this.convertValue(path + "[]", v1, from, to));
                        }
                        return var22;
                    case PAlias(enumParam156):
                        to2 = enumParam156;
                        return this.convertValue(path, v, from, to2);
                    case PNull(enumParam157):
                        to2 = enumParam157;
                        return this.convertValue(path, v, from, to2);
                    default:
                        throw 'Cannot convert $path(${Std.string(v)}) from ${Std.string(from)} to ${Std.string(to)}';
                }
            case PObj(var92):
                switch (to) {
                    case PObj(obj2):
                        obj1 = var92;
                        v21 = {};
                        var94 = 0;
                        while (true) {
                            if (var94 >= obj2.length) {
                                break;
                            }
                            f = obj2[var94];
                            var94++;
                            found = false;
                            field = null;
                            var99 = 0;
                            while (true) {
                                if (var99 >= obj1.length) {
                                    break;
                                }
                                f2 = obj1[var99];
                                var99++;
                                if (f2.name == f.name) {
                                    found = true;
                                    field = this.convertValue(path + "." + f2.name, Reflect.field(v, f2.name), f2.type, f.type);
                                    break;
                                }
                            }
                            if (!found) {
                                if (f.opt) {
                                    continue;
                                }
                                field = hxbit.Convert.getDefault(f.type);
                            } else {
                                if (field == null && f.opt) {
                                    continue;
                                }
                            }
                            Reflect.setField(v21, f.name, field);
                        }
                        return v21;
                    case PAlias(var117):
                        to = var117;
                        return this.convertValue(path, v, from, to);
                    case PNull(var119):
                        to = var119;
                        return this.convertValue(path, v, from, to);
                    default:
                        throw 'Cannot convert $path(${Std.string(v)}) from ${Std.string(from)} to ${Std.string(to)}';
                }
            case PAlias(enumParam154):
                from1 = enumParam154;
                switch (to) {
                    case PAlias(enumParam159):
                        enumParam159;
                        return this.convertValue(path, v, from1, to);
                    case PNull(enumParam158):
                        to2 = enumParam158;
                        return this.convertValue(path, v, from, to2);
                    default:
                        return this.convertValue(path, v, from1, to);
                }
            case PNull(enumParam155):
                from1 = enumParam155;
                return this.convertValue(path, v, from1, to);
            default:
                switch (to) {
                    case PAlias(var40):
                        to = var40;
                        return this.convertValue(path, v, from, to);
                    case PNull(var42):
                        to = var42;
                        return this.convertValue(path, v, from, to);
                    default:
                        throw 'Cannot convert $path(${Std.string(v)}) from ${Std.string(from)} to ${Std.string(to)}';
                }
        }
        throw 'Cannot convert $path(${Std.string(v)}) from ${Std.string(from)} to ${Std.string(to)}';
    }

    public function getEnumClass(name: String): Dynamic {
        var cl: Class<Dynamic> = hxbit.Serializer.ENUM_CLASSES.get(name);
        if (cl != null) {
            return cl;
        }
        var path: String = name.split(".").join("_");
        var toUpperCase2: String = path.charAt(0).toUpperCase();
        var substr2: String = path.substr(1, null);
        path = toUpperCase2 + substr2;
        cl = Type.resolveClass("hxbit.enumSer." + path);
        if (cl != null) {
            hxbit.Serializer.ENUM_CLASSES.set(name, cl);
        }
        return cl;
    }

    public function readValue(t: hxbit.PropTypeDesc): Dynamic {
        var var14: String;
        var var16: haxe.io.Bytes;
        var name: String;
        var e: Dynamic;
        var input6: haxe.io.Bytes;
        var inPos6: Int;
        var var109: Int;
        var input7: haxe.io.Bytes;
        var inPos7: Int;
        var var129: Int;
        var var131: Int;
        var var139: Int;
        var var22: haxe.ds.ObjectMap<Dynamic,Dynamic>;
        var input8: haxe.io.Bytes;
        var inPos8: Int;
        var var146: Int;
        var var148: Int;
        var var156: Int;
        var var24: haxe.ds.IntMap<Dynamic>;
        var input9: haxe.io.Bytes;
        var inPos9: Int;
        var var164: Int;
        var var166: Int;
        var var174: Int;
        var var25: haxe.ds.StringMap<Dynamic>;
        var readValue2: Dynamic;
        var var13: String;
        var input10: haxe.io.Bytes;
        var inPos10: Int;
        var var182: Int;
        var var184: Int;
        var len: Int;
        var m: haxe.ds.EnumValueMap<Dynamic,Dynamic>;
        var k1: Dynamic;
        var v1: Dynamic;
        var t1: hxbit.PropTypeDesc;
        var var28: Array<Dynamic>;
        var var214: Int;
        var f: { var name: String; var opt: Bool; var type: hxbit.PropTypeDesc; };
        var nidx: Int;
        var var27: Array<Dynamic>;
        var var269: Int;
        var var276: Array<Dynamic>;
        switch (t) {
            case PInt:
                var input2: haxe.io.Bytes = this.input;
                var inPos2: Int = this.inPos;
                var var7: Int = inPos2;
                this.inPos = inPos2 + 1;
                var var45: Int = input2.get(inPos2);
                if (var45 == 128) {
                    var45 = this.input.getInt32(this.inPos);
                    this.inPos += 4;
                }
                return var45;
            case PFloat:
                var float: Float = this.input.getFloat(this.inPos);
                this.inPos += 4;
                return float;
            case PBool:
                var input3: haxe.io.Bytes = this.input;
                var inPos3: Int = this.inPos;
                var var60: Int = inPos3;
                this.inPos = inPos3 + 1;
                return input3.get(inPos3) != 0;
            case PString:
                var input4: haxe.io.Bytes = this.input;
                var inPos4: Int = this.inPos;
                var var67: Int = inPos4;
                this.inPos = inPos4 + 1;
                var var69: Int = input4.get(inPos4);
                if (var69 == 128) {
                    var69 = this.input.getInt32(this.inPos);
                    this.inPos += 4;
                }
                if (var69 == 0) {
                    var14 = null;
                } else {
                    var14 = this.input.getString(this.inPos, var69 - 1, null);
                    this.inPos += var69 - 1;
                }
                return var14;
            case PBytes:
                var input5: haxe.io.Bytes = this.input;
                var inPos5: Int = this.inPos;
                var var85: Int = inPos5;
                this.inPos = inPos5 + 1;
                var var87: Int = input5.get(inPos5);
                if (var87 == 128) {
                    var87 = this.input.getInt32(this.inPos);
                    this.inPos += 4;
                }
                if (var87 == 0) {
                    var16 = null;
                } else {
                    var16 = this.input.sub(this.inPos, var87 - 1);
                    this.inPos += var87 - 1;
                }
                return var16;
            case PSerializable(enumParam330):
                name = enumParam330;
                var resolveClass2: Class<Dynamic> = Type.resolveClass(enumParam330);
                return cast this.getRef(resolveClass2, cast((resolveClass2 : Dynamic).__clid, Int));
            case PEnum(enumParam331):
                name = enumParam331;
                var ser: Dynamic = this.getEnumClass(enumParam331);
                if (ser == null) {
                    e = Type.resolveEnum(name);
                    if (e != null && Reflect.hasField(haxe.rtti.Meta.getType(e), "skipSerialize")) {
                        input6 = this.input;
                        inPos6 = this.inPos;
                        var109 = inPos6;
                        this.inPos = inPos6 + 1;
                        if (input6.get(inPos6) == 128) {
                            this.input.getInt32(this.inPos);
                            this.inPos += 4;
                        }
                        return null;
                    }
                    throw "No enum unserializer found for " + name;
                }
                return (ser : Dynamic).doUnserialize(this);
            case PMap(enumParam333, enumParam332):
                var v: hxbit.PropTypeDesc = enumParam332;
                var k: hxbit.PropTypeDesc = enumParam333;
                switch (k) {
                    case PInt:
                        input8 = this.input;
                        inPos8 = this.inPos;
                        var146 = inPos8;
                        this.inPos = inPos8 + 1;
                        var148 = input8.get(inPos8);
                        if (var148 == 128) {
                            var148 = this.input.getInt32(this.inPos);
                            this.inPos += 4;
                        }
                        var156 = var148;
                        if (var148 == 0) {
                            var24 = null;
                        } else {
                            var24 = new haxe.ds.IntMap<Dynamic>();
                            while (true) {
                                var156--;
                                if (var156 <= 0) {
                                    break;
                                }
                                var24.set(cast(this.readValue(k), Int), this.readValue(v));
                            }
                        }
                        return var24;
                    case PString:
                        input9 = this.input;
                        inPos9 = this.inPos;
                        var164 = inPos9;
                        this.inPos = inPos9 + 1;
                        var166 = input9.get(inPos9);
                        if (var166 == 128) {
                            var166 = this.input.getInt32(this.inPos);
                            this.inPos += 4;
                        }
                        var174 = var166;
                        if (var166 == 0) {
                            var25 = null;
                        } else {
                            var25 = new haxe.ds.StringMap<Dynamic>();
                            while (true) {
                                var174--;
                                if (var174 <= 0) {
                                    break;
                                }
                                readValue2 = this.readValue(k);
                                if (readValue2 == null) {
                                    var13 = null;
                                } else {
                                    var13 = Std.string(readValue2);
                                }
                                var25.set(var13, this.readValue(v));
                            }
                        }
                        return var25;
                    case PEnum(_):
                        input10 = this.input;
                        inPos10 = this.inPos;
                        var182 = inPos10;
                        this.inPos = inPos10 + 1;
                        var184 = input10.get(inPos10);
                        if (var184 == 128) {
                            var184 = this.input.getInt32(this.inPos);
                            this.inPos += 4;
                        }
                        len = var184;
                        if (len == 0) {
                            return null;
                        }
                        m = new haxe.ds.EnumValueMap<Dynamic,Dynamic>();
                        while (true) {
                            len--;
                            if (len <= 0) {
                                break;
                            }
                            k1 = this.readValue(k);
                            v1 = this.readValue(v);
                            m.set(k1, v1);
                        }
                        return m;
                    default:
                        input7 = this.input;
                        inPos7 = this.inPos;
                        var129 = inPos7;
                        this.inPos = inPos7 + 1;
                        var131 = input7.get(inPos7);
                        if (var131 == 128) {
                            var131 = this.input.getInt32(this.inPos);
                            this.inPos += 4;
                        }
                        var139 = var131;
                        if (var131 == 0) {
                            var22 = null;
                        } else {
                            var22 = new haxe.ds.ObjectMap<Dynamic,Dynamic>();
                            while (true) {
                                var139--;
                                if (var139 <= 0) {
                                    break;
                                }
                                var22.set(this.readValue(k), this.readValue(v));
                            }
                        }
                        return var22;
                }
            case PArray(enumParam334):
                t1 = enumParam334;
                var input11: haxe.io.Bytes = this.input;
                var inPos11: Int = this.inPos;
                var var198: Int = inPos11;
                this.inPos = inPos11 + 1;
                var var200: Int = input11.get(inPos11);
                if (var200 == 128) {
                    var200 = this.input.getInt32(this.inPos);
                    this.inPos += 4;
                }
                if (var200 == 0) {
                    var28 = null;
                } else {
                    var28 = [];
                    var214 = var200 - 1;
                    for (var33 in 0...var214) {
                        var28[var33] = this.readValue(t1);
                    }
                }
                return var28;
            case PObj(fields):
                var input12: haxe.io.Bytes = this.input;
                var inPos12: Int = this.inPos;
                var var218: Int = inPos12;
                this.inPos = inPos12 + 1;
                var var220: Int = input12.get(inPos12);
                if (var220 == 128) {
                    var220 = this.input.getInt32(this.inPos);
                    this.inPos += 4;
                }
                var bits: Int = var220;
                if (var220 == 0) {
                    return null;
                }
                var o: Dynamic = {};
                bits--;
                var var37: Array<{ var name: String; var opt: Bool; var type: hxbit.PropTypeDesc; }> = ([] : Array<{ var name: String; var opt: Bool; var type: hxbit.PropTypeDesc; }>);
                var var233: Int = 0;
                while (true) {
                    if (var233 >= fields.length) {
                        break;
                    }
                    f = fields[var233];
                    var233++;
                    if (this.isNullable(f.type)) {
                        var37.push(f);
                    }
                }
                var nullables: Array<{ var name: String; var opt: Bool; var type: hxbit.PropTypeDesc; }> = var37;
                var var240: Int = 0;
                while (true) {
                    if (var240 >= fields.length) {
                        break;
                    }
                    f = fields[var240];
                    var240++;
                    nidx = nullables.indexOf(f, null);
                    if (nidx >= 0 && bits & 1 << nidx == 0) {
                        continue;
                    }
                    Reflect.setField(o, f.name, this.readValue(f.type));
                }
                return o;
            case PAlias(enumParam335):
                t1 = enumParam335;
                return this.readValue(t1);
            case PVector(enumParam336):
                t1 = enumParam336;
                var input13: haxe.io.Bytes = this.input;
                var inPos13: Int = this.inPos;
                var var256: Int = inPos13;
                this.inPos = inPos13 + 1;
                var var258: Int = input13.get(inPos13);
                if (var258 == 128) {
                    var258 = this.input.getInt32(this.inPos);
                    this.inPos += 4;
                }
                if (var258 == 0) {
                    var27 = null;
                } else {
                    var269 = var258 - 1;
                    var276 = [];
                    if (var269 > 0) {
                        var276[var269 - 1] = null;
                    }
                    for (var283 in 0...var269) {
                        var276[var283] = this.readValue(t1);
                    }
                    var27 = var276;
                }
                return var27;
            case PNull(enumParam337):
                t1 = enumParam337;
                var input14: haxe.io.Bytes = this.input;
                var inPos14: Int = this.inPos;
                var var288: Int = inPos14;
                this.inPos = inPos14 + 1;
                if (input14.get(inPos14) == 0) {
                    return null;
                }
                return this.readValue(t1);
            case PUnknown:
                throw "assert";
            case PDynamic:
                return this.getDynamic();
            case PInt64:
                var int64 = this.input.getInt64(this.inPos);
                this.inPos += 8;
                return int64;
            case PFlags(enumParam338):
                enumParam338;
                var input15: haxe.io.Bytes = this.input;
                var inPos15: Int = this.inPos;
                var var305: Int = inPos15;
                this.inPos = inPos15 + 1;
                var var307: Int = input15.get(inPos15);
                if (var307 == 128) {
                    var307 = this.input.getInt32(this.inPos);
                    this.inPos += 4;
                }
                return var307;
            case PStruct:
                return cast this.getStruct();
            default:
                return null;
        }
    }

    public function writeValue(v: Dynamic, t: hxbit.PropTypeDesc): Void {
        var out2: haxe.io.BytesBuffer;
        var b2: hl.Bytes;
        var pos2: Int;
        var out3: haxe.io.BytesBuffer;
        var b3: hl.Bytes;
        var pos3: Int;
        var out4: haxe.io.BytesBuffer;
        var bytesAlignBuffer: hl.Bytes;
        var var18: String;
        var out7: haxe.io.BytesBuffer;
        var b5: hl.Bytes;
        var pos5: Int;
        var ofString2: haxe.io.Bytes;
        var var117: Int;
        var out8: haxe.io.BytesBuffer;
        var b6: hl.Bytes;
        var pos6: Int;
        var out9: haxe.io.BytesBuffer;
        var b7: hl.Bytes;
        var pos7: Int;
        var out10: haxe.io.BytesBuffer;
        var out11: haxe.io.BytesBuffer;
        var b8: hl.Bytes;
        var pos8: Int;
        var var164: Int;
        var out12: haxe.io.BytesBuffer;
        var b9: hl.Bytes;
        var pos9: Int;
        var out13: haxe.io.BytesBuffer;
        var b10: hl.Bytes;
        var pos10: Int;
        var out14: haxe.io.BytesBuffer;
        var v1: haxe.ds.ObjectMap<Dynamic,Dynamic>;
        var out15: haxe.io.BytesBuffer;
        var b11: hl.Bytes;
        var pos11: Int;
        var var26: Array<Dynamic>;
        var keys2: { function hasNext(): Bool; function next(): Dynamic; };
        var var220: Int;
        var out16: haxe.io.BytesBuffer;
        var b12: hl.Bytes;
        var pos12: Int;
        var out17: haxe.io.BytesBuffer;
        var b13: hl.Bytes;
        var pos13: Int;
        var out18: haxe.io.BytesBuffer;
        var v2: haxe.ds.IntMap<Dynamic>;
        var out19: haxe.io.BytesBuffer;
        var b14: hl.Bytes;
        var pos14: Int;
        var var34: Array<Int>;
        var keys3: { function hasNext(): Bool; function next(): Int; };
        var var273: Int;
        var out20: haxe.io.BytesBuffer;
        var b15: hl.Bytes;
        var pos15: Int;
        var out21: haxe.io.BytesBuffer;
        var b16: hl.Bytes;
        var pos16: Int;
        var out22: haxe.io.BytesBuffer;
        var var304: Int;
        var var307: Int;
        var v3: haxe.ds.StringMap<Dynamic>;
        var out23: haxe.io.BytesBuffer;
        var b17: hl.Bytes;
        var pos17: Int;
        var var325: Array<String>;
        var keys4: { function hasNext(): Bool; function next(): String; };
        var var331: Int;
        var out24: haxe.io.BytesBuffer;
        var b18: hl.Bytes;
        var pos18: Int;
        var out25: haxe.io.BytesBuffer;
        var b19: hl.Bytes;
        var pos19: Int;
        var out26: haxe.io.BytesBuffer;
        var var362: Int;
        var var365: String;
        var v4: haxe.ds.EnumValueMap<Dynamic,Dynamic>;
        var out27: haxe.io.BytesBuffer;
        var b20: hl.Bytes;
        var pos20: Int;
        var var385: Array<Dynamic>;
        var k1: { function hasNext(): Bool; function next(): Dynamic; };
        var k2: Dynamic;
        var keys: Array<Dynamic>;
        var var390: Int;
        var out28: haxe.io.BytesBuffer;
        var b21: hl.Bytes;
        var pos21: Int;
        var out29: haxe.io.BytesBuffer;
        var b22: hl.Bytes;
        var pos22: Int;
        var out30: haxe.io.BytesBuffer;
        var out31: haxe.io.BytesBuffer;
        var b23: hl.Bytes;
        var pos23: Int;
        var var437: Int;
        var out32: haxe.io.BytesBuffer;
        var b24: hl.Bytes;
        var pos24: Int;
        var out33: haxe.io.BytesBuffer;
        var b25: hl.Bytes;
        var pos25: Int;
        var out34: haxe.io.BytesBuffer;
        var out35: haxe.io.BytesBuffer;
        var b26: hl.Bytes;
        var pos26: Int;
        var fbits: Int;
        var var483: Array<{ var name: String; var opt: Bool; var type: hxbit.PropTypeDesc; }>;
        var var484: Int;
        var f: { var name: String; var opt: Bool; var type: hxbit.PropTypeDesc; };
        var nullables: Array<{ var name: String; var opt: Bool; var type: hxbit.PropTypeDesc; }>;
        var nullablesLength: Int;
        var var500: Int;
        var out36: haxe.io.BytesBuffer;
        var b27: hl.Bytes;
        var pos27: Int;
        var out37: haxe.io.BytesBuffer;
        var b28: hl.Bytes;
        var pos28: Int;
        var out38: haxe.io.BytesBuffer;
        var var531: Int;
        var nidx: Int;
        var out39: haxe.io.BytesBuffer;
        var b29: hl.Bytes;
        var pos29: Int;
        var var558: Int;
        var out40: haxe.io.BytesBuffer;
        var b30: hl.Bytes;
        var pos30: Int;
        var out41: haxe.io.BytesBuffer;
        var b31: hl.Bytes;
        var pos31: Int;
        var out42: haxe.io.BytesBuffer;
        var out43: haxe.io.BytesBuffer;
        var b32: hl.Bytes;
        var pos32: Int;
        var out44: haxe.io.BytesBuffer;
        var b33: hl.Bytes;
        var pos33: Int;
        var out46: haxe.io.BytesBuffer;
        var b35: hl.Bytes;
        var pos34: Int;
        var out47: haxe.io.BytesBuffer;
        var b36: hl.Bytes;
        var pos35: Int;
        var out48: haxe.io.BytesBuffer;
        switch (t) {
            case PInt:
                var var48: Int = cast(v, Int);
                if (var48 >= 0 && var48 < 128) {
                    out2 = this.out;
                    if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
                        (@:privateAccess out2.__expand(0));
                    }
                    b2 = (@:privateAccess out2.b);
                    pos2 = (@:privateAccess out2.pos);
                    @:privateAccess out2.pos = pos2 + 1;
                    b2[pos2] = var48;
                } else {
                    out3 = this.out;
                    if ((@:privateAccess out3.pos) == (@:privateAccess out3.size)) {
                        (@:privateAccess out3.__expand(0));
                    }
                    b3 = (@:privateAccess out3.b);
                    pos3 = (@:privateAccess out3.pos);
                    @:privateAccess out3.pos = pos3 + 1;
                    b3[pos3] = 128;
                    out4 = this.out;
                    if ((@:privateAccess out4.size) < (@:privateAccess out4.pos) + 4) {
                        (@:privateAccess out4.__expand(0));
                    }
                    (@:privateAccess out4.b).setI32((@:privateAccess out4.pos), var48);
                    @:privateAccess out4.pos += 4;
                }
            case PFloat:
                var var14: Float = cast(v, Float);
                var out5: haxe.io.BytesBuffer = this.out;
                if ((@:privateAccess out5.size) < (@:privateAccess out5.pos) + 4) {
                    (@:privateAccess out5.__expand(0));
                }
                if ((@:privateAccess out5.pos) & 3 == 0) {
                    (@:privateAccess out5.b).setF32((@:privateAccess out5.pos), var14);
                } else {
                    bytesAlignBuffer = (@:privateAccess haxe.io.Bytes.alignBuffer);
                    bytesAlignBuffer.setF32(0, var14);
                    ((@:privateAccess out5.b)).blit((@:privateAccess out5.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
                }
                @:privateAccess out5.pos += 4;
            case PBool:
                var var97: Int = (cast(v, Bool) ? 1 : 0);
                var out6: haxe.io.BytesBuffer = this.out;
                if ((@:privateAccess out6.pos) == (@:privateAccess out6.size)) {
                    (@:privateAccess out6.__expand(0));
                }
                var b4: hl.Bytes = (@:privateAccess out6.b);
                var pos4: Int = (@:privateAccess out6.pos);
                @:privateAccess out6.pos = pos4 + 1;
                b4[pos4] = var97;
            case PString:
                if (v == null) {
                    var18 = null;
                } else {
                    var18 = Std.string(v);
                }
                if (var18 == null) {
                    out7 = this.out;
                    if ((@:privateAccess out7.pos) == (@:privateAccess out7.size)) {
                        (@:privateAccess out7.__expand(0));
                    }
                    b5 = (@:privateAccess out7.b);
                    pos5 = (@:privateAccess out7.pos);
                    @:privateAccess out7.pos = pos5 + 1;
                    b5[pos5] = 0;
                } else {
                    ofString2 = haxe.io.Bytes.ofString(var18, null);
                    var117 = ofString2.length + 1;
                    if (var117 >= 0 && var117 < 128) {
                        out8 = this.out;
                        if ((@:privateAccess out8.pos) == (@:privateAccess out8.size)) {
                            (@:privateAccess out8.__expand(0));
                        }
                        b6 = (@:privateAccess out8.b);
                        pos6 = (@:privateAccess out8.pos);
                        @:privateAccess out8.pos = pos6 + 1;
                        b6[pos6] = var117;
                    } else {
                        out9 = this.out;
                        if ((@:privateAccess out9.pos) == (@:privateAccess out9.size)) {
                            (@:privateAccess out9.__expand(0));
                        }
                        b7 = (@:privateAccess out9.b);
                        pos7 = (@:privateAccess out9.pos);
                        @:privateAccess out9.pos = pos7 + 1;
                        b7[pos7] = 128;
                        out10 = this.out;
                        if ((@:privateAccess out10.size) < (@:privateAccess out10.pos) + 4) {
                            (@:privateAccess out10.__expand(0));
                        }
                        (@:privateAccess out10.b).setI32((@:privateAccess out10.pos), var117);
                        @:privateAccess out10.pos += 4;
                    }
                    (@:privateAccess this.out.__add((@:privateAccess ofString2.b), 0, ofString2.length));
                }
            case PBytes:
                var var152: haxe.io.Bytes = v;
                if (var152 == null) {
                    out11 = this.out;
                    if ((@:privateAccess out11.pos) == (@:privateAccess out11.size)) {
                        (@:privateAccess out11.__expand(0));
                    }
                    b8 = (@:privateAccess out11.b);
                    pos8 = (@:privateAccess out11.pos);
                    @:privateAccess out11.pos = pos8 + 1;
                    b8[pos8] = 0;
                } else {
                    var164 = var152.length + 1;
                    if (var164 >= 0 && var164 < 128) {
                        out12 = this.out;
                        if ((@:privateAccess out12.pos) == (@:privateAccess out12.size)) {
                            (@:privateAccess out12.__expand(0));
                        }
                        b9 = (@:privateAccess out12.b);
                        pos9 = (@:privateAccess out12.pos);
                        @:privateAccess out12.pos = pos9 + 1;
                        b9[pos9] = var164;
                    } else {
                        out13 = this.out;
                        if ((@:privateAccess out13.pos) == (@:privateAccess out13.size)) {
                            (@:privateAccess out13.__expand(0));
                        }
                        b10 = (@:privateAccess out13.b);
                        pos10 = (@:privateAccess out13.pos);
                        @:privateAccess out13.pos = pos10 + 1;
                        b10[pos10] = 128;
                        out14 = this.out;
                        if ((@:privateAccess out14.size) < (@:privateAccess out14.pos) + 4) {
                            (@:privateAccess out14.__expand(0));
                        }
                        (@:privateAccess out14.b).setI32((@:privateAccess out14.pos), var164);
                        @:privateAccess out14.pos += 4;
                    }
                    (@:privateAccess this.out.__add((@:privateAccess var152.b), 0, var152.length));
                }
            case PSerializable(_):
                this.addKnownRef(v);
            case PEnum(name):
                var ser: Dynamic = this.getEnumClass(name);
                if (ser == null) {
                    throw "No enum unserializer found for " + name;
                }
                (ser : Dynamic).doSerialize(this, v);
            case PMap(enumParam674, var7):
                t = var7;
                var k: hxbit.PropTypeDesc = enumParam674;
                switch (k) {
                    case PInt:
                        v2 = v;
                        if (v2 == null) {
                            out19 = this.out;
                            if ((@:privateAccess out19.pos) == (@:privateAccess out19.size)) {
                                (@:privateAccess out19.__expand(0));
                            }
                            b14 = (@:privateAccess out19.b);
                            pos14 = (@:privateAccess out19.pos);
                            @:privateAccess out19.pos = pos14 + 1;
                            b14[pos14] = 0;
                        } else {
                            var34 = ([] : Array<Int>);
                            keys3 = v2.keys();
                            while (keys3.hasNext()) {
                                var34.push(keys3.next());
                            }
                            var273 = var34.length + 1;
                            if (var273 >= 0 && var273 < 128) {
                                out20 = this.out;
                                if ((@:privateAccess out20.pos) == (@:privateAccess out20.size)) {
                                    (@:privateAccess out20.__expand(0));
                                }
                                b15 = (@:privateAccess out20.b);
                                pos15 = (@:privateAccess out20.pos);
                                @:privateAccess out20.pos = pos15 + 1;
                                b15[pos15] = var273;
                            } else {
                                out21 = this.out;
                                if ((@:privateAccess out21.pos) == (@:privateAccess out21.size)) {
                                    (@:privateAccess out21.__expand(0));
                                }
                                b16 = (@:privateAccess out21.b);
                                pos16 = (@:privateAccess out21.pos);
                                @:privateAccess out21.pos = pos16 + 1;
                                b16[pos16] = 128;
                                out22 = this.out;
                                if ((@:privateAccess out22.size) < (@:privateAccess out22.pos) + 4) {
                                    (@:privateAccess out22.__expand(0));
                                }
                                (@:privateAccess out22.b).setI32((@:privateAccess out22.pos), var273);
                                @:privateAccess out22.pos += 4;
                            }
                            var304 = 0;
                            while (true) {
                                if (var304 >= var34.length) {
                                    break;
                                }
                                var307 = var34[var304];
                                var304++;
                                this.writeValue(var307, k);
                                this.writeValue(v2.get(var307), t);
                            }
                        }
                    case PString:
                        v3 = v;
                        if (v3 == null) {
                            out23 = this.out;
                            if ((@:privateAccess out23.pos) == (@:privateAccess out23.size)) {
                                (@:privateAccess out23.__expand(0));
                            }
                            b17 = (@:privateAccess out23.b);
                            pos17 = (@:privateAccess out23.pos);
                            @:privateAccess out23.pos = pos17 + 1;
                            b17[pos17] = 0;
                        } else {
                            var325 = ([] : Array<String>);
                            keys4 = v3.keys();
                            while (keys4.hasNext()) {
                                var325.push(keys4.next());
                            }
                            var331 = var325.length + 1;
                            if (var331 >= 0 && var331 < 128) {
                                out24 = this.out;
                                if ((@:privateAccess out24.pos) == (@:privateAccess out24.size)) {
                                    (@:privateAccess out24.__expand(0));
                                }
                                b18 = (@:privateAccess out24.b);
                                pos18 = (@:privateAccess out24.pos);
                                @:privateAccess out24.pos = pos18 + 1;
                                b18[pos18] = var331;
                            } else {
                                out25 = this.out;
                                if ((@:privateAccess out25.pos) == (@:privateAccess out25.size)) {
                                    (@:privateAccess out25.__expand(0));
                                }
                                b19 = (@:privateAccess out25.b);
                                pos19 = (@:privateAccess out25.pos);
                                @:privateAccess out25.pos = pos19 + 1;
                                b19[pos19] = 128;
                                out26 = this.out;
                                if ((@:privateAccess out26.size) < (@:privateAccess out26.pos) + 4) {
                                    (@:privateAccess out26.__expand(0));
                                }
                                (@:privateAccess out26.b).setI32((@:privateAccess out26.pos), var331);
                                @:privateAccess out26.pos += 4;
                            }
                            var362 = 0;
                            while (true) {
                                if (var362 >= var325.length) {
                                    break;
                                }
                                var365 = var325[var362];
                                var362++;
                                this.writeValue(var365, k);
                                this.writeValue(v3.get(var365), t);
                            }
                        }
                    case PEnum(_):
                        v4 = v;
                        if (v4 == null) {
                            out27 = this.out;
                            if ((@:privateAccess out27.pos) == (@:privateAccess out27.size)) {
                                (@:privateAccess out27.__expand(0));
                            }
                            b20 = (@:privateAccess out27.b);
                            pos20 = (@:privateAccess out27.pos);
                            @:privateAccess out27.pos = pos20 + 1;
                            b20[pos20] = 0;
                            return;
                        }
                        var385 = [];
                        k1 = v4.keys();
                        while (k1.hasNext()) {
                            k2 = k1.next();
                            var385.push(k2);
                        }
                        keys = var385;
                        var390 = keys.length + 1;
                        if (var390 >= 0 && var390 < 128) {
                            out28 = this.out;
                            if ((@:privateAccess out28.pos) == (@:privateAccess out28.size)) {
                                (@:privateAccess out28.__expand(0));
                            }
                            b21 = (@:privateAccess out28.b);
                            pos21 = (@:privateAccess out28.pos);
                            @:privateAccess out28.pos = pos21 + 1;
                            b21[pos21] = var390;
                        } else {
                            out29 = this.out;
                            if ((@:privateAccess out29.pos) == (@:privateAccess out29.size)) {
                                (@:privateAccess out29.__expand(0));
                            }
                            b22 = (@:privateAccess out29.b);
                            pos22 = (@:privateAccess out29.pos);
                            @:privateAccess out29.pos = pos22 + 1;
                            b22[pos22] = 128;
                            out30 = this.out;
                            if ((@:privateAccess out30.size) < (@:privateAccess out30.pos) + 4) {
                                (@:privateAccess out30.__expand(0));
                            }
                            (@:privateAccess out30.b).setI32((@:privateAccess out30.pos), var390);
                            @:privateAccess out30.pos += 4;
                        }
                        for (vk in keys) {
                            this.writeValue(vk, k);
                            this.writeValue(v4.get(vk), t);
                        }
                    default:
                        v1 = v;
                        if (v1 == null) {
                            out15 = this.out;
                            if ((@:privateAccess out15.pos) == (@:privateAccess out15.size)) {
                                (@:privateAccess out15.__expand(0));
                            }
                            b11 = (@:privateAccess out15.b);
                            pos11 = (@:privateAccess out15.pos);
                            @:privateAccess out15.pos = pos11 + 1;
                            b11[pos11] = 0;
                        } else {
                            var26 = [];
                            keys2 = v1.keys();
                            while (keys2.hasNext()) {
                                var26.push(keys2.next());
                            }
                            var220 = var26.length + 1;
                            if (var220 >= 0 && var220 < 128) {
                                out16 = this.out;
                                if ((@:privateAccess out16.pos) == (@:privateAccess out16.size)) {
                                    (@:privateAccess out16.__expand(0));
                                }
                                b12 = (@:privateAccess out16.b);
                                pos12 = (@:privateAccess out16.pos);
                                @:privateAccess out16.pos = pos12 + 1;
                                b12[pos12] = var220;
                            } else {
                                out17 = this.out;
                                if ((@:privateAccess out17.pos) == (@:privateAccess out17.size)) {
                                    (@:privateAccess out17.__expand(0));
                                }
                                b13 = (@:privateAccess out17.b);
                                pos13 = (@:privateAccess out17.pos);
                                @:privateAccess out17.pos = pos13 + 1;
                                b13[pos13] = 128;
                                out18 = this.out;
                                if ((@:privateAccess out18.size) < (@:privateAccess out18.pos) + 4) {
                                    (@:privateAccess out18.__expand(0));
                                }
                                (@:privateAccess out18.b).setI32((@:privateAccess out18.pos), var220);
                                @:privateAccess out18.pos += 4;
                            }
                            for (var253 in var26) {
                                this.writeValue(var253, k);
                                this.writeValue(v1.get(var253), t);
                            }
                        }
                }
            case PArray(var424):
                t = var424;
                var var425: Array<Dynamic> = v;
                if (var425 == null) {
                    out31 = this.out;
                    if ((@:privateAccess out31.pos) == (@:privateAccess out31.size)) {
                        (@:privateAccess out31.__expand(0));
                    }
                    b23 = (@:privateAccess out31.b);
                    pos23 = (@:privateAccess out31.pos);
                    @:privateAccess out31.pos = pos23 + 1;
                    b23[pos23] = 0;
                } else {
                    var437 = var425.length + 1;
                    if (var437 >= 0 && var437 < 128) {
                        out32 = this.out;
                        if ((@:privateAccess out32.pos) == (@:privateAccess out32.size)) {
                            (@:privateAccess out32.__expand(0));
                        }
                        b24 = (@:privateAccess out32.b);
                        pos24 = (@:privateAccess out32.pos);
                        @:privateAccess out32.pos = pos24 + 1;
                        b24[pos24] = var437;
                    } else {
                        out33 = this.out;
                        if ((@:privateAccess out33.pos) == (@:privateAccess out33.size)) {
                            (@:privateAccess out33.__expand(0));
                        }
                        b25 = (@:privateAccess out33.b);
                        pos25 = (@:privateAccess out33.pos);
                        @:privateAccess out33.pos = pos25 + 1;
                        b25[pos25] = 128;
                        out34 = this.out;
                        if ((@:privateAccess out34.size) < (@:privateAccess out34.pos) + 4) {
                            (@:privateAccess out34.__expand(0));
                        }
                        (@:privateAccess out34.b).setI32((@:privateAccess out34.pos), var437);
                        @:privateAccess out34.pos += 4;
                    }
                    for (var470 in var425) {
                        this.writeValue(var470, t);
                    }
                }
            case PObj(fields):
                if (v == null) {
                    out35 = this.out;
                    if ((@:privateAccess out35.pos) == (@:privateAccess out35.size)) {
                        (@:privateAccess out35.__expand(0));
                    }
                    b26 = (@:privateAccess out35.b);
                    pos26 = (@:privateAccess out35.pos);
                    @:privateAccess out35.pos = pos26 + 1;
                    b26[pos26] = 0;
                } else {
                    fbits = 0;
                    var483 = ([] : Array<{ var name: String; var opt: Bool; var type: hxbit.PropTypeDesc; }>);
                    var484 = 0;
                    while (true) {
                        if (var484 >= fields.length) {
                            break;
                        }
                        f = fields[var484];
                        var484++;
                        if (this.isNullable(f.type)) {
                            var483.push(f);
                        }
                    }
                    nullables = var483;
                    nullablesLength = nullables.length;
                    for (i in 0...nullablesLength) {
                        if (Reflect.field(v, nullables[i].name) != null) {
                            fbits = fbits | 1 << i;
                        }
                    }
                    var500 = fbits + 1;
                    if (fbits + 1 >= 0 && fbits + 1 < 128) {
                        out36 = this.out;
                        if ((@:privateAccess out36.pos) == (@:privateAccess out36.size)) {
                            (@:privateAccess out36.__expand(0));
                        }
                        b27 = (@:privateAccess out36.b);
                        pos27 = (@:privateAccess out36.pos);
                        @:privateAccess out36.pos = pos27 + 1;
                        b27[pos27] = var500;
                    } else {
                        out37 = this.out;
                        if ((@:privateAccess out37.pos) == (@:privateAccess out37.size)) {
                            (@:privateAccess out37.__expand(0));
                        }
                        b28 = (@:privateAccess out37.b);
                        pos28 = (@:privateAccess out37.pos);
                        @:privateAccess out37.pos = pos28 + 1;
                        b28[pos28] = 128;
                        out38 = this.out;
                        if ((@:privateAccess out38.size) < (@:privateAccess out38.pos) + 4) {
                            (@:privateAccess out38.__expand(0));
                        }
                        (@:privateAccess out38.b).setI32((@:privateAccess out38.pos), var500);
                        @:privateAccess out38.pos += 4;
                    }
                    var531 = 0;
                    while (true) {
                        if (var531 >= fields.length) {
                            break;
                        }
                        f = fields[var531];
                        var531++;
                        nidx = nullables.indexOf(f, null);
                        if (nidx >= 0 && fbits & 1 << nidx == 0) {
                            continue;
                        }
                        this.writeValue(Reflect.field(v, f.name), f.type);
                    }
                }
            case PAlias(var544):
                t = var544;
                this.writeValue(v, t);
            case PVector(var545):
                t = var545;
                var var546: Array<Dynamic> = v;
                if (var546 == null) {
                    out39 = this.out;
                    if ((@:privateAccess out39.pos) == (@:privateAccess out39.size)) {
                        (@:privateAccess out39.__expand(0));
                    }
                    b29 = (@:privateAccess out39.b);
                    pos29 = (@:privateAccess out39.pos);
                    @:privateAccess out39.pos = pos29 + 1;
                    b29[pos29] = 0;
                } else {
                    var558 = var546.length + 1;
                    if (var558 >= 0 && var558 < 128) {
                        out40 = this.out;
                        if ((@:privateAccess out40.pos) == (@:privateAccess out40.size)) {
                            (@:privateAccess out40.__expand(0));
                        }
                        b30 = (@:privateAccess out40.b);
                        pos30 = (@:privateAccess out40.pos);
                        @:privateAccess out40.pos = pos30 + 1;
                        b30[pos30] = var558;
                    } else {
                        out41 = this.out;
                        if ((@:privateAccess out41.pos) == (@:privateAccess out41.size)) {
                            (@:privateAccess out41.__expand(0));
                        }
                        b31 = (@:privateAccess out41.b);
                        pos31 = (@:privateAccess out41.pos);
                        @:privateAccess out41.pos = pos31 + 1;
                        b31[pos31] = 128;
                        out42 = this.out;
                        if ((@:privateAccess out42.size) < (@:privateAccess out42.pos) + 4) {
                            (@:privateAccess out42.__expand(0));
                        }
                        (@:privateAccess out42.b).setI32((@:privateAccess out42.pos), var558);
                        @:privateAccess out42.pos += 4;
                    }
                    for (var591 in var546) {
                        this.writeValue(var591, t);
                    }
                }
            case PNull(var592):
                t = var592;
                if (v == null) {
                    out43 = this.out;
                    if ((@:privateAccess out43.pos) == (@:privateAccess out43.size)) {
                        (@:privateAccess out43.__expand(0));
                    }
                    b32 = (@:privateAccess out43.b);
                    pos32 = (@:privateAccess out43.pos);
                    @:privateAccess out43.pos = pos32 + 1;
                    b32[pos32] = 0;
                } else {
                    out44 = this.out;
                    if ((@:privateAccess out44.pos) == (@:privateAccess out44.size)) {
                        (@:privateAccess out44.__expand(0));
                    }
                    b33 = (@:privateAccess out44.b);
                    pos33 = (@:privateAccess out44.pos);
                    @:privateAccess out44.pos = pos33 + 1;
                    b33[pos33] = 1;
                    this.writeValue(v, t);
                }
            case PUnknown:
                throw "assert";
            case PDynamic:
                this.addDynamic(v);
            case PInt64:
                var var46 = v;
                var out45: haxe.io.BytesBuffer = this.out;
                if ((@:privateAccess out45.size) < (@:privateAccess out45.pos) + 8) {
                    (@:privateAccess out45.__expand(0));
                }
                (@:privateAccess out45.b).setI32((@:privateAccess out45.pos), var46.low);
                var b34: hl.Bytes = (@:privateAccess out45.b);
                var var624: Int = (@:privateAccess out45.pos) + 4;
                b34.setI32(var624, var46.high);
                @:privateAccess out45.pos += 8;
            case PFlags(enumParam675):
                enumParam675;
                var var631: Int = cast(v, Int);
                if (var631 >= 0 && var631 < 128) {
                    out46 = this.out;
                    if ((@:privateAccess out46.pos) == (@:privateAccess out46.size)) {
                        (@:privateAccess out46.__expand(0));
                    }
                    b35 = (@:privateAccess out46.b);
                    pos34 = (@:privateAccess out46.pos);
                    @:privateAccess out46.pos = pos34 + 1;
                    b35[pos34] = var631;
                } else {
                    out47 = this.out;
                    if ((@:privateAccess out47.pos) == (@:privateAccess out47.size)) {
                        (@:privateAccess out47.__expand(0));
                    }
                    b36 = (@:privateAccess out47.b);
                    pos35 = (@:privateAccess out47.pos);
                    @:privateAccess out47.pos = pos35 + 1;
                    b36[pos35] = 128;
                    out48 = this.out;
                    if ((@:privateAccess out48.size) < (@:privateAccess out48.pos) + 4) {
                        (@:privateAccess out48.__expand(0));
                    }
                    (@:privateAccess out48.b).setI32((@:privateAccess out48.pos), var631);
                    @:privateAccess out48.pos += 4;
                }
            case PStruct:
                this.addStruct(v);
        }
    }
}
