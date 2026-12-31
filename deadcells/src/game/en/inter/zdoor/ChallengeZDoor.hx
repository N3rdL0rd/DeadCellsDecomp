// This file has been completely decompiled.
package en.inter.zdoor;

import achievements.EAchievement;
import cine.Cinematic.UseChallengeZDoor;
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
                    var userUserStats: UserStats;
                    userUserStats = this._level.game.user.userStats;
                    userUserStats.perfectKillsChallFailed++;
                    this.permaClose();
                } else {
                    var userUserStats2: UserStats;
                    userUserStats2 = this._level.game.user.userStats;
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
                    var userUserStats3: UserStats;
                    userUserStats3 = this._level.game.user.userStats;
                    userUserStats3.timedDoorChallFailed++;
                    this.permaClose();
                } else {
                    var userUserStats4: UserStats;
                    userUserStats4 = this._level.game.user.userStats;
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
        var audioRecv1 = this._level.lAudio;
        var loader1: hxd.res.Loader = hxd.Res.get_loader();
        audioRecv1.playEventAt((cast loader1.loadCache("sfx/inter/door_close.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 0.7, null, null);
        var audioRecv = this._level.lAudio;
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        audioRecv.playEventAt((cast loader.loadCache("sfx/inter/spell_ice_hit.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 0.8, null, null);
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
        var n2: Null<Int> = 0;
        var centerFactorX: Null<Float> = cast 1;
        var centerFactorY: Null<Float> = cast 1;
        var rtSpriteSmooth23: Null<Bool> = null;
        var rtSpriteParent23: h2d.Object = null;
        if (centerFactorY == null) {
            centerFactorY = 0.0;
        }
        if (centerFactorX == null) {
            centerFactorX = 0.0;
        }
        if (n2 == null) {
            n2 = 0;
        }
        var hSprite: HSprite = new HSprite(Assets.common, "smallDoorMetaNoCell", n2);
        if (rtSpriteParent23 != null) {
            rtSpriteParent23.addChild(hSprite);
        }
        var pivot2: SpritePivot = hSprite.pivot;
        pivot2.centerFactorX = cast(centerFactorX, Float);
        pivot2.centerFactorY = cast(centerFactorY, Float);
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        if (rtSpriteSmooth23 != null) {
            hSprite.smooth = rtSpriteSmooth23;
        }
        this.hsDoor = hSprite;
        this.hsDoor.blendMode = h2d.BlendMode.None;
        (cast this.hsDoor.addShader(new DefLighted(0.85)) : DefLighted);
        (cast this.hsDoor.addShader(new NormalMap(this.hsDoor.lib.getNormalMapFromSprite(this.hsDoor))) : NormalMap);
        this._level.lDisp.applyLayerConf(this.hsDoor, "MainBackWalls");
        this._level.scroller.addChildAt(this.hsDoor, this.curLayer);
        var n3: Null<Int> = 0;
        var centerFactorX2: Null<Float> = cast 1;
        var centerFactorY2: Null<Float> = cast 1;
        var rtSpriteSmooth53: Null<Bool> = null;
        var rtSpriteParent53: h2d.Object = null;
        if (centerFactorY2 == null) {
            centerFactorY2 = 0.0;
        }
        if (centerFactorX2 == null) {
            centerFactorX2 = 0.0;
        }
        if (n3 == null) {
            n3 = 0;
        }
        var hSprite2: HSprite = new HSprite(Assets.common, "smallDoorMetaGradient", n3);
        if (rtSpriteParent53 != null) {
            rtSpriteParent53.addChild(hSprite2);
        }
        var pivot3: SpritePivot = hSprite2.pivot;
        pivot3.centerFactorX = cast(centerFactorX2, Float);
        pivot3.centerFactorY = cast(centerFactorY2, Float);
        pivot3.usingFactor = true;
        pivot3.isUndefined = false;
        if (rtSpriteSmooth53 != null) {
            hSprite2.smooth = rtSpriteSmooth53;
        }
        this.hsDarkDoor = hSprite2;
        this.hsDarkDoor.set_visible(false);
        var hsDarkDoor: HSprite = this.hsDarkDoor;
        hsDarkDoor.x = -1.0;
        this.hsDarkDoor.blendMode = h2d.BlendMode.None;
        this._level.lDisp.applyLayerConf(this.hsDarkDoor, "MainBackWalls");
        this.hsDoor.addChild(this.hsDarkDoor);
        var n4: Null<Int> = 0;
        var centerFactorX3: Null<Float> = 0.5;
        var centerFactorY3: Null<Float> = cast 1;
        var rtSpriteSmooth85: Null<Bool> = null;
        var rtSpriteParent85: h2d.Object = null;
        if (centerFactorY3 == null) {
            centerFactorY3 = 0.0;
        }
        if (centerFactorX3 == null) {
            centerFactorX3 = 0.0;
        }
        if (n4 == null) {
            n4 = 0;
        }
        var hSprite3: HSprite = new HSprite(this._level.slib, "smallDoorMetaFront", n4);
        if (rtSpriteParent85 != null) {
            rtSpriteParent85.addChild(hSprite3);
        }
        var pivot4: SpritePivot = hSprite3.pivot;
        pivot4.centerFactorX = cast(centerFactorX3, Float);
        pivot4.centerFactorY = cast(centerFactorY3, Float);
        pivot4.usingFactor = true;
        pivot4.isUndefined = false;
        if (rtSpriteSmooth85 != null) {
            hSprite3.smooth = rtSpriteSmooth85;
        }
        this.hsFront = hSprite3;
        this.hsFront.blendMode = h2d.BlendMode.None;
        (cast this.hsFront.addShader(new DefLighted(0.85)) : DefLighted);
        (cast this.hsFront.addShader(new NormalMap(this.hsFront.lib.getNormalMapFromSprite(this.hsFront))) : NormalMap);
        this._level.lDisp.applyLayerConf(this.hsFront, "MainBackWalls");
        this._level.scroller.addChildAt(this.hsFront, this.curLayer);
        var n5: Null<Int> = 0;
        var centerFactorX4: Null<Float> = 0.5;
        var centerFactorY4: Null<Float> = 0.5;
        var rtSpriteSmooth115: Null<Bool> = null;
        var rtSpriteParent115: h2d.Object = null;
        if (centerFactorY4 == null) {
            centerFactorY4 = 0.0;
        }
        if (centerFactorX4 == null) {
            centerFactorX4 = 0.0;
        }
        if (n5 == null) {
            n5 = 0;
        }
        var hSprite4: HSprite = new HSprite(Assets.common, "smallDoorMetaRuneOn", n5);
        if (rtSpriteParent115 != null) {
            rtSpriteParent115.addChild(hSprite4);
        }
        var pivot5: SpritePivot = hSprite4.pivot;
        pivot5.centerFactorX = cast(centerFactorX4, Float);
        pivot5.centerFactorY = cast(centerFactorY4, Float);
        pivot5.usingFactor = true;
        pivot5.isUndefined = false;
        if (rtSpriteSmooth115 != null) {
            hSprite4.smooth = rtSpriteSmooth115;
        }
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
                    this.popError(GetText.inlineL113(Lang.t, "Condition: ne subir aucun dégât dans le niveau précédent.", null), null);
                } else {
                    this.popError(GetText.inlineL113(Lang.t, "Condition: tuer ::n:: ennemis sans subir de dégât.", { _n: n }), null);
                }
            case Timed(mins):
                this.popError(GetText.inlineL113(Lang.t, "Cette porte a été condamnée il y a ::time::. Dommage...", { _time: Lang.ftime(this._level.game.data.gameTimeS - mins * 60.0, true, null) }), null);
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
        var audioRecv = this._level.lAudio;
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        audioRecv.playEventAt((cast loader.loadCache("sfx/inter/door_iron2.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
        this.hsDarkDoor.set_visible(true);
        var _tween: Tween = this.tw.create_(function():Dynamic { return this.hsDoor.scaleX; }, function(_setV: Dynamic) {
        var arg0HsDoor: HSprite = this.hsDoor;
        arg0HsDoor.scaleX = cast(_setV, Float);
    }, null, 0.2 * (this.isArrival ? -1 : 1), TType.TEaseIn, 400.0);
        _tween.end(function() {
        var arg0Tw: Tweenie = this.tw;

        var _tween: Tween = arg0Tw.create_(function(): Dynamic { return this.hsDoor.scaleX; }, function(_setV: Dynamic) {
        var arg0HsDoor: HSprite = this.hsDoor;
        arg0HsDoor.scaleX = cast(_setV, Float);
        }, null, 0.3 * (this.isArrival ? -1 : 1), TType.TEaseOut, 1700.0);
    });
    }

    public override function onFocus(): Void {
        super.onFocus();
        var e: LightTip = super.createLightTip(null);
        e.addActivate(GetText.inlineL113(Lang.t, "Ouvrir", null), null, null);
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
        if (!this.cd._hasSetF(918552576, 0.06 * this.cd.baseFps, false)) {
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
        var flag: Bool;
        switch (type) {
            case BossRune(_):
            case PerfectKills(_):
            case Timed(_):
                var cd2: tool.Cooldown = this.cd;
                var value: Float = 0.33 * this.cd.baseFps;
                if (cd2.fastCheck.exists(-1484783616)) {
                    flag = true;
                } else {
                    cd2._setF(-1484783616, value, false);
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
            var flag3:Bool = false;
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
                flag2 = super.sightCheckCase(h.cx - 1, h.cy, (null : Null<Int>)) || super.sightCheckCase(h.cx + 1, h.cy, (null : Null<Int>));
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
                    var flag4: Bool;
                    if (!(n2 >= 0 && n2 < levelMap2.wid && n3 >= 0 && n3 < levelMap2.hei) || levelMap2.hasColl(n2, n3) && levelMap2.collisions[n2 + n3 * levelMap2.wid] & 4 == 0) {
                        if (flag3) {
                            if ((this : Entity)._level == null) {
                                levelMap3 = null;
                            } else {
                                levelMap3 = (this : Entity)._level.map;
                            }
                            if (n2 >= 0 && n2 < levelMap3.wid && n3 >= 0 && n3 < levelMap3.hei) {
                                if (levelMap3.collisions[n2 + n3 * levelMap3.wid] & 8 != 0) {
                                    if (levelMap3.hasColl(n2, n3 + 1)) {
                                        var roundtripIndex = n3 - 1;
                                        flag4 = n2 >= 0 && n2 < levelMap3.wid && roundtripIndex >= 0 && roundtripIndex < levelMap3.hei && levelMap3.collisions[n2 + (roundtripIndex) * levelMap3.wid] & 512 != 0;
                                    } else {
                                        flag4 = true;
                                    }
                                } else {
                                    flag4 = false;
                                }
                            } else {
                                flag4 = false;
                            }
                        } else {
                            flag4 = false;
                        }
                    } else {
                        flag4 = true;
                    }
                    var flag5: Bool;
                    if (!flag4) {
                        var levelMap4: LevelMap = ((this : Entity)._level == null ? null : (this : Entity)._level.map);
                        var n10: Int;
                        n10 = cast(n, Int);
                        var n11: Int;
                        n11 = n2 + n3 * levelMap4.wid;
                        if (n11 >= levelMap4.fastSpots.length) {
                            flag5 = false;
                        } else {
                            var fastSpot: SpotFlags;
                            fastSpot = levelMap4.fastSpots[n11];
                            if (fastSpot != null && (n10 > 31 ? fastSpot.high : fastSpot.low) & 1 << n10 != 0) { flag5 = true; } else { flag5 = false; }
                        }
                    } else {
                        flag5 = true;
                    }
                    var flag6: Bool;
                    if (flag5) {
                        var levelMap5: LevelMap = ((this : Entity)._level == null ? null : (this : Entity)._level.map);
                        var levelMap6: LevelMap;
                        var flag7: Bool;
                        if (!(n4 >= 0 && n4 < levelMap5.wid && n5 >= 0 && n5 < levelMap5.hei) || levelMap5.hasColl(n4, n5) && levelMap5.collisions[n4 + n5 * levelMap5.wid] & 4 == 0) {
                            if (flag3) {
                                if ((this : Entity)._level == null) {
                                    levelMap6 = null;
                                } else {
                                    levelMap6 = (this : Entity)._level.map;
                                }
                                if (n4 >= 0 && n4 < levelMap6.wid && n5 >= 0 && n5 < levelMap6.hei) {
                                    if (levelMap6.collisions[n4 + n5 * levelMap6.wid] & 8 != 0) {
                                        if (levelMap6.hasColl(n4, n5 + 1)) {
                                            var roundtripIndex = n5 - 1;
                                            flag7 = n4 >= 0 && n4 < levelMap6.wid && roundtripIndex >= 0 && roundtripIndex < levelMap6.hei && levelMap6.collisions[n4 + (roundtripIndex) * levelMap6.wid] & 512 != 0;
                                        } else {
                                            flag7 = true;
                                        }
                                    } else {
                                        flag7 = false;
                                    }
                                } else {
                                    flag7 = false;
                                }
                            } else {
                                flag7 = false;
                            }
                        } else {
                            flag7 = true;
                        }
                        var flag8: Bool;
                        if (!flag7) {
                            var levelMap7: LevelMap = ((this : Entity)._level == null ? null : (this : Entity)._level.map);
                            var n12: Int;
                            n12 = cast(n, Int);
                            var n13: Int;
                            n13 = n4 + n5 * levelMap7.wid;
                            if (n13 >= levelMap7.fastSpots.length) {
                                flag8 = false;
                            } else {
                                var fastSpot2: SpotFlags;
                                fastSpot2 = levelMap7.fastSpots[n13];
                                if (fastSpot2 != null && (n12 > 31 ? fastSpot2.high : fastSpot2.low) & 1 << n12 != 0) { flag8 = true; } else { flag8 = false; }
                            }
                        } else {
                            flag8 = true;
                        }
                        flag6 = !flag8;
                    } else {
                        flag6 = true;
                    }
                    if (flag6) {
                        flag2 = false;
                    } else {
                        var n14: Int;
                        n14 = n5 - n3;
                        var n15: Int;
                        n15 = n4 - n2;
                        var n16: Int;
                        n16 = (n14 < 0 ? -n14 : n14);
                        var n17: Int;
                        n17 = (n15 < 0 ? -n15 : n15);
                        var flag9: Bool;
                        flag9 = n16 > n17;
                        if (flag9) {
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
                        var flag10: Bool;
                        flag10 = true;
                        if (flag9) {
                            for (i in n6...(n8 + 1)) {
                                var levelMap8: LevelMap = (roundtripReceiver._level == null ? null : roundtripReceiver._level.map);
                                var levelMap9: LevelMap;
                                var flag11: Bool;
                                if (!(n25 >= 0 && n25 < levelMap8.wid && i >= 0 && i < levelMap8.hei) || (n25 >= 0 && n25 < levelMap8.wid && i >= 0 && i < levelMap8.hei ? levelMap8.collisions[n25 + i * levelMap8.wid] & 1 != 0 : true) && levelMap8.collisions[n25 + i * levelMap8.wid] & 4 == 0) {
                                    if (flag3) {
                                        if (roundtripReceiver._level == null) {
                                            levelMap9 = null;
                                        } else {
                                            levelMap9 = roundtripReceiver._level.map;
                                        }
                                        if (n25 >= 0 && n25 < levelMap9.wid && i >= 0 && i < levelMap9.hei) {
                                            if (levelMap9.collisions[n25 + i * levelMap9.wid] & 8 != 0) {
                                                if (levelMap9.hasColl(n25, i + 1)) {
                                                    var roundtripIndex = i - 1;
                                                    flag11 = n25 >= 0 && n25 < levelMap9.wid && roundtripIndex >= 0 && roundtripIndex < levelMap9.hei && levelMap9.collisions[n25 + (roundtripIndex) * levelMap9.wid] & 512 != 0;
                                                } else {
                                                    flag11 = true;
                                                }
                                            } else {
                                                flag11 = false;
                                            }
                                        } else {
                                            flag11 = false;
                                        }
                                    } else {
                                        flag11 = false;
                                    }
                                } else {
                                    flag11 = true;
                                }
                                var flag12: Bool;
                                if (!flag11) {
                                    var levelMap10: LevelMap = (roundtripReceiver._level == null ? null : roundtripReceiver._level.map);
                                    var n27: Int;
                                    n27 = cast(n, Int);
                                    var n28: Int;
                                    n28 = n25 + i * levelMap10.wid;
                                    if (n28 >= levelMap10.fastSpots.length) {
                                        flag12 = false;
                                    } else {
                                        var fastSpot3: SpotFlags;
                                        fastSpot3 = levelMap10.fastSpots[n28];
                                        if (fastSpot3 != null && (n27 > 31 ? fastSpot3.high : fastSpot3.low) & 1 << n27 != 0) { flag12 = true; } else { flag12 = false; }
                                    }
                                } else {
                                    flag12 = true;
                                }
                                if (!flag12) {
                                    flag10 = false;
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
                                var flag13: Bool;
                                if (!(i2 >= 0 && i2 < levelMap11.wid && n25 >= 0 && n25 < levelMap11.hei) || (i2 >= 0 && i2 < levelMap11.wid && n25 >= 0 && n25 < levelMap11.hei ? levelMap11.collisions[i2 + n25 * levelMap11.wid] & 1 != 0 : true) && levelMap11.collisions[i2 + n25 * levelMap11.wid] & 4 == 0) {
                                    if (flag3) {
                                        if (roundtripReceiver._level == null) {
                                            levelMap12 = null;
                                        } else {
                                            levelMap12 = roundtripReceiver._level.map;
                                        }
                                        if (i2 >= 0 && i2 < levelMap12.wid && n25 >= 0 && n25 < levelMap12.hei) {
                                            if (levelMap12.collisions[i2 + n25 * levelMap12.wid] & 8 != 0) {
                                                if (levelMap12.hasColl(i2, n25 + 1)) {
                                                    var roundtripIndex = n25 - 1;
                                                    flag13 = i2 >= 0 && i2 < levelMap12.wid && roundtripIndex >= 0 && roundtripIndex < levelMap12.hei && levelMap12.collisions[i2 + (roundtripIndex) * levelMap12.wid] & 512 != 0;
                                                } else {
                                                    flag13 = true;
                                                }
                                            } else {
                                                flag13 = false;
                                            }
                                        } else {
                                            flag13 = false;
                                        }
                                    } else {
                                        flag13 = false;
                                    }
                                } else {
                                    flag13 = true;
                                }
                                var flag14: Bool;
                                if (!flag13) {
                                    var levelMap13: LevelMap = (roundtripReceiver._level == null ? null : roundtripReceiver._level.map);
                                    var n30: Int;
                                    n30 = cast(n, Int);
                                    var n31: Int;
                                    n31 = i2 + n25 * levelMap13.wid;
                                    if (n31 >= levelMap13.fastSpots.length) {
                                        flag14 = false;
                                    } else {
                                        var fastSpot4: SpotFlags;
                                        fastSpot4 = levelMap13.fastSpots[n31];
                                        if (fastSpot4 != null && (n30 > 31 ? fastSpot4.high : fastSpot4.low) & 1 << n30 != 0) { flag14 = true; } else { flag14 = false; }
                                    }
                                } else {
                                    flag14 = true;
                                }
                                if (!flag14) {
                                    flag10 = false;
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
                        flag2 = flag10;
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
                    var isPositionEmptyWithoutOneWay: ((Int, Int) -> Bool) = (flag3 ? this.isPositionEmptyWithoutOneWay : this.isPositionEmpty);
                    if (!(isPositionEmptyWithoutOneWay(n2, n3) && isPositionEmptyWithoutOneWay(n4, n5))) {
                        flag2 = false;
                    } else {
                        var n37: Int;
                        n37 = n5 - n3;
                        var n38: Int;
                        n38 = n4 - n2;
                        var n39: Int;
                        n39 = (n37 < 0 ? -n37 : n37);
                        var n40: Int;
                        n40 = (n38 < 0 ? -n38 : n38);
                        var flag15: Bool;
                        flag15 = n39 > n40;
                        if (flag15) {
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
                        var flag16: Bool;
                        flag16 = true;
                        if (flag15) {
                            for (i3 in n33...(n35 + 1)) {
                                if (!isPositionEmptyWithoutOneWay(n48, i3)) {
                                    flag16 = false;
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
                                    flag16 = false;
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
                        flag2 = flag16;
                    }
                }
            }
        } else {
            flag2 = false;
        }
        var flag17: Bool;
        if (flag2) {
            var value2: Float;
            if (h == null) {
                value2 = 99999.0;
            } else {
                var value3: Float;
                if (h == null) {
                    value3 = 99999.0;
                } else {
                    var roundtripScale:Float = 0.020833333333333332;
                    var value4: Float;
                    value4 = this.cx + this.xr - (h.cx + h.xr);
                    var value5: Float;
                    value5 = this.cy + this.yr - roundtripScale * this.hei - (h.cy + h.yr - roundtripScale * h.hei);
                    value3 = value4 * value4 + value5 * value5;
                }
                value2 = Math.sqrt(value3);
            }
            flag17 = value2 <= 4.5;
        } else {
            flag17 = false;
        }
        if (flag17) {
            this.checkChallengeCondition();
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.zdoor.ChallengeZDoor.__eclids;
    }
}
