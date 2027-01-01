// This file has been completely decompiled.
package en.inter.exit;

import level.LevelMap;
import level.LevelTypes.SpotFlags;
import ui.Confirmation;
import libs.RandDeck;
import libs.data.GetText;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.SpriteLib;
import libs.heaps.slib.HSpriteBatch;
import light.TopFx;
import steam.Api;

class FisherBarqueExit extends en.inter.Exit {
    @:generated public static var __eclids: Array<Int> = [60899, 52268, 47977, 38538];

    @:s public var greetDistance: Int;
    public var isMoving: Bool = false;
    @:s public var baseY: Float;
    public var yBounce: Float;
    public var sbWaterFx: HSpriteBatch;

    public function new(lvl: pr.Level, x: Int, y: Int, destLevel: String) {
        super(lvl, x, y, destLevel, null, null);
        this.greetDistance = 7;
        this.hei = 96.0;
        this.radius = 48.0;
        this.onScreenPadding = 480;
    }

    public var frontX(get, never): Float;
    public function get_frontX(): Float {
        return this.getFootX() + this.dir * 103;
    }

    public var frontY(get, never): Float;
    public function get_frontY(): Float {
        return this.getFootY() + this.yBounce + 50.0;
    }

    public var backX(get, never): Float;
    public function get_backX(): Float {
        return this.getFootX() - this.dir * 206;
    }

    public var backY(get, never): Float;
    public function get_backY(): Float {
        return this.frontY;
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
        super.initSprite(Assets.lib.get("atlas/fisherman.atlas"), "fishermanBoat/fishermanBoatIdle", 0.5, 0.8074, Const.DP_FOREGROUND, null, null, null);
        this.spr.anim.registerStateAnim("fishermanBoat/fishermanBoatIdle", 0, 0.2, null);
        this.spr.anim.registerStateAnim("fishermanBoat/fishermanBoatTalk", 1, 0.2, () -> this.cd.has("keepSaying"));
        this.baseY = this.getFootY();
        super.set_easeSpritePos(true);
        this.isAlwaysUpdated = true;
        var s: TopFx = new TopFx(null);
        this._level.scroller.addChildAt(s, Const.DP_ROOM_MAIN_FX);
        var assetsFx: SpriteLib = Assets.fx;
        if (assetsFx.pages.length > 1) {
            throw "Cannot access tile when there is multiple pages";
        }
        this.sbWaterFx = new HSpriteBatch(assetsFx.pages[0], s);
        this.sbWaterFx.hasRotationScale = true;
    }

    public override function startExitCinematic(hero: en.Hero): Void {
        var game: pr.Game = pr.Game.ME;
        var flag: Bool;
        if (game != null) {
            var id: tool.DLCId = tool.DLCId.TheQueenAndTheSea;
            tool.DLC.installMaskCacheDirty = true;
            var installMaskCacheDirty: Bool = tool.DLC.installMaskCacheDirty;
            if (installMaskCacheDirty) {
                var installMask: Int = 0;
                var n: Int = 1;
                for (allEnum in Type.allEnums(tool.DLCId)) {
                    if (Api.isDlcInstalled(tool.DLC.getSteamId(allEnum))) {
                        installMask = installMask | n;
                    }
                    n = n << 1;
                }
                tool.DLC.installMask = installMask;
                installMaskCacheDirty = false;
                tool.DLC.installMaskCacheDirty = false;
            }
            switch (id) {
                case RiseOfTheGiant:
                    installMaskCacheDirty = tool.DLC.installMask & 1 != 0;
                case BadSeed:
                    installMaskCacheDirty = tool.DLC.installMask & 2 != 0;
                case FatalFalls:
                    installMaskCacheDirty = tool.DLC.installMask & 4 != 0;
                case TheQueenAndTheSea:
                    installMaskCacheDirty = tool.DLC.installMask & 8 != 0;
                case Purple:
                    installMaskCacheDirty = tool.DLC.installMask & 16 != 0;
            }
            if (installMaskCacheDirty) {
                flag = true;
            } else {
                var label: String = Lang.t.get("Nécessite le DLC ::dlcName::", { _dlcName: tool.DLC.getDLCName(id) });
                var label2: String = Lang.t.get("Aller sur la boutique || PC terminology for Shop", null);
                var game: pr.Game = pr.Game.ME;
                if (game != null && tool.DLC.canShowStore()) {
                    game.modalPause();
                    new Confirmation(null, label, () -> {
        game.resume();
        tool.DLC.showStore(id);
        return;
    }, () -> game.resume(), label2, Lang.t.get("Annuler", null), null);
                } else {
                    super.popError(label, null);
                }
                flag = false;
            }
        } else {
            flag = false;
        }
        if (flag) {
            this.trulyStartExitCinematic(hero);
        }
    }

    public function trulyStartExitCinematic(hero: en.Hero): Void {
        var play: AnimManager = this.spr.anim.play("fishermanBoat/fishermanBoatprep", null, null);
        play.setSpeed(0.2);
        play.play("fishermanBoat/fishermanBoatGoIdle", 99999, true);
        if (!play.destroyed && play.stack.length > 0) {
            play.stack[play.stack.length - 1].speed = 0.2;
        }
        new cine.ExitLevelBarque(this._level.game, hero, this, this.destLevel);
    }

