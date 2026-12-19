// This file has been completely decompiled.
package tool.mainSkills;

import libs.data.GetText;
import libs.heaps.slib.AnimManager;
class Homunculus extends tool.Cooldown.HeroMainSkill {
    public static var __clid: Int = hxbit.Serializer.registerClass(tool.mainSkills.Homunculus);

    public function new(hero: en.Hero, game: pr.Game, skillInfos: { var cooldown: Float; var duration: Float; @:optional var flags: Null<Int>; @:optional var forbiddenItem: String; @:optional var props: { @:optional var affect: Null<Float>; @:optional var alpha: Null<Float>; @:optional var buff: Null<Float>; @:optional var buff2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var color3: Null<Int>; @:optional var count: Null<Int>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var pct: Null<Float>; @:optional var pct2: Null<Float>; @:optional var pct3: Null<Float>; @:optional var power: Null<Float>; @:optional var power2: Null<Float>; @:optional var power3: Null<Float>; @:optional var radius: Null<Float>; @:optional var radius2: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; }; @:optional var requiredItem: String; @:optional var skill: String; }) {
        super(hero, game, skillInfos);
    }

    public override function init(): Void {
        super.init();
        this.hero.heroSignals.damagedSignal.add(this.onOwnerDamaged, null, null, null);
    }

    public override function destroy(): Void {
        super.destroy();
        this.hero.heroSignals.damagedSignal.remove(this.onOwnerDamaged);
    }

    public override function passiveFixedUpdate(): Void {
        super.passiveFixedUpdate();
        if (!this.hero.cd.fastCheck.exists(809500672) && !this.hero._level.game.hasCinematic() && !this.hero.controlsLocked() && !this.hero._level.game.isScoring() && this.hero._level.game.user.tutorial.tryToStart("homunculus")) {
            this.hero.createTutoControlTip(28, GetText.inlineL113(Lang.t, "Quitter le corps", null));
        }
    }

