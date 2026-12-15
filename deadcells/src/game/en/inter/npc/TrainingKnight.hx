// This file has been completely decompiled.
package en.inter.npc;

import level.Room;
import libs.RandDeck;
import libs.data.GetText;
import libs.heaps.slib.HSprite;
class TrainingKnight extends en.inter.Npc {
    public static var __clid: Int = hxbit.Serializer.registerClass(en.inter.npc.TrainingKnight);
    public static var __eclids: Array<Int> = [15177, 151, 47977, 38538];

    public var headFlip: Bool;
    public var isInMobsRoom: Bool;

    public function new(lvl: pr.Level, r: Room, isInBossRoom: Null<Bool> = false) {
        this.isInMobsRoom = false;
        this.headFlip = false;
        if (cast(isInBossRoom, Bool)) {
            super(lvl, NpcId.TrainingKnightBoss);
        } else {
            super(lvl, NpcId.TrainingKnight);
        }
        if (r.rTemplate == "TrainingDojoTransition") {
            this.isInMobsRoom = true;
            super.autoPlace(r, "trainingKnightMobs", -1);
        } else {
            var progress2: Int = this.progress;
            switch (progress2) {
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
            this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/npc_speech_knight1.wav", hxd.res.Sound) : hxd.res.Sound));
            this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/npc_speech_knight2.wav", hxd.res.Sound) : hxd.res.Sound));
            this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/npc_speech_knight3.wav", hxd.res.Sound) : hxd.res.Sound));
            this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/npc_speech_knight4.wav", hxd.res.Sound) : hxd.res.Sound));
            this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/npc_speech_knight5.wav", hxd.res.Sound) : hxd.res.Sound));
            this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/npc_speech_knight6.wav", hxd.res.Sound) : hxd.res.Sound));
            this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/npc_speech_knight7.wav", hxd.res.Sound) : hxd.res.Sound));
            this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/npc_speech_knight8.wav", hxd.res.Sound) : hxd.res.Sound));
        } else {
            this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/npc_speech_ghost1.wav", hxd.res.Sound) : hxd.res.Sound));
            this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/npc_speech_ghost2.wav", hxd.res.Sound) : hxd.res.Sound));
            this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/npc_speech_ghost3.wav", hxd.res.Sound) : hxd.res.Sound));
            this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/npc_speech_ghost4.wav", hxd.res.Sound) : hxd.res.Sound));
            this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/npc_speech_ghost5.wav", hxd.res.Sound) : hxd.res.Sound));
            this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/npc_speech_ghost6.wav", hxd.res.Sound) : hxd.res.Sound));
            this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/npc_speech_ghost7.wav", hxd.res.Sound) : hxd.res.Sound));
            this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/npc_speech_ghost8.wav", hxd.res.Sound) : hxd.res.Sound));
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
        var var3: User;
        if (this._level == null) {
            var3 = null;
        } else {
            var3 = this._level.game.user;
        }
        var3.story.incNpcProgress(this.npcId);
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
            gc.cm.__add(() -> gc.heroWalkUntil(this.h, (this.cx + this.xr) * 24.0 + this.dir * 24 * 2.4, -this.dir, 2.0, null), 0, null);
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
            gc1.cm.__add(() -> gc1.heroWalkUntil(this.h, (this.cx + this.xr) * 24.0 + this.dir * 24 * 2.4, -this.dir, 2.0, null), 0, null);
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
        var gc: GameCinematic;
        var gc1: GameCinematic;
        var cd2: tool.Cooldown;
        var var214: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var sentenceIndex: Int;
        var var232: String;
        var cd3: tool.Cooldown;
        var cd4: tool.Cooldown;
        var get3: tool.Cooldown.CdInst;
        var var241: Float;
        var var253: Float;
        var get4: tool.Cooldown.CdInst;
        var cdInst2: tool.Cooldown.CdInst;
        var var280: String;
        var cd5: tool.Cooldown;
        var cd6: tool.Cooldown;
        var get5: tool.Cooldown.CdInst;
        var var295: Float;
        var var307: Float;
        var get6: tool.Cooldown.CdInst;
        var cdInst3: tool.Cooldown.CdInst;
        var var336: String;
        var cd7: tool.Cooldown;
        var cd8: tool.Cooldown;
        var get7: tool.Cooldown.CdInst;
        var var351: Float;
        var var363: Float;
        var get8: tool.Cooldown.CdInst;
        var cdInst4: tool.Cooldown.CdInst;
        var cdInst5: tool.Cooldown.CdInst;
        super.onGreet(h);
        if (this.isInMobsRoom) {
            if (this.progress < 2) {
                this.setHeadFlip(false);
                gc = new GameCinematic();
                gc.cm.__beginNewQueue();
                gc.cm.__add(() -> h.lookAt(this), 0, null);
                gc.cm.__add(() -> this._level.viewport.track(this, null), 0, null);
                gc.cm.__add(function() {}, 400, null);
                gc.cm.__add(() -> gc.heroWalkUntil(h, (this.cx + this.xr) * 24.0 + this.dir * 24 * 2.4, -this.dir, 2.0, null), 0, null);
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
            var progress2: Int = this.progress;
            switch (progress2) {
                case 0:
                    this.setHeadFlip(false);
                    gc1 = new GameCinematic();
                    gc1.cm.__beginNewQueue();
                    gc1.cm.__add(() -> h.lookAt(this), 0, null);
                    gc1.cm.__add(() -> this._level.viewport.track(this, null), 0, null);
                    gc1.cm.__add(function() {}, 400, null);
                    gc1.cm.__add(() -> gc1.heroWalkUntil(h, (this.cx + this.xr) * 24.0 + this.dir * 24 * 2.4, -this.dir, 2.0, null), 0, null);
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
                    cd2 = this.cd;
                    var214 = Math.ffloor(99999.0 * this.cd.baseFps * 1000.0) / 1000.0;
                    get2 = cd2.fastCheck.get(878706688);
                    if (get2 == null || !(var214 < get2.frames) || !false) {
                        if (var214 <= 0.0 && get2 != null) {
                            if (get2 != null) {
                                cd2.cdList.remove(get2);
                                get2.frames = 0.0;
                                cd2.fastCheck.remove(get2.k);
                            }
                        } else {
                            if (get2 != null) {
                                get2.frames = var214;
                            } else {
                                cdInst = new tool.Cooldown.CdInst(878706688, var214);
                                cd2.fastCheck.set(878706688, cdInst);
                                cd2.cdList.push(cdInst);
                            }
                        }
                    }
                case 1, 2:
                    sentenceIndex = Std.random(3);
                    switch (sentenceIndex) {
                        case 0:
                            var232 = GetText.inlineL113(Lang.t, "Hello again! || TutoKnight training room emote", null);
                            if (this.life > 0 && !this.destroyed) {
                                super.say(var232, null, null, null);
                                if (this.lastSay != null) {
                                    cd3 = this.cd;
                                    cd4 = this.cd;
                                    get3 = this.cd.fastCheck.get(226492416);
                                    if (get3 == null) {
                                        var241 = 0.0;
                                    } else {
                                        var241 = get3.frames;
                                    }
                                    var253 = Math.ffloor(var241 / this.cd.baseFps * 0.7 * cd4.baseFps * 1000.0) / 1000.0;
                                    get4 = cd3.fastCheck.get(226492416);
                                    if (get4 == null || !(var253 < get4.frames) || !false) {
                                        if (var253 <= 0.0 && get4 != null) {
                                            if (get4 != null) {
                                                cd3.cdList.remove(get4);
                                                get4.frames = 0.0;
                                                cd3.fastCheck.remove(get4.k);
                                            }
                                        } else {
                                            if (get4 != null) {
                                                get4.frames = var253;
                                            } else {
                                                cdInst2 = new tool.Cooldown.CdInst(226492416, var253);
                                                cd3.fastCheck.set(226492416, cdInst2);
                                                cd3.cdList.push(cdInst2);
                                            }
                                        }
                                    }
                                    this.lastSay.hideBg();
                                    this.lastSay.tf.set_textColor(16777215);
                                }
                            }
                        case 1:
                            var280 = GetText.inlineL113(Lang.t, "It's great to see you invested in your training!", null);
                            if (this.life > 0 && !this.destroyed) {
                                super.say(var280, null, null, null);
                                if (this.lastSay != null) {
                                    cd5 = this.cd;
                                    cd6 = this.cd;
                                    get5 = this.cd.fastCheck.get(226492416);
                                    if (get5 == null) {
                                        var295 = 0.0;
                                    } else {
                                        var295 = get5.frames;
                                    }
                                    var307 = Math.ffloor(var295 / this.cd.baseFps * 0.7 * cd6.baseFps * 1000.0) / 1000.0;
                                    get6 = cd5.fastCheck.get(226492416);
                                    if (get6 == null || !(var307 < get6.frames) || !false) {
                                        if (var307 <= 0.0 && get6 != null) {
                                            if (get6 != null) {
                                                cd5.cdList.remove(get6);
                                                get6.frames = 0.0;
                                                cd5.fastCheck.remove(get6.k);
                                            }
                                        } else {
                                            if (get6 != null) {
                                                get6.frames = var307;
                                            } else {
                                                cdInst3 = new tool.Cooldown.CdInst(226492416, var307);
                                                cd5.fastCheck.set(226492416, cdInst3);
                                                cd5.cdList.push(cdInst3);
                                            }
                                        }
                                    }
                                    this.lastSay.hideBg();
                                    this.lastSay.tf.set_textColor(16777215);
                                }
                            }
                        case 2:
                            var336 = GetText.inlineL113(Lang.t, "No pain, no gain!", null);
                            if (this.life > 0 && !this.destroyed) {
                                super.say(var336, null, null, null);
                                if (this.lastSay != null) {
                                    cd7 = this.cd;
                                    cd8 = this.cd;
                                    get7 = this.cd.fastCheck.get(226492416);
                                    if (get7 == null) {
                                        var351 = 0.0;
                                    } else {
                                        var351 = get7.frames;
                                    }
                                    var363 = Math.ffloor(var351 / this.cd.baseFps * 0.7 * cd8.baseFps * 1000.0) / 1000.0;
                                    get8 = cd7.fastCheck.get(226492416);
                                    if (get8 == null || !(var363 < get8.frames) || !false) {
                                        if (var363 <= 0.0 && get8 != null) {
                                            if (get8 != null) {
                                                cd7.cdList.remove(get8);
                                                get8.frames = 0.0;
                                                cd7.fastCheck.remove(get8.k);
                                            }
                                        } else {
                                            if (get8 != null) {
                                                get8.frames = var363;
                                            } else {
                                                cdInst4 = new tool.Cooldown.CdInst(226492416, var363);
                                                cd7.fastCheck.set(226492416, cdInst4);
                                                cd7.cdList.push(cdInst4);
                                            }
                                        }
                                    }
                                    this.lastSay.hideBg();
                                    this.lastSay.tf.set_textColor(16777215);
                                }
                            }
                    }
            }
        }
        var cd9: tool.Cooldown = this.cd;
        var var397: Float = Math.ffloor(99999.0 * this.cd.baseFps * 1000.0) / 1000.0;
        var get9: tool.Cooldown.CdInst = cd9.fastCheck.get(520093696);
        if (get9 == null || !(var397 < get9.frames) || !false) {
            if (var397 <= 0.0 && get9 != null) {
                if (get9 != null) {
                    cd9.cdList.remove(get9);
                    get9.frames = 0.0;
                    cd9.fastCheck.remove(get9.k);
                }
            } else {
                if (get9 != null) {
                    get9.frames = var397;
                } else {
                    cdInst5 = new tool.Cooldown.CdInst(520093696, var397);
                    cd9.fastCheck.set(520093696, cdInst5);
                    cd9.cdList.push(cdInst5);
                }
            }
        }
    }

    public function setHeadFlip(v: Bool): Void {
        this.headFlip = v;
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        if (this.cd.fastCheck.exists(884998144)) {
            var spr2: HSprite = this.spr;
            var var23: Float = tool.Cooldown.inlineL243(spr2.x, (1.0 + Math.random()) * (Std.random(2) * 2 - 1), this.cd, 884998144);
            spr2.posChanged = true;
            spr2.x = var23;
        }
    }

    public override function fixedUpdate(): Void {
        var var20: Int;
        var var36: Float;
        var var14: Bool;
        super.fixedUpdate();
        var h: en.Hero = this._level.game.hero;
        if (!this._level.game.hasCinematic() && !this.cd.fastCheck.exists(228589568)) {
            var gameHero: en.Hero = this._level.game.hero;
            if (gameHero == null) {
                var20 = this.dir;
            } else {
                var20 = ((gameHero.cx + gameHero.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
            }
            if (var20 != this.dir) {
                var36 = this._level.game.hero.cx - this.cx;
                var14 = (var36 < 0.0 ? -var36 : var36) >= 2.0;
            } else {
                var14 = false;
            }
            this.setHeadFlip(var14);
        }
    }

    public override function getCLID(): Int {
        return en.inter.npc.TrainingKnight.__clid;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.headFlip = false;
        this.isInMobsRoom = false;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.npc.TrainingKnight.__eclids;
    }

    public static function __anon_26415(): Void {
    }

    public static function __anon_26417(): Void {
    }

    public static function __anon_26418(): Void {
    }

    public static function __anon_26420(): Void {
    }

    public static function __anon_26422(): Void {
    }

    public static function __anon_26424(): Void {
    }

    public static function __anon_26426(): Void {
    }

    public static function __anon_26432(): Void {
    }

    public static function __anon_26434(): Void {
    }

    public static function __anon_26435(): Void {
    }

    public static function __anon_26437(): Void {
    }

    public static function __anon_26439(): Void {
    }

    public static function __anon_26441(): Void {
    }

    public static function __anon_26443(): Void {
    }

    public static function __anon_26449(): Void {
    }

    public static function __anon_26451(): Void {
    }

    public static function __anon_26452(): Void {
    }

    public static function __anon_26454(): Void {
    }

    public static function __anon_26456(): Void {
    }

    public static function __anon_26458(): Void {
    }

    public static function __anon_26460(): Void {
    }

    public static function __anon_26462(): Void {
    }

    public static function __anon_26464(): Void {
    }

    public static function __anon_26470(): Void {
    }

    public static function __anon_26472(): Void {
    }

    public static function __anon_26473(): Void {
    }

    public static function __anon_26475(): Void {
    }

    public static function __anon_26477(): Void {
    }

    public static function __anon_26479(): Void {
    }

    public static function __anon_26481(): Void {
    }

    public static function __anon_26483(): Void {
    }

    public static function __anon_26485(): Void {
    }

    public static function __anon_26487(): Void {
    }
}
