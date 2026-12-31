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
    @:generated public static var __eclids: Array<Int> = [21542, 151, 47977, 38538];

    public var headFlip: Bool = false;
    @:s public var daughter: en.inter.npc.TailorDaughter;

    public function new(lvl: pr.Level, r: Room) {
        super(lvl, NpcId.Tailor);
        super.autoPlace(r, "tailor", null);
        this.hei = 72.0;
        if (this.onDirChange != null && this.dir != -1) {
            this.onDirChange(-1);
        }
        @:bypassAccessor this.dir = -1;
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
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/npc_speech_taylor1.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/npc_speech_taylor2.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/npc_speech_taylor3.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/npc_speech_taylor4.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/npc_speech_taylor5.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/npc_speech_taylor6.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/npc_speech_taylor7.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/npc_speech_taylor8.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.shuffle();
    }

    public override function onActivate(by: en.Hero, lp: Bool): Void {
        super.onActivate(by, lp);
        var hero: en.Hero = by;
        var skinner: Skinner = (pr.Level.inlineL41(this._level.entitiesByClass, 29558) : Array<en.inter.Skinner>)[0];
        if (this.progress == 0) {
            for (fe in (cast pr.Level.inlineL41(this._level.entitiesByClass, 8781) : Array<en.FocusEntity>)) {
                var roomAt=fe._level==null?null:(fe._level==null?null:fe._level.map).getRoomAt(fe.cx,fe.cy);var roomAt2=skinner._level==null?null:(skinner._level==null?null:skinner._level.map).getRoomAt(skinner.cx,skinner.cy);
                if (roomAt == roomAt2) {
                    fe.isActive = false;
                }
            }
            var gc: GameCinematic = new GameCinematic();
            gc.cm.__beginNewQueue();
            gc.cm.__add(function() {}, 300, null);
            gc.cm.__add(function() { hero.spr.get_anim().play("what", null, null); }, 0, null);
            gc.cm.__add(() -> this._level.fx.attackAnnounce(hero), 0, null);
            gc.cm.__add(function(): Void {
                gc.cm.__addParallel(() -> this._level.viewport.track(this, null), 300, null);
            }, 0, null);
            gc.cm.__add(function(): Void {
                gc.cm.__addParallel(function() {
                    var inlineL113: String = GetText.inlineL113(Lang.t, "Et bah c'est pas trop tôt !", null);
                    this.say(inlineL113, null, null, null);
                }, 300, null);
            }, 0, null);
            gc.cm.__add(function() {}, 0, "");
            gc.cm.__add(() -> this.closeAllSays(), 0, null);
            gc.cm.__add(() -> this.say(GetText.inlineL113(Lang.t, "Approchez, approchez je vais pas vous couper...", null), null, null, null), 0, null);
            gc.cm.__add(function() {}, 0, "");
            gc.cm.__add(() -> this.closeAllSays(), 0, null);
            gc.cm.__add(() -> gc.heroWalkUntilEntity(hero, this, cast 96, (null : Void -> Void)), 0, null);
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
            var user: User;
            if(this.progress == 1 && (
            this._level==null?null:this._level.game.user).countUnlockedSkin()>15){
                var gc1: GameCinematic = new GameCinematic();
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
                        user = null;
                    } else {
                        user = this._level.game.user;
                    }
                    if (user.countUnlockedSkin() > 50 && this.daughter != null) {
                        var gc2=new GameCinematic();
                        gc2.cm.__beginNewQueue();
                        gc2.cm.__add(() -> this._level.viewport.track(this, null), 0, null);
                        gc2.cm.__add(function(): Void {
                            gc2.heroWalkUntil(by, (this.cx - 3) * 24, 1, (null : Void -> Void));
                        }, 0, null);
                        gc2.cm.__add(function() {}, 0, "");
                        gc2.cm.__add(function() {
                            var direction=1;    var arg0Daughter: en.inter.npc.TailorDaughter = this.daughter;
                            if (arg0Daughter.onDirChange != null && arg0Daughter.dir != direction) {
                                arg0Daughter.onDirChange(1);
                            }
                            @:bypassAccessor arg0Daughter.dir = 1;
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
        super.lookAt(this._level.game.hero);
        var txts: Array<String> = [
            GetText.inlineL113(Lang.t, "Vous êtes MA-GNI-FIQUE !", null),
            GetText.inlineL113(Lang.t, "SU-PERBE !", null),
            GetText.inlineL113(Lang.t, "Si seulement Karl pouvait vous voir...", null),
            GetText.inlineL113(Lang.t, "J'ADORE, J'ADHÈRE", null)
        ];
        var txt: String = txts[Std.random(txts.length)];
        if (this.life > 0 && !this.destroyed) {
            super.say(txt, null, null, null);
            if (this.lastSay != null) {
                var cd4: tool.Cooldown = this.cd;
                var cd5: tool.Cooldown = this.cd;
                var get2: tool.Cooldown.ToolCdInst = this.cd.fastCheck.get(226492416);
                var frames: Float = (get2 == null ? 0.0 : get2.frames);
                cd4._setF(226492416, frames / this.cd.baseFps * 0.7 * cd5.baseFps, false);
                this.lastSay.hideBg();
                this.lastSay.tf.set_textColor(16777215);
            }
        }
        var play: AnimManager = this.spr.get_anim().play("taylorDance", 10, null);
        if (!play.destroyed && play.stack.length > 0) {
            play.stack[play.stack.length - 1].speed = 0.5;
        }
        var rtMotion1265Target = this._level.lAudio;
        var rtMotion1265Loader = hxd.Res.get_loader();
        rtMotion1265Target.playEventAt(rtMotion1265Loader.loadCache("sfx/npc/skinner_cissor.wav", hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
        this.spr.get_anim().onEachLoop(function(): Void { var target = this._level.lAudio; var loader = hxd.Res.get_loader(); target.playEventAt(loader.loadCache("sfx/npc/skinner_cissor.wav", hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null); });
    }

    public override function onFocus(): Void {
    }

    public function onComplete(): Void {
        var enumParam: String;
        var str: String;
        var user: User;
        var user2: User;
        var skinner: Skinner = (pr.Level.inlineL41(this._level.entitiesByClass, 29558) : Array<en.inter.Skinner>)[0];
        for (fe in (cast pr.Level.inlineL41(this._level.entitiesByClass, 8781) : Array<en.FocusEntity>)) {
            var roomAt2: Room;
            if (fe._level == null) {
                roomAt2 = null;
            } else {
                var levelMap: LevelMap = (fe._level == null ? null : fe._level.map);
                roomAt2 = levelMap.getRoomAt(fe.cx, fe.cy);
            }
            var roomAt: Room;
            if (skinner._level == null) {
                roomAt = null;
            } else {
                var levelMap2: LevelMap = (skinner._level == null ? null : skinner._level.map);
                roomAt = levelMap2.getRoomAt(skinner.cx, skinner.cy);
            }
            if (roomAt2 == roomAt) {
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
            var user3: User = (this._level == null ? null : this._level.game.user);
            var iKind: tool.InventItemKind = i.kind;
            switch (iKind) {
                case Weapon(var85):
                    enumParam = var85;
                    str = var85;
                case Active(var86):
                    enumParam = var86;
                    str = var86;
                case Talisman(var87):
                    enumParam = var87;
                    str = var87;
                case BagItem(var88):
                    enumParam = var88;
                    str = var88;
                case __D_Passive:
                    str = null;
                case Consumable(var90):
                    enumParam = var90;
                    str = var90;
                case PreciousLoot(var91):
                    enumParam = var91;
                    str = var91;
                case Meta(var92):
                    enumParam = var92;
                    str = var92;
                case Perk(var93):
                    enumParam = var93;
                    str = var93;
                case Skin(var94):
                    enumParam = var94;
                    str = var94;
                case Head(var95):
                    enumParam = var95;
                    str = var95;
                case Aspect(var96):
                    enumParam = var96;
                    str = var96;
                case BossRushStatueUnlock(var97):
                    enumParam = var97;
                    str = var97;
            }
            user3.itemMeta.revealItem(str, true);
            var lootGen: level.LootGen = new level.LootGen(this._level.game.user, [this._level.map], this._level.map.seed, this._level.game.data.tierDistribution, this._level.game.hero, false, true);
            lootGen.finalizeItem(i, null, (null : level.Room), null);
            var game: pr.Game = this._level.game;
            var iKind2: tool.InventItemKind = i.kind;
            switch (iKind2) {
                case Weapon(enumParam160):
                    enumParam = enumParam160;
                case Active(enumParam161):
                    enumParam = enumParam161;
                case Talisman(enumParam162):
                    enumParam = enumParam162;
                case BagItem(enumParam163):
                    enumParam = enumParam163;
                case __D_Passive:
                    enumParam = null;
                case Consumable(enumParam164):
                    enumParam = enumParam164;
                case PreciousLoot(enumParam165):
                    enumParam = enumParam165;
                case Meta(enumParam166):
                    enumParam = enumParam166;
                case Perk(enumParam167):
                    enumParam = enumParam167;
                case Skin(enumParam168):
                    enumParam = enumParam168;
                case Head(enumParam169):
                    enumParam = enumParam169;
                case Aspect(enumParam170):
                    enumParam = enumParam170;
                case BossRushStatueUnlock(enumParam171):
                    enumParam = enumParam171;
            }
            var e: en.inter.ItemDrop = tool.utils.ItemUtils.dropAndUnlockItem(game, enumParam, this.cx, this.cy - 1);
            e.onDropAsLoot();
            e.dx = 0.8 * this.dir;
        }
        this._level.game.hero.spr.get_anim().stopWithStateAnims();
        if (this._level == null) {
            user = null;
        } else {
            user = this._level.game.user;
        }
        user.story.incNpcProgress(this.npcId);
        if (this._level == null) {
            user2 = null;
        } else {
            user2 = this._level.game.user;
        }
        this.progress = cast(user2.story.getNpcProgress(this.npcId), Int);
        super.closeAllSays();
        super.stopTalking();
        this._level.viewport.track(this._level.game.hero, null);
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        var h: en.Hero = this._level.game.hero;
        var value: Float;
        if (h == null) {
            value = 99999.0;
        } else {
            var value2: Float;
            if (h == null) {
                value2 = 99999.0;
            } else {
                var roundtripScale:Float = 0.020833333333333332;
                var value3: Float;
                value3 = this.cx + this.xr - (h.cx + h.xr);
                var value4: Float;
                value4 = this.cy + this.yr - roundtripScale * this.hei - (h.cy + h.yr - roundtripScale * h.hei);
                value2 = value3 * value3 + value4 * value4;
            }
            value = Math.sqrt(value2);
        }
        var flag: Bool;
        if (value <= 10.0) {
            var flag2:Bool = false;
            var n:Null<Int> = null;
            var roundtripReceiver:Entity = this;
            var hasColl: Bool;
            if (Std.is(h, en.inter.Door) || Std.is(h, en.active.EtheralDoorSocle)) {
                var levelMap: LevelMap = (this._level == null ? null : this._level.map);
                var hCx: Int;
                hCx = h.cx;
                var hCy: Int;
                hCy = h.cy;
                hasColl = levelMap.hasColl(hCx, hCy);
            } else {
                hasColl = false;
            }
            if (hasColl) {
                flag = super.sightCheckCase(h.cx - 1, h.cy, (null : Null<Int>)) || super.sightCheckCase(h.cx + 1, h.cy, (null : Null<Int>));
            } else {
                var n2: Int;
                n2 = Std.int((this.cx + this.xr) * 24.0 / 24.0);
                var n3: Int;
                n3 = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
                var n4: Int;
                n4 = Std.int((h.cx + h.xr) * 24.0 / 24.0);
                var n5: Int;
                n5 = Std.int(((h.cy + h.yr) * 24.0 - h.hei * 0.5) / 24.0);
                if (n != null) {
                    var n6: Int;
                    n6 = n2;
                    var n7: Int;
                    n7 = n3;
                    var n8: Int;
                    n8 = n4;
                    var n9: Int;
                    n9 = n5;
                    var levelMap2: LevelMap = ((this : Entity)._level == null ? null : (this : Entity)._level.map);
                    var levelMap3: LevelMap;
                    var flag3: Bool;
                    if (!(n2 >= 0 && n2 < levelMap2.wid && n3 >= 0 && n3 < levelMap2.hei) || levelMap2.hasColl(n2, n3) && levelMap2.collisions[n2 + n3 * levelMap2.wid] & 4 == 0) {
                        if (flag2) {
                            if ((this : Entity)._level == null) {
                                levelMap3 = null;
                            } else {
                                levelMap3 = (this : Entity)._level.map;
                            }
                            if (n2 >= 0 && n2 < levelMap3.wid && n3 >= 0 && n3 < levelMap3.hei) {
                                if (levelMap3.collisions[n2 + n3 * levelMap3.wid] & 8 != 0) {
                                    if (levelMap3.hasColl(n2, n3 + 1)) {
                                        var roundtripIndex = n3 - 1;
                                        flag3 = n2 >= 0 && n2 < levelMap3.wid && roundtripIndex >= 0 && roundtripIndex < levelMap3.hei && levelMap3.collisions[n2 + (roundtripIndex) * levelMap3.wid] & 512 != 0;
                                    } else {
                                        flag3 = true;
                                    }
                                } else {
                                    flag3 = false;
                                }
                            } else {
                                flag3 = false;
                            }
                        } else {
                            flag3 = false;
                        }
                    } else {
                        flag3 = true;
                    }
                    var flag4: Bool;
                    if (!flag3) {
                        var levelMap4: LevelMap = ((this : Entity)._level == null ? null : (this : Entity)._level.map);
                        var n10: Int;
                        n10 = cast(n, Int);
                        var n11: Int;
                        n11 = n2 + n3 * levelMap4.wid;
                        if (n11 >= levelMap4.fastSpots.length) {
                            flag4 = false;
                        } else {
                            var fastSpot: SpotFlags;
                            fastSpot = levelMap4.fastSpots[n11];
                            if (fastSpot != null && (n10 > 31 ? fastSpot.high : fastSpot.low) & 1 << n10 != 0) { flag4 = true; } else { flag4 = false; }
                        }
                    } else {
                        flag4 = true;
                    }
                    var flag5: Bool;
                    if (flag4) {
                        var levelMap5: LevelMap = ((this : Entity)._level == null ? null : (this : Entity)._level.map);
                        var levelMap6: LevelMap;
                        var flag6: Bool;
                        if (!(n4 >= 0 && n4 < levelMap5.wid && n5 >= 0 && n5 < levelMap5.hei) || levelMap5.hasColl(n4, n5) && levelMap5.collisions[n4 + n5 * levelMap5.wid] & 4 == 0) {
                            if (flag2) {
                                if ((this : Entity)._level == null) {
                                    levelMap6 = null;
                                } else {
                                    levelMap6 = (this : Entity)._level.map;
                                }
                                if (n4 >= 0 && n4 < levelMap6.wid && n5 >= 0 && n5 < levelMap6.hei) {
                                    if (levelMap6.collisions[n4 + n5 * levelMap6.wid] & 8 != 0) {
                                        if (levelMap6.hasColl(n4, n5 + 1)) {
                                            var roundtripIndex = n5 - 1;
                                            flag6 = n4 >= 0 && n4 < levelMap6.wid && roundtripIndex >= 0 && roundtripIndex < levelMap6.hei && levelMap6.collisions[n4 + (roundtripIndex) * levelMap6.wid] & 512 != 0;
                                        } else {
                                            flag6 = true;
                                        }
                                    } else {
                                        flag6 = false;
                                    }
                                } else {
                                    flag6 = false;
                                }
                            } else {
                                flag6 = false;
                            }
                        } else {
                            flag6 = true;
                        }
                        var flag7: Bool;
                        if (!flag6) {
                            var levelMap7: LevelMap = ((this : Entity)._level == null ? null : (this : Entity)._level.map);
                            var n12: Int;
                            n12 = cast(n, Int);
                            var n13: Int;
                            n13 = n4 + n5 * levelMap7.wid;
                            if (n13 >= levelMap7.fastSpots.length) {
                                flag7 = false;
                            } else {
                                var fastSpot2: SpotFlags;
                                fastSpot2 = levelMap7.fastSpots[n13];
                                if (fastSpot2 != null && (n12 > 31 ? fastSpot2.high : fastSpot2.low) & 1 << n12 != 0) { flag7 = true; } else { flag7 = false; }
                            }
                        } else {
                            flag7 = true;
                        }
                        flag5 = !flag7;
                    } else {
                        flag5 = true;
                    }
                    if (flag5) {
                        flag = false;
                    } else {
                        var n14: Int;
                        n14 = n5 - n3;
                        var n15: Int;
                        n15 = n4 - n2;
                        var n16: Int;
                        n16 = (n14 < 0 ? -n14 : n14);
                        var n17: Int;
                        n17 = (n15 < 0 ? -n15 : n15);
                        var flag8: Bool;
                        flag8 = n16 > n17;
                        if (flag8) {
                            n6 = n3;
                            n7 = n2;
                            n8 = n5;
                            n9 = n4;
                        }
                        if (n8 < n6) {
                            var n18: Int;
                            n18 = n6;
                            n6 = n8;
                            n8 = n18;
                            var n19: Int;
                            n19 = n7;
                            n7 = n9;
                            n9 = n19;
                        }
                        var n20: Int;
                        n20 = n8 - n6;
                        var n21: Int;
                        n21 = n9 - n7;
                        var n22: Int;
                        var n23: Int = (n21 < 0 ? -n21 : n21);
                        n22 = Math.floor(n23);
                        var n24: Int;
                        n24 = Math.floor(n20 / 2.0);
                        var n25: Int;
                        n25 = n7;
                        var n26: Int;
                        n26 = (n7 < n9 ? 1 : -1);
                        var flag9: Bool;
                        flag9 = true;
                        if (flag8) {
                            for (i in n6...(n8 + 1)) {
                                var levelMap8: LevelMap = (roundtripReceiver._level == null ? null : roundtripReceiver._level.map);
                                var levelMap9: LevelMap;
                                var flag10: Bool;
                                if (!(n25 >= 0 && n25 < levelMap8.wid && i >= 0 && i < levelMap8.hei) || (n25 >= 0 && n25 < levelMap8.wid && i >= 0 && i < levelMap8.hei ? levelMap8.collisions[n25 + i * levelMap8.wid] & 1 != 0 : true) && levelMap8.collisions[n25 + i * levelMap8.wid] & 4 == 0) {
                                    if (flag2) {
                                        if (roundtripReceiver._level == null) {
                                            levelMap9 = null;
                                        } else {
                                            levelMap9 = roundtripReceiver._level.map;
                                        }
                                        if (n25 >= 0 && n25 < levelMap9.wid && i >= 0 && i < levelMap9.hei) {
                                            if (levelMap9.collisions[n25 + i * levelMap9.wid] & 8 != 0) {
                                                if (levelMap9.hasColl(n25, i + 1)) {
                                                    var roundtripIndex = i - 1;
                                                    flag10 = n25 >= 0 && n25 < levelMap9.wid && roundtripIndex >= 0 && roundtripIndex < levelMap9.hei && levelMap9.collisions[n25 + (roundtripIndex) * levelMap9.wid] & 512 != 0;
                                                } else {
                                                    flag10 = true;
                                                }
                                            } else {
                                                flag10 = false;
                                            }
                                        } else {
                                            flag10 = false;
                                        }
                                    } else {
                                        flag10 = false;
                                    }
                                } else {
                                    flag10 = true;
                                }
                                var flag11: Bool;
                                if (!flag10) {
                                    var levelMap10: LevelMap = (roundtripReceiver._level == null ? null : roundtripReceiver._level.map);
                                    var n27: Int;
                                    n27 = cast(n, Int);
                                    var n28: Int;
                                    n28 = n25 + i * levelMap10.wid;
                                    if (n28 >= levelMap10.fastSpots.length) {
                                        flag11 = false;
                                    } else {
                                        var fastSpot3: SpotFlags;
                                        fastSpot3 = levelMap10.fastSpots[n28];
                                        if (fastSpot3 != null && (n27 > 31 ? fastSpot3.high : fastSpot3.low) & 1 << n27 != 0) { flag11 = true; } else { flag11 = false; }
                                    }
                                } else {
                                    flag11 = true;
                                }
                                if (!flag11) {
                                    flag9 = false;
                                    break;
                                }
                                var n29: Int;
                                n29 = n24 - n22;
                                n24 = n29;
                                if (n29 < 0) {
                                    n25 += n26;
                                    n24 += n20;
                                }
                            }
                        } else {
                            for (i2 in n6...(n8 + 1)) {
                                var levelMap11: LevelMap = (roundtripReceiver._level == null ? null : roundtripReceiver._level.map);
                                var levelMap12: LevelMap;
                                var flag12: Bool;
                                if (!(i2 >= 0 && i2 < levelMap11.wid && n25 >= 0 && n25 < levelMap11.hei) || (i2 >= 0 && i2 < levelMap11.wid && n25 >= 0 && n25 < levelMap11.hei ? levelMap11.collisions[i2 + n25 * levelMap11.wid] & 1 != 0 : true) && levelMap11.collisions[i2 + n25 * levelMap11.wid] & 4 == 0) {
                                    if (flag2) {
                                        if (roundtripReceiver._level == null) {
                                            levelMap12 = null;
                                        } else {
                                            levelMap12 = roundtripReceiver._level.map;
                                        }
                                        if (i2 >= 0 && i2 < levelMap12.wid && n25 >= 0 && n25 < levelMap12.hei) {
                                            if (levelMap12.collisions[i2 + n25 * levelMap12.wid] & 8 != 0) {
                                                if (levelMap12.hasColl(i2, n25 + 1)) {
                                                    var roundtripIndex = n25 - 1;
                                                    flag12 = i2 >= 0 && i2 < levelMap12.wid && roundtripIndex >= 0 && roundtripIndex < levelMap12.hei && levelMap12.collisions[i2 + (roundtripIndex) * levelMap12.wid] & 512 != 0;
                                                } else {
                                                    flag12 = true;
                                                }
                                            } else {
                                                flag12 = false;
                                            }
                                        } else {
                                            flag12 = false;
                                        }
                                    } else {
                                        flag12 = false;
                                    }
                                } else {
                                    flag12 = true;
                                }
                                var flag13: Bool;
                                if (!flag12) {
                                    var levelMap13: LevelMap = (roundtripReceiver._level == null ? null : roundtripReceiver._level.map);
                                    var n30: Int;
                                    n30 = cast(n, Int);
                                    var n31: Int;
                                    n31 = i2 + n25 * levelMap13.wid;
                                    if (n31 >= levelMap13.fastSpots.length) {
                                        flag13 = false;
                                    } else {
                                        var fastSpot4: SpotFlags;
                                        fastSpot4 = levelMap13.fastSpots[n31];
                                        if (fastSpot4 != null && (n30 > 31 ? fastSpot4.high : fastSpot4.low) & 1 << n30 != 0) { flag13 = true; } else { flag13 = false; }
                                    }
                                } else {
                                    flag13 = true;
                                }
                                if (!flag13) {
                                    flag9 = false;
                                    break;
                                }
                                var n32: Int;
                                n32 = n24 - n22;
                                n24 = n32;
                                if (n32 < 0) {
                                    n25 += n26;
                                    n24 += n20;
                                }
                            }
                        }
                        flag = flag9;
                    }
                } else {
                    var n33: Int;
                    n33 = n2;
                    var n34: Int;
                    n34 = n3;
                    var n35: Int;
                    n35 = n4;
                    var n36: Int;
                    n36 = n5;
                    var isPositionEmptyWithoutOneWay: ((Int, Int) -> Bool) = (flag2 ? this.isPositionEmptyWithoutOneWay : this.isPositionEmpty);
                    if (!(isPositionEmptyWithoutOneWay(n2, n3) && isPositionEmptyWithoutOneWay(n4, n5))) {
                        flag = false;
                    } else {
                        var n37: Int;
                        n37 = n5 - n3;
                        var n38: Int;
                        n38 = n4 - n2;
                        var n39: Int;
                        n39 = (n37 < 0 ? -n37 : n37);
                        var n40: Int;
                        n40 = (n38 < 0 ? -n38 : n38);
                        var flag14: Bool;
                        flag14 = n39 > n40;
                        if (flag14) {
                            n33 = n3;
                            n34 = n2;
                            n35 = n5;
                            n36 = n4;
                        }
                        if (n35 < n33) {
                            var n41: Int;
                            n41 = n33;
                            n33 = n35;
                            n35 = n41;
                            var n42: Int;
                            n42 = n34;
                            n34 = n36;
                            n36 = n42;
                        }
                        var n43: Int;
                        n43 = n35 - n33;
                        var n44: Int;
                        n44 = n36 - n34;
                        var n45: Int;
                        var n46: Int = (n44 < 0 ? -n44 : n44);
                        n45 = Math.floor(n46);
                        var n47: Int;
                        n47 = Math.floor(n43 / 2.0);
                        var n48: Int;
                        n48 = n34;
                        var n49: Int;
                        n49 = (n34 < n36 ? 1 : -1);
                        var flag15: Bool;
                        flag15 = true;
                        if (flag14) {
                            for (i3 in n33...(n35 + 1)) {
                                if (!isPositionEmptyWithoutOneWay(n48, i3)) {
                                    flag15 = false;
                                    break;
                                }
                                var n50: Int;
                                n50 = n47 - n45;
                                n47 = n50;
                                if (n50 < 0) {
                                    n48 += n49;
                                    n47 += n43;
                                }
                            }
                        } else {
                            for (i4 in n33...(n35 + 1)) {
                                if (!isPositionEmptyWithoutOneWay(i4, n48)) {
                                    flag15 = false;
                                    break;
                                }
                                var n51: Int;
                                n51 = n47 - n45;
                                n47 = n51;
                                if (n51 < 0) {
                                    n48 += n49;
                                    n47 += n43;
                                }
                            }
                        }
                        flag = flag15;
                    }
                }
            }
        } else {
            flag = false;
        }
        var flag16: Bool;
        if (flag && this.progress <= 2) {
            if (h._level != null) {
                var levelMap14: LevelMap = (h._level == null ? null : h._level.map);
                if (levelMap14 != null) {
                    var levelMap15: LevelMap = (h._level == null ? null : h._level.map);
                    var hCx2: Int;
                    hCx2 = h.cx;
                    var n52: Int;
                    n52 = h.cy + 1;
                    var levelMap16: LevelMap;
                    var cx: Int;
                    var cy: Int;
                    if ((levelMap15.hasColl(hCx2, n52)) && h.yr >= (h._level == null ? null : h._level.map).getGroundYr(h.cx, h.cy, h.xr, h.yr) && h.dy == 0.0) {
                        flag16 = true;
                    } else {
                        if (!h.ignoreSlopes && Math.abs(h.dy) < 0.1) {
                            if (h._level == null) {
                                levelMap16 = null;
                            } else {
                                levelMap16 = h._level.map;
                            }
                            cx = h.cx;
                            cy = h.cy;
                            flag16 = cx >= 0 && cx < levelMap16.wid && cy >= 0 && cy < levelMap16.hei && levelMap16.collisions[cx + cy * levelMap16.wid] & 512 != 0;
                        } else {
                            flag16 = false;
                        }
                    }
                } else {
                    flag16 = false;
                }
            } else {
                flag16 = false;
            }
        } else {
            flag16 = false;
        }
        if (flag16 && !this._level.game.hasCinematic() && !this.cd._hasSetF(880803840, 99999.0 * this.cd.baseFps, false)) {
            this.onActivate(h, false);
        }
        if (!this._level.game.hasCinematic() && !this.cd.fastCheck.exists(228589568)) {
            var gameHero: en.Hero = this._level.game.hero;
            var dir: Int = this.dir;
            var dir3: Int = (gameHero == null ? this.dir : ((gameHero.cx + gameHero.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1));
            var flag17: Bool;
            if (dir != dir3) {
                var value5: Float;
                value5 = this._level.game.hero.cx - this.cx;
                flag17 = (value5 < 0.0 ? -value5 : value5) >= 2.0;
            } else {
                flag17 = false;
            }
            this.setHeadFlip(flag17);
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.npc.Tailor.__eclids;
    }
}
