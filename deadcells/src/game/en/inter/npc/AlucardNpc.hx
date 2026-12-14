// This file has been completely decompiled.
package en.inter.npc;

import cine.dlcp.AlucardAfterClockTower;
import cine.dlcp.AlucardAfterClockTowerWithoutDoor;
import cine.dlcp.AlucardDeath;
import cine.dlcp.AlucardDooku;
import cine.dlcp.AlucardPrison;
import level.Room;
import libs.Cooldown;
import libs.Cooldown.CdInst;
import ui.ModalPopUp;
import libs.Rand;
import libs.RandDeck;
import libs.data.GetText;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.HSprite;
import libs.misc.TType;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;

class AlucardNpc extends en.inter.Npc {
    public static var __clid: Int = hxbit.Serializer.registerClass(en.inter.npc.AlucardNpc);
    public static var __eclids: Array<Int> = [60421, 151, 47977, 38538];

    public var headFlip: Bool;
    public var rseed: Rand;
    public var coffin: en.AlucardCoffin;
    public var richterTrigger: Bool;

    public function new(lvl: pr.Level, r: Room) {
        var var8: Null<Int>;
        this.richterTrigger = false;
        this.headFlip = false;
        super(lvl, NpcId.AlucardNpc);
        if (lvl.map.id == "RichterCastle") {
            var8 = 1;
        } else {
            var8 = -1;
        }
        super.autoPlace(r, "alucardnpc", var8);
        this.radius = 24.0;
        this.hei = 72.0;
        if (this.progress == 0) {
            for (elev in (cast pr.Level.inlineL41(this._level.entitiesByClass, 24519) : Array<en.inter.elevator.PurpleElevator>)) {
                elev.activated = false;
            }
        }
    }

    public override function initSpeechDeck(): Void {
        this.speechSfxDeck = new RandDeck(null);
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/Alucard_text_001.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/Alucard_text_002.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/Alucard_text_003.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/Alucard_text_004.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/Alucard_text_005.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/Alucard_text_006.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/Alucard_text_007.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/Alucard_text_008.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/Alucard_text_009.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/Alucard_text_010.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/Alucard_text_011.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/Alucard_text_012.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/Alucard_text_013.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/Alucard_text_014.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/Alucard_text_015.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.shuffle();
    }

    public override function init(): Void {
        var var3: User;
        if (this._level == null) {
            var3 = null;
        } else {
            var3 = this._level.game.user;
        }
        this.progress = cast(var3.story.getNpcProgress(NpcId.AlucardNpc), Int);
        super.init();
        this.rseed = new Rand(this._level.game.data.gameSeed);
    }

