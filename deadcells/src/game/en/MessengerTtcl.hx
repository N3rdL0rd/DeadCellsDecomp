// This file has been completely decompiled.
package en;

import libs.RandDeck;
import libs.heaps.ImageExtender;
import libs.heaps.slib.SpriteLib;

class MessengerTtcl extends Entity {
    @:generated public static var __eclids: Array<Int> = [18055, 38538];

    public var spot: Int;
    public var isInGround: Bool = false;

    public function new(lvl: pr.Level, x: Int, y: Int, dir: Int) {
        super(lvl, x, y);
        super.set_targetable(false);
        super.disableAllPhysics();
        super.setAffectS(21, 99999.0);
        super.setAffectS(18, 99999.0);
        super.setAffectS(73, 99999.0);
        var dir2: Int = (dir >= 0 ? 1 : -1);
        if (this.onDirChange != null && this.dir != dir2) {
            this.onDirChange(dir2);
        }
        @:bypassAccessor this.dir = dir2;
        super.set_easeSpritePos(true);
        this.frict = 1.0;
    }

    public override function initSpeechDeck(): Void {
        this.speechSfxDeck = new RandDeck(null);
        this.speechSfxDeck.push(hxd.Res.sfx.npc.npc_speech_sword1);
        this.speechSfxDeck.push(hxd.Res.sfx.npc.npc_speech_sword2);
        this.speechSfxDeck.push(hxd.Res.sfx.npc.npc_speech_sword3);
        this.speechSfxDeck.push(hxd.Res.sfx.npc.npc_speech_sword4);
        this.speechSfxDeck.push(hxd.Res.sfx.npc.npc_speech_sword5);
        this.speechSfxDeck.push(hxd.Res.sfx.npc.npc_speech_sword6);
        this.speechSfxDeck.push(hxd.Res.sfx.npc.npc_speech_sword7);
        this.speechSfxDeck.push(hxd.Res.sfx.npc.npc_speech_sword8);
        this.speechSfxDeck.shuffle();
    }

    public override function initGfx(): Void {
        super.initGfx();
        var get2: SpriteLib = Assets.lib.get("atlas/FishermanTentacle.atlas");
        super.initSprite(get2, "idle", 0.5, 1.0, null, true, null, ImageExtender.toNormalMap(hxd.Res.atlas.FishermanTentacle0_n));
        this.spr.get_anim().registerStateAnim("idle", 0, null, null);
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        if (this.dx > 0.0 && this.cx >= this.spot) {
            this.dx = 0.0;
            this.spr.get_anim().play("idle", null, null).loop(null);
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        if (!this.isInGround) {
            this._level.fx.dirtSpout((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, 20.0);
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.MessengerTtcl.__eclids;
    }
}
