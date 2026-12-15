// This file has been completely decompiled.
package en.inter.npc;

import level.LevelMap;
import level.Room;
import libs.RandDeck;
import libs.data.GetText;

class Fisherfish extends en.inter.Npc {
    public static var __clid: Int = hxbit.Serializer.registerClass(en.inter.npc.Fisherfish);
    public static var __eclids: Array<Int> = [17239, 151, 47977, 38538];

    public var greetedOnce: Bool;
    public var headFlip: Bool;

    public function new(lvl: pr.Level, r: Room) {
        this.headFlip = false;
        this.greetedOnce = false;
        super(lvl, NpcId.Fisherfish);
        super.autoPlace(r, "fisher", null);
        this.greetDistance = 8;
        this.radius = 72.0;
        this.hei = 96.0;
        this.requireNoMobAround = false;
    }

    public override function initSpeechDeck(): Void {
        this.speechSfxDeck = new RandDeck(null);
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/npc_speech_fisherman1.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/npc_speech_fisherman2.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/npc_speech_fisherman3.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/npc_speech_fisherman4.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/npc_speech_fisherman5.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/npc_speech_fisherman6.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/npc_speech_fisherman7.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/npc_speech_fisherman8.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.shuffle();
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.initSprite(Assets.lib.get("atlas/fisherman.atlas"), "fishermanScavengeFood/fishermanScavFood_idle", 0.5, 0.8074, Const.DP_ROOM_MAIN, null, null, null);
        this.spr.get_anim().registerStateAnim("fishermanScavengeFood/fishermanScavFood_talkright", 2, 0.2, () -> this.cd.fastCheck.exists(228589568));
        this.spr.get_anim().registerStateAnim("fishermanScavengeFood/fishermanScavFood_talkleft", 3, 0.2, function(): Bool {
        if (this.cd.fastCheck.exists(228589568)) {
            return this.headFlip;
        }
        return false;
    });
        this.spr.get_anim().registerStateAnim("fishermanScavengeFood/fishermanScavFood_idle", 0, 0.2, null);
        var map2: LevelMap = this._level.map;
        var var55: Int = this.cx - 3;
        var cy2: Int = this.cy;
        if (var55 < 0 || var55 >= map2.wid || cy2 < 0 || cy2 >= map2.hei || map2.collisions[var55 + cy2 * map2.wid] & 1 != 0) {
            if (this.onDirChange != null && this.dir != -1) {
                this.onDirChange(-1);
            }
            this.dir = -1;
        } else {
            if (this.onDirChange != null && this.dir != 1) {
                this.onDirChange(1);
            }
            this.dir = 1;
        }
    }

    public override function onGreet(h: en.Hero): Void {
        super.onGreet(h);
        if (!this.greetedOnce) {
            this.greetedOnce = true;
            this.onActivate(h, false);
        }
    }

