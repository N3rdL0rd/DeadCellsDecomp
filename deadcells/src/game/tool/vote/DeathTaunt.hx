// This file has been completely decompiled.
package tool.vote;

class DeathTaunt extends tool.Cooldown.TwitchVote {
    public static var __clid: Int = hxbit.Serializer.registerClass(tool.vote.DeathTaunt);

    public var words: haxe.ds.StringMap<Dynamic>;
    public var reason: String;

    public function new(reason: String) {
        super();
        this.reason = reason;
        super.set_oneVotePerUser(false);
        this.keepOnNextLevel = true;
        this.blinkOnVote = false;
        this.locksTwitchDoor = false;
        super.setDesc(reason);
        this.words = new haxe.ds.StringMap<Dynamic>();
        this.words.set("nooo", { s: Lang.t.get("Nooon !", null), c: 14149643 });
        this.words.set("awww", { s: "Awww...", c: 14149643 });
        this.words.set(":'(", { s: ":'(", c: 14149643 });
        this.words.set("ouch", { s: Lang.t.get("Ouch !", null), c: 14149643 });
        this.words.set("<3", { s: "<3", c: 14149643 });
        this.words.set("lol", { s: "LOL", c: 14293055 });
        this.words.set("boo", { s: "Boooo!", c: 14293055 });
        this.words.set("gitgud", { s: "Git gud!", c: 14293055 });
        this.words.set("rekt", { s: "Rekt!!", c: 14293055 });
        this.words.set("boy", { s: "Boi!", c: 6456272 });
        var k: { function hasNext(): Bool; function next(): String; } = this.words.keys();
        while (k.hasNext()) {
            var k1: String = k.next();
            super.addVoteOption(k1, null, null);
        }
        super.addAlias("booo", "boo");
        super.addAlias("boooo", "boo");
        super.addAlias("rofl", "lol");
        super.addAlias("lawl", "lol");
        super.addAlias("lool", "lol");
        super.addAlias("loool", "lol");
        super.addAlias("noo", "nooo");
        super.addAlias("noooo", "nooo");
        super.addAlias("aw", "awww");
        super.addAlias("aww", "awww");
        super.addAlias("awwww", "awww");
        super.addAlias("sad", ":'(");
        super.addAlias("toobad", ":'(");
        super.addAlias("rect", "rekt");
        super.addAlias("boi", "boy");
        super.addAlias("love", "<3");
    }

    public override function onDelayedVoteInit(): Void {
        super.onDelayedVoteInit();
        super.send(this.reason);
        super.sendChoices();
        super.setExpireS(20.0);
    }

    public override function onVote(m: tool.TwitchMessage, v: { var aliasOf: String; var cmdId: String; var count: Int; var label: String; var value: Dynamic; }, alias: String): Void {
        super.onVote(m, v, alias);
        var w: { var c: Int; var s: String; } = this.words.get(v.cmdId);
        pr.Game.ME.log.twitchTaunt(m.displayName, w.s, w.c);
    }

