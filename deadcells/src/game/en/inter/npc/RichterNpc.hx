// This file has been completely decompiled.
package en.inter.npc;

import cine.dlcp.EncounterRichter;
import cine.dlcp.RichterUpsideDown;
import level.Room;
import libs.Rand;
import libs.RandDeck;
import libs.data.GetText;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpritePivot;
class RichterNpc extends en.inter.Npc {
    public static var __clid: Int = hxbit.Serializer.registerClass(en.inter.npc.RichterNpc);
    public static var __eclids: Array<Int> = [40569, 151, 47977, 38538];

    public var headFlip: Bool;
    public var rseed: Rand;
    public var cage: HSprite;

    public function new(lvl: pr.Level, r: Room) {
        var var12: User;
        this.headFlip = false;
        super(lvl, NpcId.RichterNpc);
        super.autoPlace(r, "richternpc", 1);
        this.radius = 12.0;
        this.hei = 72.0;
        if (this._level == null) {
            var12 = null;
        } else {
            var12 = this._level.game.user;
        }
        this.progress = cast(var12.story.getNpcProgress(NpcId.RichterNpc), Int);
    }

    public override function initSpeechDeck(): Void {
        this.speechSfxDeck = new RandDeck(null);
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/Richter_text_001.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/Richter_text_002.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/Richter_text_003.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/Richter_text_004.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/Richter_text_005.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/Richter_text_006.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/Richter_text_007.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/Richter_text_008.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/Richter_text_009.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/Richter_text_010.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/Richter_text_011.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/Richter_text_012.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/Richter_text_013.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/Richter_text_014.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/Richter_text_015.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/Richter_text_016.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/Richter_text_017.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/Richter_text_018.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/Richter_text_019.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.shuffle();
    }

    public override function init(): Void {
        super.init();
        this.rseed = new Rand(this._level.game.data.gameSeed);
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.initSprite(Assets.lib.get("atlas/richter.atlas"), "npcRichter", 0.5, cast 1, Const.DP_ROOM_MAIN, null, null, null);
        if (this.progress == 1 && (this._level.map.id == "DookuCastle" || this._level.map.id == "DookuCastleHard")) {
            super.setDepth(Const.DP_ROOM_BACK);
            var atlas: SpriteLib = this._level.lDisp.level.slib;
            var var45: Null<Int> = 0;
            var var47: Null<Float> = 0.5;
            var var49: Null<Float> = cast 1;
            if (var49 == null) {
                var49 = 0.0;
            }
            if (var47 == null) {
                var47 = 0.0;
            }
            if (var45 == null) {
                var45 = 0;
            }
            var hSprite: HSprite = new HSprite(atlas, "upsideDownCage", var45, null);
            if (null != null) {
                null.addChild(hSprite);
            }
            var pivot2: SpritePivot = hSprite.pivot;
            pivot2.centerFactorX = cast(var47, Float);
            pivot2.centerFactorY = cast(var49, Float);
            pivot2.usingFactor = true;
            pivot2.isUndefined = false;
            if (null != null) {
                hSprite.smooth = null;
            }
            this.cage = hSprite;
            this._level.lDisp.applyLayerConf(this.cage, "MainBackProps");
            var cage2: HSprite = this.cage;
            cage2.posChanged = true;
            cage2.x = (this.cx + this.xr) * 24.0;
            cage2.posChanged = true;
            cage2.y = (this.cy + this.yr) * 24.0;
            this._level.scroller.addChildAt(this.cage, Const.DP_ROOM_MAIN_BACK);
        }
        this.spr.get_anim().registerStateAnim("npcRichterFlipTalk", 3, 1.0, function(): Bool {
        if (this.cd.fastCheck.exists(228589568)) {
            return this.headFlip;
        }
        return false;
    }, true, null);
        this.spr.get_anim().registerStateAnim("npcRichterTalk", 2, 1.0, () -> this.cd.fastCheck.exists(228589568), true, null);
        this.spr.get_anim().registerStateAnim("npcRichterFlip", 1, 1.0, () -> this.headFlip, true, null);
        this.spr.get_anim().registerStateAnim("npcRichter", 0, 1.0, null, true, null);
    }

