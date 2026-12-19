// This file has been completely decompiled.
package en.inter.npc;

import level.Room;
import libs.RandDeck;

class GuillainHidden extends en.inter.Npc {
    public static var __clid: Int = hxbit.Serializer.registerClass(en.inter.npc.GuillainHidden);
    public static var __eclids: Array<Int> = [48257, 151, 47977, 38538];

    public function new(lvl: pr.Level, r: Room) {
        super(lvl, NpcId.GuillainHidden);
        super.autoPlace(r, "GuillainHidden", 1);
        this.radius = 24.0;
        this.hei = 60.0;
        if (this.onDirChange != null && this.dir != -1) {
            this.onDirChange(-1);
        }
        this.dir = -1;
    }

    public override function initSpeechDeck(): Void {
        this.speechSfxDeck = new RandDeck(null);
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/npc_speech_boy1.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/npc_speech_boy2.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/npc_speech_boy3.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/npc_speech_boy4.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/npc_speech_boy5.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/npc_speech_boy6.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/npc_speech_boy7.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/npc_speech_boy8.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.shuffle();
    }

    public override function initGfx(): Void {
        super.initGfx();
        var random2: Int = Std.random(3);
        switch (random2) {
            case 0:
                super.initSprite(Assets.lib.get("atlas/bankGuillains.atlas"), "GuillainHiden0Idle", 0.5, cast 1, Const.DP_ROOM_MAIN, null, null, null);
                this.spr.get_anim().registerStateAnim("GuillainHiden0Idle", 0, 0.11, null);
            case 1:
                super.initSprite(Assets.lib.get("atlas/bankGuillains.atlas"), "GuillainHiden1Idle", 0.5, cast 1, Const.DP_ROOM_MAIN, null, null, null);
                this.spr.get_anim().registerStateAnim("GuillainHiden1Idle", 0, 0.11, null);
            case 2:
                super.initSprite(Assets.lib.get("atlas/bankGuillains.atlas"), "GuillainHiden2Idle", 0.5, cast 1, Const.DP_ROOM_MAIN, null, null, null);
                this.spr.get_anim().registerStateAnim("GuillainHiden2Idle", 0, 0.11, null);
            default:
                throw "limit exceeded";
        }
    }

    public override function onFocus(): Void {
    }

    public override function getCLID(): Int {
        return en.inter.npc.GuillainHidden.__clid;
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.npc.GuillainHidden.__eclids;
    }
}
