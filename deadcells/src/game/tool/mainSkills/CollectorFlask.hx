// This file has been completely decompiled.
package tool.mainSkills;

import ui.HUD;
import libs.data.GetText;
import libs.heaps.slib.AnimManager;
import tool.Cooldown.Weapon;
import en.Active;
class CollectorFlask extends tool.mainSkills.Heal {
    public static var __clid: Int = hxbit.Serializer.registerClass(tool.mainSkills.CollectorFlask);

    public function new(hero: en.Hero, game: pr.Game, skillInfos: { var cooldown: Float; var duration: Float; @:optional var flags: Null<Int>; @:optional var forbiddenItem: String; @:optional var props: { @:optional var affect: Null<Float>; @:optional var alpha: Null<Float>; @:optional var buff: Null<Float>; @:optional var buff2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var color3: Null<Int>; @:optional var count: Null<Int>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var pct: Null<Float>; @:optional var pct2: Null<Float>; @:optional var pct3: Null<Float>; @:optional var power: Null<Float>; @:optional var power2: Null<Float>; @:optional var power3: Null<Float>; @:optional var radius: Null<Float>; @:optional var radius2: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; }; @:optional var requiredItem: String; @:optional var skill: String; }) {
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
        var play2: AnimManager = this.hero.spr.get_anim().play("drink", null, null);
        var var13: Float = aspd * this.getHealingSpeedMul();
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = var13;
        }
        this.hero.setAffectS(16, this.duration);
    }

    public override function onEnd(): Void {
        var var28: Bool;
        var var80: Float;
        var get3: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var heroCd: tool.Cooldown = this.hero.cd;
        var get2: tool.Cooldown.CdInst = heroCd.fastCheck.get(819986432);
        if (get2 != null) {
            heroCd.cdList.remove(get2);
            get2.frames = 0.0;
            heroCd.fastCheck.remove(get2.k);
        }
        this.hero._level.lAudio.playEvent((cast hxd.Res.get_loader().loadCache("sfx/hero/use_potion.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null);
        if (this.hero._level.game.user.br_hasInfection() && this.hero._level.game.data.heroInfection > 0.0 && (this.hero._level.game.data.cgData == null || !this.hero._level.game.data.cgData.potionHealInfectionDisabled)) {
            var cd2: tool.Cooldown = this.cd;
            var var74: Float = 1.5 * this.cd.baseFps;
            if (cd2.fastCheck.exists(1245708288)) {
                var28 = true;
            } else {
                var80 = Math.ffloor(var74 * 1000.0) / 1000.0;
                get3 = cd2.fastCheck.get(1245708288);
                if (get3 == null || !(var80 < get3.frames) || !false) {
                    if (var80 <= 0.0 && get3 != null) {
                        if (get3 != null) {
                            cd2.cdList.remove(get3);
                            get3.frames = 0.0;
                            cd2.fastCheck.remove(get3.k);
                        }
                    } else {
                        if (get3 != null) {
                            get3.frames = var80;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(1245708288, var80);
                            cd2.fastCheck.set(1245708288, cdInst);
                            cd2.cdList.push(cdInst);
                        }
                    }
                }
                var28 = false;
            }
            if (!var28) {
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
        var f: Int;
        var var29: Bool;
        var cdInst: tool.Cooldown.CdInst;
        super.onCancel();
        if (this.hero.spr.groupName == "drink") {
            f = this.hero.spr.frame;
        } else {
            f = 13;
        }
        var hero3: en.Hero = this.hero;
        var hero2: en.Hero = this.hero;
        this.hero._level.fx.chargeCancel((hero3.cx + hero3.xr) * 24.0, (hero2.cy + hero2.yr) * 24.0 - hero2.hei * 0.5);
        this.hero.lockControlsS(0.5);
        var playCustomSequence2: AnimManager = this.hero.spr.get_anim().playCustomSequence("drink", f, 14, null);
        if (!playCustomSequence2.destroyed && playCustomSequence2.stack.length > 0) {
            playCustomSequence2.stack[playCustomSequence2.stack.length - 1].speed = 2.0;
        }
        playCustomSequence2.playCustomSequence("drink", 14, 0, true);
        var cd2: tool.Cooldown = this.cd;
        var var70: Float = 3.0 * this.cd.baseFps;
        if (cd2.fastCheck.exists(1254096896)) {
            var29 = true;
        } else {
            var var77: Float = Math.ffloor(var70 * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(1254096896);
            if (get2 == null || !(var77 < get2.frames) || !false) {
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
                        cdInst = new tool.Cooldown.CdInst(1254096896, var77);
                        cd2.fastCheck.set(1254096896, cdInst);
                        cd2.cdList.push(cdInst);
                    }
                }
            }
            var29 = false;
        }
        if (!var29) {
            this.hero.popText(GetText.inlineL113(Lang.t, "Maintenir pour se soigner", null), 16757504);
        }
    }

    public override function prepare(): Bool {
        var var11: Bool;
        var var41: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        if (super.isActive()) {
            return false;
        }
        if (super.get_healings() <= 0) {
            var cd2: tool.Cooldown = this.cd;
            var var36: Float = 0.65 * this.cd.baseFps;
            if (cd2.fastCheck.exists(1249902592)) {
                var11 = true;
            } else {
                var41 = Math.ffloor(var36 * 1000.0) / 1000.0;
                get2 = cd2.fastCheck.get(1249902592);
                if (get2 == null || !(var41 < get2.frames) || !false) {
                    if (var41 <= 0.0 && get2 != null) {
                        if (get2 != null) {
                            cd2.cdList.remove(get2);
                            get2.frames = 0.0;
                            cd2.fastCheck.remove(get2.k);
                        }
                    } else {
                        if (get2 != null) {
                            get2.frames = var41;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(1249902592, var41);
                            cd2.fastCheck.set(1249902592, cdInst);
                            cd2.cdList.push(cdInst);
                        }
                    }
                }
                var11 = false;
            }
            if (!var11) {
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
        var var5: Bool;
        super.onFountainRefill();
        if (super.get_healings() < super.get_maxHealings()) {
            var hero2: en.Hero = this.hero;
            var5 = hero2.life < hero2.maxLife;
        } else {
            var5 = false;
        }
        if (var5) {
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
        var var7: String;
        super.onPickItem(from, i);
        var iKind: tool.InventItemKind = i.kind;
        switch (iKind) {
            case Weapon(enumParam45):
                var7 = enumParam45;
            case Active(enumParam46):
                var7 = enumParam46;
            case Talisman(enumParam47):
                var7 = enumParam47;
            case BagItem(enumParam48):
                var7 = enumParam48;
            case __D_Passive:
                var7 = null;
            case Consumable(enumParam49):
                var7 = enumParam49;
            case PreciousLoot(enumParam50):
                var7 = enumParam50;
            case Meta(enumParam51):
                var7 = enumParam51;
            case Perk(enumParam52):
                var7 = enumParam52;
            case Skin(enumParam53):
                var7 = enumParam53;
            case Head(enumParam54):
                var7 = enumParam54;
            case Aspect(enumParam55):
                var7 = enumParam55;
            case BossRushStatueUnlock(enumParam56):
                var7 = enumParam56;
        }
        if (var7 != null && var7 == "SpecialFlask") {
            var maxHealings: Float = super.get_maxHealings();
            var var10: Float = (maxHealings > 1.0 ? maxHealings : 1.0);
            var trueMaxHealing: Int = Std.int((var10 > 0.0 ? var10 + 0.5 : (var10 < 0.0 ? var10 - 0.5 : 0.0)));
            super.set_healings(trueMaxHealing);
            HUD.ME.setHealings(super.get_healings(), trueMaxHealing);
            var audio = Audio.ME;
            var loader = hxd.Res.get_loader();
            audio.playUIEvent(loader.loadCache("sfx/inter/pick_flask.wav", hxd.res.Sound), null);
        }
    }

    public override function getHealingSpeedMul(): Float {
        return cast((cast Data.item.byId.get("SpecialFlask") : { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; }).props.prct, Float);
    }

    public override function getCLID(): Int {
        return tool.mainSkills.CollectorFlask.__clid;
    }
}
