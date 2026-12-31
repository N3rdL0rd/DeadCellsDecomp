// This file has been completely decompiled.
package tool.mainSkills;

import ui.HUD;
import libs.data.GetText;
import libs.heaps.slib.AnimManager;
import tool.Cooldown.Weapon;
import en.Active;

class CollectorFlask extends tool.mainSkills.Heal {
    public function new(hero: en.Hero, game: pr.Game, skillInfos: Rows.HeroSkillsRow) {
        super(hero, game, skillInfos);
    }

    public override function init(): Void {
        super.init();
        this.duration /= this.getHealingSpeedMul();
        this.hold = true;
    }

    public override function passiveFixedUpdate(): Void {
        super.passiveFixedUpdate();
        if (!this.hero._level.game.hasCinematic() && !this.hero.controlsLocked() && Main.ME.options.controlTuto && !this.hero._level.game.isScoring()) {
            if (super.get_healings() > 0 && 1.0 - this.hero.life / this.hero.maxLife >= cast(this.skillInfos.props.power, Float) && this.hero._level.game.user.tutorial.tryToStart("heal")) {
                this.hero.createTutoControlTip(7, GetText.inlineL113(Lang.t, "Se soigner", null));
            }
            if (this.hero._level.game.user.tutorial.current == "heal" && (super.get_healings() <= 0 || 1.0 - this.hero.life / this.hero.maxLife < cast(this.skillInfos.props.power, Float))) {
                this.hero.cancelTuto();
            }
        }
    }

    public override function onStart(): Void {
        super.onStart();
        this.hero.setGlowColor(cast(this.skillInfos.props.color, Int), null, null, null);
        var aspd: Float = 0.8;
        var play: AnimManager = this.hero.spr.get_anim().play("drink", null, null);
        var speed: Float = aspd * this.getHealingSpeedMul();
        if (!play.destroyed && play.stack.length > 0) {
            play.stack[play.stack.length - 1].speed = speed;
        }
        this.hero.setAffectS(16, this.duration);
    }

    public override function onEnd(): Void {
        var heroCd: tool.Cooldown = this.hero.cd;
        heroCd._unsetK(819986432);
        this.hero._level.lAudio.playEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/hero/use_potion.wav", hxd.res.Sound); }) : hxd.res.Sound), null, null, null);
        if (this.hero._level.game.user.br_hasInfection() && this.hero._level.game.data.heroInfection > 0.0 && (this.hero._level.game.data.cgData == null || !this.hero._level.game.data.cgData.potionHealInfectionDisabled)) {
            if (!this.cd._hasSetF(1245708288, 1.5 * this.cd.baseFps, false)) {
                this.hero.removeInfection(cast(this.skillInfos.props.count, Int), null, null);
            }
        }
        this.hero.lockControlsS(0.8 / this.getHealingSpeedMul());
        this.hero.setAffectS(44, 99999.0);
        this.hero.inventory.removeAll("SpecialFlask");
        new pow.Heal(this.hero, this.hero.maxLife - this.hero.life, cast 1, null);
        HUD.ME.setHealings(super.get_healings(), super.get_maxHealings());
        var c: Null<Int> = this.skillInfos.props.color2;
        var hero2: en.Hero = this.hero;
        var hero3: en.Hero = this.hero;
        FlashLight.create(this.hero._level, (hero2.cx + hero2.xr) * 24.0, (hero3.cy + hero3.yr) * 24.0 - hero3.hei * 0.5, cast(c, Int), 288.0, cast 2, 0.5, null);
        this.hero.setHeadMode(tool.HeadMode.Electric(cast(c, Int), cast(c, Int)), 99999.0, null);
        this.hero._level.fx.multiFlashBangS(cast(c, Int), 0.15, 0.1, 0.6);
        this.hero._level.fx.flaskHeal(this.hero, cast(c, Int));
        this.hero.lockControlsS(0.8 / this.getHealingSpeedMul());
        super.onEnd();
    }

    public override function onCancel(): Void {
        super.onCancel();
        var f: Int = (this.hero.spr.groupName == "drink" ? this.hero.spr.frame : 13);
        var hero3: en.Hero = this.hero;
        var hero2: en.Hero = this.hero;
        this.hero._level.fx.chargeCancel((hero3.cx + hero3.xr) * 24.0, (hero2.cy + hero2.yr) * 24.0 - hero2.hei * 0.5);
        this.hero.lockControlsS(0.5);
        var playCustomSequence: AnimManager = this.hero.spr.get_anim().playCustomSequence("drink", f, 14, null);
        if (!playCustomSequence.destroyed && playCustomSequence.stack.length > 0) {
            playCustomSequence.stack[playCustomSequence.stack.length - 1].speed = 2.0;
        }
        playCustomSequence.playCustomSequence("drink", 14, 0, true);
        if (!this.cd._hasSetF(1254096896, 3.0 * this.cd.baseFps, false)) {
            this.hero.popText(GetText.inlineL113(Lang.t, "Maintenir pour se soigner", null), 16757504);
        }
    }

