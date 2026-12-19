// This file has been completely decompiled.
package tool.mainSkills;

import ui.HUD;
import libs.data.GetText;
import libs.misc.Color;
import UserStats;
class HealCaptainChicken extends tool.mainSkills.Heal {
    public static var __clid: Int = hxbit.Serializer.registerClass(tool.mainSkills.HealCaptainChicken);

    public var healCalls: Int;

    public function new(hero: en.Hero, game: pr.Game, skillInfos: { var cooldown: Float; var duration: Float; @:optional var flags: Null<Int>; @:optional var forbiddenItem: String; @:optional var props: { @:optional var affect: Null<Float>; @:optional var alpha: Null<Float>; @:optional var buff: Null<Float>; @:optional var buff2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var color3: Null<Int>; @:optional var count: Null<Int>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var pct: Null<Float>; @:optional var pct2: Null<Float>; @:optional var pct3: Null<Float>; @:optional var power: Null<Float>; @:optional var power2: Null<Float>; @:optional var power3: Null<Float>; @:optional var radius: Null<Float>; @:optional var radius2: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; }; @:optional var requiredItem: String; @:optional var skill: String; }) {
        super(hero, game, skillInfos);
        this.healCalls = 0;
    }

    public override function isEnabled(): Bool {
        return super.isEnabled() && en.tpet.CaptainChicken.getCurrent() != null;
    }

    public override function init(): Void {
        super.init();
        this.hold = true;
    }

    public override function passiveFixedUpdate(): Void {
        super.passiveFixedUpdate();
        if (this.hero.cd.fastCheck.exists(819986432)) {
            this.triggerHeal();
        }
    }

    public override function onStart(): Void {
        super.onStart();
        var healCalls2: Int = this.healCalls;
        this.healCalls = healCalls2 + 1;
        var u: String;
        if (healCalls2 >= 3) {
            var current: en.tpet.CaptainChicken = en.tpet.CaptainChicken.getCurrent();
            if (current == null) {
                u = null;
            } else {
                u = current.userNick;
            }
            var gameTwitch: tool.TwitchIrc = this.hero._level.game.twitch;
            var var33: String = GetText.inlineL113(Lang.t, "::user:: a été destitué du rôle de Poulet car il ne répondait pas.", { _user: "@" + u });
            var var35: String;
            if (gameTwitch.mainChannel == null) {
                var35 = "__main";
            } else {
                var35 = gameTwitch.mainChannel;
            }
            gameTwitch.sendMessage(var35, var33);
            this.hero._level.game.log.twitch(GetText.inlineL113(Lang.t, "Votre poulet ::user:: ne répond pas, un nouveau vote a été lancé.", { _user: "@" + u }), null, 16711680, Assets.getItem("Flask1"));
            this.hero._level.game.banCurrentChicken();
        } else {
            var current2: en.tpet.CaptainChicken = en.tpet.CaptainChicken.getCurrent();
            if (current2 == null) {
                u = null;
            } else {
                u = current2.userNick;
            }
            this.hero._level.game.log.text(GetText.inlineL113(Lang.t, "Soin demandé à ::user:: (tentative ::n::)", { _user: "@" + u, _n: this.healCalls }), 5820824, Assets.getItem("Flask1"), 0.66);
            if (this.hero._level.game.data.twitchNewVoteSystem) {
                this.hero._level.game.sendTwitchExtensionMessage("needHealing", haxe.format.JsonPrinter.print({ count: this.healCalls }, null, null));
            } else {
                var gameTwitch2: tool.TwitchIrc;
                gameTwitch2 = this.hero._level.game.twitch;
                var var97: String;
                var97 = GetText.inlineL113(Lang.t, "Poulet ::user::, j'ai besoin d'un soin : choisissez \"::cmdYes::\" ou \"::cmdNo::\".", { _user: "@" + u, _cmdYes: ["heal", "potion", "life"].join("\", \""), _cmdNo: "noheal" });
                var var99: String;
                if (gameTwitch2.mainChannel == null) {
                    var99 = "__main";
                } else {
                    var99 = gameTwitch2.mainChannel;
                }
                gameTwitch2.sendMessage(var99, var97);
            }
        }
    }

