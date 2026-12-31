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
        var dir: Null<Int> = (lvl.map.id == "RichterCastle" ? 1 : -1);
        super.autoPlace(r, "alucardnpc", dir);
        this.radius = 24.0;
        this.hei = 72.0;
        if (this.progress == 0) {
            for (elev in (cast this._level.entitiesByClass.get(24519) : Array<en.inter.elevator.PurpleElevator>)) {
                elev.activated = false;
            }
        }
    }

    public override function initSpeechDeck(): Void {
        this.speechSfxDeck = new RandDeck(null);
        this.speechSfxDeck.push(hxd.Res.sfx.npc.Alucard_text_001);
        this.speechSfxDeck.push(hxd.Res.sfx.npc.Alucard_text_002);
        this.speechSfxDeck.push(hxd.Res.sfx.npc.Alucard_text_003);
        this.speechSfxDeck.push(hxd.Res.sfx.npc.Alucard_text_004);
        this.speechSfxDeck.push(hxd.Res.sfx.npc.Alucard_text_005);
        this.speechSfxDeck.push(hxd.Res.sfx.npc.Alucard_text_006);
        this.speechSfxDeck.push(hxd.Res.sfx.npc.Alucard_text_007);
        this.speechSfxDeck.push(hxd.Res.sfx.npc.Alucard_text_008);
        this.speechSfxDeck.push(hxd.Res.sfx.npc.Alucard_text_009);
        this.speechSfxDeck.push(hxd.Res.sfx.npc.Alucard_text_010);
        this.speechSfxDeck.push(hxd.Res.sfx.npc.Alucard_text_011);
        this.speechSfxDeck.push(hxd.Res.sfx.npc.Alucard_text_012);
        this.speechSfxDeck.push(hxd.Res.sfx.npc.Alucard_text_013);
        this.speechSfxDeck.push(hxd.Res.sfx.npc.Alucard_text_014);
        this.speechSfxDeck.push(hxd.Res.sfx.npc.Alucard_text_015);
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
        if (this.cd.has("talking")) {
            return this.headFlip;
        }
        return false;
    });
        this.spr.get_anim().registerStateAnim("alucardIdleTalk", 2, 1.0, () -> this.cd.has("talking"));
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
                var text: String = Lang.t.get("DLCP_MET_ALUCARD_NPC_TALK_1 || After First encounter in purple biome 1",null);
                if (this.life > 0 && !this.destroyed) {
                    super.say(text, null, null, null);
                    if (this.lastSay != null) {
                        var cd4: tool.Cooldown;
                        cd4 = this.cd;
                        var cd5: tool.Cooldown;
                        cd5 = this.cd;
                        var toolCdInst: tool.Cooldown.ToolCdInst;
                        toolCdInst = this.cd.fastCheck.get(this.cd.key("keepSaying"));
                        var frames: Float = (toolCdInst == null ? 0.0 : toolCdInst.frames);
                        cd4.setF("keepSaying", frames / this.cd.baseFps * 0.7 * cd5.baseFps, false);
                        this.lastSay.hideBg();
                        this.lastSay.tf.set_textColor(16777215);
                    }
                }
            case 1:
                var text2: String = Lang.t.get("DLCP_MET_ALUCARD_NPC_TALK_2 || After First encounter in purple biome 1",null);
                if (this.life > 0 && !this.destroyed) {
                    super.say(text2, null, null, null);
                    if (this.lastSay != null) {
                        var cd6: tool.Cooldown;
                        cd6 = this.cd;
                        var cd7: tool.Cooldown;
                        cd7 = this.cd;
                        var toolCdInst: tool.Cooldown.ToolCdInst;
                        toolCdInst = this.cd.fastCheck.get(this.cd.key("keepSaying"));
                        var frames2: Float = (toolCdInst == null ? 0.0 : toolCdInst.frames);
                        cd6.setF("keepSaying", frames2 / this.cd.baseFps * 0.7 * cd7.baseFps, false);
                        this.lastSay.hideBg();
                        this.lastSay.tf.set_textColor(16777215);
                    }
                }
            case 2:
                var text3: String = Lang.t.get("DLCP_MET_ALUCARD_NPC_TALK_3 || After First encounter in purple biome 1",null);
                if (this.life > 0 && !this.destroyed) {
                    super.say(text3, null, null, null);
                    if (this.lastSay != null) {
                        var cd8: tool.Cooldown;
                        cd8 = this.cd;
                        var cd9: tool.Cooldown;
                        cd9 = this.cd;
                        var toolCdInst: tool.Cooldown.ToolCdInst;
                        toolCdInst = this.cd.fastCheck.get(this.cd.key("keepSaying"));
                        var frames3: Float = (toolCdInst == null ? 0.0 : toolCdInst.frames);
                        cd8.setF("keepSaying", frames3 / this.cd.baseFps * 0.7 * cd9.baseFps, false);
                        this.lastSay.hideBg();
                        this.lastSay.tf.set_textColor(16777215);
                    }
                }
            case 3:
                var text4: String = Lang.t.get("DLCP_MET_ALUCARD_NPC_TALK_4 || After First encounter in purple biome 1",null);
                if (this.life > 0 && !this.destroyed) {
                    super.say(text4, null, null, null);
                    if (this.lastSay != null) {
                        var cd10: tool.Cooldown;
                        cd10 = this.cd;
                        var cd11: tool.Cooldown;
                        cd11 = this.cd;
                        var toolCdInst: tool.Cooldown.ToolCdInst;
                        toolCdInst = this.cd.fastCheck.get(this.cd.key("keepSaying"));
                        var frames4: Float = (toolCdInst == null ? 0.0 : toolCdInst.frames);
                        cd10.setF("keepSaying", frames4 / this.cd.baseFps * 0.7 * cd11.baseFps, false);
                        this.lastSay.hideBg();
                        this.lastSay.tf.set_textColor(16777215);
                    }
                }
            default:
                var text5: String = Lang.t.get("DLCP_MET_ALUCARD_NPC_TALK_5 || After First encounter in purple biome 1",null);
                if (this.life > 0 && !this.destroyed) {
                    super.say(text5, null, null, null);
                    if (this.lastSay != null) {
                        var cd2: tool.Cooldown;
                        cd2 = this.cd;
                        var cd3: tool.Cooldown;
                        cd3 = this.cd;
                        var toolCdInst: tool.Cooldown.ToolCdInst;
                        toolCdInst = this.cd.fastCheck.get(this.cd.key("keepSaying"));
                        var frames5: Float = (toolCdInst == null ? 0.0 : toolCdInst.frames);
                        cd2.setF("keepSaying", frames5 / this.cd.baseFps * 0.7 * cd3.baseFps, false);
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
                var text: String = Lang.t.get("DLCP_DEATH_ALUCARD_NPC_TALK_1 || After encounter in death arena",null);
                if (this.life > 0 && !this.destroyed) {
                    super.say(text, null, null, null);
                    if (this.lastSay != null) {
                        var cd4: tool.Cooldown;
                        cd4 = this.cd;
                        var cd5: tool.Cooldown;
                        cd5 = this.cd;
                        var toolCdInst: tool.Cooldown.ToolCdInst;
                        toolCdInst = this.cd.fastCheck.get(this.cd.key("keepSaying"));
                        var frames: Float = (toolCdInst == null ? 0.0 : toolCdInst.frames);
                        cd4.setF("keepSaying", frames / this.cd.baseFps * 0.7 * cd5.baseFps, false);
                        this.lastSay.hideBg();
                        this.lastSay.tf.set_textColor(16777215);
                    }
                }
            case 1:
                var text2: String = Lang.t.get("DLCP_DEATH_ALUCARD_NPC_TALK_2 || After encounter in death arena",null);
                if (this.life > 0 && !this.destroyed) {
                    super.say(text2, null, null, null);
                    if (this.lastSay != null) {
                        var cd6: tool.Cooldown;
                        cd6 = this.cd;
                        var cd7: tool.Cooldown;
                        cd7 = this.cd;
                        var toolCdInst: tool.Cooldown.ToolCdInst;
                        toolCdInst = this.cd.fastCheck.get(this.cd.key("keepSaying"));
                        var frames2: Float = (toolCdInst == null ? 0.0 : toolCdInst.frames);
                        cd6.setF("keepSaying", frames2 / this.cd.baseFps * 0.7 * cd7.baseFps, false);
                        this.lastSay.hideBg();
                        this.lastSay.tf.set_textColor(16777215);
                    }
                }
            case 2:
                var text3: String = Lang.t.get("DLCP_DEATH_ALUCARD_NPC_TALK_3 || After encounter in death arena",null);
                if (this.life > 0 && !this.destroyed) {
                    super.say(text3, null, null, null);
                    if (this.lastSay != null) {
                        var cd8: tool.Cooldown;
                        cd8 = this.cd;
                        var cd9: tool.Cooldown;
                        cd9 = this.cd;
                        var toolCdInst: tool.Cooldown.ToolCdInst;
                        toolCdInst = this.cd.fastCheck.get(this.cd.key("keepSaying"));
                        var frames3: Float = (toolCdInst == null ? 0.0 : toolCdInst.frames);
                        cd8.setF("keepSaying", frames3 / this.cd.baseFps * 0.7 * cd9.baseFps, false);
                        this.lastSay.hideBg();
                        this.lastSay.tf.set_textColor(16777215);
                    }
                }
            default:
                var text4: String = Lang.t.get("DLCP_DEATH_ALUCARD_NPC_TALK_4 || After encounter in death arena",null);
                if (this.life > 0 && !this.destroyed) {
                    super.say(text4, null, null, null);
                    if (this.lastSay != null) {
                        var cd2: tool.Cooldown;
                        cd2 = this.cd;
                        var cd3: tool.Cooldown;
                        cd3 = this.cd;
                        var toolCdInst: tool.Cooldown.ToolCdInst;
                        toolCdInst = this.cd.fastCheck.get(this.cd.key("keepSaying"));
                        var frames4: Float = (toolCdInst == null ? 0.0 : toolCdInst.frames);
                        cd2.setF("keepSaying", frames4 / this.cd.baseFps * 0.7 * cd3.baseFps, false);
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
                var text: String = Lang.t.get("DLCP_PRISON_ALUCARD_NPC_TALK_1 || After encounter in prison",null);
                if (this.life > 0 && !this.destroyed) {
                    super.say(text, null, null, null);
                    if (this.lastSay != null) {
                        var cd4: tool.Cooldown;
                        cd4 = this.cd;
                        var cd5: tool.Cooldown;
                        cd5 = this.cd;
                        var toolCdInst: tool.Cooldown.ToolCdInst;
                        toolCdInst = this.cd.fastCheck.get(this.cd.key("keepSaying"));
                        var frames: Float = (toolCdInst == null ? 0.0 : toolCdInst.frames);
                        cd4.setF("keepSaying", frames / this.cd.baseFps * 0.7 * cd5.baseFps, false);
                        this.lastSay.hideBg();
                        this.lastSay.tf.set_textColor(16777215);
                    }
                }
            case 1:
                var text2: String = Lang.t.get("DLCP_PRISON_ALUCARD_NPC_TALK_2 || After encounter in prison",null);
                if (this.life > 0 && !this.destroyed) {
                    super.say(text2, null, null, null);
                    if (this.lastSay != null) {
                        var cd6: tool.Cooldown;
                        cd6 = this.cd;
                        var cd7: tool.Cooldown;
                        cd7 = this.cd;
                        var toolCdInst: tool.Cooldown.ToolCdInst;
                        toolCdInst = this.cd.fastCheck.get(this.cd.key("keepSaying"));
                        var frames2: Float = (toolCdInst == null ? 0.0 : toolCdInst.frames);
                        cd6.setF("keepSaying", frames2 / this.cd.baseFps * 0.7 * cd7.baseFps, false);
                        this.lastSay.hideBg();
                        this.lastSay.tf.set_textColor(16777215);
                    }
                }
            case 2:
                var text3: String = Lang.t.get("DLCP_PRISON_ALUCARD_NPC_TALK_3 || After encounter in prison",null);
                if (this.life > 0 && !this.destroyed) {
                    super.say(text3, null, null, null);
                    if (this.lastSay != null) {
                        var cd8: tool.Cooldown;
                        cd8 = this.cd;
                        var cd9: tool.Cooldown;
                        cd9 = this.cd;
                        var toolCdInst: tool.Cooldown.ToolCdInst;
                        toolCdInst = this.cd.fastCheck.get(this.cd.key("keepSaying"));
                        var frames3: Float = (toolCdInst == null ? 0.0 : toolCdInst.frames);
                        cd8.setF("keepSaying", frames3 / this.cd.baseFps * 0.7 * cd9.baseFps, false);
                        this.lastSay.hideBg();
                        this.lastSay.tf.set_textColor(16777215);
                    }
                }
            default:
                var text4: String = Lang.t.get("DLCP_PRISON_ALUCARD_NPC_TALK_4 || After encounter in prison",null);
                if (this.life > 0 && !this.destroyed) {
                    super.say(text4, null, null, null);
                    if (this.lastSay != null) {
                        var cd2: tool.Cooldown;
                        cd2 = this.cd;
                        var cd3: tool.Cooldown;
                        cd3 = this.cd;
                        var toolCdInst: tool.Cooldown.ToolCdInst;
                        toolCdInst = this.cd.fastCheck.get(this.cd.key("keepSaying"));
                        var frames4: Float = (toolCdInst == null ? 0.0 : toolCdInst.frames);
                        cd2.setF("keepSaying", frames4 / this.cd.baseFps * 0.7 * cd3.baseFps, false);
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
                var text: String = Lang.t.get("DLCP_PRISON_AFTER_CLOCK_ALUCARD_NPC_TALK_1 || After encounter in clock in prison",null);
                if (this.life > 0 && !this.destroyed) {
                    super.say(text, null, null, null);
                    if (this.lastSay != null) {
                        var cd4: tool.Cooldown;
                        cd4 = this.cd;
                        var cd5: tool.Cooldown;
                        cd5 = this.cd;
                        var toolCdInst: tool.Cooldown.ToolCdInst;
                        toolCdInst = this.cd.fastCheck.get(this.cd.key("keepSaying"));
                        var frames: Float = (toolCdInst == null ? 0.0 : toolCdInst.frames);
                        cd4.setF("keepSaying", frames / this.cd.baseFps * 0.7 * cd5.baseFps, false);
                        this.lastSay.hideBg();
                        this.lastSay.tf.set_textColor(16777215);
                    }
                }
            case 1:
                var text2: String = Lang.t.get("DLCP_PRISON_AFTER_CLOCK_ALUCARD_NPC_TALK_2 || After encounter in clock in prison",null);
                if (this.life > 0 && !this.destroyed) {
                    super.say(text2, null, null, null);
                    if (this.lastSay != null) {
                        var cd6: tool.Cooldown;
                        cd6 = this.cd;
                        var cd7: tool.Cooldown;
                        cd7 = this.cd;
                        var toolCdInst: tool.Cooldown.ToolCdInst;
                        toolCdInst = this.cd.fastCheck.get(this.cd.key("keepSaying"));
                        var frames2: Float = (toolCdInst == null ? 0.0 : toolCdInst.frames);
                        cd6.setF("keepSaying", frames2 / this.cd.baseFps * 0.7 * cd7.baseFps, false);
                        this.lastSay.hideBg();
                        this.lastSay.tf.set_textColor(16777215);
                    }
                }
            case 2:
                var text3: String = Lang.t.get("DLCP_PRISON_AFTER_CLOCK_ALUCARD_NPC_TALK_3 || After encounter in clock in prison",null);
                if (this.life > 0 && !this.destroyed) {
                    super.say(text3, null, null, null);
                    if (this.lastSay != null) {
                        var cd8: tool.Cooldown;
                        cd8 = this.cd;
                        var cd9: tool.Cooldown;
                        cd9 = this.cd;
                        var toolCdInst: tool.Cooldown.ToolCdInst;
                        toolCdInst = this.cd.fastCheck.get(this.cd.key("keepSaying"));
                        var frames3: Float = (toolCdInst == null ? 0.0 : toolCdInst.frames);
                        cd8.setF("keepSaying", frames3 / this.cd.baseFps * 0.7 * cd9.baseFps, false);
                        this.lastSay.hideBg();
                        this.lastSay.tf.set_textColor(16777215);
                    }
                }
            default:
                var text4: String = Lang.t.get("DLCP_PRISON_AFTER_CLOCK_ALUCARD_NPC_TALK_4 || After encounter in clock in prison",null);
                if (this.life > 0 && !this.destroyed) {
                    super.say(text4, null, null, null);
                    if (this.lastSay != null) {
                        var cd2: tool.Cooldown;
                        cd2 = this.cd;
                        var cd3: tool.Cooldown;
                        cd3 = this.cd;
                        var toolCdInst: tool.Cooldown.ToolCdInst;
                        toolCdInst = this.cd.fastCheck.get(this.cd.key("keepSaying"));
                        var frames4: Float = (toolCdInst == null ? 0.0 : toolCdInst.frames);
                        cd2.setF("keepSaying", frames4 / this.cd.baseFps * 0.7 * cd3.baseFps, false);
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
                var text: String = Lang.t.get("DLCP_CLOCK_ALUCARD_NPC_TALK_1 || After encounter in clock",null);
                if (this.life > 0 && !this.destroyed) {
                    super.say(text, null, null, null);
                    if (this.lastSay != null) {
                        var cd4: tool.Cooldown;
                        cd4 = this.cd;
                        var cd5: tool.Cooldown;
                        cd5 = this.cd;
                        var toolCdInst: tool.Cooldown.ToolCdInst;
                        toolCdInst = this.cd.fastCheck.get(this.cd.key("keepSaying"));
                        var frames: Float = (toolCdInst == null ? 0.0 : toolCdInst.frames);
                        cd4.setF("keepSaying", frames / this.cd.baseFps * 0.7 * cd5.baseFps, false);
                        this.lastSay.hideBg();
                        this.lastSay.tf.set_textColor(16777215);
                    }
                }
            case 1:
                var text2: String = Lang.t.get("DLCP_CLOCK_ALUCARD_NPC_TALK_2 || After encounter in clock",null);
                if (this.life > 0 && !this.destroyed) {
                    super.say(text2, null, null, null);
                    if (this.lastSay != null) {
                        var cd6: tool.Cooldown;
                        cd6 = this.cd;
                        var cd7: tool.Cooldown;
                        cd7 = this.cd;
                        var toolCdInst: tool.Cooldown.ToolCdInst;
                        toolCdInst = this.cd.fastCheck.get(this.cd.key("keepSaying"));
                        var frames2: Float = (toolCdInst == null ? 0.0 : toolCdInst.frames);
                        cd6.setF("keepSaying", frames2 / this.cd.baseFps * 0.7 * cd7.baseFps, false);
                        this.lastSay.hideBg();
                        this.lastSay.tf.set_textColor(16777215);
                    }
                }
            case 2:
                var text3: String = Lang.t.get("DLCP_CLOCK_ALUCARD_NPC_TALK_3 || After encounter in clock",null);
                if (this.life > 0 && !this.destroyed) {
                    super.say(text3, null, null, null);
                    if (this.lastSay != null) {
                        var cd8: tool.Cooldown;
                        cd8 = this.cd;
                        var cd9: tool.Cooldown;
                        cd9 = this.cd;
                        var toolCdInst: tool.Cooldown.ToolCdInst;
                        toolCdInst = this.cd.fastCheck.get(this.cd.key("keepSaying"));
                        var frames3: Float = (toolCdInst == null ? 0.0 : toolCdInst.frames);
                        cd8.setF("keepSaying", frames3 / this.cd.baseFps * 0.7 * cd9.baseFps, false);
                        this.lastSay.hideBg();
                        this.lastSay.tf.set_textColor(16777215);
                    }
                }
            default:
                var text4: String = Lang.t.get("DLCP_CLOCK_ALUCARD_NPC_TALK_4 || After encounter in clock",null);
                if (this.life > 0 && !this.destroyed) {
                    super.say(text4, null, null, null);
                    if (this.lastSay != null) {
                        var cd2: tool.Cooldown;
                        cd2 = this.cd;
                        var cd3: tool.Cooldown;
                        cd3 = this.cd;
                        var toolCdInst: tool.Cooldown.ToolCdInst;
                        toolCdInst = this.cd.fastCheck.get(this.cd.key("keepSaying"));
                        var frames4: Float = (toolCdInst == null ? 0.0 : toolCdInst.frames);
                        cd2.setF("keepSaying", frames4 / this.cd.baseFps * 0.7 * cd3.baseFps, false);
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
                var text: String = Lang.t.get("DLCP_DOOKU_ALUCARD_NPC_TALK_1 || After encounter in dookuA",null);
                if (this.life > 0 && !this.destroyed) {
                    super.say(text, null, null, null);
                    if (this.lastSay != null) {
                        var cd4: tool.Cooldown;
                        cd4 = this.cd;
                        var cd5: tool.Cooldown;
                        cd5 = this.cd;
                        var toolCdInst: tool.Cooldown.ToolCdInst;
                        toolCdInst = this.cd.fastCheck.get(this.cd.key("keepSaying"));
                        var frames: Float = (toolCdInst == null ? 0.0 : toolCdInst.frames);
                        cd4.setF("keepSaying", frames / this.cd.baseFps * 0.7 * cd5.baseFps, false);
                        this.lastSay.hideBg();
                        this.lastSay.tf.set_textColor(16777215);
                    }
                }
            case 1:
                var text2: String = Lang.t.get("DLCP_DOOKU_ALUCARD_NPC_TALK_2 || After encounter in dookuA",null);
                if (this.life > 0 && !this.destroyed) {
                    super.say(text2, null, null, null);
                    if (this.lastSay != null) {
                        var cd6: tool.Cooldown;
                        cd6 = this.cd;
                        var cd7: tool.Cooldown;
                        cd7 = this.cd;
                        var toolCdInst: tool.Cooldown.ToolCdInst;
                        toolCdInst = this.cd.fastCheck.get(this.cd.key("keepSaying"));
                        var frames2: Float = (toolCdInst == null ? 0.0 : toolCdInst.frames);
                        cd6.setF("keepSaying", frames2 / this.cd.baseFps * 0.7 * cd7.baseFps, false);
                        this.lastSay.hideBg();
                        this.lastSay.tf.set_textColor(16777215);
                    }
                }
            case 2:
                var text3: String = Lang.t.get("DLCP_DOOKU_ALUCARD_NPC_TALK_3 || After encounter in dookuA",null);
                if (this.life > 0 && !this.destroyed) {
                    super.say(text3, null, null, null);
                    if (this.lastSay != null) {
                        var cd8: tool.Cooldown;
                        cd8 = this.cd;
                        var cd9: tool.Cooldown;
                        cd9 = this.cd;
                        var toolCdInst: tool.Cooldown.ToolCdInst;
                        toolCdInst = this.cd.fastCheck.get(this.cd.key("keepSaying"));
                        var frames3: Float = (toolCdInst == null ? 0.0 : toolCdInst.frames);
                        cd8.setF("keepSaying", frames3 / this.cd.baseFps * 0.7 * cd9.baseFps, false);
                        this.lastSay.hideBg();
                        this.lastSay.tf.set_textColor(16777215);
                    }
                }
            default:
                var text4: String = Lang.t.get("DLCP_DOOKU_ALUCARD_NPC_TALK_4 || After encounter in dookuA",null);
                if (this.life > 0 && !this.destroyed) {
                    super.say(text4, null, null, null);
                    if (this.lastSay != null) {
                        var cd2: tool.Cooldown;
                        cd2 = this.cd;
                        var cd3: tool.Cooldown;
                        cd3 = this.cd;
                        var toolCdInst: tool.Cooldown.ToolCdInst;
                        toolCdInst = this.cd.fastCheck.get(this.cd.key("keepSaying"));
                        var frames4: Float = (toolCdInst == null ? 0.0 : toolCdInst.frames);
                        cd2.setF("keepSaying", frames4 / this.cd.baseFps * 0.7 * cd3.baseFps, false);
                        this.lastSay.hideBg();
                        this.lastSay.tf.set_textColor(16777215);
                    }
                }
        }
    }

    public function onEndCine(popup: Bool = false): Void {
        var cd2: tool.Cooldown = this.cd;
        var frames: Float = 99999.0 * this.cd.baseFps;
        if (!cd2.has("greet")) {
            cd2.setF("greet", frames, false);
        }
        var user: User = (this._level == null ? null : this._level.game.user);
        user.story.incNpcProgress(NpcId.AlucardNpc);
        var user2: User = (this._level == null ? null : this._level.game.user);
        this.progress = cast(user2.story.getNpcProgress(NpcId.AlucardNpc), Int);
        if (popup) {
            var p: ModalPopUp = new ModalPopUp(true, null);
            p.text(Lang.t.get("DLCP_ALUCARD_POPUP",null), null, true);
            var pCd: Cooldown = p.cd;
            pCd.setF("lock", 0.5 * p.cd.baseFps, true, null);
        }
        if (this.progress == 1) {
            for (elev in (cast this._level.entitiesByClass.get(24519) : Array<en.inter.elevator.PurpleElevator>)) {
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
            var dist: Float;
            if (gameHero == null) {
                dist = 99999.0;
            } else {
                var xPx: Float;
                xPx = (this.cx + this.xr) * 24.0;
                var centerY: Float;
                centerY = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
                var gameHeroX: Float;
                gameHeroX = (gameHero.cx + gameHero.xr) * 24.0;
                var gameHeroCenterY: Float;
                gameHeroCenterY = (gameHero.cy + gameHero.yr) * 24.0 - gameHero.hei * 0.5;
                dist = Math.sqrt((xPx - gameHeroX) * (xPx - gameHeroX) + (centerY - gameHeroCenterY) * (centerY - gameHeroCenterY));
            }
            flag = dist < 240.0;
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
