// This file has been completely decompiled.
package en.inter.npc;

import cine.br.BrArchitectFirstMet;
import level.LevelMap;
import level.LevelTypes.SpotFlags;
import level.Room;
import libs.RandDeck;
import ui.sel.BossRushStatueSelector;

class Architect extends en.inter.Npc {
    @:generated public static var __eclids: Array<Int> = [53231, 151, 47977, 38538];

    public var headFlip: Bool = false;

    public function new(lvl: pr.Level, r: Room) {
        super(lvl, NpcId.Architect);
        super.autoPlace(r, "architect", 1);
    }

    public function setHeadFlip(v: Bool): Void {
        this.headFlip = v;
    }

    public override function init(): Void {
        this.visible = this._level.game.user.itemMeta.hasUnlockedItem("BossRushStatue");
        super.init();
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.initSprite(Assets.lib.get("atlas/architect.atlas"), "architectIdle", null, null, null, null, null, null);
        this.spr.get_anim().registerStateAnim("architectIdleFlip", 1, 0.15, () -> this.headFlip);
        this.spr.get_anim().registerStateAnim("architectIdle", 0, 0.15, null);
    }

    public override function initSpeechDeck(): Void {
        this.speechSfxDeck = new RandDeck(null);
        this.speechSfxDeck.push(hxd.Res.sfx.npc.npc_speech_architect1);
        this.speechSfxDeck.push(hxd.Res.sfx.npc.npc_speech_architect2);
        this.speechSfxDeck.push(hxd.Res.sfx.npc.npc_speech_architect3);
        this.speechSfxDeck.push(hxd.Res.sfx.npc.npc_speech_architect4);
        this.speechSfxDeck.push(hxd.Res.sfx.npc.npc_speech_architect5);
        this.speechSfxDeck.push(hxd.Res.sfx.npc.npc_speech_architect6);
        this.speechSfxDeck.push(hxd.Res.sfx.npc.npc_speech_architect7);
        this.speechSfxDeck.push(hxd.Res.sfx.npc.npc_speech_architect8);
        this.speechSfxDeck.shuffle();
    }

    public override function canBeActivated(by: en.Hero): Bool {
        return this._level.game.user.itemMeta.hasUnlockedItem("BossRushStatue");
    }

    public override function onActivate(by: en.Hero, lp: Bool): Void {
        super.onActivate(by, lp);
        new BossRushStatueSelector(this);
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        var absDx: Float;
        if (!this._level.game.hasCinematic() && !this.cd.has("talking")) {
            var gameHero: en.Hero = this._level.game.hero;
            var dir: Int;
            if (gameHero == null) {
                dir = this.dir;
            } else {
                dir = ((this.cx + this.xr) * 24.0 > (gameHero.cx + gameHero.xr) * 24.0 ? -1 : 1);
            }
            var tooFar: Bool;
            if (dir != this.dir) {
                var dx: Float = this._level.game.hero.cx - this.cx;
                absDx = (dx < 0.0 ? -dx : dx);
                tooFar = absDx >= 2.0;
            } else {
                tooFar = false;
            }
            this.setHeadFlip(tooFar);
        }
        var flag2: Bool;
        if (this.visible) {
            var gameHero2: en.Hero = this._level.game.hero;
            var value3: Float = (gameHero2 == null ? 99999.0 : Math.sqrt((gameHero2 == null ? 99999.0 : {
                var ratio: Float = 0.020833333333333332;
                var dx: Float = this.cx + this.xr - (gameHero2.cx + gameHero2.xr);
                var centerY: Float = this.cy + this.yr - ratio * this.hei - (gameHero2.cy + gameHero2.yr - ratio * gameHero2.hei);
                dx * dx + centerY * centerY;
            })));
            flag2 = value3 <= 10.0;
        } else {
            flag2 = false;
        }
        var flag3: Bool;
        if (flag2) {
            var gameHero3: en.Hero = this._level.game.hero;
            flag3 = this.sightCheck(gameHero3);
        } else {
            flag3 = false;
        }
        var flag17: Bool;
        if (flag3) {
            var gameHero4: en.Hero = this._level.game.hero;
            flag17 = gameHero4._level != null && gameHero4.getLevelMap() != null && (gameHero4.getLevelMap().hasColl(gameHero4.cx, gameHero4.cy + 1) && gameHero4.yr >= gameHero4.getLevelMap().getGroundYr(gameHero4.cx, gameHero4.cy, gameHero4.xr, gameHero4.yr) && gameHero4.dy == 0.0 || !gameHero4.ignoreSlopes && Math.abs(gameHero4.dy) < 0.1 && ({ var slopeMap: LevelMap = gameHero4.getLevelMap(); var slopeX: Int = gameHero4.cx; var slopeY: Int = gameHero4.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
        } else {
            flag17 = false;
        }
        if (flag17 && !this._level.game.hasCinematic() && !this.cd.hasSetS("cineStarted", 99999.0, false)) {
            this.checkForCine(this._level.game.hero);
        }
    }

    public function checkForCine(hero: en.Hero): Void {
        var user: User = this.getUser();
        this.progress = cast(user.story.getNpcProgress(NpcId.Architect), Int);
        if (this.progress == 0 && !pr.Game.ME.isBossRush()) {
            new BrArchitectFirstMet(this, hero);
        }
    }

    public function onEndCine(): Void {
        var user: User = this.getUser();
        user.story.incNpcProgress(NpcId.Architect);
        var user2: User = this.getUser();
        this.progress = cast(user2.story.getNpcProgress(NpcId.Architect), Int);
    }

    public function onSelectorClose(): Void {
        var user: User = this.getUser();
        user.story.setBitFlag(tool.HeadCheckHelper.guillainHeadFlagName, 1, true);
        if (tool.HeadCheckHelper.checkGuillainMeetHeads(null)) {
            this._level.game.log.head("Guillain");
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.npc.Architect.__eclids;
    }
}
