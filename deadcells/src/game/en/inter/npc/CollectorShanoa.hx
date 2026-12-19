// This file has been completely decompiled.
package en.inter.npc;

import cine.dlcp.MeetCollectorShanoa;
import level.Room;
import libs.Rand;
import libs.RandDeck;
import libs.data.GetText;

class CollectorShanoa extends en.inter.npc.CollectorPanelNpc {
    public static var __eclids: Array<Int> = [9445, 19243, 151, 47977, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.inter.npc.CollectorShanoa);

    public var isFocused: Bool;
    public var rseed: Rand;

    public function new(lvl: pr.Level, r: Room) {
        this.isFocused = false;
        super(lvl, NpcId.CollectorShanoa);
        super.autoPlace(r, null, null);
        this.xr = 0.5;
        this.radius = 36.0;
        this.hei = this.radius * 2.0;
        super.set_targetable(false);
        this.requireNoMobAround = false;
        super.disableAllPhysics();
    }

    public override function initSpeechDeck(): Void {
        this.speechSfxDeck = new RandDeck(null);
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/Shanoa_text_001.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/Shanoa_text_002.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/Shanoa_text_003.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/Shanoa_text_004.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/Shanoa_text_005.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/Shanoa_text_006.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/Shanoa_text_007.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/Shanoa_text_008.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/Shanoa_text_009.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/Shanoa_text_010.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/Shanoa_text_011.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/Shanoa_text_012.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/Shanoa_text_013.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/Shanoa_text_014.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/Shanoa_text_015.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.shuffle();
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.initSprite(Assets.lib.get("atlas/shanoa.atlas"), "npcCollectorIdle", 0.5, cast 1, Const.DP_ROOM_MAIN, null, null, null);
        this.spr.get_anim().registerStateAnim("npcCollectorIdle", 0, 0.2, null);
        super.createConfLight("Collector");
        this.rseed = new Rand(this._level.game.data.gameSeed);
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        this.cachedLights[0].offX = -this.dir * 24;
    }

    public override function onGreet(h: en.Hero): Void {
        super.onGreet(h);
        if (this.progress == 0) {
            new MeetCollectorShanoa(h, this);
        } else {
            this.sayGreet();
        }
    }

    public function sayGreet(): Void {
        var rseed2: Rand = this.rseed;
        var var16: Float = (rseed2.seed * 16807.0) % 2147483647.0;
        rseed2.seed = var16;
        var randVal: Int = ((Std.int(var16) & 1073741823) : Int) % 4;
        switch (randVal) {
            case 0:
                super.say(GetText.inlineL113(Lang.t, "DLCP_SHANOA_GREET_1", null), null, null, null);
            case 1:
                super.say(GetText.inlineL113(Lang.t, "DLCP_SHANOA_GREET_2", null), null, null, null);
            case 2:
                super.say(GetText.inlineL113(Lang.t, "DLCP_SHANOA_GREET_3", null), null, null, null);
            default:
                super.say(GetText.inlineL113(Lang.t, "DLCP_SHANOA_GREET_4", null), null, null, null);
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.npc.CollectorShanoa.__eclids;
    }

    public override function getCLID(): Int {
        return en.inter.npc.CollectorShanoa.__clid;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.isFocused = false;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
    }
}
