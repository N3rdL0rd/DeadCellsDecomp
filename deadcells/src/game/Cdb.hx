// This file has been completely decompiled.
class Cdb {
    public static var NO_RANDOM: Bool = false;

    public static function getGUIColor(k: String): Int {
        var v: Null<Int> = (cast Data.gui.byId.get(k) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).color;
        if (v == null) {
            throw "Castle - GUI : there is no color value for " + k;
        }
        return cast(v, Int);
    }

    public static function getWeapon(k: String): { var airControlAlways: Bool; var allowCrouch: Bool; var cannotBeCanceledByWeapon: Bool; var isACancel: Bool; var item: String; var strikeChain: Array<{ var animId: String; @:optional var animSpd: Null<Float>; var area: { var height: Float; var offsetCaseX: Float; var offsetCaseY: Float; var shape: Int; var width: Float; }; var breachBonus: Float; var canCrit: Bool; var charge: Float; var coolDown: Float; @:optional var critMul: Null<Float>; var dynamicCharge: Int; @:optional var earlyCombo: Null<Float>; var fxId: String; var fxProps: { @:optional var fxInnerColor: Null<Int>; var fxOffset: Dynamic; @:optional var fxOuterColor: Null<Int>; var fxScale: Dynamic; @:optional var fxStartFrame: Null<Int>; }; @:optional var glowColor: Null<Int>; var hitFrame: Int; var lockCtrlAfter: Float; @:optional var onionSkinFrame: Null<Int>; @:optional var onionSkinOffX: Null<Float>; var power: Dynamic; var props: { var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; var hitFx: String; var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; }; var sfxCharge: String; var sfxHit: String; var sfxProps: { var sfxAlt: String; @:optional var sfxChargeFadeOutTime: Null<Float>; var sfxChargePitch: Dynamic; @:optional var sfxChargeVolume: Null<Float>; @:optional var sfxHitFadeOutTime: Null<Float>; var sfxHitPitch: Dynamic; @:optional var sfxHitVolume: Null<Float>; @:optional var sfxReleaseFadeOutTime: Null<Float>; var sfxReleasePitch: Dynamic; @:optional var sfxReleaseVolume: Null<Float>; }; var sfxRelease: String; }>; } {
        var varArr0_14 = (cast (cast (Data.weapon.all)) : Array<{ var airControlAlways: Bool; var allowCrouch: Bool; var cannotBeCanceledByWeapon: Bool; var isACancel: Bool; var item: String; var strikeChain: Array<{ var animId: String; @:optional var animSpd: Null<Float>; var area: { var height: Float; var offsetCaseX: Float; var offsetCaseY: Float; var shape: Int; var width: Float; }; var breachBonus: Float; var canCrit: Bool; var charge: Float; var coolDown: Float; @:optional var critMul: Null<Float>; var dynamicCharge: Int; @:optional var earlyCombo: Null<Float>; var fxId: String; var fxProps: { @:optional var fxInnerColor: Null<Int>; var fxOffset: Dynamic; @:optional var fxOuterColor: Null<Int>; var fxScale: Dynamic; @:optional var fxStartFrame: Null<Int>; }; @:optional var glowColor: Null<Int>; var hitFrame: Int; var lockCtrlAfter: Float; @:optional var onionSkinFrame: Null<Int>; @:optional var onionSkinOffX: Null<Float>; var power: Dynamic; var props: { var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; var hitFx: String; var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; }; var sfxCharge: String; var sfxHit: String; var sfxProps: { var sfxAlt: String; @:optional var sfxChargeFadeOutTime: Null<Float>; var sfxChargePitch: Dynamic; @:optional var sfxChargeVolume: Null<Float>; @:optional var sfxHitFadeOutTime: Null<Float>; var sfxHitPitch: Dynamic; @:optional var sfxHitVolume: Null<Float>; @:optional var sfxReleaseFadeOutTime: Null<Float>; var sfxReleasePitch: Dynamic; @:optional var sfxReleaseVolume: Null<Float>; }; var sfxRelease: String; }>; }>);
        var varI0_14: Int = 0;
        while (true) {
            if (varI0_14 >= varArr0_14.length) break;
            var e = varArr0_14[varI0_14++];
            if (e.item == k) {
                return e;
            }
        }
        throw "Unknown weapon " + k;
    }

