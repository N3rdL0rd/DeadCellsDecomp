// This file has been completely decompiled.
package en.inter.npc;

import cine.br.BrNpcFirstMet;
import cine.br.BrNpcFirstRun;
import level.LevelMap;
import level.LevelTypes.SpotFlags;
import level.Room;
import ui.Confirmation;
import libs.Rand;
import libs.RandDeck;
import libs.data.GetText;
import libs.heaps.slib.AnimManager;
class BossRushNPC extends en.inter.Npc {
    public static var __clid: Int = hxbit.Serializer.registerClass(en.inter.npc.BossRushNPC);
    public static var __eclids: Array<Int> = [40602, 151, 47977, 38538];

    public var headFlip: Bool;
    public var rseed: Rand;

    public function new(lvl: pr.Level, r: Room) {
        var var11: User;
        var var48: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        this.headFlip = false;
        super(lvl, NpcId.BossRushNPC);
        this.onScreenPadding = 144;
        super.autoPlace(r, "bossRushNPC", null);
        if (this._level == null) {
            var11 = null;
        } else {
            var11 = this._level.game.user;
        }
        this.progress = cast(var11.story.getNpcProgress(NpcId.BossRushNPC), Int);
        if (this.progress == 0 && !pr.Game.ME.isBossRush() || this.progress == 1 && pr.Game.ME.isBossRush() && pr.Game.ME.bossRush.currentStage == 0) {
            var cd2: tool.Cooldown = this.cd;
            var var43: Float = 99999.0 * this.cd.baseFps;
            if (!cd2.fastCheck.exists(520093696)) {
                var48 = Math.ffloor(var43 * 1000.0) / 1000.0;
                get2 = cd2.fastCheck.get(520093696);
                if (get2 == null || !(var48 < get2.frames) || !false) {
                    if (var48 <= 0.0 && get2 != null) {
                        if (get2 != null) {
                            cd2.cdList.remove(get2);
                            get2.frames = 0.0;
                            cd2.fastCheck.remove(get2.k);
                        }
                    } else {
                        if (get2 != null) {
                            get2.frames = var48;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(520093696, var48);
                            cd2.fastCheck.set(520093696, cdInst);
                            cd2.cdList.push(cdInst);
                        }
                    }
                }
            }
        }
    }

    public function setHeadFlip(v: Bool): Void {
        this.headFlip = v;
    }

    public override function init(): Void {
        super.init();
        var cd2: tool.Cooldown = this.cd;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(520093696);
        if (get2 != null) {
            cd2.cdList.remove(get2);
            get2.frames = 0.0;
            cd2.fastCheck.remove(get2.k);
        }
        this.rseed = new Rand(this._level.game.data.gameSeed);
        this.radius = 24.0;
        this.hei = 84.0;
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.initSprite(Assets.lib.get("atlas/mentor.atlas"), "mentorIdle", 0.5, cast 1, Const.DP_ROOM_MAIN, null, null, null);
        this.spr.get_anim().registerStateAnim("mentorIdleFlip", 1, 0.15, () -> this.headFlip);
        this.spr.get_anim().registerStateAnim("mentorIdle", 0, 0.15, null);
        if (pr.Game.ME.isBossRush() && pr.Game.ME.bossRush != null && pr.Game.ME.bossRush.isOver()) {
            if (this.onDirChange != null && this.dir != -1) {
                this.onDirChange(-1);
            }
            this.dir = -1;
        }
    }

    public override function initSpeechDeck(): Void {
        this.speechSfxDeck = new RandDeck(null);
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/npc_speech_mentor1.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/npc_speech_mentor2.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/npc_speech_mentor3.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/npc_speech_mentor4.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/npc_speech_mentor5.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/npc_speech_mentor6.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/npc_speech_mentor7.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/npc_speech_mentor8.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.shuffle();
    }

    public override function canBeActivated(by: en.Hero): Bool {
        if (pr.Game.ME.isBossRush() && pr.Game.ME.bossRush != null && pr.Game.ME.bossRush.isOver()) {
            var chestL: Array<en.inter.BossRushChest> = pr.Level.inlineL41(this._level.entitiesByClass, 28006);
            if (chestL.length > 0 && !chestL[0].isOpen) {
                return false;
            }
        }
        return pr.Game.ME.isBossRush();
    }

    public override function onActivate(by: en.Hero, lp: Bool): Void {
        var text: String;
        super.onActivate(by, lp);
        var doLoad: (Void -> Void) = () -> pr.Game.ME.subLevels[0].quitBossRush(!pr.Game.ME.bossRush.isOver());
        if (pr.Game.ME.bossRush.isOver()) {
            text = GetText.inlineL113(Lang.t, "U31_BOSSRUSH_CONFIRMATION_END || Quit after winning or losing", null);
        } else {
            text = GetText.inlineL113(Lang.t, "U31_BOSSRUSH_CONFIRMATION_QUIT", null);
        }
        new Confirmation(null, text, doLoad, function() {}, null, null, null);
    }

