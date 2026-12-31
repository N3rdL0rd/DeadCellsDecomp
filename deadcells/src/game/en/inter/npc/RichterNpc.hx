// This file has been completely decompiled.
package en.inter.npc;

import cine.dlcp.EncounterRichter;
import cine.dlcp.RichterUpsideDown;
import level.Room;
import libs.Rand;
import libs.RandDeck;
import libs.data.GetText;
import libs.heaps.slib.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpritePivot;

class RichterNpc extends en.inter.Npc {
    @:generated public static var __eclids: Array<Int> = [40569, 151, 47977, 38538];

    public var headFlip: Bool = false;
    public var rseed: Rand;
    public var cage: HSprite;

    public function new(lvl: pr.Level, r: Room) {
        super(lvl, NpcId.RichterNpc);
        super.autoPlace(r, "richternpc", 1);
        this.radius = 12.0;
        this.hei = 72.0;
        var user: User = (this._level == null ? null : this._level.game.user);
        this.progress = cast(user.story.getNpcProgress(NpcId.RichterNpc), Int);
    }

    public override function initSpeechDeck(): Void {
        this.speechSfxDeck = new RandDeck(null);
        this.speechSfxDeck.push(hxd.Res.sfx.npc.Richter_text_001);
        this.speechSfxDeck.push(hxd.Res.sfx.npc.Richter_text_002);
        this.speechSfxDeck.push(hxd.Res.sfx.npc.Richter_text_003);
        this.speechSfxDeck.push(hxd.Res.sfx.npc.Richter_text_004);
        this.speechSfxDeck.push(hxd.Res.sfx.npc.Richter_text_005);
        this.speechSfxDeck.push(hxd.Res.sfx.npc.Richter_text_006);
        this.speechSfxDeck.push(hxd.Res.sfx.npc.Richter_text_007);
        this.speechSfxDeck.push(hxd.Res.sfx.npc.Richter_text_008);
        this.speechSfxDeck.push(hxd.Res.sfx.npc.Richter_text_009);
        this.speechSfxDeck.push(hxd.Res.sfx.npc.Richter_text_010);
        this.speechSfxDeck.push(hxd.Res.sfx.npc.Richter_text_011);
        this.speechSfxDeck.push(hxd.Res.sfx.npc.Richter_text_012);
        this.speechSfxDeck.push(hxd.Res.sfx.npc.Richter_text_013);
        this.speechSfxDeck.push(hxd.Res.sfx.npc.Richter_text_014);
        this.speechSfxDeck.push(hxd.Res.sfx.npc.Richter_text_015);
        this.speechSfxDeck.push(hxd.Res.sfx.npc.Richter_text_016);
        this.speechSfxDeck.push(hxd.Res.sfx.npc.Richter_text_017);
        this.speechSfxDeck.push(hxd.Res.sfx.npc.Richter_text_018);
        this.speechSfxDeck.push(hxd.Res.sfx.npc.Richter_text_019);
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
            var n: Null<Int> = 0;
            var centerFactorX: Null<Float> = 0.5;
            var centerFactorY: Null<Float> = cast 1;
            if (centerFactorY == null) {
                centerFactorY = 0.0;
            }
            if (centerFactorX == null) {
                centerFactorX = 0.0;
            }
            if (n == null) {
                n = 0;
            }
            var hSprite: HSprite = new HSprite(atlas, "upsideDownCage", n);
            if (null != null) {
                null.addChild(hSprite);
            }
            var pivot: SpritePivot = hSprite.pivot;
            pivot.centerFactorX = cast(centerFactorX, Float);
            pivot.centerFactorY = cast(centerFactorY, Float);
            pivot.usingFactor = true;
            pivot.isUndefined = false;
            if (null != null) {
                hSprite.smooth = null;
            }
            this.cage = hSprite;
            this._level.lDisp.applyLayerConf(this.cage, "MainBackProps");
            var cage: HSprite = this.cage;
            cage.x = (this.cx + this.xr) * 24.0;
            cage.y = (this.cy + this.yr) * 24.0;
            this._level.scroller.addChildAt(this.cage, Const.DP_ROOM_MAIN_BACK);
        }
        this.spr.get_anim().registerStateAnim("npcRichterFlipTalk", 3, 1.0, function(): Bool {
        if (this.cd.has("talking")) {
            return this.headFlip;
        }
        return false;
    });
        this.spr.get_anim().registerStateAnim("npcRichterTalk", 2, 1.0, () -> this.cd.has("talking"));
        this.spr.get_anim().registerStateAnim("npcRichterFlip", 1, 1.0, () -> this.headFlip);
        this.spr.get_anim().registerStateAnim("npcRichter", 0, 1.0, null);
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
        var rseed: Rand = this.rseed;
        var seed: Float = (rseed.seed * 16807.0) % 2147483647.0;
        rseed.seed = seed;
        var randVal: Int = ((Std.int(seed) & 1073741823) : Int) % 4;
        switch (randVal) {
            case 0:
                var text: String = Lang.t.get("DLCP_MET_RICHTER_NPC_TALK_1 || After First encounter in prison start corridor",null);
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
                var text2: String = Lang.t.get("DLCP_MET_RICHTER_NPC_TALK_2 || After First encounter in prison start corridor",null);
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
                var text3: String = Lang.t.get("DLCP_MET_RICHTER_NPC_TALK_3 || After First encounter in prison start corridor",null);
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
                var text4: String = Lang.t.get("DLCP_MET_RICHTER_NPC_TALK_5 || After First encounter in prison start corridor",null);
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

    public function talkAfterFree(): Void {
        var rseed: Rand = this.rseed;
        var seed: Float = (rseed.seed * 16807.0) % 2147483647.0;
        rseed.seed = seed;
        var randVal: Int = ((Std.int(seed) & 1073741823) : Int) % 4;
        switch (randVal) {
            case 0:
                var text: String = Lang.t.get("DLCP_RICHTER_PRISON_NPC_TALK_1",null);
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
                var text2: String = Lang.t.get("DLCP_RICHTER_PRISON_NPC_TALK_2",null);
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
                var text3: String = Lang.t.get("DLCP_RICHTER_PRISON_NPC_TALK_3",null);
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
                var text4: String = Lang.t.get("DLCP_RICHTER_PRISON_NPC_TALK_4",null);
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

    public function talkBeforeDooku(): Void {
        var rseed: Rand = this.rseed;
        var seed: Float = (rseed.seed * 16807.0) % 2147483647.0;
        rseed.seed = seed;
        var randVal: Int = ((Std.int(seed) & 1073741823) : Int) % 2;
        if (randVal == 0) {
            var text: String = Lang.t.get("DLCP_RICHTER_DOOKU_NPC_TALK_1",null);
            if (this.life > 0 && !this.destroyed) {
                super.say(text, null, null, null);
                if (this.lastSay != null) {
                    var cd2: tool.Cooldown;
                    cd2 = this.cd;
                    var cd3: tool.Cooldown;
                    cd3 = this.cd;
                    var toolCdInst: tool.Cooldown.ToolCdInst;
                    toolCdInst = this.cd.fastCheck.get(this.cd.key("keepSaying"));
                    var frames: Float = (toolCdInst == null ? 0.0 : toolCdInst.frames);
                    cd2.setF("keepSaying", frames / this.cd.baseFps * 0.7 * cd3.baseFps, false);
                    this.lastSay.hideBg();
                    this.lastSay.tf.set_textColor(16777215);
                }
            }
        } else {
            var text: String = Lang.t.get("DLCP_RICHTER_DOOKU_NPC_TALK_2",null);
            if (this.life > 0 && !this.destroyed) {
                super.say(text, null, null, null);
                if (this.lastSay != null) {
                    var cd4: tool.Cooldown;
                    cd4 = this.cd;
                    var cd5: tool.Cooldown;
                    cd5 = this.cd;
                    var toolCdInst: tool.Cooldown.ToolCdInst;
                    toolCdInst = this.cd.fastCheck.get(this.cd.key("keepSaying"));
                    var frames2: Float = (toolCdInst == null ? 0.0 : toolCdInst.frames);
                    cd4.setF("keepSaying", frames2 / this.cd.baseFps * 0.7 * cd5.baseFps, false);
                    this.lastSay.hideBg();
                    this.lastSay.tf.set_textColor(16777215);
                }
            }
        }
    }

    public function onEndCine(): Void {
        var cd2: tool.Cooldown = this.cd;
        var frames: Float = 99999.0 * this.cd.baseFps;
        if (!cd2.has("greet")) {
            cd2.setF("greet", frames, false);
        }
        var user: User = (this._level == null ? null : this._level.game.user);
        user.story.incNpcProgress(NpcId.RichterNpc);
        var user2: User = (this._level == null ? null : this._level.game.user);
        this.progress = cast(user2.story.getNpcProgress(NpcId.RichterNpc), Int);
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
        super.fixedUpdate();
        var gameHero: en.Hero = this._level.game.hero;
        var dir: Int = (gameHero == null ? this.dir : ((gameHero.cx + gameHero.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1));
        this.headFlip = dir != this.dir;
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.npc.RichterNpc.__eclids;
    }
}
