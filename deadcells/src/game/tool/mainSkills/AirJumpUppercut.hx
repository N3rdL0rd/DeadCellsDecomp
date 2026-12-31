// This file has been completely decompiled.
package tool.mainSkills;

import ui.LightTip;
import libs.data.GetText;
import libs.heaps.GamePad;
import libs.heaps.HParticle;
import libs.heaps.slib.AnimManager;
import shader.ColorBlend;
import shader.ColorMap;

class AirJumpUppercut extends tool.mainSkills.AirJump {
    public function new(hero: en.Hero, game: pr.Game, skillInfos: Rows.HeroSkillsRow) {
        super(hero, game, skillInfos);
    }

    public override function init(): Void {
        super.init();
    }

    public override function passiveFixedUpdate(): Void {
        super.passiveFixedUpdate();
        if (!this.hero._level.game.hasCinematic() && !this.hero.controlsLocked() && !this.hero._level.game.isScoring() && this.hero._level.game.user.tutorial.tryToStart("RichterUppercut")) {
            var tutoTip: LightTip = this.hero.createTutoTip();
            tutoTip.addControl(0);
            tutoTip.addText("+", null);
            tutoTip.addControl(10);
            tutoTip.addControl(0);
            tutoTip.addText(GetText.inlineL113(Lang.t, "DLCP_UPPERCUT_RUNE_NAME", null), null);
        }
    }

    public override function passivePostUpdate(): Void {
        super.passivePostUpdate();
        if (this.cd.fastCheck.exists(1226833920) && super.get_airJumps() > 0) {
            var anim: AnimManager = this.hero.spr.get_anim();
            if (!anim.destroyed && anim.stack.length > 0) {
                if (anim.stack[0].group == "richterMode_upercut_loop") {
                    var heroDy: Float;
                    heroDy = this.hero.dy;
                    if (heroDy >= 0.0) {
                        this.hero.spr.get_anim().play("richterMode_upercut_end", null, null);
                    } else {
                        var flag: Bool;
                        if (this.hero.dy < -0.3) {
                            var cd2: tool.Cooldown;
                            cd2 = this.cd;
                            var flag2: Bool;
                            if (cd2.fastCheck.exists(1228931072)) {
                                flag2 = true;
                            } else {
                                var value: Float;
                                cd2._setF(1228931072, 3.0, false);
                                flag2 = false;
                            }
                            flag = !flag2;
                        } else {
                            flag = false;
                        }
                        if (flag) {
                            this.createOnionSkin(0.3, 0.3);
                        }
                    }
                }
            }
        }
    }

    public override function isUsingInputs(): Bool {
        if (super.isUsingInputs()) {
            var heroController: tool.Controller.ControllerAccess = this.hero.controller;
            var n: Int = (Main.ME.options.invertPlayerMovements ? -1 : 1);
            var movementSticks: Array<Int> = heroController.getMovementSticks(true);
            var leftDeadZone: Null<Float> = heroController.leftDeadZone;
            var axisValue: Float = heroController.axisValue(12, 10, movementSticks, leftDeadZone, n);
            return axisValue > 0.0;
        }
        return false;
    }