    public function checkForCine(hero: en.Hero): Void {
        var var4: User;
        var var95: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        if (this._level == null) {
            var4 = null;
        } else {
            var4 = this._level.game.user;
        }
        this.progress = cast(var4.story.getNpcProgress(NpcId.BossRushNPC), Int);
        if (this.progress == 0 && !pr.Game.ME.isBossRush()) {
            new BrNpcFirstMet(this, hero);
        }
        if (this.progress == 1 && pr.Game.ME.bossRush != null && pr.Game.ME.bossRush.currentStage == 0) {
            new BrNpcFirstRun(this, hero);
        }
        if (pr.Game.ME.isBossRush() && pr.Game.ME.bossRush != null && pr.Game.ME.bossRush.isOver()) {
            var play2: AnimManager = this.spr.get_anim().play("mentorVictory", null, null);
            if (!play2.destroyed && play2.stack.length > 0) {
                play2.stack[play2.stack.length - 1].speed = 0.35;
            }
            var audioRecv = this._level.lAudio;
            var loader: hxd.res.Loader = hxd.Res.get_loader();
            audioRecv.playEventAt((cast loader.loadCache("sfx/inter/mentor_sword_anim.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, null, null, null);
            this.talkBossRushFinish();
            var cd2: tool.Cooldown = this.cd;
            var var89: Float = 99999.0 * this.cd.baseFps;
            if (!cd2.fastCheck.exists(520093696)) {
                var95 = Math.ffloor(var89 * 1000.0) / 1000.0;
                get2 = cd2.fastCheck.get(520093696);
                if (get2 == null || !(var95 < get2.frames) || !false) {
                    if (var95 <= 0.0 && get2 != null) {
                        if (get2 != null) {
                            cd2.cdList.remove(get2);
                            get2.frames = 0.0;
                            cd2.fastCheck.remove(get2.k);
                        }
                    } else {
                        if (get2 != null) {
                            get2.frames = var95;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(520093696, var95);
                            cd2.fastCheck.set(520093696, cdInst);
                            cd2.cdList.push(cdInst);
                        }
                    }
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
            if (get2 == null || !(var24 < get2.frames) || !false) {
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
        var16.story.incNpcProgress(NpcId.BossRushNPC);
        if (this._level == null) {
            var42 = null;
        } else {
            var42 = this._level.game.user;
        }
        this.progress = cast(var42.story.getNpcProgress(NpcId.BossRushNPC), Int);
    }

    public function talkEnterBossRush(): Void {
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
                var var72: String = GetText.inlineL113(Lang.t, "U31_BOSSRUSH_NPC_TALK_ENTER_1 || Dialog in prison start", null);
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
                        if (get5 == null || !(var99 < get5.frames) || !false) {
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
                var var128: String = GetText.inlineL113(Lang.t, "U31_BOSSRUSH_NPC_TALK_ENTER_2 || Dialog in prison start", null);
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
                        if (get7 == null || !(var155 < get7.frames) || !false) {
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
                var var184: String = GetText.inlineL113(Lang.t, "U31_BOSSRUSH_NPC_TALK_ENTER_3 || Dialog in prison start", null);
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
                        if (get9 == null || !(var211 < get9.frames) || !false) {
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
                var var240: String = GetText.inlineL113(Lang.t, "U31_BOSSRUSH_NPC_TALK_ENTER_4 || Dialog in prison start", null);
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
                        if (get11 == null || !(var267 < get11.frames) || !false) {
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
                var var33: String = GetText.inlineL113(Lang.t, "U31_BOSSRUSH_NPC_TALK_ENTER_5 || Dialog in prison start", null);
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
                        if (get3 == null || !(var47 < get3.frames) || !false) {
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

    public function talkBossRushBegin(): Void {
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
                var var72: String = GetText.inlineL113(Lang.t, "U31_BOSSRUSH_NPC_TALK_BEGIN_1 || Dialog when beginning boss rush", null);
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
                        if (get5 == null || !(var99 < get5.frames) || !false) {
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
                var var128: String = GetText.inlineL113(Lang.t, "U31_BOSSRUSH_NPC_TALK_BEGIN_2 || Dialog when beginning boss rush", null);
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
                        if (get7 == null || !(var155 < get7.frames) || !false) {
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
                var var184: String = GetText.inlineL113(Lang.t, "U31_BOSSRUSH_NPC_TALK_BEGIN_3 || Dialog when beginning boss rush", null);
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
                        if (get9 == null || !(var211 < get9.frames) || !false) {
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
                var var240: String = GetText.inlineL113(Lang.t, "U31_BOSSRUSH_NPC_TALK_BEGIN_4 || Dialog when beginning boss rush", null);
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
                        if (get11 == null || !(var267 < get11.frames) || !false) {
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
                var var33: String = GetText.inlineL113(Lang.t, "U31_BOSSRUSH_NPC_TALK_BEGIN_5 || Dialog when beginning boss rush", null);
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
                        if (get3 == null || !(var47 < get3.frames) || !false) {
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

    public function talkBossRushContinue(): Void {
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
                var var72: String = GetText.inlineL113(Lang.t, "U31_BOSSRUSH_NPC_TALK_CONTINUE_1 || Dialog between bosses", null);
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
                        if (get5 == null || !(var99 < get5.frames) || !false) {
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
                var var128: String = GetText.inlineL113(Lang.t, "U31_BOSSRUSH_NPC_TALK_CONTINUE_2 || Dialog between bosses", null);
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
                        if (get7 == null || !(var155 < get7.frames) || !false) {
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
                var var184: String = GetText.inlineL113(Lang.t, "U31_BOSSRUSH_NPC_TALK_CONTINUE_3 || Dialog between bosses", null);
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
                        if (get9 == null || !(var211 < get9.frames) || !false) {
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
                var var240: String = GetText.inlineL113(Lang.t, "U31_BOSSRUSH_NPC_TALK_CONTINUE_4 || Dialog between bosses", null);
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
                        if (get11 == null || !(var267 < get11.frames) || !false) {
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
                var var33: String = GetText.inlineL113(Lang.t, "U31_BOSSRUSH_NPC_TALK_CONTINUE_5 || Dialog between bosses", null);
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
                        if (get3 == null || !(var47 < get3.frames) || !false) {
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

    public function talkBossRushFinish(): Void {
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
                var var72: String = GetText.inlineL113(Lang.t, "U31_BOSSRUSH_NPC_TALK_FINISH_1 || Dialog after completing boss rush", null);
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
                        if (get5 == null || !(var99 < get5.frames) || !false) {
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
                var var128: String = GetText.inlineL113(Lang.t, "U31_BOSSRUSH_NPC_TALK_FINISH_2 || Dialog after completing boss rush", null);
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
                        if (get7 == null || !(var155 < get7.frames) || !false) {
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
                var var184: String = GetText.inlineL113(Lang.t, "U31_BOSSRUSH_NPC_TALK_FINISH_3 || Dialog after completing boss rush", null);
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
                        if (get9 == null || !(var211 < get9.frames) || !false) {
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
                var var240: String = GetText.inlineL113(Lang.t, "U31_BOSSRUSH_NPC_TALK_FINISH_4 || Dialog after completing boss rush", null);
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
                        if (get11 == null || !(var267 < get11.frames) || !false) {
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
                var var33: String = GetText.inlineL113(Lang.t, "U31_BOSSRUSH_NPC_TALK_FINISH_5 || Dialog after completing boss rush", null);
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
                        if (get3 == null || !(var47 < get3.frames) || !false) {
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

    public function talkBossRushDied(): Void {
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
                var var72: String = GetText.inlineL113(Lang.t, "U31_BOSSRUSH_NPC_TALK_DEATH_1 || Dialog after dying in boss rush", null);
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
                        if (get5 == null || !(var99 < get5.frames) || !false) {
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
                var var128: String = GetText.inlineL113(Lang.t, "U31_BOSSRUSH_NPC_TALK_DEATH_2 || Dialog after dying in boss rush", null);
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
                        if (get7 == null || !(var155 < get7.frames) || !false) {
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
                var var184: String = GetText.inlineL113(Lang.t, "U31_BOSSRUSH_NPC_TALK_DEATH_3 || Dialog after dying in boss rush", null);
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
                        if (get9 == null || !(var211 < get9.frames) || !false) {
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
                var var240: String = GetText.inlineL113(Lang.t, "U31_BOSSRUSH_NPC_TALK_DEATH_4 || Dialog after dying in boss rush", null);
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
                        if (get11 == null || !(var267 < get11.frames) || !false) {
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
                var var33: String = GetText.inlineL113(Lang.t, "U31_BOSSRUSH_NPC_TALK_DEATH_5 || Dialog after dying in boss rush", null);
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
                        if (get3 == null || !(var47 < get3.frames) || !false) {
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

    public override function onGreet(h: en.Hero): Void {
        if (this._level.game.hasCinematic()) {
            return;
        }
        super.onGreet(h);
        if (!pr.Game.ME.isBossRush()) {
            this.talkEnterBossRush();
        } else {
            if (pr.Game.ME.bossRush.currentStage == 0) {
                this.talkBossRushBegin();
            } else {
                if (pr.Game.ME.bossRush.currentStage < 0) {
                    this.talkBossRushDied();
                } else {
                    if (pr.Game.ME.bossRush.currentStage < 3) {
                        this.talkBossRushContinue();
                    } else {
                        this.talkBossRushFinish();
                    }
                }
            }
        }
    }

    public override function fixedUpdate(): Void {
        var var76: Int;
        var var91: Float;
        var var14: Bool;
        var var98: Float;
        var var99: Float;
        var var105: Float;
        var var118: Float;
        var var25: Bool;
        var var24: LevelMap;
        var hCx: Int;
        var hCy: Int;
        var var152: Bool;
        var var158: Int;
        var var166: Int;
        var var175: Int;
        var var188: Int;
        var var189: Int;
        var var35: Int;
        var var36: Int;
        var var37: Int;
        var var191: LevelMap;
        var var28: LevelMap;
        var var43: Bool;
        var var277: LevelMap;
        var var279: Int;
        var var282: Int;
        var var46: Bool;
        var var47: SpotFlags;
        var var287: Int;
        var var293: LevelMap;
        var var41: LevelMap;
        var var50: Bool;
        var var384: LevelMap;
        var var386: Int;
        var var389: Int;
        var var51: Bool;
        var var394: SpotFlags;
        var var398: Int;
        var var403: Bool;
        var var406: Int;
        var var407: Int;
        var var409: Int;
        var var411: Int;
        var var412: Bool;
        var var413: Int;
        var var414: Int;
        var var415: Int;
        var var416: Int;
        var var418: Int;
        var var422: Int;
        var var55: Int;
        var var56: Int;
        var var423: Bool;
        var var58: Int;
        var var426: LevelMap;
        var wid2: Int;
        var var445: Bool;
        var wid3: Int;
        var var459: LevelMap;
        var var64: Bool;
        var var513: LevelMap;
        var var515: Int;
        var wid4: Int;
        var var518: Int;
        var var66: Bool;
        var var523: SpotFlags;
        var var527: Int;
        var var533: Int;
        var var539: Int;
        var var542: LevelMap;
        var wid5: Int;
        var var564: Bool;
        var wid6: Int;
        var var578: LevelMap;
        var var633: Bool;
        var var635: LevelMap;
        var var637: Int;
        var wid7: Int;
        var var640: Int;
        var var643: Bool;
        var var646: SpotFlags;
        var var650: Int;
        var var656: Int;
        var var660: Int;
        var var661: Int;
        var var662: Int;
        var var663: Int;
        var var67: ((Int, Int) -> Bool);
        var var667: Int;
        var var668: Int;
        var var670: Int;
        var var672: Int;
        var var673: Bool;
        var var674: Int;
        var var675: Int;
        var var676: Int;
        var var677: Int;
        var var681: Int;
        var var685: Int;
        var var686: Int;
        var var687: Int;
        var var688: Bool;
        var var691: Int;
        var var695: Int;
        var var701: Int;
        var var705: Int;
        var var712: LevelMap;
        var var715: LevelMap;
        var hCx2: Int;
        var var720: Int;
        var hYr: Float;
        var var740: LevelMap;
        var groundYr: Float;
        var var772: Bool;
        var var752: LevelMap;
        var var754: Int;
        var var755: Int;
        var var783: Bool;
        var var788: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var var807: Bool;
        super.fixedUpdate();
        if (!this._level.game.hasCinematic() && !this.cd.fastCheck.exists(228589568)) {
            var gameHero: en.Hero = this._level.game.hero;
            if (gameHero == null) {
                var76 = this.dir;
            } else {
                var76 = ((gameHero.cx + gameHero.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
            }
            if (var76 != this.dir) {
                var91 = this._level.game.hero.cx - this.cx;
                var14 = (var91 < 0.0 ? -var91 : var91) >= 2.0;
            } else {
                var14 = false;
            }
            this.setHeadFlip(var14);
        }
        var h: en.Hero = this._level.game.hero;
        var gameHero2: en.Hero = this._level.game.hero;
        if (gameHero2 == null) {
            var98 = 99999.0;
        } else {
            if (gameHero2 == null) {
                var99 = 99999.0;
            } else {
                var105 = this.cx + this.xr - (gameHero2.cx + gameHero2.xr);
                var118 = this.cy + this.yr - 0.020833333333333332 * this.hei - (gameHero2.cy + gameHero2.yr - 0.020833333333333332 * gameHero2.hei);
                var99 = var105 * var105 + var118 * var118;
            }
            var98 = Math.sqrt(var99);
        }
        if (var98 <= 10.0) {
            if (!Std.is(h, en.inter.Door) && !Std.is(h, en.active.EtheralDoorSocle)) {
                var25 = false;
            } else {
                if (this._level == null) {
                    var24 = null;
                } else {
                    var24 = this._level.map;
                }
                hCx = h.cx;
                hCy = h.cy;
                var25 = hCx < 0 || hCx >= var24.wid || hCy < 0 || hCy >= var24.hei || var24.collisions[hCx + hCy * var24.wid] & 1 != 0;
            }
            if (var25) {
                var152 = super.sightCheckCase(h.cx - 1, h.cy, false, null) || super.sightCheckCase(h.cx + 1, h.cy, false, null);
            } else {
                var158 = Std.int((this.cx + this.xr) * 24.0 / 24.0);
                var166 = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
                var175 = Std.int((h.cx + h.xr) * 24.0 / 24.0);
                var188 = Std.int(((h.cy + h.yr) * 24.0 - h.hei * 0.5) / 24.0);
                if (null != null) {
                    var189 = var158;
                    var35 = var166;
                    var36 = var175;
                    var37 = var188;
                    if (this._level == null) {
                        var191 = null;
                    } else {
                        var191 = this._level.map;
                    }
                    if (var158 >= 0 && var158 < var191.wid && var166 >= 0 && var166 < var191.hei) {
                        if (var158 < 0 || var158 >= var191.wid || var166 < 0 || var166 >= var191.hei || var191.collisions[var158 + var166 * var191.wid] & 1 != 0 && var191.collisions[var158 + var166 * var191.wid] & 4 == 0) {
                            if (false) {
                                if (this._level == null) {
                                    var28 = null;
                                } else {
                                    var28 = this._level.map;
                                }
                                if (var158 >= 0 && var158 < var28.wid && var166 >= 0 && var166 < var28.hei) {
                                    if (var28.collisions[var158 + var166 * var28.wid] & 8 != 0) {
                                        if (var158 < 0 || var158 >= var28.wid || var166 + 1 < 0 || var166 + 1 >= var28.hei || var28.collisions[var158 + (var166 + 1) * var28.wid] & 1 != 0) {
                                            var43 = var158 >= 0 && var158 < var28.wid && var166 - 1 >= 0 && var166 - 1 < var28.hei && var28.collisions[var158 + (var166 - 1) * var28.wid] & 512 != 0;
                                        } else {
                                            var43 = true;
                                        }
                                    } else {
                                        var43 = false;
                                    }
                                } else {
                                    var43 = false;
                                }
                            } else {
                                var43 = false;
                            }
                        } else {
                            var43 = true;
                        }
                    } else {
                        if (false) {
                            if (this._level == null) {
                                var28 = null;
                            } else {
                                var28 = this._level.map;
                            }
                            if (var158 >= 0 && var158 < var28.wid && var166 >= 0 && var166 < var28.hei) {
                                if (var28.collisions[var158 + var166 * var28.wid] & 8 != 0) {
                                    if (var158 < 0 || var158 >= var28.wid || var166 + 1 < 0 || var166 + 1 >= var28.hei || var28.collisions[var158 + (var166 + 1) * var28.wid] & 1 != 0) {
                                        var43 = var158 >= 0 && var158 < var28.wid && var166 - 1 >= 0 && var166 - 1 < var28.hei && var28.collisions[var158 + (var166 - 1) * var28.wid] & 512 != 0;
                                    } else {
                                        var43 = true;
                                    }
                                } else {
                                    var43 = false;
                                }
                            } else {
                                var43 = false;
                            }
                        } else {
                            var43 = false;
                        }
                    }
                    if (!var43) {
                        if (this._level == null) {
                            var277 = null;
                        } else {
                            var277 = this._level.map;
                        }
                        var279 = cast(null, Int);
                        var282 = var158 + var166 * var277.wid;
                        if (var282 >= var277.fastSpots.length) {
                            var46 = false;
                        } else {
                            var47 = var277.fastSpots[var282];
                            if (var47 != null) {
                                if (var279 > 31) {
                                    var287 = var47.high;
                                } else {
                                    var287 = var47.low;
                                }
                                var46 = var287 & 1 << var279 != 0;
                            } else {
                                var46 = false;
                            }
                        }
                    } else {
                        var46 = true;
                    }
                    if (var46) {
                        if (this._level == null) {
                            var293 = null;
                        } else {
                            var293 = this._level.map;
                        }
                        if (var175 >= 0 && var175 < var293.wid && var188 >= 0 && var188 < var293.hei) {
                            if (var175 < 0 || var175 >= var293.wid || var188 < 0 || var188 >= var293.hei || var293.collisions[var175 + var188 * var293.wid] & 1 != 0 && var293.collisions[var175 + var188 * var293.wid] & 4 == 0) {
                                if (false) {
                                    if (this._level == null) {
                                        var41 = null;
                                    } else {
                                        var41 = this._level.map;
                                    }
                                    if (var175 >= 0 && var175 < var41.wid && var188 >= 0 && var188 < var41.hei) {
                                        if (var41.collisions[var175 + var188 * var41.wid] & 8 != 0) {
                                            if (var175 < 0 || var175 >= var41.wid || var188 + 1 < 0 || var188 + 1 >= var41.hei || var41.collisions[var175 + (var188 + 1) * var41.wid] & 1 != 0) {
                                                var50 = var175 >= 0 && var175 < var41.wid && var188 - 1 >= 0 && var188 - 1 < var41.hei && var41.collisions[var175 + (var188 - 1) * var41.wid] & 512 != 0;
                                            } else {
                                                var50 = true;
                                            }
                                        } else {
                                            var50 = false;
                                        }
                                    } else {
                                        var50 = false;
                                    }
                                } else {
                                    var50 = false;
                                }
                            } else {
                                var50 = true;
                            }
                        } else {
                            if (false) {
                                if (this._level == null) {
                                    var41 = null;
                                } else {
                                    var41 = this._level.map;
                                }
                                if (var175 >= 0 && var175 < var41.wid && var188 >= 0 && var188 < var41.hei) {
                                    if (var41.collisions[var175 + var188 * var41.wid] & 8 != 0) {
                                        if (var175 < 0 || var175 >= var41.wid || var188 + 1 < 0 || var188 + 1 >= var41.hei || var41.collisions[var175 + (var188 + 1) * var41.wid] & 1 != 0) {
                                            var50 = var175 >= 0 && var175 < var41.wid && var188 - 1 >= 0 && var188 - 1 < var41.hei && var41.collisions[var175 + (var188 - 1) * var41.wid] & 512 != 0;
                                        } else {
                                            var50 = true;
                                        }
                                    } else {
                                        var50 = false;
                                    }
                                } else {
                                    var50 = false;
                                }
                            } else {
                                var50 = false;
                            }
                        }
                        if (!var50) {
                            if (this._level == null) {
                                var384 = null;
                            } else {
                                var384 = this._level.map;
                            }
                            var386 = cast(null, Int);
                            var389 = var175 + var188 * var384.wid;
                            if (var389 >= var384.fastSpots.length) {
                                var51 = false;
                            } else {
                                var394 = var384.fastSpots[var389];
                                if (var394 != null) {
                                    if (var386 > 31) {
                                        var398 = var394.high;
                                    } else {
                                        var398 = var394.low;
                                    }
                                    var51 = var398 & 1 << var386 != 0;
                                } else {
                                    var51 = false;
                                }
                            }
                        } else {
                            var51 = true;
                        }
                        var403 = !var51;
                    } else {
                        var403 = true;
                    }
                    if (var403) {
                        var152 = false;
                    } else {
                        var406 = var188 - var166;
                        var407 = var175 - var158;
                        var409 = (var406 < 0 ? -var406 : var406);
                        var411 = (var407 < 0 ? -var407 : var407);
                        var412 = var409 > var411;
                        if (var409 > var411) {
                            var189 = var166;
                            var35 = var158;
                            var36 = var188;
                            var37 = var175;
                        }
                        if (var36 < var189) {
                            var413 = var189;
                            var189 = var36;
                            var36 = var413;
                            var414 = var35;
                            var35 = var37;
                            var37 = var414;
                        }
                        var415 = var36 - var189;
                        var416 = var37 - var35;
                        var418 = Math.floor((var37 - var35 < 0 ? -var416 : var416));
                        var422 = Math.floor(var415 / 2.0);
                        var55 = var35;
                        var56 = (var35 < var37 ? 1 : -1);
                        var423 = true;
                        if (var412) {
                            var58 = var36 + 1;
                            for (var424 in var189...var58) {
                                if (this._level == null) {
                                    var426 = null;
                                } else {
                                    var426 = this._level.map;
                                }
                                if (var55 >= 0 && var55 < var426.wid && var424 >= 0 && var424 < var426.hei) {
                                    if (var55 >= 0 && var55 < var426.wid && var424 >= 0 && var424 < var426.hei) {
                                        wid2 = var426.wid;
                                        var445 = var426.collisions[var55 + var424 * var426.wid] & 1 != 0;
                                    } else {
                                        var445 = true;
                                    }
                                    if (var445) {
                                        wid3 = var426.wid;
                                        if (var426.collisions[var55 + var424 * var426.wid] & 4 == 0) {
                                            if (false) {
                                                if (this._level == null) {
                                                    var459 = null;
                                                } else {
                                                    var459 = this._level.map;
                                                }
                                                if (var55 >= 0 && var55 < var459.wid && var424 >= 0 && var424 < var459.hei) {
                                                    if (var459.collisions[var55 + var424 * var459.wid] & 8 != 0) {
                                                        if (var55 < 0 || var55 >= var459.wid || var424 + 1 < 0 || var424 + 1 >= var459.hei || var459.collisions[var55 + (var424 + 1) * var459.wid] & 1 != 0) {
                                                            var64 = var55 >= 0 && var55 < var459.wid && var424 - 1 >= 0 && var424 - 1 < var459.hei && var459.collisions[var55 + (var424 - 1) * var459.wid] & 512 != 0;
                                                        } else {
                                                            var64 = true;
                                                        }
                                                    } else {
                                                        var64 = false;
                                                    }
                                                } else {
                                                    var64 = false;
                                                }
                                            } else {
                                                var64 = false;
                                            }
                                        } else {
                                            var64 = true;
                                        }
                                    } else {
                                        var64 = true;
                                    }
                                } else {
                                    if (false) {
                                        if (this._level == null) {
                                            var459 = null;
                                        } else {
                                            var459 = this._level.map;
                                        }
                                        if (var55 >= 0 && var55 < var459.wid && var424 >= 0 && var424 < var459.hei) {
                                            if (var459.collisions[var55 + var424 * var459.wid] & 8 != 0) {
                                                if (var55 < 0 || var55 >= var459.wid || var424 + 1 < 0 || var424 + 1 >= var459.hei || var459.collisions[var55 + (var424 + 1) * var459.wid] & 1 != 0) {
                                                    var64 = var55 >= 0 && var55 < var459.wid && var424 - 1 >= 0 && var424 - 1 < var459.hei && var459.collisions[var55 + (var424 - 1) * var459.wid] & 512 != 0;
                                                } else {
                                                    var64 = true;
                                                }
                                            } else {
                                                var64 = false;
                                            }
                                        } else {
                                            var64 = false;
                                        }
                                    } else {
                                        var64 = false;
                                    }
                                }
                                if (!var64) {
                                    if (this._level == null) {
                                        var513 = null;
                                    } else {
                                        var513 = this._level.map;
                                    }
                                    var515 = cast(null, Int);
                                    wid4 = var513.wid;
                                    var518 = var55 + var424 * var513.wid;
                                    if (var518 >= var513.fastSpots.length) {
                                        var66 = false;
                                    } else {
                                        var523 = var513.fastSpots[var518];
                                        if (var523 != null) {
                                            if (var515 > 31) {
                                                var527 = var523.high;
                                            } else {
                                                var527 = var523.low;
                                            }
                                            var66 = var527 & 1 << var515 != 0;
                                        } else {
                                            var66 = false;
                                        }
                                    }
                                } else {
                                    var66 = true;
                                }
                                if (!var66) {
                                    var423 = false;
                                    break;
                                }
                                var533 = var422 - var418;
                                var422 = var533;
                                if (var533 < 0) {
                                    var55 += var56;
                                    var422 += var415;
                                }
                            }
                        } else {
                            var539 = var36 + 1;
                            for (var540 in var189...var539) {
                                if (this._level == null) {
                                    var542 = null;
                                } else {
                                    var542 = this._level.map;
                                }
                                if (var540 >= 0 && var540 < var542.wid && var55 >= 0 && var55 < var542.hei) {
                                    if (var540 >= 0 && var540 < var542.wid && var55 >= 0 && var55 < var542.hei) {
                                        wid5 = var542.wid;
                                        var564 = var542.collisions[var540 + var55 * var542.wid] & 1 != 0;
                                    } else {
                                        var564 = true;
                                    }
                                    if (var564) {
                                        wid6 = var542.wid;
                                        if (var542.collisions[var540 + var55 * var542.wid] & 4 == 0) {
                                            if (false) {
                                                if (this._level == null) {
                                                    var578 = null;
                                                } else {
                                                    var578 = this._level.map;
                                                }
                                                if (var540 >= 0 && var540 < var578.wid && var55 >= 0 && var55 < var578.hei) {
                                                    if (var578.collisions[var540 + var55 * var578.wid] & 8 != 0) {
                                                        if (var540 < 0 || var540 >= var578.wid || var55 + 1 < 0 || var55 + 1 >= var578.hei || var578.collisions[var540 + (var55 + 1) * var578.wid] & 1 != 0) {
                                                            var633 = var540 >= 0 && var540 < var578.wid && var55 - 1 >= 0 && var55 - 1 < var578.hei && var578.collisions[var540 + (var55 - 1) * var578.wid] & 512 != 0;
                                                        } else {
                                                            var633 = true;
                                                        }
                                                    } else {
                                                        var633 = false;
                                                    }
                                                } else {
                                                    var633 = false;
                                                }
                                            } else {
                                                var633 = false;
                                            }
                                        } else {
                                            var633 = true;
                                        }
                                    } else {
                                        var633 = true;
                                    }
                                } else {
                                    if (false) {
                                        if (this._level == null) {
                                            var578 = null;
                                        } else {
                                            var578 = this._level.map;
                                        }
                                        if (var540 >= 0 && var540 < var578.wid && var55 >= 0 && var55 < var578.hei) {
                                            if (var578.collisions[var540 + var55 * var578.wid] & 8 != 0) {
                                                if (var540 < 0 || var540 >= var578.wid || var55 + 1 < 0 || var55 + 1 >= var578.hei || var578.collisions[var540 + (var55 + 1) * var578.wid] & 1 != 0) {
                                                    var633 = var540 >= 0 && var540 < var578.wid && var55 - 1 >= 0 && var55 - 1 < var578.hei && var578.collisions[var540 + (var55 - 1) * var578.wid] & 512 != 0;
                                                } else {
                                                    var633 = true;
                                                }
                                            } else {
                                                var633 = false;
                                            }
                                        } else {
                                            var633 = false;
                                        }
                                    } else {
                                        var633 = false;
                                    }
                                }
                                if (!var633) {
                                    if (this._level == null) {
                                        var635 = null;
                                    } else {
                                        var635 = this._level.map;
                                    }
                                    var637 = cast(null, Int);
                                    wid7 = var635.wid;
                                    var640 = var540 + var55 * var635.wid;
                                    if (var640 >= var635.fastSpots.length) {
                                        var643 = false;
                                    } else {
                                        var646 = var635.fastSpots[var640];
                                        if (var646 != null) {
                                            if (var637 > 31) {
                                                var650 = var646.high;
                                            } else {
                                                var650 = var646.low;
                                            }
                                            var643 = var650 & 1 << var637 != 0;
                                        } else {
                                            var643 = false;
                                        }
                                    }
                                } else {
                                    var643 = true;
                                }
                                if (!var643) {
                                    var423 = false;
                                    break;
                                }
                                var656 = var422 - var418;
                                var422 = var656;
                                if (var656 < 0) {
                                    var55 += var56;
                                    var422 += var415;
                                }
                            }
                        }
                        var152 = var423;
                    }
                } else {
                    var660 = var158;
                    var661 = var166;
                    var662 = var175;
                    var663 = var188;
                    if (false) {
                        var67 = this.isPositionEmptyWithoutOneWay;
                    } else {
                        var67 = this.isPositionEmpty;
                    }
                    if (var67(var158, var166) && var67(var175, var188)) {
                        var667 = var188 - var166;
                        var668 = var175 - var158;
                        var670 = (var667 < 0 ? -var667 : var667);
                        var672 = (var668 < 0 ? -var668 : var668);
                        var673 = var670 > var672;
                        if (var670 > var672) {
                            var660 = var166;
                            var661 = var158;
                            var662 = var188;
                            var663 = var175;
                        }
                        if (var662 < var660) {
                            var674 = var660;
                            var660 = var662;
                            var662 = var674;
                            var675 = var661;
                            var661 = var663;
                            var663 = var675;
                        }
                        var676 = var662 - var660;
                        var677 = var663 - var661;
                        var681 = Math.floor((var663 - var661 < 0 ? -var677 : var677));
                        var685 = Math.floor(var676 / 2.0);
                        var686 = var661;
                        var687 = (var661 < var663 ? 1 : -1);
                        var688 = true;
                        if (var673) {
                            var691 = var662 + 1;
                            for (var692 in var660...var691) {
                                if (!var67(var686, var692)) {
                                    var688 = false;
                                    break;
                                }
                                var695 = var685 - var681;
                                var685 = var695;
                                if (var695 < 0) {
                                    var686 += var687;
                                    var685 += var676;
                                }
                            }
                        } else {
                            var701 = var662 + 1;
                            for (var702 in var660...var701) {
                                if (!var67(var702, var686)) {
                                    var688 = false;
                                    break;
                                }
                                var705 = var685 - var681;
                                var685 = var705;
                                if (var705 < 0) {
                                    var686 += var687;
                                    var685 += var676;
                                }
                            }
                        }
                        var152 = var688;
                    } else {
                        var152 = false;
                    }
                }
            }
        } else {
            var152 = false;
        }
        if (var152) {
            if (h._level != null) {
                if (h._level == null) {
                    var712 = null;
                } else {
                    var712 = h._level.map;
                }
                if (var712 != null) {
                    if (h._level == null) {
                        var715 = null;
                    } else {
                        var715 = h._level.map;
                    }
                    hCx2 = h.cx;
                    var720 = h.cy + 1;
                    if (hCx2 < 0 || hCx2 >= var715.wid || var720 < 0 || var720 >= var715.hei || var715.collisions[hCx2 + var720 * var715.wid] & 1 != 0) {
                        hYr = h.yr;
                        if (h._level == null) {
                            var740 = null;
                        } else {
                            var740 = h._level.map;
                        }
                        groundYr = var740.getGroundYr(h.cx, h.cy, h.xr, h.yr);
                        if (hYr >= groundYr && h.dy == 0.0) {
                            var772 = true;
                        } else {
                            if (!h.ignoreSlopes && Math.abs(h.dy) < 0.1) {
                                if (h._level == null) {
                                    var752 = null;
                                } else {
                                    var752 = h._level.map;
                                }
                                var754 = h.cx;
                                var755 = h.cy;
                                var772 = var754 >= 0 && var754 < var752.wid && var755 >= 0 && var755 < var752.hei && var752.collisions[var754 + var755 * var752.wid] & 512 != 0;
                            } else {
                                var772 = false;
                            }
                        }
                    } else {
                        if (!h.ignoreSlopes && Math.abs(h.dy) < 0.1) {
                            if (h._level == null) {
                                var752 = null;
                            } else {
                                var752 = h._level.map;
                            }
                            var754 = h.cx;
                            var755 = h.cy;
                            var772 = var754 >= 0 && var754 < var752.wid && var755 >= 0 && var755 < var752.hei && var752.collisions[var754 + var755 * var752.wid] & 512 != 0;
                        } else {
                            var772 = false;
                        }
                    }
                } else {
                    var772 = false;
                }
            } else {
                var772 = false;
            }
        } else {
            var772 = false;
        }
        if (var772 && !this._level.game.hasCinematic()) {
            var cd2: tool.Cooldown = this.cd;
            var var779: Float = 99999.0 * this.cd.baseFps;
            if (cd2.fastCheck.exists(1015021568)) {
                var783 = true;
            } else {
                var788 = Math.ffloor(var779 * 1000.0) / 1000.0;
                get2 = cd2.fastCheck.get(1015021568);
                if (get2 == null || !(var788 < get2.frames) || !false) {
                    if (var788 <= 0.0 && get2 != null) {
                        if (get2 != null) {
                            cd2.cdList.remove(get2);
                            get2.frames = 0.0;
                            cd2.fastCheck.remove(get2.k);
                        }
                    } else {
                        if (get2 != null) {
                            get2.frames = var788;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(1015021568, var788);
                            cd2.fastCheck.set(1015021568, cdInst);
                            cd2.cdList.push(cdInst);
                        }
                    }
                }
                var783 = false;
            }
            var807 = !var783;
        } else {
            var807 = false;
        }
        if (var807) {
            this.checkForCine(h);
        }
    }

    public override function getCLID(): Int {
        return en.inter.npc.BossRushNPC.__clid;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.headFlip = false;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.npc.BossRushNPC.__eclids;
    }

    public static function __anon_25394(): Void {
    }
}
