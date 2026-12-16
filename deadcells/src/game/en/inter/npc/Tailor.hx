// This file has been completely decompiled.
package en.inter.npc;

import level.LevelMap;
import level.LevelTypes.SpotFlags;
import level.Room;
import en.inter.Skinner;
import libs.RandDeck;
import libs.data.GetText;
import libs.heaps.slib.AnimManager;
import tool.Cooldown.__ClosureCtx_11443;
import tool.Cooldown.__ClosureCtx_11449;
import tool.Cooldown.Weapon;
import en.Active;
class Tailor extends en.inter.Npc {
    public static var __clid: Int = hxbit.Serializer.registerClass(en.inter.npc.Tailor);
    public static var __eclids: Array<Int> = [21542, 151, 47977, 38538];

    public var headFlip: Bool;
    public var daughter: en.inter.npc.TailorDaughter;

    public function new(lvl: pr.Level, r: Room) {
        this.headFlip = false;
        super(lvl, NpcId.Tailor);
        super.autoPlace(r, "tailor", null);
        this.hei = 72.0;
        if (this.onDirChange != null && this.dir != -1) {
            this.onDirChange(-1);
        }
        this.dir = -1;
        if (this.progress > 0) {
            var tailorDaughter: en.inter.npc.TailorDaughter = new en.inter.npc.TailorDaughter(this._level, r);
            tailorDaughter.init();
            this.daughter = tailorDaughter;
        }
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.initSprite(Assets.lib.get("atlas/taylor.atlas"), "taylorIdle", 0.5, cast 1, Const.DP_ROOM_MAIN, null, null, null);
        this.spr.get_anim().registerStateAnim("taylorTalkFlip", 3, 0.25, function(): Bool {
        if (this.cd.fastCheck.exists(228589568)) {
            return this.headFlip;
        }
        return false;
    });
        this.spr.get_anim().registerStateAnim("taylorTalk", 2, 0.25, () -> this.cd.fastCheck.exists(228589568));
        this.spr.get_anim().registerStateAnim("taylorIdleFlip", 1, 0.25, () -> this.headFlip);
        this.spr.get_anim().registerStateAnim("taylorIdle", 0, 0.25, null);
        Assets.lib.get("atlas/heroSkins.atlas");
    }

    public function setHeadFlip(v: Bool): Void {
        this.headFlip = v;
    }

    public override function initSpeechDeck(): Void {
        this.speechSfxDeck = new RandDeck(null);
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/npc_speech_taylor1.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/npc_speech_taylor2.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/npc_speech_taylor3.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/npc_speech_taylor4.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/npc_speech_taylor5.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/npc_speech_taylor6.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/npc_speech_taylor7.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/npc_speech_taylor8.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.shuffle();
    }

