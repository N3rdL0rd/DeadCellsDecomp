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
import libs.misc.Tweenie.TType;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;

class AlucardNpc extends en.inter.Npc {
    @:generated public static var __eclids: Array<Int> = [60421, 151, 47977, 38538];

    public var headFlip: Bool = false;
    public var rseed: Rand;
    @:s public var coffin: en.AlucardCoffin;
    @:s public var richterTrigger: Bool = false;

    public function new(lvl: pr.Level, r: Room) {
        super(lvl, NpcId.AlucardNpc);
        var n: Null<Int> = (lvl.map.id == "RichterCastle" ? 1 : -1);
        super.autoPlace(r, "alucardnpc", n);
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
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/Alucard_text_001.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/Alucard_text_002.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/Alucard_text_003.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/Alucard_text_004.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/Alucard_text_005.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/Alucard_text_006.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/Alucard_text_007.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/Alucard_text_008.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/Alucard_text_009.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/Alucard_text_010.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/Alucard_text_011.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/Alucard_text_012.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/Alucard_text_013.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/Alucard_text_014.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/Alucard_text_015.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.shuffle();
    }

    public override function init(): Void {
        var user: User = (this._level == null ? null : this._level.game.user);
        this.progress = cast(user.story.getNpcProgress(NpcId.AlucardNpc), Int);
        super.init();
        this.rseed = new Rand(this._level.game.data.gameSeed);
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.initSprite(Assets.lib.get("atlas/alucard.atlas"), "alucardIdle", 0.5, cast 1, Const.DP_ROOM_MAIN, null, null, null);
        if (this._level.map.id != "RichterCastle") {
            if (this.progress == 0) {
                super.setDepth(Const.DP_ROOM_MAIN_BACK);
                this.spr.get_anim().play("alucardSleep", null, null).loop(null);
                this.hei = 84.0;
                super.setPosPixel((this.cx + this.xr) * 24.0 - 4.0, (this.cy + this.yr) * 24.0);
                if (this.coffin == null) {
                    var alucardCoffin: en.AlucardCoffin;
                    alucardCoffin = new en.AlucardCoffin(this._level, this.cx, this.cy + 1);
                    alucardCoffin.init();
                    this.coffin = alucardCoffin;
                    this.coffin.setPosPixel((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 + 24.0);
                }
            } else {
                if (this.progress == 1 && this._level.map.id == "DeathArena") {
                    var loop: AnimManager;
                    loop = this.spr.get_anim().play("alucardBatFly", null, null).loop(null);
                    if (!loop.destroyed && loop.stack.length > 0) {
                        loop.stack[loop.stack.length - 1].speed = 0.3;
                    }
                    var spr2: HSprite;
                    spr2 = this.spr;
                    spr2.x += 720.0;
                    var spr3: HSprite;
                    spr3 = this.spr;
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
    });
        this.spr.get_anim().registerStateAnim("alucardIdleTalk", 2, 1.0, () -> this.cd.fastCheck.exists(228589568));
        this.spr.get_anim().registerStateAnim("alucardIdleFlip", 1, 1.0, () -> this.headFlip);
        this.spr.get_anim().registerStateAnim("alucardIdle", 0, 1.0, null);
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
        var rseed: Rand = this.rseed;
        var seed: Float = (rseed.seed * 16807.0) % 2147483647.0;
        rseed.seed = seed;
        var randVal: Int = ((Std.int(seed) & 1073741823) : Int) % 5;
        switch (randVal) {
            case 0:
                var inlineL113: String = GetText.inlineL113(Lang.t, "DLCP_MET_ALUCARD_NPC_TALK_1 || After First encounter in purple biome 1", null);
                if (this.life > 0 && !this.destroyed) {
                    super.say(inlineL113, null, null, null);
                    if (this.lastSay != null) {
                        var cd4: tool.Cooldown;
                        cd4 = this.cd;
                        var cd5: tool.Cooldown;
                        cd5 = this.cd;
                        var get4: tool.Cooldown.ToolCdInst;
                        get4 = this.cd.fastCheck.get(226492416);
                        var frames: Float = (get4 == null ? 0.0 : get4.frames);
                        cd4._setF(226492416, frames / this.cd.baseFps * 0.7 * cd5.baseFps, false);
                        this.lastSay.hideBg();
                        this.lastSay.tf.set_textColor(16777215);
                    }
                }
            case 1:
                var inlineL113_2: String = GetText.inlineL113(Lang.t, "DLCP_MET_ALUCARD_NPC_TALK_2 || After First encounter in purple biome 1", null);
                if (this.life > 0 && !this.destroyed) {
                    super.say(inlineL113_2, null, null, null);
                    if (this.lastSay != null) {
                        var cd6: tool.Cooldown;
                        cd6 = this.cd;
                        var cd7: tool.Cooldown;
                        cd7 = this.cd;
                        var get6: tool.Cooldown.ToolCdInst;
                        get6 = this.cd.fastCheck.get(226492416);
                        var frames2: Float = (get6 == null ? 0.0 : get6.frames);
                        cd6._setF(226492416, frames2 / this.cd.baseFps * 0.7 * cd7.baseFps, false);
                        this.lastSay.hideBg();
                        this.lastSay.tf.set_textColor(16777215);
                    }
                }
            case 2:
                var inlineL113_3: String = GetText.inlineL113(Lang.t, "DLCP_MET_ALUCARD_NPC_TALK_3 || After First encounter in purple biome 1", null);
                if (this.life > 0 && !this.destroyed) {
                    super.say(inlineL113_3, null, null, null);
                    if (this.lastSay != null) {
                        var cd8: tool.Cooldown;
                        cd8 = this.cd;
                        var cd9: tool.Cooldown;
                        cd9 = this.cd;
                        var get8: tool.Cooldown.ToolCdInst;
                        get8 = this.cd.fastCheck.get(226492416);
                        var frames3: Float = (get8 == null ? 0.0 : get8.frames);
                        cd8._setF(226492416, frames3 / this.cd.baseFps * 0.7 * cd9.baseFps, false);
                        this.lastSay.hideBg();
                        this.lastSay.tf.set_textColor(16777215);
                    }
                }
            case 3:
                var inlineL113_4: String = GetText.inlineL113(Lang.t, "DLCP_MET_ALUCARD_NPC_TALK_4 || After First encounter in purple biome 1", null);
                if (this.life > 0 && !this.destroyed) {
                    super.say(inlineL113_4, null, null, null);
                    if (this.lastSay != null) {
                        var cd10: tool.Cooldown;
                        cd10 = this.cd;
                        var cd11: tool.Cooldown;
                        cd11 = this.cd;
                        var get10: tool.Cooldown.ToolCdInst;
                        get10 = this.cd.fastCheck.get(226492416);
                        var frames4: Float = (get10 == null ? 0.0 : get10.frames);
                        cd10._setF(226492416, frames4 / this.cd.baseFps * 0.7 * cd11.baseFps, false);
                        this.lastSay.hideBg();
                        this.lastSay.tf.set_textColor(16777215);
                    }
                }
            default:
                var inlineL113_5: String = GetText.inlineL113(Lang.t, "DLCP_MET_ALUCARD_NPC_TALK_5 || After First encounter in purple biome 1", null);
                if (this.life > 0 && !this.destroyed) {
                    super.say(inlineL113_5, null, null, null);
                    if (this.lastSay != null) {
                        var cd2: tool.Cooldown;
                        cd2 = this.cd;
                        var cd3: tool.Cooldown;
                        cd3 = this.cd;
                        var get2: tool.Cooldown.ToolCdInst;
                        get2 = this.cd.fastCheck.get(226492416);
                        var frames5: Float = (get2 == null ? 0.0 : get2.frames);
                        cd2._setF(226492416, frames5 / this.cd.baseFps * 0.7 * cd3.baseFps, false);
                        this.lastSay.hideBg();
                        this.lastSay.tf.set_textColor(16777215);
                    }
                }
        }
    }

    public function talkAfterDeath(): Void {
        var rseed: Rand = this.rseed;
        var seed: Float = (rseed.seed * 16807.0) % 2147483647.0;
        rseed.seed = seed;
        var randVal: Int = ((Std.int(seed) & 1073741823) : Int) % 4;
        switch (randVal) {
            case 0:
                var inlineL113: String = GetText.inlineL113(Lang.t, "DLCP_DEATH_ALUCARD_NPC_TALK_1 || After encounter in death arena", null);
                if (this.life > 0 && !this.destroyed) {
                    super.say(inlineL113, null, null, null);
                    if (this.lastSay != null) {
                        var cd4: tool.Cooldown;
                        cd4 = this.cd;
                        var cd5: tool.Cooldown;
                        cd5 = this.cd;
                        var get4: tool.Cooldown.ToolCdInst;
                        get4 = this.cd.fastCheck.get(226492416);
                        var frames: Float = (get4 == null ? 0.0 : get4.frames);
                        cd4._setF(226492416, frames / this.cd.baseFps * 0.7 * cd5.baseFps, false);
                        this.lastSay.hideBg();
                        this.lastSay.tf.set_textColor(16777215);
                    }
                }
            case 1:
                var inlineL113_2: String = GetText.inlineL113(Lang.t, "DLCP_DEATH_ALUCARD_NPC_TALK_2 || After encounter in death arena", null);
                if (this.life > 0 && !this.destroyed) {
                    super.say(inlineL113_2, null, null, null);
                    if (this.lastSay != null) {
                        var cd6: tool.Cooldown;
                        cd6 = this.cd;
                        var cd7: tool.Cooldown;
                        cd7 = this.cd;
                        var get6: tool.Cooldown.ToolCdInst;
                        get6 = this.cd.fastCheck.get(226492416);
                        var frames2: Float = (get6 == null ? 0.0 : get6.frames);
                        cd6._setF(226492416, frames2 / this.cd.baseFps * 0.7 * cd7.baseFps, false);
                        this.lastSay.hideBg();
                        this.lastSay.tf.set_textColor(16777215);
                    }
                }
            case 2:
                var inlineL113_3: String = GetText.inlineL113(Lang.t, "DLCP_DEATH_ALUCARD_NPC_TALK_3 || After encounter in death arena", null);
                if (this.life > 0 && !this.destroyed) {
                    super.say(inlineL113_3, null, null, null);
                    if (this.lastSay != null) {
                        var cd8: tool.Cooldown;
                        cd8 = this.cd;
                        var cd9: tool.Cooldown;
                        cd9 = this.cd;
                        var get8: tool.Cooldown.ToolCdInst;
                        get8 = this.cd.fastCheck.get(226492416);
                        var frames3: Float = (get8 == null ? 0.0 : get8.frames);
                        cd8._setF(226492416, frames3 / this.cd.baseFps * 0.7 * cd9.baseFps, false);
                        this.lastSay.hideBg();
                        this.lastSay.tf.set_textColor(16777215);
                    }
                }
            default:
                var inlineL113_4: String = GetText.inlineL113(Lang.t, "DLCP_DEATH_ALUCARD_NPC_TALK_4 || After encounter in death arena", null);
                if (this.life > 0 && !this.destroyed) {
                    super.say(inlineL113_4, null, null, null);
                    if (this.lastSay != null) {
                        var cd2: tool.Cooldown;
                        cd2 = this.cd;
                        var cd3: tool.Cooldown;
                        cd3 = this.cd;
                        var get2: tool.Cooldown.ToolCdInst;
                        get2 = this.cd.fastCheck.get(226492416);
                        var frames4: Float = (get2 == null ? 0.0 : get2.frames);
                        cd2._setF(226492416, frames4 / this.cd.baseFps * 0.7 * cd3.baseFps, false);
                        this.lastSay.hideBg();
                        this.lastSay.tf.set_textColor(16777215);
                    }
                }
        }
    }

    public function talkAfterPrisonCine(): Void {
        var rseed: Rand = this.rseed;
        var seed: Float = (rseed.seed * 16807.0) % 2147483647.0;
        rseed.seed = seed;
        var randVal: Int = ((Std.int(seed) & 1073741823) : Int) % 4;
        switch (randVal) {
            case 0:
                var inlineL113: String = GetText.inlineL113(Lang.t, "DLCP_PRISON_ALUCARD_NPC_TALK_1 || After encounter in prison", null);
                if (this.life > 0 && !this.destroyed) {
                    super.say(inlineL113, null, null, null);
                    if (this.lastSay != null) {
                        var cd4: tool.Cooldown;
                        cd4 = this.cd;
                        var cd5: tool.Cooldown;
                        cd5 = this.cd;
                        var get4: tool.Cooldown.ToolCdInst;
                        get4 = this.cd.fastCheck.get(226492416);
                        var frames: Float = (get4 == null ? 0.0 : get4.frames);
                        cd4._setF(226492416, frames / this.cd.baseFps * 0.7 * cd5.baseFps, false);
                        this.lastSay.hideBg();
                        this.lastSay.tf.set_textColor(16777215);
                    }
                }
            case 1:
                var inlineL113_2: String = GetText.inlineL113(Lang.t, "DLCP_PRISON_ALUCARD_NPC_TALK_2 || After encounter in prison", null);
                if (this.life > 0 && !this.destroyed) {
                    super.say(inlineL113_2, null, null, null);
                    if (this.lastSay != null) {
                        var cd6: tool.Cooldown;
                        cd6 = this.cd;
                        var cd7: tool.Cooldown;
                        cd7 = this.cd;
                        var get6: tool.Cooldown.ToolCdInst;
                        get6 = this.cd.fastCheck.get(226492416);
                        var frames2: Float = (get6 == null ? 0.0 : get6.frames);
                        cd6._setF(226492416, frames2 / this.cd.baseFps * 0.7 * cd7.baseFps, false);
                        this.lastSay.hideBg();
                        this.lastSay.tf.set_textColor(16777215);
                    }
                }
            case 2:
                var inlineL113_3: String = GetText.inlineL113(Lang.t, "DLCP_PRISON_ALUCARD_NPC_TALK_3 || After encounter in prison", null);
                if (this.life > 0 && !this.destroyed) {
                    super.say(inlineL113_3, null, null, null);
                    if (this.lastSay != null) {
                        var cd8: tool.Cooldown;
                        cd8 = this.cd;
                        var cd9: tool.Cooldown;
                        cd9 = this.cd;
                        var get8: tool.Cooldown.ToolCdInst;
                        get8 = this.cd.fastCheck.get(226492416);
                        var frames3: Float = (get8 == null ? 0.0 : get8.frames);
                        cd8._setF(226492416, frames3 / this.cd.baseFps * 0.7 * cd9.baseFps, false);
                        this.lastSay.hideBg();
                        this.lastSay.tf.set_textColor(16777215);
                    }
                }
            default:
                var inlineL113_4: String = GetText.inlineL113(Lang.t, "DLCP_PRISON_ALUCARD_NPC_TALK_4 || After encounter in prison", null);
                if (this.life > 0 && !this.destroyed) {
                    super.say(inlineL113_4, null, null, null);
                    if (this.lastSay != null) {
                        var cd2: tool.Cooldown;
                        cd2 = this.cd;
                        var cd3: tool.Cooldown;
                        cd3 = this.cd;
                        var get2: tool.Cooldown.ToolCdInst;
                        get2 = this.cd.fastCheck.get(226492416);
                        var frames4: Float = (get2 == null ? 0.0 : get2.frames);
                        cd2._setF(226492416, frames4 / this.cd.baseFps * 0.7 * cd3.baseFps, false);
                        this.lastSay.hideBg();
                        this.lastSay.tf.set_textColor(16777215);
                    }
                }
        }
    }

    public function talkAfterClockInPrisonCine(): Void {
        var rseed: Rand = this.rseed;
        var seed: Float = (rseed.seed * 16807.0) % 2147483647.0;
        rseed.seed = seed;
        var randVal: Int = ((Std.int(seed) & 1073741823) : Int) % 4;
        switch (randVal) {
            case 0:
                var inlineL113: String = GetText.inlineL113(Lang.t, "DLCP_PRISON_AFTER_CLOCK_ALUCARD_NPC_TALK_1 || After encounter in clock in prison", null);
                if (this.life > 0 && !this.destroyed) {
                    super.say(inlineL113, null, null, null);
                    if (this.lastSay != null) {
                        var cd4: tool.Cooldown;
                        cd4 = this.cd;
                        var cd5: tool.Cooldown;
                        cd5 = this.cd;
                        var get4: tool.Cooldown.ToolCdInst;
                        get4 = this.cd.fastCheck.get(226492416);
                        var frames: Float = (get4 == null ? 0.0 : get4.frames);
                        cd4._setF(226492416, frames / this.cd.baseFps * 0.7 * cd5.baseFps, false);
                        this.lastSay.hideBg();
                        this.lastSay.tf.set_textColor(16777215);
                    }
                }
            case 1:
                var inlineL113_2: String = GetText.inlineL113(Lang.t, "DLCP_PRISON_AFTER_CLOCK_ALUCARD_NPC_TALK_2 || After encounter in clock in prison", null);
                if (this.life > 0 && !this.destroyed) {
                    super.say(inlineL113_2, null, null, null);
                    if (this.lastSay != null) {
                        var cd6: tool.Cooldown;
                        cd6 = this.cd;
                        var cd7: tool.Cooldown;
                        cd7 = this.cd;
                        var get6: tool.Cooldown.ToolCdInst;
                        get6 = this.cd.fastCheck.get(226492416);
                        var frames2: Float = (get6 == null ? 0.0 : get6.frames);
                        cd6._setF(226492416, frames2 / this.cd.baseFps * 0.7 * cd7.baseFps, false);
                        this.lastSay.hideBg();
                        this.lastSay.tf.set_textColor(16777215);
                    }
                }
            case 2:
                var inlineL113_3: String = GetText.inlineL113(Lang.t, "DLCP_PRISON_AFTER_CLOCK_ALUCARD_NPC_TALK_3 || After encounter in clock in prison", null);
                if (this.life > 0 && !this.destroyed) {
                    super.say(inlineL113_3, null, null, null);
                    if (this.lastSay != null) {
                        var cd8: tool.Cooldown;
                        cd8 = this.cd;
                        var cd9: tool.Cooldown;
                        cd9 = this.cd;
                        var get8: tool.Cooldown.ToolCdInst;
                        get8 = this.cd.fastCheck.get(226492416);
                        var frames3: Float = (get8 == null ? 0.0 : get8.frames);
                        cd8._setF(226492416, frames3 / this.cd.baseFps * 0.7 * cd9.baseFps, false);
                        this.lastSay.hideBg();
                        this.lastSay.tf.set_textColor(16777215);
                    }
                }
            default:
                var inlineL113_4: String = GetText.inlineL113(Lang.t, "DLCP_PRISON_AFTER_CLOCK_ALUCARD_NPC_TALK_4 || After encounter in clock in prison", null);
                if (this.life > 0 && !this.destroyed) {
                    super.say(inlineL113_4, null, null, null);
                    if (this.lastSay != null) {
                        var cd2: tool.Cooldown;
                        cd2 = this.cd;
                        var cd3: tool.Cooldown;
                        cd3 = this.cd;
                        var get2: tool.Cooldown.ToolCdInst;
                        get2 = this.cd.fastCheck.get(226492416);
                        var frames4: Float = (get2 == null ? 0.0 : get2.frames);
                        cd2._setF(226492416, frames4 / this.cd.baseFps * 0.7 * cd3.baseFps, false);
                        this.lastSay.hideBg();
                        this.lastSay.tf.set_textColor(16777215);
                    }
                }
        }
    }

    public function talkAfterClockCine(): Void {
        var rseed: Rand = this.rseed;
        var seed: Float = (rseed.seed * 16807.0) % 2147483647.0;
        rseed.seed = seed;
        var randVal: Int = ((Std.int(seed) & 1073741823) : Int) % 4;
        switch (randVal) {
            case 0:
                var inlineL113: String = GetText.inlineL113(Lang.t, "DLCP_CLOCK_ALUCARD_NPC_TALK_1 || After encounter in clock", null);
                if (this.life > 0 && !this.destroyed) {
                    super.say(inlineL113, null, null, null);
                    if (this.lastSay != null) {
                        var cd4: tool.Cooldown;
                        cd4 = this.cd;
                        var cd5: tool.Cooldown;
                        cd5 = this.cd;
                        var get4: tool.Cooldown.ToolCdInst;
                        get4 = this.cd.fastCheck.get(226492416);
                        var frames: Float = (get4 == null ? 0.0 : get4.frames);
                        cd4._setF(226492416, frames / this.cd.baseFps * 0.7 * cd5.baseFps, false);
                        this.lastSay.hideBg();
                        this.lastSay.tf.set_textColor(16777215);
                    }
                }
            case 1:
                var inlineL113_2: String = GetText.inlineL113(Lang.t, "DLCP_CLOCK_ALUCARD_NPC_TALK_2 || After encounter in clock", null);
                if (this.life > 0 && !this.destroyed) {
                    super.say(inlineL113_2, null, null, null);
                    if (this.lastSay != null) {
                        var cd6: tool.Cooldown;
                        cd6 = this.cd;
                        var cd7: tool.Cooldown;
                        cd7 = this.cd;
                        var get6: tool.Cooldown.ToolCdInst;
                        get6 = this.cd.fastCheck.get(226492416);
                        var frames2: Float = (get6 == null ? 0.0 : get6.frames);
                        cd6._setF(226492416, frames2 / this.cd.baseFps * 0.7 * cd7.baseFps, false);
                        this.lastSay.hideBg();
                        this.lastSay.tf.set_textColor(16777215);
                    }
                }
            case 2:
                var inlineL113_3: String = GetText.inlineL113(Lang.t, "DLCP_CLOCK_ALUCARD_NPC_TALK_3 || After encounter in clock", null);
                if (this.life > 0 && !this.destroyed) {
                    super.say(inlineL113_3, null, null, null);
                    if (this.lastSay != null) {
                        var cd8: tool.Cooldown;
                        cd8 = this.cd;
                        var cd9: tool.Cooldown;
                        cd9 = this.cd;
                        var get8: tool.Cooldown.ToolCdInst;
                        get8 = this.cd.fastCheck.get(226492416);
                        var frames3: Float = (get8 == null ? 0.0 : get8.frames);
                        cd8._setF(226492416, frames3 / this.cd.baseFps * 0.7 * cd9.baseFps, false);
                        this.lastSay.hideBg();
                        this.lastSay.tf.set_textColor(16777215);
                    }
                }
            default:
                var inlineL113_4: String = GetText.inlineL113(Lang.t, "DLCP_CLOCK_ALUCARD_NPC_TALK_4 || After encounter in clock", null);
                if (this.life > 0 && !this.destroyed) {
                    super.say(inlineL113_4, null, null, null);
                    if (this.lastSay != null) {
                        var cd2: tool.Cooldown;
                        cd2 = this.cd;
                        var cd3: tool.Cooldown;
                        cd3 = this.cd;
                        var get2: tool.Cooldown.ToolCdInst;
                        get2 = this.cd.fastCheck.get(226492416);
                        var frames4: Float = (get2 == null ? 0.0 : get2.frames);
                        cd2._setF(226492416, frames4 / this.cd.baseFps * 0.7 * cd3.baseFps, false);
                        this.lastSay.hideBg();
                        this.lastSay.tf.set_textColor(16777215);
                    }
                }
        }
    }

    public function talkAfterDookuCine(): Void {
        var rseed: Rand = this.rseed;
        var seed: Float = (rseed.seed * 16807.0) % 2147483647.0;
        rseed.seed = seed;
        var randVal: Int = ((Std.int(seed) & 1073741823) : Int) % 4;
        switch (randVal) {
            case 0:
                var inlineL113: String = GetText.inlineL113(Lang.t, "DLCP_DOOKU_ALUCARD_NPC_TALK_1 || After encounter in dookuA", null);
                if (this.life > 0 && !this.destroyed) {
                    super.say(inlineL113, null, null, null);
                    if (this.lastSay != null) {
                        var cd4: tool.Cooldown;
                        cd4 = this.cd;
                        var cd5: tool.Cooldown;
                        cd5 = this.cd;
                        var get4: tool.Cooldown.ToolCdInst;
                        get4 = this.cd.fastCheck.get(226492416);
                        var frames: Float = (get4 == null ? 0.0 : get4.frames);
                        cd4._setF(226492416, frames / this.cd.baseFps * 0.7 * cd5.baseFps, false);
                        this.lastSay.hideBg();
                        this.lastSay.tf.set_textColor(16777215);
                    }
                }
            case 1:
                var inlineL113_2: String = GetText.inlineL113(Lang.t, "DLCP_DOOKU_ALUCARD_NPC_TALK_2 || After encounter in dookuA", null);
                if (this.life > 0 && !this.destroyed) {
                    super.say(inlineL113_2, null, null, null);
                    if (this.lastSay != null) {
                        var cd6: tool.Cooldown;
                        cd6 = this.cd;
                        var cd7: tool.Cooldown;
                        cd7 = this.cd;
                        var get6: tool.Cooldown.ToolCdInst;
                        get6 = this.cd.fastCheck.get(226492416);
                        var frames2: Float = (get6 == null ? 0.0 : get6.frames);
                        cd6._setF(226492416, frames2 / this.cd.baseFps * 0.7 * cd7.baseFps, false);
                        this.lastSay.hideBg();
                        this.lastSay.tf.set_textColor(16777215);
                    }
                }
            case 2:
                var inlineL113_3: String = GetText.inlineL113(Lang.t, "DLCP_DOOKU_ALUCARD_NPC_TALK_3 || After encounter in dookuA", null);
                if (this.life > 0 && !this.destroyed) {
                    super.say(inlineL113_3, null, null, null);
                    if (this.lastSay != null) {
                        var cd8: tool.Cooldown;
                        cd8 = this.cd;
                        var cd9: tool.Cooldown;
                        cd9 = this.cd;
                        var get8: tool.Cooldown.ToolCdInst;
                        get8 = this.cd.fastCheck.get(226492416);
                        var frames3: Float = (get8 == null ? 0.0 : get8.frames);
                        cd8._setF(226492416, frames3 / this.cd.baseFps * 0.7 * cd9.baseFps, false);
                        this.lastSay.hideBg();
                        this.lastSay.tf.set_textColor(16777215);
                    }
                }
            default:
                var inlineL113_4: String = GetText.inlineL113(Lang.t, "DLCP_DOOKU_ALUCARD_NPC_TALK_4 || After encounter in dookuA", null);
                if (this.life > 0 && !this.destroyed) {
                    super.say(inlineL113_4, null, null, null);
                    if (this.lastSay != null) {
                        var cd2: tool.Cooldown;
                        cd2 = this.cd;
                        var cd3: tool.Cooldown;
                        cd3 = this.cd;
                        var get2: tool.Cooldown.ToolCdInst;
                        get2 = this.cd.fastCheck.get(226492416);
                        var frames4: Float = (get2 == null ? 0.0 : get2.frames);
                        cd2._setF(226492416, frames4 / this.cd.baseFps * 0.7 * cd3.baseFps, false);
                        this.lastSay.hideBg();
                        this.lastSay.tf.set_textColor(16777215);
                    }
                }
        }
    }

    public function onEndCine(popup: Bool = false): Void {
        var cd2: tool.Cooldown = this.cd;
        var value: Float = 99999.0 * this.cd.baseFps;
        if (!cd2.fastCheck.exists(520093696)) {
            cd2._setF(520093696, value, false);
        }
        var user: User = (this._level == null ? null : this._level.game.user);
        user.story.incNpcProgress(NpcId.AlucardNpc);
        var user2: User = (this._level == null ? null : this._level.game.user);
        this.progress = cast(user2.story.getNpcProgress(NpcId.AlucardNpc), Int);
        if (popup) {
            var p: ModalPopUp = new ModalPopUp(true, null);
            p.text(GetText.inlineL113(Lang.t, "DLCP_ALUCARD_POPUP", null), null, true);
            var pCd: Cooldown = p.cd;
            pCd._setF(33554432, 0.5 * p.cd.baseFps, true, null);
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
        if (this.progress == 1) {
            new AlucardDeath(h, this);
        }
        if (this.progress == 2) {
            new AlucardPrison(h, this);
        }
        var flag: Bool;
        if (this.progress == 3 && this._level.map.id == "TopClockTower" && tool.utils.GameUtils.haveVisitedPurpleBiome()) {
            var user: User = (this._level == null ? null : this._level.game.user);
            var story: tool.StoryManager = user.story;
            var counter: Null<Int> = (story.counters.exists("alucardInClockTowerWithoutDoor") ? story.counters.get("alucardInClockTowerWithoutDoor") : 0);
            flag = counter != 1;
        } else {
            flag = false;
        }
        if (flag) {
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
        super.fixedUpdate();
        if (this._level.map.id == "RichterCastle") {
            this.richterModeUpdate();
            return;
        }
        if (this.progress == 2 && this._level.map.id == "PrisonStart") {
            return;
        }
        var gameHero: en.Hero = this._level.game.hero;
        var dir: Int = (gameHero == null ? this.dir : ((gameHero.cx + gameHero.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1));
        this.headFlip = dir != this.dir;
    }

    public function richterModeUpdate(): Void {
        var flag: Bool;
        if (!this.richterTrigger) {
            var gameHero: en.Hero = this._level.game.hero;
            var value: Float;
            if (gameHero == null) {
                value = 99999.0;
            } else {
                var value2: Float;
                value2 = (this.cx + this.xr) * 24.0;
                var value3: Float;
                value3 = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
                var value4: Float;
                value4 = (gameHero.cx + gameHero.xr) * 24.0;
                var value5: Float;
                value5 = (gameHero.cy + gameHero.yr) * 24.0 - gameHero.hei * 0.5;
                value = Math.sqrt((value2 - value4) * (value2 - value4) + (value3 - value5) * (value3 - value5));
            }
            flag = value < 240.0;
        } else {
            flag = false;
        }
        if (flag) {
            var play: AnimManager = this.spr.get_anim().play("alucardMorphBat", null, null);
            if (!play.destroyed && play.stack.length > 0) {
                play.stack[play.stack.length - 1].speed = 0.4;
            }
            var onEnd: AnimManager = play.onEnd(function() {
        if (!this._level.game.user.itemMeta.hasRevealedItem("TPSword") && !this._level.game.hero.hasBlueprint("TPSword")) {
            (new en.loot.Blueprint(this._level, this.cx, this.cy, "TPSword")).init();
        }
        var basePosX: Float = (this.cx + this.xr) * 24.0;
        var basePosY: Float = (this.cy + this.yr) * 24.0;
        var _tween: Tween = this.tw.create_(function(): Dynamic { return (this.cx + this.xr) * 24.0; }, function(_setV: Dynamic): Void { var v: Float = cast _setV; this.setPosPixel(v, (this.cy + this.yr) * 24.0); }, basePosX, (this.cx + this.xr) * 24.0 + 700.0, TType.TBurnIn, 6500.0);
        _tween = this.tw.create_(function(): Dynamic { return (this.cy + this.yr) * 24.0; }, function(_setV: Dynamic): Void { var v: Float = cast _setV; this.setPosPixel((this.cx + this.xr) * 24.0, v); }, basePosY, (this.cy + this.yr) * 24.0 - 500.0, TType.TBurnIn, 6500.0);
    });
            onEnd.play("alucardBatFly", 99999, true);
            if (!onEnd.destroyed && onEnd.stack.length > 0) {
                onEnd.stack[onEnd.stack.length - 1].speed = 0.4;
            }
            this.richterTrigger = true;
        }
    }

    public override function onFocus(): Void {
        if (this.progress > 0) {
            super.onFocus();
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.npc.AlucardNpc.__eclids;
    }
}
