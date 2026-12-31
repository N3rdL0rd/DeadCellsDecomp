// This file has been completely decompiled.
package tool.mainSkills;

import libs.data.GetText;
import libs.heaps.slib.AnimManager;

class Homunculus extends tool.Cooldown.HeroMainSkill {
    public function new(hero: en.Hero, game: pr.Game, skillInfos: Rows.HeroSkillsRow) {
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
        var flag: Bool;
        if (this.hero._level != null) {
            var hero: en.Hero = this.hero;
            flag = hero.life > 0 && !hero.destroyed;
        } else {
            flag = false;
        }
        if (!(flag && (cast this.hero._level.entitiesByClass.get(17969) : Array<Entity>).length > 0)) {
            if (this.hero.controlsLocked() && !this.hero.weaponsManager.tryToCancelCharge(false)) {
                return false;
            }
            if ((this.hero.curseCounter > 0 ? ({
                var genBit: Null<Int> = null;
                var lootBit: Null<Int> = null;
                var gameplayBit: Null<Int> = null;
                var metaBit: Null<Int> = 0;
                var visualBit: Null<Int> = null;
                var infosFlagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; } = this.hero._level.map.infos.flagsProps;
                !(genBit != null ? infosFlagsProps.genFlags & 1 << cast(genBit, Int) != 0 : (lootBit != null ? infosFlagsProps.lootFlags & 1 << cast(lootBit, Int) != 0 : (gameplayBit != null ? infosFlagsProps.gameplayFlags & 1 << cast(gameplayBit, Int) != 0 : (metaBit != null ? infosFlagsProps.metaFlags & 1 << cast(metaBit, Int) != 0 : visualBit == null || infosFlagsProps.visualFlags & 1 << cast(visualBit, Int) != 0)))) || this.hero._level.get_mobsLeftCount() / this.hero._level.get_totalMobCount() > 0.1;
            }) : false)) {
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
        } else {
            (cast this.hero._level.entitiesByClass.get(17969) : Array<en.Homunculus>)[0].comeBack();
        }
        return true;
    }

    public override function onStart(): Void {
        super.onStart();
        var play: AnimManager = this.hero.spr.get_anim().play("headPopStart", null, null);
        if (!play.destroyed && play.stack.length > 0) {
            play.stack[play.stack.length - 1].speed = 3.0;
        }
    }

    public override function onEnd(): Void {
        super.onEnd();
        var e: en.Homunculus;
        var e: en.Homunculus;
        for (e_it in (cast pr.Level.inlineL41(this.hero._level.entitiesByClass, 17969) : Array<en.Homunculus>)) {
            e = e_it;
            e.kill();
        }
        this.hero.heroSignals.throwHomunculusSignal.dispatch();
        this.hero.clearFocus();
        this.hero.onInvisibilityBreakingAction();
        var hero: en.Hero = this.hero;
        var user: User;
        if (hero._level == null) {
            user = null;
        } else {
            user = hero._level.game.user;
        }
        if (user.tutorial.complete("homunculus") && hero.tutoTip != null) {
            hero.tutoTip.hide();
        }
        e = new en.Homunculus(this.hero._level, this.hero.cx, this.hero.cy - 2, false, true, this);
        e.init();
        e.dash(this.hero.dir);
        this.hero._level.fx.dirtExplosion(this.hero.get_headX(), this.hero.get_headY(), 24.0, 6725166, 4026967);
        this.hero._level.fx.bloodHitFree(this.hero.get_headX(), this.hero.get_headY(), this.hero.dir);
        this.hero.heroHead.killAllParticles();
        this.hero._level.lAudio.playEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/hero/homunculus_release.wav", hxd.res.Sound); }) : hxd.res.Sound), null, null, null);
        this.hero.eyeShine = false;
    }