    public override function onActivate(by: en.Hero, lp: Bool): Void {
        var var17: Room;
        var var18: LevelMap;
        var var19: Room;
        var var52: LevelMap;
        var var28: User;
        var countUnlockedSkin2: Int;
        var gc1: GameCinematic;
        var var219: User;
        var gc2: GameCinematic;
        super.onActivate(by, lp);
        var hero: en.Hero = by;
        var skinner: Skinner = (pr.Level.inlineL41(this._level.entitiesByClass, 29558) : Array<Dynamic>)[0];
        if (this.progress == 0) {
            for (fe in (cast pr.Level.inlineL41(this._level.entitiesByClass, 8781) : Array<en.FocusEntity>)) {
                if (fe._level == null) {
                    var17 = null;
                } else {
                    if (fe._level == null) {
                        var18 = null;
                    } else {
                        var18 = fe._level.map;
                    }
                    var17 = var18.getRoomAt(fe.cx, fe.cy);
                }
                if (skinner._level == null) {
                    var19 = null;
                } else {
                    if (skinner._level == null) {
                        var52 = null;
                    } else {
                        var52 = skinner._level.map;
                    }
                    var19 = var52.getRoomAt(skinner.cx, skinner.cy);
                }
                if (var17 == var19) {
                    fe.isActive = false;
                }
            }
            var gc: GameCinematic = new GameCinematic();
            gc.cm.__beginNewQueue();
            gc.cm.__add(function() {}, 300, null);
            gc.cm.__add(function() { hero.spr.get_anim().play("what", null, null); }, 0, null);
            gc.cm.__add(() -> this._level.fx.attackAnnounce(hero), 0, null);
            gc.cm.__add(() -> __anon_26312(__ClosureCtx_11443.Ctx(gc, this)), 0, null);
            gc.cm.__add(() -> __anon_26314(__ClosureCtx_11443.Ctx(gc, this)), 0, null);
            gc.cm.__add(function() {}, 0, "");
            gc.cm.__add(() -> this.closeAllSays(), 0, null);
            gc.cm.__add(() -> this.say(GetText.inlineL113(Lang.t, "Approchez, approchez je vais pas vous couper...", null), null, null, null), 0, null);
            gc.cm.__add(function() {}, 0, "");
            gc.cm.__add(() -> this.closeAllSays(), 0, null);
            gc.cm.__add(() -> gc.heroWalkUntilEntity(hero, this, cast 96, 2.0, null), 0, null);
            gc.cm.__add(function() {}, 0, "walk");
            gc.cm.__add(() -> this.say(GetText.inlineL113(Lang.t, "Je suis le Tailleur. Grâce à moi, vous pourrez changer de style, juste derrière, là.", null), null, null, null), 0, null);
            gc.cm.__add(function() {}, 0, "");
            gc.cm.__add(() -> this.closeAllSays(), 0, null);
            gc.cm.__add(() -> this.setHeadFlip(true), 0, null);
            gc.cm.__add(() -> this._level.viewport.goTo((skinner.cx + skinner.xr) * 24.0, (skinner.cy + skinner.yr) * 24.0 - skinner.hei * 0.5 - 100.0, null), 0, null);
            gc.cm.__add(function() {}, 2000, null);
            gc.cm.__add(() -> this.say(GetText.inlineL113(Lang.t, "J'ai passé un... marché dirons nous, avec notre \"ami\" commun le Collecteur.", null), null, null, null), 0, null);
            gc.cm.__add(function() {}, 0, "");
            gc.cm.__add(() -> this.setHeadFlip(false), 0, null);
            gc.cm.__add(() -> this._level.viewport.track(this, null), 0, null);
            gc.cm.__add(() -> this.say(GetText.inlineL113(Lang.t, "Vous lui apportez des schémas de tenue, et je vous les confectionne !", null), null, null, null), 0, null);
            gc.cm.__add(function() {}, 0, "");
            gc.cm.__add(() -> this.closeAllSays(), 0, null);
            gc.cm.__add(function() { this.h.spr.get_anim().play("ohYes", null, null); }, 0, null);
            gc.cm.__add(function() {}, 1000, null);
            gc.cm.__add(() -> this.onComplete(), 0, null);
            gc.cm.__add(function() { gc.destroyed = true; }, 0, null);
            gc.onSkip = this.onComplete;
        } else {
            if (this.progress == 1) {
                if (this._level == null) {
                    var28 = null;
                } else {
                    var28 = this._level.game.user;
                }
                countUnlockedSkin2 = var28.countUnlockedSkin();
                if (countUnlockedSkin2 > 15) {
                    gc1 = new GameCinematic();
                    gc1.cm.__beginNewQueue();
                    gc1.cm.__add(() -> this._level.viewport.track(this, null), 0, null);
                    gc1.cm.__add(() -> this.closeAllSays(), 0, null);
                    gc1.cm.__add(() -> this.say(GetText.inlineL113(Lang.t, "U34_UNLOCK_SCISSOR_CINE_1", null), null, null, null), 0, null);
                    gc1.cm.__add(function() {}, 0, "");
                    gc1.cm.__add(() -> this.say(GetText.inlineL113(Lang.t, "U34_UNLOCK_SCISSOR_CINE_2", null), null, null, null), 0, null);
                    gc1.cm.__add(function() {}, 0, "");
                    gc1.cm.__add(() -> this.closeAllSays(), 0, null);
                    gc1.cm.__add(() -> this.onComplete(), 0, null);
                    gc1.cm.__add(function() { gc1.destroyed = true; }, 0, null);
                    gc1.onSkip = this.onComplete;
                } else {
                    if (this.progress == 2) {
                        if (this._level == null) {
                            var219 = null;
                        } else {
                            var219 = this._level.game.user;
                        }
                        if (var219.countUnlockedSkin() > 50 && this.daughter != null) {
                            gc2 = new GameCinematic();
                            gc2.cm.__beginNewQueue();
                            gc2.cm.__add(() -> this._level.viewport.track(this, null), 0, null);
                            gc2.cm.__add(() -> __anon_26350(__ClosureCtx_11449.Ctx(by, this, gc2)), 0, null);
                            gc2.cm.__add(function() {}, 0, "");
                            gc2.cm.__add(function() {
        var arg0Daughter: en.inter.npc.TailorDaughter = this.daughter;
        if (arg0Daughter.onDirChange != null && arg0Daughter.dir != 1) {
            arg0Daughter.onDirChange(1);
        }
        arg0Daughter.dir = 1;
    }, 0, null);
                            gc2.cm.__add(() -> this.closeAllSays(), 0, null);
                            gc2.cm.__add(() -> this.daughter.say(GetText.inlineL113(Lang.t, "U34_UNLOCK_COMB_CINE_1", null), null, null, null), 0, null);
                            gc2.cm.__add(function() {}, 0, "");
                            gc2.cm.__add(() -> this.daughter.say(GetText.inlineL113(Lang.t, "U34_UNLOCK_COMB_CINE_2", null), null, null, null), 0, null);
                            gc2.cm.__add(function() {}, 0, "");
                            gc2.cm.__add(() -> this.daughter.say(GetText.inlineL113(Lang.t, "U34_UNLOCK_COMB_CINE_3", null), null, null, null), 0, null);
                            gc2.cm.__add(function() {}, 0, "");
                            gc2.cm.__add(() -> this.closeAllSays(), 0, null);
                            gc2.cm.__add(() -> this.onComplete(), 0, null);
                            gc2.cm.__add(() -> __anon_26362(gc2), 0, null);
                            gc2.onSkip = this.onComplete;
                        }
                    }
                }
            } else {
                if (this.progress == 2) {
                    if (this._level == null) {
                        var219 = null;
                    } else {
                        var219 = this._level.game.user;
                    }
                    if (var219.countUnlockedSkin() > 50 && this.daughter != null) {
                        gc2 = new GameCinematic();
                        gc2.cm.__beginNewQueue();
                        gc2.cm.__add(() -> this._level.viewport.track(this, null), 0, null);
                        gc2.cm.__add(() -> __anon_26350(__ClosureCtx_11449.Ctx(by, this, gc2)), 0, null);
                        gc2.cm.__add(function() {}, 0, "");
                        gc2.cm.__add(function() {
        var arg0Daughter: en.inter.npc.TailorDaughter = this.daughter;
        if (arg0Daughter.onDirChange != null && arg0Daughter.dir != 1) {
            arg0Daughter.onDirChange(1);
        }
        arg0Daughter.dir = 1;
    }, 0, null);
                        gc2.cm.__add(() -> this.closeAllSays(), 0, null);
                        gc2.cm.__add(() -> this.daughter.say(GetText.inlineL113(Lang.t, "U34_UNLOCK_COMB_CINE_1", null), null, null, null), 0, null);
                        gc2.cm.__add(function() {}, 0, "");
                        gc2.cm.__add(() -> this.daughter.say(GetText.inlineL113(Lang.t, "U34_UNLOCK_COMB_CINE_2", null), null, null, null), 0, null);
                        gc2.cm.__add(function() {}, 0, "");
                        gc2.cm.__add(() -> this.daughter.say(GetText.inlineL113(Lang.t, "U34_UNLOCK_COMB_CINE_3", null), null, null, null), 0, null);
                        gc2.cm.__add(function() {}, 0, "");
                        gc2.cm.__add(() -> this.closeAllSays(), 0, null);
                        gc2.cm.__add(() -> this.onComplete(), 0, null);
                        gc2.cm.__add(function() { gc2.destroyed = true; }, 0, null);
                        gc2.onSkip = this.onComplete;
                    }
                }
            }
        }
    }

