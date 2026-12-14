// This file has been completely decompiled.
package en.inter.npc;

import level.Room;
import libs.RandDeck;
import libs.data.GetText;
class GuillainMimic extends en.inter.Npc {
    public static var __clid: Int = hxbit.Serializer.registerClass(en.inter.npc.GuillainMimic);
    public static var __eclids: Array<Int> = [53229, 151, 47977, 38538];

    public var speechId: Int;

    public function new(lvl: pr.Level, r: Room) {
        this.speechId = 0;
        super(lvl, NpcId.GuillainMimic);
        super.autoPlace(r, "GuillainMimic", 1);
        this.radius = 24.0;
        this.hei = 60.0;
        if (this.onDirChange != null && this.dir != -1) {
            this.onDirChange(-1);
        }
        this.dir = -1;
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
        super.initGfx();
        super.initSprite(Assets.lib.get("atlas/bankGuillains.atlas"), "ScaredGuillain", 0.5, cast 1, Const.DP_ROOM_MAIN, null, null, null);
        if (this._level.map.id == "Bank") {
            this.spr.get_anim().registerStateAnim("ScaredGuillain", 0, 0.2, null, true, null);
        } else {
            this.spr.get_anim().registerStateAnim("PsychoGuillain", 0, 0.2, null, true, null);
        }
    }

    public override function onActivate(by: en.Hero, lp: Bool): Void {
        var var69: String;
        var cd2: tool.Cooldown;
        var cd3: tool.Cooldown;
        var get2: tool.Cooldown.CdInst;
        var var23: Float;
        var var85: Float;
        var get3: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        super.onActivate(by, lp);
        if (this._level.map.id == "Bank") {
            var speechId2: Int = this.speechId;
            switch (speechId2) {
                case 0:
                    super.say(GetText.inlineL113(Lang.t, "U28_GUILLAIN_MIMIC_DIALOG_1", null), null, null, null);
                case 1:
                    super.say(GetText.inlineL113(Lang.t, "U28_GUILLAIN_MIMIC_DIALOG_2", null), null, null, null);
                case 2:
                    super.say(GetText.inlineL113(Lang.t, "U28_GUILLAIN_MIMIC_DIALOG_3", null), null, null, null);
                case 3:
                    super.say(GetText.inlineL113(Lang.t, "U28_GUILLAIN_MIMIC_DIALOG_4", null), null, null, null);
                default:
                    super.say(GetText.inlineL113(Lang.t, "...", null), null, null, null);
            }
        } else {
            var speechId3: Int = this.speechId;
            switch (speechId3) {
                case 0:
                    super.say(GetText.inlineL113(Lang.t, "U34_GUILLAIN_MIMIC_ESCAPED_DIALOG_1", null), 13369344, null, null);
                case 1:
                    super.say(GetText.inlineL113(Lang.t, "U34_GUILLAIN_MIMIC_ESCAPED_DIALOG_2", null), 13369344, null, null);
                case 2:
                    super.say(GetText.inlineL113(Lang.t, "U34_GUILLAIN_MIMIC_ESCAPED_DIALOG_3", null), 13369344, null, null);
                case 3:
                    super.say(GetText.inlineL113(Lang.t, "U34_GUILLAIN_MIMIC_ESCAPED_DIALOG_4", null), 13369344, null, null);
                case 4:
                    super.say(GetText.inlineL113(Lang.t, "U34_GUILLAIN_MIMIC_ESCAPED_DIALOG_5", null), 13369344, null, null);
                case 5:
                    super.say(GetText.inlineL113(Lang.t, "...", null), 13369344, null, null);
                case 6:
                    super.say(GetText.inlineL113(Lang.t, "...", null), null, null, null);
                default:
                    var69 = GetText.inlineL113(Lang.t, "...", null);
                    if (this.life > 0 && !this.destroyed) {
                        super.say(var69, null, null, null);
                        if (this.lastSay != null) {
                            cd2 = this.cd;
                            cd3 = this.cd;
                            get2 = this.cd.fastCheck.get(226492416);
                            if (get2 == null) {
                                var23 = 0.0;
                            } else {
                                var23 = get2.frames;
                            }
                            var85 = Math.ffloor(var23 / this.cd.baseFps * 0.7 * cd3.baseFps * 1000.0) / 1000.0;
                            get3 = cd2.fastCheck.get(226492416);
                            if (get3 == null || var85 >= get3.frames || !false) {
                                if (var85 <= 0.0 && get3 != null) {
                                    if (get3 != null) {
                                        cd2.cdList.remove(get3);
                                        get3.frames = 0.0;
                                        cd2.fastCheck.remove(get3.k);
                                    }
                                } else {
                                    if (get3 != null) {
                                        get3.frames = var85;
                                    } else {
                                        cdInst = new tool.Cooldown.CdInst(226492416, var85);
                                        cd2.fastCheck.set(226492416, cdInst);
                                        cd2.cdList.push(cdInst);
                                    }
                                }
                            }
                            this.lastSay.hideBg();
                            this.lastSay.tf.set_textColor(16777215);
                        }
                    }
            }
        }
        this.speechId++;
    }

    public override function onGreet(h: en.Hero): Void {
        var cd2: tool.Cooldown;
        var cd3: tool.Cooldown;
        var get2: tool.Cooldown.CdInst;
        var var20: Float;
        var var50: Float;
        var get3: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        super.onGreet(h);
        var var38: String = GetText.inlineL113(Lang.t, "U28_GUILLAIN_MIMIC_GREET_1", null);
        if (this.life > 0 && !this.destroyed) {
            super.say(var38, null, null, null);
            if (this.lastSay != null) {
                cd2 = this.cd;
                cd3 = this.cd;
                get2 = this.cd.fastCheck.get(226492416);
                if (get2 == null) {
                    var20 = 0.0;
                } else {
                    var20 = get2.frames;
                }
                var50 = Math.ffloor(var20 / this.cd.baseFps * 0.7 * cd3.baseFps * 1000.0) / 1000.0;
                get3 = cd2.fastCheck.get(226492416);
                if (get3 == null || var50 >= get3.frames || !false) {
                    if (var50 <= 0.0 && get3 != null) {
                        if (get3 != null) {
                            cd2.cdList.remove(get3);
                            get3.frames = 0.0;
                            cd2.fastCheck.remove(get3.k);
                        }
                    } else {
                        if (get3 != null) {
                            get3.frames = var50;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(226492416, var50);
                            cd2.fastCheck.set(226492416, cdInst);
                            cd2.cdList.push(cdInst);
                        }
                    }
                }
                this.lastSay.hideBg();
                this.lastSay.tf.set_textColor(16777215);
            }
        }
        if (this._level.map.id != "Bank") {
            this._level.lAudio.playEventAt((cast hxd.Res.get_loader().loadCache("sfx/npc/npc_guillain_affraid.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
        }
    }

    public override function getCLID(): Int {
        return en.inter.npc.GuillainMimic.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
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
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("speechId");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.isFinal = hxbit.Serializer.isClassFinal(en.inter.npc.GuillainMimic.__clid);
        return schema;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.speechId = 0;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        var input2: haxe.io.Bytes = __ctx.input;
        var inPos2: Int = __ctx.inPos;
        var var5: Int = inPos2;
        __ctx.inPos = inPos2 + 1;
        var var8: Int = input2.get(inPos2);
        if (var8 == 128) {
            var8 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.speechId = var8;
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.npc.GuillainMimic.__eclids;
    }
}