    public override function onActivate(hero: en.Hero, longPress: Bool): Void {
        var var15: User;
        var var39: User;
        super.onActivate(hero, longPress);
        var onComplete: (Void -> Void) = () -> {
        this.closeAllSays();
        hero.spr.get_anim().stopWithStateAnims();
        this._level.viewport.track(hero, null);
        return;
    };
        var gc: GameCinematic = new GameCinematic();
        gc.allowAutoSkipOption = false;
        gc.cm.__beginNewQueue();
        gc.cm.__add(() -> this._level.viewport.track(this, null), 0, null);
        gc.cm.__add(() -> gc.heroWalkUntilEntity(hero, this, cast 120, 2.0, null), 0, null);
        gc.cm.__add(function() {}, 0, "walk");
        if (this._level == null) {
            var15 = null;
        } else {
            var15 = this._level.game.user;
        }
        var npcProgress: Int = cast(var15.story.getNpcProgress(this.npcId), Int);
        if (npcProgress < 2) {
            gc.cm.__add(() -> {
        var var3: User;
        if (this._level == null) {
            var3 = null;
        } else {
            var3 = this._level.game.user;
        }
        var3.story.setNpcProgress(this.npcId, 2);
        return;
    }, 0, null);
            if (this._level == null) {
                var39 = null;
            } else {
                var39 = this._level.game.user;
            }
            if (var39.userStats.getReachedBiomeCount("BoatDock") <= 0) {
                gc.cm.__add(() -> {
        var var22: Int;
        var var2: GameCinematic = gc;
        var var3: en.Hero = hero;
        var var8: Float = (this.cx - 6 * this.dir) * 24;
        if (this == null) {
            var22 = hero.dir;
        } else {
            var var26: Float = hero.cx + hero.xr;
            var22 = ((this.cx + this.xr) * 24.0 < var26 * 24.0 ? -1 : 1);
        }
        var2.heroWalkUntil(var3, var8, var22, 2.0, null);
        return;
    }, 0, null);
                gc.cm.__add(function() {}, 0, "");
                gc.cm.__add(function() {}, 100, null);
                gc.cm.__add(function() { hero.spr.get_anim().play("hey", null, null).loop(null); }, 0, null);
                gc.cm.__add(function() {}, 500, null);
                gc.cm.__add(function() { hero.spr.get_anim().play("heyIdle", null, null); }, 0, null);
                gc.cm.__add(function() {
        this.say(GetText.inlineL113(Lang.t, "Hello! || Fisherman first encounter dialog", null), null, null, null);
    }, 0, null);
                gc.cm.__add(function() {}, 0, "");
                gc.cm.__add(function() {
        this.say(GetText.inlineL113(Lang.t, "I heard tales about a dubious yet capable being roaming around the island... I guess you’re the one?", null), null, null, null);
    }, 0, null);
                gc.cm.__add(function() {}, 0, "");
                gc.cm.__add(function() { hero.spr.get_anim().play("me", null, null); }, 0, null);
                gc.cm.__add(function() {}, 700, null);
                gc.cm.__add(function() { hero.spr.get_anim().play("ohYes", null, null); }, 0, null);
                gc.cm.__add(function() {}, 1000, null);
                gc.cm.__add(function() {
        this.say(GetText.inlineL113(Lang.t, "Well no matter what or who you are, you’re stuck in here too, right?", null), null, null, null);
    }, 0, null);
                gc.cm.__add(function() {}, 0, "");
            } else {
                gc.cm.__add(function() { hero.spr.get_anim().play("hey", null, null).loop(null); }, 0, null);
                gc.cm.__add(function() {}, 500, null);
                gc.cm.__add(function() { hero.spr.get_anim().play("heyIdle", null, null); }, 0, null);
                gc.cm.__add(function() {
        this.say(GetText.inlineL113(Lang.t, "Hey, I know you! || Fisherman first encounter dialog, if the player has seen him in BoatDock", null), null, null, null);
    }, 0, null);
                gc.cm.__add(function() {}, 0, "");
                gc.cm.__add(function() { hero.spr.get_anim().play("me", null, null); }, 0, null);
                gc.cm.__add(function() {}, 700, null);
                gc.cm.__add(function() { hero.spr.get_anim().play("ohYes", null, null); }, 0, null);
                gc.cm.__add(function() {}, 1000, null);
                gc.cm.__add(function() {
        this.say(GetText.inlineL113(Lang.t, "We met on the docks and I...", null), null, null, null);
    }, 0, null);
                gc.cm.__add(function() {}, 0, "");
                gc.cm.__add(function() {
        this.say(GetText.inlineL113(Lang.t, "Yeah, sorry about all that impaling, I was only doing my job.", null), null, null, null);
    }, 0, null);
                gc.cm.__add(function() {}, 0, "");
                gc.cm.__add(function() {
        this.say(GetText.inlineL113(Lang.t, "Anyhow, you’re stuck in here too, right?", null), null, null, null);
    }, 0, null);
                gc.cm.__add(function() {}, 0, "");
            }
            gc.cm.__add(function() { hero.spr.get_anim().play("yes", null, null); }, 0, null);
            gc.cm.__add(function() {}, 500, null);
            gc.cm.__add(function() {
        this.say(GetText.inlineL113(Lang.t, "I may have an idea to get us out, but I need your help.", null), null, null, null);
    }, 0, null);
            gc.cm.__add(function() {}, 0, "");
            gc.cm.__add(function() {
        this.say(GetText.inlineL113(Lang.t, "While I was roaming around the island, looking for a ship decent enough to go across the sea, I discovered an old extinguished lighthouse at the extreme north of the Island.", null), null, null, null);
    }, 0, null);
            gc.cm.__add(function() {}, 300, null);
            gc.cm.__add(function() { hero.spr.get_anim().play("idleThink", null, null).play("think", 99999, true); }, 0, null);
            gc.cm.__add(function() {}, 0, "");
            gc.cm.__add(function() {
        this.say(GetText.inlineL113(Lang.t, "It's probably not much, but at least, that’s our best chance.", null), null, null, null);
    }, 0, null);
            gc.cm.__add(function() {}, 0, "");
            gc.cm.__add(function() { hero.spr.get_anim().play("determined", null, null); }, 0, null);
            gc.cm.__add(function() {
        this.say(GetText.inlineL113(Lang.t, "I will be waiting for you near the Castle, to bring you as close as I can... Unfortunately, the abominations hanging around mean I can’t go very close.", null), null, null, null);
    }, 0, null);
            gc.cm.__add(function() {}, 0, "");
            gc.cm.__add(() -> {
        var var1: Int;
        if (this == null) {
            var1 = hero.dir;
        } else {
            var var13: Float = hero.cx + hero.xr;
            var1 = ((this.cx + this.xr) * 24.0 < var13 * 24.0 ? -1 : 1);
        }
        var var24: Int = (-var1 >= 0 ? 1 : -1);
        if (hero.onDirChange != null && hero.dir != var24) {
            hero.onDirChange(var24);
        }
        hero.dir = var24;
        return;
    }, 0, null);
            gc.cm.__add(() -> gc.heroWalkUntil(hero, (hero.cx + hero.xr) * 24.0 + hero.dir * 1.4 * 24.0, hero.dir, 2.0, null), 0, null);
            gc.cm.__add(function() {}, 0, "walk");
            gc.cm.__add(function() {
        this.say(GetText.inlineL113(Lang.t, "Oh, one last thing!", null), null, null, null);
    }, 0, null);
            gc.cm.__add(() -> this._level.fx.attackAnnounce(hero), 0, null);
            gc.cm.__add(function() {}, 150, null);
            gc.cm.__add(() -> {
        var var1: Int;
        if (this == null) {
            var1 = hero.dir;
        } else {
            var var13: Float = hero.cx + hero.xr;
            var1 = ((this.cx + this.xr) * 24.0 < var13 * 24.0 ? -1 : 1);
        }
        var var23: Int = (var1 >= 0 ? 1 : -1);
        if (hero.onDirChange != null && hero.dir != var23) {
            hero.onDirChange(var23);
        }
        hero.dir = var23;
        return;
    }, 0, null);
            gc.cm.__add(function() {}, 0, "");
            gc.cm.__add(function() {
        this.say(GetText.inlineL113(Lang.t, "Michel, one of the old keepers, used to live in the stilt village... Maybe you should pay a visit to his house?", null), null, null, null);
    }, 0, null);
            gc.cm.__add(function() {}, 0, "");
            gc.cm.__add(function() { hero.spr.get_anim().play("yes", null, null).stopOnLastFrame(); }, 0, null);
            gc.cm.__add(function() {}, 0, "");
        } else {
            gc.cm.__add(function() {
        this.say(GetText.inlineL113(Lang.t, "I will be waiting for you near the Castle, to bring you as close as I can... Unfortunately, the abominations hanging around mean I can’t go very close.", null), null, null, null);
    }, 0, null);
            gc.cm.__add(function() {}, 0, "");
            gc.cm.__add(function() {
        this.say(GetText.inlineL113(Lang.t, "Michel, one of the old keepers, used to live in the stilt village... Maybe you should pay a visit to his house?", null), null, null, null);
    }, 0, null);
            gc.cm.__add(function() {}, 0, "");
        }
        gc.cm.__add(() -> onComplete(), 0, null);
        gc.cm.__add(function() { gc.destroyed = true; }, 0, null);
        gc.onSkip = onComplete;
    }

