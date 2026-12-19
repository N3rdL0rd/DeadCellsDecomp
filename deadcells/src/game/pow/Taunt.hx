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
        super(o, i);
        var owner2: en.Hero = (cast this.owner : en.Hero);
        var var7: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var var13: String;
        if (this.item == null) {
            var7 = null;
        } else {
            var item3: tool.InventItem = this.item;
            if (item3._itemData == null) {
                var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem = Data.item;
                var kind2: tool.InventItemKind;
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
        var var21: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        if (this.item == null) {
            var21 = null;
        } else {
            var item4: tool.InventItem = this.item;
            if (item4._itemData == null) {
                var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem2 = Data.item;
                var kind3: tool.InventItemKind;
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
        var var23: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        if (this.item == null) {
            var23 = null;
        } else {
            var item5: tool.InventItem = this.item;
            if (item5._itemData == null) {
                var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem3 = Data.item;
                var kind4: tool.InventItemKind;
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
        var var24: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        if (this.item == null) {
            var24 = null;
        } else {
            var item6: tool.InventItem = this.item;
            if (item6._itemData == null) {
                var dataItem4: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem4 = Data.item;
                var kind5: tool.InventItemKind;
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
        var var25: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        if (this.item == null) {
            var25 = null;
        } else {
            var item7: tool.InventItem = this.item;
            if (item7._itemData == null) {
                var dataItem5: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem5 = Data.item;
                var kind6: tool.InventItemKind;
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
        var var26: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        if (this.item == null) {
            var26 = null;
        } else {
            var item8: tool.InventItem = this.item;
            if (item8._itemData == null) {
                var dataItem6: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem6 = Data.item;
                var kind7: tool.InventItemKind;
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
        var var27: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        if (this.item == null) {
            var27 = null;
        } else {
            var item9: tool.InventItem = this.item;
            if (item9._itemData == null) {
                var dataItem7: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem7 = Data.item;
                var kind8: tool.InventItemKind;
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
                var cd2: tool.Cooldown;
                cd2 = owner3.cd;
                var cd3: tool.Cooldown;
                cd3 = owner3.cd;
                var get2: tool.Cooldown.CdInst;
                get2 = owner3.cd.fastCheck.get(226492416);
                var var304: Float;
                if (get2 == null) {
                    var304 = 0.0;
                } else {
                    var304 = get2.frames;
                }
                var var314: Float;
                var314 = Math.ffloor(var304 / owner3.cd.baseFps * 0.7 * cd3.baseFps * 1000.0) / 1000.0;
                var get3: tool.Cooldown.CdInst;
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
                            var cdInst: tool.Cooldown.CdInst;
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
        var var9: String;
        if (this.item == null) {
            var3 = null;
        } else {
            var item3: tool.InventItem = this.item;
            if (item3._itemData == null) {
                var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem = Data.item;
                var kind2: tool.InventItemKind;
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
        var var18: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        if (this.item == null) {
            var18 = null;
        } else {
            var item4: tool.InventItem = this.item;
            if (item4._itemData == null) {
                var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem2 = Data.item;
                var kind3: tool.InventItemKind;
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
        var var22: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        if (this.item == null) {
            var22 = null;
        } else {
            var item5: tool.InventItem = this.item;
            if (item5._itemData == null) {
                var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem3 = Data.item;
                var kind4: tool.InventItemKind;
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
                    var cdInst: tool.Cooldown.CdInst;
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
        var var141: String;
        if (random == null) {
            var141 = null;
        } else {
            var141 = Std.string(random);
        }
        anim.play(var141, null, null);
    }

    public function playEffect(): Void {
        for (m in this.getAllTauntedEnnemies()) {
            var var11: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
            if (this.item == null) {
                var11 = null;
            } else {
                var item3: tool.InventItem;
                item3 = this.item;
                if (item3._itemData == null) {
                    var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
                    dataItem = Data.item;
                    var kind2: tool.InventItemKind;
                    kind2 = item3.kind;
                    var var16: String;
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
            var duration: Float;
            duration = super.getModifiedDuration(cast(var11.props.duration2, Float));
            m.setAffectS(85, duration);
            m.addAllAffixesFrom(this.item, duration);
            var mCd: tool.Cooldown;
            mCd = m.cd;
            var var69: Float;
            var69 = Math.ffloor(duration * m.cd.baseFps * 1000.0) / 1000.0;
            var fastCheck2: haxe.ds.IntMap<tool.Cooldown.CdInst>;
            fastCheck2 = mCd.fastCheck;
            var get2: tool.Cooldown.CdInst;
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
                        var cdInst: tool.Cooldown.CdInst;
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
        var mobs: Array<en.Mob> = ([] : Array<en.Mob>);
        var troll: Bool = this.item.hasAffix("Troll");
        for (m in (cast pr.Level.inlineL41(this.owner._level.entitiesByClass, 32068) : Array<en.Mob>)) {
            var var37: Bool;
            if (m.life > 0 && !m.destroyed && this.owner.isOpponent(m)) {
                var owner2: Entity;
                owner2 = this.owner;
                var var18: Float;
                if (m == null) {
                    var18 = 99999.0;
                } else {
                    var var95: Float;
                    if (m == null) {
                        var95 = 99999.0;
                    } else {
                        var cx3: Int;
                        cx3 = owner2.cx;
                        var cx2: Float;
                        cx2 = owner2.cx;
                        var xr2: Float;
                        xr2 = owner2.xr;
                        var var98: Float;
                        var98 = cx2 + owner2.xr;
                        var mCx: Int;
                        mCx = m.cx;
                        var mCx2: Float;
                        mCx2 = m.cx;
                        var mXr: Float;
                        mXr = m.xr;
                        var var102: Float;
                        var102 = var98 - (mCx2 + m.xr);
                        var cy2: Int;
                        cy2 = owner2.cy;
                        var cy3: Float;
                        cy3 = owner2.cy;
                        var yr2: Float;
                        yr2 = owner2.yr;
                        var var106: Float;
                        var106 = cy3 + owner2.yr;
                        var hei2: Float;
                        hei2 = owner2.hei;
                        var var108: Float;
                        var108 = var106 - 0.020833333333333332 * owner2.hei;
                        var mCy: Int;
                        mCy = m.cy;
                        var mCy2: Float;
                        mCy2 = m.cy;
                        var mYr: Float;
                        mYr = m.yr;
                        var var112: Float;
                        var112 = mCy2 + m.yr;
                        var mHei: Float;
                        mHei = m.hei;
                        var var114: Float;
                        var114 = var112 - 0.020833333333333332 * m.hei;
                        var95 = var102 * var102 + (var108 - var114) * (var108 - var114);
                    }
                    var18 = Math.sqrt(var95);
                }
                var var123: Float;
                if (troll) {
                    var dataAffix: cdb.Types.IndexId<Dynamic, Dynamic>;
                    dataAffix = Data.affix;
                    var byId2: haxe.ds.StringMap<Dynamic>;
                    byId2 = dataAffix.byId;
                    var get2: { var allowStacking: Bool; @:optional var bonusItem: Array<Dynamic>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<Dynamic>; @:optional var forbiddenItem: Array<Dynamic>; @:optional var forbiddenTags: Array<Dynamic>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<Dynamic>; var sortPriority: Int; @:optional var synergy: Array<Dynamic>; };
                    get2 = dataAffix.byId.get("Troll");
                    var props2: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; };
                    props2 = get2.props;
                    var123 = cast(get2.props.radius, Float);
                } else {
                    var var33: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
                    if (this.item == null) {
                        var33 = null;
                    } else {
                        var item3: tool.InventItem;
                        item3 = this.item;
                        if (item3._itemData == null) {
                            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
                            dataItem = Data.item;
                            var kind2: tool.InventItemKind;
                            kind2 = item3.kind;
                            var var35: String;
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
                            var byId3: haxe.ds.StringMap<Dynamic>;
                            byId3 = dataItem.byId;
                            item3._itemData = dataItem.byId.get(var35);
                        }
                        var33 = item3._itemData;
                    }
                    var props3: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; };
                    props3 = var33.props;
                    var123 = cast(var33.props.range, Float);
                }
                var37 = var18 < var123;
            } else {
                var37 = false;
            }
            var var38: Bool;
            if (var37) {
                var owner3: Entity;
                owner3 = this.owner;
                var var149: Int;
                if (m == null) {
                    var149 = owner3.dir;
                } else {
                    var cx4: Int;
                    cx4 = owner3.cx;
                    var cx5: Float;
                    cx5 = owner3.cx;
                    var xr3: Float;
                    xr3 = owner3.xr;
                    var var153: Float;
                    var153 = cx5 + owner3.xr;
                    var mCx3: Int;
                    mCx3 = m.cx;
                    var mCx4: Float;
                    mCx4 = m.cx;
                    var mXr2: Float;
                    mXr2 = m.xr;
                    var149 = ((mCx4 + m.xr) * 24.0 < var153 * 24.0 ? -1 : 1);
                }
                var38 = var149 == this.owner.dir || troll;
            } else {
                var38 = false;
            }
            var var40: Bool;
            if (var38 && m.canBeDetected()) {
                var owner4: Entity;
                owner4 = this.owner;
                var viewport2: Viewport;
                viewport2 = this.owner._level.viewport;
                var mCx5: Int;
                mCx5 = m.cx;
                var mCx6: Float;
                mCx6 = m.cx;
                var mXr3: Float;
                mXr3 = m.xr;
                var var171: Float;
                var171 = (mCx6 + m.xr) * 24.0;
                var x2: Float;
                x2 = viewport2.x;
                var var173: Float;
                var173 = var171 - viewport2.x;
                var var175: Float;
                var175 = (var173 < 0.0 ? -var173 : var173);
                var wid5: Int;
                wid5 = viewport2.wid;
                if (viewport2.wid >> 1 >= var175) {
                    var mCy3: Int;
                    mCy3 = m.cy;
                    var mCy4: Float;
                    mCy4 = m.cy;
                    var mYr2: Float;
                    mYr2 = m.yr;
                    var var185: Float;
                    var185 = (mCy4 + m.yr) * 24.0;
                    var mHei2: Float;
                    mHei2 = m.hei;
                    var var189: Float;
                    var189 = var185 - m.hei * 0.5;
                    var y2: Float;
                    y2 = viewport2.y;
                    var var191: Float;
                    var191 = var189 - viewport2.y;
                    var var193: Float;
                    var193 = (var191 < 0.0 ? -var191 : var191);
                    var hei3: Int;
                    hei3 = viewport2.hei;
                    var40 = var193 <= viewport2.hei >> 1;
                } else {
                    var40 = false;
                }
            } else {
                var40 = false;
            }
            var var229: Bool;
            if (var40) {
                var owner5: Entity;
                owner5 = this.owner;
                var var46: Bool;
                if (!Std.is(m, en.inter.Door) && !Std.is(m, en.active.EtheralDoorSocle)) {
                    var46 = false;
                } else {
                    var var45: LevelMap;
                    if (owner5._level == null) {
                        var45 = null;
                    } else {
                        var45 = owner5._level.map;
                    }
                    var mCx7: Int;
                    mCx7 = m.cx;
                    var mCy5: Int;
                    mCy5 = m.cy;
                    if (mCx7 >= 0 && mCx7 < var45.wid && mCy5 >= 0 && mCy5 < var45.hei) {
                        var wid2: Int;
                        wid2 = var45.wid;
                        var46 = var45.collisions[mCx7 + mCy5 * var45.wid] & 1 != 0;
                    } else {
                        var46 = true;
                    }
                }
                if (var46) {
                    var mCx8: Int;
                    mCx8 = m.cx;
                    var var219: Int;
                    var219 = m.cx - 1;
                    var mCy6: Int;
                    mCy6 = m.cy;
                    var229 = owner5.sightCheckCase(var219, m.cy, false, null) || owner5.sightCheckCase(m.cx + 1, m.cy, false, null);
                } else {
                    var cx6: Int;
                    cx6 = owner5.cx;
                    var cx7: Float;
                    cx7 = owner5.cx;
                    var xr4: Float;
                    xr4 = owner5.xr;
                    var var238: Int;
                    var238 = Std.int((cx7 + owner5.xr) * 24.0 / 24.0);
                    var cy4: Int;
                    cy4 = owner5.cy;
                    var cy5: Float;
                    cy5 = owner5.cy;
                    var yr3: Float;
                    yr3 = owner5.yr;
                    var var244: Float;
                    var244 = (cy5 + owner5.yr) * 24.0;
                    var hei4: Float;
                    hei4 = owner5.hei;
                    var var251: Int;
                    var251 = Std.int((var244 - owner5.hei * 0.5) / 24.0);
                    var mCx9: Int;
                    mCx9 = m.cx;
                    var mCx10: Float;
                    mCx10 = m.cx;
                    var mXr4: Float;
                    mXr4 = m.xr;
                    var var260: Int;
                    var260 = Std.int((mCx10 + m.xr) * 24.0 / 24.0);
                    var mCy7: Int;
                    mCy7 = m.cy;
                    var mCy8: Float;
                    mCy8 = m.cy;
                    var mYr3: Float;
                    mYr3 = m.yr;
                    var var266: Float;
                    var266 = (mCy8 + m.yr) * 24.0;
                    var mHei3: Float;
                    mHei3 = m.hei;
                    var var273: Int;
                    var273 = Std.int((var266 - m.hei * 0.5) / 24.0);
                    if (null != null) {
                        var var274: Int;
                        var274 = var238;
                        var var56: Int;
                        var56 = var251;
                        var var57: Int;
                        var57 = var260;
                        var var58: Int;
                        var58 = var273;
                        var var276: LevelMap;
                        if (owner5._level == null) {
                            var276 = null;
                        } else {
                            var276 = owner5._level.map;
                        }
                        var var49: LevelMap;
                        var var64: Bool;
                        if (var238 >= 0 && var238 < var276.wid && var251 >= 0 && var251 < var276.hei) {
                            var var295: Bool;
                            if (var238 >= 0 && var238 < var276.wid && var251 >= 0 && var251 < var276.hei) {
                                var wid3: Int;
                                wid3 = var276.wid;
                                var295 = var276.collisions[var238 + var251 * var276.wid] & 1 != 0;
                            } else {
                                var295 = true;
                            }
                            if (var295) {
                                var wid6: Int;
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
                        var var66: Bool;
                        if (!var64) {
                            var var362: LevelMap;
                            if (owner5._level == null) {
                                var362 = null;
                            } else {
                                var362 = owner5._level.map;
                            }
                            var var364: Int;
                            var364 = cast(null, Int);
                            var wid7: Int;
                            wid7 = var362.wid;
                            var var367: Int;
                            var367 = var238 + var251 * var362.wid;
                            if (var367 >= var362.fastSpots.length) {
                                var66 = false;
                            } else {
                                var fastSpots2: Array<SpotFlags>;
                                fastSpots2 = cast var362.fastSpots;
                                var var67: SpotFlags;
                                var67 = var362.fastSpots[var367];
                                if (var67 != null) {
                                    var var374: Int;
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
                        var var490: Bool;
                        if (var66) {
                            var var380: LevelMap;
                            if (owner5._level == null) {
                                var380 = null;
                            } else {
                                var380 = owner5._level.map;
                            }
                            var var62: LevelMap;
                            var var68: Bool;
                            if (var260 >= 0 && var260 < var380.wid && var273 >= 0 && var273 < var380.hei) {
                                var var402: Bool;
                                if (var260 >= 0 && var260 < var380.wid && var273 >= 0 && var273 < var380.hei) {
                                    var wid8: Int;
                                    wid8 = var380.wid;
                                    var402 = var380.collisions[var260 + var273 * var380.wid] & 1 != 0;
                                } else {
                                    var402 = true;
                                }
                                if (var402) {
                                    var wid9: Int;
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
                            var var69: Bool;
                            if (!var68) {
                                var var471: LevelMap;
                                if (owner5._level == null) {
                                    var471 = null;
                                } else {
                                    var471 = owner5._level.map;
                                }
                                var var473: Int;
                                var473 = cast(null, Int);
                                var wid10: Int;
                                wid10 = var471.wid;
                                var var476: Int;
                                var476 = var260 + var273 * var471.wid;
                                if (var476 >= var471.fastSpots.length) {
                                    var69 = false;
                                } else {
                                    var fastSpots3: Array<SpotFlags>;
                                    fastSpots3 = cast var471.fastSpots;
                                    var var481: SpotFlags;
                                    var481 = var471.fastSpots[var476];
                                    if (var481 != null) {
                                        var var485: Int;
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
                            var var493: Int;
                            var493 = var273 - var251;
                            var var494: Int;
                            var494 = var260 - var238;
                            var var496: Int;
                            var496 = (var493 < 0 ? -var493 : var493);
                            var var498: Int;
                            var498 = (var494 < 0 ? -var494 : var494);
                            var var499: Bool;
                            var499 = var496 > var498;
                            if (var496 > var498) {
                                var274 = var251;
                                var56 = var238;
                                var57 = var273;
                                var58 = var260;
                            }
                            if (var57 < var274) {
                                var var500: Int;
                                var500 = var274;
                                var274 = var57;
                                var57 = var500;
                                var var501: Int;
                                var501 = var56;
                                var56 = var58;
                                var58 = var501;
                            }
                            var var502: Int;
                            var502 = var57 - var274;
                            var var503: Int;
                            var503 = var58 - var56;
                            var var505: Int;
                            var505 = Math.floor((var58 - var56 < 0 ? -var503 : var503));
                            var var509: Int;
                            var509 = Math.floor(var502 / 2.0);
                            var var73: Int;
                            var73 = var56;
                            var var74: Int;
                            var74 = (var56 < var58 ? 1 : -1);
                            var var510: Bool;
                            var510 = true;
                            if (var499) {
                                var var76: Int;
                                var76 = var57 + 1;
                                for (var511 in var274...var76) {
                                    var var513: LevelMap;
                                    if (owner5._level == null) {
                                        var513 = null;
                                    } else {
                                        var513 = owner5._level.map;
                                    }
                                    var var546: LevelMap;
                                    var var82: Bool;
                                    if (var73 >= 0 && var73 < var513.wid && var511 >= 0 && var511 < var513.hei) {
                                        var var532: Bool;
                                        if (var73 >= 0 && var73 < var513.wid && var511 >= 0 && var511 < var513.hei) {
                                            var wid4: Int;
                                            wid4 = var513.wid;
                                            var532 = var513.collisions[var73 + var511 * var513.wid] & 1 != 0;
                                        } else {
                                            var532 = true;
                                        }
                                        if (var532) {
                                            var wid11: Int;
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
                                    var var84: Bool;
                                    if (!var82) {
                                        var var600: LevelMap;
                                        if (owner5._level == null) {
                                            var600 = null;
                                        } else {
                                            var600 = owner5._level.map;
                                        }
                                        var var602: Int;
                                        var602 = cast(null, Int);
                                        var wid12: Int;
                                        wid12 = var600.wid;
                                        var var605: Int;
                                        var605 = var73 + var511 * var600.wid;
                                        if (var605 >= var600.fastSpots.length) {
                                            var84 = false;
                                        } else {
                                            var fastSpots4: Array<SpotFlags>;
                                            fastSpots4 = cast var600.fastSpots;
                                            var var610: SpotFlags;
                                            var610 = var600.fastSpots[var605];
                                            if (var610 != null) {
                                                var var614: Int;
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
                                    var var620: Int;
                                    var620 = var509 - var505;
                                    var509 = var620;
                                    if (var620 < 0) {
                                        var73 += var74;
                                        var509 += var502;
                                    }
                                }
                            } else {
                                var var626: Int;
                                var626 = var57 + 1;
                                for (var627 in var274...var626) {
                                    var var629: LevelMap;
                                    if (owner5._level == null) {
                                        var629 = null;
                                    } else {
                                        var629 = owner5._level.map;
                                    }
                                    var var665: LevelMap;
                                    var var720: Bool;
                                    if (var627 >= 0 && var627 < var629.wid && var73 >= 0 && var73 < var629.hei) {
                                        var var651: Bool;
                                        if (var627 >= 0 && var627 < var629.wid && var73 >= 0 && var73 < var629.hei) {
                                            var wid13: Int;
                                            wid13 = var629.wid;
                                            var651 = var629.collisions[var627 + var73 * var629.wid] & 1 != 0;
                                        } else {
                                            var651 = true;
                                        }
                                        if (var651) {
                                            var wid14: Int;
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
                                    var var730: Bool;
                                    if (!var720) {
                                        var var722: LevelMap;
                                        if (owner5._level == null) {
                                            var722 = null;
                                        } else {
                                            var722 = owner5._level.map;
                                        }
                                        var var724: Int;
                                        var724 = cast(null, Int);
                                        var wid15: Int;
                                        wid15 = var722.wid;
                                        var var727: Int;
                                        var727 = var627 + var73 * var722.wid;
                                        if (var727 >= var722.fastSpots.length) {
                                            var730 = false;
                                        } else {
                                            var fastSpots5: Array<SpotFlags>;
                                            fastSpots5 = cast var722.fastSpots;
                                            var var733: SpotFlags;
                                            var733 = var722.fastSpots[var727];
                                            if (var733 != null) {
                                                var var737: Int;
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
                                    var var743: Int;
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
                        var var747: Int;
                        var747 = var238;
                        var var748: Int;
                        var748 = var251;
                        var var749: Int;
                        var749 = var260;
                        var var750: Int;
                        var750 = var273;
                        var var85: ((Int, Int) -> Bool);
                        if (false) {
                            var85 = owner5.isPositionEmptyWithoutOneWay;
                        } else {
                            var85 = owner5.isPositionEmpty;
                        }
                        if (var85(var238, var251) && var85(var260, var273)) {
                            var var754: Int;
                            var754 = var273 - var251;
                            var var755: Int;
                            var755 = var260 - var238;
                            var var757: Int;
                            var757 = (var754 < 0 ? -var754 : var754);
                            var var759: Int;
                            var759 = (var755 < 0 ? -var755 : var755);
                            var var760: Bool;
                            var760 = var757 > var759;
                            if (var757 > var759) {
                                var747 = var251;
                                var748 = var238;
                                var749 = var273;
                                var750 = var260;
                            }
                            if (var749 < var747) {
                                var var761: Int;
                                var761 = var747;
                                var747 = var749;
                                var749 = var761;
                                var var762: Int;
                                var762 = var748;
                                var748 = var750;
                                var750 = var762;
                            }
                            var var763: Int;
                            var763 = var749 - var747;
                            var var764: Int;
                            var764 = var750 - var748;
                            var var768: Int;
                            var768 = Math.floor((var750 - var748 < 0 ? -var764 : var764));
                            var var772: Int;
                            var772 = Math.floor(var763 / 2.0);
                            var var773: Int;
                            var773 = var748;
                            var var774: Int;
                            var774 = (var748 < var750 ? 1 : -1);
                            var var775: Bool;
                            var775 = true;
                            if (var760) {
                                var var778: Int;
                                var778 = var749 + 1;
                                for (var779 in var747...var778) {
                                    if (!var85(var773, var779)) {
                                        var775 = false;
                                        break;
                                    }
                                    var var782: Int;
                                    var782 = var772 - var768;
                                    var772 = var782;
                                    if (var782 < 0) {
                                        var773 += var774;
                                        var772 += var763;
                                    }
                                }
                            } else {
                                var var788: Int;
                                var788 = var749 + 1;
                                for (var789 in var747...var788) {
                                    if (!var85(var789, var773)) {
                                        var775 = false;
                                        break;
                                    }
                                    var var792: Int;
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