    public static function getBlueprintRarity(k: String): String {
        var varArr1_23 = (cast Data.mob.all : Array<{ var active: Bool; var blueprints: Array<{ var item: String; var minDifficulty: Int; var rarity: String; }>; }>);
        var varI1_23: Int = 0;
        while (true) {
            if (varI1_23 >= varArr1_23.length) break;
            var m = varArr1_23[varI1_23++];
            var varArr1b_23 = m.blueprints;
            var varI1b_23: Int = 0;
            while (true) {
                if (varI1b_23 >= varArr1b_23.length) break;
                var b = varArr1b_23[varI1b_23++];
                if (b.item == k) {
                    return (b : Data.Mob_blueprints).rarity.id;
                }
            }
        }
        return null;
    }

    public static function getSkinInfo(k: String): { var colorMap: String; var consoleCmdId: String; var glowData: Array<DynElem>; var group: Int; var head: Bool; var incompatibleHeads: Array<{ var head: String; }>; var item: String; var model: String; var onlyDefaultHead: Bool; var scarfBlendMode: Int; var scarfs: Array<DynElem>; } {
        var varArr2_34 = (cast (cast (Data.skin.all)) : Array<{ var colorMap: String; var consoleCmdId: String; var glowData: Array<DynElem>; var group: Int; var head: Bool; var incompatibleHeads: Array<{ var head: String; }>; var item: String; var model: String; var onlyDefaultHead: Bool; var scarfBlendMode: Int; var scarfs: Array<DynElem>; }>);
        var varI2_34: Int = 0;
        while (true) {
            if (varI2_34 >= varArr2_34.length) break;
            var s = varArr2_34[varI2_34++];
            if (s.item == k) {
                return s;
            }
        }
        throw "there is no skin data for " + k;
    }