    public function onGreet(h: en.Hero): Void {
        if (cast(this._level.game.user.story.getNpcProgress(NpcId.Fisherfish), Int) < 3) {
            var gc: GameCinematic = new GameCinematic();
            gc.cm.create({
                h.lookAt(this);
                this._level.viewport.track(this, null);
                400;
                gc.heroWalkUntil(h, this.getFootX() + this.dir * 24 * 1.5, -this.dir, (null : (Void -> Void)));
                end;
                h.lookAt(this);
                100;
                this.say(Lang.t._("So you came! || Fisherman second encounter, first time"), null, null, null);
                end;
                this.say(Lang.t._("We'll set sail as soon as you're ready."), null, null, null);
                end;
                this.say(Lang.t._("Be advised that what's lurking in the Shipwreck is really... unsavory, even by my standards."), null, null, null);
                end;
                this.say(Lang.t._("But I'm sure you didn't come that far to get cold feet, did you?"), null, null, null);
                end;
                h.spr.anim.stopWithStateAnims();
                this.closeSay();
                this._level.viewport.track(h, null);
                this.cd.unset("keepTalking");
                gc.destroyed = true;
            });
            var user: User = this.getUser();
            user.story.incNpcProgress(NpcId.Fisherfish);
        } else {
            super.say(Lang.t._("Ready to go? || Fisherman asking hero before going to Shipwreck"), null, null, null);
        }
    }

    public function canGreet(h: en.Hero): Bool {
        return true;
    }

    public override function getDestName(): String {
        if (this.destLevel == null) {
            return null;
        }
        var level2: Data.Level;
        if (this.destLevel == null) {
            level2 = null;
        } else {
            var levelData = Data.level.byId.get(this.destLevel);
            var transitionTo: Data.Level = (levelData.transitionTo != null ? (cast (levelData.transitionTo)) : levelData);
            level2 = transitionTo;
        }
        if (level2.id == Data.LevelKind.ModedLevel && this.destName != null) {
            return Lang.t.untranslated(this.destName);
        }
        var langT2: GetText = Lang.t;
        var langT: GetText = Lang.t;
        var level3: Data.Level;
        if (this.destLevel == null) {
            level3 = null;
        } else {
            var levelData = Data.level.byId.get(this.destLevel);
            var transitionTo2: Data.Level = (levelData.transitionTo != null ? (cast (levelData.transitionTo)) : levelData);
            level3 = transitionTo2;
        }
        return langT2._("Sail to ::destName::",{ destName: langT.get(level3.name, null) });
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        var fx2: Fx = this._level.fx;
        var sbWaterFx: HSpriteBatch = this.sbWaterFx;
        var backX: Float = this.backX;
        var frontX: Float = this.frontX;
        fx2.waterWaveSurface(sbWaterFx, backX + Math.random() * (frontX - backX), this.frontY, 0.0, 16777215);
        this._level.fx.waterPoolSurface(this.getFootX(), this.frontY);
        if (!this.isMoving) {
            this.yBounce = 3.0 * Math.cos(pr.Game.ME.ftime * 0.04);
            super.setPosPixel(this.spr.x, this.baseY - this.yBounce);
        } else {
            var fx4: Fx = this._level.fx;
            var frontX2: Float = this.frontX;
            var frontY: Float = this.frontY;
            var dx2: Float = this.dx;
            fx4.fisherboatWaves(frontX2, frontY, (dx2 < 0.0 ? -dx2 : dx2) * 4.0, this.dir);
            var fx3: Fx = this._level.fx;
            var backX2: Float = this.backX;
            var backY: Float = this.backY;
            var dx3: Float = this.dx;
            fx3.fisherboatWaves(backX2, backY, (dx3 < 0.0 ? -dx3 : dx3) * 1.5, this.dir);
        }
        var flag: Bool;
        if (!this._level.game.hasCinematic()) {
            var gameHero: en.Hero = this._level.game.hero;
            var dist: Float;
            if (gameHero == null) {
                dist = 99999.0;
            } else {
                var distSq: Float;
                if (gameHero == null) {
                    distSq = 99999.0;
                } else {
                    var roundtripScale:Float = 0.020833333333333332;
                    var dx: Float = this.cx + this.xr - (gameHero.cx + gameHero.xr);
                    var centerY: Float = this.cy + this.yr - roundtripScale * this.hei - (gameHero.cy + gameHero.yr - roundtripScale * gameHero.hei);
                    distSq = dx * dx + centerY * centerY;
                }
                dist = Math.sqrt(distSq);
            }
            flag = dist <= this.greetDistance;
        } else {
            flag = false;
        }
        var flag2: Bool;
        if (flag) {
            var gameHero2: en.Hero = this._level.game.hero;
            flag2 = this.sightCheck(gameHero2);
        } else {
            flag2 = false;
        }
        if (flag2 && this.canGreet(this._level.game.hero) && !this.cd.hasSetS("greet", 99999.0, false)) {
            this.onGreet(this._level.game.hero);
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.exit.FisherBarqueExit.__eclids;
    }
}
