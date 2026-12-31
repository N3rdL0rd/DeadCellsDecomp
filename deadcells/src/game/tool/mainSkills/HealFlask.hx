// This file has been completely decompiled.
package tool.mainSkills;

import ui.HUD;
import libs.data.GetText;
import libs.heaps.slib.AnimManager;
import libs.misc.Color;
import UserStats;

class HealFlask extends tool.mainSkills.Heal {
    public static var FLASK_GLOW_KEY: Int = 255;

    public function new(hero: en.Hero, game: pr.Game, skillInfos: Rows.HeroSkillsRow) {
        super(hero, game, skillInfos);
    }

    public override function init(): Void {
        super.init();
        this.duration /= super.getHealingSpeedMul();
        this.hold = true;
    }

    public override function isEnabled(): Bool {
        return super.isEnabled() && en.tpet.CaptainChicken.getCurrent() == null;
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
        this.setFlaskGlow();
        var aspd: Float = 0.8;
        var play2: AnimManager = this.hero.spr.get_anim().play("drink", null, null);
        var var9: Float = aspd * super.getHealingSpeedMul();
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = var9;
        }
        this.hero.setAffectS(16, this.duration);
    }

    public override function onEnd(): Void {
        this.hero.cd._unsetK(819986432);
        this.hero._level.lAudio.playEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/hero/use_potion.wav", hxd.res.Sound); }) : hxd.res.Sound), null, null, null);
        if (this.hero._level.game.user.br_hasInfection() && this.hero._level.game.data.heroInfection > 0.0 && (this.hero._level.game.data.cgData == null || !this.hero._level.game.data.cgData.potionHealInfectionDisabled)) {
            if (!this.cd._hasSetF(1245708288, 1.5 * this.cd.baseFps, false)) {
                this.hero.removeInfection(cast(this.skillInfos.props.count, Int), null, null);
            }
        }
        var pct: Null<Float>;
        if (this.hero.inventory.hasItem("P_Hot")) {
            pct = (cast Data.item.byId.get("P_Hot") : Rows.ItemRow2).props.prct2;
        } else {
            if (this.hero.inventory.hasItem("P_QuickHeal")) {
                pct = (cast Data.item.byId.get("P_QuickHeal") : Rows.ItemRow2).props.prct2;
            } else {
                pct = this.skillInfos.props.power;
            }
        }
        if (this.hero.inventory.hasItem("P_Health")) {
            pct = cast 0;
        }
        var v: Int = Std.int(cast(pct, Float) * this.hero.maxLife);
        var d: Float = 1.0;
        if (this.hero.inventory.hasItem("P_Hot")) {
            d = cast((cast Data.item.byId.get("P_Hot") : Rows.ItemRow2).props.duration, Float);
        } else {
            if (this.hero.inventory.hasItem("P_QuickHeal")) {
                d = cast((cast Data.item.byId.get("P_QuickHeal") : Rows.ItemRow2).props.duration2, Float);
            }
        }
        new pow.Heal(this.hero, v, d, null);
        if (this.hero.inventory.hasItem("P_CursedFlask")) {
            this.hero.curse(cast((cast Data.item.byId.get("P_CursedFlask") : Rows.ItemRow2).props.count, Int), null, true);
        } else {
            (cast this : tool.mainSkills.Heal).set_healings((cast this : tool.mainSkills.Heal).get_healings() - 1);
        }
        HUD.ME.setHealings(super.get_healings(), super.get_maxHealings());
        this.hero._level.game.data.corruptedHealingKillCount = 0;
        var c: Null<Int> = this.skillInfos.props.color;
        var hero3: en.Hero = this.hero;
        var hero2: en.Hero = this.hero;
        FlashLight.create(this.hero._level, (hero3.cx + hero3.xr) * 24.0, (hero2.cy + hero2.yr) * 24.0 - hero2.hei * 0.5, cast(c, Int), 288.0, cast 2, 0.5, null);
        var hero4: en.Hero = this.hero;
        var var218: Int = cast(c, Int);
        var hue2: { var b: Int; var g: Int; var r: Int; } = Color.hue({ r: var218 >> 16 & 255, g: var218 >> 8 & 255, b: var218 & 255 }, 0.2);
        hero4.setHeadMode(tool.HeadMode.Fire(cast(c, Int), hue2.r << 16 | hue2.g << 8 | hue2.b), 0.75, null);
        this.hero._level.fx.multiFlashBangS(cast(c, Int), 0.15, 0.1, 0.6);
        this.hero._level.fx.flaskHeal(this.hero, cast(c, Int));
        var userUserStats: UserStats = this.hero._level.game.user.userStats;
        userUserStats.healUsed++;
        var hero5: en.Hero = this.hero;
        var var257: User = (hero5._level == null ? null : hero5._level.game.user);
        if (var257.tutorial.complete("heal") && hero5.tutoTip != null) {
            hero5.tutoTip.hide();
        }
        this.hero.lockControlsS(0.8 / super.getHealingSpeedMul());
        super.onEnd();
    }

    public override function setFlaskGlow(): Void {
        var colorsData: Array<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = this.hero.getGlowColorsData();
        colorsData.push({ key: tool.mainSkills.HealFlask.FLASK_GLOW_KEY, inner: cast(this.skillInfos.props.color, Int) });
        this.hero.setGlowDatas(colorsData, null);
    }

    public override function onCancel(): Void {
        super.onCancel();
        var f: Int = (this.hero.spr.groupName == "drink" ? this.hero.spr.frame : 13);
        var hero3: en.Hero = this.hero;
        var hero2: en.Hero = this.hero;
        this.hero._level.fx.chargeCancel((hero3.cx + hero3.xr) * 24.0, (hero2.cy + hero2.yr) * 24.0 - hero2.hei * 0.5);
        this.hero.lockControlsS(0.5);
        var playCustomSequence2: AnimManager = this.hero.spr.get_anim().playCustomSequence("drink", f, 14, null);
        if (!playCustomSequence2.destroyed && playCustomSequence2.stack.length > 0) {
            playCustomSequence2.stack[playCustomSequence2.stack.length - 1].speed = 2.0;
        }
        playCustomSequence2.playCustomSequence("drink", 14, 0, true);
        if (!this.cd._hasSetF(1254096896, 3.0 * this.cd.baseFps, false)) {
            this.hero.popText(GetText.inlineL113(Lang.t, "Maintenir pour se soigner", null), 16757504);
        }
    }

    public override function prepare(): Bool {
        if (super.isActive()) {
            return false;
        }
        if (this.cd.fastCheck.exists(723517440)) {
            return false;
        }
        if (super.get_healings() <= 0) {
            if (!this.cd._hasSetF(1249902592, 0.65 * this.cd.baseFps, false)) {
                this.hero._level.fx.flaskDepleted(this.hero, 16711680);
            }
            return false;
        }
        if (!this.canUse()) {
            this.hero.lockControlsS(1.0);
            this.hero.cancelMainSkills(null);
            this.setFlaskGlow();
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

    public override function canUse(): Bool {
        if (super.canUse() && !this.hero.cd.fastCheck.exists(671088640) && !this.hero.inventory.hasItem("P_Health")) {
            var hero2: en.Hero = this.hero;
            if (hero2.life >= hero2.maxLife && !this.hero.inventory.hasItem("P_CorruptedHealing") && (!(0.0 < this.hero._level.game.data.heroInfection) || this.hero._level.game.data.cgData != null && this.hero._level.game.data.cgData.potionHealInfectionDisabled)) {
                return this.hero.inventory.hasEquipedTag("RefillOnFlaskUse");
            }
            return true;
        }
        return false;
    }

    public override function onFountainRefill(): Void {
        super.onFountainRefill();
        if (!this.isEnabled()) {
            return;
        }
        var var7: Bool;
        if (super.get_healings() < super.get_maxHealings()) {
            var hero2: en.Hero = this.hero;
            var7 = hero2.life < hero2.maxLife;
        } else {
            var7 = false;
        }
        if (var7) {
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
}
