// This file has been completely decompiled.
package tool.vote;

import libs.data.GetText;
class SecretTip extends tool.Cooldown.TwitchVote {
    public static var USER_LOCK_S: Int = 10;
    public static var GC_S: Int = 10;
    public static var __clid: Int = hxbit.Serializer.registerClass(tool.vote.SecretTip);

    public var userVotesTimer: Array<{ var t: Float; var u: String; }>;
    public var recentCount: Int;

    public function new() {
        this.recentCount = 0;
        super();
        this.userVotesTimer = ([] : Array<{ var t: Float; var u: String; }>);
        super.set_oneVotePerUser(true);
        this.visible = false;
        super.addVoteOption("secret", null, null);
        super.addAlias("secrets", "secret");
        super.setExpireS(99999.0);
    }

    public static function onSecretFound(): Void {
        if (pr.Game.ME == null || pr.Game.ME.destroyed) {
            return;
        }
        var twitchVotes2: Array<tool.Cooldown.TwitchVote> = cast pr.Game.ME.twitchVotes;
        for (v in twitchVotes2) {
            if (Std.is(v, tool.vote.SecretTip) && !v.isSuspended()) {
                v.userVotes = new haxe.ds.StringMap<Bool>();
            }
        }
    }

    public override function markUser(u: String): Void {
        super.markUser(u);
        this.userVotesTimer.push(cast { u: u, t: 60 * tool.vote.SecretTip.USER_LOCK_S });
    }

    public override function acceptsVote(m: tool.TwitchMessage): Bool {
        if (super.acceptsVote(m) && pr.Game.ME.hero.cd.fastCheck.exists(427819008)) {
            return Main.ME.options.twitchSecretTip;
        }
        return false;
    }

