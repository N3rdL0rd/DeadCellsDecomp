// This file has been completely decompiled.
package en.inter.npc;

import level.Room;
import libs.RandDeck;
import libs.data.GetText;
import libs.heaps.slib.HSprite;

class TrainingKnight extends en.inter.Npc {
    @:generated public static var __eclids: Array<Int> = [15177, 151, 47977, 38538];

    public var headFlip: Bool = false;
    public var isInMobsRoom: Bool = false;

    public function new(lvl: pr.Level, r: Room, isInBossRoom: Null<Bool> = false) {
        if (cast(isInBossRoom, Bool)) {
            super(lvl, NpcId.TrainingKnightBoss);
        } else {
            super(lvl, NpcId.TrainingKnight);
        }
        if (r.rTemplate == "TrainingDojoTransition") {
            this.isInMobsRoom = true;
            super.autoPlace(r, "trainingKnightMobs", -1);
        } else {
            var progress: Int = this.progress;
            switch (progress) {
                case 0, 1, 2:
                    super.autoPlace(r, "trainingKnightEntrance", -1);
                default:
                    super.autoPlace(r, null, null);
            }
        }
        this.hei = 67.19999999999999;
    }

    public override function initGfx(): Void {
        super.initGfx();
        if (!this.isInMobsRoom) {
            super.initSprite(Assets.lib.get("atlas/knight.atlas"), "npcKnightTrainingRoom", 0.5, cast 1, Const.DP_ROOM_MAIN, null, null, null);
            this.spr.get_anim().registerStateAnim("npcKnightTrainingRoomFlipTalk", 3, 0.4, function(): Bool {
        if (this.cd.fastCheck.exists(228589568)) {
            return this.headFlip;
        }
        return false;
    });
            this.spr.get_anim().registerStateAnim("npcKnightTrainingRoomTalk", 2, 0.4, () -> this.cd.fastCheck.exists(228589568));
            this.spr.get_anim().registerStateAnim("npcKnightTrainingRoomFlip", 1, 0.2, () -> this.headFlip);
            this.spr.get_anim().registerStateAnim("npcKnightTrainingRoom", 0, 0.2, null);
        } else {
            super.initSprite(Assets.lib.get("atlas/ghost.atlas"), "npcGhostIdle", 0.5, cast 1, Const.DP_ROOM_MAIN, null, null, null);
            this.spr.get_anim().registerStateAnim("npcGhostTalk", 1, 0.2, () -> this.cd.fastCheck.exists(228589568));
            this.spr.get_anim().registerStateAnim("npcGhostIdle", 0, 0.2, null);
        }
    }

    public override function initSpeechDeck(): Void {
        this.speechSfxDeck = new RandDeck(null);
        if (!this.isInMobsRoom) {
            this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/npc_speech_knight1.wav", hxd.res.Sound); }) : hxd.res.Sound));
            this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/npc_speech_knight2.wav", hxd.res.Sound); }) : hxd.res.Sound));
            this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/npc_speech_knight3.wav", hxd.res.Sound); }) : hxd.res.Sound));
            this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/npc_speech_knight4.wav", hxd.res.Sound); }) : hxd.res.Sound));
            this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/npc_speech_knight5.wav", hxd.res.Sound); }) : hxd.res.Sound));
            this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/npc_speech_knight6.wav", hxd.res.Sound); }) : hxd.res.Sound));
            this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/npc_speech_knight7.wav", hxd.res.Sound); }) : hxd.res.Sound));
            this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/npc_speech_knight8.wav", hxd.res.Sound); }) : hxd.res.Sound));
        } else {
            this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/npc_speech_ghost1.wav", hxd.res.Sound); }) : hxd.res.Sound));
            this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/npc_speech_ghost2.wav", hxd.res.Sound); }) : hxd.res.Sound));
            this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/npc_speech_ghost3.wav", hxd.res.Sound); }) : hxd.res.Sound));
            this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/npc_speech_ghost4.wav", hxd.res.Sound); }) : hxd.res.Sound));
            this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/npc_speech_ghost5.wav", hxd.res.Sound); }) : hxd.res.Sound));
            this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/npc_speech_ghost6.wav", hxd.res.Sound); }) : hxd.res.Sound));
            this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/npc_speech_ghost7.wav", hxd.res.Sound); }) : hxd.res.Sound));
            this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/npc_speech_ghost8.wav", hxd.res.Sound); }) : hxd.res.Sound));
        }
        this.speechSfxDeck.shuffle();
    }

