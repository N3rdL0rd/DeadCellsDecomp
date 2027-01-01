// This file has been completely decompiled.
package en.inter.npc;

import level.LevelMap;
import level.Room;
import libs.RandDeck;
import libs.data.GetText;

class Fisherfish extends en.inter.Npc {
    @:generated public static var __eclids: Array<Int> = [17239, 151, 47977, 38538];

    public var greetedOnce: Bool = false;
    public var headFlip: Bool = false;

    public function new(lvl: pr.Level, r: Room) {
        super(lvl, NpcId.Fisherfish);
        super.autoPlace(r, "fisher", null);
        this.greetDistance = 8;
        this.radius = 72.0;
        this.hei = 96.0;
        this.requireNoMobAround = false;
    }

    public override function initSpeechDeck(): Void {
        this.speechSfxDeck = new RandDeck(null);
        this.speechSfxDeck.push(hxd.Res.sfx.npc.npc_speech_fisherman1);
        this.speechSfxDeck.push(hxd.Res.sfx.npc.npc_speech_fisherman2);
        this.speechSfxDeck.push(hxd.Res.sfx.npc.npc_speech_fisherman3);
        this.speechSfxDeck.push(hxd.Res.sfx.npc.npc_speech_fisherman4);
        this.speechSfxDeck.push(hxd.Res.sfx.npc.npc_speech_fisherman5);
        this.speechSfxDeck.push(hxd.Res.sfx.npc.npc_speech_fisherman6);
        this.speechSfxDeck.push(hxd.Res.sfx.npc.npc_speech_fisherman7);
        this.speechSfxDeck.push(hxd.Res.sfx.npc.npc_speech_fisherman8);
        this.speechSfxDeck.shuffle();
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.initSprite(Assets.lib.get("atlas/fisherman.atlas"), "fishermanScavengeFood/fishermanScavFood_idle", 0.5, 0.8074, Const.DP_ROOM_MAIN, null, null, null);
        this.spr.get_anim().registerStateAnim("fishermanScavengeFood/fishermanScavFood_talkright", 2, 0.2, () -> this.cd.has("talking"));
        this.spr.get_anim().registerStateAnim("fishermanScavengeFood/fishermanScavFood_talkleft", 3, 0.2, function(): Bool {
        if (this.cd.has("talking")) {
            return this.headFlip;
        }
        return false;
    });
        this.spr.get_anim().registerStateAnim("fishermanScavengeFood/fishermanScavFood_idle", 0, 0.2, null);
        var levelMap: LevelMap = this._level.map;
        var cx: Int = this.cx - 3;
        var cy2: Int = this.cy;
        if (levelMap.hasColl(cx, cy2)) {
            this.dir = -1;
        } else {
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
        super.onActivate(hero, longPress);
        var onComplete: (Void -> Void) = () -> {
        this.closeAllSays();
        hero.spr.get_anim().stopWithStateAnims();
        this._level.viewport.track(hero, null);
        return;
    };
        var gc: GameCinematic = new GameCinematic();
        gc.allowAutoSkipOption = false;
        var fisher = this;
        gc.cm.create({
            this._level.viewport.track(this, null);
            gc.heroWalkUntilEntity(hero, fisher, cast 120, (null : Null<Float>), null);
            end("walk");
        });
        var user: User = this.getUser();
        var npcProgress: Int = cast(user.story.getNpcProgress(fisher.npcId), Int);
        if (npcProgress < 2) {
            gc.cm.chain({
                @:step {
                    var user2: User = this.getUser();
                    user2.story.setNpcProgress(fisher.npcId, 2);
                };
            });
            var user3: User = this.getUser();
            gc.cm.chain({
                if (user3.userStats.getReachedBiomeCount("BoatDock") <= 0) {
                    gc.heroWalkUntil(hero, (fisher.cx - 6 * fisher.dir) * 24, hero.dirTo(fisher), (null : Null<Float>), null);
                    end;
                    100;
                    hero.spr.get_anim().play("hey", null, null).loop(null);
                    500;
                    hero.spr.get_anim().play("heyIdle", null, null);
                    this.say(Lang.t._("Hello! || Fisherman first encounter dialog"), null, null, null);
                    end;
                    this.say(Lang.t._("I heard tales about a dubious yet capable being roaming around the island... I guess you’re the one?"), null, null, null);
                    end;
                    hero.spr.get_anim().play("me", null, null);
                    700;
                    hero.spr.get_anim().play("ohYes", null, null);
                    1000;
                    this.say(Lang.t._("Well no matter what or who you are, you’re stuck in here too, right?"), null, null, null);
                    end;
                } else {
                    hero.spr.get_anim().play("hey", null, null).loop(null);
                    500;
                    hero.spr.get_anim().play("heyIdle", null, null);
                    this.say(Lang.t._("Hey, I know you! || Fisherman first encounter dialog, if the player has seen him in BoatDock"), null, null, null);
                    end;
                    hero.spr.get_anim().play("me", null, null);
                    700;
                    hero.spr.get_anim().play("ohYes", null, null);
                    1000;
                    this.say(Lang.t._("We met on the docks and I..."), null, null, null);
                    end;
                    this.say(Lang.t._("Yeah, sorry about all that impaling, I was only doing my job."), null, null, null);
                    end;
                    this.say(Lang.t._("Anyhow, you’re stuck in here too, right?"), null, null, null);
                    end;
                }
                hero.spr.get_anim().play("yes", null, null);
                500;
                this.say(Lang.t._("I may have an idea to get us out, but I need your help."), null, null, null);
                end;
                this.say(Lang.t._("While I was roaming around the island, looking for a ship decent enough to go across the sea, I discovered an old extinguished lighthouse at the extreme north of the Island."), null, null, null);
                300;
                hero.spr.get_anim().play("idleThink", null, null).play("think", 99999, true);
                end;
                this.say(Lang.t._("It's probably not much, but at least, that’s our best chance."), null, null, null);
                end;
                hero.spr.get_anim().play("determined", null, null);
                this.say(Lang.t._("I will be waiting for you near the Castle, to bring you as close as I can... Unfortunately, the abominations hanging around mean I can’t go very close."), null, null, null);
                end;
                @:step {
                    var dir: Int;
                    if (this == null) {
                        dir = hero.dir;
                    } else {
                        var heroCellX: Float = hero.cx + hero.xr;
                        dir = ((this.cx + this.xr) * 24.0 < heroCellX * 24.0 ? -1 : 1);
                    }
                    hero.dir = -dir;
                };
                gc.heroWalkUntil(hero, (hero.cx + hero.xr) * 24.0 + hero.dir * 1.4 * 24.0, hero.dir, (null : Null<Float>), null);
                end("walk");
                this.say(Lang.t._("Oh, one last thing!"), null, null, null);
                this._level.fx.attackAnnounce(hero);
                150;
                @:step {
                    var dir: Int;
                    if (this == null) {
                        dir = hero.dir;
                    } else {
                        var heroCellX: Float = hero.cx + hero.xr;
                        dir = ((this.cx + this.xr) * 24.0 < heroCellX * 24.0 ? -1 : 1);
                    }
                    hero.dir = dir;
                };
                end;
                this.say(Lang.t._("Michel, one of the old keepers, used to live in the stilt village... Maybe you should pay a visit to his house?"), null, null, null);
                end;
                hero.spr.get_anim().play("yes", null, null).stopOnLastFrame();
                end;
            });
        } else {
            gc.cm.chain({
                this.say(Lang.t._("I will be waiting for you near the Castle, to bring you as close as I can... Unfortunately, the abominations hanging around mean I can’t go very close."), null, null, null);
                end;
                this.say(Lang.t._("Michel, one of the old keepers, used to live in the stilt village... Maybe you should pay a visit to his house?"), null, null, null);
                end;
            });
        }
        gc.cm.chain({
            onComplete();
            gc.destroyed = true;
        });
        gc.onSkip = onComplete;
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        var h = this._level.game.hero;
        if (!this.cd.has("talking")) {
            var facing = if (h == null) this.dir else {
                var x = (this.cx + this.xr) * 24.0;
                (h.cx + h.xr) * 24.0 < x ? -1 : 1;
            };
            this.setHeadFlip(facing != this.dir && { var dx:Float = h.cx - this.cx; (dx < 0 ? -dx : dx) >= 2.0; });
        }
    }

    public function setHeadFlip(v: Bool): Void {
        this.headFlip = v;
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.npc.Fisherfish.__eclids;
    }
}
