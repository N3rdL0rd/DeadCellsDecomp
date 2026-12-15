// This file has been completely decompiled.
package pow;

import level.LevelAudio;
import level.LevelMap;
import level.LevelTypes.SpotFlags;
import libs.StdUtils.ArrayStd;
import libs.data.GetText;
import libs.heaps.slib.AnimManager;
import Power;
import tool.Cooldown.Weapon;
import en.Active;
class Taunt extends Power {
    public static var VOLTEDIVIDER: Float = 4.0;
    public static var SPEEDMULTIPLIER: Float = 1.5;
    public static var TPCHARGE: Float = 0.25;
    public static var CASTSPEEDMULT: Float = 1.5;
    public static var COOLDOWNSPEEDMULT: Float = 2.0;
    public static var DMGMULT: Float = 0.5;
    public static var __clid: Int = hxbit.Serializer.registerClass(pow.Taunt);

    public function new(o: Entity, i: tool.InventItem) {
        var var7: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind2: tool.InventItemKind;
        var var13: String;
        var var21: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind3: tool.InventItemKind;
        var var23: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind4: tool.InventItemKind;
        var var24: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var dataItem4: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind5: tool.InventItemKind;
        var var25: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var dataItem5: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind6: tool.InventItemKind;
        var var26: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var dataItem6: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind7: tool.InventItemKind;
        var var27: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var dataItem7: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind8: tool.InventItemKind;
        var cd2: tool.Cooldown;
        var cd3: tool.Cooldown;
        var get2: tool.Cooldown.CdInst;
        var var304: Float;
        var var314: Float;
        var get3: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        super(o, i);
        var owner2: en.Hero = (cast this.owner : en.Hero);
        if (this.item == null) {
            var7 = null;
        } else {
            var item3: tool.InventItem = this.item;
            if (item3._itemData == null) {
                dataItem = Data.item;
                kind2 = item3.kind;
                switch (kind2) {
                    case Weapon(enumParam336):
                        var13 = enumParam336;
                    case Active(enumParam337):
                        var13 = enumParam337;
                    case Talisman(enumParam338):
                        var13 = enumParam338;
                    case BagItem(enumParam339):
                        var13 = enumParam339;
                    case __D_Passive:
                        var13 = null;
                    case Consumable(enumParam340):
                        var13 = enumParam340;
                    case PreciousLoot(enumParam341):
                        var13 = enumParam341;
                    case Meta(enumParam342):
                        var13 = enumParam342;
                    case Perk(enumParam343):
                        var13 = enumParam343;
                    case Skin(enumParam344):
                        var13 = enumParam344;
                    case Head(enumParam345):
                        var13 = enumParam345;
                    case Aspect(enumParam346):
                        var13 = enumParam346;
                    case BossRushStatueUnlock(enumParam347):
                        var13 = enumParam347;
                }
                item3._itemData = dataItem.byId.get(var13);
            }
            var7 = item3._itemData;
        }
        owner2.setAffectS(63, cast(var7.props.duration, Float));
        if (this.item == null) {
            var21 = null;
        } else {
            var item4: tool.InventItem = this.item;
            if (item4._itemData == null) {
                dataItem2 = Data.item;
                kind3 = item4.kind;
                switch (kind3) {
                    case Weapon(enumParam348):
                        var13 = enumParam348;
                    case Active(enumParam349):
                        var13 = enumParam349;
                    case Talisman(enumParam350):
                        var13 = enumParam350;
                    case BagItem(enumParam351):
                        var13 = enumParam351;
                    case __D_Passive:
                        var13 = null;
                    case Consumable(enumParam352):
                        var13 = enumParam352;
                    case PreciousLoot(enumParam353):
                        var13 = enumParam353;
                    case Meta(enumParam354):
                        var13 = enumParam354;
                    case Perk(enumParam355):
                        var13 = enumParam355;
                    case Skin(enumParam356):
                        var13 = enumParam356;
                    case Head(enumParam357):
                        var13 = enumParam357;
                    case Aspect(enumParam358):
                        var13 = enumParam358;
                    case BossRushStatueUnlock(enumParam359):
                        var13 = enumParam359;
                }
                item4._itemData = dataItem2.byId.get(var13);
            }
            var21 = item4._itemData;
        }
        pow.Taunt.VOLTEDIVIDER = cast(var21.props.speed2, Float);
        if (this.item == null) {
            var23 = null;
        } else {
            var item5: tool.InventItem = this.item;
            if (item5._itemData == null) {
                dataItem3 = Data.item;
                kind4 = item5.kind;
                switch (kind4) {
                    case Weapon(enumParam360):
                        var13 = enumParam360;
                    case Active(enumParam361):
                        var13 = enumParam361;
                    case Talisman(enumParam362):
                        var13 = enumParam362;
                    case BagItem(enumParam363):
                        var13 = enumParam363;
                    case __D_Passive:
                        var13 = null;
                    case Consumable(enumParam364):
                        var13 = enumParam364;
                    case PreciousLoot(enumParam365):
                        var13 = enumParam365;
                    case Meta(enumParam366):
                        var13 = enumParam366;
                    case Perk(enumParam367):
                        var13 = enumParam367;
                    case Skin(enumParam368):
                        var13 = enumParam368;
                    case Head(enumParam369):
                        var13 = enumParam369;
                    case Aspect(enumParam370):
                        var13 = enumParam370;
                    case BossRushStatueUnlock(enumParam371):
                        var13 = enumParam371;
                }
                item5._itemData = dataItem3.byId.get(var13);
            }
            var23 = item5._itemData;
        }
        pow.Taunt.SPEEDMULTIPLIER = cast(var23.props.speed, Float);
        if (this.item == null) {
            var24 = null;
        } else {
            var item6: tool.InventItem = this.item;
            if (item6._itemData == null) {
                dataItem4 = Data.item;
                kind5 = item6.kind;
                switch (kind5) {
                    case Weapon(enumParam372):
                        var13 = enumParam372;
                    case Active(enumParam373):
                        var13 = enumParam373;
                    case Talisman(enumParam374):
                        var13 = enumParam374;
                    case BagItem(enumParam375):
                        var13 = enumParam375;
                    case __D_Passive:
                        var13 = null;
                    case Consumable(enumParam376):
                        var13 = enumParam376;
                    case PreciousLoot(enumParam377):
                        var13 = enumParam377;
                    case Meta(enumParam378):
                        var13 = enumParam378;
                    case Perk(enumParam379):
                        var13 = enumParam379;
                    case Skin(enumParam380):
                        var13 = enumParam380;
                    case Head(enumParam381):
                        var13 = enumParam381;
                    case Aspect(enumParam382):
                        var13 = enumParam382;
                    case BossRushStatueUnlock(enumParam383):
                        var13 = enumParam383;
                }
                item6._itemData = dataItem4.byId.get(var13);
            }
            var24 = item6._itemData;
        }
        pow.Taunt.TPCHARGE = cast(var24.props.duration3, Float);
        if (this.item == null) {
            var25 = null;
        } else {
            var item7: tool.InventItem = this.item;
            if (item7._itemData == null) {
                dataItem5 = Data.item;
                kind6 = item7.kind;
                switch (kind6) {
                    case Weapon(enumParam384):
                        var13 = enumParam384;
                    case Active(enumParam385):
                        var13 = enumParam385;
                    case Talisman(enumParam386):
                        var13 = enumParam386;
                    case BagItem(enumParam387):
                        var13 = enumParam387;
                    case __D_Passive:
                        var13 = null;
                    case Consumable(enumParam388):
                        var13 = enumParam388;
                    case PreciousLoot(enumParam389):
                        var13 = enumParam389;
                    case Meta(enumParam390):
                        var13 = enumParam390;
                    case Perk(enumParam391):
                        var13 = enumParam391;
                    case Skin(enumParam392):
                        var13 = enumParam392;
                    case Head(enumParam393):
                        var13 = enumParam393;
                    case Aspect(enumParam394):
                        var13 = enumParam394;
                    case BossRushStatueUnlock(enumParam395):
                        var13 = enumParam395;
                }
                item7._itemData = dataItem5.byId.get(var13);
            }
            var25 = item7._itemData;
        }
        pow.Taunt.CASTSPEEDMULT = cast(var25.props.castTime, Float);
        if (this.item == null) {
            var26 = null;
        } else {
            var item8: tool.InventItem = this.item;
            if (item8._itemData == null) {
                dataItem6 = Data.item;
                kind7 = item8.kind;
                switch (kind7) {
                    case Weapon(enumParam396):
                        var13 = enumParam396;
                    case Active(enumParam397):
                        var13 = enumParam397;
                    case Talisman(enumParam398):
                        var13 = enumParam398;
                    case BagItem(enumParam399):
                        var13 = enumParam399;
                    case __D_Passive:
                        var13 = null;
                    case Consumable(enumParam400):
                        var13 = enumParam400;
                    case PreciousLoot(enumParam401):
                        var13 = enumParam401;
                    case Meta(enumParam402):
                        var13 = enumParam402;
                    case Perk(enumParam403):
                        var13 = enumParam403;
                    case Skin(enumParam404):
                        var13 = enumParam404;
                    case Head(enumParam405):
                        var13 = enumParam405;
                    case Aspect(enumParam406):
                        var13 = enumParam406;
                    case BossRushStatueUnlock(enumParam407):
                        var13 = enumParam407;
                }
                item8._itemData = dataItem6.byId.get(var13);
            }
            var26 = item8._itemData;
        }
        pow.Taunt.COOLDOWNSPEEDMULT = cast(var26.props.cooldown, Float);
        if (this.item == null) {
            var27 = null;
        } else {
            var item9: tool.InventItem = this.item;
            if (item9._itemData == null) {
                dataItem7 = Data.item;
                kind8 = item9.kind;
                switch (kind8) {
                    case Weapon(enumParam408):
                        var13 = enumParam408;
                    case Active(enumParam409):
                        var13 = enumParam409;
                    case Talisman(enumParam410):
                        var13 = enumParam410;
                    case BagItem(enumParam411):
                        var13 = enumParam411;
                    case __D_Passive:
                        var13 = null;
                    case Consumable(enumParam412):
                        var13 = enumParam412;
                    case PreciousLoot(enumParam413):
                        var13 = enumParam413;
                    case Meta(enumParam414):
                        var13 = enumParam414;
                    case Perk(enumParam415):
                        var13 = enumParam415;
                    case Skin(enumParam416):
                        var13 = enumParam416;
                    case Head(enumParam417):
                        var13 = enumParam417;
                    case Aspect(enumParam418):
                        var13 = enumParam418;
                    case BossRushStatueUnlock(enumParam419):
                        var13 = enumParam419;
                }
                item9._itemData = dataItem7.byId.get(var13);
            }
            var27 = item9._itemData;
        }
        pow.Taunt.DMGMULT = cast(var27.props.prct, Float);
        var var29: hl.NativeArray<String> = new hl.NativeArray<String>(10);
        var langT: GetText = Lang.t;
        var29[0] = GetText.inlineL113(langT, "POW_TAUNT_1 || Taunt pow 1", null);
        var langT2: GetText = Lang.t;
        var29[1] = GetText.inlineL113(langT2, "POW_TAUNT_2 || Taunt pow 2", null);
        var langT3: GetText = Lang.t;
        var29[2] = GetText.inlineL113(langT3, "POW_TAUNT_3 || Taunt pow 3", null);
        var langT4: GetText = Lang.t;
        var29[3] = GetText.inlineL113(langT4, "POW_TAUNT_4 || Taunt pow 4", null);
        var langT5: GetText = Lang.t;
        var29[4] = GetText.inlineL113(langT5, "POW_TAUNT_5 || Taunt pow 5", null);
        var langT6: GetText = Lang.t;
        var29[5] = GetText.inlineL113(langT6, "POW_TAUNT_6 || Taunt pow 6", null);
        var langT7: GetText = Lang.t;
        var29[6] = GetText.inlineL113(langT7, "POW_TAUNT_7 || Taunt pow 7", null);
        var langT8: GetText = Lang.t;
        var29[7] = GetText.inlineL113(langT8, "POW_TAUNT_8 || Taunt pow 8", null);
        var langT9: GetText = Lang.t;
        var29[8] = GetText.inlineL113(langT9, "POW_TAUNT_9 || Taunt pow 9", null);
        var langT10: GetText = Lang.t;
        var29[9] = GetText.inlineL113(langT10, "POW_TAUNT_10 || Taunt pow 10", null);
        var taunts: Array<String> = cast hl.types.ArrayObj.alloc(var29);
        var owner3: Entity = this.owner;
        var random2: Int = Std.random(taunts.length - 1 + 1);
        var var36: Null<Int> = 13369344;
        if (var36 == null) {
            var36 = 16777215;
        }
        if (owner3.life > 0 && !owner3.destroyed) {
            owner3.say(taunts[random2], null, null, null);
            if (owner3.lastSay != null) {
                cd2 = owner3.cd;
                cd3 = owner3.cd;
                get2 = owner3.cd.fastCheck.get(226492416);
                if (get2 == null) {
                    var304 = 0.0;
                } else {
                    var304 = get2.frames;
                }
                var314 = Math.ffloor(var304 / owner3.cd.baseFps * 0.7 * cd3.baseFps * 1000.0) / 1000.0;
                get3 = cd2.fastCheck.get(226492416);
                if (get3 != null && var314 < get3.frames && false) {
                } else {
                    if (var314 <= 0.0 && get3 != null) {
                        if (get3 != null) {
                            cd2.cdList.remove(get3);
                            get3.frames = 0.0;
                            cd2.fastCheck.remove(get3.k);
                        }
                    } else {
                        if (get3 != null) {
                            get3.frames = var314;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(226492416, var314);
                            cd2.fastCheck.set(226492416, cdInst);
                            cd2.cdList.push(cdInst);
                        }
                    }
                }
                owner3.lastSay.hideBg();
                owner3.lastSay.tf.set_textColor(cast(var36, Int));
            }
        }
        this.startPrepare();
    }

