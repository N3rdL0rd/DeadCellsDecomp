// This file has been completely decompiled.
package tool.hero.activeSkills;

import tool.skill.OldSkill;
import level.LevelMap;
import libs.data.GetText;
import pow.Shockwave;
import libs.misc.Bresenham;
import ui.LogManager;
import ui.hud.Skill;
import Power;
import tool.Cooldown.__ClosureCtx_22037;
import tool.Cooldown.Weapon;
import en.Active;
class BeheadedActiveSkillsManager extends tool.hero.HeroActiveSkillsManager {
    public static var __clid: Int = hxbit.Serializer.registerClass(tool.hero.activeSkills.BeheadedActiveSkillsManager);

    public var collectorSpinSpeedMul: Float;
    public var leechBuffSpeedMul: Float;
    public var wingsSpeedMul: Float;
    public var bubblePowers: Array<Power>;

    public function new(h: en.Hero) {
        this.bubblePowers = ([] : Array<Power>);
        super(h);
        var var17: Array<tool.hero.HeroActiveSkillsManager.HeroActiveSkill> = ([] : Array<tool.hero.HeroActiveSkillsManager.HeroActiveSkill>);
        var17[1] = cast null;
        this.activeSkills = var17;
        var id = 0;
        var count = this.activeSkills.length;
        while (id < count) {
            var slot = id++;
            this.activeSkills[slot] = new tool.hero.HeroActiveSkillsManager.HeroActiveSkill(slot);
        }
        var var28: Array<PassivePower> = ([] : Array<PassivePower>);
        var28[1] = cast null;
        this.passivePowers = var28;
    }

    public override function init(): Void {
        super.init();
        this.collectorSpinSpeedMul = cast((cast Data.item.byId.get("CollectorSpin") : { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; }).props.speed, Float);
        this.leechBuffSpeedMul = cast((cast Data.item.byId.get("LeechBuff") : { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; }).props.speed, Float);
        this.wingsSpeedMul = cast((cast Data.item.byId.get("Wings") : { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; }).props.speed, Float);
        for (as in this.activeSkills) {
            as.restoreTimers();
        }
    }

    public override function initSkills(): Void {
        this.activeSkills[0].key = 4;
        var loadCache2: hxd.res.Sound = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/active/active_error_l.wav", hxd.res.Sound); }) : hxd.res.Sound);
        this.activeSkills[0].uiSnd = loadCache2;
        this.activeSkills[1].key = 5;
        var loadCache3: hxd.res.Sound = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/active/active_error_r.wav", hxd.res.Sound); }) : hxd.res.Sound);
        this.activeSkills[1].uiSnd = loadCache3;
    }

    public override function fixedUpdate(): Void {
        var activeSkillsLength: Int = this.activeSkills.length;
        for (i in 0...activeSkillsLength) {
            var hudSkill: Skill;
            hudSkill = super.hudGetSkillPower(i);
            if (hudSkill == null) {
                continue;
            }
            var as: tool.hero.HeroActiveSkillsManager.HeroActiveSkill;
            as = this.activeSkills[i];
            if (this.hero.inventory.getActiveOn(i) != null) {
                var asSkill: OldSkill;
                asSkill = as.skill;
                var cooldownS: Float;
                cooldownS = asSkill.framesToSec(asSkill.coolDownF);
                var asSkill2: OldSkill;
                asSkill2 = as.skill;
                var var23: Float;
                var23 = asSkill2.coolDownF / asSkill2.coolDownMaxF;
                var cooldownRatio: Float;
                cooldownRatio = (var23 < 0.0 ? 0.0 : (var23 > 1.0 ? 1.0 : var23));
                if (cooldownS >= 0.0) {
                    if (as.get_usesLeft() == 0) {
                        hudSkill.setCooldown(cooldownS, cooldownRatio);
                    } else {
                        hudSkill.setCooldown(0.0, 0.0);
                    }
                } else {
                    hudSkill.setCooldown(0.0, 0.0);
                }
            } else {
                hudSkill.cancelCooldown();
            }
            hudSkill.updateAmmo();
        }
        super.fixedUpdate();
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        var activeSkillsLength: Int = this.activeSkills.length;
        for (i in 0...activeSkillsLength) {
            var item: tool.InventItem;
            item = this.hero.inventory.getActiveOn(i);
            var var14: Bool;
            if (item != null) {
                var itemKind: tool.InventItemKind;
                itemKind = item.kind;
                var var12: String;
                switch (itemKind) {
                    case Weapon(enumParam137):
                        var12 = enumParam137;
                    case Active(enumParam138):
                        var12 = enumParam138;
                    case Talisman(enumParam139):
                        var12 = enumParam139;
                    case BagItem(enumParam140):
                        var12 = enumParam140;
                    case __D_Passive:
                        var12 = null;
                    case Consumable(enumParam141):
                        var12 = enumParam141;
                    case PreciousLoot(enumParam142):
                        var12 = enumParam142;
                    case Meta(enumParam143):
                        var12 = enumParam143;
                    case Perk(enumParam144):
                        var12 = enumParam144;
                    case Skin(enumParam145):
                        var12 = enumParam145;
                    case Head(enumParam146):
                        var12 = enumParam146;
                    case Aspect(enumParam147):
                        var12 = enumParam147;
                    case BossRushStatueUnlock(enumParam148):
                        var12 = enumParam148;
                }
                var14 = var12 == "BackDash";
            } else {
                var14 = false;
            }
            if (var14) {
                var dashDir: Int;
                dashDir = (this.hero.cd.fastCheck.exists(-1975517184 | (item.permanentId & 2097151)) ? -1 : 1);
                var get2: tool.Cooldown.CdInst;
                get2 = this.hero.cd.fastCheck.get(251658240 | (item.permanentId & 2097151));
                var var22: Float;
                if (get2 == null) {
                    var22 = 0.0;
                } else {
                    var22 = get2.frames;
                }
                var timeLeft: Float;
                timeLeft = var22 / this.hero.cd.baseFps;
                var var100: Bool;
                if (timeLeft > 0.0) {
                    var heroCd: tool.Cooldown;
                    heroCd = this.hero.cd;
                    var var76: Int;
                    var76 = -1862270976 | (item.permanentId & 2097151);
                    var var80: Float;
                    var80 = 0.01 * this.hero.cd.baseFps;
                    var var27: Bool;
                    if (heroCd.fastCheck.exists(var76)) {
                        var27 = true;
                    } else {
                        heroCd._setF(var76, var80, false);
                        var27 = false;
                    }
                    var100 = !var27;
                } else {
                    var100 = false;
                }
                if (var100) {
                    var ratio: Float;
                    ratio = timeLeft / cast((cast Data.item.byId.get("BackDash") : { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; }).commonProps.autoTransformAfter, Float);
                    var colEarly: Int;
                    colEarly = 65792 * Math.round(255.0 * ratio);
                    var colLate: Int;
                    colLate = Math.round(255.0 * (1.0 - ratio));
                    var col: Int;
                    col = colEarly | colLate;
                    var hero3: en.Hero;
                    hero3 = this.hero;
                    var hero2: en.Hero;
                    hero2 = this.hero;
                    this.hero._level.fx.timeKeeperDash((hero3.cx + hero3.xr) * 24.0, (hero2.cy + hero2.yr) * 24.0 - hero2.hei * 0.5, 72.0, dashDir, 1.0, col);
                }
            }
        }
    }

