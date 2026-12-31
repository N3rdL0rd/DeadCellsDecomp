// This file has been completely decompiled.
package en.inter.door;

import achievements.EAchievement;
import level.GameplayMod;
import level.LevelMap;
import ui.HUD;
import ui.LightTip;
import libs.data.GetText;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
import libs.misc.Tweenie.TType;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;

class TimedDoor extends en.inter.Door {
    @:generated public static var __eclids: Array<Int> = [8743, 30924, 47977, 38538];

    @:s public var limitS: Float;
    @:s public var frozenTime: Null<Float>;
    public var dLight: HSprite;
    public var dGlow: HSprite;

    public function new(lvl: pr.Level, x: Int, y: Int, absoluteTimeS: Float) {
        super(lvl, x, y);
        this.limitS = absoluteTimeS;
        this.hei = 96.0;
        this.radius = 24.0;
        this.locked = true;
        super.set_breakable(false);
        this.autoClose = false;
        super.set_closed(true);
        var levelMap: LevelMap = (this._level == null ? null : this._level.map);
        var n: Null<Int> = 3;
        var infosFlagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; } = levelMap.infos.flagsProps;
        var flag: Bool;
        if (null != null) {
            flag = infosFlagsProps.genFlags & 1 << cast(null, Int) != 0;
        } else {
            if (null != null) {
                flag = infosFlagsProps.lootFlags & 1 << cast(null, Int) != 0;
            } else {
                if (n != null) {
                    flag = infosFlagsProps.gameplayFlags & 1 << cast(n, Int) != 0;
                } else {
                    if (null != null) {
                        flag = infosFlagsProps.metaFlags & 1 << cast(null, Int) != 0;
                    } else {
                        flag = null == null || infosFlagsProps.visualFlags & 1 << cast(null, Int) != 0;
                    }
                }
            }
        }
        if (flag || pr.Game.ME != null && pr.Game.ME.hasGameplayMod(GameplayMod.ForcedDarkness) && levelMap.infos.group != 3 && levelMap.infos.group != 1) {
            var level2: pr.Level = this._level;
            var cx2: Int = this.cx;
            var value: Float;
            if (super.get_pf() == null) {
                value = 0.0;
            } else {
                var value2: Float;
                value2 = this.cx + this.xr - super.get_pf().left;
                value = (value2 < 0.0 ? -value2 : value2);
            }
            var flag2: Null<Bool> = true;
            if (flag2 == null) {
                flag2 = false;
            }
            (new en.inter.DarknessRemover(level2, cx2 + (value >= 4.0 ? -3 : 3), this.cy, null, flag2)).init();
        }
    }

    public override function init(): Void {
        super.init();
        this.openSfx = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/inter/door_iron1.wav", hxd.res.Sound); }) : hxd.res.Sound);
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.initDoorSkin((this.broken ? "timeDoorBroken" : "timeDoor"), "timeDoorSide", "hingeTimeDoor", null, 7, null);
        this.openSideId = "timeDoorSideOpen";
        var n: Null<Int> = 0;
        var centerFactorX: Null<Float> = 0.5;
        var centerFactorY: Null<Float> = cast 1;
        if (centerFactorY == null) {
            centerFactorY = 0.0;
        }
        if (centerFactorX == null) {
            centerFactorX = 0.0;
        }
        if (n == null) {
            n = 0;
        }
        var hSprite: HSprite = new HSprite(Assets.common, "timeDoorLightOn", n);
        if (null != null) {
            null.addChild(hSprite);
        }
        var pivot2: SpritePivot = hSprite.pivot;
        pivot2.centerFactorX = cast(centerFactorX, Float);
        pivot2.centerFactorY = cast(centerFactorY, Float);
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        if (null != null) {
            hSprite.smooth = null;
        }
        this.dLight = hSprite;
        this._level.scroller.addChildAt(this.dLight, Const.DP_ROOM_MAIN);
        var n2: Null<Int> = 0;
        var centerFactorX2: Null<Float> = 0.5;
        var centerFactorY2: Null<Float> = 0.5;
        if (centerFactorY2 == null) {
            centerFactorY2 = 0.0;
        }
        if (centerFactorX2 == null) {
            centerFactorX2 = 0.0;
        }
        if (n2 == null) {
            n2 = 0;
        }
        var hSprite2: HSprite = new HSprite(Assets.common, "timeDoorLightOnGlow", n2);
        if (null != null) {
            null.addChild(hSprite2);
        }
        var pivot3: SpritePivot = hSprite2.pivot;
        pivot3.centerFactorX = cast(centerFactorX2, Float);
        pivot3.centerFactorY = cast(centerFactorY2, Float);
        pivot3.usingFactor = true;
        pivot3.isUndefined = false;
        if (null != null) {
            hSprite2.smooth = null;
        }
        this.dGlow = hSprite2;
        this._level.scroller.addChildAt(this.dGlow, Const.DP_ROOM_MAIN);
        this.dGlow.blendMode = h2d.BlendMode.Add;
        this.updateDoorLights();
        super.setPermanentLightTip(Lang.t.untranslated(""), null, Direction.Up);
    }

    public override function onOutOfGameChange(): Void {
        super.onOutOfGameChange();
        if (this.dLight != null) {
            this.dLight.set_visible(!this.isOutOfGame && this.visible);
        }
        if (this.dGlow != null) {
            this.dGlow.set_visible(!this.isOutOfGame && this.visible);
        }
    }

    public override function minimapTracking(): Void {
        super.minimapTracking();
        HUD.ME.minimap.track(this, 16744448, "minimapTimedDoor", null, null, null, null, null);
    }

    public override function onActivate(by: en.Hero, lp: Bool): Void {
        super.onActivate(by, lp);
        var value: Float = this.limitS - this._level.game.data.gameTimeS;
        if ((value < 0.0 ? 0.0 : value) <= 0.0 && !this.cd._hasSetS(1115684864, 0.4, false) && !this.cd.fastCheck.exists(1117782016)) {
            var inlineL113: String = GetText.inlineL113(Lang.t, "Cette porte a été condamnée il y a ::time::. Dommage...", { _time: Lang.ftime(this._level.game.data.gameTimeS - this.limitS, true, null) });
            if (by.life > 0 && !by.destroyed) {
                by.say(inlineL113, null, null, null);
                if (by.lastSay != null) {
                    var byCd: tool.Cooldown;
                    byCd = by.cd;
                    var byCd2: tool.Cooldown;
                    byCd2 = by.cd;
                    var get3: tool.Cooldown.ToolCdInst;
                    get3 = by.cd.fastCheck.get(226492416);
                    var frames: Float = (get3 == null ? 0.0 : get3.frames);
                    byCd._setF(226492416, frames / by.cd.baseFps * 0.7 * byCd2.baseFps, false);
                    by.lastSay.hideBg();
                    by.lastSay.tf.set_textColor(16777215);
                }
            }
        }
    }

    public override function onFocus(): Void {
        super.onFocus();
        if (this._closed) {
            var e: LightTip = super.createLightTip(null);
            e.addActivate(GetText.inlineL113(Lang.t, "Ouvrir", null), null, null);
        }
    }

    public override function onCooldownEnd(k: String, idx: Int): Void {
        super.onCooldownEnd(k, idx);
        if (k == "autoOpen") {
            var gameHero: en.Hero = this._level.game.hero;
            var dir: Int = (gameHero == null ? this.dir : ((gameHero.cx + gameHero.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1));
            super.openFast(-dir, null);
            super.applyPermanentlyOpen();
        }
        if (k == "announce") {
            this._level.game.log.text(GetText.inlineL113(Lang.t, "Porte minutée déverrouillée !", null), null, null, null);
            Achievements.setAchievement(EAchievement.EXPLO_FIRST_TIMEDDOOR);
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        var dLight2: HSprite = this.dLight;
        dLight2.posChanged = true;
        @:bypassAccessor dLight2.x = this.side.x;
        dLight2.posChanged = true;
        @:bypassAccessor dLight2.y = this.side.y;
        var value: Float = this.limitS - this._level.game.data.gameTimeS;
        if ((value < 0.0 ? 0.0 : value) > 0.0) {
            var dGlow2: HSprite = this.dGlow;
            dGlow2.posChanged = true;
            @:bypassAccessor dGlow2.x = this.side.x;
            dGlow2.posChanged = true;
            @:bypassAccessor dGlow2.y = this.side.y - 67.19999999999999;
        } else {
            var dGlow3: HSprite = this.dGlow;
            dGlow3.posChanged = true;
            @:bypassAccessor dGlow3.x = this.side.x;
            dGlow3.posChanged = true;
            @:bypassAccessor dGlow3.y = this.side.y - 24.0;
        }
        var value2: Float = 0.03 * Math.cos(pr.Game.ME.ftime * 0.15);
        this.dGlow.alpha = 0.09 + value2;
        var value3: Float = 1.0 - this.openFactor * 2.0;
        var dGlow4: HSprite = this.dGlow;
        dGlow4.alpha *= (value3 < 0.0 ? 0.0 : (value3 > 1.0 ? 1.0 : value3));
        var value4: Float = 1.0 - this.openFactor * 2.0;
        this.dLight.alpha = (value4 < 0.0 ? 0.0 : (value4 > 1.0 ? 1.0 : value4));
        var dGlow5: HSprite = this.dGlow;
        var dLight3: HSprite = this.dLight;
        dLight3.posChanged = true;
        dGlow5.posChanged = true;
        @:bypassAccessor dGlow5.scaleX = @:bypassAccessor dLight3.scaleX = this.side.scaleX;
    }

    public function updateDoorLights(): Void { var value: Float = this.limitS - this._level.game.data.gameTimeS; if ((value < 0.0 ? 0.0 : value) > 0.0) { this.dLight.set(null, "timeDoorLightOn"); this.dGlow.set(null, "timeDoorLightOnGlow"); } else { this.dLight.set(null, "timeDoorLightOff"); this.dGlow.set(null, "timeDoorLightOffGlow"); } }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        this.permanentLT.offY = -40.0 * this._level.scroller.scaleY;
        var value: Float = this.limitS - this._level.game.data.gameTimeS;
        var remain: Float = (value < 0.0 ? 0.0 : value) + 1.0;
        if (this.frozenTime != null) {
            this.pText.set_text(Lang.ftime(cast(this.frozenTime, Float), null, null));
            this.pText.set_textColor(9226015);
        } else {
            if (this._level.game.data.gameTimeS >= this.limitS) {
                if (!this.cd._hasSetF(796917760, 99999.0 * this.cd.baseFps, false)) {
                    var tw2: Tweenie;
                    tw2 = this.tw;

                    var _tween: Tween;
                    _tween = tw2.create_(function(): Dynamic { return this.fxOpenFactor; }, function(_setV: Dynamic): Void { this.fxOpenFactor = cast(_setV, Float); }, 0.1, 0.0, TType.TLinear, cast 200);
                    this._level.fx.timedDoorCondemned(this);
                    this.updateDoorLights();
                }
                if (!this.cd._hasSetF(1119879168, 0.03 * this.cd.baseFps, false)) {
                    this._level.fx.timedDoorCondemnedState(this);
                }
                this.pText.set_text(Lang.t.untranslated(""));
            } else {
                this.pText.set_text(Lang.ftime(remain, null, null));
                this.pText.set_textColor((remain > 10.0 ? 16777215 : 16711680));
            }
        }
        var flag: Bool;
        if (!this.cd.fastCheck.exists(1117782016)) {
            var value2: Float = this.limitS - this._level.game.data.gameTimeS;
            flag = (value2 < 0.0 ? 0.0 : value2) > 0.0;
        } else {
            flag = false;
        }
        if (flag) {
            for (e in (cast pr.Level.inlineL41(this._level.entitiesByClass, 60929) : Array<en.Hero>)) {
                var value3: Float;
                if (e == null) {
                    value3 = 99999.0;
                } else {
                    var value4: Float;
                    if (e == null) {
                        value4 = 99999.0;
                    } else {
                        var value5: Float;
                        value5 = this.cx + this.xr - (e.cx + e.xr);
                        var value6: Float;
                        value6 = this.cy + this.yr - 0.020833333333333332 * this.hei - (e.cy + e.yr - 0.020833333333333332 * e.hei);
                        value4 = value5 * value5 + value6 * value6;
                    }
                    value3 = Math.sqrt(value4);
                }
                if (value3 <= 3.0 && (e.sightCheckCase(this.cx - 1, this.cy, (null : Null<Int>)) || e.sightCheckCase(this.cx + 1, this.cy, (null : Null<Int>)))) {
                    this._level.fx.timedDoorReached(this);
                    var audioRecv = this._level.lAudio;
                    var loader: hxd.res.Loader = hxd.Res.get_loader();
                    audioRecv.playEventAt((cast loader.loadCache("sfx/inter/door_speed.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
                    this.frozenTime = this.limitS - this._level.game.data.gameTimeS + 1.0;
                    var cd4: tool.Cooldown;
                    cd4 = this.cd;
                    cd4._setF(1121976320, 0.8 * this.cd.baseFps, false);
                    var cd5: tool.Cooldown;
                    cd5 = this.cd;
                    cd5._setF(914358272, 1.2 * this.cd.baseFps, false);
                    var cd6: tool.Cooldown;
                    cd6 = this.cd;
                    cd6._setF(1117782016, 99999.0 * this.cd.baseFps, false);
                    if (this._level.game.data._twitchMode && Main.ME.options.twitchCommentary) {
                        new tool.vote.Praise(GetText.inlineL113(Lang.t, "Porte minutée ouverte !", null));
                    }
                }
            }
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.door.TimedDoor.__eclids;
    }
}