    public override function onActivate(by: en.Hero, lp: Bool): Void {
        super.onActivate(by, lp);
        if (this.progress == 1) {
            this.talkAfterEncounterCine();
        } else {
            if (this.progress == 2 && (this._level.map.id == "DookuCastle" || this._level.map.id == "DookuCastleHard")) {
                this.talkAfterFree();
            } else {
                if (this.progress == 2 && this._level.map.id == "DookuArena") {
                    this.talkBeforeDooku();
                }
            }
        }
    }

    public function talkAfterEncounterCine(): Void {
        var cd2: tool.Cooldown;
        var cd3: tool.Cooldown;
        var get2: tool.Cooldown.CdInst;
        var var37: Float;
        var var47: Float;
        var get3: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var cd4: tool.Cooldown;
        var cd5: tool.Cooldown;
        var get4: tool.Cooldown.CdInst;
        var var87: Float;
        var var99: Float;
        var get5: tool.Cooldown.CdInst;
        var cdInst2: tool.Cooldown.CdInst;
        var cd6: tool.Cooldown;
        var cd7: tool.Cooldown;
        var get6: tool.Cooldown.CdInst;
        var var143: Float;
        var var155: Float;
        var get7: tool.Cooldown.CdInst;
        var cdInst3: tool.Cooldown.CdInst;
        var cd8: tool.Cooldown;
        var cd9: tool.Cooldown;
        var get8: tool.Cooldown.CdInst;
        var var199: Float;
        var var211: Float;
        var get9: tool.Cooldown.CdInst;
        var cdInst4: tool.Cooldown.CdInst;
        var rseed2: Rand = this.rseed;
        var var30: Float = (rseed2.seed * 16807.0) % 2147483647.0;
        rseed2.seed = var30;
        var randVal: Int = ((Std.int(var30) & 1073741823) : Int) % 4;
        switch (randVal) {
            case 0:
                var var72: String = GetText.inlineL113(Lang.t, "DLCP_MET_RICHTER_NPC_TALK_1 || After First encounter in prison start corridor", null);
                if (this.life > 0 && !this.destroyed) {
                    super.say(var72, null, null, null);
                    if (this.lastSay != null) {
                        cd4 = this.cd;
                        cd5 = this.cd;
                        get4 = this.cd.fastCheck.get(226492416);
                        if (get4 == null) {
                            var87 = 0.0;
                        } else {
                            var87 = get4.frames;
                        }
                        var99 = Math.ffloor(var87 / this.cd.baseFps * 0.7 * cd5.baseFps * 1000.0) / 1000.0;
                        get5 = cd4.fastCheck.get(226492416);
                        if (get5 == null || var99 >= get5.frames || !false) {
                            if (var99 <= 0.0 && get5 != null) {
                                if (get5 != null) {
                                    cd4.cdList.remove(get5);
                                    get5.frames = 0.0;
                                    cd4.fastCheck.remove(get5.k);
                                }
                            } else {
                                if (get5 != null) {
                                    get5.frames = var99;
                                } else {
                                    cdInst2 = new tool.Cooldown.CdInst(226492416, var99);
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
                var var128: String = GetText.inlineL113(Lang.t, "DLCP_MET_RICHTER_NPC_TALK_2 || After First encounter in prison start corridor", null);
                if (this.life > 0 && !this.destroyed) {
                    super.say(var128, null, null, null);
                    if (this.lastSay != null) {
                        cd6 = this.cd;
                        cd7 = this.cd;
                        get6 = this.cd.fastCheck.get(226492416);
                        if (get6 == null) {
                            var143 = 0.0;
                        } else {
                            var143 = get6.frames;
                        }
                        var155 = Math.ffloor(var143 / this.cd.baseFps * 0.7 * cd7.baseFps * 1000.0) / 1000.0;
                        get7 = cd6.fastCheck.get(226492416);
                        if (get7 == null || var155 >= get7.frames || !false) {
                            if (var155 <= 0.0 && get7 != null) {
                                if (get7 != null) {
                                    cd6.cdList.remove(get7);
                                    get7.frames = 0.0;
                                    cd6.fastCheck.remove(get7.k);
                                }
                            } else {
                                if (get7 != null) {
                                    get7.frames = var155;
                                } else {
                                    cdInst3 = new tool.Cooldown.CdInst(226492416, var155);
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
                var var184: String = GetText.inlineL113(Lang.t, "DLCP_MET_RICHTER_NPC_TALK_3 || After First encounter in prison start corridor", null);
                if (this.life > 0 && !this.destroyed) {
                    super.say(var184, null, null, null);
                    if (this.lastSay != null) {
                        cd8 = this.cd;
                        cd9 = this.cd;
                        get8 = this.cd.fastCheck.get(226492416);
                        if (get8 == null) {
                            var199 = 0.0;
                        } else {
                            var199 = get8.frames;
                        }
                        var211 = Math.ffloor(var199 / this.cd.baseFps * 0.7 * cd9.baseFps * 1000.0) / 1000.0;
                        get9 = cd8.fastCheck.get(226492416);
                        if (get9 == null || var211 >= get9.frames || !false) {
                            if (var211 <= 0.0 && get9 != null) {
                                if (get9 != null) {
                                    cd8.cdList.remove(get9);
                                    get9.frames = 0.0;
                                    cd8.fastCheck.remove(get9.k);
                                }
                            } else {
                                if (get9 != null) {
                                    get9.frames = var211;
                                } else {
                                    cdInst4 = new tool.Cooldown.CdInst(226492416, var211);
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
                var var33: String = GetText.inlineL113(Lang.t, "DLCP_MET_RICHTER_NPC_TALK_5 || After First encounter in prison start corridor", null);
                if (this.life > 0 && !this.destroyed) {
                    super.say(var33, null, null, null);
                    if (this.lastSay != null) {
                        cd2 = this.cd;
                        cd3 = this.cd;
                        get2 = this.cd.fastCheck.get(226492416);
                        if (get2 == null) {
                            var37 = 0.0;
                        } else {
                            var37 = get2.frames;
                        }
                        var47 = Math.ffloor(var37 / this.cd.baseFps * 0.7 * cd3.baseFps * 1000.0) / 1000.0;
                        get3 = cd2.fastCheck.get(226492416);
                        if (get3 == null || var47 >= get3.frames || !false) {
                            if (var47 <= 0.0 && get3 != null) {
                                if (get3 != null) {
                                    cd2.cdList.remove(get3);
                                    get3.frames = 0.0;
                                    cd2.fastCheck.remove(get3.k);
                                }
                            } else {
                                if (get3 != null) {
                                    get3.frames = var47;
                                } else {
                                    cdInst = new tool.Cooldown.CdInst(226492416, var47);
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

    public function talkAfterFree(): Void {
        var cd2: tool.Cooldown;
        var cd3: tool.Cooldown;
        var get2: tool.Cooldown.CdInst;
        var var37: Float;
        var var47: Float;
        var get3: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var cd4: tool.Cooldown;
        var cd5: tool.Cooldown;
        var get4: tool.Cooldown.CdInst;
        var var87: Float;
        var var99: Float;
        var get5: tool.Cooldown.CdInst;
        var cdInst2: tool.Cooldown.CdInst;
        var cd6: tool.Cooldown;
        var cd7: tool.Cooldown;
        var get6: tool.Cooldown.CdInst;
        var var143: Float;
        var var155: Float;
        var get7: tool.Cooldown.CdInst;
        var cdInst3: tool.Cooldown.CdInst;
        var cd8: tool.Cooldown;
        var cd9: tool.Cooldown;
        var get8: tool.Cooldown.CdInst;
        var var199: Float;
        var var211: Float;
        var get9: tool.Cooldown.CdInst;
        var cdInst4: tool.Cooldown.CdInst;
        var rseed2: Rand = this.rseed;
        var var30: Float = (rseed2.seed * 16807.0) % 2147483647.0;
        rseed2.seed = var30;
        var randVal: Int = ((Std.int(var30) & 1073741823) : Int) % 4;
        switch (randVal) {
            case 0:
                var var72: String = GetText.inlineL113(Lang.t, "DLCP_RICHTER_PRISON_NPC_TALK_1", null);
                if (this.life > 0 && !this.destroyed) {
                    super.say(var72, null, null, null);
                    if (this.lastSay != null) {
                        cd4 = this.cd;
                        cd5 = this.cd;
                        get4 = this.cd.fastCheck.get(226492416);
                        if (get4 == null) {
                            var87 = 0.0;
                        } else {
                            var87 = get4.frames;
                        }
                        var99 = Math.ffloor(var87 / this.cd.baseFps * 0.7 * cd5.baseFps * 1000.0) / 1000.0;
                        get5 = cd4.fastCheck.get(226492416);
                        if (get5 == null || var99 >= get5.frames || !false) {
                            if (var99 <= 0.0 && get5 != null) {
                                if (get5 != null) {
                                    cd4.cdList.remove(get5);
                                    get5.frames = 0.0;
                                    cd4.fastCheck.remove(get5.k);
                                }
                            } else {
                                if (get5 != null) {
                                    get5.frames = var99;
                                } else {
                                    cdInst2 = new tool.Cooldown.CdInst(226492416, var99);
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
                var var128: String = GetText.inlineL113(Lang.t, "DLCP_RICHTER_PRISON_NPC_TALK_2", null);
                if (this.life > 0 && !this.destroyed) {
                    super.say(var128, null, null, null);
                    if (this.lastSay != null) {
                        cd6 = this.cd;
                        cd7 = this.cd;
                        get6 = this.cd.fastCheck.get(226492416);
                        if (get6 == null) {
                            var143 = 0.0;
                        } else {
                            var143 = get6.frames;
                        }
                        var155 = Math.ffloor(var143 / this.cd.baseFps * 0.7 * cd7.baseFps * 1000.0) / 1000.0;
                        get7 = cd6.fastCheck.get(226492416);
                        if (get7 == null || var155 >= get7.frames || !false) {
                            if (var155 <= 0.0 && get7 != null) {
                                if (get7 != null) {
                                    cd6.cdList.remove(get7);
                                    get7.frames = 0.0;
                                    cd6.fastCheck.remove(get7.k);
                                }
                            } else {
                                if (get7 != null) {
                                    get7.frames = var155;
                                } else {
                                    cdInst3 = new tool.Cooldown.CdInst(226492416, var155);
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
                var var184: String = GetText.inlineL113(Lang.t, "DLCP_RICHTER_PRISON_NPC_TALK_3", null);
                if (this.life > 0 && !this.destroyed) {
                    super.say(var184, null, null, null);
                    if (this.lastSay != null) {
                        cd8 = this.cd;
                        cd9 = this.cd;
                        get8 = this.cd.fastCheck.get(226492416);
                        if (get8 == null) {
                            var199 = 0.0;
                        } else {
                            var199 = get8.frames;
                        }
                        var211 = Math.ffloor(var199 / this.cd.baseFps * 0.7 * cd9.baseFps * 1000.0) / 1000.0;
                        get9 = cd8.fastCheck.get(226492416);
                        if (get9 == null || var211 >= get9.frames || !false) {
                            if (var211 <= 0.0 && get9 != null) {
                                if (get9 != null) {
                                    cd8.cdList.remove(get9);
                                    get9.frames = 0.0;
                                    cd8.fastCheck.remove(get9.k);
                                }
                            } else {
                                if (get9 != null) {
                                    get9.frames = var211;
                                } else {
                                    cdInst4 = new tool.Cooldown.CdInst(226492416, var211);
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
                var var33: String = GetText.inlineL113(Lang.t, "DLCP_RICHTER_PRISON_NPC_TALK_4", null);
                if (this.life > 0 && !this.destroyed) {
                    super.say(var33, null, null, null);
                    if (this.lastSay != null) {
                        cd2 = this.cd;
                        cd3 = this.cd;
                        get2 = this.cd.fastCheck.get(226492416);
                        if (get2 == null) {
                            var37 = 0.0;
                        } else {
                            var37 = get2.frames;
                        }
                        var47 = Math.ffloor(var37 / this.cd.baseFps * 0.7 * cd3.baseFps * 1000.0) / 1000.0;
                        get3 = cd2.fastCheck.get(226492416);
                        if (get3 == null || var47 >= get3.frames || !false) {
                            if (var47 <= 0.0 && get3 != null) {
                                if (get3 != null) {
                                    cd2.cdList.remove(get3);
                                    get3.frames = 0.0;
                                    cd2.fastCheck.remove(get3.k);
                                }
                            } else {
                                if (get3 != null) {
                                    get3.frames = var47;
                                } else {
                                    cdInst = new tool.Cooldown.CdInst(226492416, var47);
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

    public function talkBeforeDooku(): Void {
        var cd2: tool.Cooldown;
        var cd3: tool.Cooldown;
        var get2: tool.Cooldown.CdInst;
        var var38: Float;
        var var48: Float;
        var get3: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var cd4: tool.Cooldown;
        var cd5: tool.Cooldown;
        var get4: tool.Cooldown.CdInst;
        var var88: Float;
        var var100: Float;
        var get5: tool.Cooldown.CdInst;
        var cdInst2: tool.Cooldown.CdInst;
        var rseed2: Rand = this.rseed;
        var var30: Float = (rseed2.seed * 16807.0) % 2147483647.0;
        rseed2.seed = var30;
        var randVal: Int = ((Std.int(var30) & 1073741823) : Int) % 2;
        if (randVal == 0) {
            var var33: String = GetText.inlineL113(Lang.t, "DLCP_RICHTER_DOOKU_NPC_TALK_1", null);
            if (this.life > 0 && !this.destroyed) {
                super.say(var33, null, null, null);
                if (this.lastSay != null) {
                    cd2 = this.cd;
                    cd3 = this.cd;
                    get2 = this.cd.fastCheck.get(226492416);
                    if (get2 == null) {
                        var38 = 0.0;
                    } else {
                        var38 = get2.frames;
                    }
                    var48 = Math.ffloor(var38 / this.cd.baseFps * 0.7 * cd3.baseFps * 1000.0) / 1000.0;
                    get3 = cd2.fastCheck.get(226492416);
                    if (get3 == null || var48 >= get3.frames || !false) {
                        if (var48 <= 0.0 && get3 != null) {
                            if (get3 != null) {
                                cd2.cdList.remove(get3);
                                get3.frames = 0.0;
                                cd2.fastCheck.remove(get3.k);
                            }
                        } else {
                            if (get3 != null) {
                                get3.frames = var48;
                            } else {
                                cdInst = new tool.Cooldown.CdInst(226492416, var48);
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
            var var73: String = GetText.inlineL113(Lang.t, "DLCP_RICHTER_DOOKU_NPC_TALK_2", null);
            if (this.life > 0 && !this.destroyed) {
                super.say(var73, null, null, null);
                if (this.lastSay != null) {
                    cd4 = this.cd;
                    cd5 = this.cd;
                    get4 = this.cd.fastCheck.get(226492416);
                    if (get4 == null) {
                        var88 = 0.0;
                    } else {
                        var88 = get4.frames;
                    }
                    var100 = Math.ffloor(var88 / this.cd.baseFps * 0.7 * cd5.baseFps * 1000.0) / 1000.0;
                    get5 = cd4.fastCheck.get(226492416);
                    if (get5 == null || var100 >= get5.frames || !false) {
                        if (var100 <= 0.0 && get5 != null) {
                            if (get5 != null) {
                                cd4.cdList.remove(get5);
                                get5.frames = 0.0;
                                cd4.fastCheck.remove(get5.k);
                            }
                        } else {
                            if (get5 != null) {
                                get5.frames = var100;
                            } else {
                                cdInst2 = new tool.Cooldown.CdInst(226492416, var100);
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

    public function onEndCine(): Void {
        var cdInst: tool.Cooldown.CdInst;
        var var16: User;
        var var42: User;
        var cd2: tool.Cooldown = this.cd;
        var var21: Float = 99999.0 * this.cd.baseFps;
        if (!cd2.fastCheck.exists(520093696)) {
            var var24: Float = Math.ffloor(var21 * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(520093696);
            if (get2 == null || var24 >= get2.frames || !false) {
                if (var24 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        cd2.cdList.remove(get2);
                        get2.frames = 0.0;
                        cd2.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var24;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(520093696, var24);
                        cd2.fastCheck.set(520093696, cdInst);
                        cd2.cdList.push(cdInst);
                    }
                }
            }
        }
        if (this._level == null) {
            var16 = null;
        } else {
            var16 = this._level.game.user;
        }
        var16.story.incNpcProgress(NpcId.RichterNpc);
        if (this._level == null) {
            var42 = null;
        } else {
            var42 = this._level.game.user;
        }
        this.progress = cast(var42.story.getNpcProgress(NpcId.RichterNpc), Int);
    }

    public override function onGreet(h: en.Hero): Void {
        if (this.progress == 0) {
            new EncounterRichter(h, this);
        } else {
            if (this.progress == 1) {
                new RichterUpsideDown(h, this);
            }
        }
    }

    public override function fixedUpdate(): Void {
        var var6: Int;
        super.fixedUpdate();
        var gameHero: en.Hero = this._level.game.hero;
        if (gameHero == null) {
            var6 = this.dir;
        } else {
            var6 = ((gameHero.cx + gameHero.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
        }
        this.headFlip = var6 != this.dir;
    }

    public override function getCLID(): Int {
        return en.inter.npc.RichterNpc.__clid;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.headFlip = false;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.npc.RichterNpc.__eclids;
    }
}