    public override function onReady(): Void {
        super.onReady();
        var flag: Bool;
        if (this.hero._level != null) {
            var hero: en.Hero = this.hero;
            flag = hero.life > 0 && !hero.destroyed;
        } else {
            flag = false;
        }
        if (!flag || (cast pr.Level.inlineL41(this.hero._level.entitiesByClass, 17969) : Array<en.Homunculus>).length <= 0) {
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
        var flag: Bool;
        if (this.hero._level != null) {
            var hero: en.Hero = this.hero;
            flag = hero.life > 0 && !hero.destroyed;
        } else {
            flag = false;
        }
        if (flag && (pr.Level.inlineL41(this.hero._level.entitiesByClass, 17969) : Array<en.Homunculus>).length > 0) {
            var homunc: en.Homunculus = (pr.Level.inlineL41(this.hero._level.entitiesByClass, 17969) : Array<en.Homunculus>)[0];
            var homuncController: tool.Controller.ControllerAccess = homunc.controller;
            var act: Int = 28;
            var parent2: tool.Controller;
            if (!homuncController.manualLock && !homuncController.parent.isLocked && (homuncController.parent.exclusiveId == null || homuncController.parent.exclusiveId == homuncController.id) && !(Sys.time() < homuncController.parent.suspendTimer)) {
                parent2 = homuncController.parent;
            } else {
                return false;
            }
            if (!parent2.padIsPressed(parent2.get_bindings().padA[act]) && !parent2.padIsPressed(parent2.get_bindings().padB[act]) && !parent2.padIsPressed(parent2.get_bindings().padC[act])) {
                var key: Int = parent2.get_bindings().primary[act];
                var isPressed: Bool;
                if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && key >= 0) {
                    isPressed = hxd.Key.isPressed(key);
                } else {
                    isPressed = false;
                }
                var isPressed2: Bool;
                if (!isPressed) {
                    key = parent2.get_bindings().secondary[act];
                    if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && key >= 0) {
                        isPressed2 = hxd.Key.isPressed(key);
                    } else {
                        isPressed2 = false;
                    }
                } else {
                    isPressed2 = true;
                }
                if (!isPressed2) {
                    key = parent2.get_bindings().third[act];
                    if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && key >= 0) {
                        return hxd.Key.isPressed(key);
                    }
                    return false;
                }
                return true;
            }
            return true;
        }
        var heroController: tool.Controller.ControllerAccess = this.hero.controller;
        var act2: Int = 28;
        var parent3: tool.Controller;
        if (!heroController.manualLock && !heroController.parent.isLocked && (heroController.parent.exclusiveId == null || heroController.parent.exclusiveId == heroController.id) && !(Sys.time() < heroController.parent.suspendTimer)) {
            parent3 = heroController.parent;
        } else {
            return false;
        }
        if (!parent3.padIsPressed(parent3.get_bindings().padA[act2]) && !parent3.padIsPressed(parent3.get_bindings().padB[act2]) && !parent3.padIsPressed(parent3.get_bindings().padC[act2])) {
            var key2: Int = parent3.get_bindings().primary[act2];
            var isPressed3: Bool;
            if (parent3.mode & tool.Controller.ENABLE_KEY != 0 && key2 >= 0) {
                isPressed3 = hxd.Key.isPressed(key2);
            } else {
                isPressed3 = false;
            }
            var isPressed4: Bool;
            if (!isPressed3) {
                key2 = parent3.get_bindings().secondary[act2];
                if (parent3.mode & tool.Controller.ENABLE_KEY != 0 && key2 >= 0) {
                    isPressed4 = hxd.Key.isPressed(key2);
                } else {
                    isPressed4 = false;
                }
            } else {
                isPressed4 = true;
            }
            if (!isPressed4) {
                key2 = parent3.get_bindings().third[act2];
                if (parent3.mode & tool.Controller.ENABLE_KEY != 0 && key2 >= 0) {
                    return hxd.Key.isPressed(key2);
                }
                return false;
            }
            return true;
        }
        return true;
    }

    public function onOwnerDamaged(attack: tool.atk.AttackData): Void {
        var flag: Bool;
        if (this.hero._level != null) {
            var hero: en.Hero = this.hero;
            flag = hero.life > 0 && !hero.destroyed;
        } else {
            flag = false;
        }
        if (flag && (cast pr.Level.inlineL41(this.hero._level.entitiesByClass, 17969) : Array<en.Homunculus>).length > 0 && !this.hero.cd.fastCheck.exists(767557632) && (attack.source != null && Std.is(attack.source, en.Mob) || attack.dmgType == DamageType.Physical)) {
            (cast pr.Level.inlineL41(this.hero._level.entitiesByClass, 17969) : Array<en.Homunculus>)[0].comeBack();
        }
    }

    public function startCooldown(): Void {
        var cd2: tool.Cooldown = this.cd;
        cd2._setF(723517440, cast(this.skillInfos.props.duration2, Float) * this.cd.baseFps, false);
    }
}