    public function dance(): Void {
        var cd2: tool.Cooldown;
        var cd3: tool.Cooldown;
        var get2: tool.Cooldown.CdInst;
        var var26: Float;
        var var84: Float;
        var get3: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        super.lookAt(this._level.game.hero);
        var var6: hl.NativeArray<String> = new hl.NativeArray<String>(4);
        var langT: GetText = Lang.t;
        var6[0] = GetText.inlineL113(langT, "Vous êtes MA-GNI-FIQUE !", null);
        var langT2: GetText = Lang.t;
        var6[1] = GetText.inlineL113(langT2, "SU-PERBE !", null);
        var langT3: GetText = Lang.t;
        var6[2] = GetText.inlineL113(langT3, "Si seulement Karl pouvait vous voir...", null);
        var langT4: GetText = Lang.t;
        var6[3] = GetText.inlineL113(langT4, "J'ADORE, J'ADHÈRE", null);
        var txts: Array<String> = cast hl.types.ArrayObj.alloc(var6);
        var var68: String = txts[Std.random(txts.length)];
        if (this.life > 0 && !this.destroyed) {
            super.say(var68, null, null, null);
            if (this.lastSay != null) {
                cd2 = this.cd;
                cd3 = this.cd;
                get2 = this.cd.fastCheck.get(226492416);
                if (get2 == null) {
                    var26 = 0.0;
                } else {
                    var26 = get2.frames;
                }
                var84 = Math.ffloor(var26 / this.cd.baseFps * 0.7 * cd3.baseFps * 1000.0) / 1000.0;
                get3 = cd2.fastCheck.get(226492416);
                if (get3 == null || !(var84 < get3.frames) || !false) {
                    if (var84 <= 0.0 && get3 != null) {
                        if (get3 != null) {
                            cd2.cdList.remove(get3);
                            get3.frames = 0.0;
                            cd2.fastCheck.remove(get3.k);
                        }
                    } else {
                        if (get3 != null) {
                            get3.frames = var84;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(226492416, var84);
                            cd2.fastCheck.set(226492416, cdInst);
                            cd2.cdList.push(cdInst);
                        }
                    }
                }
                this.lastSay.hideBg();
                this.lastSay.tf.set_textColor(16777215);
            }
        }
        var play2: AnimManager = this.spr.get_anim().play("taylorDance", 10, null);
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = 0.5;
        }
        var audioRecv1 = this._level.lAudio;
        var loader1: hxd.res.Loader = hxd.Res.get_loader();
        audioRecv1.playEventAt((cast loader1.loadCache("sfx/npc/skinner_cissor.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
        var audioRecv = this._level.lAudio;
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        this.spr.get_anim().onEachLoop(() -> audioRecv.playEventAt((cast loader.loadCache("sfx/npc/skinner_cissor.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null));
    }

    public override function onFocus(): Void {
    }

    public function onComplete(): Void {
        var var12: Room;
        var var13: LevelMap;
        var var14: Room;
        var var63: LevelMap;
        var var20: User;
        var var25: String = "";
        var var24: String = "";
        var var144: User;
        var var148: User;
        var skinner: Skinner = (pr.Level.inlineL41(this._level.entitiesByClass, 29558) : Array<Dynamic>)[0];
        for (fe in (cast pr.Level.inlineL41(this._level.entitiesByClass, 8781) : Array<en.FocusEntity>)) {
            if (fe._level == null) {
                var12 = null;
            } else {
                if (fe._level == null) {
                    var13 = null;
                } else {
                    var13 = fe._level.map;
                }
                var12 = var13.getRoomAt(fe.cx, fe.cy);
            }
            if (skinner._level == null) {
                var14 = null;
            } else {
                if (skinner._level == null) {
                    var63 = null;
                } else {
                    var63 = skinner._level.map;
                }
                var14 = var63.getRoomAt(skinner.cx, skinner.cy);
            }
            if (var12 == var14) {
                fe.isActive = true;
            }
        }
        if (this.progress >= 1) {
            var i: tool.InventItem = null;
            if (this.progress == 1) {
                i = tool.InventItem.fromItem("Scissor", this._level.map.lootLevel);
            } else {
                if (this.progress == 2) {
                    i = tool.InventItem.fromItem("Comb", this._level.map.lootLevel);
                }
            }
            if (this._level == null) {
                var20 = null;
            } else {
                var20 = this._level.game.user;
            }
            var iKind: tool.InventItemKind = i.kind;
            switch (iKind) {
                case Weapon(var85):
                    var25 = var85;
                    var24 = var85;
                case Active(var86):
                    var25 = var86;
                    var24 = var86;
                case Talisman(var87):
                    var25 = var87;
                    var24 = var87;
                case BagItem(var88):
                    var25 = var88;
                    var24 = var88;
                case __D_Passive:
                    var24 = null;
                case Consumable(var90):
                    var25 = var90;
                    var24 = var90;
                case PreciousLoot(var91):
                    var25 = var91;
                    var24 = var91;
                case Meta(var92):
                    var25 = var92;
                    var24 = var92;
                case Perk(var93):
                    var25 = var93;
                    var24 = var93;
                case Skin(var94):
                    var25 = var94;
                    var24 = var94;
                case Head(var95):
                    var25 = var95;
                    var24 = var95;
                case Aspect(var96):
                    var25 = var96;
                    var24 = var96;
                case BossRushStatueUnlock(var97):
                    var25 = var97;
                    var24 = var97;
            }
            var20.itemMeta.revealItem(var24, true);
            var lootGen: level.LootGen = new level.LootGen(this._level.game.user, [this._level.map], this._level.map.seed, this._level.game.data.tierDistribution, this._level.game.hero, false, true);
            lootGen.finalizeItem(i, null, false, null, null);
            var game2: pr.Game = this._level.game;
            var iKind2: tool.InventItemKind = i.kind;
            switch (iKind2) {
                case Weapon(enumParam160):
                    var25 = enumParam160;
                case Active(enumParam161):
                    var25 = enumParam161;
                case Talisman(enumParam162):
                    var25 = enumParam162;
                case BagItem(enumParam163):
                    var25 = enumParam163;
                case __D_Passive:
                    var25 = null;
                case Consumable(enumParam164):
                    var25 = enumParam164;
                case PreciousLoot(enumParam165):
                    var25 = enumParam165;
                case Meta(enumParam166):
                    var25 = enumParam166;
                case Perk(enumParam167):
                    var25 = enumParam167;
                case Skin(enumParam168):
                    var25 = enumParam168;
                case Head(enumParam169):
                    var25 = enumParam169;
                case Aspect(enumParam170):
                    var25 = enumParam170;
                case BossRushStatueUnlock(enumParam171):
                    var25 = enumParam171;
            }
            var e: en.inter.ItemDrop = tool.utils.ItemUtils.dropAndUnlockItem(game2, var25, this.cx, this.cy - 1);
            e.onDropAsLoot();
            e.dx = 0.8 * this.dir;
        }
        this._level.game.hero.spr.get_anim().stopWithStateAnims();
        if (this._level == null) {
            var144 = null;
        } else {
            var144 = this._level.game.user;
        }
        var144.story.incNpcProgress(this.npcId);
        if (this._level == null) {
            var148 = null;
        } else {
            var148 = this._level.game.user;
        }
        this.progress = cast(var148.story.getNpcProgress(this.npcId), Int);
        super.closeAllSays();
        super.stopTalking();
        this._level.viewport.track(this._level.game.hero, null);
    }

    public override function fixedUpdate(): Void {
        var var6: Float;
        var var73: Float;
        var var78: Float;
        var var91: Float;
        var var23: Bool;
        var var21: LevelMap;
        var hCx: Int;
        var hCy: Int;
        var var122: Bool;
        var var128: Int;
        var var136: Int;
        var var145: Int;
        var var158: Int;
        var var159: Int;
        var var33: Int;
        var var34: Int;
        var var35: Int;
        var var161: LevelMap;
        var var26: LevelMap;
        var var41: Bool;
        var var247: LevelMap;
        var var249: Int;
        var var252: Int;
        var var44: Bool;
        var var45: SpotFlags;
        var var257: Int;
        var var263: LevelMap;
        var var39: LevelMap;
        var var48: Bool;
        var var354: LevelMap;
        var var356: Int;
        var var359: Int;
        var var49: Bool;
        var var364: SpotFlags;
        var var368: Int;
        var var373: Bool;
        var var376: Int;
        var var377: Int;
        var var379: Int;
        var var381: Int;
        var var382: Bool;
        var var383: Int;
        var var384: Int;
        var var385: Int;
        var var386: Int;
        var var388: Int;
        var var392: Int;
        var var53: Int;
        var var54: Int;
        var var393: Bool;
        var var56: Int;
        var var396: LevelMap;
        var wid2: Int;
        var var415: Bool;
        var wid3: Int;
        var var429: LevelMap;
        var var62: Bool;
        var var483: LevelMap;
        var var485: Int;
        var wid4: Int;
        var var488: Int;
        var var64: Bool;
        var var493: SpotFlags;
        var var497: Int;
        var var503: Int;
        var var509: Int;
        var var512: LevelMap;
        var wid5: Int;
        var var534: Bool;
        var wid6: Int;
        var var548: LevelMap;
        var var603: Bool;
        var var605: LevelMap;
        var var607: Int;
        var wid7: Int;
        var var610: Int;
        var var613: Bool;
        var var616: SpotFlags;
        var var620: Int;
        var var626: Int;
        var var630: Int;
        var var631: Int;
        var var632: Int;
        var var633: Int;
        var var65: ((Int, Int) -> Bool);
        var var637: Int;
        var var638: Int;
        var var640: Int;
        var var642: Int;
        var var643: Bool;
        var var644: Int;
        var var645: Int;
        var var646: Int;
        var var647: Int;
        var var651: Int;
        var var655: Int;
        var var656: Int;
        var var657: Int;
        var var658: Bool;
        var var661: Int;
        var var665: Int;
        var var671: Int;
        var var675: Int;
        var var684: LevelMap;
        var var687: LevelMap;
        var hCx2: Int;
        var var692: Int;
        var hYr: Float;
        var var712: LevelMap;
        var groundYr: Float;
        var var744: Bool;
        var var724: LevelMap;
        var var726: Int;
        var var727: Int;
        var var753: Bool;
        var var758: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var var777: Bool;
        var var790: Int;
        var var809: Float;
        var var813: Bool;
        super.fixedUpdate();
        var h: en.Hero = this._level.game.hero;
        if (h == null) {
            var6 = 99999.0;
        } else {
            if (h == null) {
                var73 = 99999.0;
            } else {
                var78 = this.cx + this.xr - (h.cx + h.xr);
                var91 = this.cy + this.yr - 0.020833333333333332 * this.hei - (h.cy + h.yr - 0.020833333333333332 * h.hei);
                var73 = var78 * var78 + var91 * var91;
            }
            var6 = Math.sqrt(var73);
        }
        if (var6 <= 10.0) {
            if (!Std.is(h, en.inter.Door) && !Std.is(h, en.active.EtheralDoorSocle)) {
                var23 = false;
            } else {
                if (this._level == null) {
                    var21 = null;
                } else {
                    var21 = this._level.map;
                }
                hCx = h.cx;
                hCy = h.cy;
                var23 = hCx < 0 || hCx >= var21.wid || hCy < 0 || hCy >= var21.hei || var21.collisions[hCx + hCy * var21.wid] & 1 != 0;
            }
            if (var23) {
                var122 = super.sightCheckCase(h.cx - 1, h.cy, false, null) || super.sightCheckCase(h.cx + 1, h.cy, false, null);
            } else {
                var128 = Std.int((this.cx + this.xr) * 24.0 / 24.0);
                var136 = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
                var145 = Std.int((h.cx + h.xr) * 24.0 / 24.0);
                var158 = Std.int(((h.cy + h.yr) * 24.0 - h.hei * 0.5) / 24.0);
                if (null != null) {
                    var159 = var128;
                    var33 = var136;
                    var34 = var145;
                    var35 = var158;
                    if (this._level == null) {
                        var161 = null;
                    } else {
                        var161 = this._level.map;
                    }
                    if (var128 >= 0 && var128 < var161.wid && var136 >= 0 && var136 < var161.hei) {
                        if (var128 < 0 || var128 >= var161.wid || var136 < 0 || var136 >= var161.hei || var161.collisions[var128 + var136 * var161.wid] & 1 != 0 && var161.collisions[var128 + var136 * var161.wid] & 4 == 0) {
                            if (false) {
                                if (this._level == null) {
                                    var26 = null;
                                } else {
                                    var26 = this._level.map;
                                }
                                if (var128 >= 0 && var128 < var26.wid && var136 >= 0 && var136 < var26.hei) {
                                    if (var26.collisions[var128 + var136 * var26.wid] & 8 != 0) {
                                        if (var128 < 0 || var128 >= var26.wid || var136 + 1 < 0 || var136 + 1 >= var26.hei || var26.collisions[var128 + (var136 + 1) * var26.wid] & 1 != 0) {
                                            var41 = var128 >= 0 && var128 < var26.wid && var136 - 1 >= 0 && var136 - 1 < var26.hei && var26.collisions[var128 + (var136 - 1) * var26.wid] & 512 != 0;
                                        } else {
                                            var41 = true;
                                        }
                                    } else {
                                        var41 = false;
                                    }
                                } else {
                                    var41 = false;
                                }
                            } else {
                                var41 = false;
                            }
                        } else {
                            var41 = true;
                        }
                    } else {
                        if (false) {
                            if (this._level == null) {
                                var26 = null;
                            } else {
                                var26 = this._level.map;
                            }
                            if (var128 >= 0 && var128 < var26.wid && var136 >= 0 && var136 < var26.hei) {
                                if (var26.collisions[var128 + var136 * var26.wid] & 8 != 0) {
                                    if (var128 < 0 || var128 >= var26.wid || var136 + 1 < 0 || var136 + 1 >= var26.hei || var26.collisions[var128 + (var136 + 1) * var26.wid] & 1 != 0) {
                                        var41 = var128 >= 0 && var128 < var26.wid && var136 - 1 >= 0 && var136 - 1 < var26.hei && var26.collisions[var128 + (var136 - 1) * var26.wid] & 512 != 0;
                                    } else {
                                        var41 = true;
                                    }
                                } else {
                                    var41 = false;
                                }
                            } else {
                                var41 = false;
                            }
                        } else {
                            var41 = false;
                        }
                    }
                    if (!var41) {
                        if (this._level == null) {
                            var247 = null;
                        } else {
                            var247 = this._level.map;
                        }
                        var249 = cast(null, Int);
                        var252 = var128 + var136 * var247.wid;
                        if (var252 >= var247.fastSpots.length) {
                            var44 = false;
                        } else {
                            var45 = var247.fastSpots[var252];
                            if (var45 != null) {
                                if (var249 > 31) {
                                    var257 = var45.high;
                                } else {
                                    var257 = var45.low;
                                }
                                var44 = var257 & 1 << var249 != 0;
                            } else {
                                var44 = false;
                            }
                        }
                    } else {
                        var44 = true;
                    }
                    if (var44) {
                        if (this._level == null) {
                            var263 = null;
                        } else {
                            var263 = this._level.map;
                        }
                        if (var145 >= 0 && var145 < var263.wid && var158 >= 0 && var158 < var263.hei) {
                            if (var145 < 0 || var145 >= var263.wid || var158 < 0 || var158 >= var263.hei || var263.collisions[var145 + var158 * var263.wid] & 1 != 0 && var263.collisions[var145 + var158 * var263.wid] & 4 == 0) {
                                if (false) {
                                    if (this._level == null) {
                                        var39 = null;
                                    } else {
                                        var39 = this._level.map;
                                    }
                                    if (var145 >= 0 && var145 < var39.wid && var158 >= 0 && var158 < var39.hei) {
                                        if (var39.collisions[var145 + var158 * var39.wid] & 8 != 0) {
                                            if (var145 < 0 || var145 >= var39.wid || var158 + 1 < 0 || var158 + 1 >= var39.hei || var39.collisions[var145 + (var158 + 1) * var39.wid] & 1 != 0) {
                                                var48 = var145 >= 0 && var145 < var39.wid && var158 - 1 >= 0 && var158 - 1 < var39.hei && var39.collisions[var145 + (var158 - 1) * var39.wid] & 512 != 0;
                                            } else {
                                                var48 = true;
                                            }
                                        } else {
                                            var48 = false;
                                        }
                                    } else {
                                        var48 = false;
                                    }
                                } else {
                                    var48 = false;
                                }
                            } else {
                                var48 = true;
                            }
                        } else {
                            if (false) {
                                if (this._level == null) {
                                    var39 = null;
                                } else {
                                    var39 = this._level.map;
                                }
                                if (var145 >= 0 && var145 < var39.wid && var158 >= 0 && var158 < var39.hei) {
                                    if (var39.collisions[var145 + var158 * var39.wid] & 8 != 0) {
                                        if (var145 < 0 || var145 >= var39.wid || var158 + 1 < 0 || var158 + 1 >= var39.hei || var39.collisions[var145 + (var158 + 1) * var39.wid] & 1 != 0) {
                                            var48 = var145 >= 0 && var145 < var39.wid && var158 - 1 >= 0 && var158 - 1 < var39.hei && var39.collisions[var145 + (var158 - 1) * var39.wid] & 512 != 0;
                                        } else {
                                            var48 = true;
                                        }
                                    } else {
                                        var48 = false;
                                    }
                                } else {
                                    var48 = false;
                                }
                            } else {
                                var48 = false;
                            }
                        }
                        if (!var48) {
                            if (this._level == null) {
                                var354 = null;
                            } else {
                                var354 = this._level.map;
                            }
                            var356 = cast(null, Int);
                            var359 = var145 + var158 * var354.wid;
                            if (var359 >= var354.fastSpots.length) {
                                var49 = false;
                            } else {
                                var364 = var354.fastSpots[var359];
                                if (var364 != null) {
                                    if (var356 > 31) {
                                        var368 = var364.high;
                                    } else {
                                        var368 = var364.low;
                                    }
                                    var49 = var368 & 1 << var356 != 0;
                                } else {
                                    var49 = false;
                                }
                            }
                        } else {
                            var49 = true;
                        }
                        var373 = !var49;
                    } else {
                        var373 = true;
                    }
                    if (var373) {
                        var122 = false;
                    } else {
                        var376 = var158 - var136;
                        var377 = var145 - var128;
                        var379 = (var376 < 0 ? -var376 : var376);
                        var381 = (var377 < 0 ? -var377 : var377);
                        var382 = var379 > var381;
                        if (var379 > var381) {
                            var159 = var136;
                            var33 = var128;
                            var34 = var158;
                            var35 = var145;
                        }
                        if (var34 < var159) {
                            var383 = var159;
                            var159 = var34;
                            var34 = var383;
                            var384 = var33;
                            var33 = var35;
                            var35 = var384;
                        }
                        var385 = var34 - var159;
                        var386 = var35 - var33;
                        var388 = Math.floor((var35 - var33 < 0 ? -var386 : var386));
                        var392 = Math.floor(var385 / 2.0);
                        var53 = var33;
                        var54 = (var33 < var35 ? 1 : -1);
                        var393 = true;
                        if (var382) {
                            var56 = var34 + 1;
                            for (var394 in var159...var56) {
                                if (this._level == null) {
                                    var396 = null;
                                } else {
                                    var396 = this._level.map;
                                }
                                if (var53 >= 0 && var53 < var396.wid && var394 >= 0 && var394 < var396.hei) {
                                    if (var53 >= 0 && var53 < var396.wid && var394 >= 0 && var394 < var396.hei) {
                                        wid2 = var396.wid;
                                        var415 = var396.collisions[var53 + var394 * var396.wid] & 1 != 0;
                                    } else {
                                        var415 = true;
                                    }
                                    if (var415) {
                                        wid3 = var396.wid;
                                        if (var396.collisions[var53 + var394 * var396.wid] & 4 == 0) {
                                            if (false) {
                                                if (this._level == null) {
                                                    var429 = null;
                                                } else {
                                                    var429 = this._level.map;
                                                }
                                                if (var53 >= 0 && var53 < var429.wid && var394 >= 0 && var394 < var429.hei) {
                                                    if (var429.collisions[var53 + var394 * var429.wid] & 8 != 0) {
                                                        if (var53 < 0 || var53 >= var429.wid || var394 + 1 < 0 || var394 + 1 >= var429.hei || var429.collisions[var53 + (var394 + 1) * var429.wid] & 1 != 0) {
                                                            var62 = var53 >= 0 && var53 < var429.wid && var394 - 1 >= 0 && var394 - 1 < var429.hei && var429.collisions[var53 + (var394 - 1) * var429.wid] & 512 != 0;
                                                        } else {
                                                            var62 = true;
                                                        }
                                                    } else {
                                                        var62 = false;
                                                    }
                                                } else {
                                                    var62 = false;
                                                }
                                            } else {
                                                var62 = false;
                                            }
                                        } else {
                                            var62 = true;
                                        }
                                    } else {
                                        var62 = true;
                                    }
                                } else {
                                    if (false) {
                                        if (this._level == null) {
                                            var429 = null;
                                        } else {
                                            var429 = this._level.map;
                                        }
                                        if (var53 >= 0 && var53 < var429.wid && var394 >= 0 && var394 < var429.hei) {
                                            if (var429.collisions[var53 + var394 * var429.wid] & 8 != 0) {
                                                if (var53 < 0 || var53 >= var429.wid || var394 + 1 < 0 || var394 + 1 >= var429.hei || var429.collisions[var53 + (var394 + 1) * var429.wid] & 1 != 0) {
                                                    var62 = var53 >= 0 && var53 < var429.wid && var394 - 1 >= 0 && var394 - 1 < var429.hei && var429.collisions[var53 + (var394 - 1) * var429.wid] & 512 != 0;
                                                } else {
                                                    var62 = true;
                                                }
                                            } else {
                                                var62 = false;
                                            }
                                        } else {
                                            var62 = false;
                                        }
                                    } else {
                                        var62 = false;
                                    }
                                }
                                if (!var62) {
                                    if (this._level == null) {
                                        var483 = null;
                                    } else {
                                        var483 = this._level.map;
                                    }
                                    var485 = cast(null, Int);
                                    wid4 = var483.wid;
                                    var488 = var53 + var394 * var483.wid;
                                    if (var488 >= var483.fastSpots.length) {
                                        var64 = false;
                                    } else {
                                        var493 = var483.fastSpots[var488];
                                        if (var493 != null) {
                                            if (var485 > 31) {
                                                var497 = var493.high;
                                            } else {
                                                var497 = var493.low;
                                            }
                                            var64 = var497 & 1 << var485 != 0;
                                        } else {
                                            var64 = false;
                                        }
                                    }
                                } else {
                                    var64 = true;
                                }
                                if (!var64) {
                                    var393 = false;
                                    break;
                                }
                                var503 = var392 - var388;
                                var392 = var503;
                                if (var503 < 0) {
                                    var53 += var54;
                                    var392 += var385;
                                }
                            }
                        } else {
                            var509 = var34 + 1;
                            for (var510 in var159...var509) {
                                if (this._level == null) {
                                    var512 = null;
                                } else {
                                    var512 = this._level.map;
                                }
                                if (var510 >= 0 && var510 < var512.wid && var53 >= 0 && var53 < var512.hei) {
                                    if (var510 >= 0 && var510 < var512.wid && var53 >= 0 && var53 < var512.hei) {
                                        wid5 = var512.wid;
                                        var534 = var512.collisions[var510 + var53 * var512.wid] & 1 != 0;
                                    } else {
                                        var534 = true;
                                    }
                                    if (var534) {
                                        wid6 = var512.wid;
                                        if (var512.collisions[var510 + var53 * var512.wid] & 4 == 0) {
                                            if (false) {
                                                if (this._level == null) {
                                                    var548 = null;
                                                } else {
                                                    var548 = this._level.map;
                                                }
                                                if (var510 >= 0 && var510 < var548.wid && var53 >= 0 && var53 < var548.hei) {
                                                    if (var548.collisions[var510 + var53 * var548.wid] & 8 != 0) {
                                                        if (var510 < 0 || var510 >= var548.wid || var53 + 1 < 0 || var53 + 1 >= var548.hei || var548.collisions[var510 + (var53 + 1) * var548.wid] & 1 != 0) {
                                                            var603 = var510 >= 0 && var510 < var548.wid && var53 - 1 >= 0 && var53 - 1 < var548.hei && var548.collisions[var510 + (var53 - 1) * var548.wid] & 512 != 0;
                                                        } else {
                                                            var603 = true;
                                                        }
                                                    } else {
                                                        var603 = false;
                                                    }
                                                } else {
                                                    var603 = false;
                                                }
                                            } else {
                                                var603 = false;
                                            }
                                        } else {
                                            var603 = true;
                                        }
                                    } else {
                                        var603 = true;
                                    }
                                } else {
                                    if (false) {
                                        if (this._level == null) {
                                            var548 = null;
                                        } else {
                                            var548 = this._level.map;
                                        }
                                        if (var510 >= 0 && var510 < var548.wid && var53 >= 0 && var53 < var548.hei) {
                                            if (var548.collisions[var510 + var53 * var548.wid] & 8 != 0) {
                                                if (var510 < 0 || var510 >= var548.wid || var53 + 1 < 0 || var53 + 1 >= var548.hei || var548.collisions[var510 + (var53 + 1) * var548.wid] & 1 != 0) {
                                                    var603 = var510 >= 0 && var510 < var548.wid && var53 - 1 >= 0 && var53 - 1 < var548.hei && var548.collisions[var510 + (var53 - 1) * var548.wid] & 512 != 0;
                                                } else {
                                                    var603 = true;
                                                }
                                            } else {
                                                var603 = false;
                                            }
                                        } else {
                                            var603 = false;
                                        }
                                    } else {
                                        var603 = false;
                                    }
                                }
                                if (!var603) {
                                    if (this._level == null) {
                                        var605 = null;
                                    } else {
                                        var605 = this._level.map;
                                    }
                                    var607 = cast(null, Int);
                                    wid7 = var605.wid;
                                    var610 = var510 + var53 * var605.wid;
                                    if (var610 >= var605.fastSpots.length) {
                                        var613 = false;
                                    } else {
                                        var616 = var605.fastSpots[var610];
                                        if (var616 != null) {
                                            if (var607 > 31) {
                                                var620 = var616.high;
                                            } else {
                                                var620 = var616.low;
                                            }
                                            var613 = var620 & 1 << var607 != 0;
                                        } else {
                                            var613 = false;
                                        }
                                    }
                                } else {
                                    var613 = true;
                                }
                                if (!var613) {
                                    var393 = false;
                                    break;
                                }
                                var626 = var392 - var388;
                                var392 = var626;
                                if (var626 < 0) {
                                    var53 += var54;
                                    var392 += var385;
                                }
                            }
                        }
                        var122 = var393;
                    }
                } else {
                    var630 = var128;
                    var631 = var136;
                    var632 = var145;
                    var633 = var158;
                    if (false) {
                        var65 = this.isPositionEmptyWithoutOneWay;
                    } else {
                        var65 = this.isPositionEmpty;
                    }
                    if (var65(var128, var136) && var65(var145, var158)) {
                        var637 = var158 - var136;
                        var638 = var145 - var128;
                        var640 = (var637 < 0 ? -var637 : var637);
                        var642 = (var638 < 0 ? -var638 : var638);
                        var643 = var640 > var642;
                        if (var640 > var642) {
                            var630 = var136;
                            var631 = var128;
                            var632 = var158;
                            var633 = var145;
                        }
                        if (var632 < var630) {
                            var644 = var630;
                            var630 = var632;
                            var632 = var644;
                            var645 = var631;
                            var631 = var633;
                            var633 = var645;
                        }
                        var646 = var632 - var630;
                        var647 = var633 - var631;
                        var651 = Math.floor((var633 - var631 < 0 ? -var647 : var647));
                        var655 = Math.floor(var646 / 2.0);
                        var656 = var631;
                        var657 = (var631 < var633 ? 1 : -1);
                        var658 = true;
                        if (var643) {
                            var661 = var632 + 1;
                            for (var662 in var630...var661) {
                                if (!var65(var656, var662)) {
                                    var658 = false;
                                    break;
                                }
                                var665 = var655 - var651;
                                var655 = var665;
                                if (var665 < 0) {
                                    var656 += var657;
                                    var655 += var646;
                                }
                            }
                        } else {
                            var671 = var632 + 1;
                            for (var672 in var630...var671) {
                                if (!var65(var672, var656)) {
                                    var658 = false;
                                    break;
                                }
                                var675 = var655 - var651;
                                var655 = var675;
                                if (var675 < 0) {
                                    var656 += var657;
                                    var655 += var646;
                                }
                            }
                        }
                        var122 = var658;
                    } else {
                        var122 = false;
                    }
                }
            }
        } else {
            var122 = false;
        }
        if (var122 && this.progress <= 2) {
            if (h._level != null) {
                if (h._level == null) {
                    var684 = null;
                } else {
                    var684 = h._level.map;
                }
                if (var684 != null) {
                    if (h._level == null) {
                        var687 = null;
                    } else {
                        var687 = h._level.map;
                    }
                    hCx2 = h.cx;
                    var692 = h.cy + 1;
                    if (hCx2 < 0 || hCx2 >= var687.wid || var692 < 0 || var692 >= var687.hei || var687.collisions[hCx2 + var692 * var687.wid] & 1 != 0) {
                        hYr = h.yr;
                        if (h._level == null) {
                            var712 = null;
                        } else {
                            var712 = h._level.map;
                        }
                        groundYr = var712.getGroundYr(h.cx, h.cy, h.xr, h.yr);
                        if (hYr >= groundYr && h.dy == 0.0) {
                            var744 = true;
                        } else {
                            if (!h.ignoreSlopes && Math.abs(h.dy) < 0.1) {
                                if (h._level == null) {
                                    var724 = null;
                                } else {
                                    var724 = h._level.map;
                                }
                                var726 = h.cx;
                                var727 = h.cy;
                                var744 = var726 >= 0 && var726 < var724.wid && var727 >= 0 && var727 < var724.hei && var724.collisions[var726 + var727 * var724.wid] & 512 != 0;
                            } else {
                                var744 = false;
                            }
                        }
                    } else {
                        if (!h.ignoreSlopes && Math.abs(h.dy) < 0.1) {
                            if (h._level == null) {
                                var724 = null;
                            } else {
                                var724 = h._level.map;
                            }
                            var726 = h.cx;
                            var727 = h.cy;
                            var744 = var726 >= 0 && var726 < var724.wid && var727 >= 0 && var727 < var724.hei && var724.collisions[var726 + var727 * var724.wid] & 512 != 0;
                        } else {
                            var744 = false;
                        }
                    }
                } else {
                    var744 = false;
                }
            } else {
                var744 = false;
            }
        } else {
            var744 = false;
        }
        if (var744 && !this._level.game.hasCinematic()) {
            var cd2: tool.Cooldown = this.cd;
            var var750: Float = 99999.0 * this.cd.baseFps;
            if (cd2.fastCheck.exists(880803840)) {
                var753 = true;
            } else {
                var758 = Math.ffloor(var750 * 1000.0) / 1000.0;
                get2 = cd2.fastCheck.get(880803840);
                if (get2 == null || !(var758 < get2.frames) || !false) {
                    if (var758 <= 0.0 && get2 != null) {
                        if (get2 != null) {
                            cd2.cdList.remove(get2);
                            get2.frames = 0.0;
                            cd2.fastCheck.remove(get2.k);
                        }
                    } else {
                        if (get2 != null) {
                            get2.frames = var758;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(880803840, var758);
                            cd2.fastCheck.set(880803840, cdInst);
                            cd2.cdList.push(cdInst);
                        }
                    }
                }
                var753 = false;
            }
            var777 = !var753;
        } else {
            var777 = false;
        }
        if (var777) {
            this.onActivate(h, false);
        }
        if (!this._level.game.hasCinematic() && !this.cd.fastCheck.exists(228589568)) {
            var gameHero: en.Hero = this._level.game.hero;
            var dir2: Int = this.dir;
            if (gameHero == null) {
                var790 = this.dir;
            } else {
                var790 = ((gameHero.cx + gameHero.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
            }
            if (dir2 != var790) {
                var809 = this._level.game.hero.cx - this.cx;
                var813 = (var809 < 0.0 ? -var809 : var809) >= 2.0;
            } else {
                var813 = false;
            }
            this.setHeadFlip(var813);
        }
    }

    public override function getCLID(): Int {
        return en.inter.npc.Tailor.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        __ctx.addKnownRef(this.daughter);
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("daughter");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PSerializable("en.inter.npc.TailorDaughter"));
        schema.isFinal = hxbit.Serializer.isClassFinal(en.inter.npc.Tailor.__clid);
        return schema;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.headFlip = false;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        this.daughter = (cast __ctx.getRef(en.inter.npc.TailorDaughter, en.inter.npc.TailorDaughter.__clid) : en.inter.npc.TailorDaughter);
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.npc.Tailor.__eclids;
    }

    public static function __anon_26309(): Void {
    }

    public static function __anon_26312(gc: __ClosureCtx_11443): Void {
        (switch (gc) { case __ClosureCtx_11443.Ctx(__param, _): __param; }).cm.__addParallel(() -> (switch (gc) { case __ClosureCtx_11443.Ctx(_, __param): __param; })._level.viewport.track((switch (gc) { case __ClosureCtx_11443.Ctx(_, __param): __param; }), null), 300, null);
    }

    public static function __anon_26314(gc: __ClosureCtx_11443): Void {
        (switch (gc) { case __ClosureCtx_11443.Ctx(__param, _): __param; }).cm.__addParallel(function() {
        var var10: String = GetText.inlineL113(Lang.t, "Et bah c'est pas trop tôt !", null);
        (switch (gc) { case __ClosureCtx_11443.Ctx(_, __param): __param; }).say(var10, null, null, null);
    }, 300, null);
    }

    public static function __anon_26316(): Void {
    }

    public static function __anon_26319(): Void {
    }

    public static function __anon_26322(): Void {
    }

    public static function __anon_26324(): Void {
    }

    public static function __anon_26328(): Void {
    }

    public static function __anon_26330(): Void {
    }

    public static function __anon_26334(): Void {
    }

    public static function __anon_26337(): Void {
    }

    public static function __anon_26343(): Void {
    }

    public static function __anon_26345(): Void {
    }

    public static function __anon_26350(hero: __ClosureCtx_11449): Void {
        (switch (hero) { case __ClosureCtx_11449.Ctx(_, _, __param): __param; }).heroWalkUntil((switch (hero) { case __ClosureCtx_11449.Ctx(__param, _, _): __param; }), ((switch (hero) { case __ClosureCtx_11449.Ctx(_, __param, _): __param; }).cx - 3) * 24, 1, 2.0, null);
    }

    public static function __anon_26351(): Void {
    }

    public static function __anon_26355(): Void {
    }

    public static function __anon_26357(): Void {
    }

    public static function __anon_26359(): Void {
    }

    public static function __anon_26362(gc: GameCinematic): Void {
        gc.destroyed = true;
    }
}
