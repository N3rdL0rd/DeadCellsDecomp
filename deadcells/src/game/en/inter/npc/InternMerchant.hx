// This file has been completely decompiled.
package en.inter.npc;

import level.Room;
import libs.data.GetText;
class InternMerchant extends en.inter.Npc {
    public static var alter: Bool = true;
    public static var __clid: Int = hxbit.Serializer.registerClass(en.inter.npc.InternMerchant);
    public static var __eclids: Array<Int> = [8600, 151, 47977, 38538];

    public var chatId: Int;
    public var headFlip: Bool;

    public function new(lvl: pr.Level, r: Room) {
        this.headFlip = false;
        this.chatId = 0;
        super(lvl, NpcId.InternMerchant);
        super.autoPlace(r, null, null);
        this.hei = 67.19999999999999;
    }

    public override function initGfx(): Void {
        super.initGfx();
        if (en.inter.npc.InternMerchant.alter) {
            super.initSprite(Assets.lib.get("atlas/merchantSmall.atlas"), "MerchantSmallIdle", 0.5, cast 1, Const.DP_ROOM_MAIN, null, null, null);
            this.spr.get_anim().registerStateAnim("MerchantSmallIdleFlip", 1, 0.2, () -> this.headFlip);
            this.spr.get_anim().registerStateAnim("MerchantSmallIdle", 0, 0.2, null);
        } else {
            super.initSprite(Assets.lib.get("atlas/merchantSmall.atlas"), "MerchantSmall2Idle", 0.5, cast 1, Const.DP_ROOM_MAIN, null, null, null);
            this.spr.get_anim().registerStateAnim("MerchantSmall2IdleFlip", 1, 0.2, () -> this.headFlip);
            this.spr.get_anim().registerStateAnim("MerchantSmall2Idle", 0, 0.2, null);
        }
        var internMerchantAlter: Bool = en.inter.npc.InternMerchant.alter;
        en.inter.npc.InternMerchant.alter = !internMerchantAlter;
    }

