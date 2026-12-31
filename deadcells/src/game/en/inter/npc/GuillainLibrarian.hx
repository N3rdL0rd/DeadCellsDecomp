// This file has been completely decompiled.
package en.inter.npc;

import level.Room;
import libs.RandDeck;
import libs.data.GetText;

class GuillainLibrarian extends en.inter.Npc {
    @:generated public static var __eclids: Array<Int> = [12315, 151, 47977, 38538];

    public function new(lvl: pr.Level, r: Room) {
        super(lvl, NpcId.GuillainLibrarian);
        super.autoPlace(r, "GuillainLibrarian", 1);
        this.radius = 24.0;
        this.hei = 60.0;
        if (this.onDirChange != null && this.dir != 1) {
            this.onDirChange(1);
        }
        @:bypassAccessor this.dir = 1;
    }

    public override function initSpeechDeck(): Void {
        this.speechSfxDeck = new RandDeck(null);
        this.speechSfxDeck.push(hxd.Res.sfx.npc.npc_speech_lady1);
        this.speechSfxDeck.push(hxd.Res.sfx.npc.npc_speech_lady2);
        this.speechSfxDeck.push(hxd.Res.sfx.npc.npc_speech_lady3);
        this.speechSfxDeck.push(hxd.Res.sfx.npc.npc_speech_lady4);
        this.speechSfxDeck.push(hxd.Res.sfx.npc.npc_speech_lady5);
        this.speechSfxDeck.push(hxd.Res.sfx.npc.npc_speech_lady6);
        this.speechSfxDeck.push(hxd.Res.sfx.npc.npc_speech_lady7);
        this.speechSfxDeck.push(hxd.Res.sfx.npc.npc_speech_lady8);
        this.speechSfxDeck.shuffle();
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.initSprite(Assets.lib.get("atlas/bankGuillains.atlas"), "GuillainLibrarian", 0.5, cast 1, Const.DP_ROOM_MAIN, null, null, null);
        this.spr.get_anim().registerStateAnim("GuillainLibrarian", 0, 0.11, null);
    }

    public override function onFocus(): Void {
    }

    public override function onGreet(h: en.Hero): Void {
        super.onGreet(h);
        var text: String = Lang.t.get("U28_LIBRARIAN_GREET_1",null);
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
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.npc.GuillainLibrarian.__eclids;
    }
}