    public override function fixedUpdate(): Void {
        var var14: Int;
        var var27: Float;
        var var13: Bool;
        super.fixedUpdate();
        var h: en.Hero = this._level.game.hero;
        if (!this.cd.fastCheck.exists(228589568)) {
            if (h == null) {
                var14 = this.dir;
            } else {
                var14 = ((h.cx + h.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
            }
            if (var14 != this.dir) {
                var27 = h.cx - this.cx;
                var13 = (var27 < 0.0 ? -var27 : var27) >= 2.0;
            } else {
                var13 = false;
            }
            this.setHeadFlip(var13);
        }
    }

    public function setHeadFlip(v: Bool): Void {
        this.headFlip = v;
    }

    public override function getCLID(): Int {
        return en.inter.npc.Fisherfish.__clid;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.greetedOnce = false;
        this.headFlip = false;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.npc.Fisherfish.__eclids;
    }

    public static function __anon_25583(): Void {
    }

    public static function __anon_25586(): Void {
    }

    public static function __anon_25587(): Void {
    }

    public static function __anon_25589(): Void {
    }

    public static function __anon_25592(): Void {
    }

    public static function __anon_25594(): Void {
    }

    public static function __anon_25596(): Void {
    }

    public static function __anon_25598(): Void {
    }

    public static function __anon_25600(): Void {
    }

    public static function __anon_25602(): Void {
    }

    public static function __anon_25605(): Void {
    }

    public static function __anon_25607(): Void {
    }

    public static function __anon_25609(): Void {
    }

    public static function __anon_25611(): Void {
    }

    public static function __anon_25613(): Void {
    }

    public static function __anon_25615(): Void {
    }

    public static function __anon_25617(): Void {
    }

    public static function __anon_25619(): Void {
    }

    public static function __anon_25621(): Void {
    }

    public static function __anon_25623(): Void {
    }

    public static function __anon_25625(): Void {
    }

    public static function __anon_25628(): Void {
    }

    public static function __anon_25631(): Void {
    }

    public static function __anon_25634(): Void {
    }

    public static function __anon_25636(): Void {
    }

    public static function __anon_25638(): Void {
    }

    public static function __anon_25640(): Void {
    }

    public static function __anon_25642(): Void {
    }

    public static function __anon_25644(): Void {
    }
}