    public override function initGfx(): Void {
        var alucardCoffin: en.AlucardCoffin;
        var loop2: AnimManager;
        var spr2: HSprite;
        var spr3: HSprite;
        super.initGfx();
        super.initSprite(Assets.lib.get("atlas/alucard.atlas"), "alucardIdle", 0.5, cast 1, Const.DP_ROOM_MAIN, null, null, null);
        if (this._level.map.id != "RichterCastle") {
            if (this.progress == 0) {
                super.setDepth(Const.DP_ROOM_MAIN_BACK);
                this.spr.get_anim().play("alucardSleep", null, null).loop(null);
                this.hei = 84.0;
                super.setPosPixel((this.cx + this.xr) * 24.0 - 4.0, (this.cy + this.yr) * 24.0);
                if (this.coffin == null) {
                    alucardCoffin = new en.AlucardCoffin(this._level, this.cx, this.cy + 1);
                    alucardCoffin.init();
                    this.coffin = alucardCoffin;
                    this.coffin.setPosPixel((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 + 24.0);
                }
            } else {
                if (this.progress == 1 && this._level.map.id == "DeathArena") {
                    loop2 = this.spr.get_anim().play("alucardBatFly", null, null).loop(null);
                    if (!loop2.destroyed && loop2.stack.length > 0) {
                        loop2.stack[loop2.stack.length - 1].speed = 0.3;
                    }
                    spr2 = this.spr;
                    spr2.posChanged = true;
                    spr2.x += 720.0;
                    spr3 = this.spr;
                    spr3.posChanged = true;
                    spr3.y -= 480.0;
                }
            }
            if (this.progress == 2 && this._level.map.id == "PrisonStart") {
                this.headFlip = false;
            }
        }
        this.spr.get_anim().registerStateAnim("alucardIdleTalkFlip", 3, 1.0, function(): Bool {
        if (this.cd.fastCheck.exists(228589568)) {
            return this.headFlip;
        }
        return false;
    }, true, null);
        this.spr.get_anim().registerStateAnim("alucardIdleTalk", 2, 1.0, () -> this.cd.fastCheck.exists(228589568), true, null);
        this.spr.get_anim().registerStateAnim("alucardIdleFlip", 1, 1.0, () -> this.headFlip, true, null);
        this.spr.get_anim().registerStateAnim("alucardIdle", 0, 1.0, null, true, null);
    }

    public override function onActivate(by: en.Hero, lp: Bool): Void {
        super.onActivate(by, lp);
        if (this.progress == 1) {
            this.talkAfterEncounterCine();
        } else {
            if (this.progress == 2) {
                this.talkAfterDeath();
            } else {
                if (this.progress == 3) {
                    this.talkAfterPrisonCine();
                } else {
                    if (this.progress >= 4 && this._level.map.id == "PrisonStart") {
                        this.talkAfterClockInPrisonCine();
                    } else {
                        if (this.progress >= 4 && this._level.map.id == "TopClockTower") {
                            this.talkAfterClockCine();
                        } else {
                            if (this.progress >= 4 && this._level.map.id == "DookuArena") {
                                this.talkAfterDookuCine();
                            }
                        }
                    }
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
        var cd10: tool.Cooldown;
        var cd11: tool.Cooldown;
        var get10: tool.Cooldown.CdInst;
        var var255: Float;
        var var267: Float;
        var get11: tool.Cooldown.CdInst;
        var cdInst5: tool.Cooldown.CdInst;
        var rseed2: Rand = this.rseed;
        var var30: Float = (rseed2.seed * 16807.0) % 2147483647.0;
        rseed2.seed = var30;
        var randVal: Int = ((Std.int(var30) & 1073741823) : Int) % 5;
        switch (randVal) {
            case 0:
                var var72: String = GetText.inlineL113(Lang.t, "DLCP_MET_ALUCARD_NPC_TALK_1 || After First encounter in purple biome 1", null);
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
                var var128: String = GetText.inlineL113(Lang.t, "DLCP_MET_ALUCARD_NPC_TALK_2 || After First encounter in purple biome 1", null);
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
                var var184: String = GetText.inlineL113(Lang.t, "DLCP_MET_ALUCARD_NPC_TALK_3 || After First encounter in purple biome 1", null);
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
            case 3:
                var var240: String = GetText.inlineL113(Lang.t, "DLCP_MET_ALUCARD_NPC_TALK_4 || After First encounter in purple biome 1", null);
                if (this.life > 0 && !this.destroyed) {
                    super.say(var240, null, null, null);
                    if (this.lastSay != null) {
                        cd10 = this.cd;
                        cd11 = this.cd;
                        get10 = this.cd.fastCheck.get(226492416);
                        if (get10 == null) {
                            var255 = 0.0;
                        } else {
                            var255 = get10.frames;
                        }
                        var267 = Math.ffloor(var255 / this.cd.baseFps * 0.7 * cd11.baseFps * 1000.0) / 1000.0;
                        get11 = cd10.fastCheck.get(226492416);
                        if (get11 == null || var267 >= get11.frames || !false) {
                            if (var267 <= 0.0 && get11 != null) {
                                if (get11 != null) {
                                    cd10.cdList.remove(get11);
                                    get11.frames = 0.0;
                                    cd10.fastCheck.remove(get11.k);
                                }
                            } else {
                                if (get11 != null) {
                                    get11.frames = var267;
                                } else {
                                    cdInst5 = new tool.Cooldown.CdInst(226492416, var267);
                                    cd10.fastCheck.set(226492416, cdInst5);
                                    cd10.cdList.push(cdInst5);
                                }
                            }
                        }
                        this.lastSay.hideBg();
                        this.lastSay.tf.set_textColor(16777215);
                    }
                }
            default:
                var var33: String = GetText.inlineL113(Lang.t, "DLCP_MET_ALUCARD_NPC_TALK_5 || After First encounter in purple biome 1", null);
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

    public function talkAfterDeath(): Void {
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
                var var72: String = GetText.inlineL113(Lang.t, "DLCP_DEATH_ALUCARD_NPC_TALK_1 || After encounter in death arena", null);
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
                var var128: String = GetText.inlineL113(Lang.t, "DLCP_DEATH_ALUCARD_NPC_TALK_2 || After encounter in death arena", null);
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
                var var184: String = GetText.inlineL113(Lang.t, "DLCP_DEATH_ALUCARD_NPC_TALK_3 || After encounter in death arena", null);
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
                var var33: String = GetText.inlineL113(Lang.t, "DLCP_DEATH_ALUCARD_NPC_TALK_4 || After encounter in death arena", null);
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

    public function talkAfterPrisonCine(): Void {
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
                var var72: String = GetText.inlineL113(Lang.t, "DLCP_PRISON_ALUCARD_NPC_TALK_1 || After encounter in prison", null);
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
                var var128: String = GetText.inlineL113(Lang.t, "DLCP_PRISON_ALUCARD_NPC_TALK_2 || After encounter in prison", null);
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
                var var184: String = GetText.inlineL113(Lang.t, "DLCP_PRISON_ALUCARD_NPC_TALK_3 || After encounter in prison", null);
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
                var var33: String = GetText.inlineL113(Lang.t, "DLCP_PRISON_ALUCARD_NPC_TALK_4 || After encounter in prison", null);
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

    public function talkAfterClockInPrisonCine(): Void {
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
                var var72: String = GetText.inlineL113(Lang.t, "DLCP_PRISON_AFTER_CLOCK_ALUCARD_NPC_TALK_1 || After encounter in clock in prison", null);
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
                var var128: String = GetText.inlineL113(Lang.t, "DLCP_PRISON_AFTER_CLOCK_ALUCARD_NPC_TALK_2 || After encounter in clock in prison", null);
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
                var var184: String = GetText.inlineL113(Lang.t, "DLCP_PRISON_AFTER_CLOCK_ALUCARD_NPC_TALK_3 || After encounter in clock in prison", null);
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
                var var33: String = GetText.inlineL113(Lang.t, "DLCP_PRISON_AFTER_CLOCK_ALUCARD_NPC_TALK_4 || After encounter in clock in prison", null);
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

    public function talkAfterClockCine(): Void {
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
                var var72: String = GetText.inlineL113(Lang.t, "DLCP_CLOCK_ALUCARD_NPC_TALK_1 || After encounter in clock", null);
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
                var var128: String = GetText.inlineL113(Lang.t, "DLCP_CLOCK_ALUCARD_NPC_TALK_2 || After encounter in clock", null);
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
                var var184: String = GetText.inlineL113(Lang.t, "DLCP_CLOCK_ALUCARD_NPC_TALK_3 || After encounter in clock", null);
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
                var var33: String = GetText.inlineL113(Lang.t, "DLCP_CLOCK_ALUCARD_NPC_TALK_4 || After encounter in clock", null);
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

    public function talkAfterDookuCine(): Void {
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
                var var72: String = GetText.inlineL113(Lang.t, "DLCP_DOOKU_ALUCARD_NPC_TALK_1 || After encounter in dookuA", null);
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
                var var128: String = GetText.inlineL113(Lang.t, "DLCP_DOOKU_ALUCARD_NPC_TALK_2 || After encounter in dookuA", null);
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
                var var184: String = GetText.inlineL113(Lang.t, "DLCP_DOOKU_ALUCARD_NPC_TALK_3 || After encounter in dookuA", null);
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
                var var33: String = GetText.inlineL113(Lang.t, "DLCP_DOOKU_ALUCARD_NPC_TALK_4 || After encounter in dookuA", null);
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

    public function onEndCine(popup: Bool = false): Void {
        var cdInst: tool.Cooldown.CdInst;
        var var18: User;
        var var60: User;
        var var97: CdInst;
        var cd2: tool.Cooldown = this.cd;
        var var42: Float = 99999.0 * this.cd.baseFps;
        if (!cd2.fastCheck.exists(520093696)) {
            var var45: Float = Math.ffloor(var42 * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(520093696);
            if (get2 == null || var45 >= get2.frames || !false) {
                if (var45 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        cd2.cdList.remove(get2);
                        get2.frames = 0.0;
                        cd2.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var45;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(520093696, var45);
                        cd2.fastCheck.set(520093696, cdInst);
                        cd2.cdList.push(cdInst);
                    }
                }
            }
        }
        if (this._level == null) {
            var18 = null;
        } else {
            var18 = this._level.game.user;
        }
        var18.story.incNpcProgress(NpcId.AlucardNpc);
        if (this._level == null) {
            var60 = null;
        } else {
            var60 = this._level.game.user;
        }
        this.progress = cast(var60.story.getNpcProgress(NpcId.AlucardNpc), Int);
        if (popup) {
            var p: ModalPopUp = new ModalPopUp(true, null);
            p.text(GetText.inlineL113(Lang.t, "DLCP_ALUCARD_POPUP", null), null, true);
            var pCd: Cooldown = p.cd;
            var var77: Float = Math.ffloor(0.5 * p.cd.baseFps * 1000.0) / 1000.0;
            var var31: CdInst = pCd._getCdObject(33554432);
            if (var31 == null || var77 >= var31.frames || !false) {
                if (var77 <= 0.0) {
                    if (var31 != null) {
                        pCd.cdList.remove(var31);
                        var31.frames = 0.0;
                        var31.cb = null;
                        pCd.fastCheck.remove(var31.k);
                    }
                } else {
                    pCd.fastCheck.set(33554432, true);
                    if (var31 != null) {
                        var31.frames = var77;
                    } else {
                        pCd.cdList.push(new CdInst(33554432, var77));
                    }
                }
                if (null != null) {
                    if (var77 <= 0.0) {
                        (null : () -> Dynamic)();
                    } else {
                        var97 = pCd._getCdObject(33554432);
                        if (var97 == null) {
                            throw 'cannot bind onComplete(${33554432}): cooldown ${33554432} isn\'t running';
                        }
                        var97.cb = null;
                    }
                }
            }
        }
        if (this.progress == 1) {
            for (elev in (cast pr.Level.inlineL41(this._level.entitiesByClass, 24519) : Array<en.inter.elevator.PurpleElevator>)) {
                elev.activated = true;
            }
        }
    }

    public override function canGreet(h: en.Hero): Bool {
        return super.canGreet(h) && this._level.map.id != "RichterCastle";
    }

    public override function onGreet(h: en.Hero): Void {
        var var13: User;
        var var16: Null<Int>;
        var var34: Bool;
        if (this.progress == 1) {
            new AlucardDeath(h, this);
        }
        if (this.progress == 2) {
            new AlucardPrison(h, this);
        }
        if (this.progress == 3 && this._level.map.id == "TopClockTower" && tool.utils.GameUtils.haveVisitedPurpleBiome()) {
            if (this._level == null) {
                var13 = null;
            } else {
                var13 = this._level.game.user;
            }
            var story2: tool.StoryManager = var13.story;
            if (story2.counters.exists("alucardInClockTowerWithoutDoor")) {
                var16 = story2.counters.get("alucardInClockTowerWithoutDoor");
            } else {
                var16 = 0;
            }
            var34 = var16 != 1;
        } else {
            var34 = false;
        }
        if (var34) {
            new AlucardAfterClockTowerWithoutDoor(h, this);
        }
        if (this.progress == 3 && this._level.map.id == "TopClockTower" && !tool.utils.GameUtils.haveVisitedPurpleBiome()) {
            new AlucardAfterClockTower(h, this);
        }
        if (this.progress == 4 && this._level.map.id == "DookuArena") {
            new AlucardDooku(h, this);
        }
    }

    public override function postUpdate(): Void {
        if (this.progress == 1 && this._level.map.id == "DeathArena") {
            return;
        }
        super.postUpdate();
    }

    public override function fixedUpdate(): Void {
        var var19: Int;
        super.fixedUpdate();
        if (this._level.map.id == "RichterCastle") {
            this.richterModeUpdate();
            return;
        }
        if (this.progress == 2 && this._level.map.id == "PrisonStart") {
            return;
        }
        var gameHero: en.Hero = this._level.game.hero;
        if (gameHero == null) {
            var19 = this.dir;
        } else {
            var19 = ((gameHero.cx + gameHero.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
        }
        this.headFlip = var19 != this.dir;
    }

    public function richterModeUpdate(): Void {
        var var6: Float;
        var var33: Float;
        var var41: Float;
        var var47: Float;
        var var55: Float;
        var var15: Bool;
        if (!this.richterTrigger) {
            var gameHero: en.Hero = this._level.game.hero;
            if (gameHero == null) {
                var6 = 99999.0;
            } else {
                var33 = (this.cx + this.xr) * 24.0;
                var41 = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
                var47 = (gameHero.cx + gameHero.xr) * 24.0;
                var55 = (gameHero.cy + gameHero.yr) * 24.0 - gameHero.hei * 0.5;
                var6 = Math.sqrt((var33 - var47) * (var33 - var47) + (var41 - var55) * (var41 - var55));
            }
            var15 = var6 < 240.0;
        } else {
            var15 = false;
        }
        if (var15) {
            var play2: AnimManager = this.spr.get_anim().play("alucardMorphBat", null, null);
            if (!play2.destroyed && play2.stack.length > 0) {
                play2.stack[play2.stack.length - 1].speed = 0.4;
            }
            var onEnd2: AnimManager = play2.onEnd(function() {
        var var18: (Void -> Float);
        var var20: ((Float) -> Void);
        var var50: (Void -> Float);
        var var52: ((Float) -> Void);
        if (!this._level.game.user.itemMeta.hasRevealedItem("TPSword") && !this._level.game.hero.hasBlueprint("TPSword")) {
            (new en.loot.Blueprint(this._level, this.cx, this.cy, "TPSword")).init();
        }
        var basePosX: Float = (this.cx + this.xr) * 24.0;
        var basePosY: Float = (this.cy + this.yr) * 24.0;
        var arg0Tw: Tweenie = this.tw;
        var var17: (Void -> Dynamic) = () -> (this.cx + this.xr) * 24.0;
        if (var17 == null) {
            var18 = null;
        } else {
            var18 = () -> cast(var17(), Float);
        }
        var var19: ((Dynamic) -> Void) = (_setV) -> this.setPosPixel(cast(_setV, Float), (this.cy + this.yr) * 24.0);
        var20 = var19;
        var _tween: Tween = arg0Tw.create_(var18, var20, basePosX, (this.cx + this.xr) * 24.0 + 700.0, TType.TBurnIn, 6500.0);
        var arg0Tw2: Tweenie = this.tw;
        var var49: (Void -> Dynamic) = () -> (this.cy + this.yr) * 24.0;
        if (var49 == null) {
            var50 = null;
        } else {
            var50 = () -> cast(var49(), Float);
        }
        var var51: ((Dynamic) -> Void) = (_setV) -> this.setPosPixel((this.cx + this.xr) * 24.0, cast(_setV, Float));
        var52 = var51;
        _tween = arg0Tw2.create_(var50, var52, basePosY, (this.cy + this.yr) * 24.0 - 500.0, TType.TBurnIn, 6500.0);
    });
            onEnd2.play("alucardBatFly", 99999, true);
            if (!onEnd2.destroyed && onEnd2.stack.length > 0) {
                onEnd2.stack[onEnd2.stack.length - 1].speed = 0.4;
            }
            this.richterTrigger = true;
        }
    }

    public override function onFocus(): Void {
        if (this.progress > 0) {
            super.onFocus();
        }
    }

    public override function getCLID(): Int {
        return en.inter.npc.AlucardNpc.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        __ctx.addKnownRef(this.coffin);
        var var5: Int = (this.richterTrigger ? 1 : 0);
        var out2: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
            (@:privateAccess out2.__expand(0));
        }
        var b2: hl.Bytes = (@:privateAccess out2.b);
        var pos2: Int = (@:privateAccess out2.pos);
        @:privateAccess out2.pos = pos2 + 1;
        b2[pos2] = var5;
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("coffin");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PSerializable("en.AlucardCoffin"));
        schema.fieldsNames.push("richterTrigger");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.isFinal = hxbit.Serializer.isClassFinal(en.inter.npc.AlucardNpc.__clid);
        return schema;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.headFlip = false;
        this.richterTrigger = false;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        this.coffin = (cast __ctx.getRef(en.AlucardCoffin, en.AlucardCoffin.__clid) : en.AlucardCoffin);
        var input2: haxe.io.Bytes = __ctx.input;
        var inPos2: Int = __ctx.inPos;
        __ctx.inPos = inPos2 + 1;
        this.richterTrigger = input2.get(inPos2) != 0;
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.npc.AlucardNpc.__eclids;
    }
}
