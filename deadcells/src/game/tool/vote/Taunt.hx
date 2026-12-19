// This file has been completely decompiled.
package tool.vote;

import ui.LogManager;

class Taunt extends tool.Cooldown.TwitchVote {
    public static var __clid: Int = hxbit.Serializer.registerClass(tool.vote.Taunt);

    public var words: haxe.ds.StringMap<String>;
    public var reason: String;

    public function new(reason: String) {
        super();
        this.reason = reason;
        super.set_oneVotePerUser(false);
        this.keepOnNextLevel = true;
        this.blinkOnVote = false;
        this.locksTwitchDoor = false;
        super.setDesc(reason);
        this.words = new haxe.ds.StringMap<String>();
        this.words.set("nooo", "Nooo!");
        this.words.set("awww", "Awww...");
        this.words.set(":'(", ":'(");
        this.words.set("ouch", "Ouch!");
        this.words.set("lol", "LOL");
        this.words.set("boo", "Boooo!");
        this.words.set("gitgud", "Git gud!");
        this.words.set("rekt", "Rekt!!");
        this.words.set("boy", "Boi!");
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
    }

    public override function onDelayedVoteInit(): Void {
        super.onDelayedVoteInit();
        super.send(this.reason);
        super.sendChoices();
        super.setExpireS(20.0);
    }

    public override function onVote(m: tool.TwitchMessage, v: { var aliasOf: String; var cmdId: String; var count: Int; var label: String; var value: Dynamic; }, alias: String): Void {
        super.onVote(m, v, alias);
        var w: String = this.words.get(v.cmdId);
        var log2: LogManager = pr.Game.ME.log;
        var mDisplayName: String = m.displayName;
        var random2: Float = Math.random();
        var var15: Float = 15340901 >>> 16;
        var var16: Float = var15 + ((14968347 >>> 16) - var15) * random2;
        var var35: Float = 15340901 >>> 8 & 255;
        var var18: Float = var35 + ((14968347 >>> 8 & 255) - var35) * random2;
        var var46: Float = 15340901 & 255;
        var var20: Float = var46 + ((14968347 & 255) - var46) * random2;
        log2.twitchTaunt(mDisplayName, w, Std.int((var16 > 0.0 ? var16 + 0.5 : (var16 < 0.0 ? var16 - 0.5 : 0.0))) << 16 | Std.int((var18 > 0.0 ? var18 + 0.5 : (var18 < 0.0 ? var18 - 0.5 : 0.0))) << 8 | Std.int((var20 > 0.0 ? var20 + 0.5 : (var20 < 0.0 ? var20 - 0.5 : 0.0))));
    }