    public static function itemHasTag(it: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Data.Affix_forbiddenTags>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Data.Affix_forbiddenTags>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<Data.Affix_forbiddenTags>; var tier1: String; var tier2: String; }, tag: String): Bool {
        if (it == null || it.tags.length == 0) {
            return false;
        }
        var varArr3_47 = it.tags;
        var varI3_47: Int = 0;
        while (true) {
            if (varI3_47 >= varArr3_47.length) break;
            var t = varArr3_47[varI3_47++];
            if (t == null || t.tag == null) {
                continue;
            }
            if (t.tag.id == tag) {
                return true;
            }
        }
        return false;
    }

    public static var BOSS_RUNE: String = "BossRune";

    public static var META_KEY: String = "MetaKey";

    public static function getMobTier(lid: String, diff: Int, useLifeTier: Bool = false): Int {
        if (tool.mod.script.ScriptManager.get_instance().doesOverrideStructure()) {
            return tool.mod.script.ScriptManager.get_instance().getMobTier(diff);
        }
        var dinf: Module.DifficultyInfo = (cast Data.difficulty.all)[diff];
        var varArr4_64 = dinf.levelSettings;
        var varI4_64: Int = 0;
        while (true) {
            if (varI4_64 >= varArr4_64.length) break;
            var l = varArr4_64[varI4_64++];
            if (l.level == lid) {
                if (useLifeTier && l.mobLifeTier != null) {
                    return cast(l.mobLifeTier, Int);
                }
                return l.mobAtkTier;
            }
        }
        return Cdb.getMobTier("PrisonStart", diff);
    }

    public static function getExtraMobTierValue(lid: String, diff: Int, useLifeTier: Bool = false): Null<Int> {
        var dinf: Module.DifficultyInfo = (cast Data.difficulty.all)[diff];
        var varArr5_79 = dinf.levelSettings;
        var varI5_79: Int = 0;
        while (true) {
            if (varI5_79 >= varArr5_79.length) break;
            var inf = varArr5_79[varI5_79++];
            if (inf.level == lid) {
                if (useLifeTier && inf.extraLifeTier != null) {
                    return inf.extraLifeTier;
                }
                if (inf.extraAtkTiers != null) {
                    return inf.extraAtkTiers;
                }
                return 1;
            }
        }
        return Cdb.getExtraMobTierValue("PrisonStart", diff);
    }

    public static function getAllItemsInGame(needUnlock: Bool): Array<tool.InventItem> {
        var var18: String;
        var var44: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
        var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
        var iiKind2: tool.InventItemKind;
        var var71: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
        var var21: Bool;
        var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic>;
        var iiKind3: tool.InventItemKind;
        var var22: Bool;
        var dataItem4: cdb.Types.IndexId<Dynamic, Dynamic>;
        var iiKind4: tool.InventItemKind;
        var out: Array<tool.InventItem> = ([] : Array<tool.InventItem>);
        var varArr6_115 = (cast (cast (Data.item.all)) : Array<{ var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; }>);
        var varI6_115: Int = 0;
        while (true) {
            if (varI6_115 >= varArr6_115.length) break;
            var i = varArr6_115[varI6_115++];
            var ii: tool.InventItem;
            ii = tool.InventItem.fromItem(i.id, null);
            if (ii._itemData == null) {
                var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem = Data.item;
                var iiKind: tool.InventItemKind;
                iiKind = ii.kind;
                switch (iiKind) {
                    case Weapon(enumParam135):
                        var18 = enumParam135;
                    case Active(enumParam136):
                        var18 = enumParam136;
                    case Talisman(enumParam137):
                        var18 = enumParam137;
                    case BagItem(enumParam138):
                        var18 = enumParam138;
                    case __D_Passive:
                        var18 = null;
                    case Consumable(enumParam139):
                        var18 = enumParam139;
                    case PreciousLoot(enumParam140):
                        var18 = enumParam140;
                    case Meta(enumParam141):
                        var18 = enumParam141;
                    case Perk(enumParam142):
                        var18 = enumParam142;
                    case Skin(enumParam143):
                        var18 = enumParam143;
                    case Head(enumParam144):
                        var18 = enumParam144;
                    case Aspect(enumParam145):
                        var18 = enumParam145;
                    case BossRushStatueUnlock(enumParam146):
                        var18 = enumParam146;
                }
                ii._itemData = dataItem.byId.get(var18);
            }
            var44 = (cast ii._itemData);
            if (var44.group != 4 && var44.group != 5 && var44.group != 6) {
                if (ii._itemData == null) {
                    dataItem2 = Data.item;
                    iiKind2 = ii.kind;
                    switch (iiKind2) {
                        case Weapon(enumParam147):
                            var18 = enumParam147;
                        case Active(enumParam148):
                            var18 = enumParam148;
                        case Talisman(enumParam149):
                            var18 = enumParam149;
                        case BagItem(enumParam150):
                            var18 = enumParam150;
                        case __D_Passive:
                            var18 = null;
                        case Consumable(enumParam151):
                            var18 = enumParam151;
                        case PreciousLoot(enumParam152):
                            var18 = enumParam152;
                        case Meta(enumParam153):
                            var18 = enumParam153;
                        case Perk(enumParam154):
                            var18 = enumParam154;
                        case Skin(enumParam155):
                            var18 = enumParam155;
                        case Head(enumParam156):
                            var18 = enumParam156;
                        case Aspect(enumParam157):
                            var18 = enumParam157;
                        case BossRushStatueUnlock(enumParam158):
                            var18 = enumParam158;
                    }
                    ii._itemData = dataItem2.byId.get(var18);
                }
                var71 = (cast ii._itemData);
                var21 = var71.group == 0 || var71.group == 1 || var71.group == 2 || var71.group == 3;
            } else {
                var21 = true;
            }
            if (!var21) {
                if (ii._itemData == null) {
                    dataItem3 = Data.item;
                    iiKind3 = ii.kind;
                    switch (iiKind3) {
                        case Weapon(enumParam159):
                            var18 = enumParam159;
                        case Active(enumParam160):
                            var18 = enumParam160;
                        case Talisman(enumParam161):
                            var18 = enumParam161;
                        case BagItem(enumParam162):
                            var18 = enumParam162;
                        case __D_Passive:
                            var18 = null;
                        case Consumable(enumParam163):
                            var18 = enumParam163;
                        case PreciousLoot(enumParam164):
                            var18 = enumParam164;
                        case Meta(enumParam165):
                            var18 = enumParam165;
                        case Perk(enumParam166):
                            var18 = enumParam166;
                        case Skin(enumParam167):
                            var18 = enumParam167;
                        case Head(enumParam168):
                            var18 = enumParam168;
                        case Aspect(enumParam169):
                            var18 = enumParam169;
                        case BossRushStatueUnlock(enumParam170):
                            var18 = enumParam170;
                    }
                    ii._itemData = dataItem3.byId.get(var18);
                }
                var22 = ii._itemData.group == 12;
            } else {
                var22 = true;
            }
            if (var22 && i.droppable && (!needUnlock || i.cellCost > 0)) {
                out.push(ii);
            } else {
                if (ii._itemData == null) {
                    dataItem4 = Data.item;
                    iiKind4 = ii.kind;
                    switch (iiKind4) {
                        case Weapon(enumParam171):
                            var18 = enumParam171;
                        case Active(enumParam172):
                            var18 = enumParam172;
                        case Talisman(enumParam173):
                            var18 = enumParam173;
                        case BagItem(enumParam174):
                            var18 = enumParam174;
                        case __D_Passive:
                            var18 = null;
                        case Consumable(enumParam175):
                            var18 = enumParam175;
                        case PreciousLoot(enumParam176):
                            var18 = enumParam176;
                        case Meta(enumParam177):
                            var18 = enumParam177;
                        case Perk(enumParam178):
                            var18 = enumParam178;
                        case Skin(enumParam179):
                            var18 = enumParam179;
                        case Head(enumParam180):
                            var18 = enumParam180;
                        case Aspect(enumParam181):
                            var18 = enumParam181;
                        case BossRushStatueUnlock(enumParam182):
                            var18 = enumParam182;
                    }
                    ii._itemData = dataItem4.byId.get(var18);
                }
                if (ii._itemData.group == 9 && i.cellCost > 0) {
                    out.push(ii);
                }
            }
        }
        return out;
    }

    public static function getLoreRoomData(id: String): { @:optional var Intention: String; var arc: Int; @:optional var examinables: Array<{ var autoExamOnce: Bool; var customItemDrop: String; var events: Array<DynElem>; var examineFrom: Int; var hideToolTip: Bool; var id: String; var knownLabel: String; var label: String; }>; @:optional var fxEmitters: Array<DynElem>; @:optional var levels: Array<DynElem>; var onlyUseOnce: Bool; var rarity: Int; @:optional var requiredLore: String; @:optional var requiredMeta: String; @:optional var room: String; @:optional var roomLoot: Null<Int>; @:optional var sprites: Array<DynElem>; var status: Int; var structMode: Int; } {
        if (id == null) {
            return null;
        }
        var varArr7_276 = (cast (cast (Data.loreRoom.all)) : Array<{ @:optional var Intention: String; var arc: Int; @:optional var examinables: Array<{ var autoExamOnce: Bool; var customItemDrop: String; var events: Array<DynElem>; var examineFrom: Int; var hideToolTip: Bool; var id: String; var knownLabel: String; var label: String; }>; @:optional var fxEmitters: Array<DynElem>; @:optional var levels: Array<DynElem>; var onlyUseOnce: Bool; var rarity: Int; @:optional var requiredLore: String; @:optional var requiredMeta: String; @:optional var room: String; @:optional var roomLoot: Null<Int>; @:optional var sprites: Array<DynElem>; var status: Int; var structMode: Int; }>);
        var varI7_276: Int = 0;
        while (true) {
            if (varI7_276 >= varArr7_276.length) break;
            var data = varArr7_276[varI7_276++];
            if (data.room == id) {
                return data;
            }
        }
        return null;
    }

    public static function getCdbHashAtRuntime(): String {
        var cdbFormat: String = Data.root.format;
        if (cdbFormat == cdb.MultifileLoadSave.MULTIFILE_FORMAT) {
            Sys.println("CDB hash from multifile not supported yet");
            return "0000000000000000000000000000000000000000000000000000000000000000";
        }
        var b: haxe.io.Bytes = hxd.Res.load(Const.CDB_PATH).entry.getBytes();
        var hash: String = sys.ssl.Digest.make(b, cast "SHA256").toHex();
        return hash;
    }










}
