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
            this.spr.get_anim().registerStateAnim("MerchantSmallIdleFlip", 1, 0.2, () -> this.headFlip, true, null);
            this.spr.get_anim().registerStateAnim("MerchantSmallIdle", 0, 0.2, null, true, null);
        } else {
            super.initSprite(Assets.lib.get("atlas/merchantSmall.atlas"), "MerchantSmall2Idle", 0.5, cast 1, Const.DP_ROOM_MAIN, null, null, null);
            this.spr.get_anim().registerStateAnim("MerchantSmall2IdleFlip", 1, 0.2, () -> this.headFlip, true, null);
            this.spr.get_anim().registerStateAnim("MerchantSmall2Idle", 0, 0.2, null, true, null);
        }
        var internMerchantAlter: Bool = en.inter.npc.InternMerchant.alter;
        en.inter.npc.InternMerchant.alter = !internMerchantAlter;
    }

    public override function onActivate(by: en.Hero, lp: Bool): Void {
        var cd2: tool.Cooldown;
        var cd3: tool.Cooldown;
        var get2: tool.Cooldown.CdInst;
        var var20: Float;
        var var42: Float;
        var get3: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var cd4: tool.Cooldown;
        var cd5: tool.Cooldown;
        var get4: tool.Cooldown.CdInst;
        var var83: Float;
        var var95: Float;
        var get5: tool.Cooldown.CdInst;
        var cdInst2: tool.Cooldown.CdInst;
        var cd6: tool.Cooldown;
        var cd7: tool.Cooldown;
        var get6: tool.Cooldown.CdInst;
        var var139: Float;
        var var151: Float;
        var get7: tool.Cooldown.CdInst;
        var cdInst3: tool.Cooldown.CdInst;
        var cd8: tool.Cooldown;
        var cd9: tool.Cooldown;
        var get8: tool.Cooldown.CdInst;
        var var195: Float;
        var var207: Float;
        var get9: tool.Cooldown.CdInst;
        var cdInst4: tool.Cooldown.CdInst;
        var cd10: tool.Cooldown;
        var cd11: tool.Cooldown;
        var get10: tool.Cooldown.CdInst;
        var var251: Float;
        var var263: Float;
        var get11: tool.Cooldown.CdInst;
        var cdInst5: tool.Cooldown.CdInst;
        var cd12: tool.Cooldown;
        var cd13: tool.Cooldown;
        var get12: tool.Cooldown.CdInst;
        var var307: Float;
        var var319: Float;
        var get13: tool.Cooldown.CdInst;
        var cdInst6: tool.Cooldown.CdInst;
        var cd14: tool.Cooldown;
        var cd15: tool.Cooldown;
        var get14: tool.Cooldown.CdInst;
        var var363: Float;
        var var375: Float;
        var get15: tool.Cooldown.CdInst;
        var cdInst7: tool.Cooldown.CdInst;
        var cd16: tool.Cooldown;
        var cd17: tool.Cooldown;
        var get16: tool.Cooldown.CdInst;
        var var419: Float;
        var var431: Float;
        var get17: tool.Cooldown.CdInst;
        var cdInst8: tool.Cooldown.CdInst;
        var cd18: tool.Cooldown;
        var cd19: tool.Cooldown;
        var get18: tool.Cooldown.CdInst;
        var var475: Float;
        var var487: Float;
        var get19: tool.Cooldown.CdInst;
        var cdInst9: tool.Cooldown.CdInst;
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
                        cd4 = this.cd;
                        cd5 = this.cd;
                        get4 = this.cd.fastCheck.get(226492416);
                        if (get4 == null) {
                            var83 = 0.0;
                        } else {
                            var83 = get4.frames;
                        }
                        var95 = Math.ffloor(var83 / this.cd.baseFps * 0.7 * cd5.baseFps * 1000.0) / 1000.0;
                        get5 = cd4.fastCheck.get(226492416);
                        if (get5 == null || var95 >= get5.frames || !false) {
                            if (var95 <= 0.0 && get5 != null) {
                                if (get5 != null) {
                                    cd4.cdList.remove(get5);
                                    get5.frames = 0.0;
                                    cd4.fastCheck.remove(get5.k);
                                }
                            } else {
                                if (get5 != null) {
                                    get5.frames = var95;
                                } else {
                                    cdInst2 = new tool.Cooldown.CdInst(226492416, var95);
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
                var var124: String = GetText.inlineL113(Lang.t, "Vous voulez m'acheter quelque chose ?", null);
                if (this.life > 0 && !this.destroyed) {
                    super.say(var124, null, null, null);
                    if (this.lastSay != null) {
                        cd6 = this.cd;
                        cd7 = this.cd;
                        get6 = this.cd.fastCheck.get(226492416);
                        if (get6 == null) {
                            var139 = 0.0;
                        } else {
                            var139 = get6.frames;
                        }
                        var151 = Math.ffloor(var139 / this.cd.baseFps * 0.7 * cd7.baseFps * 1000.0) / 1000.0;
                        get7 = cd6.fastCheck.get(226492416);
                        if (get7 == null || var151 >= get7.frames || !false) {
                            if (var151 <= 0.0 && get7 != null) {
                                if (get7 != null) {
                                    cd6.cdList.remove(get7);
                                    get7.frames = 0.0;
                                    cd6.fastCheck.remove(get7.k);
                                }
                            } else {
                                if (get7 != null) {
                                    get7.frames = var151;
                                } else {
                                    cdInst3 = new tool.Cooldown.CdInst(226492416, var151);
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
                var var180: String = GetText.inlineL113(Lang.t, "C'est juste là.", null);
                if (this.life > 0 && !this.destroyed) {
                    super.say(var180, null, null, null);
                    if (this.lastSay != null) {
                        cd8 = this.cd;
                        cd9 = this.cd;
                        get8 = this.cd.fastCheck.get(226492416);
                        if (get8 == null) {
                            var195 = 0.0;
                        } else {
                            var195 = get8.frames;
                        }
                        var207 = Math.ffloor(var195 / this.cd.baseFps * 0.7 * cd9.baseFps * 1000.0) / 1000.0;
                        get9 = cd8.fastCheck.get(226492416);
                        if (get9 == null || var207 >= get9.frames || !false) {
                            if (var207 <= 0.0 && get9 != null) {
                                if (get9 != null) {
                                    cd8.cdList.remove(get9);
                                    get9.frames = 0.0;
                                    cd8.fastCheck.remove(get9.k);
                                }
                            } else {
                                if (get9 != null) {
                                    get9.frames = var207;
                                } else {
                                    cdInst4 = new tool.Cooldown.CdInst(226492416, var207);
                                    cd8.fastCheck.set(226492416, cdInst4);
                                    cd8.cdList.push(cdInst4);
                                }
                            }
                        }
                        this.lastSay.hideBg();
                        this.lastSay.tf.set_textColor(16777215);
                    }
                }
            case 3:
                var var236: String = GetText.inlineL113(Lang.t, "Je n'ai pas grand chose, désolé.", null);
                if (this.life > 0 && !this.destroyed) {
                    super.say(var236, null, null, null);
                    if (this.lastSay != null) {
                        cd10 = this.cd;
                        cd11 = this.cd;
                        get10 = this.cd.fastCheck.get(226492416);
                        if (get10 == null) {
                            var251 = 0.0;
                        } else {
                            var251 = get10.frames;
                        }
                        var263 = Math.ffloor(var251 / this.cd.baseFps * 0.7 * cd11.baseFps * 1000.0) / 1000.0;
                        get11 = cd10.fastCheck.get(226492416);
                        if (get11 == null || var263 >= get11.frames || !false) {
                            if (var263 <= 0.0 && get11 != null) {
                                if (get11 != null) {
                                    cd10.cdList.remove(get11);
                                    get11.frames = 0.0;
                                    cd10.fastCheck.remove(get11.k);
                                }
                            } else {
                                if (get11 != null) {
                                    get11.frames = var263;
                                } else {
                                    cdInst5 = new tool.Cooldown.CdInst(226492416, var263);
                                    cd10.fastCheck.set(226492416, cdInst5);
                                    cd10.cdList.push(cdInst5);
                                }
                            }
                        }
                        this.lastSay.hideBg();
                        this.lastSay.tf.set_textColor(16777215);
                    }
                }
            case 4:
                var var292: String = GetText.inlineL113(Lang.t, "Un jour, moi aussi j'aurai une vraie boutique.", null);
                if (this.life > 0 && !this.destroyed) {
                    super.say(var292, null, null, null);
                    if (this.lastSay != null) {
                        cd12 = this.cd;
                        cd13 = this.cd;
                        get12 = this.cd.fastCheck.get(226492416);
                        if (get12 == null) {
                            var307 = 0.0;
                        } else {
                            var307 = get12.frames;
                        }
                        var319 = Math.ffloor(var307 / this.cd.baseFps * 0.7 * cd13.baseFps * 1000.0) / 1000.0;
                        get13 = cd12.fastCheck.get(226492416);
                        if (get13 == null || var319 >= get13.frames || !false) {
                            if (var319 <= 0.0 && get13 != null) {
                                if (get13 != null) {
                                    cd12.cdList.remove(get13);
                                    get13.frames = 0.0;
                                    cd12.fastCheck.remove(get13.k);
                                }
                            } else {
                                if (get13 != null) {
                                    get13.frames = var319;
                                } else {
                                    cdInst6 = new tool.Cooldown.CdInst(226492416, var319);
                                    cd12.fastCheck.set(226492416, cdInst6);
                                    cd12.cdList.push(cdInst6);
                                }
                            }
                        }
                        this.lastSay.hideBg();
                        this.lastSay.tf.set_textColor(16777215);
                    }
                }
            case 5:
                var var348: String = GetText.inlineL113(Lang.t, "Peut-être qu'ils arrêteront de m'appeler \"Guilain le stagiaire\".", null);
                if (this.life > 0 && !this.destroyed) {
                    super.say(var348, null, null, null);
                    if (this.lastSay != null) {
                        cd14 = this.cd;
                        cd15 = this.cd;
                        get14 = this.cd.fastCheck.get(226492416);
                        if (get14 == null) {
                            var363 = 0.0;
                        } else {
                            var363 = get14.frames;
                        }
                        var375 = Math.ffloor(var363 / this.cd.baseFps * 0.7 * cd15.baseFps * 1000.0) / 1000.0;
                        get15 = cd14.fastCheck.get(226492416);
                        if (get15 == null || var375 >= get15.frames || !false) {
                            if (var375 <= 0.0 && get15 != null) {
                                if (get15 != null) {
                                    cd14.cdList.remove(get15);
                                    get15.frames = 0.0;
                                    cd14.fastCheck.remove(get15.k);
                                }
                            } else {
                                if (get15 != null) {
                                    get15.frames = var375;
                                } else {
                                    cdInst7 = new tool.Cooldown.CdInst(226492416, var375);
                                    cd14.fastCheck.set(226492416, cdInst7);
                                    cd14.cdList.push(cdInst7);
                                }
                            }
                        }
                        this.lastSay.hideBg();
                        this.lastSay.tf.set_textColor(16777215);
                    }
                }
            case 6:
                var var404: String = GetText.inlineL113(Lang.t, "Achetez quelque chose sinon ils vont me punir !", null);
                if (this.life > 0 && !this.destroyed) {
                    super.say(var404, null, null, null);
                    if (this.lastSay != null) {
                        cd16 = this.cd;
                        cd17 = this.cd;
                        get16 = this.cd.fastCheck.get(226492416);
                        if (get16 == null) {
                            var419 = 0.0;
                        } else {
                            var419 = get16.frames;
                        }
                        var431 = Math.ffloor(var419 / this.cd.baseFps * 0.7 * cd17.baseFps * 1000.0) / 1000.0;
                        get17 = cd16.fastCheck.get(226492416);
                        if (get17 == null || var431 >= get17.frames || !false) {
                            if (var431 <= 0.0 && get17 != null) {
                                if (get17 != null) {
                                    cd16.cdList.remove(get17);
                                    get17.frames = 0.0;
                                    cd16.fastCheck.remove(get17.k);
                                }
                            } else {
                                if (get17 != null) {
                                    get17.frames = var431;
                                } else {
                                    cdInst8 = new tool.Cooldown.CdInst(226492416, var431);
                                    cd16.fastCheck.set(226492416, cdInst8);
                                    cd16.cdList.push(cdInst8);
                                }
                            }
                        }
                        this.lastSay.hideBg();
                        this.lastSay.tf.set_textColor(16777215);
                    }
                }
            case 7:
                var var460: String = GetText.inlineL113(Lang.t, "Allez, s'il vous plait !", null);
                if (this.life > 0 && !this.destroyed) {
                    super.say(var460, null, null, null);
                    if (this.lastSay != null) {
                        cd18 = this.cd;
                        cd19 = this.cd;
                        get18 = this.cd.fastCheck.get(226492416);
                        if (get18 == null) {
                            var475 = 0.0;
                        } else {
                            var475 = get18.frames;
                        }
                        var487 = Math.ffloor(var475 / this.cd.baseFps * 0.7 * cd19.baseFps * 1000.0) / 1000.0;
                        get19 = cd18.fastCheck.get(226492416);
                        if (get19 == null || var487 >= get19.frames || !false) {
                            if (var487 <= 0.0 && get19 != null) {
                                if (get19 != null) {
                                    cd18.cdList.remove(get19);
                                    get19.frames = 0.0;
                                    cd18.fastCheck.remove(get19.k);
                                }
                            } else {
                                if (get19 != null) {
                                    get19.frames = var487;
                                } else {
                                    cdInst9 = new tool.Cooldown.CdInst(226492416, var487);
                                    cd18.fastCheck.set(226492416, cdInst9);
                                    cd18.cdList.push(cdInst9);
                                }
                            }
                        }
                        this.lastSay.hideBg();
                        this.lastSay.tf.set_textColor(16777215);
                    }
                }
            default:
                var var28: String = GetText.inlineL113(Lang.t, "...", null);
                if (this.life > 0 && !this.destroyed) {
                    super.say(var28, null, null, null);
                    if (this.lastSay != null) {
                        cd2 = this.cd;
                        cd3 = this.cd;
                        get2 = this.cd.fastCheck.get(226492416);
                        if (get2 == null) {
                            var20 = 0.0;
                        } else {
                            var20 = get2.frames;
                        }
                        var42 = Math.ffloor(var20 / this.cd.baseFps * 0.7 * cd3.baseFps * 1000.0) / 1000.0;
                        get3 = cd2.fastCheck.get(226492416);
                        if (get3 == null || var42 >= get3.frames || !false) {
                            if (var42 <= 0.0 && get3 != null) {
                                if (get3 != null) {
                                    cd2.cdList.remove(get3);
                                    get3.frames = 0.0;
                                    cd2.fastCheck.remove(get3.k);
                                }
                            } else {
                                if (get3 != null) {
                                    get3.frames = var42;
                                } else {
                                    cdInst = new tool.Cooldown.CdInst(226492416, var42);
                                    cd2.fastCheck.set(226492416, cdInst);
                                    cd2.cdList.push(cdInst);
                                }
                            }
                        }
                        this.lastSay.hideBg();
                        this.lastSay.tf.set_textColor(16777215);
                    }
                }
                this.chatId = 1;
        }
    }

    public override function fixedUpdate(): Void {
        var var16: Int;
        super.fixedUpdate();
        if (!this._level.game.hasCinematic() && !this.cd.fastCheck.exists(228589568)) {
            var gameHero: en.Hero = this._level.game.hero;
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
        var input2: haxe.io.Bytes = __ctx.input;
        var inPos2: Int = __ctx.inPos;
        var var5: Int = inPos2;
        __ctx.inPos = inPos2 + 1;
        var var8: Int = input2.get(inPos2);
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