    public override function onFocus(): Void {
        super.onFocus();
    }

    public function onComplete(): Void {
        this.h.spr.get_anim().stopWithStateAnims();
        super.closeAllSays();
        super.stopTalking();
        this._level.viewport.track(this.h, null);
    }

    public function onCompleteProgress(): Void {
        var user: User = (this._level == null ? null : this._level.game.user);
        user.story.incNpcProgress(this.npcId);
        this.onComplete();
    }

    public override function onActivate(by: en.Hero, lp: Bool): Void {
        super.onActivate(by, lp);
        if (this.isInMobsRoom) {
            this.setHeadFlip(false);
            var gc: GameCinematic = new GameCinematic();
            gc.cm.__beginNewQueue();
            gc.cm.__add(() -> this.h.lookAt(this), 0, null);
            gc.cm.__add(() -> this._level.viewport.track(this, null), 0, null);
            gc.cm.__add(function() {}, 400, null);
            gc.cm.__add(() -> gc.heroWalkUntil(this.h, (this.cx + this.xr) * 24.0 + this.dir * 24 * 2.4, -this.dir, (null : (Void -> Void))), 0, null);
            gc.cm.__add(function() {}, 0, "");
            gc.cm.__add(function() {}, 100, null);
            gc.cm.__add(() -> this.say(GetText.inlineL113(Lang.t, "Pick which monsters you want to fight and press the button. || TutoKnight Training room tuto", null), null, null, null), 0, null);
            gc.cm.__add(function() {}, 0, "");
            gc.cm.__add(() -> this.say(GetText.inlineL113(Lang.t, "You can also select a zone and all the enemies from the room will turn into ones taken from that zone!", null), null, null, null), 0, null);
            gc.cm.__add(function() {}, 0, "");
            gc.cm.__add(() -> this.say(GetText.inlineL113(Lang.t, "Remember: you can't die here. You'll just go back at the entrance.", null), null, null, null), 0, null);
            gc.cm.__add(function() {}, 0, "");
            gc.cm.__add(() -> this.say(GetText.inlineL113(Lang.t, "Give it your all!", null), null, null, null), 0, null);
            gc.cm.__add(function() {}, 0, "");
            gc.cm.__add(() -> this.closeSay(), 0, null);
            gc.cm.__add(() -> this.onComplete(), 0, null);
            gc.cm.__add(function() { gc.destroyed = true; }, 0, null);
            gc.onSkip = this.onComplete;
        } else {
            this.setHeadFlip(false);
            var gc1: GameCinematic = new GameCinematic();
            gc1.cm.__beginNewQueue();
            gc1.cm.__add(() -> this.h.lookAt(this), 0, null);
            gc1.cm.__add(() -> this._level.viewport.track(this, null), 0, null);
            gc1.cm.__add(function() {}, 400, null);
            gc1.cm.__add(() -> gc1.heroWalkUntil(this.h, (this.cx + this.xr) * 24.0 + this.dir * 24 * 2.4, -this.dir, (null : (Void -> Void))), 0, null);
            gc1.cm.__add(function() {}, 0, "");
            gc1.cm.__add(function() {}, 100, null);
            gc1.cm.__add(() -> this.say(GetText.inlineL113(Lang.t, "In case you forgot how my training room works... || TutoKnight training room speech repeat", null), null, null, null), 0, null);
            gc1.cm.__add(function() {}, 0, "");
            gc1.cm.__add(() -> this.say(GetText.inlineL113(Lang.t, "Just pick your gear, choose your mutations and go kill some monsters!", null), null, null, null), 0, null);
            gc1.cm.__add(function() {}, 0, "");
            gc1.cm.__add(() -> this.say(GetText.inlineL113(Lang.t, "Behind the first door, you can fight any monster you have already encountered.", null), null, null, null), 0, null);
            gc1.cm.__add(function() {}, 0, "");
            gc1.cm.__add(() -> this.say(GetText.inlineL113(Lang.t, "There are also big doors at the back of the room, but I don't know where they lead...", null), null, null, null), 0, null);
            gc1.cm.__add(function() {}, 0, "");
            gc1.cm.__add(() -> this.closeSay(), 0, null);
            gc1.cm.__add(() -> this.onComplete(), 0, null);
            gc1.cm.__add(function() { gc1.destroyed = true; }, 0, null);
            gc1.onSkip = this.onComplete;
        }
    }