    public override function prepare(): Bool {
        var var35: Bool;
        if (this.hero._level != null) {
            var hero2: en.Hero = this.hero;
            var35 = hero2.life > 0 && !hero2.destroyed;
        } else {
            var35 = false;
        }
        if (var35 && (this.hero._level.entitiesByClass.get(17969) : Array<Dynamic>).length > 0) {
            (this.hero._level.entitiesByClass.get(17969) : Array<Dynamic>)[0].comeBack();
        } else {
            if (this.hero.controlsLocked() && !this.hero.weaponsManager.tryToCancelCharge(false)) {
                return false;
            }
            var var90: Bool;
            if (this.hero.curseCounter > 0) {
                var var15: Null<Int>;
                var15 = 0;
                var infosFlagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; };
                infosFlagsProps = this.hero._level.map.infos.flagsProps;
                var var20: Bool;
                if (null != null) {
                    var20 = infosFlagsProps.genFlags & 1 << cast(null, Int) != 0;
                } else {
                    if (null != null) {
                        var20 = infosFlagsProps.lootFlags & 1 << cast(null, Int) != 0;
                    } else {
                        if (null != null) {
                            var20 = infosFlagsProps.gameplayFlags & 1 << cast(null, Int) != 0;
                        } else {
                            if (var15 != null) {
                                var20 = infosFlagsProps.metaFlags & 1 << cast(var15, Int) != 0;
                            } else {
                                var20 = null == null || infosFlagsProps.visualFlags & 1 << cast(null, Int) != 0;
                            }
                        }
                    }
                }
                var90 = !var20 || this.hero._level.get_mobsLeftCount() / this.hero._level.get_totalMobCount() > 0.1;
            } else {
                var90 = false;
            }
            if (var90) {
                this.hero._level.fx.refusal(this.hero.get_headX(), this.hero.get_headY(), 0.75);
                return false;
            }
            if (!super.canUse()) {
                this.hero._level.fx.refusal(this.hero.get_headX(), this.hero.get_headY(), 0.75);
                this.hero.popError(GetText.inlineL113(Lang.t, "Pas prêt", null), null);
                return false;
            }
            if (this.hero.cd.fastCheck.exists(719323136) && !this.hero.mainSkillsManager.tryInterruptBy(this)) {
                return false;
            }
            super.start();
        }
        return true;
    }

    public override function onStart(): Void {
        super.onStart();
        var play2: AnimManager = this.hero.spr.get_anim().play("headPopStart", null, null);
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = 3.0;
        }
    }

    public override function onEnd(): Void {
        super.onEnd();
        var e: en.Homunculus;
        var e: en.Homunculus = null;
        for (e_it in (cast pr.Level.inlineL41(this.hero._level.entitiesByClass, 17969) : Array<en.Homunculus>)) {
            e = e_it;
            e.kill();
        }
        this.hero.heroSignals.throwHomunculusSignal.dispatch();
        this.hero.clearFocus();
        this.hero.onInvisibilityBreakingAction();
        var hero2: en.Hero = this.hero;
        var var16: User;
        if (hero2._level == null) {
            var16 = null;
        } else {
            var16 = hero2._level.game.user;
        }
        if (var16.tutorial.complete("homunculus") && hero2.tutoTip != null) {
            hero2.tutoTip.hide();
        }
        e = new en.Homunculus(this.hero._level, this.hero.cx, this.hero.cy - 2, false, true, this);
        e.init();
        e.dash(this.hero.dir);
        this.hero._level.fx.dirtExplosion(this.hero.get_headX(), this.hero.get_headY(), 24.0, 6725166, 4026967);
        this.hero._level.fx.bloodHitFree(this.hero.get_headX(), this.hero.get_headY(), this.hero.dir);
        this.hero.heroHead.killAllParticles();
        this.hero._level.lAudio.playEvent((cast hxd.Res.get_loader().loadCache("sfx/hero/homunculus_release.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null);
        this.hero.eyeShine = false;
    }

    public override function onReady(): Void {
        super.onReady();
        var var22: Bool;
        if (this.hero._level != null) {
            var hero2: en.Hero = this.hero;
            var22 = hero2.life > 0 && !hero2.destroyed;
        } else {
            var22 = false;
        }
        if (!var22 || (cast pr.Level.inlineL41(this.hero._level.entitiesByClass, 17969) : Array<en.Homunculus>).length <= 0) {
            if (this.hero.heroHead.eye != null) {
                this.hero.heroHead.eyeShine(772192);
            }
            var audioRecv: level.LevelAudio = this.hero._level.lAudio;
            var loader: hxd.res.Loader = hxd.Res.get_loader();
            audioRecv.playEvent((cast loader.loadCache("sfx/hero/homunculus_ready.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null);
            this.hero.eyeShine = true;
        }
    }

    public override function isUsingInputs(): Bool {
        if (!super.isEnabled()) {
            return false;
        }
        var var28: Bool;
        if (this.hero._level != null) {
            var hero2: en.Hero = this.hero;
            var28 = hero2.life > 0 && !hero2.destroyed;
        } else {
            var28 = false;
        }
        if (var28 && (this.hero._level.entitiesByClass.get(17969) : Array<Dynamic>).length > 0) {
            var homunc: en.Homunculus = (this.hero._level.entitiesByClass.get(17969) : Array<Dynamic>)[0];
            var homuncController: tool.Controller.ControllerAccess = homunc.controller;
            var parent2: tool.Controller;
            var var51: Int;
            if (!homuncController.manualLock && !homuncController.parent.isLocked && (homuncController.parent.exclusiveId == null || homuncController.parent.exclusiveId == homuncController.id) && !(Sys.time() < homuncController.parent.suspendTimer)) {
                parent2 = homuncController.parent;
                var51 = parent2.get_bindings().padA[28];
            } else {
                return false;
            }
            var padIsPressed2: Bool = parent2.padIsPressed(var51);
            if (!padIsPressed2 && !parent2.padIsPressed(parent2.get_bindings().padB[28]) && !parent2.padIsPressed(parent2.get_bindings().padC[28])) {
                var var74: Int;
                var74 = parent2.get_bindings().primary[28];
                var var82: Bool;
                if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var74 >= 0) {
                    var82 = hxd.Key.isPressed(var74);
                } else {
                    var82 = false;
                }
                var var24: Bool;
                if (!var82) {
                    var var86: Int;
                    var86 = parent2.get_bindings().secondary[28];
                    if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var86 >= 0) {
                        var24 = hxd.Key.isPressed(var86);
                    } else {
                        var24 = false;
                    }
                } else {
                    var24 = true;
                }
                var var98: Int;
                if (!var24) {
                    var98 = parent2.get_bindings().third[28];
                } else {
                    return true;
                }
                if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var98 >= 0) {
                    return hxd.Key.isPressed(var98);
                }
                return false;
            }
            return true;
        }
        var heroController: tool.Controller.ControllerAccess = this.hero.controller;
        var parent3: tool.Controller;
        var var131: Int;
        if (!heroController.manualLock && !heroController.parent.isLocked && (heroController.parent.exclusiveId == null || heroController.parent.exclusiveId == heroController.id) && !(Sys.time() < heroController.parent.suspendTimer)) {
            parent3 = heroController.parent;
            var131 = parent3.get_bindings().padA[28];
        } else {
            return false;
        }
        var padIsPressed3: Bool = parent3.padIsPressed(var131);
        if (!padIsPressed3 && !parent3.padIsPressed(parent3.get_bindings().padB[28]) && !parent3.padIsPressed(parent3.get_bindings().padC[28])) {
            var var155: Int = parent3.get_bindings().primary[28];
            var var165: Bool;
            if (parent3.mode & tool.Controller.ENABLE_KEY != 0 && var155 >= 0) {
                var165 = hxd.Key.isPressed(var155);
            } else {
                var165 = false;
            }
            var var179: Bool;
            if (!var165) {
                var var169: Int;
                var169 = parent3.get_bindings().secondary[28];
                if (parent3.mode & tool.Controller.ENABLE_KEY != 0 && var169 >= 0) {
                    var179 = hxd.Key.isPressed(var169);
                } else {
                    var179 = false;
                }
            } else {
                var179 = true;
            }
            var var183: Int;
            if (!var179) {
                var183 = parent3.get_bindings().third[28];
            } else {
                return true;
            }
            if (parent3.mode & tool.Controller.ENABLE_KEY != 0 && var183 >= 0) {
                return hxd.Key.isPressed(var183);
            }
            return false;
        }
        return true;
    }

    public function onOwnerDamaged(attack: tool.atk.AttackData): Void {
        var var19: Bool;
        if (this.hero._level != null) {
            var hero2: en.Hero = this.hero;
            var19 = hero2.life > 0 && !hero2.destroyed;
        } else {
            var19 = false;
        }
        if (var19 && (cast pr.Level.inlineL41(this.hero._level.entitiesByClass, 17969) : Array<en.Homunculus>).length > 0 && !this.hero.cd.fastCheck.exists(767557632) && (attack.source != null && Std.is(attack.source, en.Mob) || attack.dmgType == DamageType.Physical)) {
            (cast pr.Level.inlineL41(this.hero._level.entitiesByClass, 17969) : Array<en.Homunculus>)[0].comeBack();
        }
    }

    public function startCooldown(): Void {
        var cd2: tool.Cooldown = this.cd;
        cd2._setF(723517440, cast(this.skillInfos.props.duration2, Float) * this.cd.baseFps, false);
    }

    public override function getCLID(): Int {
        return tool.mainSkills.Homunculus.__clid;
    }
}