    public function startPrepare(): Void {
        var var3: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind2: tool.InventItemKind;
        var var9: String;
        var var18: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind3: tool.InventItemKind;
        var var22: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind4: tool.InventItemKind;
        var cdInst: tool.Cooldown.CdInst;
        var var141: String;
        if (this.item == null) {
            var3 = null;
        } else {
            var item3: tool.InventItem = this.item;
            if (item3._itemData == null) {
                dataItem = Data.item;
                kind2 = item3.kind;
                switch (kind2) {
                    case Weapon(enumParam145):
                        var9 = enumParam145;
                    case Active(enumParam146):
                        var9 = enumParam146;
                    case Talisman(enumParam147):
                        var9 = enumParam147;
                    case BagItem(enumParam148):
                        var9 = enumParam148;
                    case __D_Passive:
                        var9 = null;
                    case Consumable(enumParam149):
                        var9 = enumParam149;
                    case PreciousLoot(enumParam150):
                        var9 = enumParam150;
                    case Meta(enumParam151):
                        var9 = enumParam151;
                    case Perk(enumParam152):
                        var9 = enumParam152;
                    case Skin(enumParam153):
                        var9 = enumParam153;
                    case Head(enumParam154):
                        var9 = enumParam154;
                    case Aspect(enumParam155):
                        var9 = enumParam155;
                    case BossRushStatueUnlock(enumParam156):
                        var9 = enumParam156;
                }
                item3._itemData = dataItem.byId.get(var9);
            }
            var3 = item3._itemData;
        }
        super.setDurationS(cast(var3.props.duration, Float) + 0.1);
        var owner2: en.Hero = (cast this.owner : en.Hero);
        if (this.item == null) {
            var18 = null;
        } else {
            var item4: tool.InventItem = this.item;
            if (item4._itemData == null) {
                dataItem2 = Data.item;
                kind3 = item4.kind;
                switch (kind3) {
                    case Weapon(enumParam157):
                        var9 = enumParam157;
                    case Active(enumParam158):
                        var9 = enumParam158;
                    case Talisman(enumParam159):
                        var9 = enumParam159;
                    case BagItem(enumParam160):
                        var9 = enumParam160;
                    case __D_Passive:
                        var9 = null;
                    case Consumable(enumParam161):
                        var9 = enumParam161;
                    case PreciousLoot(enumParam162):
                        var9 = enumParam162;
                    case Meta(enumParam163):
                        var9 = enumParam163;
                    case Perk(enumParam164):
                        var9 = enumParam164;
                    case Skin(enumParam165):
                        var9 = enumParam165;
                    case Head(enumParam166):
                        var9 = enumParam166;
                    case Aspect(enumParam167):
                        var9 = enumParam167;
                    case BossRushStatueUnlock(enumParam168):
                        var9 = enumParam168;
                }
                item4._itemData = dataItem2.byId.get(var9);
            }
            var18 = item4._itemData;
        }
        owner2.lockControlsS(cast(var18.props.duration, Float));
        var cd2: tool.Cooldown = this.cd;
        var cd3: tool.Cooldown = this.cd;
        if (this.item == null) {
            var22 = null;
        } else {
            var item5: tool.InventItem = this.item;
            if (item5._itemData == null) {
                dataItem3 = Data.item;
                kind4 = item5.kind;
                switch (kind4) {
                    case Weapon(enumParam169):
                        var9 = enumParam169;
                    case Active(enumParam170):
                        var9 = enumParam170;
                    case Talisman(enumParam171):
                        var9 = enumParam171;
                    case BagItem(enumParam172):
                        var9 = enumParam172;
                    case __D_Passive:
                        var9 = null;
                    case Consumable(enumParam173):
                        var9 = enumParam173;
                    case PreciousLoot(enumParam174):
                        var9 = enumParam174;
                    case Meta(enumParam175):
                        var9 = enumParam175;
                    case Perk(enumParam176):
                        var9 = enumParam176;
                    case Skin(enumParam177):
                        var9 = enumParam177;
                    case Head(enumParam178):
                        var9 = enumParam178;
                    case Aspect(enumParam179):
                        var9 = enumParam179;
                    case BossRushStatueUnlock(enumParam180):
                        var9 = enumParam180;
                }
                item5._itemData = dataItem3.byId.get(var9);
            }
            var22 = item5._itemData;
        }
        var var110: Float = Math.ffloor(cast(var22.props.duration, Float) * cd3.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(-2017460224);
        if (get2 == null || var110 >= get2.frames) {
            if (var110 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var110;
                } else {
                    cdInst = new tool.Cooldown.CdInst(-2017460224, var110);
                    cd2.fastCheck.set(-2017460224, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
        if (this.item.hasAffix("Grenade")) {
            (cast this.owner : en.Hero).createGrenadeFromAffix(this.item);
        }
        var anims: Array<String> = ["fuckOffFast", "grimace", "spanking", "mockery"];
        var anim: AnimManager = (cast this.owner : en.Hero).spr.get_anim();
        var random: Dynamic = ArrayStd.getRandom((cast anims : Array<Dynamic>), null);
        if (random == null) {
            var141 = null;
        } else {
            var141 = Std.string(random);
        }
        anim.play(var141, null, null);
    }

    public function playEffect(): Void {
        var var11: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var item3: tool.InventItem;
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind2: tool.InventItemKind;
        var var16: String;
        var duration: Float;
        var mCd: tool.Cooldown;
        var var69: Float;
        var fastCheck2: haxe.ds.IntMap<tool.Cooldown.CdInst>;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        for (m in this.getAllTauntedEnnemies()) {
            if (this.item == null) {
                var11 = null;
            } else {
                item3 = this.item;
                if (item3._itemData == null) {
                    dataItem = Data.item;
                    kind2 = item3.kind;
                    switch (kind2) {
                        case Weapon(enumParam127):
                            var16 = enumParam127;
                        case Active(enumParam128):
                            var16 = enumParam128;
                        case Talisman(enumParam129):
                            var16 = enumParam129;
                        case BagItem(enumParam130):
                            var16 = enumParam130;
                        case __D_Passive:
                            var16 = null;
                        case Consumable(enumParam131):
                            var16 = enumParam131;
                        case PreciousLoot(enumParam132):
                            var16 = enumParam132;
                        case Meta(enumParam133):
                            var16 = enumParam133;
                        case Perk(enumParam134):
                            var16 = enumParam134;
                        case Skin(enumParam135):
                            var16 = enumParam135;
                        case Head(enumParam136):
                            var16 = enumParam136;
                        case Aspect(enumParam137):
                            var16 = enumParam137;
                        case BossRushStatueUnlock(enumParam138):
                            var16 = enumParam138;
                    }
                    item3._itemData = dataItem.byId.get(var16);
                }
                var11 = item3._itemData;
            }
            duration = super.getModifiedDuration(cast(var11.props.duration2, Float));
            m.setAffectS(85, duration);
            m.addAllAffixesFrom(this.item, duration);
            mCd = m.cd;
            var69 = Math.ffloor(duration * m.cd.baseFps * 1000.0) / 1000.0;
            fastCheck2 = mCd.fastCheck;
            get2 = mCd.fastCheck.get(58720256);
            if (get2 != null && var69 < get2.frames && false) {
            } else {
                if (var69 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        mCd.cdList.remove(get2);
                        get2.frames = 0.0;
                        mCd.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var69;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(58720256, var69);
                        mCd.fastCheck.set(58720256, cdInst);
                        mCd.cdList.push(cdInst);
                    }
                }
            }
            m.setNemesisTarget(this.owner);
            this.owner._level.fx.eliteWakeUp((m.cx + m.xr) * 24.0, (m.cy + m.yr) * 24.0 - m.hei * 0.5, null, null);
        }
        var lAudio2: LevelAudio = this.owner._level.lAudio;
        var loadCache2: hxd.res.Sound = (cast hxd.Res.get_loader().loadCache("sfx/active/active_flask_use.wav", hxd.res.Sound) : hxd.res.Sound);
        var owner2: en.Hero = (cast this.owner : en.Hero);
        var owner3: en.Hero = (cast this.owner : en.Hero);
        lAudio2.playEventAt(loadCache2, (owner2.cx + owner2.xr) * 24.0, (owner3.cy + owner3.yr) * 24.0 - owner3.hei * 0.5, null, null, null);
    }

    public function getAllTauntedEnnemies(): Array<en.Mob> {
        var owner2: Entity;
        var var18: Float;
        var var95: Float;
        var cx3: Int;
        var cx2: Float;
        var xr2: Float;
        var var98: Float;
        var mCx: Int;
        var mCx2: Float;
        var mXr: Float;
        var var102: Float;
        var cy2: Int;
        var cy3: Float;
        var yr2: Float;
        var var106: Float;
        var hei2: Float;
        var var108: Float;
        var mCy: Int;
        var mCy2: Float;
        var mYr: Float;
        var var112: Float;
        var mHei: Float;
        var var114: Float;
        var dataAffix: cdb.Types.IndexId<Dynamic, Dynamic>;
        var byId2: haxe.ds.StringMap<Dynamic>;
        var get2: { var allowStacking: Bool; @:optional var bonusItem: Array<Dynamic>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<Dynamic>; @:optional var forbiddenItem: Array<Dynamic>; @:optional var forbiddenTags: Array<Dynamic>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<Dynamic>; var sortPriority: Int; @:optional var synergy: Array<Dynamic>; };
        var props2: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; };
        var var123: Float;
        var var33: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var item3: tool.InventItem;
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind2: tool.InventItemKind;
        var var35: String;
        var byId3: haxe.ds.StringMap<Dynamic>;
        var props3: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; };
        var var37: Bool;
        var owner3: Entity;
        var var149: Int;
        var cx4: Int;
        var cx5: Float;
        var xr3: Float;
        var var153: Float;
        var mCx3: Int;
        var mCx4: Float;
        var mXr2: Float;
        var var38: Bool;
        var owner4: Entity;
        var viewport2: Viewport;
        var mCx5: Int;
        var mCx6: Float;
        var mXr3: Float;
        var var171: Float;
        var x2: Float;
        var var173: Float;
        var var175: Float;
        var wid5: Int;
        var mCy3: Int;
        var mCy4: Float;
        var mYr2: Float;
        var var185: Float;
        var mHei2: Float;
        var var189: Float;
        var y2: Float;
        var var191: Float;
        var var193: Float;
        var hei3: Int;
        var var40: Bool;
        var owner5: Entity;
        var var46: Bool;
        var var45: LevelMap;
        var mCx7: Int;
        var mCy5: Int;
        var wid2: Int;
        var mCx8: Int;
        var var219: Int;
        var mCy6: Int;
        var var229: Bool;
        var cx6: Int;
        var cx7: Float;
        var xr4: Float;
        var var238: Int;
        var cy4: Int;
        var cy5: Float;
        var yr3: Float;
        var var244: Float;
        var hei4: Float;
        var var251: Int;
        var mCx9: Int;
        var mCx10: Float;
        var mXr4: Float;
        var var260: Int;
        var mCy7: Int;
        var mCy8: Float;
        var mYr3: Float;
        var var266: Float;
        var mHei3: Float;
        var var273: Int;
        var var274: Int;
        var var56: Int;
        var var57: Int;
        var var58: Int;
        var var276: LevelMap;
        var wid3: Int;
        var var295: Bool;
        var wid6: Int;
        var var49: LevelMap;
        var var64: Bool;
        var var362: LevelMap;
        var var364: Int;
        var wid7: Int;
        var var367: Int;
        var var66: Bool;
        var fastSpots2: Array<SpotFlags>;
        var var67: SpotFlags;
        var var374: Int;
        var var380: LevelMap;
        var wid8: Int;
        var var402: Bool;
        var wid9: Int;
        var var62: LevelMap;
        var var68: Bool;
        var var471: LevelMap;
        var var473: Int;
        var wid10: Int;
        var var476: Int;
        var var69: Bool;
        var fastSpots3: Array<SpotFlags>;
        var var481: SpotFlags;
        var var485: Int;
        var var490: Bool;
        var var493: Int;
        var var494: Int;
        var var496: Int;
        var var498: Int;
        var var499: Bool;
        var var500: Int;
        var var501: Int;
        var var502: Int;
        var var503: Int;
        var var505: Int;
        var var509: Int;
        var var73: Int;
        var var74: Int;
        var var510: Bool;
        var var76: Int;
        var var513: LevelMap;
        var wid4: Int;
        var var532: Bool;
        var wid11: Int;
        var var546: LevelMap;
        var var82: Bool;
        var var600: LevelMap;
        var var602: Int;
        var wid12: Int;
        var var605: Int;
        var var84: Bool;
        var fastSpots4: Array<SpotFlags>;
        var var610: SpotFlags;
        var var614: Int;
        var var620: Int;
        var var626: Int;
        var var629: LevelMap;
        var wid13: Int;
        var var651: Bool;
        var wid14: Int;
        var var665: LevelMap;
        var var720: Bool;
        var var722: LevelMap;
        var var724: Int;
        var wid15: Int;
        var var727: Int;
        var var730: Bool;
        var fastSpots5: Array<SpotFlags>;
        var var733: SpotFlags;
        var var737: Int;
        var var743: Int;
        var var747: Int;
        var var748: Int;
        var var749: Int;
        var var750: Int;
        var var85: ((Int, Int) -> Bool);
        var var754: Int;
        var var755: Int;
        var var757: Int;
        var var759: Int;
        var var760: Bool;
        var var761: Int;
        var var762: Int;
        var var763: Int;
        var var764: Int;
        var var768: Int;
        var var772: Int;
        var var773: Int;
        var var774: Int;
        var var775: Bool;
        var var778: Int;
        var var782: Int;
        var var788: Int;
        var var792: Int;
        var mobs: Array<en.Mob> = ([] : Array<en.Mob>);
        var troll: Bool = this.item.hasAffix("Troll");
        for (m in (cast pr.Level.inlineL41(this.owner._level.entitiesByClass, 32068) : Array<en.Mob>)) {
            if (m.life > 0 && !m.destroyed && this.owner.isOpponent(m)) {
                owner2 = this.owner;
                if (m == null) {
                    var18 = 99999.0;
                } else {
                    if (m == null) {
                        var95 = 99999.0;
                    } else {
                        cx3 = owner2.cx;
                        cx2 = owner2.cx;
                        xr2 = owner2.xr;
                        var98 = cx2 + owner2.xr;
                        mCx = m.cx;
                        mCx2 = m.cx;
                        mXr = m.xr;
                        var102 = var98 - (mCx2 + m.xr);
                        cy2 = owner2.cy;
                        cy3 = owner2.cy;
                        yr2 = owner2.yr;
                        var106 = cy3 + owner2.yr;
                        hei2 = owner2.hei;
                        var108 = var106 - 0.020833333333333332 * owner2.hei;
                        mCy = m.cy;
                        mCy2 = m.cy;
                        mYr = m.yr;
                        var112 = mCy2 + m.yr;
                        mHei = m.hei;
                        var114 = var112 - 0.020833333333333332 * m.hei;
                        var95 = var102 * var102 + (var108 - var114) * (var108 - var114);
                    }
                    var18 = Math.sqrt(var95);
                }
                if (troll) {
                    dataAffix = Data.affix;
                    byId2 = dataAffix.byId;
                    get2 = dataAffix.byId.get("Troll");
                    props2 = get2.props;
                    var123 = cast(get2.props.radius, Float);
                } else {
                    if (this.item == null) {
                        var33 = null;
                    } else {
                        item3 = this.item;
                        if (item3._itemData == null) {
                            dataItem = Data.item;
                            kind2 = item3.kind;
                            switch (kind2) {
                                case Weapon(enumParam798):
                                    var35 = enumParam798;
                                case Active(enumParam799):
                                    var35 = enumParam799;
                                case Talisman(enumParam800):
                                    var35 = enumParam800;
                                case BagItem(enumParam801):
                                    var35 = enumParam801;
                                case __D_Passive:
                                    var35 = null;
                                case Consumable(enumParam802):
                                    var35 = enumParam802;
                                case PreciousLoot(enumParam803):
                                    var35 = enumParam803;
                                case Meta(enumParam804):
                                    var35 = enumParam804;
                                case Perk(enumParam805):
                                    var35 = enumParam805;
                                case Skin(enumParam806):
                                    var35 = enumParam806;
                                case Head(enumParam807):
                                    var35 = enumParam807;
                                case Aspect(enumParam808):
                                    var35 = enumParam808;
                                case BossRushStatueUnlock(enumParam809):
                                    var35 = enumParam809;
                            }
                            byId3 = dataItem.byId;
                            item3._itemData = dataItem.byId.get(var35);
                        }
                        var33 = item3._itemData;
                    }
                    props3 = var33.props;
                    var123 = cast(var33.props.range, Float);
                }
                var37 = var18 < var123;
            } else {
                var37 = false;
            }
            if (var37) {
                owner3 = this.owner;
                if (m == null) {
                    var149 = owner3.dir;
                } else {
                    cx4 = owner3.cx;
                    cx5 = owner3.cx;
                    xr3 = owner3.xr;
                    var153 = cx5 + owner3.xr;
                    mCx3 = m.cx;
                    mCx4 = m.cx;
                    mXr2 = m.xr;
                    var149 = ((mCx4 + m.xr) * 24.0 < var153 * 24.0 ? -1 : 1);
                }
                var38 = var149 == this.owner.dir || troll;
            } else {
                var38 = false;
            }
            if (var38 && m.canBeDetected()) {
                owner4 = this.owner;
                viewport2 = this.owner._level.viewport;
                mCx5 = m.cx;
                mCx6 = m.cx;
                mXr3 = m.xr;
                var171 = (mCx6 + m.xr) * 24.0;
                x2 = viewport2.x;
                var173 = var171 - viewport2.x;
                var175 = (var173 < 0.0 ? -var173 : var173);
                wid5 = viewport2.wid;
                if (viewport2.wid >> 1 >= var175) {
                    mCy3 = m.cy;
                    mCy4 = m.cy;
                    mYr2 = m.yr;
                    var185 = (mCy4 + m.yr) * 24.0;
                    mHei2 = m.hei;
                    var189 = var185 - m.hei * 0.5;
                    y2 = viewport2.y;
                    var191 = var189 - viewport2.y;
                    var193 = (var191 < 0.0 ? -var191 : var191);
                    hei3 = viewport2.hei;
                    var40 = var193 <= viewport2.hei >> 1;
                } else {
                    var40 = false;
                }
            } else {
                var40 = false;
            }
            if (var40) {
                owner5 = this.owner;
                if (!Std.is(m, en.inter.Door) && !Std.is(m, en.active.EtheralDoorSocle)) {
                    var46 = false;
                } else {
                    if (owner5._level == null) {
                        var45 = null;
                    } else {
                        var45 = owner5._level.map;
                    }
                    mCx7 = m.cx;
                    mCy5 = m.cy;
                    if (mCx7 >= 0 && mCx7 < var45.wid && mCy5 >= 0 && mCy5 < var45.hei) {
                        wid2 = var45.wid;
                        var46 = var45.collisions[mCx7 + mCy5 * var45.wid] & 1 != 0;
                    } else {
                        var46 = true;
                    }
                }
                if (var46) {
                    mCx8 = m.cx;
                    var219 = m.cx - 1;
                    mCy6 = m.cy;
                    var229 = owner5.sightCheckCase(var219, m.cy, false, null) || owner5.sightCheckCase(m.cx + 1, m.cy, false, null);
                } else {
                    cx6 = owner5.cx;
                    cx7 = owner5.cx;
                    xr4 = owner5.xr;
                    var238 = Std.int((cx7 + owner5.xr) * 24.0 / 24.0);
                    cy4 = owner5.cy;
                    cy5 = owner5.cy;
                    yr3 = owner5.yr;
                    var244 = (cy5 + owner5.yr) * 24.0;
                    hei4 = owner5.hei;
                    var251 = Std.int((var244 - owner5.hei * 0.5) / 24.0);
                    mCx9 = m.cx;
                    mCx10 = m.cx;
                    mXr4 = m.xr;
                    var260 = Std.int((mCx10 + m.xr) * 24.0 / 24.0);
                    mCy7 = m.cy;
                    mCy8 = m.cy;
                    mYr3 = m.yr;
                    var266 = (mCy8 + m.yr) * 24.0;
                    mHei3 = m.hei;
                    var273 = Std.int((var266 - m.hei * 0.5) / 24.0);
                    if (null != null) {
                        var274 = var238;
                        var56 = var251;
                        var57 = var260;
                        var58 = var273;
                        if (owner5._level == null) {
                            var276 = null;
                        } else {
                            var276 = owner5._level.map;
                        }
                        if (var238 >= 0 && var238 < var276.wid && var251 >= 0 && var251 < var276.hei) {
                            if (var238 >= 0 && var238 < var276.wid && var251 >= 0 && var251 < var276.hei) {
                                wid3 = var276.wid;
                                var295 = var276.collisions[var238 + var251 * var276.wid] & 1 != 0;
                            } else {
                                var295 = true;
                            }
                            if (var295) {
                                wid6 = var276.wid;
                                if (var276.collisions[var238 + var251 * var276.wid] & 4 == 0) {
                                    if (false) {
                                        if (owner5._level == null) {
                                            var49 = null;
                                        } else {
                                            var49 = owner5._level.map;
                                        }
                                        if (var238 >= 0 && var238 < var49.wid && var251 >= 0 && var251 < var49.hei) {
                                            if (var49.collisions[var238 + var251 * var49.wid] & 8 != 0) {
                                                if (var238 < 0 || var238 >= var49.wid || var251 + 1 < 0 || var251 + 1 >= var49.hei || var49.collisions[var238 + (var251 + 1) * var49.wid] & 1 != 0) {
                                                    var64 = var238 >= 0 && var238 < var49.wid && var251 - 1 >= 0 && var251 - 1 < var49.hei && var49.collisions[var238 + (var251 - 1) * var49.wid] & 512 != 0;
                                                } else {
                                                    var64 = true;
                                                }
                                            } else {
                                                var64 = false;
                                            }
                                        } else {
                                            var64 = false;
                                        }
                                    } else {
                                        var64 = false;
                                    }
                                } else {
                                    var64 = true;
                                }
                            } else {
                                var64 = true;
                            }
                        } else {
                            if (false) {
                                if (owner5._level == null) {
                                    var49 = null;
                                } else {
                                    var49 = owner5._level.map;
                                }
                                if (var238 >= 0 && var238 < var49.wid && var251 >= 0 && var251 < var49.hei) {
                                    if (var49.collisions[var238 + var251 * var49.wid] & 8 != 0) {
                                        if (var238 < 0 || var238 >= var49.wid || var251 + 1 < 0 || var251 + 1 >= var49.hei || var49.collisions[var238 + (var251 + 1) * var49.wid] & 1 != 0) {
                                            var64 = var238 >= 0 && var238 < var49.wid && var251 - 1 >= 0 && var251 - 1 < var49.hei && var49.collisions[var238 + (var251 - 1) * var49.wid] & 512 != 0;
                                        } else {
                                            var64 = true;
                                        }
                                    } else {
                                        var64 = false;
                                    }
                                } else {
                                    var64 = false;
                                }
                            } else {
                                var64 = false;
                            }
                        }
                        if (!var64) {
                            if (owner5._level == null) {
                                var362 = null;
                            } else {
                                var362 = owner5._level.map;
                            }
                            var364 = cast(null, Int);
                            wid7 = var362.wid;
                            var367 = var238 + var251 * var362.wid;
                            if (var367 >= var362.fastSpots.length) {
                                var66 = false;
                            } else {
                                fastSpots2 = cast var362.fastSpots;
                                var67 = var362.fastSpots[var367];
                                if (var67 != null) {
                                    if (var364 > 31) {
                                        var374 = var67.high;
                                    } else {
                                        var374 = var67.low;
                                    }
                                    var66 = var374 & 1 << var364 != 0;
                                } else {
                                    var66 = false;
                                }
                            }
                        } else {
                            var66 = true;
                        }
                        if (var66) {
                            if (owner5._level == null) {
                                var380 = null;
                            } else {
                                var380 = owner5._level.map;
                            }
                            if (var260 >= 0 && var260 < var380.wid && var273 >= 0 && var273 < var380.hei) {
                                if (var260 >= 0 && var260 < var380.wid && var273 >= 0 && var273 < var380.hei) {
                                    wid8 = var380.wid;
                                    var402 = var380.collisions[var260 + var273 * var380.wid] & 1 != 0;
                                } else {
                                    var402 = true;
                                }
                                if (var402) {
                                    wid9 = var380.wid;
                                    if (var380.collisions[var260 + var273 * var380.wid] & 4 == 0) {
                                        if (false) {
                                            if (owner5._level == null) {
                                                var62 = null;
                                            } else {
                                                var62 = owner5._level.map;
                                            }
                                            if (var260 >= 0 && var260 < var62.wid && var273 >= 0 && var273 < var62.hei) {
                                                if (var62.collisions[var260 + var273 * var62.wid] & 8 != 0) {
                                                    if (var260 < 0 || var260 >= var62.wid || var273 + 1 < 0 || var273 + 1 >= var62.hei || var62.collisions[var260 + (var273 + 1) * var62.wid] & 1 != 0) {
                                                        var68 = var260 >= 0 && var260 < var62.wid && var273 - 1 >= 0 && var273 - 1 < var62.hei && var62.collisions[var260 + (var273 - 1) * var62.wid] & 512 != 0;
                                                    } else {
                                                        var68 = true;
                                                    }
                                                } else {
                                                    var68 = false;
                                                }
                                            } else {
                                                var68 = false;
                                            }
                                        } else {
                                            var68 = false;
                                        }
                                    } else {
                                        var68 = true;
                                    }
                                } else {
                                    var68 = true;
                                }
                            } else {
                                if (false) {
                                    if (owner5._level == null) {
                                        var62 = null;
                                    } else {
                                        var62 = owner5._level.map;
                                    }
                                    if (var260 >= 0 && var260 < var62.wid && var273 >= 0 && var273 < var62.hei) {
                                        if (var62.collisions[var260 + var273 * var62.wid] & 8 != 0) {
                                            if (var260 < 0 || var260 >= var62.wid || var273 + 1 < 0 || var273 + 1 >= var62.hei || var62.collisions[var260 + (var273 + 1) * var62.wid] & 1 != 0) {
                                                var68 = var260 >= 0 && var260 < var62.wid && var273 - 1 >= 0 && var273 - 1 < var62.hei && var62.collisions[var260 + (var273 - 1) * var62.wid] & 512 != 0;
                                            } else {
                                                var68 = true;
                                            }
                                        } else {
                                            var68 = false;
                                        }
                                    } else {
                                        var68 = false;
                                    }
                                } else {
                                    var68 = false;
                                }
                            }
                            if (!var68) {
                                if (owner5._level == null) {
                                    var471 = null;
                                } else {
                                    var471 = owner5._level.map;
                                }
                                var473 = cast(null, Int);
                                wid10 = var471.wid;
                                var476 = var260 + var273 * var471.wid;
                                if (var476 >= var471.fastSpots.length) {
                                    var69 = false;
                                } else {
                                    fastSpots3 = cast var471.fastSpots;
                                    var481 = var471.fastSpots[var476];
                                    if (var481 != null) {
                                        if (var473 > 31) {
                                            var485 = var481.high;
                                        } else {
                                            var485 = var481.low;
                                        }
                                        var69 = var485 & 1 << var473 != 0;
                                    } else {
                                        var69 = false;
                                    }
                                }
                            } else {
                                var69 = true;
                            }
                            var490 = !var69;
                        } else {
                            var490 = true;
                        }
                        if (var490) {
                            var229 = false;
                        } else {
                            var493 = var273 - var251;
                            var494 = var260 - var238;
                            var496 = (var493 < 0 ? -var493 : var493);
                            var498 = (var494 < 0 ? -var494 : var494);
                            var499 = var496 > var498;
                            if (var496 > var498) {
                                var274 = var251;
                                var56 = var238;
                                var57 = var273;
                                var58 = var260;
                            }
                            if (var57 < var274) {
                                var500 = var274;
                                var274 = var57;
                                var57 = var500;
                                var501 = var56;
                                var56 = var58;
                                var58 = var501;
                            }
                            var502 = var57 - var274;
                            var503 = var58 - var56;
                            var505 = Math.floor((var58 - var56 < 0 ? -var503 : var503));
                            var509 = Math.floor(var502 / 2.0);
                            var73 = var56;
                            var74 = (var56 < var58 ? 1 : -1);
                            var510 = true;
                            if (var499) {
                                var76 = var57 + 1;
                                for (var511 in var274...var76) {
                                    if (owner5._level == null) {
                                        var513 = null;
                                    } else {
                                        var513 = owner5._level.map;
                                    }
                                    if (var73 >= 0 && var73 < var513.wid && var511 >= 0 && var511 < var513.hei) {
                                        if (var73 >= 0 && var73 < var513.wid && var511 >= 0 && var511 < var513.hei) {
                                            wid4 = var513.wid;
                                            var532 = var513.collisions[var73 + var511 * var513.wid] & 1 != 0;
                                        } else {
                                            var532 = true;
                                        }
                                        if (var532) {
                                            wid11 = var513.wid;
                                            if (var513.collisions[var73 + var511 * var513.wid] & 4 == 0) {
                                                if (false) {
                                                    if (owner5._level == null) {
                                                        var546 = null;
                                                    } else {
                                                        var546 = owner5._level.map;
                                                    }
                                                    if (var73 >= 0 && var73 < var546.wid && var511 >= 0 && var511 < var546.hei) {
                                                        if (var546.collisions[var73 + var511 * var546.wid] & 8 != 0) {
                                                            if (var73 < 0 || var73 >= var546.wid || var511 + 1 < 0 || var511 + 1 >= var546.hei || var546.collisions[var73 + (var511 + 1) * var546.wid] & 1 != 0) {
                                                                var82 = var73 >= 0 && var73 < var546.wid && var511 - 1 >= 0 && var511 - 1 < var546.hei && var546.collisions[var73 + (var511 - 1) * var546.wid] & 512 != 0;
                                                            } else {
                                                                var82 = true;
                                                            }
                                                        } else {
                                                            var82 = false;
                                                        }
                                                    } else {
                                                        var82 = false;
                                                    }
                                                } else {
                                                    var82 = false;
                                                }
                                            } else {
                                                var82 = true;
                                            }
                                        } else {
                                            var82 = true;
                                        }
                                    } else {
                                        if (false) {
                                            if (owner5._level == null) {
                                                var546 = null;
                                            } else {
                                                var546 = owner5._level.map;
                                            }
                                            if (var73 >= 0 && var73 < var546.wid && var511 >= 0 && var511 < var546.hei) {
                                                if (var546.collisions[var73 + var511 * var546.wid] & 8 != 0) {
                                                    if (var73 < 0 || var73 >= var546.wid || var511 + 1 < 0 || var511 + 1 >= var546.hei || var546.collisions[var73 + (var511 + 1) * var546.wid] & 1 != 0) {
                                                        var82 = var73 >= 0 && var73 < var546.wid && var511 - 1 >= 0 && var511 - 1 < var546.hei && var546.collisions[var73 + (var511 - 1) * var546.wid] & 512 != 0;
                                                    } else {
                                                        var82 = true;
                                                    }
                                                } else {
                                                    var82 = false;
                                                }
                                            } else {
                                                var82 = false;
                                            }
                                        } else {
                                            var82 = false;
                                        }
                                    }
                                    if (!var82) {
                                        if (owner5._level == null) {
                                            var600 = null;
                                        } else {
                                            var600 = owner5._level.map;
                                        }
                                        var602 = cast(null, Int);
                                        wid12 = var600.wid;
                                        var605 = var73 + var511 * var600.wid;
                                        if (var605 >= var600.fastSpots.length) {
                                            var84 = false;
                                        } else {
                                            fastSpots4 = cast var600.fastSpots;
                                            var610 = var600.fastSpots[var605];
                                            if (var610 != null) {
                                                if (var602 > 31) {
                                                    var614 = var610.high;
                                                } else {
                                                    var614 = var610.low;
                                                }
                                                var84 = var614 & 1 << var602 != 0;
                                            } else {
                                                var84 = false;
                                            }
                                        }
                                    } else {
                                        var84 = true;
                                    }
                                    if (!var84) {
                                        var510 = false;
                                        break;
                                    }
                                    var620 = var509 - var505;
                                    var509 = var620;
                                    if (var620 < 0) {
                                        var73 += var74;
                                        var509 += var502;
                                    }
                                }
                            } else {
                                var626 = var57 + 1;
                                for (var627 in var274...var626) {
                                    if (owner5._level == null) {
                                        var629 = null;
                                    } else {
                                        var629 = owner5._level.map;
                                    }
                                    if (var627 >= 0 && var627 < var629.wid && var73 >= 0 && var73 < var629.hei) {
                                        if (var627 >= 0 && var627 < var629.wid && var73 >= 0 && var73 < var629.hei) {
                                            wid13 = var629.wid;
                                            var651 = var629.collisions[var627 + var73 * var629.wid] & 1 != 0;
                                        } else {
                                            var651 = true;
                                        }
                                        if (var651) {
                                            wid14 = var629.wid;
                                            if (var629.collisions[var627 + var73 * var629.wid] & 4 == 0) {
                                                if (false) {
                                                    if (owner5._level == null) {
                                                        var665 = null;
                                                    } else {
                                                        var665 = owner5._level.map;
                                                    }
                                                    if (var627 >= 0 && var627 < var665.wid && var73 >= 0 && var73 < var665.hei) {
                                                        if (var665.collisions[var627 + var73 * var665.wid] & 8 != 0) {
                                                            if (var627 < 0 || var627 >= var665.wid || var73 + 1 < 0 || var73 + 1 >= var665.hei || var665.collisions[var627 + (var73 + 1) * var665.wid] & 1 != 0) {
                                                                var720 = var627 >= 0 && var627 < var665.wid && var73 - 1 >= 0 && var73 - 1 < var665.hei && var665.collisions[var627 + (var73 - 1) * var665.wid] & 512 != 0;
                                                            } else {
                                                                var720 = true;
                                                            }
                                                        } else {
                                                            var720 = false;
                                                        }
                                                    } else {
                                                        var720 = false;
                                                    }
                                                } else {
                                                    var720 = false;
                                                }
                                            } else {
                                                var720 = true;
                                            }
                                        } else {
                                            var720 = true;
                                        }
                                    } else {
                                        if (false) {
                                            if (owner5._level == null) {
                                                var665 = null;
                                            } else {
                                                var665 = owner5._level.map;
                                            }
                                            if (var627 >= 0 && var627 < var665.wid && var73 >= 0 && var73 < var665.hei) {
                                                if (var665.collisions[var627 + var73 * var665.wid] & 8 != 0) {
                                                    if (var627 < 0 || var627 >= var665.wid || var73 + 1 < 0 || var73 + 1 >= var665.hei || var665.collisions[var627 + (var73 + 1) * var665.wid] & 1 != 0) {
                                                        var720 = var627 >= 0 && var627 < var665.wid && var73 - 1 >= 0 && var73 - 1 < var665.hei && var665.collisions[var627 + (var73 - 1) * var665.wid] & 512 != 0;
                                                    } else {
                                                        var720 = true;
                                                    }
                                                } else {
                                                    var720 = false;
                                                }
                                            } else {
                                                var720 = false;
                                            }
                                        } else {
                                            var720 = false;
                                        }
                                    }
                                    if (!var720) {
                                        if (owner5._level == null) {
                                            var722 = null;
                                        } else {
                                            var722 = owner5._level.map;
                                        }
                                        var724 = cast(null, Int);
                                        wid15 = var722.wid;
                                        var727 = var627 + var73 * var722.wid;
                                        if (var727 >= var722.fastSpots.length) {
                                            var730 = false;
                                        } else {
                                            fastSpots5 = cast var722.fastSpots;
                                            var733 = var722.fastSpots[var727];
                                            if (var733 != null) {
                                                if (var724 > 31) {
                                                    var737 = var733.high;
                                                } else {
                                                    var737 = var733.low;
                                                }
                                                var730 = var737 & 1 << var724 != 0;
                                            } else {
                                                var730 = false;
                                            }
                                        }
                                    } else {
                                        var730 = true;
                                    }
                                    if (!var730) {
                                        var510 = false;
                                        break;
                                    }
                                    var743 = var509 - var505;
                                    var509 = var743;
                                    if (var743 < 0) {
                                        var73 += var74;
                                        var509 += var502;
                                    }
                                }
                            }
                            var229 = var510;
                        }
                    } else {
                        var747 = var238;
                        var748 = var251;
                        var749 = var260;
                        var750 = var273;
                        if (false) {
                            var85 = owner5.isPositionEmptyWithoutOneWay;
                        } else {
                            var85 = owner5.isPositionEmpty;
                        }
                        if (var85(var238, var251) && var85(var260, var273)) {
                            var754 = var273 - var251;
                            var755 = var260 - var238;
                            var757 = (var754 < 0 ? -var754 : var754);
                            var759 = (var755 < 0 ? -var755 : var755);
                            var760 = var757 > var759;
                            if (var757 > var759) {
                                var747 = var251;
                                var748 = var238;
                                var749 = var273;
                                var750 = var260;
                            }
                            if (var749 < var747) {
                                var761 = var747;
                                var747 = var749;
                                var749 = var761;
                                var762 = var748;
                                var748 = var750;
                                var750 = var762;
                            }
                            var763 = var749 - var747;
                            var764 = var750 - var748;
                            var768 = Math.floor((var750 - var748 < 0 ? -var764 : var764));
                            var772 = Math.floor(var763 / 2.0);
                            var773 = var748;
                            var774 = (var748 < var750 ? 1 : -1);
                            var775 = true;
                            if (var760) {
                                var778 = var749 + 1;
                                for (var779 in var747...var778) {
                                    if (!var85(var773, var779)) {
                                        var775 = false;
                                        break;
                                    }
                                    var782 = var772 - var768;
                                    var772 = var782;
                                    if (var782 < 0) {
                                        var773 += var774;
                                        var772 += var763;
                                    }
                                }
                            } else {
                                var788 = var749 + 1;
                                for (var789 in var747...var788) {
                                    if (!var85(var789, var773)) {
                                        var775 = false;
                                        break;
                                    }
                                    var792 = var772 - var768;
                                    var772 = var792;
                                    if (var792 < 0) {
                                        var773 += var774;
                                        var772 += var763;
                                    }
                                }
                            }
                            var229 = var775;
                        } else {
                            var229 = false;
                        }
                    }
                }
            } else {
                var229 = false;
            }
            if (var229) {
                mobs.push(m);
            }
        }
        return mobs;
    }

    public override function onCooldownEnd(k: String, subIndex: Int): Void {
        super.onCooldownEnd(k, subIndex);
        if (k == "prepare") {
            this.playEffect();
        }
    }

    public override function getCLID(): Int {
        return pow.Taunt.__clid;
    }
}