    public override function getCLID(): Int {
        return tool.vote.Taunt.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        var words2: haxe.ds.StringMap<String> = this.words;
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
            var var30: Int = var9.length + 1;
            if (var30 >= 0 && var30 < 128) {
                var out3: haxe.io.BytesBuffer;
                out3 = __ctx.out;
                if ((@:privateAccess out3.pos) == (@:privateAccess out3.size)) {
                    (@:privateAccess out3.__expand(0));
                }
                var b3: hl.Bytes;
                b3 = (@:privateAccess out3.b);
                var pos3: Int;
                pos3 = (@:privateAccess out3.pos);
                @:privateAccess out3.pos = pos3 + 1;
                b3[pos3] = var30;
            } else {
                var out4: haxe.io.BytesBuffer;
                out4 = __ctx.out;
                if ((@:privateAccess out4.pos) == (@:privateAccess out4.size)) {
                    (@:privateAccess out4.__expand(0));
                }
                var b4: hl.Bytes;
                b4 = (@:privateAccess out4.b);
                var pos4: Int;
                pos4 = (@:privateAccess out4.pos);
                @:privateAccess out4.pos = pos4 + 1;
                b4[pos4] = 128;
                var out5: haxe.io.BytesBuffer;
                out5 = __ctx.out;
                if ((@:privateAccess out5.size) < (@:privateAccess out5.pos) + 4) {
                    (@:privateAccess out5.__expand(0));
                }
                (@:privateAccess out5.b).setI32((@:privateAccess out5.pos), var30);
                @:privateAccess out5.pos += 4;
            }
            for (var63 in var9) {
                if (var63 == null) {
                    var out6: haxe.io.BytesBuffer;
                    out6 = __ctx.out;
                    if ((@:privateAccess out6.pos) == (@:privateAccess out6.size)) {
                        (@:privateAccess out6.__expand(0));
                    }
                    var b5: hl.Bytes;
                    b5 = (@:privateAccess out6.b);
                    var pos5: Int;
                    pos5 = (@:privateAccess out6.pos);
                    @:privateAccess out6.pos = pos5 + 1;
                    b5[pos5] = 0;
                } else {
                    var ofString2: haxe.io.Bytes;
                    ofString2 = haxe.io.Bytes.ofString(var63, null);
                    var var76: Int;
                    var76 = ofString2.length + 1;
                    if (var76 >= 0 && var76 < 128) {
                        var out7: haxe.io.BytesBuffer;
                        out7 = __ctx.out;
                        if ((@:privateAccess out7.pos) == (@:privateAccess out7.size)) {
                            (@:privateAccess out7.__expand(0));
                        }
                        var b6: hl.Bytes;
                        b6 = (@:privateAccess out7.b);
                        var pos6: Int;
                        pos6 = (@:privateAccess out7.pos);
                        @:privateAccess out7.pos = pos6 + 1;
                        b6[pos6] = var76;
                    } else {
                        var out8: haxe.io.BytesBuffer;
                        out8 = __ctx.out;
                        if ((@:privateAccess out8.pos) == (@:privateAccess out8.size)) {
                            (@:privateAccess out8.__expand(0));
                        }
                        var b7: hl.Bytes;
                        b7 = (@:privateAccess out8.b);
                        var pos7: Int;
                        pos7 = (@:privateAccess out8.pos);
                        @:privateAccess out8.pos = pos7 + 1;
                        b7[pos7] = 128;
                        var out9: haxe.io.BytesBuffer;
                        out9 = __ctx.out;
                        if ((@:privateAccess out9.size) < (@:privateAccess out9.pos) + 4) {
                            (@:privateAccess out9.__expand(0));
                        }
                        (@:privateAccess out9.b).setI32((@:privateAccess out9.pos), var76);
                        @:privateAccess out9.pos += 4;
                    }
                    (@:privateAccess __ctx.out.__add((@:privateAccess ofString2.b), 0, ofString2.length));
                }
                var get2: String;
                get2 = words2.get(var63);
                if (get2 == null) {
                    var out10: haxe.io.BytesBuffer;
                    out10 = __ctx.out;
                    if ((@:privateAccess out10.pos) == (@:privateAccess out10.size)) {
                        (@:privateAccess out10.__expand(0));
                    }
                    var b8: hl.Bytes;
                    b8 = (@:privateAccess out10.b);
                    var pos8: Int;
                    pos8 = (@:privateAccess out10.pos);
                    @:privateAccess out10.pos = pos8 + 1;
                    b8[pos8] = 0;
                } else {
                    var ofString3: haxe.io.Bytes;
                    ofString3 = haxe.io.Bytes.ofString(get2, null);
                    var var124: Int;
                    var124 = ofString3.length + 1;
                    if (var124 >= 0 && var124 < 128) {
                        var out11: haxe.io.BytesBuffer;
                        out11 = __ctx.out;
                        if ((@:privateAccess out11.pos) == (@:privateAccess out11.size)) {
                            (@:privateAccess out11.__expand(0));
                        }
                        var b9: hl.Bytes;
                        b9 = (@:privateAccess out11.b);
                        var pos9: Int;
                        pos9 = (@:privateAccess out11.pos);
                        @:privateAccess out11.pos = pos9 + 1;
                        b9[pos9] = var124;
                    } else {
                        var out12: haxe.io.BytesBuffer;
                        out12 = __ctx.out;
                        if ((@:privateAccess out12.pos) == (@:privateAccess out12.size)) {
                            (@:privateAccess out12.__expand(0));
                        }
                        var b10: hl.Bytes;
                        b10 = (@:privateAccess out12.b);
                        var pos10: Int;
                        pos10 = (@:privateAccess out12.pos);
                        @:privateAccess out12.pos = pos10 + 1;
                        b10[pos10] = 128;
                        var out13: haxe.io.BytesBuffer;
                        out13 = __ctx.out;
                        if ((@:privateAccess out13.size) < (@:privateAccess out13.pos) + 4) {
                            (@:privateAccess out13.__expand(0));
                        }
                        (@:privateAccess out13.b).setI32((@:privateAccess out13.pos), var124);
                        @:privateAccess out13.pos += 4;
                    }
                    (@:privateAccess __ctx.out.__add((@:privateAccess ofString3.b), 0, ofString3.length));
                }
            }
        }
        var reason2: String = this.reason;
        if (reason2 == null) {
            var out14: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out14.pos) == (@:privateAccess out14.size)) {
                (@:privateAccess out14.__expand(0));
            }
            var b11: hl.Bytes = (@:privateAccess out14.b);
            var pos11: Int = (@:privateAccess out14.pos);
            @:privateAccess out14.pos = pos11 + 1;
            b11[pos11] = 0;
        } else {
            var ofString4: haxe.io.Bytes = haxe.io.Bytes.ofString(reason2, null);
            var var173: Int = ofString4.length + 1;
            if (var173 >= 0 && var173 < 128) {
                var out15: haxe.io.BytesBuffer;
                out15 = __ctx.out;
                if ((@:privateAccess out15.pos) == (@:privateAccess out15.size)) {
                    (@:privateAccess out15.__expand(0));
                }
                var b12: hl.Bytes;
                b12 = (@:privateAccess out15.b);
                var pos12: Int;
                pos12 = (@:privateAccess out15.pos);
                @:privateAccess out15.pos = pos12 + 1;
                b12[pos12] = var173;
            } else {
                var out16: haxe.io.BytesBuffer;
                out16 = __ctx.out;
                if ((@:privateAccess out16.pos) == (@:privateAccess out16.size)) {
                    (@:privateAccess out16.__expand(0));
                }
                var b13: hl.Bytes;
                b13 = (@:privateAccess out16.b);
                var pos13: Int;
                pos13 = (@:privateAccess out16.pos);
                @:privateAccess out16.pos = pos13 + 1;
                b13[pos13] = 128;
                var out17: haxe.io.BytesBuffer;
                out17 = __ctx.out;
                if ((@:privateAccess out17.size) < (@:privateAccess out17.pos) + 4) {
                    (@:privateAccess out17.__expand(0));
                }
                (@:privateAccess out17.b).setI32((@:privateAccess out17.pos), var173);
                @:privateAccess out17.pos += 4;
            }
            (@:privateAccess __ctx.out.__add((@:privateAccess ofString4.b), 0, ofString4.length));
        }
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("words");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PMap((hxbit.PropTypeDesc.PString : Dynamic), (hxbit.PropTypeDesc.PString : Dynamic)));
        schema.fieldsNames.push("reason");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PString);
        schema.isFinal = hxbit.Serializer.isClassFinal(tool.vote.Taunt.__clid);
        return schema;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        var var31: Int;
        var var48: Int;
        super.unserialize(__ctx);
                var var18: Int = __ctx.input.get(__ctx.inPos++);
        if (var18 == 128) {
            var18 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        var var25: Int = var18;
        var var8: haxe.ds.StringMap<String>;
        var v0: String;
        if (var18 == 0) {
            var8 = null;
        } else {
            var8 = new haxe.ds.StringMap<String>();
            while (true) {
                var25--;
                if (var25 <= 0) {
                    break;
                }
                                var31 = __ctx.input.get(__ctx.inPos++);
                if (var31 == 128) {
                    var31 = __ctx.input.getInt32(__ctx.inPos);
                    __ctx.inPos += 4;
                }
                var k0: String;
                if (var31 == 0) {
                    k0 = null;
                } else {
                    k0 = __ctx.input.getString(__ctx.inPos, var31 - 1, null);
                    __ctx.inPos += var31 - 1;
                }
                                var48 = __ctx.input.get(__ctx.inPos++);
                if (var48 == 128) {
                    var48 = __ctx.input.getInt32(__ctx.inPos);
                    __ctx.inPos += 4;
                }
                if (var48 == 0) {
                    v0 = null;
                } else {
                    v0 = __ctx.input.getString(__ctx.inPos, var48 - 1, null);
                    __ctx.inPos += var48 - 1;
                }
                var8.set(k0, v0);
            }
        }
        this.words = var8;
                var var66: Int = __ctx.input.get(__ctx.inPos++);
        if (var66 == 128) {
            var66 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        if (var66 == 0) {
            v0 = null;
        } else {
            v0 = __ctx.input.getString(__ctx.inPos, var66 - 1, null);
            __ctx.inPos += var66 - 1;
        }
        this.reason = v0;
    }
}
