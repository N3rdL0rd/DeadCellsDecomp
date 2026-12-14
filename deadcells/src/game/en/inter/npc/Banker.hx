// This file has been completely decompiled.
package en.inter.npc;

import level.Room;
import libs.Rand;
import libs.RandDeck;
import libs.data.GetText;
class Banker extends en.inter.Npc {
    public static var __clid: Int = hxbit.Serializer.registerClass(en.inter.npc.Banker);
    public static var __eclids: Array<Int> = [37380, 151, 47977, 38538];

    public var headFlip: Bool;
    public var speechId: Int;
    public var doorSpeechId: Int;
    public var onHoliday: Bool;
    public var bankVisitCount: Null<Int>;
    public var dropKeyOnCine: Bool;

    public function new(lvl: pr.Level, r: Room) {
        var var37: Float;
        var var16: Bool;
        this.dropKeyOnCine = false;
        this.onHoliday = false;
        this.doorSpeechId = 0;
        this.speechId = 0;
        this.headFlip = false;
        super.autoPlace(r, "banker", 1);
        var rnd: Rand = new Rand(pr.Game.ME.data.gameSeed);
        this.bankVisitCount = pr.Game.ME.getBiomeVisitCount("Bank");
        if (this.bankVisitCount != null && cast(this.bankVisitCount, Int) > 0) {
            if (this.bankVisitCount != 1) {
                var37 = (rnd.seed * 16807.0) % 2147483647.0;
                rnd.seed = var37;
                var16 = ((Std.int(var37) & 1073741823) : Int) % 10007 / 10007.0 < 0.15;
            } else {
                var16 = true;
            }
            if (var16) {
                (new en.inter.BankDoorSign(lvl, this.cx, this.cy)).init();
                this.dropKeyOnCine = true;
                this.onHoliday = true;
                return;
            }
        }
        super(lvl, NpcId.Banker);
        super.autoPlace(r, "banker", 1);
        this.radius = 24.0;
        this.hei = 60.0;
        if (this.onDirChange != null && this.dir != 1) {
            this.onDirChange(1);
        }
        this.dir = 1;
        super.setPosPixel((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 + 3.0);
    }

    public override function initSpeechDeck(): Void {
        this.speechSfxDeck = new RandDeck(null);
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/npc_speech_boy1.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/npc_speech_boy2.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/npc_speech_boy3.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/npc_speech_boy4.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/npc_speech_boy5.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/npc_speech_boy6.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/npc_speech_boy7.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/npc_speech_boy8.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.shuffle();
    }

    public override function initGfx(): Void {
        if (this.onHoliday) {
            return;
        }
        super.initGfx();
        super.initSprite(Assets.lib.get("atlas/bankGuillains.atlas"), "MerchantSmallBanker", 0.5, cast 1, Const.DP_ROOM_MAIN, null, null, null);
        this.spr.get_anim().registerStateAnim("MerchantSmallBanker", 1, 0.2, () -> this.headFlip, true, null);
        this.spr.get_anim().registerStateAnim("MerchantSmallBanker", 0, 0.2, null, true, null);
    }

    public override function onActivate(by: en.Hero, lp: Bool): Void {
        var var6: User;
        super.onActivate(by, lp);
        if (this._level == null) {
            var6 = null;
        } else {
            var6 = this._level.game.user;
        }
        var6.story.setBitFlag(tool.HeadCheckHelper.guillainHeadFlagName, 4, true);
        if (tool.HeadCheckHelper.checkGuillainMeetHeads(null)) {
            this._level.game.log.head("Guillain");
        }
        var speechId2: Int = this.speechId;
        switch (speechId2) {
            case 0:
                super.say(GetText.inlineL113(Lang.t, "U28_BANKER_DIALOG_1", null), null, null, null);
            case 1:
                super.say(GetText.inlineL113(Lang.t, "U28_BANKER_DIALOG_2", null), null, null, null);
            case 2:
                super.say(GetText.inlineL113(Lang.t, "U28_BANKER_DIALOG_3", null), null, null, null);
            case 3:
                super.say(GetText.inlineL113(Lang.t, "U28_BANKER_DIALOG_4", null), null, null, null);
            default:
                super.say(GetText.inlineL113(Lang.t, "...", null), null, null, null);
        }
        this.speechId++;
    }

    public function onHeroActivateDoor(): Void {
        var cd2: tool.Cooldown;
        var cd3: tool.Cooldown;
        var get2: tool.Cooldown.CdInst;
        var var18: Float;
        var var38: Float;
        var get3: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var doorSpeechId2: Int = this.doorSpeechId;
        switch (doorSpeechId2) {
            case 0:
                super.say(GetText.inlineL113(Lang.t, "U28_BANKER_DIALOG_NEED_KEY_1", null), null, null, null);
            case 1:
                super.say(GetText.inlineL113(Lang.t, "U28_BANKER_DIALOG_NEED_KEY_2", null), null, null, null);
            case 2:
                super.say(GetText.inlineL113(Lang.t, "U28_BANKER_DIALOG_NEED_KEY_3", null), null, null, null);
            default:
                var var25: String = GetText.inlineL113(Lang.t, "U28_BANKER_DIALOG_NEED_KEY_4", null);
                if (this.life > 0 && !this.destroyed) {
                    super.say(var25, null, null, null);
                    if (this.lastSay != null) {
                        cd2 = this.cd;
                        cd3 = this.cd;
                        get2 = this.cd.fastCheck.get(226492416);
                        if (get2 == null) {
                            var18 = 0.0;
                        } else {
                            var18 = get2.frames;
                        }
                        var38 = Math.ffloor(var18 / this.cd.baseFps * 0.7 * cd3.baseFps * 1000.0) / 1000.0;
                        get3 = cd2.fastCheck.get(226492416);
                        if (get3 == null || var38 >= get3.frames || !false) {
                            if (var38 <= 0.0 && get3 != null) {
                                if (get3 != null) {
                                    cd2.cdList.remove(get3);
                                    get3.frames = 0.0;
                                    cd2.fastCheck.remove(get3.k);
                                }
                            } else {
                                if (get3 != null) {
                                    get3.frames = var38;
                                } else {
                                    cdInst = new tool.Cooldown.CdInst(226492416, var38);
                                    cd2.fastCheck.set(226492416, cdInst);
                                    cd2.cdList.push(cdInst);
                                }
                            }
                        }
                        this.lastSay.hideBg();
                        this.lastSay.tf.set_textColor(16777215);
                    }
                }
                return;
        }
        this.doorSpeechId++;
    }

    public override function onGreet(h: en.Hero): Void {
        var var44: String;
        var cd2: tool.Cooldown;
        var cd3: tool.Cooldown;
        var get2: tool.Cooldown.CdInst;
        var var21: Float;
        var var60: Float;
        var get3: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var var85: String;
        var cd4: tool.Cooldown;
        var cd5: tool.Cooldown;
        var get4: tool.Cooldown.CdInst;
        var var100: Float;
        var var112: Float;
        var get5: tool.Cooldown.CdInst;
        var cdInst2: tool.Cooldown.CdInst;
        var var141: String;
        var cd6: tool.Cooldown;
        var cd7: tool.Cooldown;
        var get6: tool.Cooldown.CdInst;
        var var156: Float;
        var var168: Float;
        var get7: tool.Cooldown.CdInst;
        var cdInst3: tool.Cooldown.CdInst;
        var var197: String;
        var cd8: tool.Cooldown;
        var cd9: tool.Cooldown;
        var get8: tool.Cooldown.CdInst;
        var var212: Float;
        var var224: Float;
        var get9: tool.Cooldown.CdInst;
        var cdInst4: tool.Cooldown.CdInst;
        var key: en.inter.ItemDrop;
        if (!this._level.game.hasCinematic() && cast(this.bankVisitCount, Int) >= 2 && this.bankVisitCount != null) {
            super.onGreet(h);
            var random2: Int = Std.random(3);
            switch (random2) {
                case 0:
                    var85 = GetText.inlineL113(Lang.t, "U28_BANKER_GREET_1", null);
                    if (this.life > 0 && !this.destroyed) {
                        super.say(var85, null, null, null);
                        if (this.lastSay != null) {
                            cd4 = this.cd;
                            cd5 = this.cd;
                            get4 = this.cd.fastCheck.get(226492416);
                            if (get4 == null) {
                                var100 = 0.0;
                            } else {
                                var100 = get4.frames;
                            }
                            var112 = Math.ffloor(var100 / this.cd.baseFps * 0.7 * cd5.baseFps * 1000.0) / 1000.0;
                            get5 = cd4.fastCheck.get(226492416);
                            if (get5 == null || var112 >= get5.frames || !false) {
                                if (var112 <= 0.0 && get5 != null) {
                                    if (get5 != null) {
                                        cd4.cdList.remove(get5);
                                        get5.frames = 0.0;
                                        cd4.fastCheck.remove(get5.k);
                                    }
                                } else {
                                    if (get5 != null) {
                                        get5.frames = var112;
                                    } else {
                                        cdInst2 = new tool.Cooldown.CdInst(226492416, var112);
                                        cd4.fastCheck.set(226492416, cdInst2);
                                        cd4.cdList.push(cdInst2);
                                    }
                                }
                            }
                            this.lastSay.hideBg();
                            this.lastSay.tf.set_textColor(16777215);
                        }
                    }
                case 1:
                    var141 = GetText.inlineL113(Lang.t, "U28_BANKER_GREET_2", null);
                    if (this.life > 0 && !this.destroyed) {
                        super.say(var141, null, null, null);
                        if (this.lastSay != null) {
                            cd6 = this.cd;
                            cd7 = this.cd;
                            get6 = this.cd.fastCheck.get(226492416);
                            if (get6 == null) {
                                var156 = 0.0;
                            } else {
                                var156 = get6.frames;
                            }
                            var168 = Math.ffloor(var156 / this.cd.baseFps * 0.7 * cd7.baseFps * 1000.0) / 1000.0;
                            get7 = cd6.fastCheck.get(226492416);
                            if (get7 == null || var168 >= get7.frames || !false) {
                                if (var168 <= 0.0 && get7 != null) {
                                    if (get7 != null) {
                                        cd6.cdList.remove(get7);
                                        get7.frames = 0.0;
                                        cd6.fastCheck.remove(get7.k);
                                    }
                                } else {
                                    if (get7 != null) {
                                        get7.frames = var168;
                                    } else {
                                        cdInst3 = new tool.Cooldown.CdInst(226492416, var168);
                                        cd6.fastCheck.set(226492416, cdInst3);
                                        cd6.cdList.push(cdInst3);
                                    }
                                }
                            }
                            this.lastSay.hideBg();
                            this.lastSay.tf.set_textColor(16777215);
                        }
                    }
                case 2:
                    var197 = GetText.inlineL113(Lang.t, "U28_BANKER_GREET_3", null);
                    if (this.life > 0 && !this.destroyed) {
                        super.say(var197, null, null, null);
                        if (this.lastSay != null) {
                            cd8 = this.cd;
                            cd9 = this.cd;
                            get8 = this.cd.fastCheck.get(226492416);
                            if (get8 == null) {
                                var212 = 0.0;
                            } else {
                                var212 = get8.frames;
                            }
                            var224 = Math.ffloor(var212 / this.cd.baseFps * 0.7 * cd9.baseFps * 1000.0) / 1000.0;
                            get9 = cd8.fastCheck.get(226492416);
                            if (get9 == null || var224 >= get9.frames || !false) {
                                if (var224 <= 0.0 && get9 != null) {
                                    if (get9 != null) {
                                        cd8.cdList.remove(get9);
                                        get9.frames = 0.0;
                                        cd8.fastCheck.remove(get9.k);
                                    }
                                } else {
                                    if (get9 != null) {
                                        get9.frames = var224;
                                    } else {
                                        cdInst4 = new tool.Cooldown.CdInst(226492416, var224);
                                        cd8.fastCheck.set(226492416, cdInst4);
                                        cd8.cdList.push(cdInst4);
                                    }
                                }
                            }
                            this.lastSay.hideBg();
                            this.lastSay.tf.set_textColor(16777215);
                        }
                    }
                default:
                    var44 = GetText.inlineL113(Lang.t, "U28_BANKER_GREET_1", null);
                    if (this.life > 0 && !this.destroyed) {
                        super.say(var44, null, null, null);
                        if (this.lastSay != null) {
                            cd2 = this.cd;
                            cd3 = this.cd;
                            get2 = this.cd.fastCheck.get(226492416);
                            if (get2 == null) {
                                var21 = 0.0;
                            } else {
                                var21 = get2.frames;
                            }
                            var60 = Math.ffloor(var21 / this.cd.baseFps * 0.7 * cd3.baseFps * 1000.0) / 1000.0;
                            get3 = cd2.fastCheck.get(226492416);
                            if (get3 == null || var60 >= get3.frames || !false) {
                                if (var60 <= 0.0 && get3 != null) {
                                    if (get3 != null) {
                                        cd2.cdList.remove(get3);
                                        get3.frames = 0.0;
                                        cd2.fastCheck.remove(get3.k);
                                    }
                                } else {
                                    if (get3 != null) {
                                        get3.frames = var60;
                                    } else {
                                        cdInst = new tool.Cooldown.CdInst(226492416, var60);
                                        cd2.fastCheck.set(226492416, cdInst);
                                        cd2.cdList.push(cdInst);
                                    }
                                }
                            }
                            this.lastSay.hideBg();
                            this.lastSay.tf.set_textColor(16777215);
                        }
                    }
                    return;
            }
            if (!this.dropKeyOnCine) {
                key = new en.inter.ItemDrop(this._level, this.cx, this.cy, tool.InventItem.fromItem("BankFloor1Keycard", null), true, false);
                key.init();
                key.dx = 0.56;
                key.dy = -0.6;
                this._level.lAudio.playEventAt((cast hxd.Res.get_loader().loadCache("sfx/inter/drop_key.wav", hxd.res.Sound) : hxd.res.Sound), (key.cx + key.xr) * 24.0, (key.cy + key.yr) * 24.0 - key.hei * 0.5, null, null, null);
            }
            return;
        }
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
    }

    public override function getCLID(): Int {
        return en.inter.npc.Banker.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        var out11: haxe.io.BytesBuffer;
        var b9: hl.Bytes;
        var pos9: Int;
        var out12: haxe.io.BytesBuffer;
        var b10: hl.Bytes;
        var pos10: Int;
        var out13: haxe.io.BytesBuffer;
        super.serialize(__ctx);
        var speechId2: Int = this.speechId;
        if (speechId2 >= 0 && speechId2 < 128) {
            var out2: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
                (@:privateAccess out2.__expand(0));
            }
            var b2: hl.Bytes = (@:privateAccess out2.b);
            var pos2: Int = (@:privateAccess out2.pos);
            @:privateAccess out2.pos = pos2 + 1;
            b2[pos2] = speechId2;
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
            (@:privateAccess out4.b).setI32((@:privateAccess out4.pos), speechId2);
            @:privateAccess out4.pos += 4;
        }
        var doorSpeechId2: Int = this.doorSpeechId;
        if (doorSpeechId2 >= 0 && doorSpeechId2 < 128) {
            var out5: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out5.pos) == (@:privateAccess out5.size)) {
                (@:privateAccess out5.__expand(0));
            }
            var b4: hl.Bytes = (@:privateAccess out5.b);
            var pos4: Int = (@:privateAccess out5.pos);
            @:privateAccess out5.pos = pos4 + 1;
            b4[pos4] = doorSpeechId2;
        } else {
            var out6: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out6.pos) == (@:privateAccess out6.size)) {
                (@:privateAccess out6.__expand(0));
            }
            var b5: hl.Bytes = (@:privateAccess out6.b);
            var pos5: Int = (@:privateAccess out6.pos);
            @:privateAccess out6.pos = pos5 + 1;
            b5[pos5] = 128;
            var out7: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out7.size) < (@:privateAccess out7.pos) + 4) {
                (@:privateAccess out7.__expand(0));
            }
            (@:privateAccess out7.b).setI32((@:privateAccess out7.pos), doorSpeechId2);
            @:privateAccess out7.pos += 4;
        }
        var var67: Int = (this.onHoliday ? 1 : 0);
        var out8: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out8.pos) == (@:privateAccess out8.size)) {
            (@:privateAccess out8.__expand(0));
        }
        var b6: hl.Bytes = (@:privateAccess out8.b);
        var pos6: Int = (@:privateAccess out8.pos);
        @:privateAccess out8.pos = pos6 + 1;
        b6[pos6] = var67;
        if (this.bankVisitCount == null) {
            var out9: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out9.pos) == (@:privateAccess out9.size)) {
                (@:privateAccess out9.__expand(0));
            }
            var b7: hl.Bytes = (@:privateAccess out9.b);
            var pos7: Int = (@:privateAccess out9.pos);
            @:privateAccess out9.pos = pos7 + 1;
            b7[pos7] = 0;
        } else {
            var out10: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out10.pos) == (@:privateAccess out10.size)) {
                (@:privateAccess out10.__expand(0));
            }
            var b8: hl.Bytes = (@:privateAccess out10.b);
            var pos8: Int = (@:privateAccess out10.pos);
            @:privateAccess out10.pos = pos8 + 1;
            b8[pos8] = 1;
            var bankVisitCount2: Int = cast(this.bankVisitCount, Int);
            if (bankVisitCount2 >= 0 && bankVisitCount2 < 128) {
                out11 = __ctx.out;
                if ((@:privateAccess out11.pos) == (@:privateAccess out11.size)) {
                    (@:privateAccess out11.__expand(0));
                }
                b9 = (@:privateAccess out11.b);
                pos9 = (@:privateAccess out11.pos);
                @:privateAccess out11.pos = pos9 + 1;
                b9[pos9] = bankVisitCount2;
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
                (@:privateAccess out13.b).setI32((@:privateAccess out13.pos), bankVisitCount2);
                @:privateAccess out13.pos += 4;
            }
        }
        var var127: Int = (this.dropKeyOnCine ? 1 : 0);
        var out14: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out14.pos) == (@:privateAccess out14.size)) {
            (@:privateAccess out14.__expand(0));
        }
        var b11: hl.Bytes = (@:privateAccess out14.b);
        var pos11: Int = (@:privateAccess out14.pos);
        @:privateAccess out14.pos = pos11 + 1;
        b11[pos11] = var127;
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("speechId");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("doorSpeechId");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("onHoliday");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("bankVisitCount");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PNull((hxbit.PropTypeDesc.PInt : Dynamic)));
        schema.fieldsNames.push("dropKeyOnCine");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.isFinal = hxbit.Serializer.isClassFinal(en.inter.npc.Banker.__clid);
        return schema;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.headFlip = false;
        this.speechId = 0;
        this.doorSpeechId = 0;
        this.onHoliday = false;
        this.dropKeyOnCine = false;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        var input2: haxe.io.Bytes = __ctx.input;
        var inPos2: Int = __ctx.inPos;
        var var5: Int = inPos2;
        __ctx.inPos = inPos2 + 1;
        var var12: Int = input2.get(inPos2);
        if (var12 == 128) {
            var12 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.speechId = var12;
        var input3: haxe.io.Bytes = __ctx.input;
        var inPos3: Int = __ctx.inPos;
        var var21: Int = inPos3;
        __ctx.inPos = inPos3 + 1;
        var var23: Int = input3.get(inPos3);
        if (var23 == 128) {
            var23 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.doorSpeechId = var23;
        var input4: haxe.io.Bytes = __ctx.input;
        var inPos4: Int = __ctx.inPos;
        __ctx.inPos = inPos4 + 1;
        this.onHoliday = input4.get(inPos4) != 0;
        var input5: haxe.io.Bytes = __ctx.input;
        var inPos5: Int = __ctx.inPos;
        var var38: Int = inPos5;
        __ctx.inPos = inPos5 + 1;
        var get2: Int = input5.get(inPos5);
        if (get2 == 0) {
            this.bankVisitCount = null;
        } else {
            var input6: haxe.io.Bytes = __ctx.input;
            var inPos6: Int = __ctx.inPos;
            var var44: Int = inPos6;
            __ctx.inPos = inPos6 + 1;
            var var46: Int = input6.get(inPos6);
            if (var46 == 128) {
                var46 = __ctx.input.getInt32(__ctx.inPos);
                __ctx.inPos += 4;
            }
            this.bankVisitCount = var46;
        }
        var input7: haxe.io.Bytes = __ctx.input;
        var inPos7: Int = __ctx.inPos;
        __ctx.inPos = inPos7 + 1;
        this.dropKeyOnCine = input7.get(inPos7) != 0;
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.npc.Banker.__eclids;
    }
}
