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
import libs.misc.TType;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;
import shader.DefLighted;
import shader.NormalMap;
import UserStats;
class ChallengeZDoor extends en.inter.ZDoor {
    public static var DEF_TEXT_COLOR: Int = 11122127;
    public static var __clid: Int = hxbit.Serializer.registerClass(en.inter.zdoor.ChallengeZDoor);
    public static var __eclids: Array<Int> = [62601, 3929, 47977, 38538];

    public var hsFront: HSprite;
    public var hsDoor: HSprite;
    public var hsDarkDoor: HSprite;
    public var hsIndicator: HSprite;
    public var isArrival: Bool;
    public var isOpen: Bool;
    public var state: Int;
    public var type: ZDoorType;
    public var frozenLabelValue: String;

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
        var userUserStats: UserStats;
        var userUserStats2: UserStats;
        var var49: Float;
        var var47: Float;
        var userUserStats3: UserStats;
        var userUserStats4: UserStats;
        if (this.state != 0) {
            return;
        }
        var type2: ZDoorType = this.type;
        switch (type2) {
            case BossRune(_):
                ui.Console.ME.logError("Unexpected ChallengeZDoor with " + Std.string(this.type) + " type");
            case PerfectKills(n):
                if (this._level.game.data.maxKillCount < n) {
                    userUserStats = this._level.game.user.userStats;
                    userUserStats.perfectKillsChallFailed++;
                    this.permaClose();
                } else {
                    userUserStats2 = this._level.game.user.userStats;
                    userUserStats2.perfectKillsChallSucceeded++;
                    this.permaOpen();
                }
            case Timed(_):
                var type3: ZDoorType = this.type;
                switch (type3) {
                    case Timed(enumParam74):
                        var47 = enumParam74 * 60.0 + 1.0 - this._level.game.data.gameTimeS;
                        var49 = (var47 < 0.0 ? 0.0 : var47);
                    default:
                        var49 = 0.0;
                }
                if (var49 <= 0.0) {
                    userUserStats3 = this._level.game.user.userStats;
                    userUserStats3.timedDoorChallFailed++;
                    this.permaClose();
                } else {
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
        this._level.lAudio.playEventAt((cast hxd.Res.get_loader().loadCache("sfx/inter/door_close.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 0.7, null, null);
        this._level.lAudio.playEventAt((cast hxd.Res.get_loader().loadCache("sfx/inter/spell_ice_hit.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 0.8, null, null);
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
        var arrow2: HSprite = this.arrow;
        if (arrow2 != null && arrow2.parent != null) {
            arrow2.parent.removeChild(arrow2);
        }
        this.arrow = null;
        super.removeAllLights(true);
        super.initSprite(Assets.common, "smallDoorMetaBack", 0.5, cast 1, this.backLayer, true, 0.85, Assets.common.getNormalMapFromGroup("smallDoorMetaBack"));
        this.spr.blendMode = h2d.BlendMode.None;
        this._level.lDisp.applyLayerConf(this.spr, "MainBackWalls");
        var var76: Null<Int> = 0;
        var var78: Null<Float> = cast 1;
        var var80: Null<Float> = cast 1;
        if (var80 == null) {
            var80 = 0.0;
        }
        if (var78 == null) {
            var78 = 0.0;
        }
        if (var76 == null) {
            var76 = 0;
        }
        var hSprite: HSprite = new HSprite(Assets.common, "smallDoorMetaNoCell", var76, null);
        if (null != null) {
            null.addChild(hSprite);
        }
        var pivot2: SpritePivot = hSprite.pivot;
        pivot2.centerFactorX = cast(var78, Float);
        pivot2.centerFactorY = cast(var80, Float);
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        if (null != null) {
            hSprite.smooth = null;
        }
        this.hsDoor = hSprite;
        this.hsDoor.blendMode = h2d.BlendMode.None;
        (cast this.hsDoor.addShader(new DefLighted(0.85)) : DefLighted);
        (cast this.hsDoor.addShader(new NormalMap(this.hsDoor.lib.getNormalMapFromSprite(this.hsDoor))) : NormalMap);
        this._level.lDisp.applyLayerConf(this.hsDoor, "MainBackWalls");
        this._level.scroller.addChildAt(this.hsDoor, this.curLayer);
        var var114: Null<Int> = 0;
        var var116: Null<Float> = cast 1;
        var var35: Null<Float> = cast 1;
        if (var35 == null) {
            var35 = 0.0;
        }
        if (var116 == null) {
            var116 = 0.0;
        }
        if (var114 == null) {
            var114 = 0;
        }
        var hSprite2: HSprite = new HSprite(Assets.common, "smallDoorMetaGradient", var114, null);
        if (null != null) {
            null.addChild(hSprite2);
        }
        var pivot3: SpritePivot = hSprite2.pivot;
        pivot3.centerFactorX = cast(var116, Float);
        pivot3.centerFactorY = cast(var35, Float);
        pivot3.usingFactor = true;
        pivot3.isUndefined = false;
        if (null != null) {
            hSprite2.smooth = null;
        }
        this.hsDarkDoor = hSprite2;
        this.hsDarkDoor.set_visible(false);
        var hsDarkDoor2: HSprite = this.hsDarkDoor;
        hsDarkDoor2.posChanged = true;
        hsDarkDoor2.x = -1.0;
        this.hsDarkDoor.blendMode = h2d.BlendMode.None;
        this._level.lDisp.applyLayerConf(this.hsDarkDoor, "MainBackWalls");
        this.hsDoor.addChild(this.hsDarkDoor);
        var var147: Null<Int> = 0;
        var var149: Null<Float> = 0.5;
        var var42: Null<Float> = cast 1;
        if (var42 == null) {
            var42 = 0.0;
        }
        if (var149 == null) {
            var149 = 0.0;
        }
        if (var147 == null) {
            var147 = 0;
        }
        var hSprite3: HSprite = new HSprite(this._level.slib, "smallDoorMetaFront", var147, null);
        if (null != null) {
            null.addChild(hSprite3);
        }
        var pivot4: SpritePivot = hSprite3.pivot;
        pivot4.centerFactorX = cast(var149, Float);
        pivot4.centerFactorY = cast(var42, Float);
        pivot4.usingFactor = true;
        pivot4.isUndefined = false;
        if (null != null) {
            hSprite3.smooth = null;
        }
        this.hsFront = hSprite3;
        this.hsFront.blendMode = h2d.BlendMode.None;
        (cast this.hsFront.addShader(new DefLighted(0.85)) : DefLighted);
        (cast this.hsFront.addShader(new NormalMap(this.hsFront.lib.getNormalMapFromSprite(this.hsFront))) : NormalMap);
        this._level.lDisp.applyLayerConf(this.hsFront, "MainBackWalls");
        this._level.scroller.addChildAt(this.hsFront, this.curLayer);
        var var189: Null<Int> = 0;
        var var191: Null<Float> = 0.5;
        var var49: Null<Float> = 0.5;
        if (var49 == null) {
            var49 = 0.0;
        }
        if (var191 == null) {
            var191 = 0.0;
        }
        if (var189 == null) {
            var189 = 0;
        }
        var hSprite4: HSprite = new HSprite(Assets.common, "smallDoorMetaRuneOn", var189, null);
        if (null != null) {
            null.addChild(hSprite4);
        }
        var pivot5: SpritePivot = hSprite4.pivot;
        pivot5.centerFactorX = cast(var191, Float);
        pivot5.centerFactorY = cast(var49, Float);
        pivot5.usingFactor = true;
        pivot5.isUndefined = false;
        if (null != null) {
            hSprite4.smooth = null;
        }
        this.hsIndicator = hSprite4;
        this._level.scroller.addChildAt(this.hsIndicator, this.curLayer);
        this.hsIndicator.blendMode = h2d.BlendMode.Add;
        var l: tool.EntityLight = super.createConfLight((this.state == 2 ? "ChallengeZDoorFailed" : (this.state == 1 ? "ChallengeZDoorSuccess" : "ChallengeZDoorNeutral")));
        l.offY = -28.0;
        super.setPermanentLightTip(Lang.t.untranslated(""), null, Direction.Up);
        var type2: ZDoorType = this.type;
        switch (type2) {
            case BossRune(_):
            case PerfectKills(n):
                if (n > 0) {
                    this.pText.set_text(Std.string(Std.string(n)));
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
            var hsDoor2: HSprite = this.hsDoor;
            hsDoor2.posChanged = true;
            hsDoor2.scaleX = 0.25 * (this.isArrival ? -1 : 1);
        }
    }

    public override function disposeGfx(): Void {
        super.disposeGfx();
        if (this.hsDoor != null) {
            var hsDoor2: HSprite = this.hsDoor;
            if (hsDoor2 != null && hsDoor2.parent != null) {
                hsDoor2.parent.removeChild(hsDoor2);
            }
            this.hsDoor = null;
        }
        if (this.hsDarkDoor != null) {
            var hsDarkDoor2: HSprite = this.hsDarkDoor;
            if (hsDarkDoor2 != null && hsDarkDoor2.parent != null) {
                hsDarkDoor2.parent.removeChild(hsDarkDoor2);
            }
            this.hsDarkDoor = null;
        }
        if (this.hsFront != null) {
            var hsFront2: HSprite = this.hsFront;
            if (hsFront2 != null && hsFront2.parent != null) {
                hsFront2.parent.removeChild(hsFront2);
            }
            this.hsFront = null;
        }
        if (this.hsIndicator != null) {
            var hsIndicator2: HSprite = this.hsIndicator;
            if (hsIndicator2 != null && hsIndicator2.parent != null) {
                hsIndicator2.parent.removeChild(hsIndicator2);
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
                new UseChallengeZDoor(h, this, true, () -> cine.LevelTransition.gotoSub(this.destMap, this.linkId));
            }
        }
    }

    public override function onActivate(by: en.Hero, lp: Bool): Void {
        this.checkChallengeCondition();
        super.onActivate(by, lp);
    }

    public function open(): Void {
        var var22: (Void -> Float);
        var var24: ((Float) -> Void);
        this.isOpen = true;
        this._level.lAudio.playEventAt((cast hxd.Res.get_loader().loadCache("sfx/inter/door_iron2.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
        this.hsDarkDoor.set_visible(true);
        var tw2: Tweenie = this.tw;
        var var21: (Void -> Dynamic) = () -> this.hsDoor.scaleX;
        if (var21 == null) {
            var22 = null;
        } else {
            var22 = () -> cast(var21(), Float);
        }
        var var23: ((Dynamic) -> Void) = function(_setV: Dynamic) {
        var arg0HsDoor: HSprite = this.hsDoor;
        arg0HsDoor.posChanged = true;
        arg0HsDoor.scaleX = cast(_setV, Float);
    };
        var24 = var23;
        var _tween: Tween = tw2.create_(var22, var24, null, 0.2 * (this.isArrival ? -1 : 1), TType.TEaseIn, 400.0);
        _tween.end(function() {
        var var4: (Void -> Float);
        var var6: ((Float) -> Void);
        var arg0Tw: Tweenie = this.tw;
        var var3: (Void -> Dynamic) = () -> this.hsDoor.scaleX;
        if (var3 == null) {
            var4 = null;
        } else {
            var4 = () -> cast(var3(), Float);
        }
        var var5: ((Dynamic) -> Void) = function(_setV: Dynamic) {
        var arg0HsDoor: HSprite = this.hsDoor;
        arg0HsDoor.posChanged = true;
        arg0HsDoor.scaleX = cast(_setV, Float);
        };
        var6 = var5;
        var _tween: Tween = arg0Tw.create_(var4, var6, null, 0.3 * (this.isArrival ? -1 : 1), TType.TEaseOut, 1700.0);
    });
    }

    public override function onFocus(): Void {
        super.onFocus();
        var e: LightTip = super.createLightTip(null);
        e.addActivate(GetText.inlineL113(Lang.t, "Ouvrir", null), null, null);
    }

    public override function postUpdate(): Void {
        var var4: Float;
        var var36: Float;
        var var59: Float;
        var var68: Float;
        var var82: Float;
        var var96: Float;
        var var15: Bool;
        var cdInst: tool.Cooldown.CdInst;
        super.postUpdate();
        var hsIndicator2: HSprite = this.hsIndicator;
        hsIndicator2.posChanged = true;
        if (this.spr != null) {
            var4 = this.spr.x;
        } else {
            var4 = (this.cx + this.xr) * 24.0;
        }
        hsIndicator2.x = var4 - 1.0;
        hsIndicator2.posChanged = true;
        if (this.spr != null) {
            var36 = this.spr.y;
        } else {
            var36 = (this.cy + this.yr) * 24.0;
        }
        hsIndicator2.y = var36 - 85.0;
        var var48: Float = 0.2 * Math.cos(pr.Game.ME.ftime * 0.1);
        this.hsIndicator.alpha = 0.8 + var48;
        this.hsIndicator.set_visible(false);
        var hsFront2: HSprite = this.hsFront;
        hsFront2.posChanged = true;
        if (this.spr != null) {
            var59 = this.spr.x;
        } else {
            var59 = (this.cx + this.xr) * 24.0;
        }
        hsFront2.x = var59;
        hsFront2.posChanged = true;
        if (this.spr != null) {
            var68 = this.spr.y;
        } else {
            var68 = (this.cy + this.yr) * 24.0;
        }
        hsFront2.y = var68;
        var hsFront3: HSprite = this.hsFront;
        hsFront3.posChanged = true;
        hsFront3.scaleX = this.dir;
        var hsDoor2: HSprite = this.hsDoor;
        hsDoor2.posChanged = true;
        if (this.spr != null) {
            var82 = this.spr.x;
        } else {
            var82 = (this.cx + this.xr) * 24.0;
        }
        hsDoor2.x = var82 + 27 * (this.isArrival ? -1 : 1);
        hsDoor2.posChanged = true;
        if (this.spr != null) {
            var96 = this.spr.y;
        } else {
            var96 = (this.cy + this.yr) * 24.0;
        }
        hsDoor2.y = var96;
        var cd2: tool.Cooldown = this.cd;
        var var104: Float = 0.06 * this.cd.baseFps;
        if (cd2.fastCheck.exists(918552576)) {
            var15 = true;
        } else {
            var var109: Float = Math.ffloor(var104 * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(918552576);
            if (get2 == null || var109 >= get2.frames || !false) {
                if (var109 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        cd2.cdList.remove(get2);
                        get2.frames = 0.0;
                        cd2.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var109;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(918552576, var109);
                        cd2.fastCheck.set(918552576, cdInst);
                        cd2.cdList.push(cdInst);
                    }
                }
            }
            var15 = false;
        }
        if (!var15) {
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
        var type2: ZDoorType = this.type;
        switch (type2) {
            case Timed(mins):
                this.pText.set_text(Lang.ftime(mins * 60.0, null, null));
                this.pText.set_textColor(en.inter.zdoor.ChallengeZDoor.DEF_TEXT_COLOR);
            default:
        }
    }

    public override function fixedUpdate(): Void {
        var var11: Bool;
        var var77: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var var27: Bool;
        var var26: LevelMap;
        var hCx: Int;
        var hCy: Int;
        var var129: Bool;
        var var138: Int;
        var var151: Int;
        var var160: Int;
        var var172: Int;
        var var173: Int;
        var var38: Int;
        var var39: Int;
        var var40: Int;
        var var175: LevelMap;
        var var30: LevelMap;
        var var46: Bool;
        var var261: LevelMap;
        var var263: Int;
        var var266: Int;
        var var48: Bool;
        var var49: SpotFlags;
        var var273: Int;
        var var279: LevelMap;
        var var44: LevelMap;
        var var51: Bool;
        var var370: LevelMap;
        var var372: Int;
        var var375: Int;
        var var52: Bool;
        var var380: SpotFlags;
        var var384: Int;
        var var389: Bool;
        var var392: Int;
        var var393: Int;
        var var395: Int;
        var var397: Int;
        var var398: Bool;
        var var399: Int;
        var var400: Int;
        var var401: Int;
        var var402: Int;
        var var404: Int;
        var var408: Int;
        var var56: Int;
        var var57: Int;
        var var409: Bool;
        var var59: Int;
        var var412: LevelMap;
        var wid2: Int;
        var var431: Bool;
        var wid3: Int;
        var var445: LevelMap;
        var var65: Bool;
        var var499: LevelMap;
        var var501: Int;
        var wid4: Int;
        var var504: Int;
        var var67: Bool;
        var var509: SpotFlags;
        var var513: Int;
        var var519: Int;
        var var525: Int;
        var var528: LevelMap;
        var wid5: Int;
        var var550: Bool;
        var wid6: Int;
        var var564: LevelMap;
        var var619: Bool;
        var var621: LevelMap;
        var var623: Int;
        var wid7: Int;
        var var626: Int;
        var var629: Bool;
        var var632: SpotFlags;
        var var636: Int;
        var var642: Int;
        var var646: Int;
        var var647: Int;
        var var648: Int;
        var var649: Int;
        var var68: ((Int, Int) -> Bool);
        var var653: Int;
        var var654: Int;
        var var656: Int;
        var var658: Int;
        var var659: Bool;
        var var660: Int;
        var var661: Int;
        var var662: Int;
        var var663: Int;
        var var667: Int;
        var var671: Int;
        var var672: Int;
        var var673: Int;
        var var674: Bool;
        var var677: Int;
        var var681: Int;
        var var687: Int;
        var var691: Int;
        var var697: Float;
        var var699: Float;
        var var709: Float;
        var var722: Float;
        var var728: Bool;
        super.fixedUpdate();
        var type2: ZDoorType = this.type;
        switch (type2) {
            case BossRune(_):
            case PerfectKills(_):
            case Timed(_):
                var cd2: tool.Cooldown = this.cd;
                var var73: Float = 0.33 * this.cd.baseFps;
                if (cd2.fastCheck.exists(-1484783616)) {
                    var11 = true;
                } else {
                    var77 = Math.ffloor(var73 * 1000.0) / 1000.0;
                    get2 = cd2.fastCheck.get(-1484783616);
                    if (get2 == null || var77 >= get2.frames || !false) {
                        if (var77 <= 0.0 && get2 != null) {
                            if (get2 != null) {
                                cd2.cdList.remove(get2);
                                get2.frames = 0.0;
                                cd2.fastCheck.remove(get2.k);
                            }
                        } else {
                            if (get2 != null) {
                                get2.frames = var77;
                            } else {
                                cdInst = new tool.Cooldown.CdInst(-1484783616, var77);
                                cd2.fastCheck.set(-1484783616, cdInst);
                                cd2.cdList.push(cdInst);
                            }
                        }
                    }
                    var11 = false;
                }
                if (!var11 && this.state == 0) {
                    this.updateTimer();
                }
            case Conditional, TumulusAntichamber, CliffEnigma, TrainingArena, PurpleTeleport, BossRushTeleport:
        }
        var h: en.Hero = this._level.game.hero;
        if (h != null && h.life > 0 && !h.destroyed && this.state == 0) {
            if (!Std.is(h, en.inter.Door) && !Std.is(h, en.active.EtheralDoorSocle)) {
                var27 = false;
            } else {
                if (this._level == null) {
                    var26 = null;
                } else {
                    var26 = this._level.map;
                }
                hCx = h.cx;
                hCy = h.cy;
                var27 = hCx < 0 || hCx >= var26.wid || hCy < 0 || hCy >= var26.hei || var26.collisions[hCx + hCy * var26.wid] & 1 != 0;
            }
            if (var27) {
                var129 = super.sightCheckCase(h.cx - 1, h.cy, false, null) || super.sightCheckCase(h.cx + 1, h.cy, false, null);
            } else {
                var138 = Std.int((this.cx + this.xr) * 24.0 / 24.0);
                var151 = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
                var160 = Std.int((h.cx + h.xr) * 24.0 / 24.0);
                var172 = Std.int(((h.cy + h.yr) * 24.0 - h.hei * 0.5) / 24.0);
                if (null != null) {
                    var173 = var138;
                    var38 = var151;
                    var39 = var160;
                    var40 = var172;
                    if (this._level == null) {
                        var175 = null;
                    } else {
                        var175 = this._level.map;
                    }
                    if (var138 >= 0 && var138 < var175.wid && var151 >= 0 && var151 < var175.hei) {
                        if (var138 < 0 || var138 >= var175.wid || var151 < 0 || var151 >= var175.hei || var175.collisions[var138 + var151 * var175.wid] & 1 != 0 && var175.collisions[var138 + var151 * var175.wid] & 4 == 0) {
                            if (false) {
                                if (this._level == null) {
                                    var30 = null;
                                } else {
                                    var30 = this._level.map;
                                }
                                if (var138 >= 0 && var138 < var30.wid && var151 >= 0 && var151 < var30.hei) {
                                    if (var30.collisions[var138 + var151 * var30.wid] & 8 != 0) {
                                        if (var138 < 0 || var138 >= var30.wid || var151 + 1 < 0 || var151 + 1 >= var30.hei || var30.collisions[var138 + (var151 + 1) * var30.wid] & 1 != 0) {
                                            var46 = var138 >= 0 && var138 < var30.wid && var151 - 1 >= 0 && var151 - 1 < var30.hei && var30.collisions[var138 + (var151 - 1) * var30.wid] & 512 != 0;
                                        } else {
                                            var46 = true;
                                        }
                                    } else {
                                        var46 = false;
                                    }
                                } else {
                                    var46 = false;
                                }
                            } else {
                                var46 = false;
                            }
                        } else {
                            var46 = true;
                        }
                    } else {
                        if (false) {
                            if (this._level == null) {
                                var30 = null;
                            } else {
                                var30 = this._level.map;
                            }
                            if (var138 >= 0 && var138 < var30.wid && var151 >= 0 && var151 < var30.hei) {
                                if (var30.collisions[var138 + var151 * var30.wid] & 8 != 0) {
                                    if (var138 < 0 || var138 >= var30.wid || var151 + 1 < 0 || var151 + 1 >= var30.hei || var30.collisions[var138 + (var151 + 1) * var30.wid] & 1 != 0) {
                                        var46 = var138 >= 0 && var138 < var30.wid && var151 - 1 >= 0 && var151 - 1 < var30.hei && var30.collisions[var138 + (var151 - 1) * var30.wid] & 512 != 0;
                                    } else {
                                        var46 = true;
                                    }
                                } else {
                                    var46 = false;
                                }
                            } else {
                                var46 = false;
                            }
                        } else {
                            var46 = false;
                        }
                    }
                    if (!var46) {
                        if (this._level == null) {
                            var261 = null;
                        } else {
                            var261 = this._level.map;
                        }
                        var263 = cast(null, Int);
                        var266 = var138 + var151 * var261.wid;
                        if (var266 >= var261.fastSpots.length) {
                            var48 = false;
                        } else {
                            var49 = var261.fastSpots[var266];
                            if (var49 != null) {
                                if (var263 > 31) {
                                    var273 = var49.high;
                                } else {
                                    var273 = var49.low;
                                }
                                var48 = var273 & 1 << var263 != 0;
                            } else {
                                var48 = false;
                            }
                        }
                    } else {
                        var48 = true;
                    }
                    if (var48) {
                        if (this._level == null) {
                            var279 = null;
                        } else {
                            var279 = this._level.map;
                        }
                        if (var160 >= 0 && var160 < var279.wid && var172 >= 0 && var172 < var279.hei) {
                            if (var160 < 0 || var160 >= var279.wid || var172 < 0 || var172 >= var279.hei || var279.collisions[var160 + var172 * var279.wid] & 1 != 0 && var279.collisions[var160 + var172 * var279.wid] & 4 == 0) {
                                if (false) {
                                    if (this._level == null) {
                                        var44 = null;
                                    } else {
                                        var44 = this._level.map;
                                    }
                                    if (var160 >= 0 && var160 < var44.wid && var172 >= 0 && var172 < var44.hei) {
                                        if (var44.collisions[var160 + var172 * var44.wid] & 8 != 0) {
                                            if (var160 < 0 || var160 >= var44.wid || var172 + 1 < 0 || var172 + 1 >= var44.hei || var44.collisions[var160 + (var172 + 1) * var44.wid] & 1 != 0) {
                                                var51 = var160 >= 0 && var160 < var44.wid && var172 - 1 >= 0 && var172 - 1 < var44.hei && var44.collisions[var160 + (var172 - 1) * var44.wid] & 512 != 0;
                                            } else {
                                                var51 = true;
                                            }
                                        } else {
                                            var51 = false;
                                        }
                                    } else {
                                        var51 = false;
                                    }
                                } else {
                                    var51 = false;
                                }
                            } else {
                                var51 = true;
                            }
                        } else {
                            if (false) {
                                if (this._level == null) {
                                    var44 = null;
                                } else {
                                    var44 = this._level.map;
                                }
                                if (var160 >= 0 && var160 < var44.wid && var172 >= 0 && var172 < var44.hei) {
                                    if (var44.collisions[var160 + var172 * var44.wid] & 8 != 0) {
                                        if (var160 < 0 || var160 >= var44.wid || var172 + 1 < 0 || var172 + 1 >= var44.hei || var44.collisions[var160 + (var172 + 1) * var44.wid] & 1 != 0) {
                                            var51 = var160 >= 0 && var160 < var44.wid && var172 - 1 >= 0 && var172 - 1 < var44.hei && var44.collisions[var160 + (var172 - 1) * var44.wid] & 512 != 0;
                                        } else {
                                            var51 = true;
                                        }
                                    } else {
                                        var51 = false;
                                    }
                                } else {
                                    var51 = false;
                                }
                            } else {
                                var51 = false;
                            }
                        }
                        if (!var51) {
                            if (this._level == null) {
                                var370 = null;
                            } else {
                                var370 = this._level.map;
                            }
                            var372 = cast(null, Int);
                            var375 = var160 + var172 * var370.wid;
                            if (var375 >= var370.fastSpots.length) {
                                var52 = false;
                            } else {
                                var380 = var370.fastSpots[var375];
                                if (var380 != null) {
                                    if (var372 > 31) {
                                        var384 = var380.high;
                                    } else {
                                        var384 = var380.low;
                                    }
                                    var52 = var384 & 1 << var372 != 0;
                                } else {
                                    var52 = false;
                                }
                            }
                        } else {
                            var52 = true;
                        }
                        var389 = !var52;
                    } else {
                        var389 = true;
                    }
                    if (var389) {
                        var129 = false;
                    } else {
                        var392 = var172 - var151;
                        var393 = var160 - var138;
                        var395 = (var392 < 0 ? -var392 : var392);
                        var397 = (var393 < 0 ? -var393 : var393);
                        var398 = var395 > var397;
                        if (var395 > var397) {
                            var173 = var151;
                            var38 = var138;
                            var39 = var172;
                            var40 = var160;
                        }
                        if (var39 < var173) {
                            var399 = var173;
                            var173 = var39;
                            var39 = var399;
                            var400 = var38;
                            var38 = var40;
                            var40 = var400;
                        }
                        var401 = var39 - var173;
                        var402 = var40 - var38;
                        var404 = Math.floor((var40 - var38 < 0 ? -var402 : var402));
                        var408 = Math.floor(var401 / 2.0);
                        var56 = var38;
                        var57 = (var38 < var40 ? 1 : -1);
                        var409 = true;
                        if (var398) {
                            var59 = var39 + 1;
                            for (var410 in var173...var59) {
                                if (this._level == null) {
                                    var412 = null;
                                } else {
                                    var412 = this._level.map;
                                }
                                if (var56 >= 0 && var56 < var412.wid && var410 >= 0 && var410 < var412.hei) {
                                    if (var56 >= 0 && var56 < var412.wid && var410 >= 0 && var410 < var412.hei) {
                                        wid2 = var412.wid;
                                        var431 = var412.collisions[var56 + var410 * var412.wid] & 1 != 0;
                                    } else {
                                        var431 = true;
                                    }
                                    if (var431) {
                                        wid3 = var412.wid;
                                        if (var412.collisions[var56 + var410 * var412.wid] & 4 == 0) {
                                            if (false) {
                                                if (this._level == null) {
                                                    var445 = null;
                                                } else {
                                                    var445 = this._level.map;
                                                }
                                                if (var56 >= 0 && var56 < var445.wid && var410 >= 0 && var410 < var445.hei) {
                                                    if (var445.collisions[var56 + var410 * var445.wid] & 8 != 0) {
                                                        if (var56 < 0 || var56 >= var445.wid || var410 + 1 < 0 || var410 + 1 >= var445.hei || var445.collisions[var56 + (var410 + 1) * var445.wid] & 1 != 0) {
                                                            var65 = var56 >= 0 && var56 < var445.wid && var410 - 1 >= 0 && var410 - 1 < var445.hei && var445.collisions[var56 + (var410 - 1) * var445.wid] & 512 != 0;
                                                        } else {
                                                            var65 = true;
                                                        }
                                                    } else {
                                                        var65 = false;
                                                    }
                                                } else {
                                                    var65 = false;
                                                }
                                            } else {
                                                var65 = false;
                                            }
                                        } else {
                                            var65 = true;
                                        }
                                    } else {
                                        var65 = true;
                                    }
                                } else {
                                    if (false) {
                                        if (this._level == null) {
                                            var445 = null;
                                        } else {
                                            var445 = this._level.map;
                                        }
                                        if (var56 >= 0 && var56 < var445.wid && var410 >= 0 && var410 < var445.hei) {
                                            if (var445.collisions[var56 + var410 * var445.wid] & 8 != 0) {
                                                if (var56 < 0 || var56 >= var445.wid || var410 + 1 < 0 || var410 + 1 >= var445.hei || var445.collisions[var56 + (var410 + 1) * var445.wid] & 1 != 0) {
                                                    var65 = var56 >= 0 && var56 < var445.wid && var410 - 1 >= 0 && var410 - 1 < var445.hei && var445.collisions[var56 + (var410 - 1) * var445.wid] & 512 != 0;
                                                } else {
                                                    var65 = true;
                                                }
                                            } else {
                                                var65 = false;
                                            }
                                        } else {
                                            var65 = false;
                                        }
                                    } else {
                                        var65 = false;
                                    }
                                }
                                if (!var65) {
                                    if (this._level == null) {
                                        var499 = null;
                                    } else {
                                        var499 = this._level.map;
                                    }
                                    var501 = cast(null, Int);
                                    wid4 = var499.wid;
                                    var504 = var56 + var410 * var499.wid;
                                    if (var504 >= var499.fastSpots.length) {
                                        var67 = false;
                                    } else {
                                        var509 = var499.fastSpots[var504];
                                        if (var509 != null) {
                                            if (var501 > 31) {
                                                var513 = var509.high;
                                            } else {
                                                var513 = var509.low;
                                            }
                                            var67 = var513 & 1 << var501 != 0;
                                        } else {
                                            var67 = false;
                                        }
                                    }
                                } else {
                                    var67 = true;
                                }
                                if (!var67) {
                                    var409 = false;
                                    break;
                                }
                                var519 = var408 - var404;
                                var408 = var519;
                                if (var519 < 0) {
                                    var56 += var57;
                                    var408 += var401;
                                }
                            }
                        } else {
                            var525 = var39 + 1;
                            for (var526 in var173...var525) {
                                if (this._level == null) {
                                    var528 = null;
                                } else {
                                    var528 = this._level.map;
                                }
                                if (var526 >= 0 && var526 < var528.wid && var56 >= 0 && var56 < var528.hei) {
                                    if (var526 >= 0 && var526 < var528.wid && var56 >= 0 && var56 < var528.hei) {
                                        wid5 = var528.wid;
                                        var550 = var528.collisions[var526 + var56 * var528.wid] & 1 != 0;
                                    } else {
                                        var550 = true;
                                    }
                                    if (var550) {
                                        wid6 = var528.wid;
                                        if (var528.collisions[var526 + var56 * var528.wid] & 4 == 0) {
                                            if (false) {
                                                if (this._level == null) {
                                                    var564 = null;
                                                } else {
                                                    var564 = this._level.map;
                                                }
                                                if (var526 >= 0 && var526 < var564.wid && var56 >= 0 && var56 < var564.hei) {
                                                    if (var564.collisions[var526 + var56 * var564.wid] & 8 != 0) {
                                                        if (var526 < 0 || var526 >= var564.wid || var56 + 1 < 0 || var56 + 1 >= var564.hei || var564.collisions[var526 + (var56 + 1) * var564.wid] & 1 != 0) {
                                                            var619 = var526 >= 0 && var526 < var564.wid && var56 - 1 >= 0 && var56 - 1 < var564.hei && var564.collisions[var526 + (var56 - 1) * var564.wid] & 512 != 0;
                                                        } else {
                                                            var619 = true;
                                                        }
                                                    } else {
                                                        var619 = false;
                                                    }
                                                } else {
                                                    var619 = false;
                                                }
                                            } else {
                                                var619 = false;
                                            }
                                        } else {
                                            var619 = true;
                                        }
                                    } else {
                                        var619 = true;
                                    }
                                } else {
                                    if (false) {
                                        if (this._level == null) {
                                            var564 = null;
                                        } else {
                                            var564 = this._level.map;
                                        }
                                        if (var526 >= 0 && var526 < var564.wid && var56 >= 0 && var56 < var564.hei) {
                                            if (var564.collisions[var526 + var56 * var564.wid] & 8 != 0) {
                                                if (var526 < 0 || var526 >= var564.wid || var56 + 1 < 0 || var56 + 1 >= var564.hei || var564.collisions[var526 + (var56 + 1) * var564.wid] & 1 != 0) {
                                                    var619 = var526 >= 0 && var526 < var564.wid && var56 - 1 >= 0 && var56 - 1 < var564.hei && var564.collisions[var526 + (var56 - 1) * var564.wid] & 512 != 0;
                                                } else {
                                                    var619 = true;
                                                }
                                            } else {
                                                var619 = false;
                                            }
                                        } else {
                                            var619 = false;
                                        }
                                    } else {
                                        var619 = false;
                                    }
                                }
                                if (!var619) {
                                    if (this._level == null) {
                                        var621 = null;
                                    } else {
                                        var621 = this._level.map;
                                    }
                                    var623 = cast(null, Int);
                                    wid7 = var621.wid;
                                    var626 = var526 + var56 * var621.wid;
                                    if (var626 >= var621.fastSpots.length) {
                                        var629 = false;
                                    } else {
                                        var632 = var621.fastSpots[var626];
                                        if (var632 != null) {
                                            if (var623 > 31) {
                                                var636 = var632.high;
                                            } else {
                                                var636 = var632.low;
                                            }
                                            var629 = var636 & 1 << var623 != 0;
                                        } else {
                                            var629 = false;
                                        }
                                    }
                                } else {
                                    var629 = true;
                                }
                                if (!var629) {
                                    var409 = false;
                                    break;
                                }
                                var642 = var408 - var404;
                                var408 = var642;
                                if (var642 < 0) {
                                    var56 += var57;
                                    var408 += var401;
                                }
                            }
                        }
                        var129 = var409;
                    }
                } else {
                    var646 = var138;
                    var647 = var151;
                    var648 = var160;
                    var649 = var172;
                    if (false) {
                        var68 = this.isPositionEmptyWithoutOneWay;
                    } else {
                        var68 = this.isPositionEmpty;
                    }
                    if (var68(var138, var151) && var68(var160, var172)) {
                        var653 = var172 - var151;
                        var654 = var160 - var138;
                        var656 = (var653 < 0 ? -var653 : var653);
                        var658 = (var654 < 0 ? -var654 : var654);
                        var659 = var656 > var658;
                        if (var656 > var658) {
                            var646 = var151;
                            var647 = var138;
                            var648 = var172;
                            var649 = var160;
                        }
                        if (var648 < var646) {
                            var660 = var646;
                            var646 = var648;
                            var648 = var660;
                            var661 = var647;
                            var647 = var649;
                            var649 = var661;
                        }
                        var662 = var648 - var646;
                        var663 = var649 - var647;
                        var667 = Math.floor((var649 - var647 < 0 ? -var663 : var663));
                        var671 = Math.floor(var662 / 2.0);
                        var672 = var647;
                        var673 = (var647 < var649 ? 1 : -1);
                        var674 = true;
                        if (var659) {
                            var677 = var648 + 1;
                            for (var678 in var646...var677) {
                                if (!var68(var672, var678)) {
                                    var674 = false;
                                    break;
                                }
                                var681 = var671 - var667;
                                var671 = var681;
                                if (var681 < 0) {
                                    var672 += var673;
                                    var671 += var662;
                                }
                            }
                        } else {
                            var687 = var648 + 1;
                            for (var688 in var646...var687) {
                                if (!var68(var688, var672)) {
                                    var674 = false;
                                    break;
                                }
                                var691 = var671 - var667;
                                var671 = var691;
                                if (var691 < 0) {
                                    var672 += var673;
                                    var671 += var662;
                                }
                            }
                        }
                        var129 = var674;
                    } else {
                        var129 = false;
                    }
                }
            }
        } else {
            var129 = false;
        }
        if (var129) {
            if (h == null) {
                var697 = 99999.0;
            } else {
                if (h == null) {
                    var699 = 99999.0;
                } else {
                    var709 = this.cx + this.xr - (h.cx + h.xr);
                    var722 = this.cy + this.yr - 0.020833333333333332 * this.hei - (h.cy + h.yr - 0.020833333333333332 * h.hei);
                    var699 = var709 * var709 + var722 * var722;
                }
                var697 = Math.sqrt(var699);
            }
            var728 = var697 <= 4.5;
        } else {
            var728 = false;
        }
        if (var728) {
            this.checkChallengeCondition();
        }
    }

    public override function getCLID(): Int {
        return en.inter.zdoor.ChallengeZDoor.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        var out8: haxe.io.BytesBuffer;
        var b7: hl.Bytes;
        var pos7: Int;
        var out9: haxe.io.BytesBuffer;
        var b8: hl.Bytes;
        var pos8: Int;
        var out10: haxe.io.BytesBuffer;
        super.serialize(__ctx);
        var var3: Int = (this.isArrival ? 1 : 0);
        var out2: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
            (@:privateAccess out2.__expand(0));
        }
        var b2: hl.Bytes = (@:privateAccess out2.b);
        var pos2: Int = (@:privateAccess out2.pos);
        @:privateAccess out2.pos = pos2 + 1;
        b2[pos2] = var3;
        var var19: Int = (this.isOpen ? 1 : 0);
        var out3: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out3.pos) == (@:privateAccess out3.size)) {
            (@:privateAccess out3.__expand(0));
        }
        var b3: hl.Bytes = (@:privateAccess out3.b);
        var pos3: Int = (@:privateAccess out3.pos);
        @:privateAccess out3.pos = pos3 + 1;
        b3[pos3] = var19;
        var state2: Int = this.state;
        if (state2 >= 0 && state2 < 128) {
            var out4: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out4.pos) == (@:privateAccess out4.size)) {
                (@:privateAccess out4.__expand(0));
            }
            var b4: hl.Bytes = (@:privateAccess out4.b);
            var pos4: Int = (@:privateAccess out4.pos);
            @:privateAccess out4.pos = pos4 + 1;
            b4[pos4] = state2;
        } else {
            var out5: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out5.pos) == (@:privateAccess out5.size)) {
                (@:privateAccess out5.__expand(0));
            }
            var b5: hl.Bytes = (@:privateAccess out5.b);
            var pos5: Int = (@:privateAccess out5.pos);
            @:privateAccess out5.pos = pos5 + 1;
            b5[pos5] = 128;
            var out6: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out6.size) < (@:privateAccess out6.pos) + 4) {
                (@:privateAccess out6.__expand(0));
            }
            (@:privateAccess out6.b).setI32((@:privateAccess out6.pos), state2);
            @:privateAccess out6.pos += 4;
        }
        hxbit.enumSer.Macros.Level_ZDoorType.doSerialize(__ctx, this.type);
        var frozenLabelValue2: String = this.frozenLabelValue;
        if (frozenLabelValue2 == null) {
            var out7: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out7.pos) == (@:privateAccess out7.size)) {
                (@:privateAccess out7.__expand(0));
            }
            var b6: hl.Bytes = (@:privateAccess out7.b);
            var pos6: Int = (@:privateAccess out7.pos);
            @:privateAccess out7.pos = pos6 + 1;
            b6[pos6] = 0;
        } else {
            var ofString2: haxe.io.Bytes = haxe.io.Bytes.ofString(frozenLabelValue2, null);
            var var69: Int = ofString2.length + 1;
            if (var69 >= 0 && var69 < 128) {
                out8 = __ctx.out;
                if ((@:privateAccess out8.pos) == (@:privateAccess out8.size)) {
                    (@:privateAccess out8.__expand(0));
                }
                b7 = (@:privateAccess out8.b);
                pos7 = (@:privateAccess out8.pos);
                @:privateAccess out8.pos = pos7 + 1;
                b7[pos7] = var69;
            } else {
                out9 = __ctx.out;
                if ((@:privateAccess out9.pos) == (@:privateAccess out9.size)) {
                    (@:privateAccess out9.__expand(0));
                }
                b8 = (@:privateAccess out9.b);
                pos8 = (@:privateAccess out9.pos);
                @:privateAccess out9.pos = pos8 + 1;
                b8[pos8] = 128;
                out10 = __ctx.out;
                if ((@:privateAccess out10.size) < (@:privateAccess out10.pos) + 4) {
                    (@:privateAccess out10.__expand(0));
                }
                (@:privateAccess out10.b).setI32((@:privateAccess out10.pos), var69);
                @:privateAccess out10.pos += 4;
            }
            (@:privateAccess __ctx.out.__add((@:privateAccess ofString2.b), 0, ofString2.length));
        }
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("isArrival");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("isOpen");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("state");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("type");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PEnum("level.ZDoorType"));
        schema.fieldsNames.push("frozenLabelValue");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PString);
        schema.isFinal = hxbit.Serializer.isClassFinal(en.inter.zdoor.ChallengeZDoor.__clid);
        return schema;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        var var11: String;
        super.unserialize(__ctx);
        var input2: haxe.io.Bytes = __ctx.input;
        var inPos2: Int = __ctx.inPos;
        __ctx.inPos = inPos2 + 1;
        this.isArrival = input2.get(inPos2) != 0;
        var input3: haxe.io.Bytes = __ctx.input;
        var inPos3: Int = __ctx.inPos;
        __ctx.inPos = inPos3 + 1;
        this.isOpen = input3.get(inPos3) != 0;
        var input4: haxe.io.Bytes = __ctx.input;
        var inPos4: Int = __ctx.inPos;
        var var25: Int = inPos4;
        __ctx.inPos = inPos4 + 1;
        var var27: Int = input4.get(inPos4);
        if (var27 == 128) {
            var27 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.state = var27;
        var __e: ZDoorType = hxbit.enumSer.Macros.Level_ZDoorType.doUnserialize(__ctx);
        this.type = __e;
        var input5: haxe.io.Bytes = __ctx.input;
        var inPos5: Int = __ctx.inPos;
        var var36: Int = inPos5;
        __ctx.inPos = inPos5 + 1;
        var var38: Int = input5.get(inPos5);
        if (var38 == 128) {
            var38 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        if (var38 == 0) {
            var11 = null;
        } else {
            var11 = __ctx.input.getString(__ctx.inPos, var38 - 1, null);
            __ctx.inPos += var38 - 1;
        }
        this.frozenLabelValue = var11;
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.zdoor.ChallengeZDoor.__eclids;
    }
}