    public override function onVote(m: tool.TwitchMessage, v: { var aliasOf: String; var cmdId: String; var count: Int; var label: String; var value: Dynamic; }, alias: String): Void {
        var cdInst: tool.Cooldown.CdInst;
        super.onVote(m, v, alias);
        if (!this.cd.fastCheck.exists(436207616)) {
            this.recentCount = 0;
        }
        var cd2: tool.Cooldown = this.cd;
        var var30: Float = Math.ffloor(30.0 * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(436207616);
        if (get2 == null || var30 >= get2.frames || !false) {
            if (var30 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var30;
                } else {
                    cdInst = new tool.Cooldown.CdInst(436207616, var30);
                    cd2.fastCheck.set(436207616, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
        this.recentCount++;
        var recentCount2: Int = this.recentCount;
        switch (recentCount2) {
            case 1, 2:
                pr.Game.ME.log.twitchTaunt(m.displayName, GetText.inlineL113(Lang.t, "..secret ?", null), 7629272);
            case 3, 4, 5:
                pr.Game.ME.log.twitchTaunt(m.displayName, GetText.inlineL113(Lang.t, "Secret !", null), 8716259);
            default:
                pr.Game.ME.log.twitchTaunt(m.displayName, GetText.inlineL113(Lang.t, "SECRET !!", null), 16770871);
        }
    }

    public override function update(): Void {
        var var17: Bool;
        var cdInst: tool.Cooldown.CdInst;
        var t2: Float;
        super.update();
        for (v in this.userVotesTimer) {
            if (!(0.0 >= v.t) && this.userVotes.exists(v.u)) {
                v.t -= this.dt;
                if (v.t <= 0.0) {
                    this.userVotes.remove(v.u);
                }
            }
        }
        var cd2: tool.Cooldown = this.cd;
        var var35: Float = tool.vote.SecretTip.GC_S * this.cd.baseFps;
        if (cd2.fastCheck.exists(440401920)) {
            var17 = true;
        } else {
            var var40: Float = Math.ffloor(var35 * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(440401920);
            if (get2 == null || var40 >= get2.frames || !false) {
                if (var40 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        cd2.cdList.remove(get2);
                        get2.frames = 0.0;
                        cd2.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var40;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(440401920, var40);
                        cd2.fastCheck.set(440401920, cdInst);
                        cd2.cdList.push(cdInst);
                    }
                }
            }
            var17 = false;
        }
        if (!var17) {
            var i: Int = 0;
            while (i < this.userVotesTimer.length) {
                t2 = this.userVotesTimer[i].t;
                if (t2 <= 0.0) {
                    this.userVotesTimer.splice(i, 1);
                } else {
                    i++;
                }
            }
        }
    }

    public override function getCLID(): Int {
        return tool.vote.SecretTip.__clid;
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
        var var70: Int;
        var var74: Int;
        var out7: haxe.io.BytesBuffer;
        var b6: hl.Bytes;
        var pos6: Int;
        var out8: haxe.io.BytesBuffer;
        var b7: hl.Bytes;
        var pos7: Int;
        var out9: haxe.io.BytesBuffer;
        var t2: Float;
        var out10: haxe.io.BytesBuffer;
        var bytesAlignBuffer: hl.Bytes;
        var u2: String;
        var out11: haxe.io.BytesBuffer;
        var b8: hl.Bytes;
        var pos8: Int;
        var ofString2: haxe.io.Bytes;
        var var141: Int;
        var out12: haxe.io.BytesBuffer;
        var b9: hl.Bytes;
        var pos9: Int;
        var out13: haxe.io.BytesBuffer;
        var b10: hl.Bytes;
        var pos10: Int;
        var out14: haxe.io.BytesBuffer;
        super.serialize(__ctx);
        var userVotesTimer2: Array<{ var t: Float; var u: String; }> = cast this.userVotesTimer;
        if (userVotesTimer2 == null) {
            var out2: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
                (@:privateAccess out2.__expand(0));
            }
            var b2: hl.Bytes = (@:privateAccess out2.b);
            var pos2: Int = (@:privateAccess out2.pos);
            @:privateAccess out2.pos = pos2 + 1;
            b2[pos2] = 0;
        } else {
            var var28: Int = userVotesTimer2.length + 1;
            if (var28 >= 0 && var28 < 128) {
                out3 = __ctx.out;
                if ((@:privateAccess out3.pos) == (@:privateAccess out3.size)) {
                    (@:privateAccess out3.__expand(0));
                }
                b3 = (@:privateAccess out3.b);
                pos3 = (@:privateAccess out3.pos);
                @:privateAccess out3.pos = pos3 + 1;
                b3[pos3] = var28;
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
                (@:privateAccess out5.b).setI32((@:privateAccess out5.pos), var28);
                @:privateAccess out5.pos += 4;
            }
            for (var11 in userVotesTimer2) {
                if (var11 == null) {
                    out6 = __ctx.out;
                    if ((@:privateAccess out6.pos) == (@:privateAccess out6.size)) {
                        (@:privateAccess out6.__expand(0));
                    }
                    b5 = (@:privateAccess out6.b);
                    pos5 = (@:privateAccess out6.pos);
                    @:privateAccess out6.pos = pos5 + 1;
                    b5[pos5] = 0;
                } else {
                    var70 = 0;
                    if (var11.u != null) {
                        var70 = var70 | 1;
                    }
                    var74 = var70 + 1;
                    if (var70 + 1 >= 0 && var70 + 1 < 128) {
                        out7 = __ctx.out;
                        if ((@:privateAccess out7.pos) == (@:privateAccess out7.size)) {
                            (@:privateAccess out7.__expand(0));
                        }
                        b6 = (@:privateAccess out7.b);
                        pos6 = (@:privateAccess out7.pos);
                        @:privateAccess out7.pos = pos6 + 1;
                        b6[pos6] = var74;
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
                        (@:privateAccess out9.b).setI32((@:privateAccess out9.pos), var74);
                        @:privateAccess out9.pos += 4;
                    }
                    t2 = var11.t;
                    out10 = __ctx.out;
                    if ((@:privateAccess out10.size) < (@:privateAccess out10.pos) + 4) {
                        (@:privateAccess out10.__expand(0));
                    }
                    if ((@:privateAccess out10.pos) & 3 == 0) {
                        (@:privateAccess out10.b).setF32((@:privateAccess out10.pos), t2);
                    } else {
                        bytesAlignBuffer = (@:privateAccess haxe.io.Bytes.alignBuffer);
                        bytesAlignBuffer.setF32(0, t2);
                        ((@:privateAccess out10.b)).blit((@:privateAccess out10.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
                    }
                    @:privateAccess out10.pos += 4;
                    if (var70 & 1 != 0) {
                        u2 = var11.u;
                        if (u2 == null) {
                            out11 = __ctx.out;
                            if ((@:privateAccess out11.pos) == (@:privateAccess out11.size)) {
                                (@:privateAccess out11.__expand(0));
                            }
                            b8 = (@:privateAccess out11.b);
                            pos8 = (@:privateAccess out11.pos);
                            @:privateAccess out11.pos = pos8 + 1;
                            b8[pos8] = 0;
                        } else {
                            ofString2 = haxe.io.Bytes.ofString(u2, null);
                            var141 = ofString2.length + 1;
                            if (var141 >= 0 && var141 < 128) {
                                out12 = __ctx.out;
                                if ((@:privateAccess out12.pos) == (@:privateAccess out12.size)) {
                                    (@:privateAccess out12.__expand(0));
                                }
                                b9 = (@:privateAccess out12.b);
                                pos9 = (@:privateAccess out12.pos);
                                @:privateAccess out12.pos = pos9 + 1;
                                b9[pos9] = var141;
                            } else {
                                out13 = __ctx.out;
                                if ((@:privateAccess out13.pos) == (@:privateAccess out13.size)) {
                                    (@:privateAccess out13.__expand(0));
                                }
                                b10 = (@:privateAccess out13.b);
                                pos10 = (@:privateAccess out13.pos);
                                @:privateAccess out13.pos = pos10 + 1;
                                b10[pos10] = 128;
                                out14 = __ctx.out;
                                if ((@:privateAccess out14.size) < (@:privateAccess out14.pos) + 4) {
                                    (@:privateAccess out14.__expand(0));
                                }
                                (@:privateAccess out14.b).setI32((@:privateAccess out14.pos), var141);
                                @:privateAccess out14.pos += 4;
                            }
                            (@:privateAccess __ctx.out.__add((@:privateAccess ofString2.b), 0, ofString2.length));
                        }
                    }
                }
            }
        }
        var recentCount2: Int = this.recentCount;
        if (recentCount2 >= 0 && recentCount2 < 128) {
            var out15: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out15.pos) == (@:privateAccess out15.size)) {
                (@:privateAccess out15.__expand(0));
            }
            var b11: hl.Bytes = (@:privateAccess out15.b);
            var pos11: Int = (@:privateAccess out15.pos);
            @:privateAccess out15.pos = pos11 + 1;
            b11[pos11] = recentCount2;
        } else {
            var out16: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out16.pos) == (@:privateAccess out16.size)) {
                (@:privateAccess out16.__expand(0));
            }
            var b12: hl.Bytes = (@:privateAccess out16.b);
            var pos12: Int = (@:privateAccess out16.pos);
            @:privateAccess out16.pos = pos12 + 1;
            b12[pos12] = 128;
            var out17: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out17.size) < (@:privateAccess out17.pos) + 4) {
                (@:privateAccess out17.__expand(0));
            }
            (@:privateAccess out17.b).setI32((@:privateAccess out17.pos), recentCount2);
            @:privateAccess out17.pos += 4;
        }
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("userVotesTimer");
        var schemaFieldsTypes: Array<hxbit.PropTypeDesc> = cast schema.fieldsTypes;
        var var7: hl.NativeArray<{ var name: String; var opt: Bool; var type: hxbit.PropTypeDesc; }> = new hl.NativeArray<{ var name: String; var opt: Bool; var type: hxbit.PropTypeDesc; }>(2);
        var7[0] = cast { name: "t", opt: false, type: hxbit.PropTypeDesc.PFloat };
        var7[1] = cast { name: "u", opt: false, type: hxbit.PropTypeDesc.PString };
        schemaFieldsTypes.push(hxbit.PropTypeDesc.PArray((hxbit.PropTypeDesc.PObj(cast hl.types.ArrayObj.alloc(var7)) : Dynamic)));
        schema.fieldsNames.push("recentCount");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.isFinal = hxbit.Serializer.isClassFinal(tool.vote.SecretTip.__clid);
        return schema;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.recentCount = 0;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        var var8: Array<{ var t: Float; var u: String; }>;
        var input3: haxe.io.Bytes;
        var inPos3: Int;
        var var13: Int;
        var var38: Int;
        var e0: { var t: Float; var u: String; };
        var var17: String;
        var float: Float;
        var input4: haxe.io.Bytes;
        var inPos4: Int;
        var var57: Int;
        var var59: Int;
        var var21: String;
        super.unserialize(__ctx);
        var input2: haxe.io.Bytes = __ctx.input;
        var inPos2: Int = __ctx.inPos;
        var var5: Int = inPos2;
        __ctx.inPos = inPos2 + 1;
        var var24: Int = input2.get(inPos2);
        if (var24 == 128) {
            var24 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        if (var24 == 0) {
            var8 = null;
        } else {
            var8 = ([] : Array<{ var t: Float; var u: String; }>);
            var var35: Int = var24 - 1;
            for (var11 in 0...var35) {
                input3 = __ctx.input;
                inPos3 = __ctx.inPos;
                var13 = inPos3;
                __ctx.inPos = inPos3 + 1;
                var38 = input3.get(inPos3);
                if (var38 == 128) {
                    var38 = __ctx.input.getInt32(__ctx.inPos);
                    __ctx.inPos += 4;
                }
                if (var38 == 0) {
                    e0 = null;
                } else {
                    var17 = null;
                    float = __ctx.input.getFloat(__ctx.inPos);
                    __ctx.inPos += 4;
                    if (var38 - 1 & 1 != 0) {
                        input4 = __ctx.input;
                        inPos4 = __ctx.inPos;
                        var57 = inPos4;
                        __ctx.inPos = inPos4 + 1;
                        var59 = input4.get(inPos4);
                        if (var59 == 128) {
                            var59 = __ctx.input.getInt32(__ctx.inPos);
                            __ctx.inPos += 4;
                        }
                        if (var59 == 0) {
                            var21 = null;
                        } else {
                            var21 = __ctx.input.getString(__ctx.inPos, var59 - 1, null);
                            __ctx.inPos += var59 - 1;
                        }
                        var17 = var21;
                    }
                    e0 = { t: float, u: var17 };
                }
                var8[var11] = e0;
            }
        }
        this.userVotesTimer = var8;
        var input5: haxe.io.Bytes = __ctx.input;
        var inPos5: Int = __ctx.inPos;
        var var76: Int = inPos5;
        __ctx.inPos = inPos5 + 1;
        var var78: Int = input5.get(inPos5);
        if (var78 == 128) {
            var78 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.recentCount = var78;
    }
}