    public function spawnGrenadeSkill(i: tool.InventItem, infos: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; }): Void {
        var g: en.Grenade;
        var infosId: String = infos.id;
        switch (infosId) {
            case "ClusterBomb":
                var clusterBomb: en.gr.ClusterBomb = new en.gr.ClusterBomb(this.hero, i);
                clusterBomb.init();
                g = clusterBomb;
            case "ExplosiveGrenade":
                var explosive: en.gr.Explosive = new en.gr.Explosive(this.hero, i);
                explosive.init();
                g = explosive;
            case "FastGrenade":
                var fastGrenade: en.gr.FastGrenade = new en.gr.FastGrenade(this.hero, i);
                fastGrenade.init();
                g = fastGrenade;
            case "FireBomb":
                var fireBomb: en.gr.FireBomb = new en.gr.FireBomb(this.hero, i);
                fireBomb.init();
                g = fireBomb;
            case "HolyWater":
                var holyWater: en.gr.HolyWater = new en.gr.HolyWater(this.hero, i);
                holyWater.init();
                g = holyWater;
            case "IceBomb":
                var ice: en.gr.Ice = new en.gr.Ice(this.hero, i);
                ice.init();
                g = ice;
            case "MagnetGrenade":
                var magnet: en.gr.Magnet = new en.gr.Magnet(this.hero, i);
                magnet.init();
                g = magnet;
            case "OilBomb":
                var oilBomb: en.gr.OilBomb = new en.gr.OilBomb(this.hero, i);
                oilBomb.init();
                g = oilBomb;
            case "Pokebomb":
                var pokebomb: en.gr.Pokebomb = new en.gr.Pokebomb(this.hero, i);
                pokebomb.init();
                g = pokebomb;
            case "RootBomb":
                var rootBomb: en.gr.RootBomb = new en.gr.RootBomb(this.hero, i);
                rootBomb.init();
                g = rootBomb;
            case "SideBomb":
                var sideBomb: en.gr.SideBomb = new en.gr.SideBomb(this.hero, i);
                sideBomb.init();
                g = sideBomb;
            case "StunningGrenade":
                var stunning: en.gr.Stunning = new en.gr.Stunning(this.hero, i);
                stunning.init();
                g = stunning;
            default:
                g = null;
        }
        if (g == null) {
            throw "Unknown grenade: " + Std.string(i);
        }
        var relevantTierFor: Int = this.hero.getRelevantTierFor(i);
        g.setBrutalityTier(relevantTierFor);
        g.setSurvivalTier(relevantTierFor);
        g.setTacticTier(relevantTierFor);
        if (g.throwOnCreate) {
            g.throwClassic(true);
            this.hero._level.lAudio.playEventOn((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/active/active_grenade_throw.wav", hxd.res.Sound); }) : hxd.res.Sound), g, null, null, null);
        }
        g.set_team(this.hero._team);
    }

    public function spawnSideKickSkill(i: tool.InventItem, infos: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; }): Void {
        if (infos.props.mob == null) {
            throw "There is no sideKickMob given for " + Std.string(i);
        }
        var e: en.Mob = en.Mob.createSideKick(this.hero, (infos.props : Data.Item_props).mob.id, this.hero.cx, this.hero.cy - 1, this.hero.getRelevantTierFor(i));
        if (e == null) {
            throw "Unknown sidekick: " + Std.string(i);
        }
    }

    public function spawnDeployedTrapSkill(id: Int, i: tool.InventItem, infos: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; }): Void {
        var decoyExplosion: Bool = false;
        var iKind: tool.InventItemKind = i.kind;
        var var12: String;
        switch (iKind) {
            case Weapon(enumParam249):
                var12 = enumParam249;
            case Active(enumParam250):
                var12 = enumParam250;
            case Talisman(enumParam251):
                var12 = enumParam251;
            case BagItem(enumParam252):
                var12 = enumParam252;
            case __D_Passive:
                var12 = null;
            case Consumable(enumParam253):
                var12 = enumParam253;
            case PreciousLoot(enumParam254):
                var12 = enumParam254;
            case Meta(enumParam255):
                var12 = enumParam255;
            case Perk(enumParam256):
                var12 = enumParam256;
            case Skin(enumParam257):
                var12 = enumParam257;
            case Head(enumParam258):
                var12 = enumParam258;
            case Aspect(enumParam259):
                var12 = enumParam259;
            case BossRushStatueUnlock(enumParam260):
                var12 = enumParam260;
        }
        var var13: String = "Decoy";
        if (var12 == "Decoy") {
            var decoyMobs: Array<en.mob.Decoy> = pr.Level.inlineL41(this.hero._level.entitiesByClass, 7928);
            if (decoyMobs.length > 0) {
                for (e in decoyMobs) {
                    e.kill();
                }
                decoyExplosion = true;
            }
        }
        if (decoyExplosion) {
            return;
        }
        var get7: tool.Cooldown.CdInst;
        for (otherGrenade in (cast pr.Level.inlineL41(this.hero._level.entitiesByClass, 27854) : Array<en.gr.GrenadeSkill>)) {
            var activeSkill: tool.hero.HeroActiveSkillsManager.HeroActiveSkill;
            activeSkill = this.activeSkills[id];
            var entityCount: Int;
            entityCount = activeSkill.countEntities();
            var maxUses: Int;
            maxUses = activeSkill.maxUses;
            var grenadeCount: Int;
            grenadeCount = 0;
            if (otherGrenade.item == i) {
                grenadeCount++;
                if (grenadeCount + entityCount >= maxUses) {
                    activeSkill.killEntities(entityCount);
                }
                if (grenadeCount >= maxUses) {
                    var heroCd: tool.Cooldown;
                    heroCd = this.hero.cd;
                    var var102: Float;
                    var102 = Math.ffloor(0.2 * this.hero.cd.baseFps * 1000.0) / 1000.0;
                    get7 = heroCd.fastCheck.get(482344960);
                    var var38: tool.Cooldown.CdInst;
                    if (get7 != null) {
                        if (var102 < get7.frames) {
                            if (!false) {
                                if (var102 <= 0.0) {
                                    if (get7 != null) {
                                        if (get7 != null) {
                                            heroCd.cdList.remove(get7);
                                            get7.frames = 0.0;
                                            heroCd.fastCheck.remove(get7.k);
                                        }
                                    } else {
                                        if (get7 != null) {
                                            get7.frames = var102;
                                        } else {
                                            var38 = new tool.Cooldown.CdInst(482344960, var102);
                                            heroCd.fastCheck.set(482344960, var38);
                                            heroCd.cdList.push(var38);
                                        }
                                    }
                                } else {
                                    if (get7 != null) {
                                        get7.frames = var102;
                                    } else {
                                        var38 = new tool.Cooldown.CdInst(482344960, var102);
                                        heroCd.fastCheck.set(482344960, var38);
                                        heroCd.cdList.push(var38);
                                    }
                                }
                            }
                        } else {
                            if (var102 <= 0.0) {
                                if (get7 != null) {
                                    if (get7 != null) {
                                        heroCd.cdList.remove(get7);
                                        get7.frames = 0.0;
                                        heroCd.fastCheck.remove(get7.k);
                                    }
                                } else {
                                    if (get7 != null) {
                                        get7.frames = var102;
                                    } else {
                                        var38 = new tool.Cooldown.CdInst(482344960, var102);
                                        heroCd.fastCheck.set(482344960, var38);
                                        heroCd.cdList.push(var38);
                                    }
                                }
                            } else {
                                if (get7 != null) {
                                    get7.frames = var102;
                                } else {
                                    var38 = new tool.Cooldown.CdInst(482344960, var102);
                                    heroCd.fastCheck.set(482344960, var38);
                                    heroCd.cdList.push(var38);
                                }
                            }
                        }
                    } else {
                        if (var102 <= 0.0) {
                            if (get7 != null) {
                                if (get7 != null) {
                                    heroCd.cdList.remove(get7);
                                    get7.frames = 0.0;
                                    heroCd.fastCheck.remove(get7.k);
                                }
                            } else {
                                if (get7 != null) {
                                    get7.frames = var102;
                                } else {
                                    var38 = new tool.Cooldown.CdInst(482344960, var102);
                                    heroCd.fastCheck.set(482344960, var38);
                                    heroCd.cdList.push(var38);
                                }
                            }
                        } else {
                            if (get7 != null) {
                                get7.frames = var102;
                            } else {
                                var38 = new tool.Cooldown.CdInst(482344960, var102);
                                heroCd.fastCheck.set(482344960, var38);
                                heroCd.cdList.push(var38);
                            }
                        }
                    }
                    return;
                }
            }
        }
        var g: en.gr.GrenadeSkill = new en.gr.GrenadeSkill(this.hero, i);
        g.init();
        var iKind2: tool.InventItemKind = i.kind;
        switch (iKind2) {
            case Weapon(enumParam261):
                var13 = enumParam261;
            case Active(enumParam262):
                var13 = enumParam262;
            case Talisman(enumParam263):
                var13 = enumParam263;
            case BagItem(enumParam264):
                var13 = enumParam264;
            case __D_Passive:
                var13 = null;
            case Consumable(enumParam265):
                var13 = enumParam265;
            case PreciousLoot(enumParam266):
                var13 = enumParam266;
            case Meta(enumParam267):
                var13 = enumParam267;
            case Perk(enumParam268):
                var13 = enumParam268;
            case Skin(enumParam269):
                var13 = enumParam269;
            case Head(enumParam270):
                var13 = enumParam270;
            case Aspect(enumParam271):
                var13 = enumParam271;
            case BossRushStatueUnlock(enumParam272):
                var13 = enumParam272;
        }
        if (var13 == "PortableDoor") {
            g.explodeSound = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/active/active_etheral_door_deploy.wav", hxd.res.Sound); }) : hxd.res.Sound);
            var var139: Float = this.hero.dx + this.hero.dir * 0.3;
            var hero3: en.Hero = this.hero;
            var var52: Bool;
            if (hero3._level != null) {
                var var44: LevelMap;
                if (hero3._level == null) {
                    var44 = null;
                } else {
                    var44 = hero3._level.map;
                }
                if (var44 != null) {
                    var var145: LevelMap;
                    if (hero3._level == null) {
                        var145 = null;
                    } else {
                        var145 = hero3._level.map;
                    }
                    var cx2: Int;
                    cx2 = hero3.cx;
                    var var150: Int;
                    var150 = hero3.cy + 1;
                    var var164: Bool;
                    if (cx2 >= 0 && cx2 < var145.wid && var150 >= 0 && var150 < var145.hei) {
                        var164 = var145.collisions[cx2 + var150 * var145.wid] & 1 != 0;
                    } else {
                        var164 = true;
                    }
                    var var176: LevelMap;
                    var var178: Int;
                    var var179: Int;
                    if (var164) {
                        var yr2: Float;
                        yr2 = hero3.yr;
                        var var45: LevelMap;
                        if (hero3._level == null) {
                            var45 = null;
                        } else {
                            var45 = hero3._level.map;
                        }
                        var groundYr2: Float;
                        groundYr2 = var45.getGroundYr(hero3.cx, hero3.cy, hero3.xr, hero3.yr);
                        if (yr2 >= groundYr2 && hero3.dy == 0.0) {
                            var52 = true;
                        } else {
                            if (!hero3.ignoreSlopes && Math.abs(hero3.dy) < 0.1) {
                                if (hero3._level == null) {
                                    var176 = null;
                                } else {
                                    var176 = hero3._level.map;
                                }
                                var178 = hero3.cx;
                                var179 = hero3.cy;
                                var52 = var178 >= 0 && var178 < var176.wid && var179 >= 0 && var179 < var176.hei && var176.collisions[var178 + var179 * var176.wid] & 512 != 0;
                            } else {
                                var52 = false;
                            }
                        }
                    } else {
                        if (!hero3.ignoreSlopes && Math.abs(hero3.dy) < 0.1) {
                            if (hero3._level == null) {
                                var176 = null;
                            } else {
                                var176 = hero3._level.map;
                            }
                            var178 = hero3.cx;
                            var179 = hero3.cy;
                            var52 = var178 >= 0 && var178 < var176.wid && var179 >= 0 && var179 < var176.hei && var176.collisions[var178 + var179 * var176.wid] & 512 != 0;
                        } else {
                            var52 = false;
                        }
                    }
                } else {
                    var52 = false;
                }
            } else {
                var52 = false;
            }
            g.throwFree(var139, (var52 ? -0.2 : -0.4));
        } else {
            g.throwClassic(false);
        }
        g.bounceY = 0.8;
        g.triggerOnWall = false;
        g.triggerOnGround = true;
        g.triggerOnTouchOpponent = infos.props.triggerOnHit == true;
        g.canTrigger = () -> {
        if (!g.destroyed && g.triggerOnTouchOpponent) {
            return true;
        }
        if (g.distToGroundCase() != 0.0) {
            var commonProps2: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; } = infos.commonProps;
            if (commonProps2.deployTimer == null) {
                return false;
            }
        }
        return !Entity.isObstructed(g._level, g.cx, g.cy, this.hero);
    };
        g.onGroundBounce = function() {
        var get3: { var allowStacking: Bool; @:optional var bonusItem: Array<{ var item: String; }>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<{ var affix: String; }>; @:optional var forbiddenItem: Array<{ var item: String; }>; @:optional var forbiddenTags: Array<DynElem>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<{ var tag: String; }>; var sortPriority: Int; @:optional var synergy: Array<{ var tag: String; var trigger: Bool; }>; };
        var get5: { var allowStacking: Bool; @:optional var bonusItem: Array<{ var item: String; }>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<{ var affix: String; }>; @:optional var forbiddenItem: Array<{ var item: String; }>; @:optional var forbiddenTags: Array<DynElem>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<{ var tag: String; }>; var sortPriority: Int; @:optional var synergy: Array<{ var tag: String; var trigger: Bool; }>; };
        var get4: { var active: Bool; @:optional var blueprints: Array<{ var item: String; var minDifficulty: Int; var rarity: String; }>; var canBeElite: Bool; @:optional var colorSwaps: Array<DynElem>; @:optional var dlc: String; @:optional var flesh1: Null<Int>; @:optional var flesh2: Null<Int>; var genTags: Int; @:optional var glowInnerColor: Null<Int>; @:optional var glowOuterColor: Null<Int>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var life: Dynamic; var maxPerPlatform: Int; var maxPerRoom: Int; @:optional var metaItems: Array<DynElem>; var minPfHeight: Int; var minPfSize: Int; @:optional var mobTags: Array<{ var tag: String; }>; @:optional var name: String; @:optional var newSkill: Array<{ var area: Array<{ var direction: String; var offsetCase: { var x: Float; var y: Float; }; var shape: String; var size: { var x: Float; var y: Float; }; var triggerParams: { var customId: String; var delay: Float; @:optional var noAttack: Null<Bool>; @:optional var noAutoHit: Null<Bool>; @:optional var noDamage: Null<Bool>; @:optional var noTrigger: Null<Bool>; }; }>; var autoInit: Bool; var breachResistance: Float; var charge: Float; var chargeAnim: { @:optional var duration: Null<Float>; var loop: Bool; var name: String; @:optional var speed: Null<Float>; }; var commonEffects: Array<{ var effects: { var bump: { var x: Float; var y: Float; }; var cautiousBump: { var x: Float; var y: Float; }; @:optional var stun: Null<Float>; }; var target: String; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; }>; var cooldown: Float; var execAnim: { @:optional var duration: Null<Float>; var loop: Bool; var name: String; @:optional var speed: Null<Float>; }; var fx: Array<{ var allocMode: String; var color: { @:optional var alpha: Null<Float>; @:optional var innerColor: Null<Int>; @:optional var outerColor: Null<Int>; }; var id: String; var playParams: { @:optional var loopDur: Null<Float>; @:optional var loopWhileTrigger: Null<Bool>; @:optional var speed: Null<Float>; }; var transform: { var offset: { var x: Float; var y: Float; }; var scale: { var x: Float; var y: Float; }; }; var trigger: String; var triggerParams: { var customId: String; var minMaxRatio: { var x: Float; var y: Float; }; var startFrame: Int; }; }>; var hitFrame: Int; var id: String; var lockAiAfter: Float; var power: Dynamic; var projectile: Array<{ var collision: { @:optional var ignoreWalls: Null<Bool>; var pierce: Int; }; var movement: { @:optional var ang: Null<Float>; var rangeCase: Float; var spawnOffsetPixel: { var x: Float; var y: Float; }; var speed: Float; }; var spawnRepeat: { var angOffset: Float; var count: Int; @:optional var tick: Null<Float>; }; var sprite: String; var tail: { @:optional var color: Null<Int>; @:optional var lineAlpha: Null<Float>; @:optional var lineThickness: Null<Float>; var type: String; }; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; var type: String; }>; var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; var mob: String; @:optional var move: Null<Float>; var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var sfx: Array<{ var file: String; var sfxParams: { var fadeInOutDur: { var x: Float; var y: Float; }; @:optional var holdWhileTrigger: Null<Bool>; @:optional var loopWhileHeld: Null<Bool>; @:optional var pitch: Null<Float>; @:optional var spatialized: Null<Bool>; @:optional var volume: Null<Float>; }; var sfxProps: { var alt: String; }; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; }>; var triggerFlags: Int; }>; @:optional var particles: Array<DynElem>; var pfCost: Float; @:optional var props: { @:optional var actionCost: Null<Float>; @:optional var armor: Null<Float>; @:optional var bloodGauge: Null<Float>; @:optional var bounceFrequence: Null<Float>; @:optional var bounceMagnitude: Null<Float>; @:optional var bumpResistance: Null<Float>; @:optional var cannotBeBackstabbed: Null<Bool>; @:optional var cannotBeHooked: Null<Bool>; @:optional var cannotBeNecromanced: Null<Bool>; @:optional var cannotBeShield: Null<Bool>; @:optional var cannotChangeDir: Null<Bool>; @:optional var cellLoot: Null<Int>; @:optional var cellRatioCount: Null<Float>; @:optional var chainSegmentCount: Null<Int>; @:optional var climbEndDist: Null<Int>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var combatMusic: String; @:optional var combatMusicIntro: String; @:optional var delay: Null<Float>; @:optional var directHitBumpForce: Null<Float>; @:optional var directHitStunChance: Null<Float>; @:optional var directHitStunDuration: Null<Float>; @:optional var disableEliteSidekicks: Null<Bool>; @:optional var dmgSoftCap: Dynamic; @:optional var doNotScaleLife: Null<Bool>; @:optional var dontSpatialiseSounds: Null<Bool>; @:optional var duration: Null<Float>; @:optional var evolveThreshold: Dynamic; @:optional var fallResistance: Null<Float>; @:optional var far: Null<Float>; @:optional var fixedCD: Null<Float>; @:optional var gemDropSize: Null<Int>; @:optional var hideInStatPanel: Null<Bool>; @:optional var highlightOnKill: Null<Bool>; @:optional var idleAnimSpeed: Null<Float>; @:optional var immortalityDuration: Null<Float>; @:optional var immortalityLifeMul: Null<Float>; @:optional var insensitiveSpike: Null<Bool>; @:optional var isTrashMob: Null<Bool>; @:optional var lockAiPhase: Null<Float>; @:optional var maxSpeed: Null<Float>; @:optional var minSpeed: Null<Float>; @:optional var moveCD: Null<Float>; @:optional var movePauseMul: Null<Float>; @:optional var moveSpeedMul: Null<Float>; @:optional var near: Null<Float>; @:optional var noCollideHero: Null<Bool>; @:optional var noContactAttack: Null<Bool>; @:optional var noHitDistort: Null<Bool>; @:optional var obstruateDoors: Null<Bool>; @:optional var pickUpScale: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Null<Float>; @:optional var reducedGravityFactor: Null<Float>; @:optional var runFactor: Null<Float>; @:optional var sfxMaxDistance: Null<Float>; @:optional var speed: Null<Float>; @:optional var stunDurationAfterFall: Null<Float>; @:optional var walkAnimSpeed: Null<Float>; @:optional var yStepOffset: Null<Float>; }; var score: Int; @:optional var skill: Array<{ var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; var execAnim: String; @:optional var execAnimSpd: Null<Float>; var fxId: String; var hitFrame: Int; var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; var power: Dynamic; var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; var mob: String; @:optional var move: Null<Float>; var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; var sfxCharge: String; var sfxHit: String; var sfxRelease: String; }>; @:optional var volteDelay: Null<Float>; @:optional var weight: Null<Float>; };
        var get6: { var allowStacking: Bool; @:optional var bonusItem: Array<{ var item: String; }>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<{ var affix: String; }>; @:optional var forbiddenItem: Array<{ var item: String; }>; @:optional var forbiddenTags: Array<DynElem>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<{ var tag: String; }>; var sortPriority: Int; @:optional var synergy: Array<{ var tag: String; var trigger: Bool; }>; };
        var propsPower: Dynamic;
        var var136: Float;
        var typeof2: Type.ValueType;
        var var46: String;
        var get7: Array<Float>;
        var var152: Float;
        var var158: Float;
        var var163: Float;
        var var175: Float;
        var var188: Float;
        var var206: Float;
        var var222: Float;
        var var230: Float;
        var var261: Int;
        var hero2: en.Hero;
        var var262: Int;
        var create2: en.mob.S_HeroChicken;
        if (g.canTrigger() && g.canTrigger() && !g.destroyed && !g.cd.fastCheck.exists(973078528)) {
            g.cd._setS(973078528, 99999.0, false);
            g.onTrigger();
            if (g.hasReceivedAffix("OilDeploy")) {
                get3 = Data.affix.byId.get("OilDeploy");
                Bresenham.iterateDisc(g.cx, g.cy, Std.int(cast(get3.props.radius, Float)), (inf, var2) -> {
        if (g.sightCheckCase(inf, var2, false, null)) {
            g._level.addAreaAffectS(inf, var2, cast(get3.props.aoeDuration, Float), 94, cast(get3.props.aoeDuration, Float), 0.0, null);
        }
        return;
        });
            }
            if (g.hasReceivedAffix("PoisonDeploy")) {
                get5 = Data.affix.byId.get("PoisonDeploy");
                Bresenham.iterateDisc(g.cx, g.cy, Std.int(cast(get5.props.radius, Float)), (inf, var2) -> {
        if (g.sightCheckCase(inf, var2, false, null)) {
            var iKind2: pr.Level = g._level;
            var var25: Float = 0.7 + Math.random() * 0.5;
            var var34: Float = (g.brutalityTier + g.survivalTier + g.tacticTier) / 3.0;
            iKind2.addAreaAffectS(inf, var2, var25 * cast(get5.props.aoeDuration, Float), 90, cast(get5.props.duration, Float), Const.scaleHeroValueToTier(get5.props.dps, Std.int(var34)) * g.dmgMul, null);
        }
        return;
        });
            }
            if (g.hasReceivedAffix("MiracleOfLife") && Math.random() < cast((cast Data.affix.byId.get("MiracleOfLife") : { var allowStacking: Bool; @:optional var bonusItem: Array<{ var item: String; }>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<{ var affix: String; }>; @:optional var forbiddenItem: Array<{ var item: String; }>; @:optional var forbiddenTags: Array<DynElem>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<{ var tag: String; }>; var sortPriority: Int; @:optional var synergy: Array<{ var tag: String; var trigger: Bool; }>; }).props.prct, Float)) {
                get4 = Data.mob.byId.get("S_HeroChicken");
                get6 = Data.affix.byId.get("MiracleOfLife");
                propsPower = get6.props.power;
                if (propsPower == null) {
                    var136 = 0.0;
                } else {
                    typeof2 = Type.typeof(propsPower);
                    switch (typeof2) {
                        case TInt, TFloat:
                            var136 = cast(propsPower, Float);
                        case TBool:
                            var136 = (cast(propsPower, Bool) == true ? 1.0 : 0.0);
                        case TClass(var34):
                            if (var34 != hl.types.ArrayBase) {
                                if (var34 != String) {
                                    var136 = 0.0;
                                } else {
                                    if (propsPower == null) {
                                        var46 = null;
                                    } else {
                                        var46 = Std.string(propsPower);
                                    }
                                    var136 = cast(Std.parseInt("0x" + var46.substr(1, 999)), Int);
                                }
                            } else {
                                get7 = propsPower;
                                if (get7.length == 1) {
                                    if (!false && !Cdb.NO_RANDOM) {
                                        var152 = get7[0];
                                        if (null == null) {
                                            var158 = 0.9 + Math.random() * 0.20000000000000007;
                                        } else {
                                            var163 = (null.seed * 16807.0) % 2147483647.0;
                                            null.seed = var163;
                                            var158 = 0.9 + ((Std.int(var163) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                        }
                                        var175 = var152 * var158;
                                        if (Type.typeof(get7[0]) == Type.ValueType.TInt) {
                                            var188 = Std.int((var175 > 0.0 ? var175 + 0.5 : (var175 < 0.0 ? var175 - 0.5 : 0.0)));
                                        } else {
                                            var188 = var175;
                                        }
                                        var136 = var188;
                                    } else {
                                        var136 = get7[0];
                                    }
                                } else {
                                    if (false) {
                                        var136 = (get7[0] + get7[1]) * 0.5;
                                    } else {
                                        if (null == null) {
                                            var206 = get7[0];
                                            var136 = var206 + Math.random() * (get7[1] - var206);
                                        } else {
                                            var222 = get7[0];
                                            var230 = (null.seed * 16807.0) % 2147483647.0;
                                            null.seed = var230;
                                            var136 = var222 + ((Std.int(var230) & 1073741823) : Int) % 10007 / 10007.0 * (get7[1] - var222);
                                        }
                                    }
                                }
                            }
                        default:
                            var136 = 0.0;
                    }
                }
                var261 = Std.int((var136 > 0.0 ? var136 + 0.5 : (var136 < 0.0 ? var136 - 0.5 : 0.0)));
                hero2 = pr.Game.ME.hero;
                var262 = 0;
                while (var262 < var261) {
                    var262++;
                    create2 = (cast en.Mob.create(get4.id, g._level, g.cx, g.cy, Std.int((g.brutalityTier + g.survivalTier + g.tacticTier) / 3.0)) : en.mob.S_HeroChicken);
                    hero2.addSideKick(create2);
                    create2.set_team(hero2._team);
                    create2.parent = hero2;
                    create2.dx = 0.2 * hero2.dir;
                    create2.bump((0.4 + Math.random() * 0.4) * (Std.random(2) * 2 - 1), -(0.5 + Math.random() * 0.30000000000000004), null);
                    create2.setDurationS(cast(get6.props.duration, Float) * (0.9 + Math.random() * 0.09999999999999998));
                }
            }
            if (g.explodeSound != null) {
                g._level.lAudio.playEventAt(g.explodeSound, (g.cx + g.xr) * 24.0, (g.cy + g.yr) * 24.0 - g.hei * 0.5, null, null, null);
            }
            g.destroy();
        }
    };
        g.onFixedUpdate = function() {
        var iKind: LevelMap;
        var var28: LevelMap;
        var gCx: Int;
        var var31: Int;
        var gYr: Float;
        var var12: LevelMap;
        var groundYr: Float;
        var var20: Bool;
        var var55: LevelMap;
        var var57: Int;
        var var58: Int;
        var gDx: Float = g.dx;
        if ((gDx < 0.0 ? -gDx : gDx) < 0.2) {
            g.dx = g.dir * 0.2;
        }
        if (g._level != null) {
            if (g._level == null) {
                iKind = null;
            } else {
                iKind = g._level.map;
            }
            if (iKind != null) {
                if (g._level == null) {
                    var28 = null;
                } else {
                    var28 = g._level.map;
                }
                gCx = g.cx;
                var31 = g.cy + 1;
                if (var28.hasColl(gCx, var31)) {
                    gYr = g.yr;
                    if (g._level == null) {
                        var12 = null;
                    } else {
                        var12 = g._level.map;
                    }
                    groundYr = var12.getGroundYr(g.cx, g.cy, g.xr, g.yr);
                    if (gYr >= groundYr && g.dy == 0.0) {
                        var20 = true;
                    } else {
                        if (!g.ignoreSlopes && Math.abs(g.dy) < 0.1) {
                            if (g._level == null) {
                                var55 = null;
                            } else {
                                var55 = g._level.map;
                            }
                            var57 = g.cx;
                            var58 = g.cy;
                            var20 = var57 >= 0 && var57 < var55.wid && var58 >= 0 && var58 < var55.hei && var55.collisions[var57 + var58 * var55.wid] & 512 != 0;
                        } else {
                            var20 = false;
                        }
                    }
                } else {
                    if (!g.ignoreSlopes && Math.abs(g.dy) < 0.1) {
                        if (g._level == null) {
                            var55 = null;
                        } else {
                            var55 = g._level.map;
                        }
                        var57 = g.cx;
                        var58 = g.cy;
                        var20 = var57 >= 0 && var57 < var55.wid && var58 >= 0 && var58 < var55.hei && var55.collisions[var57 + var58 * var55.wid] & 512 != 0;
                    } else {
                        var20 = false;
                    }
                }
            } else {
                var20 = false;
            }
        } else {
            var20 = false;
        }
        if (var20 && g.dy == 0.0) {
            g.dy = -0.1;
        }
    };
        g.onTrigger = () -> __anon_35977(__ClosureCtx_22037.Ctx(id, i, infos, g, this));
        if (infos.commonProps.deployTimer != null) {
            g.cd._setS(369098752, cast(infos.commonProps.deployTimer, Float), false);
        }
        this.hero._level.lAudio.playEventOn((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/active/active_grenade_throw.wav", hxd.res.Sound); }) : hxd.res.Sound), g, null, null, null);
    }

    public function spawnPowerSkill(id: Int, i: tool.InventItem, infos: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; }): Bool {
        var wasPet: Bool = false;
        if (i.hasTag("PetBuff")) {
            var isPetBuffed: Null<Bool> = en.Pet.tryToBuff(this.hero, i);
            var isPetMobBuffed: Null<Bool> = en.pet.PetMob.tryToBuff(this.hero, i);
            if (!cast(isPetBuffed, Bool) && !cast(isPetMobBuffed, Bool)) {
                if (isPetBuffed == null && isPetMobBuffed == null) {
                    this.hero.transformInventoryItem(i, null);
                } else {
                    super.resetCooldownForItem(i);
                }
            }
        } else {
            if (i.hasTag("Pet")) {
                wasPet = true;
                var infosId: String;
                infosId = infos.id;
                var e: en.Pet;
                var e2: en.pet.FlyingSword;
                var e3: en.pet.Owl;
                var tier: Int;
                var count: Int;
                var j: Int;
                var cat: en.mob.S_Cat;
                var fHardy: en.mob.S_ProtectorMushroom;
                var e5: en.pet.SpeedRunner;
                switch (infosId) {
                    case "Chicken":
                        e = en.Pet.find(this.hero, i);
                        if (e == null) {
                            var e1: en.pet.Chicken;
                            e1 = new en.pet.Chicken(this.hero._level, this.hero.cx + this.hero.dir, this.hero.cy, this.hero, i);
                            e1.init();
                            this.hero._level.fx.petSpawn(e1, 14504226);
                        } else {
                            e.buff(null);
                        }
                    case "FlyingSword":
                        e2 = new en.pet.FlyingSword(this.hero._level, this.hero.cx + this.hero.dir, this.hero.cy, this.hero, i);
                        e2.init();
                        this.hero._level.fx.petSpawn(e2, 15640081);
                    case "Owl":
                        e3 = new en.pet.Owl(this.hero._level, this.hero.cx + this.hero.dir, this.hero.cy, this.hero, i);
                        e3.init();
                        this.hero._level.fx.petSpawn(e3, 1175206);
                    case "SpawnAdultLilStaphy", "SpawnLilStaphy":
                        tier = this.hero.getRelevantTierFor(i);
                        count = 1;
                        if (i.hasAffix("Mitosis")) {
                            count = cast((cast Data.affix.byId.get("Mitosis") : { var allowStacking: Bool; @:optional var bonusItem: Array<{ var item: String; }>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<{ var affix: String; }>; @:optional var forbiddenItem: Array<{ var item: String; }>; @:optional var forbiddenTags: Array<DynElem>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<{ var tag: String; }>; var sortPriority: Int; @:optional var synergy: Array<{ var tag: String; var trigger: Bool; }>; }).props.count, Int);
                        }
                        j = 0;
                        while (j < count) {
                            j++;
                            var e4: en.mob.S_LilStaphy;
                            e4 = new en.mob.S_LilStaphy(this.hero._level, this.hero.cx, this.hero.cy, tier, tier, this.hero, i, count - 1);
                            e4.init();
                            this.hero._level.fx.petSpawn(e4, 15640081);
                        }
                    case "SpawnCat":
                        tier = this.hero.getRelevantTierFor(i);
                        cat = new en.mob.S_Cat(this.hero._level, this.hero.cx, this.hero.cy, tier, tier, this.hero, i);
                        cat.init();
                        this.hero._level.fx.petSpawn(cat, 15640081);
                    case "SpawnFriendlyHardy":
                        tier = this.hero.getRelevantTierFor(i);
                        fHardy = new en.mob.S_ProtectorMushroom(this.hero._level, this.hero.cx, this.hero.cy, tier, tier, this.hero, i);
                        fHardy.init();
                        this.hero._level.fx.petSpawn(fHardy, 14504226);
                        wasPet = false;
                    case "SpeedRunner":
                        e5 = new en.pet.SpeedRunner(this.hero._level, this.hero.cx + this.hero.dir, this.hero.cy, this.hero, i);
                        e5.init();
                        this.hero._level.fx.petSpawn(e5, 6895050);
                    default:
                        throw "No implementation for " + infos.id;
                }
            } else {
                var infosId2: String;
                infosId2 = infos.id;
                var var509: Int;
                var runningPowers: Array<pow.CollectorSpin>;
                var activeSkill: tool.hero.HeroActiveSkillsManager.HeroActiveSkill;
                var cdPerUseF: Null<Float>;
                var cdProgressF: Null<Float>;
                var gameLog: LogManager;
                var var571: String;
                var iKind: tool.InventItemKind;
                var var87: String;
                var e6: pow.PolloPower;
                var hero2: en.Hero;
                var heroController: tool.Controller.ControllerAccess;
                var var598: Int;
                var leftDeadZone2: Null<Float>;
                var var613: Float;
                switch (infosId2) {
                    case "BackBlink":
                        new pow.BackBlink(this.hero, i);
                    case "BackDash":
                        new pow.Dash(this.hero, i, true);
                    case "BatVolley":
                        new pow.BatVolley(this.hero, i);
                    case "BouncingStone":
                        new pow.BouncingStone(this.hero, i);
                    case "BubbleShieldPower":
                        new pow.BubbleShieldPower(this.hero, i);
                    case "BulletKiller":
                        new pow.BulletKiller(this.hero, i);
                    case "CollectorSpin":
                        var509 = 0;
                        runningPowers = cast this.hero._level.getRunningPowers(pow.CollectorSpin, this.hero, i, cast this.__atkRunningPowers);
                        while (true) {
                            if (var509 >= runningPowers.length) {
                                break;
                            }
                            var p: pow.CollectorSpin;
                            p = runningPowers[var509];
                            var509++;
                            if (p.item != i && !p.destroyed) {
                                p.destroyed = true;
                                if (!p.owner.destroyed && p.owner._level != null) {
                                    p.onEnd();
                                }
                            }
                        }
                        new pow.CollectorSpin(this.hero, i);
                    case "ComboMult":
                        new pow.ComboMult(this.hero, i);
                    case "DamageAura":
                        new pow.DamageAura(this.hero, i);
                    case "DamageBuff":
                        new pow.DamageBuff(this.hero, i);
                    case "Dash":
                        new pow.Dash(this.hero, i, false);
                    case "DiverseDeckCatalyst":
                        this.activatePassivePower("DiverseDeckCatalyst", id);
                    case "DiverseDeckElectro":
                        this.activatePassivePower("DiverseDeckElectro", id);
                    case "DiverseDeckJuggernaut":
                        this.activatePassivePower("DiverseDeckJuggernaut", id);
                    case "DiverseDeckWatcher":
                        this.activatePassivePower("DiverseDeckWatcher", id);
                    case "ExtraHeal":
                        new pow.ExtraHeal(this.hero, i);
                    case "FaceFlask":
                        new pow.FaceFlask(this.hero, i);
                    case "GardenerSickles":
                        new pow.GardenerSicklesPower(this.hero, i);
                    case "GiantWhistle":
                        new pow.GiantWhistle(this.hero, i);
                    case "Hook":
                        new pow.Hook(this.hero, i);
                    case "IceArmor":
                        new pow.IceArmor(this.hero, i);
                    case "Indulgence":
                        new pow.Indulgence(this.hero, i);
                    case "KnivesCircle":
                        new pow.KnivesCircle(this.hero, i);
                    case "LeechBuff":
                        this.activatePassivePower("LeechBuff", id);
                    case "LightningRod":
                        activeSkill = this.activeSkills[id];
                        cdPerUseF = null;
                        cdProgressF = null;
                        if (activeSkill.maxUses > 1) {
                            cdPerUseF = activeSkill.cdPerUseF;
                            cdProgressF = activeSkill.oldCdF;
                        }
                        new pow.LightningRod(this.hero, i, cdPerUseF, cdProgressF);
                    case "Map":
                        this.hero._level.lAudio.playEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/active/active_map_use.wav", hxd.res.Sound); }) : hxd.res.Sound), null, null, null);
                        this.hero._level.fx.dispShockWave(this.hero.get_headX(), this.hero.get_headY(), 240.0, null, null);
                        this.hero._level.game.hud.minimap.revealAll();
                        gameLog = this.hero._level.game.log;
                        var571 = GetText.inlineL113(Lang.t, "Les secrets des Architectes vous ont été révélés.", null);
                        iKind = i.kind;
                        switch (iKind) {
                            case Weapon(enumParam501):
                                var87 = enumParam501;
                            case Active(enumParam502):
                                var87 = enumParam502;
                            case Talisman(enumParam503):
                                var87 = enumParam503;
                            case BagItem(enumParam504):
                                var87 = enumParam504;
                            case __D_Passive:
                                var87 = null;
                            case Consumable(enumParam505):
                                var87 = enumParam505;
                            case PreciousLoot(enumParam506):
                                var87 = enumParam506;
                            case Meta(enumParam507):
                                var87 = enumParam507;
                            case Perk(enumParam508):
                                var87 = enumParam508;
                            case Skin(enumParam509):
                                var87 = enumParam509;
                            case Head(enumParam510):
                                var87 = enumParam510;
                            case Aspect(enumParam511):
                                var87 = enumParam511;
                            case BossRushStatueUnlock(enumParam512):
                                var87 = enumParam512;
                        }
                        gameLog.text(var571, null, Assets.getItem(var87), null);
                    case "Pokecharge":
                        new pow.Pokecharge(this.hero, i);
                    case "PolloPower":
                        e6 = new pow.PolloPower(this.hero._level, this.hero.cx, this.hero.cy);
                        e6.init();
                        e6.setInfos(i);
                    case "RichterCross":
                        new pow.RichterCross(this.hero, i);
                    case "SeismicStomp":
                        hero2 = this.hero;
                        heroController = this.hero.controller;
                        var598 = (Main.ME.options.invertPlayerMovements ? -1 : 1);
                        heroController.getMovementSticks(true);
                        leftDeadZone2 = heroController.leftDeadZone;
                        if (!heroController.manualLock && !heroController.parent.isLocked && (heroController.parent.exclusiveId == null || heroController.parent.exclusiveId == heroController.id) && !(Sys.time() < heroController.parent.suspendTimer)) {
                            var parent3: tool.Controller;
                            parent3 = heroController.parent;
                            var var615: Int;
                            var615 = parent3.get_bindings().primary[12];
                            var var624: Bool = (parent3.mode & tool.Controller.ENABLE_KEY != 0 && var615 >= 0 ? hxd.Key.isDown(var615) : false);
                            var var103: Bool;
                            if (!var624) {
                                var var628: Int;
                                var628 = parent3.get_bindings().secondary[12];
                                if (parent3.mode & tool.Controller.ENABLE_KEY != 0 && var628 >= 0) {
                                    var103 = hxd.Key.isDown(var628);
                                } else {
                                    var103 = false;
                                }
                            } else {
                                var103 = true;
                            }
                            var var104: Bool;
                            if (!var103) {
                                var var641: Int;
                                var641 = parent3.get_bindings().third[12];
                                if (parent3.mode & tool.Controller.ENABLE_KEY != 0 && var641 >= 0) {
                                    var104 = hxd.Key.isDown(var641);
                                } else {
                                    var104 = false;
                                }
                            } else {
                                var104 = true;
                            }
                            if (!(!var104 && !parent3.padIsDown(parent3.get_bindings().padA[12]) && !parent3.padIsDown(parent3.get_bindings().padB[12])) || parent3.padIsDown(parent3.get_bindings().padC[12])) {
                                var613 = -1.0 * var598;
                            } else {
                                var parent2: tool.Controller;
                                parent2 = heroController.parent;
                                var var680: Int;
                                var680 = parent2.get_bindings().primary[10];
                                var var690: Bool = (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var680 >= 0 ? hxd.Key.isDown(var680) : false);
                                var var105: Bool;
                                if (!var690) {
                                    var var694: Int;
                                    var694 = parent2.get_bindings().secondary[10];
                                    if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var694 >= 0) {
                                        var105 = hxd.Key.isDown(var694);
                                    } else {
                                        var105 = false;
                                    }
                                } else {
                                    var105 = true;
                                }
                                var var106: Bool;
                                if (!var105) {
                                    var var706: Int;
                                    var706 = parent2.get_bindings().third[10];
                                    if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var706 >= 0) {
                                        var106 = hxd.Key.isDown(var706);
                                    } else {
                                        var106 = false;
                                    }
                                } else {
                                    var106 = true;
                                }
                                if (!(!var106 && !parent2.padIsDown(parent2.get_bindings().padA[10]) && !parent2.padIsDown(parent2.get_bindings().padB[10])) || parent2.padIsDown(parent2.get_bindings().padC[10])) {
                                    var613 = 1.0 * var598;
                                } else {
                                    var613 = 0.0;
                                }
                            }
                        } else {
                            var613 = 0.0;
                        }
                        new pow.SeismicStomp(hero2, i, var613 < 0.0, false, 0, null, null, null, null);
                    case "Shockwave":
                        new Shockwave(this.hero, i);
                    case "SlowOrb":
                        new pow.SlowOrb(this.hero, i);
                    case "SmokeBomb":
                        new pow.SmokeBomb(this.hero, i);
                    case "Taunt":
                        new pow.Taunt(this.hero, i);
                    case "TimeDistorsion":
                        new pow.TimeDistorsion(this.hero, i);
                    case "Tornado":
                        super.interruptPowers(pow.Tornado);
                        new pow.Tornado(this.hero, i);
                    case "ToxicCloud":
                        new pow.ToxicCloud(this.hero, i);
                    case "Wings":
                        if (this.hero._level != null && this.hero._level.getRunningPowers(pow.Wings, this.hero, null, cast this.__atkRunningPowers).length > 0) {
                            super.interruptPowers(pow.Wings);
                        } else {
                            new pow.Wings(this.hero, i);
                        }
                    default:
                        throw "No implementation for " + infos.id;
                }
            }
        }
        return wasPet;
    }

    public override function useSkillItem(id: Int, i: tool.InventItem): Void {
        var var8: String;
        switch (i.kind) {
            case Weapon(enumParam53):
                var8 = enumParam53;
            case Active(enumParam54):
                var8 = enumParam54;
            case Talisman(enumParam55):
                var8 = enumParam55;
            case BagItem(enumParam56):
                var8 = enumParam56;
            case __D_Passive:
                var8 = null;
            case Consumable(enumParam57):
                var8 = enumParam57;
            case PreciousLoot(enumParam58):
                var8 = enumParam58;
            case Meta(enumParam59):
                var8 = enumParam59;
            case Perk(enumParam60):
                var8 = enumParam60;
            case Skin(enumParam61):
                var8 = enumParam61;
            case Head(enumParam62):
                var8 = enumParam62;
            case Aspect(enumParam63):
                var8 = enumParam63;
            case BossRushStatueUnlock(enumParam64):
                var8 = enumParam64;
        }
        var var9: String = "CollectorSpin";
        if (var8 != "CollectorSpin") {
            super.interruptPowers(pow.CollectorSpin);
        }
        if (i._itemData == null) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var iKind2: tool.InventItemKind = i.kind;
            switch (iKind2) {
                case Weapon(enumParam65):
                    var9 = enumParam65;
                case Active(enumParam66):
                    var9 = enumParam66;
                case Talisman(enumParam67):
                    var9 = enumParam67;
                case BagItem(enumParam68):
                    var9 = enumParam68;
                case __D_Passive:
                    var9 = null;
                case Consumable(enumParam69):
                    var9 = enumParam69;
                case PreciousLoot(enumParam70):
                    var9 = enumParam70;
                case Meta(enumParam71):
                    var9 = enumParam71;
                case Perk(enumParam72):
                    var9 = enumParam72;
                case Skin(enumParam73):
                    var9 = enumParam73;
                case Head(enumParam74):
                    var9 = enumParam74;
                case Aspect(enumParam75):
                    var9 = enumParam75;
                case BossRushStatueUnlock(enumParam76):
                    var9 = enumParam76;
            }
            i._itemData = dataItem.byId.get(var9);
        }
        var infos: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; } = i._itemData;
        var wasPet: Bool = false;
        var infosGroup: Int = infos.group;
        switch (infosGroup) {
            case 0:
                this.spawnDeployedTrapSkill(id, i, infos);
            case 1:
                this.spawnGrenadeSkill(i, infos);
            case 2:
                this.spawnSideKickSkill(i, infos);
            case 3:
                wasPet = this.spawnPowerSkill(id, i, infos);
            default:
                throw "Invalid item: " + Std.string(i);
        }
        if (wasPet || i.hasTag("ManualCooldown")) {
            super.resetCooldownForItem(i);
        }
    }

    public function activatePassivePower(k: String, id: Int): Void {
        var passivePower: PassivePower = this.passivePowers[id];
        var var18: Bool;
        if (passivePower != null) {
            var var11: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
            if (passivePower.item == null) {
                var11 = null;
            } else {
                var passivePowerItem: tool.InventItem;
                passivePowerItem = passivePower.item;
                if (passivePowerItem._itemData == null) {
                    var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
                    dataItem = Data.item;
                    var kind2: tool.InventItemKind;
                    kind2 = passivePowerItem.kind;
                    var var16: String;
                    switch (kind2) {
                        case Weapon(enumParam37):
                            var16 = enumParam37;
                        case Active(enumParam38):
                            var16 = enumParam38;
                        case Talisman(enumParam39):
                            var16 = enumParam39;
                        case BagItem(enumParam40):
                            var16 = enumParam40;
                        case __D_Passive:
                            var16 = null;
                        case Consumable(enumParam41):
                            var16 = enumParam41;
                        case PreciousLoot(enumParam42):
                            var16 = enumParam42;
                        case Meta(enumParam43):
                            var16 = enumParam43;
                        case Perk(enumParam44):
                            var16 = enumParam44;
                        case Skin(enumParam45):
                            var16 = enumParam45;
                        case Head(enumParam46):
                            var16 = enumParam46;
                        case Aspect(enumParam47):
                            var16 = enumParam47;
                        case BossRushStatueUnlock(enumParam48):
                            var16 = enumParam48;
                    }
                    passivePowerItem._itemData = dataItem.byId.get(var16);
                }
                var11 = passivePowerItem._itemData;
            }
            var18 = var11.id == k;
        } else {
            var18 = false;
        }
        if (var18) {
            passivePower.doActive();
        }
    }

    public override function canUseActiveSkill(id: Int): Bool {
        if (!super.canUseActiveSkill(id)) {
            return false;
        }
        var i: tool.InventItem = this.hero.inventory.getActiveOn(id);
        var iKind: tool.InventItemKind = i.kind;
        var var11: String;
        switch (iKind) {
            case Weapon(enumParam261):
                var11 = enumParam261;
            case Active(enumParam262):
                var11 = enumParam262;
            case Talisman(enumParam263):
                var11 = enumParam263;
            case BagItem(enumParam264):
                var11 = enumParam264;
            case __D_Passive:
                var11 = null;
            case Consumable(enumParam265):
                var11 = enumParam265;
            case PreciousLoot(enumParam266):
                var11 = enumParam266;
            case Meta(enumParam267):
                var11 = enumParam267;
            case Perk(enumParam268):
                var11 = enumParam268;
            case Skin(enumParam269):
                var11 = enumParam269;
            case Head(enumParam270):
                var11 = enumParam270;
            case Aspect(enumParam271):
                var11 = enumParam271;
            case BossRushStatueUnlock(enumParam272):
                var11 = enumParam272;
        }
        var var12: String = "CollectorSpin";
        if (var11 == "CollectorSpin" && this.hero._level != null && this.hero._level.getRunningPowers(pow.CollectorSpin, this.hero, i, cast this.__atkRunningPowers).length > 0) {
            var heroCells: Int = this.hero.cells;
            if (pow.CollectorSpin.getCellsNeeded() >= heroCells) {
                var hero3: en.Hero;
                hero3 = this.hero;
                var hero2: en.Hero;
                hero2 = this.hero;
                this.hero._level.fx.refusal((hero3.cx + hero3.xr) * 24.0, (hero2.cy + hero2.yr) * 24.0 - hero2.hei * 0.5, null);
                return false;
            }
        }
        var iKind2: tool.InventItemKind = i.kind;
        switch (iKind2) {
            case Weapon(enumParam273):
                var12 = enumParam273;
            case Active(enumParam274):
                var12 = enumParam274;
            case Talisman(enumParam275):
                var12 = enumParam275;
            case BagItem(enumParam276):
                var12 = enumParam276;
            case __D_Passive:
                var12 = null;
            case Consumable(enumParam277):
                var12 = enumParam277;
            case PreciousLoot(enumParam278):
                var12 = enumParam278;
            case Meta(enumParam279):
                var12 = enumParam279;
            case Perk(enumParam280):
                var12 = enumParam280;
            case Skin(enumParam281):
                var12 = enumParam281;
            case Head(enumParam282):
                var12 = enumParam282;
            case Aspect(enumParam283):
                var12 = enumParam283;
            case BossRushStatueUnlock(enumParam284):
                var12 = enumParam284;
        }
        var var26: String = "ExtraHeal";
        if (var12 == "ExtraHeal" && this.hero._level != null && this.hero._level.getRunningPowers(pow.ExtraHeal, this.hero, i, cast this.__atkRunningPowers).length > 0) {
            var hero4: en.Hero = this.hero;
            var hero5: en.Hero = this.hero;
            this.hero._level.fx.refusal((hero4.cx + hero4.xr) * 24.0, (hero5.cy + hero5.yr) * 24.0 - hero5.hei * 0.5, null);
            return false;
        }
        var iKind3: tool.InventItemKind = i.kind;
        switch (iKind3) {
            case Weapon(enumParam285):
                var26 = enumParam285;
            case Active(enumParam286):
                var26 = enumParam286;
            case Talisman(enumParam287):
                var26 = enumParam287;
            case BagItem(enumParam288):
                var26 = enumParam288;
            case __D_Passive:
                var26 = null;
            case Consumable(enumParam289):
                var26 = enumParam289;
            case PreciousLoot(enumParam290):
                var26 = enumParam290;
            case Meta(enumParam291):
                var26 = enumParam291;
            case Perk(enumParam292):
                var26 = enumParam292;
            case Skin(enumParam293):
                var26 = enumParam293;
            case Head(enumParam294):
                var26 = enumParam294;
            case Aspect(enumParam295):
                var26 = enumParam295;
            case BossRushStatueUnlock(enumParam296):
                var26 = enumParam296;
        }
        var var29: String = "LeechBuff";
        if (var26 == "LeechBuff" && this.hero.life == 1) {
            var hero6: en.Hero = this.hero;
            var hero7: en.Hero = this.hero;
            this.hero._level.fx.refusal((hero6.cx + hero6.xr) * 24.0, (hero7.cy + hero7.yr) * 24.0 - hero7.hei * 0.5, null);
            return false;
        }
        var iKind4: tool.InventItemKind = i.kind;
        switch (iKind4) {
            case Weapon(enumParam297):
                var29 = enumParam297;
            case Active(enumParam298):
                var29 = enumParam298;
            case Talisman(enumParam299):
                var29 = enumParam299;
            case BagItem(enumParam300):
                var29 = enumParam300;
            case __D_Passive:
                var29 = null;
            case Consumable(enumParam301):
                var29 = enumParam301;
            case PreciousLoot(enumParam302):
                var29 = enumParam302;
            case Meta(enumParam303):
                var29 = enumParam303;
            case Perk(enumParam304):
                var29 = enumParam304;
            case Skin(enumParam305):
                var29 = enumParam305;
            case Head(enumParam306):
                var29 = enumParam306;
            case Aspect(enumParam307):
                var29 = enumParam307;
            case BossRushStatueUnlock(enumParam308):
                var29 = enumParam308;
        }
        var var31: String = "GardenerSickles";
        if (var29 == "GardenerSickles" && this.hero._level != null && this.hero._level.getRunningPowers(pow.GardenerSicklesPower, this.hero, i, cast this.__atkRunningPowers).length > 0) {
            var hero8: en.Hero = this.hero;
            var hero9: en.Hero = this.hero;
            this.hero._level.fx.refusal((hero8.cx + hero8.xr) * 24.0, (hero9.cy + hero9.yr) * 24.0 - hero9.hei * 0.5, null);
            return false;
        }
        var iKind5: tool.InventItemKind = i.kind;
        switch (iKind5) {
            case Weapon(enumParam309):
                var31 = enumParam309;
            case Active(enumParam310):
                var31 = enumParam310;
            case Talisman(enumParam311):
                var31 = enumParam311;
            case BagItem(enumParam312):
                var31 = enumParam312;
            case __D_Passive:
                var31 = null;
            case Consumable(enumParam313):
                var31 = enumParam313;
            case PreciousLoot(enumParam314):
                var31 = enumParam314;
            case Meta(enumParam315):
                var31 = enumParam315;
            case Perk(enumParam316):
                var31 = enumParam316;
            case Skin(enumParam317):
                var31 = enumParam317;
            case Head(enumParam318):
                var31 = enumParam318;
            case Aspect(enumParam319):
                var31 = enumParam319;
            case BossRushStatueUnlock(enumParam320):
                var31 = enumParam320;
        }
        var var34: String = "DamageAura";
        if (var31 == "DamageAura" && this.hero._level != null && this.hero._level.getRunningPowers(pow.DamageAura, this.hero, i, cast this.__atkRunningPowers).length > 0) {
            var hero10: en.Hero = this.hero;
            var hero11: en.Hero = this.hero;
            this.hero._level.fx.refusal((hero10.cx + hero10.xr) * 24.0, (hero11.cy + hero11.yr) * 24.0 - hero11.hei * 0.5, null);
            return false;
        }
        var iKind6: tool.InventItemKind = i.kind;
        switch (iKind6) {
            case Weapon(enumParam321):
                var34 = enumParam321;
            case Active(enumParam322):
                var34 = enumParam322;
            case Talisman(enumParam323):
                var34 = enumParam323;
            case BagItem(enumParam324):
                var34 = enumParam324;
            case __D_Passive:
                var34 = null;
            case Consumable(enumParam325):
                var34 = enumParam325;
            case PreciousLoot(enumParam326):
                var34 = enumParam326;
            case Meta(enumParam327):
                var34 = enumParam327;
            case Perk(enumParam328):
                var34 = enumParam328;
            case Skin(enumParam329):
                var34 = enumParam329;
            case Head(enumParam330):
                var34 = enumParam330;
            case Aspect(enumParam331):
                var34 = enumParam331;
            case BossRushStatueUnlock(enumParam332):
                var34 = enumParam332;
        }
        if (var34 == "BouncingStone" && this.hero._level != null && this.hero._level.getRunningPowers(pow.BouncingStone, this.hero, i, cast this.__atkRunningPowers).length > 0) {
            super.hudGetSkillPower(id).highlight(16711680, 0.3);
            return false;
        }
        return true;
    }

    public override function hasAnySpeedBuff(): Bool {
        if (!super.hasAnySpeedBuff()) {
            return this.hero.affects[78].length > 0;
        }
        return true;
    }

    public override function speedBuffTimeLeftS(): Float {
        var speedBuffTimeLeftS2: Float = super.speedBuffTimeLeftS();
        var highestAffectDurationS: Float = this.hero.getHighestAffectDurationS(78);
        return (highestAffectDurationS < speedBuffTimeLeftS2 ? speedBuffTimeLeftS2 : highestAffectDurationS);
    }

    public override function getRunSpeedMul(): Float {
        var runSpeedMul: Float = super.getRunSpeedMul();
        var var2: Float = (this.hero.affects[62].length > 0 ? this.collectorSpinSpeedMul : 0.0);
        var var15: Float = runSpeedMul + var2;
        var var25: Float = (this.hero.affects[78].length > 0 ? this.leechBuffSpeedMul : 0.0);
        var var26: Float = var15 + var25;
        var var35: Float = (this.hero._level != null && this.hero._level.getRunningPowers(pow.Wings, this.hero, null, cast this.__atkRunningPowers).length > 0 ? this.wingsSpeedMul : 0.0);
        return var26 + var35;
    }

    public override function getDodgeSpeedMul(): Float {
        var dodgeSpeedMul: Float = super.getDodgeSpeedMul();
        var var2: Float = (this.hero.affects[78].length > 0 ? this.leechBuffSpeedMul : 0.0);
        var var15: Float = dodgeSpeedMul + var2;
        var var24: Float = (this.hero._level != null && this.hero._level.getRunningPowers(pow.Wings, this.hero, null, cast this.__atkRunningPowers).length > 0 ? this.wingsSpeedMul : 0.0);
        return var15 + var24;
    }

    public override function getClimbSpeedMul(): Float {
        var climbSpeedMul: Float = super.getClimbSpeedMul();
        var var2: Float = (this.hero.affects[78].length > 0 ? this.leechBuffSpeedMul : 0.0);
        var var15: Float = climbSpeedMul + var2;
        var var24: Float = (this.hero._level != null && this.hero._level.getRunningPowers(pow.Wings, this.hero, null, cast this.__atkRunningPowers).length > 0 ? this.wingsSpeedMul : 0.0);
        return var15 + var24;
    }

    public override function onTryApplyAttackResult(a: tool.atk.AttackData): Bool {
        this.hero._level.getRunningPowers(pow.BubbleShieldPower, this.hero, null, cast this.bubblePowers);
        if (this.bubblePowers.length > 0) {
            for (p in this.bubblePowers) {
                (cast p : pow.BubbleShieldPower).applyOwnerAttackResult(a);
            }
            this.hero.setAffectS(29, 0.05);
            return false;
        }
        if (this.applyAttackResultOnIceArmor(a)) {
            return false;
        }
        return super.onTryApplyAttackResult(a);
    }

    public function applyAttackResultOnIceArmor(a: tool.atk.AttackData): Bool {
        if (this.hero.affects[124].length <= 0 || a.hitResult == HitResult.Block) {
            return false;
        }
        var iceArmorPowers: Array<pow.IceArmor> = cast this.hero._level.getRunningPowers(pow.IceArmor, this.hero, null, ([] : Array<Power>));
        if (iceArmorPowers.length == 0) {
            this.hero.removeAllAffects(124);
        } else {
            var oldestPower: pow.IceArmor = iceArmorPowers[0];
            for (p in iceArmorPowers) {
                if (p.aff.t < oldestPower.aff.t) {
                    oldestPower = p;
                }
            }
            if (!oldestPower.destroyed) {
                oldestPower.destroyed = true;
                if (!oldestPower.owner.destroyed && oldestPower.owner._level != null) {
                    oldestPower.onEnd();
                }
            }
            var s: OldSkill = super.getOldSkill(oldestPower.item);
            if (s != null) {
                var oldestPowerItem: tool.InventItem;
                oldestPowerItem = oldestPower.item;
                if (oldestPowerItem._itemData == null) {
                    var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
                    dataItem = Data.item;
                    var kind2: tool.InventItemKind;
                    kind2 = oldestPowerItem.kind;
                    var var30: String;
                    switch (kind2) {
                        case Weapon(enumParam133):
                            var30 = enumParam133;
                        case Active(enumParam134):
                            var30 = enumParam134;
                        case Talisman(enumParam135):
                            var30 = enumParam135;
                        case BagItem(enumParam136):
                            var30 = enumParam136;
                        case __D_Passive:
                            var30 = null;
                        case Consumable(enumParam137):
                            var30 = enumParam137;
                        case PreciousLoot(enumParam138):
                            var30 = enumParam138;
                        case Meta(enumParam139):
                            var30 = enumParam139;
                        case Perk(enumParam140):
                            var30 = enumParam140;
                        case Skin(enumParam141):
                            var30 = enumParam141;
                        case Head(enumParam142):
                            var30 = enumParam142;
                        case Aspect(enumParam143):
                            var30 = enumParam143;
                        case BossRushStatueUnlock(enumParam144):
                            var30 = enumParam144;
                    }
                    oldestPowerItem._itemData = dataItem.byId.get(var30);
                }
                var secToFrames2: Float;
                secToFrames2 = s.secToFrames(cast(oldestPowerItem._itemData.props.lock, Float));
                s.coolDownF = secToFrames2;
                s.onSetCooldown(secToFrames2);
            }
        }
        if (a.source != null && (Std.is(a.source, en.ltrap.Spikes) || Std.is(a.source, en.ltrap.AutoRetractableSpikes) || Std.is(a.source, en.ltrap.RetractableSpikes) || Std.is(a.source, en.ltrap.TriggeredSpikes))) {
            var heroCd: tool.Cooldown = this.hero.cd;
            heroCd._setF(1826619392, (cast 2) * this.hero.cd.baseFps, false);
            this.hero.bumpAwayFrom(a.source, 1.5, null);
        }
        return true;
    }

    public override function onOwnerCooldownEnd(k: String, subIndex: Int): Void {
        super.onOwnerCooldownEnd(k, subIndex);
        if (k == "LeechBuffEnd") {
            var hero2: en.Hero = this.hero;
            hero2.customStatuses.remove("affectLeech");
            hero2.refreshIcons();
        }
    }

    public override function getCLID(): Int {
        return tool.hero.activeSkills.BeheadedActiveSkillsManager.__clid;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.bubblePowers = ([] : Array<Power>);
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
    }

    public static function __anon_35977(id: __ClosureCtx_22037): Void {
        var hero2: en.Hero = (switch (id) { case __ClosureCtx_22037.Ctx(_, _, _, _, __param): __param; }).hero;
        var var15: String;
        var var14: String;
        if (hero2.life > 0 && !hero2.destroyed) {
            var kind2: tool.InventItemKind = (switch (id) { case __ClosureCtx_22037.Ctx(_, __param, _, _, _): __param; }).kind;
            switch (kind2) {
                case Weapon(var13):
                    var15 = var13;
                    var14 = var13;
                case Active(var50):
                    var15 = var50;
                    var14 = var50;
                case Talisman(var51):
                    var15 = var51;
                    var14 = var51;
                case BagItem(var52):
                    var15 = var52;
                    var14 = var52;
                case __D_Passive:
                    var14 = null;
                case Consumable(var54):
                    var15 = var54;
                    var14 = var54;
                case PreciousLoot(var55):
                    var15 = var55;
                    var14 = var55;
                case Meta(var56):
                    var15 = var56;
                    var14 = var56;
                case Perk(var57):
                    var15 = var57;
                    var14 = var57;
                case Skin(var58):
                    var15 = var58;
                    var14 = var58;
                case Head(var59):
                    var15 = var59;
                    var14 = var59;
                case Aspect(var60):
                    var15 = var60;
                    var14 = var60;
                case BossRushStatueUnlock(var61):
                    var15 = var61;
                    var14 = var61;
            }
        } else {
            (switch (id) { case __ClosureCtx_22037.Ctx(_, _, _, __param, _): __param; }).destroy();
            return;
        }
        var e: en.Active;
        if (var14 == null) {
            e = en.Active.create((switch (id) { case __ClosureCtx_22037.Ctx(_, _, _, _, __param): __param; }).hero, (switch (id) { case __ClosureCtx_22037.Ctx(_, _, _, __param, _): __param; }), (switch (id) { case __ClosureCtx_22037.Ctx(_, __param, _, _, _): __param; }));
            (switch (id) { case __ClosureCtx_22037.Ctx(_, _, _, _, __param): __param; }).activeSkills[(switch (id) { case __ClosureCtx_22037.Ctx(__param, _, _, _, _): __param; })].registerEntity(e, true);
            (switch (id) { case __ClosureCtx_22037.Ctx(_, _, _, _, __param): __param; }).hero._level.fx.activeDeployed((e.cx + e.xr) * 24.0, (e.cy + e.yr) * 24.0, 11510906);
        } else {
            var inf: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
            var var34: Null<Bool>;
            var e1: en.inter.DarknessRemover;
            var door: en.inter.door.EtheralDoor;
            var propsCount: Null<Int>;
            switch (var14) {
                case "DarknessLantern":
                    if ((switch (id) { case __ClosureCtx_22037.Ctx(_, __param, _, _, _): __param; })._itemData == null) {
                        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
                        dataItem = Data.item;
                        var kind3: tool.InventItemKind;
                        kind3 = (switch (id) { case __ClosureCtx_22037.Ctx(_, __param, _, _, _): __param; }).kind;
                        switch (kind3) {
                            case Weapon(enumParam256):
                                var15 = enumParam256;
                            case Active(enumParam257):
                                var15 = enumParam257;
                            case Talisman(enumParam258):
                                var15 = enumParam258;
                            case BagItem(enumParam259):
                                var15 = enumParam259;
                            case __D_Passive:
                                var15 = null;
                            case Consumable(enumParam260):
                                var15 = enumParam260;
                            case PreciousLoot(enumParam261):
                                var15 = enumParam261;
                            case Meta(enumParam262):
                                var15 = enumParam262;
                            case Perk(enumParam263):
                                var15 = enumParam263;
                            case Skin(enumParam264):
                                var15 = enumParam264;
                            case Head(enumParam265):
                                var15 = enumParam265;
                            case Aspect(enumParam266):
                                var15 = enumParam266;
                            case BossRushStatueUnlock(enumParam267):
                                var15 = enumParam267;
                        }
                        var get2: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
                        get2 = dataItem.byId.get(var15);
                        (switch (id) { case __ClosureCtx_22037.Ctx(_, __param, _, _, _): __param; })._itemData = get2;
                    }
                    inf = (switch (id) { case __ClosureCtx_22037.Ctx(_, __param, _, _, _): __param; })._itemData;
                    var34 = false;
                    if (var34 == null) {
                        var34 = false;
                    }
                    e1 = new en.inter.DarknessRemover((switch (id) { case __ClosureCtx_22037.Ctx(_, _, _, _, __param): __param; }).hero._level, (switch (id) { case __ClosureCtx_22037.Ctx(_, _, _, __param, _): __param; }).cx, (switch (id) { case __ClosureCtx_22037.Ctx(_, _, _, __param, _): __param; }).cy, inf.props.range, var34);
                    e1.init();
                    e1.turnOn();
                    (switch (id) { case __ClosureCtx_22037.Ctx(_, _, _, _, __param): __param; }).hero._level.fx.activeDeployed((e1.cx + e1.xr) * 24.0, (e1.cy + e1.yr) * 24.0, 16777088);
                case "Decoy":
                    (new en.mob.Decoy((switch (id) { case __ClosureCtx_22037.Ctx(_, _, _, _, __param): __param; }).hero, (switch (id) { case __ClosureCtx_22037.Ctx(_, _, _, __param, _): __param; }), (switch (id) { case __ClosureCtx_22037.Ctx(_, __param, _, _, _): __param; }))).init();
                case "PortableDoor":
                    door = new en.inter.door.EtheralDoor((switch (id) { case __ClosureCtx_22037.Ctx(_, _, _, _, __param): __param; }).hero._level, (switch (id) { case __ClosureCtx_22037.Ctx(_, _, _, __param, _): __param; }).cx, (switch (id) { case __ClosureCtx_22037.Ctx(_, _, _, __param, _): __param; }).cy, 0.5, (switch (id) { case __ClosureCtx_22037.Ctx(_, __param, _, _, _): __param; }));
                    door.init();
                    (switch (id) { case __ClosureCtx_22037.Ctx(_, _, _, _, __param): __param; }).hero._level.needReparsePlatforms(new tool.CPoint(door.cx, door.cy));
                    (switch (id) { case __ClosureCtx_22037.Ctx(_, _, _, _, __param): __param; }).hero._level.fx.activeDeployed((door.cx + door.xr) * 24.0, (door.cy + door.yr) * 24.0, 12407783);
                case "RootTrap":
                    propsCount = (switch (id) { case __ClosureCtx_22037.Ctx(_, _, __param, _, _): __param; }).props.count;
                    for (j in 0...cast(propsCount, Int)) {
                        var var214: en.gr.GrenadeSkill;
                        var214 = (switch (id) { case __ClosureCtx_22037.Ctx(_, _, _, __param, _): __param; });
                        var cx2: Int;
                        cx2 = var214.cx;
                        var cx3: Float;
                        cx3 = var214.cx;
                        var var217: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
                        var217 = (switch (id) { case __ClosureCtx_22037.Ctx(_, _, __param, _, _): __param; });
                        var props2: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; };
                        props2 = var217.props;
                        var tx: Float;
                        tx = cx3 - ((cast(var217.props.count, Int) : Int) - 1) * 3 * 0.5 + j * 3;
                        var var230: Int;
                        var230 = Std.int(tx);
                        var var231: en.gr.GrenadeSkill;
                        var231 = (switch (id) { case __ClosureCtx_22037.Ctx(_, _, _, __param, _): __param; });
                        var var47: en.gr.GrenadeSkill;
                        var47 = (switch (id) { case __ClosureCtx_22037.Ctx(_, _, _, __param, _): __param; });
                        var cy2: Int;
                        cy2 = var47.cy;
                        if (!var231.sightCheckCase(var230, var47.cy, false, null)) {
                            continue;
                        }
                        e = en.Active.create((switch (id) { case __ClosureCtx_22037.Ctx(_, _, _, _, __param): __param; }).hero, (switch (id) { case __ClosureCtx_22037.Ctx(_, _, _, __param, _): __param; }), (switch (id) { case __ClosureCtx_22037.Ctx(_, __param, _, _, _): __param; }));
                        var eCy: Int;
                        eCy = e.cy;
                        var eCy2: Float;
                        eCy2 = e.cy;
                        var eYr: Float;
                        eYr = e.yr;
                        e.setPosPixel(tx * 24.0, (eCy2 + e.yr) * 24.0 - 1.0);
                        (switch (id) { case __ClosureCtx_22037.Ctx(_, _, _, _, __param): __param; }).activeSkills[(switch (id) { case __ClosureCtx_22037.Ctx(__param, _, _, _, _): __param; })].registerEntity(e);
                        var var256: tool.hero.activeSkills.BeheadedActiveSkillsManager;
                        var256 = (switch (id) { case __ClosureCtx_22037.Ctx(_, _, _, _, __param): __param; });
                        var hero3: en.Hero;
                        hero3 = var256.hero;
                        var fx2: Fx;
                        fx2 = var256.hero._level.fx;
                        var eCx: Int;
                        eCx = e.cx;
                        var eCx2: Float;
                        eCx2 = e.cx;
                        var eXr: Float;
                        eXr = e.xr;
                        var var263: Float;
                        var263 = eCx2 + e.xr;
                        var eCy3: Int;
                        eCy3 = e.cy;
                        var eCy4: Float;
                        eCy4 = e.cy;
                        var eYr2: Float;
                        eYr2 = e.yr;
                        fx2.activeDeployed(var263 * 24.0, (eCy4 + e.yr) * 24.0, 11510906);
                    }
                default:
                    e = en.Active.create((switch (id) { case __ClosureCtx_22037.Ctx(_, _, _, _, __param): __param; }).hero, (switch (id) { case __ClosureCtx_22037.Ctx(_, _, _, __param, _): __param; }), (switch (id) { case __ClosureCtx_22037.Ctx(_, __param, _, _, _): __param; }));
                    (switch (id) { case __ClosureCtx_22037.Ctx(_, _, _, _, __param): __param; }).activeSkills[(switch (id) { case __ClosureCtx_22037.Ctx(__param, _, _, _, _): __param; })].registerEntity(e, true);
                    (switch (id) { case __ClosureCtx_22037.Ctx(_, _, _, _, __param): __param; }).hero._level.fx.activeDeployed((e.cx + e.xr) * 24.0, (e.cy + e.yr) * 24.0, 11510906);
            }
        }
        (switch (id) { case __ClosureCtx_22037.Ctx(_, _, _, __param, _): __param; }).destroy();
    }
}
