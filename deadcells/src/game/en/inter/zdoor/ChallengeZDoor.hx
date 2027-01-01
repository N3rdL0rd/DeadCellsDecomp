// This file has been completely decompiled.
package en.inter.zdoor;

import achievements.EAchievement;
import cine.UseChallengeZDoor;
import level.LevelMap;
import level.LevelTypes.SpotFlags;
import level.ZDoorType;
import ui.LightTip;
import libs.data.GetText;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpritePivot;
import libs.misc.Tweenie.TType;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;
import shader.DefLighted;
import shader.NormalMap;
import UserStats;

class ChallengeZDoor extends en.inter.ZDoor {
    public static var DEF_TEXT_COLOR: Int = 11122127;
    @:generated public static var __eclids: Array<Int> = [62601, 3929, 47977, 38538];

    public var hsFront: HSprite;
    public var hsDoor: HSprite;
    public var hsDarkDoor: HSprite;
    public var hsIndicator: HSprite;
    @:s public var isArrival: Bool;
    @:s public var isOpen: Bool;
    @:s public var state: Int;
    @:s public var type: ZDoorType;
    @:s public var frozenLabelValue: String;

    public function new(lvl: pr.Level, x: Int, y: Int, destMap: LevelMap, linkId: Int, isArrival: Bool, type: ZDoorType) {
        super(lvl, x, y, destMap, linkId);
        this.isArrival = isArrival;
        this.isOpen = isArrival;
        this.type = type;
        this.state = 0;
        this.xr = 0.5;
        this.hei = 72.0;
        this.radius = this.hei * 0.5;
        super.set_targetable(false);
    }

    public function checkChallengeCondition(): Void {
        if (this.state != 0) {
            return;
        }
        var type2: ZDoorType = this.type;
        var value: Float;
        var value2: Float;
        switch (type2) {
            case BossRune(_):
                ui.Console.ME.logError("Unexpected ChallengeZDoor with " + Std.string(this.type) + " type");
            case PerfectKills(n):
                if (this._level.game.data.maxKillCount < n) {
                    var userUserStats: UserStats = this._level.game.user.userStats;
                    userUserStats.perfectKillsChallFailed++;
                    this.permaClose();
                } else {
                    var userUserStats2: UserStats = this._level.game.user.userStats;
                    userUserStats2.perfectKillsChallSucceeded++;
                    this.permaOpen();
                }
            case Timed(_):
                var type3: ZDoorType = this.type;
                switch (type3) {
                    case Timed(enumParam74):
                        value2 = enumParam74 * 60.0 + 1.0 - this._level.game.data.gameTimeS;
                        value = (value2 < 0.0 ? 0.0 : value2);
                    default:
                        value = 0.0;
                }
                if (value <= 0.0) {
                    var userUserStats3: UserStats = this._level.game.user.userStats;
                    userUserStats3.timedDoorChallFailed++;
                    this.permaClose();
                } else {
                    var userUserStats4: UserStats = this._level.game.user.userStats;
                    userUserStats4.timedDoorChallSucceeded++;
                    this.permaOpen();
                    Achievements.setAchievement(EAchievement.EXPLO_FIRST_TIMEDDOOR);
                }
            case Conditional, TumulusAntichamber, CliffEnigma, TrainingArena, PurpleTeleport, BossRushTeleport:
                ui.Console.ME.logError("Unexpected ChallengeZDoor with " + Std.string(this.type) + " type");
        }
    }