    public override function onGreet(h: en.Hero): Void {
        super.onGreet(h);
        if (this.isInMobsRoom) {
            if (this.progress < 2) {
                this.setHeadFlip(false);
                var gc: GameCinematic = new GameCinematic();
                gc.cm.__beginNewQueue();
                gc.cm.__add(() -> h.lookAt(this), 0, null);
                gc.cm.__add(() -> this._level.viewport.track(this, null), 0, null);
                gc.cm.__add(function() {}, 400, null);
                gc.cm.__add(() -> gc.heroWalkUntil(h, (this.cx + this.xr) * 24.0 + this.dir * 24 * 2.4, -this.dir, (null : (Void -> Void))), 0, null);
                gc.cm.__add(function() {}, 0, "");
                gc.cm.__add(function() {}, 100, null);
                gc.cm.__add(() -> this.say(GetText.inlineL113(Lang.t, "Hello there! Welcome to the Combat Room! || Ghost training room tuto first time", null), null, null, null), 0, null);
                gc.cm.__add(function() {}, 0, "");
                gc.cm.__add(() -> this.say(GetText.inlineL113(Lang.t, "I'm handling it for my knightly friend. You can call it undead solidarity.", null), null, null, null), 0, null);
                gc.cm.__add(function() {}, 0, "");
                gc.cm.__add(() -> this.say(GetText.inlineL113(Lang.t, "Pick which monsters you want to fight and press the button.", null), null, null, null), 0, null);
                gc.cm.__add(function() {}, 0, "");
                gc.cm.__add(() -> this.say(GetText.inlineL113(Lang.t, "You can even select enemies from a specific zone of the island and instantly fill the room with them!", null), null, null, null), 0, null);
                gc.cm.__add(function() {}, 0, "");
                gc.cm.__add(() -> this.say(GetText.inlineL113(Lang.t, "Oh and don't worry: you can't die here. You'll just go back at the entrance.", null), null, null, null), 0, null);
                gc.cm.__add(function() {}, 0, "");
                gc.cm.__add(() -> this.say(GetText.inlineL113(Lang.t, "Give it your all and train like crazy!", null), null, null, null), 0, null);
                gc.cm.__add(function() {}, 0, "");
                gc.cm.__add(() -> this.closeSay(), 0, null);
                gc.cm.__add(() -> this.onCompleteProgress(), 0, null);
                gc.cm.__add(function() { gc.destroyed = true; }, 0, null);
                gc.onSkip = this.onCompleteProgress;
            }
        } else {
            var progress: Int = this.progress;
            switch (progress) {
                case 0:
                    this.setHeadFlip(false);
                    var gc1: GameCinematic = new GameCinematic();
                    gc1.cm.__beginNewQueue();
                    gc1.cm.__add(() -> h.lookAt(this), 0, null);
                    gc1.cm.__add(() -> this._level.viewport.track(this, null), 0, null);
                    gc1.cm.__add(function() {}, 400, null);
                    gc1.cm.__add(() -> gc1.heroWalkUntil(h, (this.cx + this.xr) * 24.0 + this.dir * 24 * 2.4, -this.dir, (null : (Void -> Void))), 0, null);
                    gc1.cm.__add(function() {}, 0, "");
                    gc1.cm.__add(function() {}, 100, null);
                    gc1.cm.__add(() -> this.say(GetText.inlineL113(Lang.t, "Oh hi there. I'm not dead anymore! || TutoKnight training room tuto first time", null), null, null, null), 0, null);
                    gc1.cm.__add(function() {}, 0, "");
                    gc1.cm.__add(() -> this.say(GetText.inlineL113(Lang.t, "Welcome to my very own training room!", null), null, null, null), 0, null);
                    gc1.cm.__add(function() {}, 0, "");
                    gc1.cm.__add(() -> this.say(GetText.inlineL113(Lang.t, "Just pick your gear, choose your mutations and go kill some monsters!", null), null, null, null), 0, null);
                    gc1.cm.__add(function() {}, 0, "");
                    gc1.cm.__add(() -> this.say(GetText.inlineL113(Lang.t, "Behind the first door, you can fight any monster you have already encountered.", null), null, null, null), 0, null);
                    gc1.cm.__add(function() {}, 0, "");
                    gc1.cm.__add(() -> this.say(GetText.inlineL113(Lang.t, "There are also big doors at the back of the room, but I don't know where they lead...", null), null, null, null), 0, null);
                    gc1.cm.__add(function() {}, 0, "");
                    gc1.cm.__add(() -> this.closeSay(), 0, null);
                    gc1.cm.__add(function() {}, 150, null);
                    gc1.cm.__add(function() { h.spr.get_anim().play("yes", null, null); }, 0, null);
                    gc1.cm.__add(function() {}, 1150, null);
                    gc1.cm.__add(() -> this.onCompleteProgress(), 0, null);
                    gc1.cm.__add(function() { gc1.destroyed = true; }, 0, null);
                    gc1.onSkip = this.onCompleteProgress;
                    this.cd._setS(878706688, 99999.0, false);
                case 1, 2:
                    var sentenceIndex: Int = Std.random(3);
                    switch (sentenceIndex) {
                        case 0:
                            var inlineL113: String = GetText.inlineL113(Lang.t, "Hello again! || TutoKnight training room emote", null);
                            if (this.life > 0 && !this.destroyed) {
                                super.say(inlineL113, null, null, null);
                                if (this.lastSay != null) {
                                    var cd3: tool.Cooldown = this.cd;
                                    var cd4: tool.Cooldown = this.cd;
                                    var get3: tool.Cooldown.ToolCdInst = this.cd.fastCheck.get(226492416);
                                    var frames: Float;
                                    if (get3 == null) {
                                        frames = 0.0;
                                    } else {
                                        frames = get3.frames;
                                    }
                                    cd3._setF(226492416, frames / this.cd.baseFps * 0.7 * cd4.baseFps, false);
                                    this.lastSay.hideBg();
                                    this.lastSay.tf.set_textColor(16777215);
                                }
                            }
                        case 1:
                            var inlineL113_2: String = GetText.inlineL113(Lang.t, "It's great to see you invested in your training!", null);
                            if (this.life > 0 && !this.destroyed) {
                                super.say(inlineL113_2, null, null, null);
                                if (this.lastSay != null) {
                                    var cd5: tool.Cooldown = this.cd;
                                    var cd6: tool.Cooldown = this.cd;
                                    var get5: tool.Cooldown.ToolCdInst = this.cd.fastCheck.get(226492416);
                                    var frames2: Float;
                                    if (get5 == null) {
                                        frames2 = 0.0;
                                    } else {
                                        frames2 = get5.frames;
                                    }
                                    cd5._setF(226492416, frames2 / this.cd.baseFps * 0.7 * cd6.baseFps, false);
                                    this.lastSay.hideBg();
                                    this.lastSay.tf.set_textColor(16777215);
                                }
                            }
                        case 2:
                            var inlineL113_3: String = GetText.inlineL113(Lang.t, "No pain, no gain!", null);
                            if (this.life > 0 && !this.destroyed) {
                                super.say(inlineL113_3, null, null, null);
                                if (this.lastSay != null) {
                                    var cd7: tool.Cooldown = this.cd;
                                    var cd8: tool.Cooldown = this.cd;
                                    var get7: tool.Cooldown.ToolCdInst = this.cd.fastCheck.get(226492416);
                                    var frames3: Float;
                                    if (get7 == null) {
                                        frames3 = 0.0;
                                    } else {
                                        frames3 = get7.frames;
                                    }
                                    cd7._setF(226492416, frames3 / this.cd.baseFps * 0.7 * cd8.baseFps, false);
                                    this.lastSay.hideBg();
                                    this.lastSay.tf.set_textColor(16777215);
                                }
                            }
                    }
            }
        }
        this.cd._setS(520093696, 99999.0, false);
    }

    public function setHeadFlip(v: Bool): Void {
        this.headFlip = v;
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        if (this.cd.fastCheck.exists(884998144)) {
            var spr: HSprite = this.spr;
            var inlineL243: Float = tool.Cooldown.inlineL243(spr.x, (1.0 + Math.random()) * (Std.random(2) * 2 - 1), this.cd, 884998144);
            spr.x = inlineL243;
        }
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        var h: en.Hero = this._level.game.hero;
        if (!this._level.game.hasCinematic() && !this.cd.fastCheck.exists(228589568)) {
            var gameHero: en.Hero = this._level.game.hero;
            var dir: Int = (gameHero == null ? this.dir : ((gameHero.cx + gameHero.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1));
            var flag: Bool;
            if (dir != this.dir) {
                var value: Float;
                value = this._level.game.hero.cx - this.cx;
                flag = (value < 0.0 ? -value : value) >= 2.0;
            } else {
                flag = false;
            }
            this.setHeadFlip(flag);
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.npc.TrainingKnight.__eclids;
    }
}