    public override function getCLID(): Int {
        return tool.vote.DeathTaunt.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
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
        var var78: Int;
        var out7: haxe.io.BytesBuffer;
        var b6: hl.Bytes;
        var pos6: Int;
        var out8: haxe.io.BytesBuffer;
        var b7: hl.Bytes;
        var pos7: Int;
        var out9: haxe.io.BytesBuffer;
        var get2: { var c: Int; var s: String; };
        var out10: haxe.io.BytesBuffer;
        var b8: hl.Bytes;
        var pos8: Int;
        var var122: Int;
        var var126: Int;
        var out11: haxe.io.BytesBuffer;
        var b9: hl.Bytes;
        var pos9: Int;
        var out12: haxe.io.BytesBuffer;
        var b10: hl.Bytes;
        var pos10: Int;
        var out13: haxe.io.BytesBuffer;
        var c2: Int;
        var out14: haxe.io.BytesBuffer;
        var b11: hl.Bytes;
        var pos11: Int;
        var out15: haxe.io.BytesBuffer;
        var b12: hl.Bytes;
        var pos12: Int;
        var out16: haxe.io.BytesBuffer;
        var s2: String;
        var out17: haxe.io.BytesBuffer;
        var b13: hl.Bytes;
        var pos13: Int;
        var ofString3: haxe.io.Bytes;
        var var204: Int;
        var out18: haxe.io.BytesBuffer;
        var b14: hl.Bytes;
        var pos14: Int;
        var out19: haxe.io.BytesBuffer;
        var b15: hl.Bytes;
        var pos15: Int;
        var out20: haxe.io.BytesBuffer;
        var out22: haxe.io.BytesBuffer;
        var b17: hl.Bytes;
        var pos17: Int;
        var out23: haxe.io.BytesBuffer;
        var b18: hl.Bytes;
        var pos18: Int;
        var out24: haxe.io.BytesBuffer;
        super.serialize(__ctx);
        var words2: haxe.ds.StringMap<Dynamic> = this.words;
        if (words2 == null) {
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
            var keys2: { function hasNext(): Bool; function next(): String; } = words2.keys();
            while (keys2.hasNext()) {
                var9.push(keys2.next());
            }
            var var32: Int = var9.length + 1;
            if (var32 >= 0 && var32 < 128) {
                out3 = __ctx.out;
                if ((@:privateAccess out3.pos) == (@:privateAccess out3.size)) {
                    (@:privateAccess out3.__expand(0));
                }
                b3 = (@:privateAccess out3.b);
                pos3 = (@:privateAccess out3.pos);
                @:privateAccess out3.pos = pos3 + 1;
                b3[pos3] = var32;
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
                (@:privateAccess out5.b).setI32((@:privateAccess out5.pos), var32);
                @:privateAccess out5.pos += 4;
            }
            for (var65 in var9) {
                if (var65 == null) {
                    out6 = __ctx.out;
                    if ((@:privateAccess out6.pos) == (@:privateAccess out6.size)) {
                        (@:privateAccess out6.__expand(0));
                    }
                    b5 = (@:privateAccess out6.b);
                    pos5 = (@:privateAccess out6.pos);
                    @:privateAccess out6.pos = pos5 + 1;
                    b5[pos5] = 0;
                } else {
                    ofString2 = haxe.io.Bytes.ofString(var65, null);
                    var78 = ofString2.length + 1;
                    if (var78 >= 0 && var78 < 128) {
                        out7 = __ctx.out;
                        if ((@:privateAccess out7.pos) == (@:privateAccess out7.size)) {
                            (@:privateAccess out7.__expand(0));
                        }
                        b6 = (@:privateAccess out7.b);
                        pos6 = (@:privateAccess out7.pos);
                        @:privateAccess out7.pos = pos6 + 1;
                        b6[pos6] = var78;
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
                        (@:privateAccess out9.b).setI32((@:privateAccess out9.pos), var78);
                        @:privateAccess out9.pos += 4;
                    }
                    (@:privateAccess __ctx.out.__add((@:privateAccess ofString2.b), 0, ofString2.length));
                }
                get2 = words2.get(var65);
                if (get2 == null) {
                    out10 = __ctx.out;
                    if ((@:privateAccess out10.pos) == (@:privateAccess out10.size)) {
                        (@:privateAccess out10.__expand(0));
                    }
                    b8 = (@:privateAccess out10.b);
                    pos8 = (@:privateAccess out10.pos);
                    @:privateAccess out10.pos = pos8 + 1;
                    b8[pos8] = 0;
                } else {
                    var122 = 0;
                    if (get2.s != null) {
                        var122 = var122 | 1;
                    }
                    var126 = var122 + 1;
                    if (var122 + 1 >= 0 && var122 + 1 < 128) {
                        out11 = __ctx.out;
                        if ((@:privateAccess out11.pos) == (@:privateAccess out11.size)) {
                            (@:privateAccess out11.__expand(0));
                        }
                        b9 = (@:privateAccess out11.b);
                        pos9 = (@:privateAccess out11.pos);
                        @:privateAccess out11.pos = pos9 + 1;
                        b9[pos9] = var126;
                    } else {
                        out12 = __ctx.out;
                        if ((@:privateAccess out12.pos) == (@:privateAccess out12.size)) {
                            (@:privateAccess out12.__expand(0));
                        }
                        b10 = (@:privateAccess out12.b);
                        pos10 = (@:privateAccess out12.pos);
                        @:privateAccess out12.pos = pos10 + 1;
                        b10[pos10] = 128;
                        out13 = __ctx.out;
                        if ((@:privateAccess out13.size) < (@:privateAccess out13.pos) + 4) {
                            (@:privateAccess out13.__expand(0));
                        }
                        (@:privateAccess out13.b).setI32((@:privateAccess out13.pos), var126);
                        @:privateAccess out13.pos += 4;
                    }
                    c2 = get2.c;
                    if (c2 >= 0 && c2 < 128) {
                        out14 = __ctx.out;
                        if ((@:privateAccess out14.pos) == (@:privateAccess out14.size)) {
                            (@:privateAccess out14.__expand(0));
                        }
                        b11 = (@:privateAccess out14.b);
                        pos11 = (@:privateAccess out14.pos);
                        @:privateAccess out14.pos = pos11 + 1;
                        b11[pos11] = c2;
                    } else {
                        out15 = __ctx.out;
                        if ((@:privateAccess out15.pos) == (@:privateAccess out15.size)) {
                            (@:privateAccess out15.__expand(0));
                        }
                        b12 = (@:privateAccess out15.b);
                        pos12 = (@:privateAccess out15.pos);
                        @:privateAccess out15.pos = pos12 + 1;
                        b12[pos12] = 128;
                        out16 = __ctx.out;
                        if ((@:privateAccess out16.size) < (@:privateAccess out16.pos) + 4) {
                            (@:privateAccess out16.__expand(0));
                        }
                        (@:privateAccess out16.b).setI32((@:privateAccess out16.pos), c2);
                        @:privateAccess out16.pos += 4;
                    }
                    if (var122 & 1 != 0) {
                        s2 = get2.s;
                        if (s2 == null) {
                            out17 = __ctx.out;
                            if ((@:privateAccess out17.pos) == (@:privateAccess out17.size)) {
                                (@:privateAccess out17.__expand(0));
                            }
                            b13 = (@:privateAccess out17.b);
                            pos13 = (@:privateAccess out17.pos);
                            @:privateAccess out17.pos = pos13 + 1;
                            b13[pos13] = 0;
                        } else {
                            ofString3 = haxe.io.Bytes.ofString(s2, null);
                            var204 = ofString3.length + 1;
                            if (var204 >= 0 && var204 < 128) {
                                out18 = __ctx.out;
                                if ((@:privateAccess out18.pos) == (@:privateAccess out18.size)) {
                                    (@:privateAccess out18.__expand(0));
                                }
                                b14 = (@:privateAccess out18.b);
                                pos14 = (@:privateAccess out18.pos);
                                @:privateAccess out18.pos = pos14 + 1;
                                b14[pos14] = var204;
                            } else {
                                out19 = __ctx.out;
                                if ((@:privateAccess out19.pos) == (@:privateAccess out19.size)) {
                                    (@:privateAccess out19.__expand(0));
                                }
                                b15 = (@:privateAccess out19.b);
                                pos15 = (@:privateAccess out19.pos);
                                @:privateAccess out19.pos = pos15 + 1;
                                b15[pos15] = 128;
                                out20 = __ctx.out;
                                if ((@:privateAccess out20.size) < (@:privateAccess out20.pos) + 4) {
                                    (@:privateAccess out20.__expand(0));
                                }
                                (@:privateAccess out20.b).setI32((@:privateAccess out20.pos), var204);
                                @:privateAccess out20.pos += 4;
                            }
                            (@:privateAccess __ctx.out.__add((@:privateAccess ofString3.b), 0, ofString3.length));
                        }
                    }
                }
            }
        }
        var reason2: String = this.reason;
        if (reason2 == null) {
            var out21: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out21.pos) == (@:privateAccess out21.size)) {
                (@:privateAccess out21.__expand(0));
            }
            var b16: hl.Bytes = (@:privateAccess out21.b);
            var pos16: Int = (@:privateAccess out21.pos);
            @:privateAccess out21.pos = pos16 + 1;
            b16[pos16] = 0;
        } else {
            var ofString4: haxe.io.Bytes = haxe.io.Bytes.ofString(reason2, null);
            var var253: Int = ofString4.length + 1;
            if (var253 >= 0 && var253 < 128) {
                out22 = __ctx.out;
                if ((@:privateAccess out22.pos) == (@:privateAccess out22.size)) {
                    (@:privateAccess out22.__expand(0));
                }
                b17 = (@:privateAccess out22.b);
                pos17 = (@:privateAccess out22.pos);
                @:privateAccess out22.pos = pos17 + 1;
                b17[pos17] = var253;
            } else {
                out23 = __ctx.out;
                if ((@:privateAccess out23.pos) == (@:privateAccess out23.size)) {
                    (@:privateAccess out23.__expand(0));
                }
                b18 = (@:privateAccess out23.b);
                pos18 = (@:privateAccess out23.pos);
                @:privateAccess out23.pos = pos18 + 1;
                b18[pos18] = 128;
                out24 = __ctx.out;
                if ((@:privateAccess out24.size) < (@:privateAccess out24.pos) + 4) {
                    (@:privateAccess out24.__expand(0));
                }
                (@:privateAccess out24.b).setI32((@:privateAccess out24.pos), var253);
                @:privateAccess out24.pos += 4;
            }
            (@:privateAccess __ctx.out.__add((@:privateAccess ofString4.b), 0, ofString4.length));
        }
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("words");
        var schemaFieldsTypes: Array<hxbit.PropTypeDesc> = cast schema.fieldsTypes;
        var var5: hxbit.PropTypeDesc = hxbit.PropTypeDesc.PString;
        var var8: hl.NativeArray<{ var name: String; var opt: Bool; var type: hxbit.PropTypeDesc; }> = new hl.NativeArray<{ var name: String; var opt: Bool; var type: hxbit.PropTypeDesc; }>(2);
        var8[0] = cast { name: "c", opt: false, type: hxbit.PropTypeDesc.PInt };
        var8[1] = cast { name: "s", opt: false, type: hxbit.PropTypeDesc.PString };
        schemaFieldsTypes.push(hxbit.PropTypeDesc.PMap((var5 : Dynamic), (hxbit.PropTypeDesc.PObj(cast hl.types.ArrayObj.alloc(var8)) : Dynamic)));
        schema.fieldsNames.push("reason");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PString);
        schema.isFinal = hxbit.Serializer.isClassFinal(tool.vote.DeathTaunt.__clid);
        return schema;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        var var8: haxe.ds.StringMap<{ var c: Int; var s: String; }>;
        var input3: haxe.io.Bytes;
        var inPos3: Int;
        var var34: Int;
        var var36: Int;
        var k0: String;
        var input4: haxe.io.Bytes;
        var inPos4: Int;
        var var51: Int;
        var var53: Int;
        var v0: { var c: Int; var s: String; };
        var var16: String;
        var input5: haxe.io.Bytes;
        var inPos5: Int;
        var var64: Int;
        var var66: Int;
        var input6: haxe.io.Bytes;
        var inPos6: Int;
        var var77: Int;
        var var79: Int;
        var var21: String;
        var v01: String;
        super.unserialize(__ctx);
        var input2: haxe.io.Bytes = __ctx.input;
        var inPos2: Int = __ctx.inPos;
        var var5: Int = inPos2;
        __ctx.inPos = inPos2 + 1;
        var var23: Int = input2.get(inPos2);
        if (var23 == 128) {
            var23 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        var var30: Int = var23;
        if (var23 == 0) {
            var8 = null;
        } else {
            var8 = new haxe.ds.StringMap<{ var c: Int; var s: String; }>();
            while (true) {
                var30--;
                if (var30 <= 0) {
                    break;
                }
                input3 = __ctx.input;
                inPos3 = __ctx.inPos;
                var34 = inPos3;
                __ctx.inPos = inPos3 + 1;
                var36 = input3.get(inPos3);
                if (var36 == 128) {
                    var36 = __ctx.input.getInt32(__ctx.inPos);
                    __ctx.inPos += 4;
                }
                if (var36 == 0) {
                    k0 = null;
                } else {
                    k0 = __ctx.input.getString(__ctx.inPos, var36 - 1, null);
                    __ctx.inPos += var36 - 1;
                }
                input4 = __ctx.input;
                inPos4 = __ctx.inPos;
                var51 = inPos4;
                __ctx.inPos = inPos4 + 1;
                var53 = input4.get(inPos4);
                if (var53 == 128) {
                    var53 = __ctx.input.getInt32(__ctx.inPos);
                    __ctx.inPos += 4;
                }
                if (var53 == 0) {
                    v0 = null;
                } else {
                    var16 = null;
                    input5 = __ctx.input;
                    inPos5 = __ctx.inPos;
                    var64 = inPos5;
                    __ctx.inPos = inPos5 + 1;
                    var66 = input5.get(inPos5);
                    if (var66 == 128) {
                        var66 = __ctx.input.getInt32(__ctx.inPos);
                        __ctx.inPos += 4;
                    }
                    if (var53 - 1 & 1 != 0) {
                        input6 = __ctx.input;
                        inPos6 = __ctx.inPos;
                        var77 = inPos6;
                        __ctx.inPos = inPos6 + 1;
                        var79 = input6.get(inPos6);
                        if (var79 == 128) {
                            var79 = __ctx.input.getInt32(__ctx.inPos);
                            __ctx.inPos += 4;
                        }
                        if (var79 == 0) {
                            var21 = null;
                        } else {
                            var21 = __ctx.input.getString(__ctx.inPos, var79 - 1, null);
                            __ctx.inPos += var79 - 1;
                        }
                        var16 = var21;
                    }
                    v0 = { c: var66, s: var16 };
                }
                var8.set(k0, v0);
            }
        }
        this.words = var8;
        var input7: haxe.io.Bytes = __ctx.input;
        var inPos7: Int = __ctx.inPos;
        var var95: Int = inPos7;
        __ctx.inPos = inPos7 + 1;
        var var97: Int = input7.get(inPos7);
        if (var97 == 128) {
            var97 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        if (var97 == 0) {
            v01 = null;
        } else {
            v01 = __ctx.input.getString(__ctx.inPos, var97 - 1, null);
            __ctx.inPos += var97 - 1;
        }
        this.reason = v01;
    }
}
