// This file has been completely decompiled.
package en.inter.npc;

import level.Room;
import libs.Rand;
import libs.RandDeck;
import libs.data.GetText;

class Maria extends en.inter.Npc {
    @:generated public static var __eclids: Array<Int> = [19054, 151, 47977, 38538];

    public var headFlip: Bool = false;
    public var rseed: Rand;

    public function new(lvl: pr.Level, r: Room) {
        super(lvl, NpcId.Maria);
        super.autoPlace(r, "maria", 1);
        this.radius = 24.0;
        this.hei = 60.0;
        this.dir = 1;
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

    public override function init(): Void {
        var user: User = this.getUser();
        this.progress = cast(user.story.getNpcProgress(NpcId.Maria), Int);
        super.init();
        this.rseed = new Rand(this._level.game.data.gameSeed);
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.initSprite(Assets.lib.get("atlas/maria.atlas"), "mariaIdle", 0.5, cast 1, Const.DP_ROOM_MAIN, null, null, null);
        this.spr.get_anim().registerStateAnim("mariaIdleFlip", 1, 0.2, () -> this.headFlip);
        this.spr.get_anim().registerStateAnim("mariaIdle", 0, 0.2, null);
    }

    public override function onActivate(by: en.Hero, lp: Bool): Void {
        super.onActivate(by, lp);
        if (this.progress > 0) {
            this.talk();
        } else {
            var gc: GameCinematic = new GameCinematic();
            gc.cm.create({
                100;
                this.say(Lang.t._("DLCP_MARIA_TALK_CINE_1"), null, null, null);
                end;
                this.say(Lang.t._("DLCP_MARIA_TALK_CINE_2"), null, null, null);
                end;
                this.say(Lang.t._("DLCP_MARIA_TALK_CINE_3"), null, null, null);
                end;
                this.say(Lang.t._("DLCP_MARIA_TALK_CINE_4"), null, null, null);
                end;
                this.say(Lang.t._("DLCP_MARIA_TALK_CINE_5"), null, null, null);
                end;
                this.closeSay();
                this.onEndCine();
                gc.destroyed = true;
            });
        }
    }

    public function talk(): Void {
        var rseed: Rand = this.rseed;
        var seed: Float = (rseed.seed * 16807.0) % 2147483647.0;
        rseed.seed = seed;
        var randVal: Int = ((Std.int(seed) & 1073741823) : Int) % 5;
        switch (randVal) {
            case 0:
                this.sayAside(Lang.t._("DLCP_MARIA_TALK_AFTER_CINE_1"));
            case 1:
                this.sayAside(Lang.t._("DLCP_MARIA_TALK_AFTER_CINE_2"));
            case 2:
                this.sayAside(Lang.t._("DLCP_MARIA_TALK_AFTER_CINE_3"));
            case 3:
                this.sayAside(Lang.t._("DLCP_MARIA_TALK_AFTER_CINE_4"));
            default:
                this.sayAside(Lang.t._("DLCP_MARIA_TALK_AFTER_CINE_5"));
        }
    }

    public function onEndCine(): Void {
        var user: User = this.getUser();
        user.story.incNpcProgress(NpcId.Maria);
        var user2: User = this.getUser();
        this.progress = cast(user2.story.getNpcProgress(NpcId.Maria), Int);
        var user3: User = this.getUser();
        var hasRevealedItem: Bool = user3.itemMeta.hasRevealedItem("Maria");
        if (!hasRevealedItem) {
            var user4: User = this.getUser();
            var hasUnlockedItem: Bool = user4.itemMeta.hasUnlockedItem("Maria");
            if (!hasUnlockedItem) {
                var user5: User = this.getUser();
                user5.itemMeta.revealItem("Maria", true);
                this._level.game.log.blueprint("Maria", "Always", true, false);
            }
        }
        for (l in this._level.loreManagers) {
            if (Std.is(l, level.lore.MariaRoom)) {
                (cast l : level.lore.MariaRoom).unlockCatExaminable();
            }
        }
    }

    public override function onGreet(h: en.Hero): Void {
        super.onGreet(h);
        this.sayAside(Lang.t._("DLCP_MARIA_GREET_1"));
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        var gameHero: en.Hero = this._level.game.hero;
        var dir: Int = (gameHero == null ? this.dir : ((gameHero.cx + gameHero.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1));
        this.headFlip = dir != this.dir;
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.npc.Maria.__eclids;
    }
}