    public override function prepare(): Bool {
        if (super.isActive()) {
            return false;
        }
        if (super.get_healings() <= 0) {
            if (!this.cd._hasSetF(1249902592, 0.65 * this.cd.baseFps, false)) {
                this.hero._level.fx.flaskDepleted(this.hero, 16711680);
            }
            return false;
        }
        if (!super.canUse()) {
            this.hero.lockControlsS(1.0);
            this.hero.cancelMainSkills(null);
            this.hero.setGlowColor(cast(this.skillInfos.props.color, Int), null, null, null);
            this.hero.spr.get_anim().playCustomSequence("drink", 0, 14, null).playCustomSequence("drink", 14, 0, true);
            this.hero._level.fx.flaskDepleted(this.hero, 16711680);
            this.hero.popError(GetText.inlineL113(Lang.t, "Pas besoin de soin", null), null);
            this.hero.heroSignals.healFailedSignal.dispatch();
            return false;
        }
        if (this.hero.cd.fastCheck.exists(719323136) && !this.hero.mainSkillsManager.tryInterruptBy(this)) {
            return false;
        }
        super.start();
        return true;
    }

    public override function onFountainRefill(): Void {
        super.onFountainRefill();
        var flag: Bool;
        if (super.get_healings() < super.get_maxHealings()) {
            var hero2: en.Hero = this.hero;
            flag = hero2.life < hero2.maxLife;
        } else {
            flag = false;
        }
        if (flag) {
            this.hero._level.game.log.text(GetText.inlineL113(Lang.t, "Fiole de soin remplie et PV restaurés", null), 16777215, null, null);
        } else {
            var hero3: en.Hero = this.hero;
            if (hero3.life < hero3.maxLife) {
                this.hero._level.game.log.text(GetText.inlineL113(Lang.t, "PV restaurés", null), 16777215, null, null);
            } else {
                if (super.get_healings() < super.get_maxHealings()) {
                    this.hero._level.game.log.text(GetText.inlineL113(Lang.t, "Fiole de soin remplie", null), 16777215, null, null);
                }
            }
        }
        this.hero._level.fx.flaskHeal(this.hero, 2337619);
    }

    public override function onPickItem(from: Entity, i: tool.InventItem): Void {
        super.onPickItem(from, i);
        var iKind: tool.InventItemKind = i.kind;
        var enumParam: String;
        switch (iKind) {
            case Weapon(enumParam45):
                enumParam = enumParam45;
            case Active(enumParam46):
                enumParam = enumParam46;
            case Talisman(enumParam47):
                enumParam = enumParam47;
            case BagItem(enumParam48):
                enumParam = enumParam48;
            case __D_Passive:
                enumParam = null;
            case Consumable(enumParam49):
                enumParam = enumParam49;
            case PreciousLoot(enumParam50):
                enumParam = enumParam50;
            case Meta(enumParam51):
                enumParam = enumParam51;
            case Perk(enumParam52):
                enumParam = enumParam52;
            case Skin(enumParam53):
                enumParam = enumParam53;
            case Head(enumParam54):
                enumParam = enumParam54;
            case Aspect(enumParam55):
                enumParam = enumParam55;
            case BossRushStatueUnlock(enumParam56):
                enumParam = enumParam56;
        }
        if (enumParam != null && enumParam == "SpecialFlask") {
            var maxHealings: Float = super.get_maxHealings();
            var maxHealings2: Float = (maxHealings > 1.0 ? maxHealings : 1.0);
            var trueMaxHealing: Int = Std.int((maxHealings2 > 0.0 ? maxHealings2 + 0.5 : (maxHealings2 < 0.0 ? maxHealings2 - 0.5 : 0.0)));
            super.set_healings(trueMaxHealing);
            HUD.ME.setHealings(super.get_healings(), trueMaxHealing);
            var audio = Audio.ME;
            var loader = hxd.Res.get_loader();
            audio.playUIEvent(loader.loadCache("sfx/inter/pick_flask.wav", hxd.res.Sound), null);
        }
    }

    public override function getHealingSpeedMul(): Float {
        return cast((cast Data.item.byId.get("SpecialFlask") : Rows.ItemRow2).props.prct, Float);
    }
}
