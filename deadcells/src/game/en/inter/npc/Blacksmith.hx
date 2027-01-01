// This file has been completely decompiled.
package en.inter.npc;

import cine.MeetBlacksmith;
import level.LevelMap;
import level.LevelTypes.SpotFlags;
import level.Room;
import ui.ForgeLegendary;
import ui.LightTip;
import libs.RandDeck;
import libs.data.GetText;

class Blacksmith extends en.inter.Npc {
    @:generated public static var __eclids: Array<Int> = [34862, 151, 47977, 38538];

    public var headFlip: Bool = false;

    public function new(lvl: pr.Level, r: Room) {
        super(lvl, NpcId.Blacksmith);
        super.autoPlace(r, "blacksmith", -1);
        this.xr = 0.5;
        this.radius = 36.0;
        this.hei = this.radius * 3.5;
        super.set_targetable(false);
        super.disableAllPhysics();
    }

    public function openUI(): Void {
        var user: User = this.getUser();
        user.story.counters.set("sawForge", 1);
        super.closeAllSays();
        new ForgeLegendary();
    }

    public override function initSpeechDeck(): Void {
        this.speechSfxDeck = new RandDeck(null);
        this.speechSfxDeck.push(hxd.Res.sfx.npc.npc_speech_forge1);
        this.speechSfxDeck.push(hxd.Res.sfx.npc.npc_speech_forge2);
        this.speechSfxDeck.push(hxd.Res.sfx.npc.npc_speech_forge3);
        this.speechSfxDeck.push(hxd.Res.sfx.npc.npc_speech_forge4);
        this.speechSfxDeck.push(hxd.Res.sfx.npc.npc_speech_forge5);
        this.speechSfxDeck.push(hxd.Res.sfx.npc.npc_speech_forge6);
        this.speechSfxDeck.push(hxd.Res.sfx.npc.npc_speech_forge7);
        this.speechSfxDeck.push(hxd.Res.sfx.npc.npc_speech_forge8);
        this.speechSfxDeck.shuffle();
    }

    public override function onActivate(by: en.Hero, lp: Bool): Void {
        super.onActivate(by, lp);
        if (this.cd.has("talked")) {
            this.openUI();
            return;
        }
        if (this.progress == 0) {
            var cd2: tool.Cooldown = this.cd;
            cd2.setF("talked", 99999.0 * this.cd.baseFps, false);
            new MeetBlacksmith(this);
        } else {
            this.openUI();
        }
    }

    public override function initGfx(): Void {
        super.initGfx();
        var isPurple: Bool = this._level.map.infos.dlcId == Data.DlcKind.Purple;
        super.initSprite(Assets.lib.get("atlas/blacksmith.atlas"), (isPurple ? "npcBlacksmithIdlePurple" : "npcBlacksmithIdle"), null, null, null, null, null, null);
        this.spr.get_anim().registerStateAnim((isPurple ? "npcBlacksmithIdleFlipPurple" : "npcBlacksmithIdleFlip"), 1, 0.2, () -> this.headFlip);
        this.spr.get_anim().registerStateAnim((isPurple ? "npcBlacksmithIdlePurple" : "npcBlacksmithIdle"), 0, 0.2, null);
    }

    public override function onFocus(): Void {
        super.onFocus();
        var e: LightTip = super.createLightTip(null);
        e.addActivate(Lang.t._("Parler"), null, null);
    }

    public function headLookAt(e: Entity, opposite: Null<Bool> = false): Void {
        var headFlip3: Bool;
        if (this.dir == 1) {
            var gameHero: en.Hero = this._level.game.hero;
            headFlip3 = (gameHero.cx + gameHero.xr) * 24.0 < (this.cx + this.xr) * 24.0;
        } else {
            var gameHero2: en.Hero = this._level.game.hero;
            headFlip3 = (gameHero2.cx + gameHero2.xr) * 24.0 > (this.cx + this.xr) * 24.0;
        }
        this.headFlip = headFlip3;
        if (cast(opposite, Bool)) {
            var headFlip: Bool = this.headFlip;
            this.headFlip = !headFlip;
        }
    }

    public override function fixedUpdate(): Void {
        var fn: ((Int, Int) -> Bool);
        var fn2: ((Int, Int) -> Bool);
        super.fixedUpdate();
        var tr0_var361_2: Bool;
        if (!this.cd.has("talked") && this.progress == 0) {
            var gameHero: en.Hero = this._level.game.hero;
            tr0_var361_2 = this.sightCheck(gameHero);
        } else {
            tr0_var361_2 = false;
        }
        var inRange: Bool;
        if (tr0_var361_2) {
            var gameHero2: en.Hero = this._level.game.hero;
            var dist: Float;
            if (gameHero2 == null) {
                dist = 99999.0;
            } else {
                var distSq: Float;
                if (gameHero2 == null) {
                    distSq = 99999.0;
                } else {
                    var dx: Float = this.cx + this.xr - (gameHero2.cx + gameHero2.xr);
                    var centerY: Float = this.cy + this.yr - 0.020833333333333332 * this.hei - (gameHero2.cy + gameHero2.yr - 0.020833333333333332 * gameHero2.hei);
                    distSq = dx * dx + centerY * centerY;
                }
                dist = Math.sqrt(distSq);
            }
            inRange = dist <= 8.0;
        } else {
            inRange = false;
        }
        var flag38: Bool;
        if (inRange) {
            var gameHero3: en.Hero = this._level.game.hero;
            flag38 = gameHero3._level != null && gameHero3.getLevelMap() != null && (gameHero3.getLevelMap().hasColl(gameHero3.cx, gameHero3.cy + 1) && gameHero3.yr >= gameHero3.getLevelMap().getGroundYr(gameHero3.cx, gameHero3.cy, gameHero3.xr, gameHero3.yr) && gameHero3.dy == 0.0 || !gameHero3.ignoreSlopes && Math.abs(gameHero3.dy) < 0.1 && ({ var slopeMap: LevelMap = gameHero3.getLevelMap(); var slopeX: Int = gameHero3.cx; var slopeY: Int = gameHero3.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
        } else {
            flag38 = false;
        }
        if (flag38 && this.cy == this._level.game.hero.cy) {
            this.onActivate(this._level.game.hero, false);
        }
        var flag39: Bool;
        if (!this._level.game.hasCinematic()) {
            var gameHero4: en.Hero = this._level.game.hero;
            var distSq: Float;
            if (gameHero4 == null) {
                distSq = 99999.0;
            } else {
                var dx: Float = this.cx + this.xr - (gameHero4.cx + gameHero4.xr);
                var centerY: Float = this.cy + this.yr - 0.020833333333333332 * this.hei - (gameHero4.cy + gameHero4.yr - 0.020833333333333332 * gameHero4.hei);
                distSq = dx * dx + centerY * centerY;
            }
            flag39 = distSq <= 169.0;
        } else {
            flag39 = false;
        }
        var tr1_var361_2: Bool;
        if (flag39) {
            var gameHero5: en.Hero = this._level.game.hero;
            tr1_var361_2 = this.sightCheck(gameHero5);
        } else {
            tr1_var361_2 = false;
        }
        if (tr1_var361_2) {
            this.headLookAt(this._level.game.hero, null);
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.npc.Blacksmith.__eclids;
    }
}
