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
        var cd2: tool.Cooldown;
        var cd3: tool.Cooldown;
        var get2: tool.Cooldown.CdInst;
        var var37: Float;
        var var47: Float;
        var get3: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var cd4: tool.Cooldown;
        var cd5: tool.Cooldown;
        var get4: tool.Cooldown.CdInst;
        var var87: Float;
        var var99: Float;
        var get5: tool.Cooldown.CdInst;
        var cdInst2: tool.Cooldown.CdInst;
        var cd6: tool.Cooldown;
        var cd7: tool.Cooldown;
        var get6: tool.Cooldown.CdInst;
        var var143: Float;
        var var155: Float;
        var get7: tool.Cooldown.CdInst;
        var cdInst3: tool.Cooldown.CdInst;
        var cd8: tool.Cooldown;
        var cd9: tool.Cooldown;
        var get8: tool.Cooldown.CdInst;
        var var199: Float;
        var var211: Float;
        var get9: tool.Cooldown.CdInst;
        var cdInst4: tool.Cooldown.CdInst;
        var cd10: tool.Cooldown;
        var cd11: tool.Cooldown;
        var get10: tool.Cooldown.CdInst;
        var var255: Float;
        var var267: Float;
        var get11: tool.Cooldown.CdInst;
        var cdInst5: tool.Cooldown.CdInst;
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
                        cd4 = this.cd;
                        cd5 = this.cd;
                        get4 = this.cd.fastCheck.get(226492416);
                        if (get4 == null) {
                            var87 = 0.0;
                        } else {
                            var87 = get4.frames;
                        }
                        var99 = Math.ffloor(var87 / this.cd.baseFps * 0.7 * cd5.baseFps * 1000.0) / 1000.0;
                        get5 = cd4.fastCheck.get(226492416);
                        if (get5 == null || !(var99 < get5.frames) || !false) {
                            if (var99 <= 0.0 && get5 != null) {
                                if (get5 != null) {
                                    cd4.cdList.remove(get5);
                                    get5.frames = 0.0;
                                    cd4.fastCheck.remove(get5.k);
                                }
                            } else {
                                if (get5 != null) {
                                    get5.frames = var99;
                                } else {
                                    cdInst2 = new tool.Cooldown.CdInst(226492416, var99);
                                    cd4.fastCheck.set(226492416, cdInst2);
                                    cd4.cdList.push(cdInst2);
                                }
                            }
                        }
                        this.lastSay.hideBg();
                        this.lastSay.tf.set_textColor(16777215);
                    }
                }
            case 1:
                var var128: String = GetText.inlineL113(Lang.t, "DLCP_MARIA_TALK_AFTER_CINE_2", null);
                if (this.life > 0 && !this.destroyed) {
                    super.say(var128, null, null, null);
                    if (this.lastSay != null) {
                        cd6 = this.cd;
                        cd7 = this.cd;
                        get6 = this.cd.fastCheck.get(226492416);
                        if (get6 == null) {
                            var143 = 0.0;
                        } else {
                            var143 = get6.frames;
                        }
                        var155 = Math.ffloor(var143 / this.cd.baseFps * 0.7 * cd7.baseFps * 1000.0) / 1000.0;
                        get7 = cd6.fastCheck.get(226492416);
                        if (get7 == null || !(var155 < get7.frames) || !false) {
                            if (var155 <= 0.0 && get7 != null) {
                                if (get7 != null) {
                                    cd6.cdList.remove(get7);
                                    get7.frames = 0.0;
                                    cd6.fastCheck.remove(get7.k);
                                }
                            } else {
                                if (get7 != null) {
                                    get7.frames = var155;
                                } else {
                                    cdInst3 = new tool.Cooldown.CdInst(226492416, var155);
                                    cd6.fastCheck.set(226492416, cdInst3);
                                    cd6.cdList.push(cdInst3);
                                }
                            }
                        }
                        this.lastSay.hideBg();
                        this.lastSay.tf.set_textColor(16777215);
                    }
                }
            case 2:
                var var184: String = GetText.inlineL113(Lang.t, "DLCP_MARIA_TALK_AFTER_CINE_3", null);
                if (this.life > 0 && !this.destroyed) {
                    super.say(var184, null, null, null);
                    if (this.lastSay != null) {
                        cd8 = this.cd;
                        cd9 = this.cd;
                        get8 = this.cd.fastCheck.get(226492416);
                        if (get8 == null) {
                            var199 = 0.0;
                        } else {
                            var199 = get8.frames;
                        }
                        var211 = Math.ffloor(var199 / this.cd.baseFps * 0.7 * cd9.baseFps * 1000.0) / 1000.0;
                        get9 = cd8.fastCheck.get(226492416);
                        if (get9 == null || !(var211 < get9.frames) || !false) {
                            if (var211 <= 0.0 && get9 != null) {
                                if (get9 != null) {
                                    cd8.cdList.remove(get9);
                                    get9.frames = 0.0;
                                    cd8.fastCheck.remove(get9.k);
                                }
                            } else {
                                if (get9 != null) {
                                    get9.frames = var211;
                                } else {
                                    cdInst4 = new tool.Cooldown.CdInst(226492416, var211);
                                    cd8.fastCheck.set(226492416, cdInst4);
                                    cd8.cdList.push(cdInst4);
                                }
                            }
                        }
                        this.lastSay.hideBg();
                        this.lastSay.tf.set_textColor(16777215);
                    }
                }
            case 3:
                var var240: String = GetText.inlineL113(Lang.t, "DLCP_MARIA_TALK_AFTER_CINE_4", null);
                if (this.life > 0 && !this.destroyed) {
                    super.say(var240, null, null, null);
                    if (this.lastSay != null) {
                        cd10 = this.cd;
                        cd11 = this.cd;
                        get10 = this.cd.fastCheck.get(226492416);
                        if (get10 == null) {
                            var255 = 0.0;
                        } else {
                            var255 = get10.frames;
                        }
                        var267 = Math.ffloor(var255 / this.cd.baseFps * 0.7 * cd11.baseFps * 1000.0) / 1000.0;
                        get11 = cd10.fastCheck.get(226492416);
                        if (get11 == null || !(var267 < get11.frames) || !false) {
                            if (var267 <= 0.0 && get11 != null) {
                                if (get11 != null) {
                                    cd10.cdList.remove(get11);
                                    get11.frames = 0.0;
                                    cd10.fastCheck.remove(get11.k);
                                }
                            } else {
                                if (get11 != null) {
                                    get11.frames = var267;
                                } else {
                                    cdInst5 = new tool.Cooldown.CdInst(226492416, var267);
                                    cd10.fastCheck.set(226492416, cdInst5);
                                    cd10.cdList.push(cdInst5);
                                }
                            }
                        }
                        this.lastSay.hideBg();
                        this.lastSay.tf.set_textColor(16777215);
                    }
                }
            default:
                var var33: String = GetText.inlineL113(Lang.t, "DLCP_MARIA_TALK_AFTER_CINE_5", null);
                if (this.life > 0 && !this.destroyed) {
                    super.say(var33, null, null, null);
                    if (this.lastSay != null) {
                        cd2 = this.cd;
                        cd3 = this.cd;
                        get2 = this.cd.fastCheck.get(226492416);
                        if (get2 == null) {
                            var37 = 0.0;
                        } else {
                            var37 = get2.frames;
                        }
                        var47 = Math.ffloor(var37 / this.cd.baseFps * 0.7 * cd3.baseFps * 1000.0) / 1000.0;
                        get3 = cd2.fastCheck.get(226492416);
                        if (get3 == null || !(var47 < get3.frames) || !false) {
                            if (var47 <= 0.0 && get3 != null) {
                                if (get3 != null) {
                                    cd2.cdList.remove(get3);
                                    get3.frames = 0.0;
                                    cd2.fastCheck.remove(get3.k);
                                }
                            } else {
                                if (get3 != null) {
                                    get3.frames = var47;
                                } else {
                                    cdInst = new tool.Cooldown.CdInst(226492416, var47);
                                    cd2.fastCheck.set(226492416, cdInst);
                                    cd2.cdList.push(cdInst);
                                }
                            }
                        }
                        this.lastSay.hideBg();
                        this.lastSay.tf.set_textColor(16777215);
                    }
                }
        }
    }

    public function onEndCine(): Void {
        var var3: User;
        var var24: User;
        var var30: User;
        var var34: User;
        var var41: User;
        if (this._level == null) {
            var3 = null;
        } else {
            var3 = this._level.game.user;
        }
        var3.story.incNpcProgress(NpcId.Maria);
        if (this._level == null) {
            var24 = null;
        } else {
            var24 = this._level.game.user;
        }
        this.progress = cast(var24.story.getNpcProgress(NpcId.Maria), Int);
        if (this._level == null) {
            var30 = null;
        } else {
            var30 = this._level.game.user;
        }
        var hasRevealedItem2: Bool = var30.itemMeta.hasRevealedItem("Maria");
        if (!hasRevealedItem2) {
            if (this._level == null) {
                var34 = null;
            } else {
                var34 = this._level.game.user;
            }
            var hasUnlockedItem2: Bool = var34.itemMeta.hasUnlockedItem("Maria");
            if (!hasUnlockedItem2) {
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
        var cd2: tool.Cooldown;
        var cd3: tool.Cooldown;
        var get2: tool.Cooldown.CdInst;
        var var19: Float;
        var var38: Float;
        var get3: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        super.onGreet(h);
        var var26: String = GetText.inlineL113(Lang.t, "DLCP_MARIA_GREET_1", null);
        if (this.life > 0 && !this.destroyed) {
            super.say(var26, null, null, null);
            if (this.lastSay != null) {
                cd2 = this.cd;
                cd3 = this.cd;
                get2 = this.cd.fastCheck.get(226492416);
                if (get2 == null) {
                    var19 = 0.0;
                } else {
                    var19 = get2.frames;
                }
                var38 = Math.ffloor(var19 / this.cd.baseFps * 0.7 * cd3.baseFps * 1000.0) / 1000.0;
                get3 = cd2.fastCheck.get(226492416);
                if (get3 == null || !(var38 < get3.frames) || !false) {
                    if (var38 <= 0.0 && get3 != null) {
                        if (get3 != null) {
                            cd2.cdList.remove(get3);
                            get3.frames = 0.0;
                            cd2.fastCheck.remove(get3.k);
                        }
                    } else {
                        if (get3 != null) {
                            get3.frames = var38;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(226492416, var38);
                            cd2.fastCheck.set(226492416, cdInst);
                            cd2.cdList.push(cdInst);
                        }
                    }
                }
                this.lastSay.hideBg();
                this.lastSay.tf.set_textColor(16777215);
            }
        }
    }

    public override function fixedUpdate(): Void {
        var var6: Int;
        super.fixedUpdate();
        var gameHero: en.Hero = this._level.game.hero;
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
