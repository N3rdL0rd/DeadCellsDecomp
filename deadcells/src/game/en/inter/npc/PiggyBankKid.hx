// This file has been completely decompiled.
package en.inter.npc;

import level.Room;
import libs.RandDeck;

class PiggyBankKid extends en.inter.Npc {
    @:generated public static var __eclids: Array<Int> = [47065, 151, 47977, 38538];

    public var headFlip: Bool = false;
    @:s public var crying: Bool = false;
    @:s public var piggy: en.inter.PiggyBank = null;

    public function new(lvl: pr.Level, r: Room) {
        super(lvl, NpcId.PiggyBankKid);
        super.autoPlace(r, "PiggyBankKid", 1);
        this.radius = 24.0;
        this.hei = 60.0;
        if (this.onDirChange != null && this.dir != 1) {
            this.onDirChange(1);
        }
        @:bypassAccessor this.dir = 1;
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
        this.piggy = (pr.Level.inlineL41(this._level.entitiesByClass, 31900) : Array<en.inter.PiggyBank>)[0];
        var piggy2: en.inter.PiggyBank = this.piggy;
        var var33: Int = (piggy2 == null ? this.dir : ((piggy2.cx + piggy2.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1));
        var var44: Int = (var33 >= 0 ? 1 : -1);
        if (this.onDirChange != null && this.dir != var44) {
            this.onDirChange(var44);
        }
        @:bypassAccessor this.dir = var44;
        super.initGfx();
        super.initSprite(Assets.lib.get("atlas/bankGuillains.atlas"), "GuillainKidIdle", 0.5, cast 1, Const.DP_ROOM_MAIN, null, null, null);
        this.spr.get_anim().registerStateAnim("GuillainKidCrying", 2, 0.2, () -> this.crying);
        this.spr.get_anim().registerStateAnim("GuillainKidIdleFlip", 1, 0.2, () -> this.headFlip);
        this.spr.get_anim().registerStateAnim("GuillainKidIdle", 0, 0.2, null);
    }

    public override function onFocus(): Void {
    }

    public function setCrying(): Void {
        this._level.fx.dispShockWave(super.get_headX(), super.get_headY(), 72.0, cast 1, 0.15);
        this.crying = true;
        var la: level.LevelAudio = this._level.lAudio;
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        la.playEventAt((cast loader.loadCache("sfx/npc/bank_piggybank_cry.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
    }

    public override function onGreet(h: en.Hero): Void {
        super.onGreet(h);
        this._level.fx.attackAnnounceFree((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, this);
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        if (!this.cd.fastCheck.exists(520093696)) {
            return;
        }
        var cx2: Float = this.cx;
        var cy2: Float = this.cy;
        var heroCx: Float = this._level.game.hero.cx;
        var heroCy: Float = this._level.game.hero.cy;
        if (Math.sqrt((cx2 - heroCx) * (cx2 - heroCx) + (cy2 - heroCy) * (cy2 - heroCy)) > 9.0) {
            var piggy2: en.inter.PiggyBank = this.piggy;
            var var32: Int = (piggy2 == null ? this.dir : ((piggy2.cx + piggy2.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1));
            var var45: Int = (var32 >= 0 ? 1 : -1);
            if (this.onDirChange != null && this.dir != var45) {
                this.onDirChange(var45);
            }
            @:bypassAccessor this.dir = var45;
            this.headFlip = false;
            return;
        }
        if (!this.crying) {
            var gameHero: en.Hero = this._level.game.hero;
            var var53: Int = (gameHero == null ? this.dir : ((gameHero.cx + gameHero.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1));
            this.headFlip = var53 != this.dir;
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.npc.PiggyBankKid.__eclids;
    }
}