    public override function onActivate(by: en.Hero, lp: Bool): Void {
        super.onActivate(by, lp);
        var chatId2: Int = this.chatId;
        var var6: Int = chatId2;
        this.chatId = chatId2 + 1;
        switch (chatId2) {
            case 0:
                var var68: String = GetText.inlineL113(Lang.t, "Euh. Bonjour, j'imagine ?", null);
                if (this.life > 0 && !this.destroyed) {
                    super.say(var68, null, null, null);
                    if (this.lastSay != null) {
                        var cd4: tool.Cooldown;
                        cd4 = this.cd;
                        var cd5: tool.Cooldown;
                        cd5 = this.cd;
                        var get4: tool.Cooldown.CdInst;
                        get4 = this.cd.fastCheck.get(226492416);
                        var var83: Float;
                        if (get4 == null) {
                            var83 = 0.0;
                        } else {
                            var83 = get4.frames;
                        }
                        cd4._setF(226492416, var83 / this.cd.baseFps * 0.7 * cd5.baseFps, false);
                        this.lastSay.hideBg();
                        this.lastSay.tf.set_textColor(16777215);
                    }
                }
            case 1:
                var var124: String = GetText.inlineL113(Lang.t, "Vous voulez m'acheter quelque chose ?", null);
                if (this.life > 0 && !this.destroyed) {
                    super.say(var124, null, null, null);
                    if (this.lastSay != null) {
                        var cd6: tool.Cooldown;
                        cd6 = this.cd;
                        var cd7: tool.Cooldown;
                        cd7 = this.cd;
                        var get6: tool.Cooldown.CdInst;
                        get6 = this.cd.fastCheck.get(226492416);
                        var var139: Float;
                        if (get6 == null) {
                            var139 = 0.0;
                        } else {
                            var139 = get6.frames;
                        }
                        cd6._setF(226492416, var139 / this.cd.baseFps * 0.7 * cd7.baseFps, false);
                        this.lastSay.hideBg();
                        this.lastSay.tf.set_textColor(16777215);
                    }
                }
            case 2:
                var var180: String = GetText.inlineL113(Lang.t, "C'est juste là.", null);
                if (this.life > 0 && !this.destroyed) {
                    super.say(var180, null, null, null);
                    if (this.lastSay != null) {
                        var cd8: tool.Cooldown;
                        cd8 = this.cd;
                        var cd9: tool.Cooldown;
                        cd9 = this.cd;
                        var get8: tool.Cooldown.CdInst;
                        get8 = this.cd.fastCheck.get(226492416);
                        var var195: Float;
                        if (get8 == null) {
                            var195 = 0.0;
                        } else {
                            var195 = get8.frames;
                        }
                        cd8._setF(226492416, var195 / this.cd.baseFps * 0.7 * cd9.baseFps, false);
                        this.lastSay.hideBg();
                        this.lastSay.tf.set_textColor(16777215);
                    }
                }
            case 3:
                var var236: String = GetText.inlineL113(Lang.t, "Je n'ai pas grand chose, désolé.", null);
                if (this.life > 0 && !this.destroyed) {
                    super.say(var236, null, null, null);
                    if (this.lastSay != null) {
                        var cd10: tool.Cooldown;
                        cd10 = this.cd;
                        var cd11: tool.Cooldown;
                        cd11 = this.cd;
                        var get10: tool.Cooldown.CdInst;
                        get10 = this.cd.fastCheck.get(226492416);
                        var var251: Float;
                        if (get10 == null) {
                            var251 = 0.0;
                        } else {
                            var251 = get10.frames;
                        }
                        cd10._setF(226492416, var251 / this.cd.baseFps * 0.7 * cd11.baseFps, false);
                        this.lastSay.hideBg();
                        this.lastSay.tf.set_textColor(16777215);
                    }
                }
            case 4:
                var var292: String = GetText.inlineL113(Lang.t, "Un jour, moi aussi j'aurai une vraie boutique.", null);
                if (this.life > 0 && !this.destroyed) {
                    super.say(var292, null, null, null);
                    if (this.lastSay != null) {
                        var cd12: tool.Cooldown;
                        cd12 = this.cd;
                        var cd13: tool.Cooldown;
                        cd13 = this.cd;
                        var get12: tool.Cooldown.CdInst;
                        get12 = this.cd.fastCheck.get(226492416);
                        var var307: Float;
                        if (get12 == null) {
                            var307 = 0.0;
                        } else {
                            var307 = get12.frames;
                        }
                        cd12._setF(226492416, var307 / this.cd.baseFps * 0.7 * cd13.baseFps, false);
                        this.lastSay.hideBg();
                        this.lastSay.tf.set_textColor(16777215);
                    }
                }
            case 5:
                var var348: String = GetText.inlineL113(Lang.t, "Peut-être qu'ils arrêteront de m'appeler \"Guilain le stagiaire\".", null);
                if (this.life > 0 && !this.destroyed) {
                    super.say(var348, null, null, null);
                    if (this.lastSay != null) {
                        var cd14: tool.Cooldown;
                        cd14 = this.cd;
                        var cd15: tool.Cooldown;
                        cd15 = this.cd;
                        var get14: tool.Cooldown.CdInst;
                        get14 = this.cd.fastCheck.get(226492416);
                        var var363: Float;
                        if (get14 == null) {
                            var363 = 0.0;
                        } else {
                            var363 = get14.frames;
                        }
                        cd14._setF(226492416, var363 / this.cd.baseFps * 0.7 * cd15.baseFps, false);
                        this.lastSay.hideBg();
                        this.lastSay.tf.set_textColor(16777215);
                    }
                }
            case 6:
                var var404: String = GetText.inlineL113(Lang.t, "Achetez quelque chose sinon ils vont me punir !", null);
                if (this.life > 0 && !this.destroyed) {
                    super.say(var404, null, null, null);
                    if (this.lastSay != null) {
                        var cd16: tool.Cooldown;
                        cd16 = this.cd;
                        var cd17: tool.Cooldown;
                        cd17 = this.cd;
                        var get16: tool.Cooldown.CdInst;
                        get16 = this.cd.fastCheck.get(226492416);
                        var var419: Float;
                        if (get16 == null) {
                            var419 = 0.0;
                        } else {
                            var419 = get16.frames;
                        }
                        cd16._setF(226492416, var419 / this.cd.baseFps * 0.7 * cd17.baseFps, false);
                        this.lastSay.hideBg();
                        this.lastSay.tf.set_textColor(16777215);
                    }
                }
            case 7:
                var var460: String = GetText.inlineL113(Lang.t, "Allez, s'il vous plait !", null);
                if (this.life > 0 && !this.destroyed) {
                    super.say(var460, null, null, null);
                    if (this.lastSay != null) {
                        var cd18: tool.Cooldown;
                        cd18 = this.cd;
                        var cd19: tool.Cooldown;
                        cd19 = this.cd;
                        var get18: tool.Cooldown.CdInst;
                        get18 = this.cd.fastCheck.get(226492416);
                        var var475: Float;
                        if (get18 == null) {
                            var475 = 0.0;
                        } else {
                            var475 = get18.frames;
                        }
                        cd18._setF(226492416, var475 / this.cd.baseFps * 0.7 * cd19.baseFps, false);
                        this.lastSay.hideBg();
                        this.lastSay.tf.set_textColor(16777215);
                    }
                }
            default:
                var var28: String = GetText.inlineL113(Lang.t, "...", null);
                if (this.life > 0 && !this.destroyed) {
                    super.say(var28, null, null, null);
                    if (this.lastSay != null) {
                        var cd2: tool.Cooldown;
                        cd2 = this.cd;
                        var cd3: tool.Cooldown;
                        cd3 = this.cd;
                        var get2: tool.Cooldown.CdInst;
                        get2 = this.cd.fastCheck.get(226492416);
                        var var20: Float;
                        if (get2 == null) {
                            var20 = 0.0;
                        } else {
                            var20 = get2.frames;
                        }
                        cd2._setF(226492416, var20 / this.cd.baseFps * 0.7 * cd3.baseFps, false);
                        this.lastSay.hideBg();
                        this.lastSay.tf.set_textColor(16777215);
                    }
                }
                this.chatId = 1;
        }
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        if (!this._level.game.hasCinematic() && !this.cd.fastCheck.exists(228589568)) {
            var gameHero: en.Hero = this._level.game.hero;
            var var16: Int;
            if (gameHero == null) {
                var16 = this.dir;
            } else {
                var16 = ((gameHero.cx + gameHero.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
            }
            this.headFlip = var16 != this.dir;
        }
    }

    public override function getCLID(): Int {
        return en.inter.npc.InternMerchant.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        var chatId2: Int = this.chatId;
        if (chatId2 >= 0 && chatId2 < 128) {
            var out2: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
                (@:privateAccess out2.__expand(0));
            }
            var b2: hl.Bytes = (@:privateAccess out2.b);
            var pos2: Int = (@:privateAccess out2.pos);
            @:privateAccess out2.pos = pos2 + 1;
            b2[pos2] = chatId2;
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
            (@:privateAccess out4.b).setI32((@:privateAccess out4.pos), chatId2);
            @:privateAccess out4.pos += 4;
        }
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("chatId");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.isFinal = hxbit.Serializer.isClassFinal(en.inter.npc.InternMerchant.__clid);
        return schema;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.chatId = 0;
        this.headFlip = false;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        var var8: Int = __ctx.input.get(__ctx.inPos++);
        if (var8 == 128) {
            var8 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.chatId = var8;
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.npc.InternMerchant.__eclids;
    }
}
