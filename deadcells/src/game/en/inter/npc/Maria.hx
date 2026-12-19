// This file has been completely decompiled.
package en.inter.npc;

import level.Room;
import libs.Rand;
import libs.RandDeck;
import libs.data.GetText;
class Maria extends en.inter.Npc {
    public static var __clid: Int = hxbit.Serializer.registerClass(en.inter.npc.Maria);
    public static var __eclids: Array<Int> = [19054, 151, 47977, 38538];

    public var headFlip: Bool;
    public var rseed: Rand;

    public function new(lvl: pr.Level, r: Room) {
        this.headFlip = false;
        super(lvl, NpcId.Maria);
        super.autoPlace(r, "maria", 1);
        this.radius = 24.0;
        this.hei = 60.0;
        if (this.onDirChange != null && this.dir != 1) {
            this.onDirChange(1);
        }
        this.dir = 1;
    }

    public override function initSpeechDeck(): Void {
        this.speechSfxDeck = new RandDeck(null);
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/npc_speech_lady1.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/npc_speech_lady2.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/npc_speech_lady3.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/npc_speech_lady4.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/npc_speech_lady5.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/npc_speech_lady6.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/npc_speech_lady7.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/npc_speech_lady8.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.shuffle();
    }

    public override function init(): Void {
        var var3: User;
        if (this._level == null) {
            var3 = null;
        } else {
            var3 = this._level.game.user;
        }
        this.progress = cast(var3.story.getNpcProgress(NpcId.Maria), Int);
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
            gc.cm.__beginNewQueue();
            gc.cm.__add(function() {}, 100, null);
            gc.cm.__add(() -> this.say(GetText.inlineL113(Lang.t, "DLCP_MARIA_TALK_CINE_1", null), null, null, null), 0, null);
            gc.cm.__add(function() {}, 0, "");
            gc.cm.__add(() -> this.say(GetText.inlineL113(Lang.t, "DLCP_MARIA_TALK_CINE_2", null), null, null, null), 0, null);
            gc.cm.__add(function() {}, 0, "");
            gc.cm.__add(() -> this.say(GetText.inlineL113(Lang.t, "DLCP_MARIA_TALK_CINE_3", null), null, null, null), 0, null);
            gc.cm.__add(function() {}, 0, "");
            gc.cm.__add(() -> this.say(GetText.inlineL113(Lang.t, "DLCP_MARIA_TALK_CINE_4", null), null, null, null), 0, null);
            gc.cm.__add(function() {}, 0, "");
            gc.cm.__add(() -> this.say(GetText.inlineL113(Lang.t, "DLCP_MARIA_TALK_CINE_5", null), null, null, null), 0, null);
            gc.cm.__add(function() {}, 0, "");
            gc.cm.__add(() -> this.closeSay(), 0, null);
            gc.cm.__add(() -> this.onEndCine(), 0, null);
            gc.cm.__add(function() { gc.destroyed = true; }, 0, null);
        }
    }

    public function talk(): Void {
        var rseed2: Rand = this.rseed;
        var var30: Float = (rseed2.seed * 16807.0) % 2147483647.0;
        rseed2.seed = var30;
        var randVal: Int = ((Std.int(var30) & 1073741823) : Int) % 5;
        switch (randVal) {
            case 0:
                var var72: String = GetText.inlineL113(Lang.t, "DLCP_MARIA_TALK_AFTER_CINE_1", null);
                if (this.life > 0 && !this.destroyed) {
                    super.say(var72, null, null, null);
                    if (this.lastSay != null) {
                        var cd4: tool.Cooldown;
                        cd4 = this.cd;
                        var cd5: tool.Cooldown;
                        cd5 = this.cd;
                        var get4: tool.Cooldown.CdInst;
                        get4 = this.cd.fastCheck.get(226492416);
                        var var87: Float;
                        if (get4 == null) {
                            var87 = 0.0;
                        } else {
                            var87 = get4.frames;
                        }
                        cd4._setF(226492416, var87 / this.cd.baseFps * 0.7 * cd5.baseFps, false);
                        this.lastSay.hideBg();
                        this.lastSay.tf.set_textColor(16777215);
                    }
                }
            case 1:
                var var128: String = GetText.inlineL113(Lang.t, "DLCP_MARIA_TALK_AFTER_CINE_2", null);
                if (this.life > 0 && !this.destroyed) {
                    super.say(var128, null, null, null);
                    if (this.lastSay != null) {
                        var cd6: tool.Cooldown;
                        cd6 = this.cd;
                        var cd7: tool.Cooldown;
                        cd7 = this.cd;
                        var get6: tool.Cooldown.CdInst;
                        get6 = this.cd.fastCheck.get(226492416);
                        var var143: Float;
                        if (get6 == null) {
                            var143 = 0.0;
                        } else {
                            var143 = get6.frames;
                        }
                        cd6._setF(226492416, var143 / this.cd.baseFps * 0.7 * cd7.baseFps, false);
                        this.lastSay.hideBg();
                        this.lastSay.tf.set_textColor(16777215);
                    }
                }
            case 2:
                var var184: String = GetText.inlineL113(Lang.t, "DLCP_MARIA_TALK_AFTER_CINE_3", null);
                if (this.life > 0 && !this.destroyed) {
                    super.say(var184, null, null, null);
                    if (this.lastSay != null) {
                        var cd8: tool.Cooldown;
                        cd8 = this.cd;
                        var cd9: tool.Cooldown;
                        cd9 = this.cd;
                        var get8: tool.Cooldown.CdInst;
                        get8 = this.cd.fastCheck.get(226492416);
                        var var199: Float;
                        if (get8 == null) {
                            var199 = 0.0;
                        } else {
                            var199 = get8.frames;
                        }
                        cd8._setF(226492416, var199 / this.cd.baseFps * 0.7 * cd9.baseFps, false);
                        this.lastSay.hideBg();
                        this.lastSay.tf.set_textColor(16777215);
                    }
                }
            case 3:
                var var240: String = GetText.inlineL113(Lang.t, "DLCP_MARIA_TALK_AFTER_CINE_4", null);
                if (this.life > 0 && !this.destroyed) {
                    super.say(var240, null, null, null);
                    if (this.lastSay != null) {
                        var cd10: tool.Cooldown;
                        cd10 = this.cd;
                        var cd11: tool.Cooldown;
                        cd11 = this.cd;
                        var get10: tool.Cooldown.CdInst;
                        get10 = this.cd.fastCheck.get(226492416);
                        var var255: Float;
                        if (get10 == null) {
                            var255 = 0.0;
                        } else {
                            var255 = get10.frames;
                        }
                        cd10._setF(226492416, var255 / this.cd.baseFps * 0.7 * cd11.baseFps, false);
                        this.lastSay.hideBg();
                        this.lastSay.tf.set_textColor(16777215);
                    }
                }
            default:
                var var33: String = GetText.inlineL113(Lang.t, "DLCP_MARIA_TALK_AFTER_CINE_5", null);
                if (this.life > 0 && !this.destroyed) {
                    super.say(var33, null, null, null);
                    if (this.lastSay != null) {
                        var cd2: tool.Cooldown;
                        cd2 = this.cd;
                        var cd3: tool.Cooldown;
                        cd3 = this.cd;
                        var get2: tool.Cooldown.CdInst;
                        get2 = this.cd.fastCheck.get(226492416);
                        var var37: Float;
                        if (get2 == null) {
                            var37 = 0.0;
                        } else {
                            var37 = get2.frames;
                        }
                        cd2._setF(226492416, var37 / this.cd.baseFps * 0.7 * cd3.baseFps, false);
                        this.lastSay.hideBg();
                        this.lastSay.tf.set_textColor(16777215);
                    }
                }
        }
    }

    public function onEndCine(): Void {
        var var3: User;
        if (this._level == null) {
            var3 = null;
        } else {
            var3 = this._level.game.user;
        }
        var3.story.incNpcProgress(NpcId.Maria);
        var var24: User;
        if (this._level == null) {
            var24 = null;
        } else {
            var24 = this._level.game.user;
        }
        this.progress = cast(var24.story.getNpcProgress(NpcId.Maria), Int);
        var var30: User;
        if (this._level == null) {
            var30 = null;
        } else {
            var30 = this._level.game.user;
        }
        var hasRevealedItem2: Bool = var30.itemMeta.hasRevealedItem("Maria");
        if (!hasRevealedItem2) {
            var var34: User;
            if (this._level == null) {
                var34 = null;
            } else {
                var34 = this._level.game.user;
            }
            var hasUnlockedItem2: Bool = var34.itemMeta.hasUnlockedItem("Maria");
            if (!hasUnlockedItem2) {
                var var41: User;
                if (this._level == null) {
                    var41 = null;
                } else {
                    var41 = this._level.game.user;
                }
                var41.itemMeta.revealItem("Maria", true);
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
        var var26: String = GetText.inlineL113(Lang.t, "DLCP_MARIA_GREET_1", null);
        if (this.life > 0 && !this.destroyed) {
            super.say(var26, null, null, null);
            if (this.lastSay != null) {
                var cd2: tool.Cooldown;
                cd2 = this.cd;
                var cd3: tool.Cooldown;
                cd3 = this.cd;
                var get2: tool.Cooldown.CdInst;
                get2 = this.cd.fastCheck.get(226492416);
                var var19: Float;
                if (get2 == null) {
                    var19 = 0.0;
                } else {
                    var19 = get2.frames;
                }
                cd2._setF(226492416, var19 / this.cd.baseFps * 0.7 * cd3.baseFps, false);
                this.lastSay.hideBg();
                this.lastSay.tf.set_textColor(16777215);
            }
        }
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        var gameHero: en.Hero = this._level.game.hero;
        var var6: Int;
        if (gameHero == null) {
            var6 = this.dir;
        } else {
            var6 = ((gameHero.cx + gameHero.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
        }
        this.headFlip = var6 != this.dir;
    }

    public override function getCLID(): Int {
        return en.inter.npc.Maria.__clid;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.headFlip = false;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.npc.Maria.__eclids;
    }

    public static function __anon_25928(): Void {
    }

    public static function __anon_25930(): Void {
    }

    public static function __anon_25932(): Void {
    }

    public static function __anon_25934(): Void {
    }

    public static function __anon_25936(): Void {
    }

    public static function __anon_25938(): Void {
    }
}
