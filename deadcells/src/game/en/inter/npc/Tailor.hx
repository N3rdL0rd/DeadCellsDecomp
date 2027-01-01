// This file has been completely decompiled.
package en.inter.npc;

import level.LevelMap;
import level.LevelTypes.SpotFlags;
import level.Room;
import en.inter.Skinner;
import libs.RandDeck;
import libs.data.GetText;
import libs.heaps.slib.AnimManager;
import tool.Weapon;
import en.Active;

class Tailor extends en.inter.Npc {
    @:generated public static var __eclids: Array<Int> = [21542, 151, 47977, 38538];

    public var headFlip: Bool = false;
    @:s public var daughter: en.inter.npc.TailorDaughter;

    public function new(lvl: pr.Level, r: Room) {
        super(lvl, NpcId.Tailor);
        super.autoPlace(r, "tailor", null);
        this.hei = 72.0;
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
        if (this.cd.has("talking")) {
            return this.headFlip;
        }
        return false;
    });
        this.spr.get_anim().registerStateAnim("taylorTalk", 2, 0.25, () -> this.cd.has("talking"));
        this.spr.get_anim().registerStateAnim("taylorIdleFlip", 1, 0.25, () -> this.headFlip);
        this.spr.get_anim().registerStateAnim("taylorIdle", 0, 0.25, null);
        Assets.lib.get("atlas/heroSkins.atlas");
    }

    public function setHeadFlip(v: Bool): Void {
        this.headFlip = v;
    }

    public override function initSpeechDeck(): Void {
        this.speechSfxDeck = new RandDeck(null);
        this.speechSfxDeck.push(hxd.Res.sfx.npc.npc_speech_taylor1);
        this.speechSfxDeck.push(hxd.Res.sfx.npc.npc_speech_taylor2);
        this.speechSfxDeck.push(hxd.Res.sfx.npc.npc_speech_taylor3);
        this.speechSfxDeck.push(hxd.Res.sfx.npc.npc_speech_taylor4);
        this.speechSfxDeck.push(hxd.Res.sfx.npc.npc_speech_taylor5);
        this.speechSfxDeck.push(hxd.Res.sfx.npc.npc_speech_taylor6);
        this.speechSfxDeck.push(hxd.Res.sfx.npc.npc_speech_taylor7);
        this.speechSfxDeck.push(hxd.Res.sfx.npc.npc_speech_taylor8);
        this.speechSfxDeck.shuffle();
    }

    public override function onActivate(by: en.Hero, lp: Bool): Void {
        super.onActivate(by, lp);
        var hero: en.Hero = by;
        var skinner: Skinner = this._level.getEntities(en.inter.Skinner)[0];
        if (this.progress == 0) {
            for (fe in this._level.getEntities(en.FocusEntity)) {
                var roomAt=fe._level==null?null:(fe._level==null?null:fe._level.map).getRoomAt(fe.cx,fe.cy);var roomAt2=skinner._level==null?null:(skinner._level==null?null:skinner._level.map).getRoomAt(skinner.cx,skinner.cy);
                if (roomAt == roomAt2) {
                    fe.isActive = false;
                }
            }
            var gc: GameCinematic = new GameCinematic();
            gc.cm.create({
                300;
                hero.spr.get_anim().play("what", null, null);
                this._level.fx.attackAnnounce(hero);
                300 >> this._level.viewport.track(this, null);
                300 >> this.say(Lang.t._("Et bah c'est pas trop tôt !"), null, null, null);
                end;
                this.closeAllSays();
                this.say(Lang.t._("Approchez, approchez je vais pas vous couper..."), null, null, null);
                end;
                this.closeAllSays();
                gc.heroWalkUntilEntity(hero, this, cast 96, (null : Void -> Void));
                end("walk");
                this.say(Lang.t._("Je suis le Tailleur. Grâce à moi, vous pourrez changer de style, juste derrière, là."), null, null, null);
                end;
                this.closeAllSays();
                this.setHeadFlip(true);
                this._level.viewport.goTo((skinner.cx + skinner.xr) * 24.0, (skinner.cy + skinner.yr) * 24.0 - skinner.hei * 0.5 - 100.0, null);
                2000;
                this.say(Lang.t._("J'ai passé un... marché dirons nous, avec notre \"ami\" commun le Collecteur."), null, null, null);
                end;
                this.setHeadFlip(false);
                this._level.viewport.track(this, null);
                this.say(Lang.t._("Vous lui apportez des schémas de tenue, et je vous les confectionne !"), null, null, null);
                end;
                this.closeAllSays();
                this.h.spr.get_anim().play("ohYes", null, null);
                1000;
                this.onComplete();
                gc.destroyed = true;
            });
            gc.onSkip = this.onComplete;
        } else {
            var user: User;
            if(this.progress == 1 && (
            this._level==null?null:this._level.game.user).countUnlockedSkin()>15){
                var gc: GameCinematic = new GameCinematic();
                gc.cm.create({
                    this._level.viewport.track(this, null);
                    this.closeAllSays();
                    this.say(Lang.t._("U34_UNLOCK_SCISSOR_CINE_1"), null, null, null);
                    end;
                    this.say(Lang.t._("U34_UNLOCK_SCISSOR_CINE_2"), null, null, null);
                    end;
                    this.closeAllSays();
                    this.onComplete();
                    gc.destroyed = true;
                });
                gc.onSkip = this.onComplete;
            } else {
                if (this.progress == 2) {
                    user = this.getUser();
                    if (user.countUnlockedSkin() > 50 && this.daughter != null) {
                        var gc=new GameCinematic();
                        gc.cm.create({
                            this._level.viewport.track(this, null);
                            gc.heroWalkUntil(by, (this.cx - 3) * 24, 1, (null : Void -> Void));
                            end;
                        });
                        gc.cm.__add(function() {
                            var direction=1;    var arg0Daughter: en.inter.npc.TailorDaughter = this.daughter;
                            if (arg0Daughter.onDirChange != null && arg0Daughter.dir != direction) {
                                arg0Daughter.onDirChange(1);
                            }
                            @:bypassAccessor arg0Daughter.dir = 1;
                        }, 0, null);
                        gc.cm.__add(() -> this.closeAllSays(), 0, null);
                        gc.cm.__add(() -> this.daughter.say(Lang.t._("U34_UNLOCK_COMB_CINE_1"), null, null, null), 0, null);
                        gc.cm.__add(function() {}, 0, "");
                        gc.cm.__add(() -> this.daughter.say(Lang.t._("U34_UNLOCK_COMB_CINE_2"), null, null, null), 0, null);
                        gc.cm.__add(function() {}, 0, "");
                        gc.cm.__add(() -> this.daughter.say(Lang.t._("U34_UNLOCK_COMB_CINE_3"), null, null, null), 0, null);
                        gc.cm.__add(function() {}, 0, "");
                        gc.cm.__add(() -> this.closeAllSays(), 0, null);
                        gc.cm.__add(() -> this.onComplete(), 0, null);
                        gc.cm.__add(function() { gc.destroyed = true; }, 0, null);
                        gc.onSkip = this.onComplete;
                    }
                }
            }
        }
    }

    public function dance(): Void {
        super.lookAt(this._level.game.hero);
        var txts: Array<String> = [
            Lang.t._("Vous êtes MA-GNI-FIQUE !"),
            Lang.t._("SU-PERBE !"),
            Lang.t._("Si seulement Karl pouvait vous voir..."),
            Lang.t._("J'ADORE, J'ADHÈRE")
        ];
        this.sayAside(txts[Std.random(txts.length)]);
        this.spr.get_anim().play("taylorDance", 10, null).setSpeed(0.5);
        this._level.lAudio.playEventAt(hxd.Res.sfx.npc.skinner_cissor, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
        this.spr.get_anim().onEachLoop(function(): Void { var target = this._level.lAudio; target.playEventAt(hxd.Res.sfx.npc.skinner_cissor, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null); });
    }

    public override function onFocus(): Void {
    }

    public function onComplete(): Void {
        var enumParam: String;
        var str: String;
        var user: User;
        var user2: User;
        var skinner: Skinner = this._level.getEntities(en.inter.Skinner)[0];
        for (fe in this._level.getEntities(en.FocusEntity)) {
            var roomAt2: Room;
            if (fe._level == null) {
                roomAt2 = null;
            } else {
                var levelMap: LevelMap = fe.getLevelMap();
                roomAt2 = levelMap.getRoomAt(fe.cx, fe.cy);
            }
            var roomAt: Room;
            if (skinner._level == null) {
                roomAt = null;
            } else {
                var levelMap2: LevelMap = skinner.getLevelMap();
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
            var user3: User = this.getUser();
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
            var e: en.inter.ItemDrop = tool.utils.ItemUtils.dropAndUnlockItem(game, i.getKindId(), this.cx, this.cy - 1);
            e.onDropAsLoot();
            e.dx = 0.8 * this.dir;
        }
        this._level.game.hero.spr.get_anim().stopWithStateAnims();
        user = this.getUser();
        user.story.incNpcProgress(this.npcId);
        user2 = this.getUser();
        this.progress = cast(user2.story.getNpcProgress(this.npcId), Int);
        super.closeAllSays();
        super.stopTalking();
        this._level.viewport.track(this._level.game.hero, null);
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        var h: en.Hero = this._level.game.hero;
        var dist: Float;
        if (h == null) {
            dist = 99999.0;
        } else {
            var distSq: Float;
            if (h == null) {
                distSq = 99999.0;
            } else {
                var roundtripScale:Float = 0.020833333333333332;
                var dx: Float = this.cx + this.xr - (h.cx + h.xr);
                var centerY: Float = this.cy + this.yr - roundtripScale * this.hei - (h.cy + h.yr - roundtripScale * h.hei);
                distSq = dx * dx + centerY * centerY;
            }
            dist = Math.sqrt(distSq);
        }
        var flag: Bool;
        if (dist <= 10.0) {
            flag = this.sightCheck(h);
        } else {
            flag = false;
        }
        var flag16: Bool;
        if (flag && this.progress <= 2) {
            if (h._level != null) {
                var levelMap14: LevelMap = h.getLevelMap();
                if (levelMap14 != null) {
                    var levelMap15: LevelMap = h.getLevelMap();
                    var hCx2: Int = h.cx;
                    var belowHCy: Int = h.cy + 1;
                    var levelMap16: LevelMap;
                    var cx: Int;
                    var cy: Int;
                    if ((levelMap15.hasColl(hCx2, belowHCy)) && h.yr >= h.getLevelMap().getGroundYr(h.cx, h.cy, h.xr, h.yr) && h.dy == 0.0) {
                        flag16 = true;
                    } else {
                        if (!h.ignoreSlopes && Math.abs(h.dy) < 0.1) {
                            levelMap16 = h.getLevelMap();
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
        if (flag16 && !this._level.game.hasCinematic() && !this.cd.hasSetS("autoChat", 99999.0, false)) {
            this.onActivate(h, false);
        }
        if (!this._level.game.hasCinematic() && !this.cd.has("talking")) {
            var gameHero: en.Hero = this._level.game.hero;
            var dir: Int = this.dir;
            var dir3: Int = (gameHero == null ? this.dir : ((gameHero.cx + gameHero.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1));
            var tooFar: Bool;
            if (dir != dir3) {
                var dx: Float = this._level.game.hero.cx - this.cx;
                tooFar = (dx < 0.0 ? -dx : dx) >= 2.0;
            } else {
                tooFar = false;
            }
            this.setHeadFlip(tooFar);
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.npc.Tailor.__eclids;
    }
}
