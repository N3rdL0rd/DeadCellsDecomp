// This file has been completely decompiled.
package en.inter.npc;

import cine.MeetSmallBS;
import level.LevelMap;
import level.LevelTypes.SpotFlags;
import level.Room;
import ui.ForgeUnderground;
import ui.LightTip;
import libs.RandDeck;
import libs.data.GetText;

class SmallBlacksmith extends en.inter.Npc {
    @:generated public static var __eclids: Array<Int> = [24690, 151, 47977, 38538];

    public var headFlip: Bool = false;

    public function new(lvl: pr.Level, r: Room) {
        super(lvl, NpcId.SmallBlacksmith);
        super.autoPlace(r, "smallBlacksmith", 1);
        this.xr = 0.5;
        this.hei = 48.0;
        this.radius = this.hei * 0.5;
        super.set_targetable(false);
        super.disableAllPhysics();
        this.activationPriority += 1.0;
    }

    public function openUI(hasJustUnlockedGuillainHead: Bool = false): Void {
        super.closeAllSays();
        var forgeUi: ForgeUnderground = new ForgeUnderground();
        if (hasJustUnlockedGuillainHead) {
            forgeUi.onClose = () -> this._level.game.log.head("Guillain");
        }
    }

    public override function initSpeechDeck(): Void {
        this.speechSfxDeck = new RandDeck(null);
        this.speechSfxDeck.push(hxd.Res.sfx.npc.npc_speech_boy1);
        this.speechSfxDeck.push(hxd.Res.sfx.npc.npc_speech_boy2);
        this.speechSfxDeck.push(hxd.Res.sfx.npc.npc_speech_boy3);
        this.speechSfxDeck.push(hxd.Res.sfx.npc.npc_speech_boy4);
        this.speechSfxDeck.push(hxd.Res.sfx.npc.npc_speech_boy5);
        this.speechSfxDeck.push(hxd.Res.sfx.npc.npc_speech_boy6);
        this.speechSfxDeck.push(hxd.Res.sfx.npc.npc_speech_boy7);
        this.speechSfxDeck.push(hxd.Res.sfx.npc.npc_speech_boy8);
        this.speechSfxDeck.shuffle();
    }

    public override function onActivate(by: en.Hero, lp: Bool): Void {
        super.onActivate(by, lp);
        var user: User = this.getUser();
        user.story.setBitFlag(tool.HeadCheckHelper.guillainHeadFlagName, 2, true);
        var hasJustUnlockedGuillainHead: Bool = tool.HeadCheckHelper.checkGuillainMeetHeads(null);
        if (this.cd.has("talked")) {
            this.openUI(hasJustUnlockedGuillainHead);
            return;
        }
        if (this.progress == 0) {
            var cd2: tool.Cooldown = this.cd;
            cd2.setF("talked", 99999.0 * this.cd.baseFps, false);
            var roomAt: Room;
            if (this._level == null) {
                roomAt = null;
            } else {
                var levelMap: LevelMap = this.getLevelMap();
                roomAt = levelMap.getRoomAt(this.cx, this.cy);
            }
            if (roomAt.rType != "Blacksmith") {
                new MeetSmallBS(this);
            }
            if (hasJustUnlockedGuillainHead) {
                this._level.game.log.head("Guillain");
            }
        } else {
            this.openUI();
        }
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.initSprite(Assets.lib.get("atlas/merchantSmall.atlas"), "MerchantSmall2Idle", null, null, null, null, null, null);
        this.spr.get_anim().registerStateAnim("MerchantSmall2IdleFlip", 1, 0.2, () -> this.headFlip);
        this.spr.get_anim().registerStateAnim("MerchantSmall2Idle", 0, 0.2, null);
    }

    public override function onFocus(): Void {
        super.onFocus();
        var e: LightTip = super.createLightTip(null);
        e.addActivate(Lang.t._("Reforger"), null, null);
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
        super.fixedUpdate();
        var flag: Bool;
        if (!this.cd.has("talked") && this.progress == 0) {
            var gameHero: en.Hero = this._level.game.hero;
            flag = this.sightCheck(gameHero);
        } else {
            flag = false;
        }
        var inRange: Bool;
        if (flag) {
            var gameHero2: en.Hero = this._level.game.hero;
            var dist: Float;
            var distSq: Float;
            if (gameHero2 == null) {
                dist = 99999.0;
            } else {
                if (gameHero2 == null) {
                    distSq = 99999.0;
                } else {
                    var roundtripScale:Float = 0.020833333333333332;
                    var dx: Float = this.cx + this.xr - (gameHero2.cx + gameHero2.xr);
                    var centerY: Float = this.cy + this.yr - roundtripScale * this.hei - (gameHero2.cy + gameHero2.yr - roundtripScale * gameHero2.hei);
                    distSq = dx * dx + centerY * centerY;
                }
                dist = Math.sqrt(distSq);
            }
            inRange = dist <= 8.0;
        } else {
            inRange = false;
        }
        var flag18: Bool;
        if (inRange) {
            var gameHero3: en.Hero = this._level.game.hero;
            if (gameHero3._level != null && gameHero3.getLevelMap() != null) {
                var groundMap: LevelMap = gameHero3.getLevelMap();
                var groundX: Int = gameHero3.cx;
                var groundY: Int = gameHero3.cy + 1;
                if (!(groundMap.hasColl(groundX, groundY) && gameHero3.yr >= gameHero3.getLevelMap().getGroundYr(gameHero3.cx, gameHero3.cy, gameHero3.xr, gameHero3.yr) && gameHero3.dy == 0.0)) {
                    if (!gameHero3.ignoreSlopes && Math.abs(gameHero3.dy) < 0.1) {
                        var slopeMap: LevelMap = gameHero3.getLevelMap();
                        var slopeX: Int = gameHero3.cx;
                        var slopeY: Int = gameHero3.cy;
                        flag18 = slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0;
                    } else {
                        flag18 = false;
                    }
                } else {
                    flag18 = true;
                }
            } else {
                flag18 = false;
            }
        } else {
            flag18 = false;
        }
        if (flag18 && this.cy == this._level.game.hero.cy) {
            this.onActivate(this._level.game.hero, false);
        }
        var gameHero4: en.Hero = this._level.game.hero;
        var distSq: Float;
        if (gameHero4 == null) {
            distSq = 99999.0;
        } else {
            var roundtripScale:Float = 0.020833333333333332;
            var dx: Float = this.cx + this.xr - (gameHero4.cx + gameHero4.xr);
            var centerY: Float = this.cy + this.yr - roundtripScale * this.hei - (gameHero4.cy + gameHero4.yr - roundtripScale * gameHero4.hei);
            distSq = dx * dx + centerY * centerY;
        }
        var flag19: Bool;
        if (distSq <= 169.0) {
            var gameHero5: en.Hero = this._level.game.hero;
            flag19 = this.sightCheck(gameHero5);
        } else {
            flag19 = false;
        }
        if (flag19) {
            this.headLookAt(this._level.game.hero, null);
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.npc.SmallBlacksmith.__eclids;
    }
}
