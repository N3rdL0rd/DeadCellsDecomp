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
    public static var __clid: Int = hxbit.Serializer.registerClass(tool.mainSkills.AirJumpUppercut);

    public function new(hero: en.Hero, game: pr.Game, skillInfos: { var cooldown: Float; var duration: Float; @:optional var flags: Null<Int>; @:optional var forbiddenItem: String; @:optional var props: { @:optional var affect: Null<Float>; @:optional var alpha: Null<Float>; @:optional var buff: Null<Float>; @:optional var buff2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var color3: Null<Int>; @:optional var count: Null<Int>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var pct: Null<Float>; @:optional var pct2: Null<Float>; @:optional var pct3: Null<Float>; @:optional var power: Null<Float>; @:optional var power2: Null<Float>; @:optional var power3: Null<Float>; @:optional var radius: Null<Float>; @:optional var radius2: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; }; @:optional var requiredItem: String; @:optional var skill: String; }) {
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
                        var var67: Bool;
                        if (this.hero.dy < -0.3) {
                            var cd2: tool.Cooldown;
                            cd2 = this.cd;
                            var var21: Bool;
                            if (cd2.fastCheck.exists(1228931072)) {
                                var21 = true;
                            } else {
                                var var49: Float;
                                cd2._setF(1228931072, 3.0, false);
                                var21 = false;
                            }
                            var67 = !var21;
                        } else {
                            var67 = false;
                        }
                        if (var67) {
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
            var var4: Int = (Main.ME.options.invertPlayerMovements ? -1 : 1);
            var movementSticks: Array<Int> = heroController.getMovementSticks(true);
            var leftDeadZone2: Null<Float> = heroController.leftDeadZone;
            var var54: Float = heroController.axisValue(12, 10, movementSticks, leftDeadZone2, var4);
            return var54 > 0.0;
        }
        return false;
    }

    public override function onStart(): Void {
        super.onStart();
        var hero2: en.Hero = this.hero;
        var var5: User = (hero2._level == null ? null : hero2._level.game.user);
        if (var5.tutorial.complete("RichterUppercut") && hero2.tutoTip != null) {
            hero2.tutoTip.hide();
        }
        var heroController: tool.Controller.ControllerAccess = this.hero.controller;
        var var13: Int = (Main.ME.options.invertPlayerMovements ? -1 : 1);
        var movementSticks: Array<Int> = heroController.getMovementSticks(null);
        var leftDeadZone2: Null<Float> = heroController.leftDeadZone;
        var var105: Float = heroController.axisValue(11, 13, movementSticks, leftDeadZone2, var13);
        if (var105 < 0.0) {
            var hero4: en.Hero = this.hero;
            if (hero4.onDirChange != null && hero4.dir != -1) {
                hero4.onDirChange(-1);
            }
            hero4.dir = -1;
        } else {
            var heroController2: tool.Controller.ControllerAccess = this.hero.controller;
            var var276: Int = (Main.ME.options.invertPlayerMovements ? -1 : 1);
            var movementSticks2: Array<Int> = heroController2.getMovementSticks(null);
            var leftDeadZone3: Null<Float> = heroController2.leftDeadZone;
            var var293: Float = heroController2.axisValue(11, 13, movementSticks2, leftDeadZone3, var276);
            if (var293 > 0.0) {
                var hero5: en.Hero = this.hero;
                if (hero5.onDirChange != null && hero5.dir != 1) {
                    hero5.onDirChange(1);
                }
                hero5.dir = 1;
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
        var var599: User = (hero6._level == null ? null : hero6._level.game.user);
        if (var599.tutorial.complete("doubleJump") && hero6.tutoTip != null) {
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
            var var822: Bool;
            if (plant.cd.fastCheck.exists(201326592) && Math.abs(plant.cx - this.hero.cx) <= 2.0 && plant.cy >= this.hero.cy) {
                var hero9: en.Hero = this.hero;
                var822 = (plant.cy + plant.yr) * 24.0 <= (hero9.cy + hero9.yr) * 24.0 + 48.0;
            } else {
                var822 = false;
            }
            if (var822) {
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

    public override function getCLID(): Int {
        return tool.mainSkills.AirJumpUppercut.__clid;
    }
}