    public function permaClose(): Void {
        super.removeAllLights(false);
        var l: tool.EntityLight = super.createConfLight("ChallengeZDoorFailed");
        l.offY = -28.0;
        this.state = 2;
        this._level.fx.challengeDoorBraseroChange((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - 84.0, 16711680);
        this._level.lAudio.playEventAt(hxd.Res.sfx.inter.door_close, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 0.7, null, null);
        this._level.lAudio.playEventAt(hxd.Res.sfx.inter.spell_ice_hit, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 0.8, null, null);
    }

    public function permaOpen(): Void {
        super.removeAllLights(false);
        var l: tool.EntityLight = super.createConfLight("ChallengeZDoorSuccess");
        l.offY = -28.0;
        this.open();
        this.state = 1;
        this._level.fx.challengeDoorBraseroChange((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - 84.0, 979350);
        FlashLight.create(this._level, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - 84.0, 979350, 120.0, 1.5, null, null);
        this.pText.set_textColor(en.inter.zdoor.ChallengeZDoor.DEF_TEXT_COLOR);
        this.frozenLabelValue = this.pText.text;
    }

    public override function initGfx(): Void {
        super.initGfx();
        var arrow: HSprite = this.arrow;
        if (arrow != null && arrow.parent != null) {
            arrow.parent.removeChild(arrow);
        }
        this.arrow = null;
        super.removeAllLights(true);
        super.initSprite(Assets.common, "smallDoorMetaBack", 0.5, cast 1, this.backLayer, true, 0.85, Assets.common.getNormalMapFromGroup("smallDoorMetaBack"));
        this.spr.blendMode = h2d.BlendMode.None;
        this._level.lDisp.applyLayerConf(this.spr, "MainBackWalls");
        var hSprite: HSprite = Assets.common.h_get("smallDoorMetaNoCell", 0, 1, 1);
        this.hsDoor = hSprite;
        this.hsDoor.blendMode = h2d.BlendMode.None;
        (cast this.hsDoor.addShader(new DefLighted(0.85)) : DefLighted);
        (cast this.hsDoor.addShader(new NormalMap(this.hsDoor.lib.getNormalMapFromSprite(this.hsDoor))) : NormalMap);
        this._level.lDisp.applyLayerConf(this.hsDoor, "MainBackWalls");
        this._level.scroller.addChildAt(this.hsDoor, this.curLayer);
        var hSprite2: HSprite = Assets.common.h_get("smallDoorMetaGradient", 0, 1, 1);
        this.hsDarkDoor = hSprite2;
        this.hsDarkDoor.set_visible(false);
        var hsDarkDoor: HSprite = this.hsDarkDoor;
        hsDarkDoor.x = -1.0;
        this.hsDarkDoor.blendMode = h2d.BlendMode.None;
        this._level.lDisp.applyLayerConf(this.hsDarkDoor, "MainBackWalls");
        this.hsDoor.addChild(this.hsDarkDoor);
        var hSprite3: HSprite = this._level.slib.h_get("smallDoorMetaFront", 0, 0.5, 1);
        this.hsFront = hSprite3;
        this.hsFront.blendMode = h2d.BlendMode.None;
        (cast this.hsFront.addShader(new DefLighted(0.85)) : DefLighted);
        (cast this.hsFront.addShader(new NormalMap(this.hsFront.lib.getNormalMapFromSprite(this.hsFront))) : NormalMap);
        this._level.lDisp.applyLayerConf(this.hsFront, "MainBackWalls");
        this._level.scroller.addChildAt(this.hsFront, this.curLayer);
        var hSprite4: HSprite = Assets.common.h_get("smallDoorMetaRuneOn", 0, 0.5, 0.5);
        this.hsIndicator = hSprite4;
        this._level.scroller.addChildAt(this.hsIndicator, this.curLayer);
        this.hsIndicator.blendMode = h2d.BlendMode.Add;
        var l: tool.EntityLight = super.createConfLight((this.state == 2 ? "ChallengeZDoorFailed" : (this.state == 1 ? "ChallengeZDoorSuccess" : "ChallengeZDoorNeutral")));
        l.offY = -28.0;
        super.setPermanentLightTip(Lang.t.untranslated(""), null, Direction.Up);
        var type: ZDoorType = this.type;
        switch (type) {
            case BossRune(_):
            case PerfectKills(n):
                if (n > 0) {
                    var spriteTextTarget = this.pText;
                    var spriteTextValue = Std.string(Std.string(n));
                    spriteTextTarget.set_text(spriteTextValue);
                    this.pText.set_textColor(en.inter.zdoor.ChallengeZDoor.DEF_TEXT_COLOR);
                }
            case Timed(_):
                this.updateTimer();
            case Conditional, TumulusAntichamber, CliffEnigma, TrainingArena, PurpleTeleport, BossRushTeleport:
        }
        if (this.frozenLabelValue != null) {
            this.pText.set_text(this.frozenLabelValue);
        }
        if (this.isOpen) {
            this.hsDarkDoor.set_visible(true);
            var hsDoor: HSprite = this.hsDoor;
            hsDoor.scaleX = 0.25 * (this.isArrival ? -1 : 1);
        }
    }

    public override function disposeGfx(): Void {
        super.disposeGfx();
        if (this.hsDoor != null) {
            var hsDoor: HSprite = this.hsDoor;
            if (hsDoor != null && hsDoor.parent != null) {
                hsDoor.parent.removeChild(hsDoor);
            }
            this.hsDoor = null;
        }
        if (this.hsDarkDoor != null) {
            var hsDarkDoor: HSprite = this.hsDarkDoor;
            if (hsDarkDoor != null && hsDarkDoor.parent != null) {
                hsDarkDoor.parent.removeChild(hsDarkDoor);
            }
            this.hsDarkDoor = null;
        }
        if (this.hsFront != null) {
            var hsFront: HSprite = this.hsFront;
            if (hsFront != null && hsFront.parent != null) {
                hsFront.parent.removeChild(hsFront);
            }
            this.hsFront = null;
        }
        if (this.hsIndicator != null) {
            var hsIndicator: HSprite = this.hsIndicator;
            if (hsIndicator != null && hsIndicator.parent != null) {
                hsIndicator.parent.removeChild(hsIndicator);
            }
            this.hsIndicator = null;
        }
    }

    public override function getClueIconId(forMap: Bool): String {
        if (!forMap) {
            return null;
        }
        return super.getClueIconId(forMap);
    }

    public override function onOutOfGameChange(): Void {
        super.onOutOfGameChange();
        if (this.hsFront != null) {
            this.hsFront.set_visible(!this.isOutOfGame && this.visible);
        }
        if (this.hsDoor != null) {
            this.hsDoor.set_visible(!this.isOutOfGame && this.visible);
        }
        if (this.hsDarkDoor != null) {
            this.hsDarkDoor.set_visible(this.isOpen && !this.isOutOfGame && this.visible);
        }
        if (this.hsIndicator != null) {
            this.hsIndicator.set_visible(this.state != 2 && !this.isOutOfGame && this.visible);
        }
        if (this.cachedLights.length > 0) {
            this.cachedLights[0].globalAlpha = (this.state == 2 ? 0.0 : 1.0);
        }
    }

    public override function minimapTracking(): Void {
        if (this.state != 2) {
            super.minimapTracking();
        }
    }

    public override function enter(h: en.Hero): Void {
        this.checkChallengeCondition();
        if (this.state == 2) {
            new UseChallengeZDoor(h, this, false, function() {
        var arg0Type: ZDoorType = this.type;
        switch (arg0Type) {
            case BossRune(_):
            case PerfectKills(n):
                if (n <= 0) {
                    this.popError(Lang.t._("Condition: ne subir aucun dégât dans le niveau précédent."), null);
                } else {
                    this.popError(Lang.t._("Condition: tuer ::n:: ennemis sans subir de dégât.",{ n: n }), null);
                }
            case Timed(mins):
                this.popError(Lang.t._("Cette porte a été condamnée il y a ::time::. Dommage...",{ time: Lang.ftime(this._level.game.data.gameTimeS - mins * 60.0, true, null) }), null);
            case Conditional, TumulusAntichamber, CliffEnigma, TrainingArena, PurpleTeleport, BossRushTeleport:
        }
    });
        } else {
            if (this.state == 1) {
                new UseChallengeZDoor(h, this, true, function() {
                    cine.LevelTransition.gotoSub(this.destMap, this.linkId);
                });
            }
        }
    }

    public override function onActivate(by: en.Hero, lp: Bool): Void {
        this.checkChallengeCondition();
        super.onActivate(by, lp);
    }

    public function open(): Void {
        this.isOpen = true;
        this._level.lAudio.playEventAt(hxd.Res.sfx.inter.door_iron2, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
        this.hsDarkDoor.set_visible(true);
        this.tw.createMs(this.hsDoor.scaleX, 0.2 * (this.isArrival ? -1 : 1), TType.TEaseIn, 400.0).end(function() {

        this.tw.createMs(this.hsDoor.scaleX, 0.3 * (this.isArrival ? -1 : 1), TType.TEaseOut, 1700.0);
    });
    }

    public override function onFocus(): Void {
        super.onFocus();
        var e: LightTip = super.createLightTip(null);
        e.addActivate(Lang.t._("Ouvrir"), null, null);
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        var hsIndicator: HSprite = this.hsIndicator;
        hsIndicator.x = (this.spr != null ? this.spr.x : (this.cx + this.xr) * 24.0) - 1.0;
        hsIndicator.y = (this.spr != null ? this.spr.y : (this.cy + this.yr) * 24.0) - 85.0;
        var value: Float = 0.2 * Math.cos(pr.Game.ME.ftime * 0.1);
        this.hsIndicator.alpha = 0.8 + value;
        this.hsIndicator.set_visible(false);
        var hsFront2: HSprite = this.hsFront;
        hsFront2.x = (this.spr != null ? this.spr.x : (this.cx + this.xr) * 24.0);
        hsFront2.y = (this.spr != null ? this.spr.y : (this.cy + this.yr) * 24.0);
        var hsFront3: HSprite = this.hsFront;
        hsFront3.scaleX = this.dir;
        var hsDoor: HSprite = this.hsDoor;
        hsDoor.x = (this.spr != null ? this.spr.x : (this.cx + this.xr) * 24.0) + 27 * (this.isArrival ? -1 : 1);
        hsDoor.y = (this.spr != null ? this.spr.y : (this.cy + this.yr) * 24.0);
        if (!this.cd.hasSetS("shineFx", 0.06, false)) {
            if (this.state == 0) {
                this._level.fx.challengeDoorBrasero((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - 84.0, 6650264);
            } else {
                if (this.state == 1) {
                    this._level.fx.challengeDoorBrasero((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - 84.0, 1305706);
                } else {
                    if (this.state == 2) {
                        this._level.fx.lockChain((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5 + 4.0, 108.0, 0.9, 13708850, null);
                        this._level.fx.lockChain((this.cx + this.xr) * 24.0 + 5.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5 - 5.0, 120.0, -1.2, 13708850, 0.7);
                        this._level.fx.lockChain((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5 - 20.0, 72.0, -0.4, 13708850, 0.5);
                        this._level.fx.lockChain((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5 + 10.0, 72.0, 0.2, 13708850, 0.8);
                        this._level.fx.challengeDoorBraseroOff((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - 84.0, 13447746);
                    }
                }
            }
        }
    }

    public function updateTimer(): Void {
        var type: ZDoorType = this.type;
        switch (type) {
            case Timed(mins):
                this.pText.set_text(Lang.ftime(mins * 60.0, null, null));
                this.pText.set_textColor(en.inter.zdoor.ChallengeZDoor.DEF_TEXT_COLOR);
            default:
        }
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        var type: ZDoorType = this.type;
        switch (type) {
            case BossRune(_):
            case PerfectKills(_):
            case Timed(_):
                var cd2: tool.Cooldown = this.cd;
                var frames: Float = 0.33 * this.cd.baseFps;
                var flag: Bool;
                if (cd2.has("timerUp")) {
                    flag = true;
                } else {
                    cd2.setF("timerUp", frames, false);
                    flag = false;
                }
                if (!flag && this.state == 0) {
                    this.updateTimer();
                }
            case Conditional, TumulusAntichamber, CliffEnigma, TrainingArena, PurpleTeleport, BossRushTeleport:
        }
        var h: en.Hero = this._level.game.hero;
        var flag2: Bool;
        if (h != null && h.life > 0 && !h.destroyed && this.state == 0) {
            flag2 = this.sightCheck(h);
        } else {
            flag2 = false;
        }
        var inRange: Bool;
        if (flag2) {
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
            inRange = dist <= 4.5;
        } else {
            inRange = false;
        }
        if (inRange) {
            this.checkChallengeCondition();
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.zdoor.ChallengeZDoor.__eclids;
    }
}
