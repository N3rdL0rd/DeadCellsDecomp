// This file has been completely decompiled.
package en.inter.npc;

import level.LevelMap;
import level.LevelTypes.Marker;
import level.Room;
import libs.RandDeck;
import libs.data.GetText;
class TickPriest extends en.inter.Npc {
    public static var __clid: Int = hxbit.Serializer.registerClass(en.inter.npc.TickPriest);
    public static var __eclids: Array<Int> = [38784, 151, 47977, 38538];

    public var sacrificed: Bool;
    public var sid: Int;

    public function new(lvl: pr.Level, r: Room) {
        var var7: Room;
        var var13: LevelMap;
        var var27: Room;
        var var29: LevelMap;
        this.sid = 0;
        super(lvl, NpcId.TickPriest);
        super.autoPlace(r, "tickPriest", null);
        this.greetDistance = 10;
        this.sacrificed = false;
        this.hei = 72.0;
        if (this._level == null) {
            var7 = null;
        } else {
            if (this._level == null) {
                var13 = null;
            } else {
                var13 = this._level.map;
            }
            var7 = var13.getRoomAt(this.cx, this.cy);
        }
        var marker: Marker = var7.getMarker("Examinable", "altar");
        var cx2: Int = this.cx;
        if (this._level == null) {
            var27 = null;
        } else {
            if (this._level == null) {
                var29 = null;
            } else {
                var29 = this._level.map;
            }
            var27 = var29.getRoomAt(this.cx, this.cy);
        }
        var var36: Float = cx2 - (var27.x + marker.cx);
        var var40: Int = ((var36 > 0.0 ? 1 : (var36 < 0.0 ? -1 : 0)) >= 0 ? 1 : -1);
        if (this.onDirChange != null && this.dir != var40) {
            this.onDirChange(var40);
        }
        this.dir = var40;
    }

    public override function init(): Void {
        super.init();
        this.sacrificed = false;
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.initSprite(Assets.lib.get("atlas/swampPriest.atlas"), "Idle", 0.5, cast 1, Const.DP_ROOM_MAIN, null, null, null);
        this.spr.get_anim().registerStateAnim("Dance", 2, null, () -> this.cd.fastCheck.exists(876609536), true, null);
        this.spr.get_anim().registerStateAnim("IdleBloody", 1, 0.2, () -> this.sacrificed, true, null);
        this.spr.get_anim().registerStateAnim("Idle", 0, 0.2, null, true, null);
    }

    public override function initSpeechDeck(): Void {
        this.speechSfxDeck = new RandDeck(null);
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/npc_speech_scribe1.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/npc_speech_scribe2.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/npc_speech_scribe3.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/npc_speech_scribe4.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/npc_speech_scribe5.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/npc_speech_scribe6.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/npc_speech_scribe7.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/npc_speech_scribe8.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.shuffle();
    }