    public function triggerHeal(): Void {
        var heroCd: tool.Cooldown = this.hero.cd;
        heroCd._unsetK(819986432);
        this.hero._level.lAudio.playEvent((cast hxd.Res.get_loader().loadCache("sfx/hero/use_potion.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null);
        if (this.hero._level.game.user.br_hasInfection() && this.hero._level.game.data.heroInfection > 0.0 && (this.hero._level.game.data.cgData == null || !this.hero._level.game.data.cgData.potionHealInfectionDisabled)) {
            if (!this.cd._hasSetF(1245708288, 1.5 * this.cd.baseFps, false)) {
                this.hero.removeInfection(cast(this.skillInfos.props.count, Int), null, null);
            }
        }
        var pct: Null<Float>;
        if (this.hero.inventory.hasItem("P_Hot")) {
            pct = (cast Data.item.byId.get("P_Hot") : { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; }).props.prct2;
        } else {
            if (this.hero.inventory.hasItem("P_QuickHeal")) {
                pct = (cast Data.item.byId.get("P_QuickHeal") : { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; }).props.prct2;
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
            d = cast((cast Data.item.byId.get("P_Hot") : { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; }).props.duration, Float);
        } else {
            if (this.hero.inventory.hasItem("P_QuickHeal")) {
                d = cast((cast Data.item.byId.get("P_QuickHeal") : { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; }).props.duration2, Float);
            }
        }
        new pow.Heal(this.hero, v, d, null);
        super.set_healings(super.get_healings() - 1);
        this.healCalls = 0;
        HUD.ME.setHealings(super.get_healings(), super.get_maxHealings());
        this.hero._level.game.data.corruptedHealingKillCount = 0;
        var c: Null<Int> = this.skillInfos.props.color;
        var hero3: en.Hero = this.hero;
        var hero2: en.Hero = this.hero;
        FlashLight.create(this.hero._level, (hero3.cx + hero3.xr) * 24.0, (hero2.cy + hero2.yr) * 24.0 - hero2.hei * 0.5, cast(c, Int), 288.0, cast 2, 0.5, null);
        var hero4: en.Hero = this.hero;
        var var210: Int = cast(c, Int);
        var hue2: { var b: Int; var g: Int; var r: Int; } = Color.hue({ r: var210 >> 16 & 255, g: var210 >> 8 & 255, b: var210 & 255 }, 0.2);
        hero4.setHeadMode(tool.HeadMode.Fire(cast(c, Int), hue2.r << 16 | hue2.g << 8 | hue2.b), 0.75, null);
        this.hero._level.fx.multiFlashBangS(cast(c, Int), 0.15, 0.1, 0.6);
        this.hero._level.fx.flaskHeal(this.hero, cast(c, Int));
        var userUserStats: UserStats = this.hero._level.game.user.userStats;
        userUserStats.healUsed++;
        super.onEnd();
    }

    public override function prepare(): Bool {
        if (super.get_healings() <= 0) {
            if (!this.cd._hasSetF(1249902592, 0.65 * this.cd.baseFps, false)) {
                this.hero._level.fx.flaskDepleted(this.hero, 16711680);
            }
            return false;
        }
        if (!this.canUse()) {
            this.hero._level.fx.flaskDepleted(this.hero, 16711680);
            this.hero.popError(GetText.inlineL113(Lang.t, "Pas besoin de soin", null), null);
            return false;
        }
        if (this.hero._level.game.data.twitchChicken && !this.cd._hasSetF(1251999744, 5.0 * this.cd.baseFps, false)) {
            super.start();
            return true;
        }
        return false;
    }

    public override function canUse(): Bool {
        if (super.canUse()) {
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

    public override function getCLID(): Int {
        return tool.mainSkills.HealCaptainChicken.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        var healCalls2: Int = this.healCalls;
        if (healCalls2 >= 0 && healCalls2 < 128) {
            var out2: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
                (@:privateAccess out2.__expand(0));
            }
            var b2: hl.Bytes = (@:privateAccess out2.b);
            var pos2: Int = (@:privateAccess out2.pos);
            @:privateAccess out2.pos = pos2 + 1;
            b2[pos2] = healCalls2;
        } else {
            var out3: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out3.pos) == (@:privateAccess out3.size)) {
                (@:privateAccess out3.__expand(0));
            }
            var b3: hl.Bytes = (@:privateAccess out3.b);
            var pos3: Int = (@:privateAccess out3.pos);
            @:privateAccess out3.pos = pos3 + 1;
            b3[pos3] = 128;
            var out4: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out4.size) < (@:privateAccess out4.pos) + 4) {
                (@:privateAccess out4.__expand(0));
            }
            (@:privateAccess out4.b).setI32((@:privateAccess out4.pos), healCalls2);
            @:privateAccess out4.pos += 4;
        }
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("healCalls");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.isFinal = hxbit.Serializer.isClassFinal(tool.mainSkills.HealCaptainChicken.__clid);
        return schema;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
                var var8: Int = __ctx.input.get(__ctx.inPos++);
        if (var8 == 128) {
            var8 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.healCalls = var8;
    }
}