    public override function onStart(): Void {
        super.onStart();
        var hero2: en.Hero = this.hero;
        var user: User = (hero2._level == null ? null : hero2._level.game.user);
        if (user.tutorial.complete("RichterUppercut") && hero2.tutoTip != null) {
            hero2.tutoTip.hide();
        }
        var heroController: tool.Controller.ControllerAccess = this.hero.controller;
        var n: Int = (Main.ME.options.invertPlayerMovements ? -1 : 1);
        var movementSticks: Array<Int> = heroController.getMovementSticks(null);
        var leftDeadZone2: Null<Float> = heroController.leftDeadZone;
        var axisValue: Float = heroController.axisValue(11, 13, movementSticks, leftDeadZone2, n);
        if (axisValue < 0.0) {
            var hero4: en.Hero = this.hero;
            if (hero4.onDirChange != null && hero4.dir != -1) {
                hero4.onDirChange(-1);
            }
            @:bypassAccessor hero4.dir = -1;
        } else {
            var heroController2: tool.Controller.ControllerAccess = this.hero.controller;
            var n2: Int = (Main.ME.options.invertPlayerMovements ? -1 : 1);
            var movementSticks2: Array<Int> = heroController2.getMovementSticks(null);
            var leftDeadZone3: Null<Float> = heroController2.leftDeadZone;
            var axisValue2: Float = heroController2.axisValue(11, 13, movementSticks2, leftDeadZone3, n2);
            if (axisValue2 > 0.0) {
                var hero5: en.Hero = this.hero;
                if (hero5.onDirChange != null && hero5.dir != 1) {
                    hero5.onDirChange(1);
                }
                @:bypassAccessor hero5.dir = 1;
            }
        }
        this.hero.dy = -cast(this.skillInfos.props.power, Float);
        this.hero.dx = this.hero.dir * cast(this.skillInfos.props.power, Float) * cast(this.skillInfos.props.pct, Float);
        var cd2: tool.Cooldown = this.cd;
        cd2._setF(1226833920, 0.6 * this.cd.baseFps, false);
        this.hero.tempFrict = 1.0;
        var heroCd: tool.Cooldown = this.hero.cd;
        heroCd._setF(1231028224, 0.6 * this.hero.cd.baseFps, false);
        var heroCd2: tool.Cooldown = this.hero.cd;
        heroCd2._setF(1233125376, 0.6 * this.hero.cd.baseFps, false);
        this.hero.spr.get_anim().play("richterMode_upercut_start", null, null).play("richterMode_upercut_loop", 99999, true);
        this.hero.heroSignals.jumpSignal.dispatch(true);
        var hero6: en.Hero = this.hero;
        var user2: User = (hero6._level == null ? null : hero6._level.game.user);
        if (user2.tutorial.complete("doubleJump") && hero6.tutoTip != null) {
            hero6.tutoTip.hide();
        }
        var jumper: tool.mainSkills.AirJump = this;
        jumper.set_airJumps(jumper.get_airJumps() + 1);
        if (Main.ME.options.holdToJump && super.get_airJumps() != 0) {
            this.blackboard.isHoldJumpLock = true;
            var cd3: tool.Cooldown = this.cd;
            cd3._setF(1174405120, this.holdDoubleJumpLock * this.cd.baseFps, false);
        }
        this.hero.ignoreGround = null;
        var hero7: en.Hero = this.hero;
        this.hero.fallStartY = (hero7.cy + hero7.yr) * 24.0;
        var heroBdy: Float = this.hero.bdy;
        if (heroBdy < 0.0) {
            this.hero.bdy = 0.0;
        }
        if (this.hero.affects[4].length > 0) {
            this.hero.removeAllAffects(4);
        }
        var hero8: en.Hero = this.hero;
        var hero3: en.Hero = this.hero;
        var p: HParticle = this.hero._level.fx.playAnimOld("fxAirDash", (hero8.cx + hero8.xr) * 24.0, (hero3.cy + hero3.yr) * 24.0, 1, 0.5, cast 1, true);
        if (super.get_airJumps() >= 2) {
            p.colorize(65535);
        }
        p.a = 0.4;
        var pT: h2d.Tile = p.t;
        pT.dx = -Std.int(0.5 * pT.width);
        pT.dy = -Std.int(0.7 * pT.height);
        p.animXr = 0.5;
        p.animYr = 0.7;
        this.hero._level.lAudio.playEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/hero/jump.wav", hxd.res.Sound); }) : hxd.res.Sound), 0.5, null, null);
        var plants: Array<en.ltrap.CarnivorousPlant> = pr.Level.inlineL41(this.hero._level.entitiesByClass, 4550);
        for (plant in plants) {
            var flag: Bool;
            if (plant.cd.fastCheck.exists(201326592) && Math.abs(plant.cx - this.hero.cx) <= 2.0 && plant.cy >= this.hero.cy) {
                var hero9: en.Hero = this.hero;
                flag = (plant.cy + plant.yr) * 24.0 <= (hero9.cy + hero9.yr) * 24.0 + 48.0;
            } else {
                flag = false;
            }
            if (flag) {
                plant.bumpEntity(this.hero);
                break;
            }
        }
    }

    public override function onCooldownEnd(k: String, subIndex: Int): Void {
        super.onCooldownEnd(k, subIndex);
        if (k == "jumping") {
            this.onEndJump();
        } else {
            if (k == "holdJumpLock") {
                this.blackboard.isHoldJumpLock = false;
            }
        }
    }

    public function onEndJump(): Void {
        var cd2: tool.Cooldown = this.cd;
        cd2._unsetK(1226833920);
        this.hero.tempFrict = -1.0;
        var heroCd: tool.Cooldown = this.hero.cd;
        heroCd._unsetK(1231028224);
        var heroCd2: tool.Cooldown = this.hero.cd;
        heroCd2._unsetK(1233125376);
        if (this.hero.spr != null) {
            var anim: AnimManager = this.hero.spr.get_anim();
            if (!anim.destroyed && anim.stack.length > 0) {
                if (anim.stack[0].group == "richterMode_upercut_loop") {
                    this.hero.spr.get_anim().stopWithStateAnims();
                }
            }
        }
    }

    public function createOnionSkin(alpha: Float = 0.3, sec: Float = 1.0): Void {
        var onionSkin: tool.OnionSkin = tool.OnionSkin.fromEntity(this.hero, null, null, alpha, sec);
        onionSkin.blendMode = h2d.BlendMode.Alpha;
        onionSkin.ds = 0.0;
        var s: ColorMap = (cast this.hero.spr.getShader(ColorMap) : ColorMap);
        if (s != null) {
            onionSkin.addAdditionnalShader(s);
        }
        onionSkin.addAdditionnalShader(new ColorBlend(0, 0.5));
    }
}