    public override function onActivate(by: en.Hero, lp: Bool): Void {
        var t: String;
        var random2: Int;
        var cd2: tool.Cooldown;
        var cd3: tool.Cooldown;
        var get2: tool.Cooldown.CdInst;
        var var20: Float;
        var var98: Float;
        var get3: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        super.onActivate(by, lp);
        if (this.sacrificed) {
            var sid2: Int = this.sid;
            switch (sid2) {
                case 0:
                    t = GetText.inlineL113(Lang.t, "Le sacrifice a été accepté ...", null);
                case 1:
                    t = GetText.inlineL113(Lang.t, "Mère vous béni !", null);
                case 2:
                    t = GetText.inlineL113(Lang.t, "Un miracle ... c'est un miracle ...", null);
                case 3:
                    t = GetText.inlineL113(Lang.t, "Il faut faire PLUS de sacrifices...", null);
                default:
                    if ((this.sid : Int) % 2 == 0) {
                        t = GetText.inlineL113(Lang.t, "... plus de sacrifices ...", null);
                    } else {
                        t = GetText.inlineL113(Lang.t, "...", null);
                    }
            }
        } else {
            if (this.sid == 0) {
                t = GetText.inlineL113(Lang.t, "Bienvenue dans notre humble chapelle, fidèle ! Êtes-vous prêt à faire un sacrifice ?", null);
            } else {
                random2 = Std.random(6);
                t = switch (random2) {
                    case 0: GetText.inlineL113(Lang.t, "Priez pour votre salut ... avec un sacrifice.", null);
                    case 1: GetText.inlineL113(Lang.t, "Les mots sont vaincs, seuls les sacrifices comptent ...", null);
                    case 2: GetText.inlineL113(Lang.t, "Êtes-vous véritablement un fidèle ?", null);
                    case 3: GetText.inlineL113(Lang.t, "Prouvez votre dévotion !", null);
                    case 4: GetText.inlineL113(Lang.t, "Mère, pardonnez cet enfant égaré... ", null);
                    default: GetText.inlineL113(Lang.t, "Le sacrifice vous sauvera ...", null);
                }
            }
        }
        this.sid++;
        if (this.life > 0 && !this.destroyed) {
            super.say(t, null, null, null);
            if (this.lastSay != null) {
                cd2 = this.cd;
                cd3 = this.cd;
                get2 = this.cd.fastCheck.get(226492416);
                if (get2 == null) {
                    var20 = 0.0;
                } else {
                    var20 = get2.frames;
                }
                var98 = Math.ffloor(var20 / this.cd.baseFps * 0.7 * cd3.baseFps * 1000.0) / 1000.0;
                get3 = cd2.fastCheck.get(226492416);
                if (get3 == null || var98 >= get3.frames || !false) {
                    if (var98 <= 0.0 && get3 != null) {
                        if (get3 != null) {
                            cd2.cdList.remove(get3);
                            get3.frames = 0.0;
                            cd2.fastCheck.remove(get3.k);
                        }
                    } else {
                        if (get3 != null) {
                            get3.frames = var98;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(226492416, var98);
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

    public override function onGreet(h: en.Hero): Void {
        var cd2: tool.Cooldown;
        var cd3: tool.Cooldown;
        var get2: tool.Cooldown.CdInst;
        var var20: Float;
        var var41: Float;
        var get3: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var cd4: tool.Cooldown;
        var cd5: tool.Cooldown;
        var get4: tool.Cooldown.CdInst;
        var var98: Float;
        var var110: Float;
        var get5: tool.Cooldown.CdInst;
        var cdInst2: tool.Cooldown.CdInst;
        super.onGreet(h);
        if (this.progress == 0) {
            var var27: String = GetText.inlineL113(Lang.t, "Un nouveau disciple !", null);
            if (this.life > 0 && !this.destroyed) {
                super.say(var27, null, null, null);
                if (this.lastSay != null) {
                    cd2 = this.cd;
                    cd3 = this.cd;
                    get2 = this.cd.fastCheck.get(226492416);
                    if (get2 == null) {
                        var20 = 0.0;
                    } else {
                        var20 = get2.frames;
                    }
                    var41 = Math.ffloor(var20 / this.cd.baseFps * 0.7 * cd3.baseFps * 1000.0) / 1000.0;
                    get3 = cd2.fastCheck.get(226492416);
                    if (get3 == null || var41 >= get3.frames || !false) {
                        if (var41 <= 0.0 && get3 != null) {
                            if (get3 != null) {
                                cd2.cdList.remove(get3);
                                get3.frames = 0.0;
                                cd2.fastCheck.remove(get3.k);
                            }
                        } else {
                            if (get3 != null) {
                                get3.frames = var41;
                            } else {
                                cdInst = new tool.Cooldown.CdInst(226492416, var41);
                                cd2.fastCheck.set(226492416, cdInst);
                                cd2.cdList.push(cdInst);
                            }
                        }
                    }
                    this.lastSay.hideBg();
                    this.lastSay.tf.set_textColor(16777215);
                }
            }
        } else {
            var random2: Int = Std.random(4);
            var var67: String = switch (random2) {
                case 0: GetText.inlineL113(Lang.t, "Repentez-vous...", null);
                case 1: GetText.inlineL113(Lang.t, "Elle vous voit, et elle sourit !", null);
                case 2: GetText.inlineL113(Lang.t, "Approchez, mon enfant.", null);
                case 3: GetText.inlineL113(Lang.t, "Vous revoilà... Quelle dévotion !", null);
                default: GetText.inlineL113(Lang.t, "Qu'est-ce qu'il est lourd, ce chapeau.", null);
            }
            if (this.life > 0 && !this.destroyed) {
                super.say(var67, null, null, null);
                if (this.lastSay != null) {
                    cd4 = this.cd;
                    cd5 = this.cd;
                    get4 = this.cd.fastCheck.get(226492416);
                    if (get4 == null) {
                        var98 = 0.0;
                    } else {
                        var98 = get4.frames;
                    }
                    var110 = Math.ffloor(var98 / this.cd.baseFps * 0.7 * cd5.baseFps * 1000.0) / 1000.0;
                    get5 = cd4.fastCheck.get(226492416);
                    if (get5 == null || var110 >= get5.frames || !false) {
                        if (var110 <= 0.0 && get5 != null) {
                            if (get5 != null) {
                                cd4.cdList.remove(get5);
                                get5.frames = 0.0;
                                cd4.fastCheck.remove(get5.k);
                            }
                        } else {
                            if (get5 != null) {
                                get5.frames = var110;
                            } else {
                                cdInst2 = new tool.Cooldown.CdInst(226492416, var110);
                                cd4.fastCheck.set(226492416, cdInst2);
                                cd4.cdList.push(cdInst2);
                            }
                        }
                    }
                    this.lastSay.hideBg();
                    this.lastSay.tf.set_textColor(16777215);
                }
            }
        }
    }

    public function reactToSacrifice(): Void {
        var cd2: tool.Cooldown;
        var cd3: tool.Cooldown;
        var get2: tool.Cooldown.CdInst;
        var var18: Float;
        var var42: Float;
        var get3: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var cdInst2: tool.Cooldown.CdInst;
        var var30: String = GetText.inlineL113(Lang.t, "LE SACRIFICE !", null);
        if (this.life > 0 && !this.destroyed) {
            super.say(var30, null, null, null);
            if (this.lastSay != null) {
                cd2 = this.cd;
                cd3 = this.cd;
                get2 = this.cd.fastCheck.get(226492416);
                if (get2 == null) {
                    var18 = 0.0;
                } else {
                    var18 = get2.frames;
                }
                var42 = Math.ffloor(var18 / this.cd.baseFps * 0.7 * cd3.baseFps * 1000.0) / 1000.0;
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
        var cd4: tool.Cooldown = this.cd;
        var var72: Float = Math.ffloor(2.0 * this.cd.baseFps * 1000.0) / 1000.0;
        var get4: tool.Cooldown.CdInst = cd4.fastCheck.get(876609536);
        if (get4 == null || var72 >= get4.frames || !false) {
            if (var72 <= 0.0 && get4 != null) {
                if (get4 != null) {
                    cd4.cdList.remove(get4);
                    get4.frames = 0.0;
                    cd4.fastCheck.remove(get4.k);
                }
            } else {
                if (get4 != null) {
                    get4.frames = var72;
                } else {
                    cdInst2 = new tool.Cooldown.CdInst(876609536, var72);
                    cd4.fastCheck.set(876609536, cdInst2);
                    cd4.cdList.push(cdInst2);
                }
            }
        }
        if (!this.sacrificed) {
            this.sacrificed = true;
            this._level.game.user.story.incNpcProgress(this.npcId);
        }
        this.sid = 0;
    }

    public override function getCLID(): Int {
        return en.inter.npc.TickPriest.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        var var3: Int = (this.sacrificed ? 1 : 0);
        var out2: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
            (@:privateAccess out2.__expand(0));
        }
        var b2: hl.Bytes = (@:privateAccess out2.b);
        var pos2: Int = (@:privateAccess out2.pos);
        @:privateAccess out2.pos = pos2 + 1;
        b2[pos2] = var3;
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("sacrificed");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.isFinal = hxbit.Serializer.isClassFinal(en.inter.npc.TickPriest.__clid);
        return schema;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.sid = 0;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        var input2: haxe.io.Bytes = __ctx.input;
        var inPos2: Int = __ctx.inPos;
        __ctx.inPos = inPos2 + 1;
        this.sacrificed = input2.get(inPos2) != 0;
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.npc.TickPriest.__eclids;
    }
}
