// This file has been completely decompiled.
package en;

import libs.RandDeck;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager.SpriteLib;

class MessengerTtcl extends Entity {
    public static var __clid: Int = hxbit.Serializer.registerClass(en.MessengerTtcl);
    public static var __eclids: Array<Int> = [18055, 38538];

    public var spot: Int;
    public var isInGround: Bool;

    public function new(lvl: pr.Level, x: Int, y: Int, dir: Int) {
        this.isInGround = false;
        super(lvl, x, y);
        super.set_targetable(false);
        super.disableAllPhysics();
        super.setAffectS(21, 99999.0);
        super.setAffectS(18, 99999.0);
        super.setAffectS(73, 99999.0);
        var var24: Int = (dir >= 0 ? 1 : -1);
        if (this.onDirChange != null && this.dir != var24) {
            this.onDirChange(var24);
        }
        this.dir = var24;
        super.set_easeSpritePos(true);
        this.frict = 1.0;
    }

    public override function initSpeechDeck(): Void {
        this.speechSfxDeck = new RandDeck(null);
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/npc_speech_sword1.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/npc_speech_sword2.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/npc_speech_sword3.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/npc_speech_sword4.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/npc_speech_sword5.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/npc_speech_sword6.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/npc_speech_sword7.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/npc_speech_sword8.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.shuffle();
    }

    public override function initGfx(): Void {
        super.initGfx();
        var get2: SpriteLib = Assets.lib.get("atlas/FishermanTentacle.atlas");
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        super.initSprite(get2, "idle", 0.5, 1.0, null, true, null, ImageExtender.toNormalMap((cast loader.loadCache("atlas/FishermanTentacle0_n.png", hxd.res.Image) : hxd.res.Image)));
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

    public override function getCLID(): Int {
        return en.MessengerTtcl.__clid;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.isInGround = false;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.MessengerTtcl.__eclids;
    }
}
