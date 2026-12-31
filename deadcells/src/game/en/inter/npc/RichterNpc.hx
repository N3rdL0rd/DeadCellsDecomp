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
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/Richter_text_001.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/Richter_text_002.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/Richter_text_003.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/Richter_text_004.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/Richter_text_005.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/Richter_text_006.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/Richter_text_007.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/Richter_text_008.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/Richter_text_009.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/Richter_text_010.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/Richter_text_011.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/Richter_text_012.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/Richter_text_013.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/Richter_text_014.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/Richter_text_015.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/Richter_text_016.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/Richter_text_017.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/Richter_text_018.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/Richter_text_019.wav", hxd.res.Sound); }) : hxd.res.Sound));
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
        if (this.cd.fastCheck.exists(228589568)) {
            return this.headFlip;
        }
        return false;
    });
        this.spr.get_anim().registerStateAnim("npcRichterTalk", 2, 1.0, () -> this.cd.fastCheck.exists(228589568));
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
                var inlineL113: String = GetText.inlineL113(Lang.t, "DLCP_MET_RICHTER_NPC_TALK_1 || After First encounter in prison start corridor", null);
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
                var inlineL113_2: String = GetText.inlineL113(Lang.t, "DLCP_MET_RICHTER_NPC_TALK_2 || After First encounter in prison start corridor", null);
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
                var inlineL113_3: String = GetText.inlineL113(Lang.t, "DLCP_MET_RICHTER_NPC_TALK_3 || After First encounter in prison start corridor", null);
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
                var inlineL113_4: String = GetText.inlineL113(Lang.t, "DLCP_MET_RICHTER_NPC_TALK_5 || After First encounter in prison start corridor", null);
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

    public function talkAfterFree(): Void {
        var rseed: Rand = this.rseed;
        var seed: Float = (rseed.seed * 16807.0) % 2147483647.0;
        rseed.seed = seed;
        var randVal: Int = ((Std.int(seed) & 1073741823) : Int) % 4;
        switch (randVal) {
            case 0:
                var inlineL113: String = GetText.inlineL113(Lang.t, "DLCP_RICHTER_PRISON_NPC_TALK_1", null);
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
                var inlineL113_2: String = GetText.inlineL113(Lang.t, "DLCP_RICHTER_PRISON_NPC_TALK_2", null);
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
                var inlineL113_3: String = GetText.inlineL113(Lang.t, "DLCP_RICHTER_PRISON_NPC_TALK_3", null);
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
                var inlineL113_4: String = GetText.inlineL113(Lang.t, "DLCP_RICHTER_PRISON_NPC_TALK_4", null);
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

    public function talkBeforeDooku(): Void {
        var rseed: Rand = this.rseed;
        var seed: Float = (rseed.seed * 16807.0) % 2147483647.0;
        rseed.seed = seed;
        var randVal: Int = ((Std.int(seed) & 1073741823) : Int) % 2;
        if (randVal == 0) {
            var inlineL113: String = GetText.inlineL113(Lang.t, "DLCP_RICHTER_DOOKU_NPC_TALK_1", null);
            if (this.life > 0 && !this.destroyed) {
                super.say(inlineL113, null, null, null);
                if (this.lastSay != null) {
                    var cd2: tool.Cooldown;
                    cd2 = this.cd;
                    var cd3: tool.Cooldown;
                    cd3 = this.cd;
                    var get2: tool.Cooldown.ToolCdInst;
                    get2 = this.cd.fastCheck.get(226492416);
                    var frames: Float = (get2 == null ? 0.0 : get2.frames);
                    cd2._setF(226492416, frames / this.cd.baseFps * 0.7 * cd3.baseFps, false);
                    this.lastSay.hideBg();
                    this.lastSay.tf.set_textColor(16777215);
                }
            }
        } else {
            var inlineL113_2: String = GetText.inlineL113(Lang.t, "DLCP_RICHTER_DOOKU_NPC_TALK_2", null);
            if (this.life > 0 && !this.destroyed) {
                super.say(inlineL113_2, null, null, null);
                if (this.lastSay != null) {
                    var cd4: tool.Cooldown;
                    cd4 = this.cd;
                    var cd5: tool.Cooldown;
                    cd5 = this.cd;
                    var get4: tool.Cooldown.ToolCdInst;
                    get4 = this.cd.fastCheck.get(226492416);
                    var frames2: Float = (get4 == null ? 0.0 : get4.frames);
                    cd4._setF(226492416, frames2 / this.cd.baseFps * 0.7 * cd5.baseFps, false);
                    this.lastSay.hideBg();
                    this.lastSay.tf.set_textColor(16777215);
                }
            }
        }
    }

    public function onEndCine(): Void {
        var cd2: tool.Cooldown = this.cd;
        var value: Float = 99999.0 * this.cd.baseFps;
        if (!cd2.fastCheck.exists(520093696)) {
            cd2._setF(520093696, value, false);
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
